import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ABGB.SachenBeweglichkeit
import AustrianLawLean.AbgEO.Einstellung
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Existenzminimum
import AustrianLawLean.EO.Exekutionspaket19
import AustrianLawLean.EO.Einstellung39
import AustrianLawLean.EO.Zwangsverwaltung97
import AustrianLawLean.EO.Saeumnis55a
import AustrianLawLean.EO.Fahrnis249
import AustrianLawLean.EO.Schaetzung140

/-!
# Unpfändbare Sachen, Austauschpfändung und Zubehör (§§ 250, 251, 251a, 252 EO)

Das Modul erfasst, welche beweglichen Sachen unpfändbar sind: Gebrauchs- und Haushaltsgegenstände, Gegenstände der Erwerbstätigkeit und Rohmaterialien bis 750 Euro, Nahrung und Heizstoffe, Haus- und Nutztiere samt Futter, den unpfändbaren Teil des Bargelds, Lernbehelfe, Apothekenbedarf, Hilfsmittel, Familienbilder, Schriften und Ehering, das Absehen von der Pfändung bei geringem Wert (§ 250); Gegenstände des Gottesdienstes, Kreuzpartikel und Reliquien samt dem Schutz der Authentika (§ 251); die vorläufige Pfändung einer unpfändbaren Sache gegen ein Ersatzstück, die Mitteilungen, das Erlöschen des Pfandrechts und die Unterbrechung der Frist durch eine Vollzugsbeschwerde (§ 251a); den Ausschluss der abgesonderten Exekution auf Zubehör einer Liegenschaft, eines Bergwerks, Schiffs oder Floßes (§ 252).

Schnittstelle für §§ 253 bis 263: `Sache250` und `unpfaendbar250` (ist die Sache unpfändbar), `pfaendbar250` (Umfang nach `Fahrnis249.umfang249` und Unpfändbarkeit zusammen), `nichtZuPfaenden250` (geringer Wert), `vorlaeufig251a` und `erloschen251a` (Austauschpfändung), `zubehoer252` und `abgesondert252` (Zubehör). Die Einstellung wegen Unpfändbarkeit rechnet `einstellungNach251` über `Einstellung39.einstellung39`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 250 (`NOR40233760`), § 251 (`NOR12038116`), § 251a (`NOR40234112`), § 252 (`NOR40234113`).

Zitate:
* **§ 250 EO:**
  * § 250 Abs 1 Satz 1: „Unpfändbar sind“
  * § 250 Abs 1 Z 1: „die dem persönlichen Gebrauch oder dem Haushalt dienenden Gegenstände, soweit sie einer bescheidenen Lebensführung des Verpflichteten und der mit ihm im gemeinsamen Haushalt lebenden Familienmitglieder entsprechen oder wenn ohne weiteres ersichtlich ist, dass durch deren Verwertung nur ein Erlös erzielt werden würde, der zum Wert außer allem Verhältnis steht;“
  * § 250 Abs 1 Z 2: „bei Personen, die aus persönlichen Leistungen ihren Erwerb ziehen, sowie bei Kleinunternehmern die zur Berufsausübung bzw. persönlichen Fortsetzung der Erwerbstätigkeit erforderlichen Gegenstände sowie nach Wahl des Verpflichteten bis zum Wert von 750 Euro die zur Aufarbeitung bestimmten Rohmaterialien;“
  * § 250 Abs 1 Z 3: „die für den Verpflichteten und die mit ihm im gemeinsamen Haushalt lebenden Familienmitglieder auf vier Wochen erforderlichen Nahrungsmittel und Heizstoffe;“
  * § 250 Abs 1 Z 4: „nicht zur Veräußerung bestimmte Haustiere, zu denen eine gefühlsmäßige Bindung besteht, sowie eine Milchkuh oder nach Wahl des Verpflichteten zwei Schweine, Ziegen oder Schafe, wenn diese Tiere für die Ernährung des Verpflichteten oder der mit ihm im gemeinsamen Haushalt lebenden Familienmitglieder erforderlich sind, ferner die Futter- und Streuvorräte auf vier Wochen;“
  * § 250 Abs 1 Z 5: „bei Personen, deren Geldbezug durch Gesetz unpfändbar oder beschränkt pfändbar ist, der Teil des vorgefundenen Bargelds, der dem unpfändbaren, auf die Zeit von der Vornahme der Pfändung bis zum nächsten Zahlungstermin des Bezugs entfallenden Einkommen entspricht;“
  * § 250 Abs 1 Z 6: „die zur Vorbereitung eines Berufs erforderlichen Gegenstände sowie die Lernbehelfe, die zum Gebrauch des Verpflichteten und seiner im gemeinsamen Haushalt mit ihm lebenden Familienmitglieder in der Schule bestimmt sind;“
  * § 250 Abs 1 Z 7: „die zum Betrieb einer Apotheke unentbehrlichen Geräte, Gefäße und Warenvorräte, unbeschadet der Zulässigkeit der Zwangsverwaltung dieses Betriebs;“
  * § 250 Abs 1 Z 8: „Hilfsmittel zum Ausgleich einer körperlichen, geistigen oder psychischen Behinderung oder einer Sinnesbehinderung und Hilfsmittel zur Pflege des Verpflichteten oder der mit ihm im gemeinsamen Haushalt lebenden Familienmitglieder sowie Therapeutika und Hilfsgeräte, die im Rahmen einer medizinischen Therapie benötigt werden;“
  * § 250 Abs 1 Z 9: „Familienbilder mit Ausnahme der Rahmen, Briefe und andere Schriften sowie der Ehering des Verpflichteten.“
  * § 250 Abs 2: „Das Vollstreckungsorgan hat Gegenstände geringen Werts auch dann nicht zu pfänden, wenn offenkundig ist, dass die Fortsetzung oder Durchführung der Exekution einen die Kosten dieser Exekution übersteigenden Ertrag nicht ergeben wird.“
* **§ 251 EO:**
  * § 251 Abs 1 Satz 1: „Unpfändbar sind weiters“
  * § 251 Abs 1 Z 1: „Gegenstände, die zur Ausübung des Gottesdienstes einer gesetzlich anerkannten Kirche oder Religionsgesellschaft verwendet werden,“
  * § 251 Abs 1 Z 2: „Kreuzpartikel und Reliquien mit Ausnahme ihrer Fassung.“
  * § 251 Abs 2: „Bei einer Exekution auf die Fassung von Kreuzpartikeln und Reliquien darf die Authentika nicht verletzt werden.“
* **§ 251a EO:**
  * § 251a Abs 1: „Das Vollstreckungsorgan kann eine unpfändbare Sache vorläufig pfänden, wenn der Austausch durch ein Ersatzstück nach Lage der Verhältnisse angemessen ist, insbesondere der Verwertungserlös den Wert eines Ersatzstücks, das dem geschützten Verwendungszweck genügt, erheblich übersteigen wird.“
  * § 251a Abs 2 Satz 1: „Der betreibende Gläubiger ist von der vorläufigen Pfändung unverzüglich zu verständigen.“
  * § 251a Abs 2 Satz 2: „Das Vollstreckungsorgan hat ihm auch den Wert eines Ersatzstücks oder den zur Beschaffung eines solchen Ersatzstücks erforderlichen Geldbetrag mitzuteilen.“
  * § 251a Abs 3: „Erklärt sich der betreibende Gläubiger nicht binnen 14 Tagen ab Zustellung der Verständigung, wenn er aber bei der Pfändung anwesend ist, nicht bei dieser bereit, dem Verpflichteten ein solches Ersatzstück oder den zur Ersatzbeschaffung erforderlichen Betrag zur Verfügung zu stellen, oder überlässt er zu dem vom Vollstreckungsorgan festgelegten Termin dem Verpflichteten nicht das Ersatzstück oder den zur Ersatzbeschaffung erforderlichen Betrag, so erlischt das Pfandrecht.“
  * § 251a Abs 4: „Hat der betreibende Gläubiger innerhalb der Frist des Abs. 3 eine Vollzugsbeschwerde gegen den vom Vollstreckungsorgan mitgeteilten Wert des Ersatzstücks oder den zur Beschaffung eines solchen Ersatzstücks erforderlichen Geldbetrag erhoben, so wird diese Frist bis zum Eintritt der Rechtskraft der Entscheidung über die Vollzugsbeschwerde unterbrochen.“
* **§ 252 EO:**
  * § 252 Abs 1: „Das auf einer Liegenschaft befindliche Zubehör derselben (§§ 294 bis 297a ABGB) darf nur mit dieser Liegenschaft selbst in Exekution gezogen werden.“
  * § 252 Abs 2: „Auf das Bergwerkszubehör und das Zubehör von Schiffen und Flößen findet eine abgesonderte Exekution nicht statt.“
* **Frühere Fassung:**
  * § 250 Satz 3 idF bis 30. 6. 1996 (`NOR12021173`, in Kraft ab 1. 1. 1898): „Auf Gegenstände, welche zur Ausübung des Gottesdienstes einer gesetzlich anerkannten Kirche oder Religionsgenossenschaft verwendet werden, sowie auf Kreuzpartikeln und Reliquien, mit Ausnahme ihrer Fassung, kann Execution nicht geführt werden.“
  * § 251 Z 6 idF bis 30. 6. 1996 (`NOR12021174`, in Kraft ab 1. 8. 1989): „bei Handwerkern und Kleingewerbetreibenden, weiters bei Hand- und Fabriksarbeitern und anderen Personen, die aus Handleistungen ihren Erwerb ziehen, sowie bei Hebammen die zur persönlichen Fortsetzung der Erwerbstätigkeit erforderlichen Gegenstände, desgleichen die zur Aufarbeitung bestimmten Rohmaterialien nach Wahl des Verpflichteten bis zum Höchstwerte von 8000 S.“
  * § 250 Abs 1 Z 4 idF bis 30. 6. 2021 (`NOR40021412`, in Kraft ab 1. 1. 2002): „nicht zur Veräußerung bestimmte Haustiere, zu denen eine gefühlsmäßige Bindung besteht, bis zum Wert von 750 Euro sowie eine Milchkuh oder nach Wahl des Verpflichteten zwei Schweine, Ziegen oder Schafe, wenn diese Tiere für die Ernährung des Verpflichteten oder der mit ihm im gemeinsamen Haushalt lebenden Familienmitglieder erforderlich sind, ferner die Futter- und Streuvorräte auf vier Wochen;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text: § 250 (5 Treffer), § 251 (96 Treffer, nur die ersten zehn gelesen), § 251a (0 Treffer), § 252 (69 Treffer, nur die ersten zehn gelesen). 0 Treffer heißt nur, dass unter der Norm im RIS (Justiz) nichts verzeichnet ist. VwGH/VfGH: nicht abgefragt. Die meisten Treffer zu § 251 betreffen dessen Fassung bis 30. 6. 1996, deren Inhalt heute § 250 trägt; die 86 nicht gelesenen Treffer zu § 251 und 59 zu § 252 sind nicht ausgewertet. Rechtssätze im Wortlaut:
* § 250, OGH **RS0003529** (`ECLI:AT:OGH0002:1956:RS0003529`, 3Ob412/56; 3Ob33/08m; 1Ob207/17y; 2017-12-15): »Die Feststellung, ob und welche Gegenstände der Exekution entzogen sind, hat auf Grund amtswegiger Untersuchung zu erfolgen.« Einordnung: Die Unpfändbarkeit ist von Amts wegen zu prüfen; `unpfaendbar250` kennt keinen Antrag, `einstellungNach251` stellt von Amts wegen ein.
* § 250, OGH **RS0128009** (`ECLI:AT:OGH0002:2012:RS0128009`, 3Ob18/12m; 2012-07-11): »Grundsätzlich trifft die Behauptungs- und Beweislast für jene Tatsachen, die Vollstreckungsimmunität begründen, die Partei, die sich darauf beruft. Kunstgegenstände, die im Eigentum eines fremden Staates stehen, sind nicht á priori immun, sondern nur dann, wenn sie einem hoheitlichen Verwendungszweck dienen. Ist die Verwendung zu hoheitlichen Zwecken nicht schon aus dem Exekutionsantrag abzuleiten, ist die Klärung dieser Frage dem Exekutionseinstellungsverfahren nach § 39 Abs 1 Z 2 EO vorbehalten.« Einordnung: Immunität fremder Staaten; gerechnet in `Mitwirkung27a.immunitaetKunstgegenstand31`, hier nicht wiederholt.
* § 250, OGH **RS0003412** (`ECLI:AT:OGH0002:1955:RS0003412`, 7Ob58/55; 3Ob15/94; 1994-11-09): »Die Bestimmungen dieser Gesetzesstellen sind einer Beeinflussung durch den Parteiwillen entzogen.« Einordnung: Der Wille der Parteien ist keine Eingabe von `Sache250`.
* § 250, OGH **RS0003411** (`ECLI:AT:OGH0002:1973:RS0003411`, 3Ob164/73; 1973-10-09): »Den Bestimmungen der §§ 250, 251 EO über die Unpfändbarkeit liegen Rücksichten öffentlich-rechtlicher Natur zugrunde (Heller-Berger-Stix, KommzEO 4. Aufl 1642). Sie gehören dem Verfahrensrecht an und sind daher immer dann anzuwenden, wenn eine Exekution innerhalb des Geltungsbebietes der EO vorgenommen werden soll, mag diese auch gegen bewegliche Sachen eines Ausländers gerichtet sein, die sich im Inland befinden (Heller-Berger-Stix 1643).« Einordnung: Die Staatsangehörigkeit des Verpflichteten ist keine Eingabe von `Sache250`.
* § 250, OGH **RS0003413** (`ECLI:AT:OGH0002:1923:RS0003413`, 1Ob115/23; 1923-03-13): »Die Entscheidung der Frage, ob eine bestimmte Sache gesetzlich der Exekution entzogen ist, muß schon im Rechtsstreite über deren Übergabe als Pfand getroffen und darf nicht auf das Vollstreckungsverfahren verwiesen werden. Eine Turmglocke gehört zu den im § 250 EO bezeichneten Sachen, wenn sie nach kirchlicher Weihe ihrer Bestimmung gemäß verwendet wird.« Einordnung: Rechtssatz zur Fassung bis 30. 6. 1996 (§ 250 damals: Gottesdienst, Kreuzpartikel und Reliquien, unter „Frühere Fassung“ zitiert; heute § 251 Abs 1 mit ‚Religionsgesellschaft‘ statt ‚Religionsgenossenschaft‘, sonst gleich). Die Turmglocke ist Beispiel in `unpfaendbar250_beispiele`; der erste Satz (Entscheidung schon im Rechtsstreit über die Übergabe als Pfand) ist nicht modelliert.
* § 251, OGH **RS0003529** (`ECLI:AT:OGH0002:1956:RS0003529`, 3Ob412/56; 3Ob33/08m; 1Ob207/17y; 2017-12-15): »Die Feststellung, ob und welche Gegenstände der Exekution entzogen sind, hat auf Grund amtswegiger Untersuchung zu erfolgen.« Einordnung: Wie zu § 250.
* § 251, OGH **RS0003438** (`ECLI:AT:OGH0002:1924:RS0003438`, 3Ob755/24; 3Ob524/29; 3Ob15/94; 1994-11-09): »Umstände, welche die Zwangsvollstreckung an gewissen Sachen unzulässig machen, können auch nach der Pfändung eintreten.« Einordnung: Gerechnet in `entzogenNach251` (siehe Spannungen).
* § 251, OGH **RS0003412** (`ECLI:AT:OGH0002:1955:RS0003412`, 7Ob58/55; 3Ob15/94; 1994-11-09): »Die Bestimmungen dieser Gesetzesstellen sind einer Beeinflussung durch den Parteiwillen entzogen.« Einordnung: Wie zu § 250.
* § 251, OGH **RS0001268** (`ECLI:AT:OGH0002:1976:RS0001268`, 3Ob123/76 (3Ob124/76, 3Ob125/76); 3Ob74/93; 1993-10-20): »Die in einem Beitrittsverfahren ergangenen Beschlüsse wegen Einstellung der Exekution wegen Exekutionsbefreiungen oder Exekutionsbeschränkungen werden denjenigen Gläubigern gegenüber rechtskräftig, die den Beschluß unangefochten gelassen haben. Der Beitritt begründet kein Rechtsverhältnis iS § 14 ZPO (Heller-Berger-Stix 1647).« Einordnung: Rechtskraft im Beitrittsverfahren nach § 39; betrifft nicht §§ 250, 251; nicht modelliert.
* § 251, OGH **RS0003562** (`ECLI:AT:OGH0002:1956:RS0003562`, 1Ob759/55; 2Ob732/55; 3Ob981/29; 3Ob124/89; 1989-11-15): »Eine gegen die Vorschrift des § 251 Z 6 EO vorgenommene Pfändung ist aufzuheben, auch wenn zur Zeit des Einstellungsantrages die Voraussetzungen der Unpfändbarkeit nicht mehr gegeben sind. Für die pfandweise Beschreibung gilt Gleiches. Ein Verkauf der Gegenstände hindert die Einstellung der Exekution und auch die Aufhebung der pfandweisen Beschreibung nicht, weil die fehlerhafte Exekution insolange beseitigt werden kann und zu beseitigen ist als das Exekutionsverfahren im Gange ist.« Einordnung: Rechtssatz zu § 251 Z 6 idF bis 30. 6. 1996 (unter „Frühere Fassung“ zitiert), dessen Inhalt heute § 250 Abs 1 Z 2 trägt; gerechnet in `entzogenNach251` (siehe Spannungen).
* § 251, OGH **RS0003516** (`ECLI:AT:OGH0002:1989:RS0003516`, 3Ob124/89; 1989-11-15): »Ein Personenkraftwagen, der zur Berufsausübung unentbehrlich ist, ist der Pfändung selbst dann entzogen, wenn das Fahrzeug von einer besonderen Qualität und ungwöhnlichem Wert ist.« Einordnung: Zu § 251 Z 6 idF bis 30. 6. 1996; der Wert ist schon nach dem geltenden § 250 Abs 1 Z 2 keine Grenze für die erforderlichen Gegenstände (die 750 Euro gelten nur für Rohmaterialien): keine Eingabe von `Sache250.beruf`.
* § 251, OGH **RS0003424** (`ECLI:AT:OGH0002:1989:RS0003424`, 3Ob124/89; 1989-11-15): »Der Umstand, daß eine unentbehrliche Sache vom Verpflichteten ersetzt werden könnte, ist nicht zu berücksichtigen.« Einordnung: Die Ersetzbarkeit ist keine Eingabe von `Sache250` (anders die Austauschpfändung des § 251a, `vorlaeufig251a`).
* § 251, OGH **RS0003546** (`ECLI:AT:OGH0002:1972:RS0003546`, 3Ob29/72; 3Ob1016/86; 1986-05-28): »Trotz geringen Beschäftigungsstandes (nur fallweise Beschäftigung eines Hilfsarbeiters) geht Deichgräberei, Sand- und Schottergewinnung unter Einsatz eines Baggers und eines Schaufelladers über Kleinbetrieb im Sinne des § 251 Z 6 EO hinaus.« Einordnung: Zu ‚Kleingewerbetreibenden‘ in § 251 Z 6 idF bis 30. 6. 1996 (heute ‚Kleinunternehmern‘); Wertung im Feld der Erwerbsperson von `Sache250.beruf`, nicht gerechnet.
* § 251, OGH **RS0001293** (`ECLI:AT:OGH0002:1976:RS0001293`, 3Ob123/76 (3Ob124/76, 3Ob125/76); 3Ob153/76 (3Ob154/76); 3Ob66/83; 1983-06-29): »Nur eine Änderung der Sachlage nach rechtskräftiger Abweisung des Einstellungsantrages rechtfertigt einen neuerlichen Einstellungsantrag.« Einordnung: Rechtskraft der Abweisung eines Einstellungsantrags; betrifft § 39, nicht §§ 250, 251; nicht modelliert.
* § 251, OGH **RS0003517** (`ECLI:AT:OGH0002:1982:RS0003517`, 3Ob107/82; 1982-09-08): »Plattenspieler und Tonbandgerät sind unpfändbar nur nach § 251 Z 6 EO, wenn der verpflichtete Berufsmusiker eine Band als selbständiger Unternehmer oder im Rahmen eines Gesellschaftsverhältnisses betreibt.« Einordnung: Zu § 251 Z 5 und 6 idF bis 30. 6. 1996; Wertung im Feld der Erwerbsperson, nicht gerechnet.
* § 252, OGH **RS0003689** (`ECLI:AT:OGH0002:1959:RS0003689`, 3Ob185/59; 3Ob19/71; 3Ob58/77; 3Ob134/78; 6Ob266/11b; 6Ob127/17w; 8Ob43/19k; 5Ob52/24v; 2025-04-02): »Zubehör im Sinne der §§ 294 - 297 ABGB sind körperliche Sachen, die, ohne Bestandteil des unbeweglichen Gutes zu sein, nach dem Gesetz oder dem Willen des Eigentümers zum anhaltenden Gebrauch der Hauptsache bestimmt sind und zu ihr in räumliche Beziehung gebracht wurden. Bei der Frage, ob ein Unternehmenszubehör zugleich als Liegenschaftszubehör anzusehen ist, kommt es darauf an, ob die Liegenschaft dem Unternehmen gewidmet wurde und ob die Nebensache der Hauptsache tatsächlich dient. Die Zubehöreigenschaft hört auf, wenn die wirtschaftliche Dienstbestimmung endet, sei es, daß die Hauptsache ihren wirtschaftlichen Zweck ändert und ihr die Nebensache aus diesem Grund nicht mehr dienen kann, sei es, daß das Zubehör für einen anderen Zweck bestimmt wird. Eine vorübergehende Stillegung des Betriebes hebt aber die Zubehöreigenschaft nicht nicht auf. Nur eine dauernde Stillegung würde dies tun. Es kommt nicht darauf an, bei welcher exekutionsrechtlichen Behandlung der Gegenstände der größere Erlös erzielt werden könnte. Die Frage der Zubehöreigenschaft ist von dieser Frage völlig unabhängig. Der Zweck der Bestimmung des § 294 ABGB ist, die Zerschlagung einer wirtschaftlichen Einheit zu verhindern. Die wirtschaftliche Einheit ist solange gegeben, als weder die Zweckbestimmung der Hauptsache geändert wurde noch die Sachen einem anderen Zweck gewidmet worden sind.« Einordnung: Begriff über `ABGB.SachenBeweglichkeit.istZugehoer294` in `zubehoer252`; die dauernde Stilllegung in `fortdauerNach252` (siehe Spannungen).
* § 252, OGH **RS0003765** (`ECLI:AT:OGH0002:1961:RS0003765`, 3Ob203/61; 5Ob210/73 (5Ob211/73); 7Ob651/76; 3Ob111/80 (3Ob112/80); 7Ob508/82; 6Ob266/11b; 8Ob43/19k; 4Ob99/19s; 17Ob5/24w; 5Ob52/24v; 8Ob74/24a; 2025-04-02): »Zubehör einer Liegenschaft sind körperliche Sachen, die, ohne Bestandteil des unbeweglichen Gutes zu sein, nach dem Gesetz oder dem Willen des Eigentümers zum anhaltenden fortdauernden Gebrauch der Hauptsache bestimmt sind und zu diesem Zwecke zur Hauptsache in Beziehung gebracht werden (SZ 11/222).« Einordnung: Begriff; gerechnet über `ABGB.SachenBeweglichkeit.istZugehoer294` in `zubehoer252`.
* § 252, OGH **RS0003679** (`ECLI:AT:OGH0002:1957:RS0003679`, 3Ob189/57; 3Ob147/32; 3Ob106/56; 3Ob185/58; 3Ob86/59; 3Ob235/61; 3Ob203/61; 3Ob39/68; 3Ob12/80; 3Ob110/79 (3Ob111/79); 3Ob63/89; 1Ob551/92; 8Ob43/19k; 17Ob5/24w; 2024-09-04): »Es liegt ein Zubehör der Liegenschaft vor, wenn ein Gegenstand dem wirtschaftlichen Zweck einer unbeweglichen Sache tatsächlich dient, dazu dauernd gewidmet ist und in eine entsprechende räumliche Verbindung mit der Liegenschaft gebracht ist, wobei der wirtschaftliche Zweck der Liegenschaft sich aus deren sachlichen Beschaffenheit ergibt.« Einordnung: Begriff; gerechnet über `ABGB.SachenBeweglichkeit.istZugehoer294` in `zubehoer252`.
* § 252, OGH **RS0003705** (`ECLI:AT:OGH0002:1991:RS0003705`, 3Ob105/91; 9Ob2048/96h; 6Ob127/17w; 8Ob43/19k; 2019-05-24): »Solange die Einheit von Unternehmenszubehör und Betriebsliegenschaft noch nicht endgültig - sei es durch Entfernung einzelner Zubehörstücke oder durch gänzliche Umwidmung der Liegenschaft oder den Wegfall der Absicht gemeinsamer Verwertung - weggefallen ist, ist von der Zugehörigkeit der strittigen Sachen zur Liegenschaft auszugehen. Entscheidend ist dabei nicht der innere Wille des Eigentümers, sondern der durch die Verkehrsauffassung objektiv bestimmte äußere Tatbestand, wobei es vor allem auf die wirtschaftliche Zweckbestimmung ankommt.« Einordnung: Entfernung beendet die Einheit; gerechnet in `fortdauerNach252`. Die Absicht gemeinsamer Verwertung steckt in der Wertung der Umwidmung.
* § 252, OGH **RS0003718** (`ECLI:AT:OGH0002:1991:RS0003718`, 3Ob105/91; 9Ob2048/96h; 9Ob1/07y; 6Ob127/17w; 8Ob43/19k; 2019-05-24): »Die Zubehörswidmung des bisherigen Unternehmenszubehörs kann noch gegeben sein, auch wenn der lebende Betrieb schon stillgelegt ist, aber noch keine Widmung für einen anderen (neuen) Zweck erfolgte; sie kann noch für die Verwertungsphase fortdauern. Für den Regelfall, wenn keine gegenteiligen wirtschaftlichen Gesichtspunkte anderes nahelegen, ist im Zweifel auf die reale Entfernung abzustellen.« Einordnung: Gerechnet in `fortdauerNach252` (siehe Spannungen).
* § 252, OGH **RS0003685** (`ECLI:AT:OGH0002:1957:RS0003685`, 3Ob189/57; 3Ob106/56; 3Ob185/58; 3Ob244/61; 3Ob235/61; 3Ob15/62; 3Ob156/62; 3Ob105/91; 9Ob2048/96h; 8Ob43/19k; 2019-05-24): »Die Zubehöreigenschaft hört nicht nur auf, wenn die Hauptsache und die Nebensache untergehen, sondern auch dann, wenn die wirtschaftliche Dienstbestimmung aufhört, sei es, daß die Hauptsache ihren wirtschaftlichen Zweck ändert und ihr nun die Nebensache nicht mehr dient, sei es, daß das Zubehör für einen anderen Zweck als zum Zwecke der Hauptsache bestimmt wird. Eine vorübergehende Stillegung des Betriebes hebt jedoch die Zubehöreigenschaft ebensowenig auf wie eine vorübergehende Betriebseinschränkung.« Einordnung: Gerechnet in `fortdauerNach252`.
* § 252, OGH **RS0001577** (`ECLI:AT:OGH0002:1963:RS0001577`, 3Ob31/63; 3Ob136/71; 3Ob123/76 (3Ob124/76, 3Ob125/76); 3Ob134/78; 3Ob33/08m; 1Ob207/17y; 2017-12-15): »Die Zubehöreigenschaft ist von Amts wegen zu prüfen.« Einordnung: Von Amts wegen: `zubehoer252` und `abgesondert252` kennen keinen Antrag.
* § 252, OGH **RS0003750** (`ECLI:AT:OGH0002:1963:RS0003750`, 1Ob84/63; 6Ob127/17w; 2017-08-29): »Die vertragsmäßige Bestellung dinglicher Rechte an Zubehör ist dann möglich, wenn durch einen Willensakt des Verfügungsberechtigten die Zubehöreigenschaft aufgehoben wird, wenn das Zubehör von der Hauptsache getrennt wird und die wirtschaftliche Dienstbestimmung beendet ist. (Hier: Verpfändung von Liegenschaftszubehör).« Einordnung: Vertragliche Verpfändung von Zubehör; betrifft nicht die Exekution; nicht modelliert.
* § 252, OGH **RS0003780** (`ECLI:AT:OGH0002:1966:RS0003780`, 3Ob124/66; 3Ob12/80; 7Ob508/82; 6Ob127/17w; 2017-08-29): »Als Zubehör einer Liegenschaft widmen kann der Eigentümer der Fahrnisse, auch wenn er nicht Alleineigentümer der Liegenschaft ist; es bedarf hiebei keiner Übergabe der Fahrnisse an den Liegenschaftsmiteigentümer.« Einordnung: Gerechnet in `zubehoer252` über `ABGB.SachenBeweglichkeit.istZugehoerMit294` (Miteigentümer der Liegenschaft).
* § 252, OGH **RS0002860** (`ECLI:AT:OGH0002:1936:RS0002860`, 3Ob4/36; 3Ob217/16g; 2017-03-29): »Die von einem Handelsgärtner in Töpfen und anderen Behältnissen gezogenen Pflanzen sind kein Zubehör der Liegenschaft. Die in Grund und Boden verwurzelten Pflanzen sind als Zuwachs ein Bestandteil der Liegenschaft.« Einordnung: Pflanzen; Beispiel schon in `ABGB.SachenBeweglichkeit.baum_beispiel294`, hier nicht wiederholt.

## Spannungen

### Unpfändbar bei der Pfändung, später nicht mehr
**Art:** Ergänzung

**Wortlaut:** § 250 Abs 1 Z 2 EO: „bei Personen, die aus persönlichen Leistungen ihren Erwerb ziehen, sowie bei Kleinunternehmern die zur Berufsausübung bzw. persönlichen Fortsetzung der Erwerbstätigkeit erforderlichen Gegenstände sowie nach Wahl des Verpflichteten bis zum Wert von 750 Euro die zur Aufarbeitung bestimmten Rohmaterialien;“ (`NOR40233760`)

**Rechtsprechung:** OGH RS0003562, 1Ob759/55 und weitere, zuletzt 1989-11-15 (frühere Fassung, § 251 Z 6): »Eine gegen die Vorschrift des § 251 Z 6 EO vorgenommene Pfändung ist aufzuheben, auch wenn zur Zeit des Einstellungsantrages die Voraussetzungen der Unpfändbarkeit nicht mehr gegeben sind.« Dazu OGH RS0003438, 3Ob755/24 und weitere, zuletzt 1994-11-09: »Umstände, welche die Zwangsvollstreckung an gewissen Sachen unzulässig machen, können auch nach der Pfändung eintreten.«

**Modell:** `entzogenNach251` liest ‚Unpfändbar sind‘ mit § 39 Abs 1 Z 2 (‚entzogen ist‘) nach dem Wortlaut auf den Tag der Entscheidung; nach der Rechtsprechung genügt die Unpfändbarkeit bei der Pfändung oder später. `einstellungNach251` rechnet die Einstellung über `Einstellung39.einstellung39`, `einstellung251` beide Sichten (`einstellung251_beispiele`: weggefallene Unpfändbarkeit `offen`). Der Rechtssatz erging zu § 251 Z 6 idF bis 1996; dass er für den gleichlautenden Kern des § 250 Abs 1 Z 2 und für die anderen Ziffern gilt, ist Folgerung.

### Dauernde Stilllegung des Betriebs
**Art:** Gerichte

**Wortlaut:** § 252 Abs 1 EO: „Das auf einer Liegenschaft befindliche Zubehör derselben (§§ 294 bis 297a ABGB) darf nur mit dieser Liegenschaft selbst in Exekution gezogen werden.“ (`NOR40234113`)

**Rechtsprechung:** OGH RS0003689, 3Ob185/59 und weitere, zuletzt 2025-04-02: »Nur eine dauernde Stillegung würde dies tun.« Dagegen OGH RS0003718, 3Ob105/91 und weitere, zuletzt 2019-05-24: »Die Zubehörswidmung des bisherigen Unternehmenszubehörs kann noch gegeben sein, auch wenn der lebende Betrieb schon stillgelegt ist, aber noch keine Widmung für einen anderen (neuen) Zweck erfolgte; sie kann noch für die Verwertungsphase fortdauern.«

**Modell:** `fortdauerNach252` rechnet beide Linien als Lesart (`Lesart252`): Nach RS0003689 endet die Zubehöreigenschaft mit der dauernden Stilllegung, nach RS0003718 erst mit neuer Widmung oder Entfernung. `fortdauer252` gibt `offen`, wo sie abweichen (`fortdauer252_beispiele`). Der Wortlaut des § 252 sagt zum Ende der Zubehöreigenschaft nichts; sie richtet sich nach §§ 294 ff ABGB.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Rohmaterial über 750 Euro (§ 250 Abs 1 Z 2):** Übersteigt die Wahl den Betrag, sagt der Text nicht, welches Stück geschützt bleibt: `offen` (`rohmaterial250_grenze`).
* **‚zwei Schweine, Ziegen oder Schafe‘ (§ 250 Abs 1 Z 4):** zwei derselben Art oder gemischt; Lesart als Eingabe (`LesartTiere250`, `nutztiere250_lesarten`, `wahlGedeckt250_gleich_gemischt`). Ein einzelnes Kleintier zählt das Modell als gedeckt.
* **Aufteilung des Bargelds (§ 250 Abs 1 Z 5):** ‚auf die Zeit … entfallenden Einkommen‘ rechnet das Modell nach Tagen, abgerundet (`bargeld250`).
* **Rahmen und Fassung (§ 250 Abs 1 Z 9, § 251 Abs 1 Z 2):** ‚mit Ausnahme‘ nimmt sie aus der Ziffer; ob eine andere Ziffer (etwa Z 1) sie erfasst, entscheidet deren Wertung (‚nicht geregelt‘ hier).
* **Unpfändbarkeit offen (§ 251a Abs 1):** Ist offen, ob die Sache unpfändbar ist, bleibt die vorläufige Pfändung `offen`.
* **‚unterbrochen‘ (§ 251a Abs 4):** Im Zivilprozess beginnt eine unterbrochene Frist neu (§ 163 Abs 1 Satz 2 ZPO); ob § 251a das meint oder nur den Rest weiterlaufen lässt, ist Lesart (`Lesart251a`, `erloschen251a_lesarten`). ‚innerhalb der Frist‘ prüft das Modell am rechnerischen Ende ohne Verschiebung (Annahme).
* **Frist zur Erklärung (§ 251a Abs 3):** Der Text sagt nicht, wem gegenüber sich der Gläubiger bereit erklären muss, und knüpft an das Versäumen das Erlöschen des Pfandrechts. Das Modell rechnet die Frist materiell (`Fristart78.Art78.materiell`); offen bleibt damit nur ein Ende am Karfreitag (`erklaerungsfrist251a_karfreitag`). Gegenlesart: Erklärung an Gericht oder Vollstreckungsorgan, dann § 126 Abs 2 ZPO, auch am Karfreitag fest.
* **Termin der Überlassung (§ 251a Abs 3):** Am Termin selbst ist das Pfandrecht noch nicht erloschen, erst danach (`erloschen251a_anwesend`).
* **Anteil, Superädifikat und Baurecht (§ 252 Abs 1):** Abs 1 nennt nur die Liegenschaft; ob er für Anteil, Superädifikat und Baurecht gilt, sagt er nicht: `offen` (`abgesondert252_wie_131`).

## Befunde

* **Unpfändbar schlägt erfasst (`pfaendbar250_unpfaendbar`, `pfaendbar250_beispiele`):** Für alle Umfänge darf eine unpfändbare Sache nie gepfändet werden; ist sie nicht unpfändbar, bleibt es beim Umfang nach `Fahrnis249.umfang249`.
* **Haustiere:** Bis 30. 6. 2021 schützte Z 4 Haustiere ‚bis zum Wert von 750 Euro‘ (`NOR40021412`); die geltende Fassung kennt keine Wertgrenze, `Sache250.haustier` hat keinen Wert.
* **Bargeld (`bargeld250_beispiele`, `bargeld250_existenzminimum`, `bargeld250_hoechstens`):** Für alle Beträge und Tage ist nie mehr als das vorgefundene Bargeld unpfändbar. Freibetrag 2026 bei 2 500 Euro Monatsbezug: 1 665,60 Euro; Pfändung elf Tage vor dem Termin: 591,01 Euro.
* **§ 250 Abs 2 wie § 20 Abs 4 und § 39 Abs 1 Z 8 (`nichtZuPfaenden250_wie_20_und_39`):** Für alle Erträge und Kosten gilt bei geringem Wert dieselbe Grenze wie für die Überlassung und die Einstellung; Grenze bei 150,00 und 150,01 Euro in `nichtZuPfaenden250_grenze`.
* **Einstellung (`entzogen251_wortlaut_enger`):** Für alle Wertungen ist, was nach dem Wortlaut entzogen ist, es auch nach der Rechtsprechung.
* **Austauschpfändung (`vorlaeufig251a_beispiele`, `erloschen251a_feiertag`, `erloschen251a_anwesend`, `erklaerungsfrist251a_neu_nicht_frueher`):** Zustellung der Verständigung am 24. 11. 2026: rechnerisches Ende am Feiertag 8. 12.; am 8. und 9. 12. nicht erloschen, ab 10. 12. erloschen. Für alle Kalender, Zustellungen und Beschwerden endet die neu beginnende Frist nie früher als die Restfrist.
* **Zubehör wie § 140 Abs 3 (`zubehoer252_wie_140`):** Für alle Verbindungen, Miteigentum und Anmerkungen rechnet `zubehoer252` wie `Schaetzung140.zubehoer140`. Beide rufen `ABGB.SachenBeweglichkeit.istZugehoerMit294` mit dem Miteigentümer als Eingabe (RS0003780, nachgezogen mit EO Paket 13 auch im ABGB-Modul und in `Schaetzung140`); die frühere Abweichung (`ja` gegen `offen` beim Miteigentümer) ist behoben.
* **Zubehör (`zubehoer252_beispiele`, `fortdauer252_beispiele`, `abgesondert252_beispiele`, `abgesondert252_wie_131`):** Die Sache eines Miteigentümers der Liegenschaft ist nach RS0003780 Zubehör; ohne diese Eingabe bliebe sie nach `ABGB.SachenBeweglichkeit.istZugehoer294` `offen`. Für alle Gegenstände und Wertungen rechnet § 252 Abs 1 auf der Liegenschaft wie `Zwangsverwaltung97.liegenschaft131` mit offener abweichender Bestimmung.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: unpfändbar, Pflicht oder Befugnis = `besteht`; ‚darf nur … wenn‘ und ‚darf nicht‘ = `ausgeschlossen`, wo die Bedingung fehlt; das Schweigen des Textes = ‚nicht geregelt‘; ‚erlischt‘ = `besteht`.
* Tage als `KalenderTag`, Beträge in Cent. Wahl, Zustellung, Erhebung und Rechtskraft der Beschwerde, Termin, Überlassung, Anwesenheit, Anerkennung der Kirche, Entfernung und Miteigentum sind Tatsachen; Bescheidenheit, Erforderlichkeit, Bindung, Angemessenheit, Zubehör, Umwidmung und geringer Wert sind Wertungen.
* Unmögliche Eingaben ergeben `none`: Zahlungstermine in falscher Reihenfolge (`bargeld250`; dort auch, wenn Z 5 mangels beschränkt pfändbaren Bezugs keinen Betrag festlegt, nicht die Ersatzzahl 0), Beschwerde vor der Zustellung oder Rechtskraft vor der Beschwerde (`erklaerungsfrist251a`, `erloschenNach251a`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Unpfaendbar250`, ein voller Lauf: 137 Mutanten, 114 gültig, 104 getötet, 10 überlebt, 23 ungültig. Alle Überlebenden sind gleichwertig: vertauschte Glieder des Kleene-‚und‘ und ‚oder‘ (`unpfaendbarNach250` zweimal, `entzogenNach251`, `angemessen251a`, `erloschenNach251a` zweimal), vertauschte Lesarten oder Sichten in `Zustaendigkeit5b.beide5b` (`unpfaendbar250`, `einstellung251`, `erloschen251a`) und ‚<‘ statt ‚≤‘ beim Tag der Erklärung in `erloschenNach251a` (am selben Tag rechnen beide Zweige mit demselben Tag). Nachlauf für die Brücke zu § 140 (Option `--def` für `zubehoer252`, Verzeichnis `~/scratch/mut/eo/Unpfaendbar250n`): 9 Mutanten, 9 gültig, 9 getötet. Der Satz ohne brechenden Mutanten (`pfaendbar250_unpfaendbar`) gilt für alle Umfänge; `pfaendbar250` wird von `pfaendbar250_beispiele` getötet. Nachlauf nach dem Review zu PR #1223 (Option `--def` für `zubehoer252` und `bargeld250`, Verzeichnis `~/scratch/mut/eo/Unpfaendbar250r`): 23 Mutanten, 19 gültig, 18 getötet, 1 überlebt, 4 ungültig; der Überlebende ist gleichwertig (negiertes Miteigentum in der Lesart des Wortlauts, die es nicht liest).

## Nicht modelliert

Alle Stellen der §§ 250 bis 252 sind mit `@key` abgebildet. Nicht abgebildet sind die Wertungen selbst (was bescheiden, erforderlich oder Kleinunternehmen ist), die Rechtssätze zum Einstellungsverfahren (RS0001268, RS0001293) und zur vertraglichen Verpfändung von Zubehör (RS0003750).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 250, 251, 251a, 252 EO, OGH RS0003562, RS0003689, RS0003718, RS0003780 | `unpfaendbar250_beispiele`, `nutztiere250_lesarten`, `pfaendbar250_unpfaendbar`, `bargeld250_hoechstens`, `nichtZuPfaenden250_wie_20_und_39`, `einstellung251_beispiele`, `erloschen251a_feiertag`, `erklaerungsfrist251a_neu_nicht_frueher`, `zubehoer252_wie_140`, `abgesondert252_wie_131`

namespace AustrianLawLean.EO.Unpfaendbar250

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Fahrnis249 (Vollzieher249b regel249b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97)

/-! ## Unpfändbare Sachen (§ 250 Abs 1, § 251 Abs 1) -/

/-- Ein Nutztier, soweit § 250 Abs 1 Z 4 es unterscheidet. -/
inductive Tier250 where
  /-- Eine Milchkuh. -/
  | milchkuh
  /-- Ein Schwein. -/
  | schwein
  /-- Eine Ziege. -/
  | ziege
  /-- Ein Schaf. -/
  | schaf
  /-- Ein anderes Tier. -/
  | anderes
  deriving DecidableEq, Repr

/-- Wie ‚zwei Schweine, Ziegen oder Schafe‘ zu lesen ist (§ 250 Abs 1 Z 4). -/
inductive LesartTiere250 where
  /-- Zwei Tiere derselben Art. -/
  | gleicheArt
  /-- Zwei Tiere dieser Arten, auch gemischt. -/
  | gemischt
  deriving DecidableEq, Repr

/-- Ist das Tier ein Schwein, eine Ziege oder ein Schaf? -/
def kleintier250 : Tier250 → Bool
  | .schwein | .ziege | .schaf => true
  | _ => false

/-- **§ 250 Abs 1 Z 4 (je Lesart):** Ist die Wahl des Verpflichteten (die Tiere, die er nennt) von Z 4 gedeckt? ‚eine Milchkuh oder nach Wahl des Verpflichteten zwei Schweine, Ziegen oder Schafe‘: eine Milchkuh allein, oder ein oder zwei Kleintiere (bei zwei je nach Lesart derselben Art oder gemischt). Sonst nicht.
    * @key p250/abs1/z4 -/
def wahlGedeckt250 (l : LesartTiere250) (wahl : List Tier250) : Bool :=
  match wahl with
  | [.milchkuh] => true
  | [a] => kleintier250 a
  | [a, b] => kleintier250 a && kleintier250 b && (l == .gemischt || a == b)
  | _ => false

/-- Eine Sache beim Verpflichteten, soweit § 250 Abs 1 und § 251 Abs 1 sie unterscheiden; je Merkmal eine Wertung oder Tatsache, keine Voreinstellung. Wert, Ersetzbarkeit, Wille der Parteien und Staatsangehörigkeit des Verpflichteten sind keine Eingaben (OGH RS0003516, RS0003424, RS0003412, RS0003411). Gemeinsamer Typ für §§ 250 bis 263. -/
inductive Sache250 where
  /-- Z 1: Gegenstand des persönlichen Gebrauchs oder des Haushalts; ob er einer bescheidenen Lebensführung entspricht und ob ohne weiteres ersichtlich ist, dass der Erlös zum Wert außer allem Verhältnis stünde (Wertungen). -/
  | gebrauch (bescheiden missverhaeltnis : Wertung)
  /-- Z 2: Gegenstand der Erwerbstätigkeit; ob der Verpflichtete aus persönlichen Leistungen Erwerb zieht oder Kleinunternehmer ist und ob der Gegenstand zur Berufsausübung oder persönlichen Fortsetzung der Erwerbstätigkeit erforderlich ist (Wertungen). -/
  | beruf (erwerbsperson erforderlich : Wertung)
  /-- Z 2: zur Aufarbeitung bestimmtes Rohmaterial; ob der Verpflichtete eine Person der Z 2 ist (Wertung), ob er es gewählt hat (Tatsache) und der Wert aller gewählten Rohmaterialien (Cent). -/
  | rohmaterial (erwerbsperson : Wertung) (gewaehlt : Bool) (wertDerWahl : Nat)
  /-- Z 3: Nahrungsmittel und Heizstoffe; ob für den Haushalt auf vier Wochen erforderlich (Wertung). -/
  | nahrung (aufVierWochen : Wertung)
  /-- Z 4: Haustier; ob zur Veräußerung bestimmt (Tatsache) und ob eine gefühlsmäßige Bindung besteht (Wertung). -/
  | haustier (zurVeraeusserung : Bool) (bindung : Wertung)
  /-- Z 4: Nutztiere, wie der Verpflichtete sie wählt; ob sie für die Ernährung des Haushalts erforderlich sind (Wertung). -/
  | nutztiere (wahl : List Tier250) (erforderlich : Wertung)
  /-- Z 4: Futter- und Streuvorräte; ob auf vier Wochen (Wertung). -/
  | futter (aufVierWochen : Wertung)
  /-- Z 6: zur Vorbereitung eines Berufs; ob erforderlich (Wertung). -/
  | berufsvorbereitung (erforderlich : Wertung)
  /-- Z 6: Lernbehelf; ob zum Gebrauch in der Schule bestimmt (Wertung). -/
  | lernbehelf (schule : Wertung)
  /-- Z 7: Gerät, Gefäß oder Warenvorrat einer Apotheke; ob zum Betrieb unentbehrlich (Wertung). -/
  | apotheke (unentbehrlich : Wertung)
  /-- Z 8: Hilfsmittel zum Ausgleich einer Behinderung oder zur Pflege, Therapeutikum oder Hilfsgerät einer medizinischen Therapie; ob es dazu dient oder benötigt wird (Wertung). -/
  | hilfsmittel (benoetigt : Wertung)
  /-- Z 9: Familienbild. -/
  | familienbild
  /-- Z 9: Rahmen eines Familienbilds. -/
  | rahmen
  /-- Z 9: Brief oder andere Schrift. -/
  | schrift
  /-- Z 9: Ehering des Verpflichteten. -/
  | ehering
  /-- § 251 Abs 1 Z 1: Gegenstand des Gottesdienstes; ob die Kirche oder Religionsgesellschaft gesetzlich anerkannt ist (Tatsache) und ob der Gegenstand dazu verwendet wird (Wertung). -/
  | gottesdienst (anerkannt : Bool) (verwendet : Wertung)
  /-- § 251 Abs 1 Z 2: Kreuzpartikel oder Reliquie. -/
  | reliquie
  /-- § 251 Abs 1 Z 2: deren Fassung. -/
  | fassung
  /-- Eine andere Sache. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 250 Abs 1 Z 1 bis 4 und 6 bis 9, § 251 Abs 1 (je Lesart):** Ist die Sache unpfändbar? `besteht`, wenn eine Ziffer sie erfasst; Rahmen und Fassung sind ausgenommen (‚mit Ausnahme‘: ‚nicht geregelt‘, eine andere Ziffer kann sie erfassen); was keine Ziffer nennt, ‚nicht geregelt‘. Rohmaterial nur nach Wahl ‚bis zum Wert von 750 Euro‘ (75 000 Cent): übersteigt die Wahl den Betrag, sagt der Text nicht, welches Stück geschützt ist (`offen`). Die Nutztiere nach `wahlGedeckt250`.
    * @key p250/abs1/satz1
    * @key p250/abs1/z1
    * @key p250/abs1/z2
    * @key p250/abs1/z3
    * @key p250/abs1/z4
    * @key p250/abs1/z6
    * @key p250/abs1/z7
    * @key p250/abs1/z8
    * @key p250/abs1/z9
    * @key p251/abs1/satz1
    * @key p251/abs1/z1
    * @key p251/abs1/z2 -/
def unpfaendbarNach250 (l : LesartTiere250) : Sache250 → Ausgang
  | .gebrauch bescheiden missverhaeltnis => folgeWenn (Wertung.oder bescheiden missverhaeltnis)
  | .beruf erwerbsperson erforderlich => folgeWenn (Wertung.und erwerbsperson erforderlich)
  | .rohmaterial erwerbsperson gewaehlt wert =>
    if !gewaehlt then .nichtGeregelt
    else if wert ≤ 75000 then folgeWenn erwerbsperson
    else if folgeWenn erwerbsperson = .nichtGeregelt then .nichtGeregelt else .offen
  | .nahrung w => folgeWenn w
  | .haustier zurVeraeusserung bindung => if zurVeraeusserung then .nichtGeregelt else folgeWenn bindung
  | .nutztiere wahl erforderlich => if wahlGedeckt250 l wahl then folgeWenn erforderlich else .nichtGeregelt
  | .futter w => folgeWenn w
  | .berufsvorbereitung w => folgeWenn w
  | .lernbehelf w => folgeWenn w
  | .apotheke w => folgeWenn w
  | .hilfsmittel w => folgeWenn w
  | .familienbild => .besteht
  | .rahmen => .nichtGeregelt
  | .schrift => .besteht
  | .ehering => .besteht
  | .gottesdienst anerkannt verwendet => if anerkannt then folgeWenn verwendet else .nichtGeregelt
  | .reliquie => .besteht
  | .fassung => .nichtGeregelt
  | .sonstige => .nichtGeregelt

/-- **§ 250 Abs 1 und § 251 Abs 1 (beide Lesarten):** Ist die Sache unpfändbar? Gleich, dann dieser Ausgang; sonst `offen`. Die Unpfändbarkeit ist von Amts wegen zu prüfen (OGH RS0003529); das Modul kennt keinen Antrag.
    * @key p250/abs1/satz1
    * @key p251/abs1/satz1 -/
def unpfaendbar250 (x : Sache250) : Ausgang :=
  beide5b (unpfaendbarNach250 .gleicheArt x) (unpfaendbarNach250 .gemischt x)

/-- **§ 250 Abs 1 mit § 249 Abs 1 Satz 2:** Darf die Sache gepfändet werden? Erster Eingang: ob die Exekution sie erfasst (etwa `Fahrnis249.umfang249`); zweiter: ob sie unpfändbar ist (`unpfaendbar250`). Unpfändbar oder nicht erfasst und ausgeschlossen: `ausgeschlossen`. Sonst der Umfang; bleibt die Unpfändbarkeit `offen`, wird ein erfasster Umfang `offen`.
    * @key p250/abs1/satz1 -/
def pfaendbar250 (erfasst unpfaendbar : Ausgang) : Ausgang :=
  match erfasst, unpfaendbar with
  | .ausgeschlossen, _ => .ausgeschlossen
  | _, .besteht => .ausgeschlossen
  | .nichtGeregelt, _ => .nichtGeregelt
  | e, .offen => if e = .besteht then .offen else e
  | e, _ => e

/-- **§ 251 Abs 2:** Darf bei der Exekution auf die Fassung von Kreuzpartikeln und Reliquien die Authentika verletzt werden? Bei der Exekution auf die Fassung (Tatsache): `ausgeschlossen`; sonst sagt Abs 2 nichts.
    * @key p251/abs2 -/
def authentika251 (exekutionAufFassung : Bool) : Ausgang :=
  if exekutionAufFassung then .ausgeschlossen else .nichtGeregelt

/-! ## Bargeld (§ 250 Abs 1 Z 5) -/

/-- **§ 250 Abs 1 Z 5:** Wie viel vom vorgefundenen Bargeld (Cent) ist unpfändbar? Nur bei Personen, deren Geldbezug durch Gesetz unpfändbar oder beschränkt pfändbar ist (Tatsache); sonst legt Z 5 keinen Betrag fest: `none` (nicht null, #940; ob anderes Bargeld nach anderen Ziffern unpfändbar ist, sagt Z 5 nicht). Der unpfändbare Teil des Bezugs für einen Zahlungszeitraum (Cent, etwa `Existenzminimum.freibetrag`) wird auf die Tage von der Pfändung bis zum nächsten Zahlungstermin aufgeteilt (Anteil an den Tagen vom letzten bis zum nächsten Termin, abgerundet); unpfändbar ist höchstens das vorgefundene Bargeld. Unmögliche Tage (nächster Termin nicht nach dem letzten, Pfändung außerhalb dieses Zeitraums): ebenfalls `none`.
    * @key p250/abs1/z5 -/
def bargeld250 (beschraenktPfaendbar : Bool) (bargeld unpfaendbarImZeitraum : Nat) (letzter pfaendung naechster : KalenderTag) : Option Nat :=
  let l := letzter.val.toTag
  let p := pfaendung.val.toTag
  let n := naechster.val.toTag
  if n ≤ l || p < l || n < p then none
  else if !beschraenktPfaendbar then none
  else some (min bargeld (unpfaendbarImZeitraum * (n - p) / (n - l)))

/-! ## Gegenstände geringen Werts (§ 250 Abs 2) -/

/-- **§ 250 Abs 2:** Hat das Vollstreckungsorgan von der Pfändung abzusehen? Bei Gegenständen geringen Werts (Wertung), wenn offenkundig ist, dass die Exekution einen die Kosten übersteigenden Ertrag nicht ergeben wird (erwarteter Ertrag und Kosten in Cent, `AbgEO.Einstellung.ertragNichtUeberKosten`): `besteht`; sonst sagt Abs 2 nichts.
    * @key p250/abs2 -/
def nichtZuPfaenden250 (geringerWert : Wertung) (erwarteterErtrag kosten : Nat) : Ausgang :=
  folgeWenn (Wertung.und geringerWert (Wertung.ofBool (AbgEO.Einstellung.ertragNichtUeberKosten erwarteterErtrag kosten)))

/-! ## Einstellung wegen Unpfändbarkeit (§ 39 Abs 1 Z 2 mit §§ 250, 251) -/

/-- **OGH RS0003562 und RS0003438 (zu §§ 250, 251 mit § 39 Abs 1 Z 2, je Sicht):** Ist die Sache der Exekution entzogen? Eingaben: ob sie bei der Pfändung unpfändbar war und ob sie es am Tag der Entscheidung ist (Wertungen, etwa aus `unpfaendbar250`). Nach dem **Wortlaut** (‚Unpfändbar sind‘, ‚entzogen ist‘) zählt der Tag der Entscheidung. Nach der **Rechtsprechung** genügt beides: eine gegen die Unpfändbarkeit vorgenommene Pfändung ist aufzuheben, auch wenn die Unpfändbarkeit weggefallen ist (RS0003562), und Umstände der Unpfändbarkeit können nach der Pfändung eintreten (RS0003438). -/
def entzogenNach251 (s : Sicht5b) (beiPfaendung jetzt : Wertung) : Wertung :=
  match s with
  | .wortlaut => jetzt
  | .rechtsprechung => Wertung.oder beiPfaendung jetzt

/-- **§ 39 Abs 1 Z 2 mit §§ 250, 251 (je Sicht):** Ist die Exekution auf die Sache einzustellen? `Einstellung39.einstellung39` mit Z 2 und dem Entzug nach `entzogenNach251`; von Amts wegen (OGH RS0003529: amtswegige Untersuchung). -/
def einstellungNach251 (s : Sicht5b) (k : Fristkalender) (bewilligung tag : KalenderTag) (beiPfaendung jetzt : Wertung) : Ausgang :=
  Einstellung39.einstellung39 s k bewilligung tag (.z2 (entzogenNach251 s beiPfaendung jetzt)) .vonAmtsWegen

/-- **§ 39 Abs 1 Z 2 mit §§ 250, 251 (beide Sichten):** Ist die Exekution auf die Sache einzustellen? Gleich, dann dieser Ausgang; sonst `offen`. -/
def einstellung251 (k : Fristkalender) (bewilligung tag : KalenderTag) (beiPfaendung jetzt : Wertung) : Ausgang :=
  beide5b (einstellungNach251 .wortlaut k bewilligung tag beiPfaendung jetzt) (einstellungNach251 .rechtsprechung k bewilligung tag beiPfaendung jetzt)

/-! ## Austauschpfändung (§ 251a) -/

/-- **§ 251a Abs 1:** Ist der Austausch durch ein Ersatzstück nach Lage der Verhältnisse angemessen? ‚insbesondere‘, wenn der Verwertungserlös den Wert eines Ersatzstücks, das dem geschützten Verwendungszweck genügt, erheblich übersteigen wird (Wertung); sonst nach den übrigen Verhältnissen (Wertung).
    * @key p251a/abs1 -/
def angemessen251a (erloesUebersteigtErheblich sonstAngemessen : Wertung) : Wertung :=
  Wertung.oder erloesUebersteigtErheblich sonstAngemessen

/-- **§ 251a Abs 1 mit § 249b Abs 1:** Darf der, der vollzieht, die Sache vorläufig pfänden? Nur eine unpfändbare Sache (`unpfaendbar250`; ist sie pfändbar oder nicht erfasst, sagt § 251a nichts, ist es `offen`, `offen`), wenn der Austausch angemessen ist (`angemessen251a`): `besteht` (‚kann‘). Für den, der vollzieht, über `Fahrnis249.regel249b`.
    * @key p251a/abs1 -/
def vorlaeufig251a (v : Vollzieher249b) (unpfaendbar : Ausgang) (angemessen : Wertung) : Ausgang :=
  match unpfaendbar with
  | .besteht => regel249b v (folgeWenn angemessen)
  | .offen => if regel249b v (folgeWenn angemessen) = .nichtGeregelt then .nichtGeregelt else .offen
  | _ => .nichtGeregelt

/-- Was das Vollstreckungsorgan nach der vorläufigen Pfändung dem betreibenden Gläubiger mitteilt (§ 251a Abs 2). -/
inductive Mitteilung251a where
  /-- Die Verständigung von der vorläufigen Pfändung (Satz 1). -/
  | verstaendigung
  /-- Der Wert eines Ersatzstücks oder der zur Beschaffung erforderliche Geldbetrag (Satz 2). -/
  | ersatzwert
  /-- Etwas anderes. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 251a Abs 2:** Ist dem betreibenden Gläubiger die Mitteilung zu machen? Nach einer vorläufigen Pfändung (Tatsache) die Verständigung ‚unverzüglich‘ und der Wert des Ersatzstücks oder der Betrag: `besteht`; sonst sagt Abs 2 nichts.
    * @key p251a/abs2/satz1
    * @key p251a/abs2/satz2 -/
def mitteilung251a (vorlaeufigGepfaendet : Bool) (m : Mitteilung251a) : Ausgang :=
  if !vorlaeufigGepfaendet then .nichtGeregelt
  else match m with
    | .verstaendigung => .besteht
    | .ersatzwert => .besteht
    | .sonstige => .nichtGeregelt

/-- Wie die ‚unterbrochene‘ Frist nach der Rechtskraft weiterläuft (§ 251a Abs 4). -/
inductive Lesart251a where
  /-- Sie beginnt neu (Unterbrechung wie § 163 Abs 1 Satz 2 ZPO). -/
  | neu
  /-- Nur der Rest läuft weiter (wie eine Hemmung). -/
  | rest
  deriving DecidableEq, Repr

/-- **§ 251a Abs 3 und 4 (je Lesart):** Wann endet die Frist von 14 Tagen ab Zustellung der Verständigung? Ohne Vollzugsbeschwerde wie `Saeumnis55a.fristEnde56` (materiell: ein Ende an einem Samstag, Sonntag oder Feiertag rückt nach § 903 Satz 3 ABGB mit Art 5 EuFrÜb, am Karfreitag ist das offen; Lesart, siehe Modulkopf). Mit einer Vollzugsbeschwerde gegen den mitgeteilten Wert (Tag der Erhebung und Tag der Rechtskraft der Entscheidung), erhoben bis zum rechnerischen Ende: ab der Rechtskraft neu 14 Tage oder der Rest. Danach erhoben: wie ohne Beschwerde. Erhebung vor der Zustellung oder Rechtskraft vor der Erhebung: `none`.
    * @key p251a/abs3
    * @key p251a/abs4 -/
def erklaerungsfrist251a (l : Lesart251a) (k : Fristkalender) (zustellung : KalenderTag) (beschwerde : Option (KalenderTag × KalenderTag)) :
    Option Ende :=
  match beschwerde with
  | none => some (Saeumnis55a.fristEnde56 .materiell k zustellung 14)
  | some (erhoben, rechtskraft) =>
    let z := zustellung.val.toTag
    let e := erhoben.val.toTag
    if e < z || rechtskraft.val.toTag < e then none
    else if z + 14 < e then some (Saeumnis55a.fristEnde56 .materiell k zustellung 14)
    else match l with
      | .neu => some (Saeumnis55a.fristEnde56 .materiell k rechtskraft 14)
      | .rest => some (Saeumnis55a.fristEnde56 .materiell k rechtskraft (z + 14 - e))

/-- **§ 251a Abs 3 (je Lesart des Abs 4):** Ist das Pfandrecht an der vorläufig gepfändeten Sache am Tag erloschen? War der Gläubiger bei der Pfändung anwesend (Tatsache), musste er sich bei dieser bereit erklären (Tatsache). Sonst binnen der Frist (`erklaerungsfrist251a`): erklärt bis zum Tag, ob rechtzeitig; noch nicht erklärt, ob die Frist abgelaufen ist; ohne Zustellung läuft keine Frist. Ferner erlischt es, wenn der Termin des Vollstreckungsorgans vor dem Tag liegt und er das Ersatzstück oder den Betrag nicht überlassen hat (Tatsachen). Erlöschen: `besteht`; sonst ‚nicht geregelt‘. Unmögliche Beschwerdetage: `none`.
    * @key p251a/abs3 -/
def erloschenNach251a (l : Lesart251a) (k : Fristkalender) (anwesend bereitBeiPfaendung : Bool) (zustellung : Option KalenderTag)
    (beschwerde : Option (KalenderTag × KalenderTag)) (erklaerung termin : Option KalenderTag) (ueberlassen : Bool) (tag : KalenderTag) :
    Option Ausgang :=
  let grundTermin : Wertung := match termin with
    | some t => Wertung.ofBool (decide (t.val.toTag < tag.val.toTag) && !ueberlassen)
    | none => .nein
  if anwesend then some (folgeWenn (Wertung.oder (Wertung.ofBool !bereitBeiPfaendung) grundTermin))
  else match zustellung with
    | none => some (folgeWenn grundTermin)
    | some z =>
      match erklaerungsfrist251a l k z beschwerde with
      | none => none
      | some e =>
        let grundFrist : Wertung := match erklaerung with
          | some b => if b.val.toTag ≤ tag.val.toTag then Wertung.nicht (e.rechtzeitig b.val.toTag) else Wertung.nicht (e.rechtzeitig tag.val.toTag)
          | none => Wertung.nicht (e.rechtzeitig tag.val.toTag)
        some (folgeWenn (Wertung.oder grundFrist grundTermin))

/-- **§ 251a Abs 3 und 4 (beide Lesarten):** Ist das Pfandrecht am Tag erloschen? Gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort.
    * @key p251a/abs3
    * @key p251a/abs4 -/
def erloschen251a (k : Fristkalender) (anwesend bereitBeiPfaendung : Bool) (zustellung : Option KalenderTag)
    (beschwerde : Option (KalenderTag × KalenderTag)) (erklaerung termin : Option KalenderTag) (ueberlassen : Bool) (tag : KalenderTag) :
    Option Ausgang :=
  match erloschenNach251a .neu k anwesend bereitBeiPfaendung zustellung beschwerde erklaerung termin ueberlassen tag,
    erloschenNach251a .rest k anwesend bereitBeiPfaendung zustellung beschwerde erklaerung termin ueberlassen tag with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-! ## Liegenschaftszubehör (§ 252) -/

/-- Die Hauptsache, zu der die Sache gehört (§ 252). -/
inductive Hauptsache252 where
  /-- Eine Liegenschaft oder ein Gegenstand, der im Exekutionsrecht wie eine behandelt wird (`Zwangsverwaltung97.Gegenstand97`); ob die Sache sich auf ihr befindet (Tatsache). -/
  | liegenschaft (g : Gegenstand97) (aufLiegenschaft : Bool)
  /-- Ein Bergwerk. -/
  | bergwerk
  /-- Ein Schiff. -/
  | schiff
  /-- Ein Floß. -/
  | floss
  /-- Keine Hauptsache. -/
  | keine
  deriving DecidableEq, Repr

/-- **§ 252 mit §§ 294 bis 297a ABGB:** Ist die Sache Zubehör der Hauptsache? Eine Maschine mit wirksamer Anmerkung nach § 297a ABGB nicht (`ABGB.SachenBeweglichkeit.keinZugehoer297a`). Sonst nach § 294 ABGB in beiden Lesarten (`ABGB.SachenBeweglichkeit.istZugehoerMit294`): gleich, deren Ergebnis, sonst `offen`. Ist der Eigentümer der Sache Miteigentümer der Liegenschaft (Tatsache), genügt das nach der Rechtsprechung statt des gleichen Eigentümers (OGH RS0003780: ‚Als Zubehör einer Liegenschaft widmen kann der Eigentümer der Fahrnisse, auch wenn er nicht Alleineigentümer der Liegenschaft ist‘). Ob die Eigenschaft fortdauert, rechnet `fortdauer252`.
    * @key p252/abs1 -/
def zubehoer252 (v : ABGB.SachenBeweglichkeit.Verbindung294) (miteigentuemer maschineAngemerkt : Bool) : Wertung :=
  if ABGB.SachenBeweglichkeit.keinZugehoer297a maschineAngemerkt = .ja then .nein
  else
    match ABGB.SachenBeweglichkeit.istZugehoerMit294 .wortlaut v miteigentuemer,
      ABGB.SachenBeweglichkeit.istZugehoerMit294 .zubehoerNachRechtsprechung v miteigentuemer with
    | true, true => .ja
    | false, false => .nein
    | _, _ => .offen

/-- Der Betrieb, dem das Zubehör dient (Rechtssätze zu § 252). -/
inductive Betrieb252 where
  /-- Er läuft. -/
  | laufend
  /-- Er ist vorübergehend stillgelegt oder eingeschränkt. -/
  | voruebergehendStillgelegt
  /-- Er ist dauernd stillgelegt. -/
  | dauerndStillgelegt
  deriving DecidableEq, Repr

/-- Welche Linie der Rechtsprechung die dauernde Stilllegung beurteilt. -/
inductive Lesart252 where
  /-- OGH RS0003689: ‚Nur eine dauernde Stillegung würde dies tun.‘ -/
  | dauerndEndet
  /-- OGH RS0003718: die Widmung kann nach der Stilllegung ‚noch für die Verwertungsphase fortdauern‘, im Zweifel entscheidet die reale Entfernung. -/
  | entfernungEntscheidet
  deriving DecidableEq, Repr

/-- **Rechtsprechung zu § 252 (je Lesart):** Dauert die Zubehöreigenschaft fort? Endgültig entfernt (Tatsache): `nein` (RS0003705). Sonst endet sie mit der Änderung des wirtschaftlichen Zwecks oder der Widmung für einen anderen Zweck (Wertung, RS0003685); eine vorübergehende Stilllegung hebt sie nicht auf (RS0003685). Die dauernde Stilllegung beendet sie nach RS0003689, nach RS0003718 nur mit einer neuen Widmung.
    * @key p252/abs1 -/
def fortdauerNach252 (l : Lesart252) (b : Betrieb252) (umgewidmet : Wertung) (entfernt : Bool) : Wertung :=
  if entfernt then .nein
  else match b, l with
    | .dauerndStillgelegt, .dauerndEndet => .nein
    | _, _ => Wertung.nicht umgewidmet

/-- **Rechtsprechung zu § 252 (beide Lesarten):** Dauert die Zubehöreigenschaft fort? Gleich, dann diese Wertung; sonst `offen`.
    * @key p252/abs1 -/
def fortdauer252 (b : Betrieb252) (umgewidmet : Wertung) (entfernt : Bool) : Wertung :=
  let a := fortdauerNach252 .dauerndEndet b umgewidmet entfernt
  let c := fortdauerNach252 .entfernungEntscheidet b umgewidmet entfernt
  if a = c then a else .offen

/-- **§ 252 Abs 1 und 2:** Ist die abgesonderte Exekution auf die Sache (ohne die Hauptsache, etwa nach §§ 249 ff) ausgeschlossen? Zubehör (Wertung, etwa aus `zubehoer252` und `fortdauer252`) einer Liegenschaft, auf der es sich befindet, ‚darf nur mit dieser Liegenschaft selbst in Exekution gezogen werden‘: `ausgeschlossen`; ob das für Anteil, Superädifikat und Baurecht gilt, sagt Abs 1 nicht (`offen`). Zubehör eines Bergwerks, Schiffs oder Floßes: `ausgeschlossen` (Abs 2). Kein Zubehör, nicht auf der Liegenschaft, keine Hauptsache: ‚nicht geregelt‘.
    * @key p252/abs1
    * @key p252/abs2 -/
def abgesondert252 (h : Hauptsache252) (zubehoer : Wertung) : Ausgang :=
  match h with
  | .liegenschaft g aufLiegenschaft =>
    if !aufLiegenschaft then .nichtGeregelt
    else if g = .liegenschaft then ausschlussWenn zubehoer
    else if ausschlussWenn zubehoer = .nichtGeregelt then .nichtGeregelt else .offen
  | .bergwerk => ausschlussWenn zubehoer
  | .schiff => ausschlussWenn zubehoer
  | .floss => ausschlussWenn zubehoer
  | .keine => .nichtGeregelt

/-! ## Sätze -/

/-- **§ 250 Abs 1 Z 1 bis 9, § 251 Abs 1:** Je Ziffer ein Fall: Wertungen `ja` ergeben `besteht`, `nein` ‚nicht geregelt‘; Rahmen und Fassung ausgenommen, Ehering, Schriften, Familienbilder und Reliquien stets unpfändbar; Gottesdienst nur bei gesetzlich anerkannter Kirche (OGH RS0003413: geweihte und verwendete Turmglocke). -/
theorem unpfaendbar250_beispiele :
    unpfaendbar250 (.gebrauch .ja .nein) = .besteht ∧ unpfaendbar250 (.gebrauch .nein .ja) = .besteht ∧
    unpfaendbar250 (.gebrauch .nein .nein) = .nichtGeregelt ∧ unpfaendbar250 (.gebrauch .nein .offen) = .offen ∧
    unpfaendbar250 (.beruf .ja .ja) = .besteht ∧ unpfaendbar250 (.beruf .nein .ja) = .nichtGeregelt ∧
    unpfaendbar250 (.beruf .ja .nein) = .nichtGeregelt ∧
    unpfaendbar250 (.nahrung .ja) = .besteht ∧ unpfaendbar250 (.nahrung .nein) = .nichtGeregelt ∧
    unpfaendbar250 (.haustier false .ja) = .besteht ∧ unpfaendbar250 (.haustier true .ja) = .nichtGeregelt ∧
    unpfaendbar250 (.haustier false .nein) = .nichtGeregelt ∧
    unpfaendbar250 (.futter .ja) = .besteht ∧ unpfaendbar250 (.futter .nein) = .nichtGeregelt ∧
    unpfaendbar250 (.berufsvorbereitung .ja) = .besteht ∧ unpfaendbar250 (.berufsvorbereitung .nein) = .nichtGeregelt ∧
    unpfaendbar250 (.lernbehelf .ja) = .besteht ∧ unpfaendbar250 (.lernbehelf .nein) = .nichtGeregelt ∧
    unpfaendbar250 (.apotheke .ja) = .besteht ∧ unpfaendbar250 (.apotheke .nein) = .nichtGeregelt ∧
    unpfaendbar250 (.hilfsmittel .ja) = .besteht ∧ unpfaendbar250 (.hilfsmittel .nein) = .nichtGeregelt ∧
    unpfaendbar250 .familienbild = .besteht ∧ unpfaendbar250 .rahmen = .nichtGeregelt ∧
    unpfaendbar250 .schrift = .besteht ∧ unpfaendbar250 .ehering = .besteht ∧
    unpfaendbar250 (.gottesdienst true .ja) = .besteht ∧ unpfaendbar250 (.gottesdienst false .ja) = .nichtGeregelt ∧
    unpfaendbar250 (.gottesdienst true .nein) = .nichtGeregelt ∧
    unpfaendbar250 .reliquie = .besteht ∧ unpfaendbar250 .fassung = .nichtGeregelt ∧
    unpfaendbar250 .sonstige = .nichtGeregelt ∧
    authentika251 true = .ausgeschlossen ∧ authentika251 false = .nichtGeregelt := by decide

/-- **§ 250 Abs 1 Z 2 (Grenze 750 Euro):** Gewählte Rohmaterialien im Wert von 750,00 Euro sind unpfändbar, bei 750,01 Euro bleibt offen, welches Stück; ohne Wahl sagt Z 2 nichts. -/
theorem rohmaterial250_grenze :
    unpfaendbar250 (.rohmaterial .ja true 75000) = .besteht ∧ unpfaendbar250 (.rohmaterial .ja true 75001) = .offen ∧
    unpfaendbar250 (.rohmaterial .ja false 100) = .nichtGeregelt ∧ unpfaendbar250 (.rohmaterial .nein true 100) = .nichtGeregelt ∧
    unpfaendbar250 (.rohmaterial .nein true 75001) = .nichtGeregelt := by decide

/-- **§ 250 Abs 1 Z 4 (Lesarten):** Eine Milchkuh oder ein oder zwei Schweine, Ziegen oder Schafe; ein Schwein und eine Ziege nur nach der Lesart der gemischten Wahl (zusammen `offen`); drei Schafe, Kuh und Ziege, kein Tier oder ein anderes Tier nie. -/
theorem nutztiere250_lesarten :
    unpfaendbar250 (.nutztiere [.milchkuh] .ja) = .besteht ∧
    unpfaendbar250 (.nutztiere [.schaf, .schaf] .ja) = .besteht ∧
    unpfaendbar250 (.nutztiere [.ziege] .ja) = .besteht ∧
    unpfaendbarNach250 .gleicheArt (.nutztiere [.schwein, .ziege] .ja) = .nichtGeregelt ∧
    unpfaendbarNach250 .gemischt (.nutztiere [.schwein, .ziege] .ja) = .besteht ∧
    unpfaendbar250 (.nutztiere [.schwein, .ziege] .ja) = .offen ∧
    unpfaendbar250 (.nutztiere [.schaf, .schaf, .schaf] .ja) = .nichtGeregelt ∧
    unpfaendbar250 (.nutztiere [.milchkuh, .ziege] .ja) = .nichtGeregelt ∧
    unpfaendbar250 (.nutztiere [.milchkuh, .milchkuh] .ja) = .nichtGeregelt ∧
    unpfaendbar250 (.nutztiere [] .ja) = .nichtGeregelt ∧
    unpfaendbar250 (.nutztiere [.anderes] .ja) = .nichtGeregelt ∧
    unpfaendbar250 (.nutztiere [.milchkuh] .nein) = .nichtGeregelt := by decide

/-- **§ 250 Abs 1 Z 4 (für alle Wahlen):** Was die Lesart der Tiere derselben Art deckt, deckt auch die der gemischten Wahl. -/
theorem wahlGedeckt250_gleich_gemischt (wahl : List Tier250) (h : wahlGedeckt250 .gleicheArt wahl = true) :
    wahlGedeckt250 .gemischt wahl = true := by
  revert h
  unfold wahlGedeckt250
  split <;> simp_all

/-- **§ 250 Abs 1 mit § 249 Abs 1 Satz 2 (für alle Umfänge):** Eine unpfändbare Sache darf nie gepfändet werden; ist die Sache nicht unpfändbar (‚nicht geregelt‘), bleibt es beim Umfang. -/
theorem pfaendbar250_unpfaendbar (erfasst : Ausgang) :
    pfaendbar250 erfasst .besteht = .ausgeschlossen ∧ pfaendbar250 erfasst .nichtGeregelt = erfasst := by
  cases erfasst <;> exact ⟨rfl, rfl⟩

/-- **§ 249 Abs 1 Satz 2 mit § 250:** Der Ehering in der Gewahrsame ist erfasst, aber unpfändbar; eine sonstige Sache wird gepfändet; bei offener Unpfändbarkeit `offen`. -/
theorem pfaendbar250_beispiele :
    pfaendbar250 (Fahrnis249.umfang249 (.ohneMittel true) false (.sache true)) (unpfaendbar250 .ehering) = .ausgeschlossen ∧
    pfaendbar250 (Fahrnis249.umfang249 (.ohneMittel true) false (.sache true)) (unpfaendbar250 .sonstige) = .besteht ∧
    pfaendbar250 (Fahrnis249.umfang249 (.ohneMittel true) false (.sache true)) (unpfaendbar250 (.gebrauch .offen .nein)) = .offen ∧
    pfaendbar250 .nichtGeregelt .offen = .nichtGeregelt ∧ pfaendbar250 .ausgeschlossen .nichtGeregelt = .ausgeschlossen ∧
    pfaendbar250 .offen .offen = .offen := by decide

/-- **§ 250 Abs 1 Z 5 (Bargeld):** Bezug am Monatsersten, Freibetrag 1 000 Euro im Monat, Pfändung am 21. Dezember 2026: auf die elf Tage bis 1. Jänner 2027 entfallen 354,83 Euro (11/31, abgerundet); vorgefunden 200 Euro: alles unpfändbar. Ohne beschränkt pfändbaren Bezug legt Z 5 keinen Betrag fest (`none`). Pfändung am Zahlungstermin: nichts; am letzten Termin: der ganze Freibetrag. Unmögliche Tage: `none`. -/
theorem bargeld250_beispiele :
    bargeld250 true 100000 100000 (kt 2026 12 1) (kt 2026 12 21) (kt 2027 1 1) = some 35483 ∧
    bargeld250 true 20000 100000 (kt 2026 12 1) (kt 2026 12 21) (kt 2027 1 1) = some 20000 ∧
    bargeld250 false 20000 100000 (kt 2026 12 1) (kt 2026 12 21) (kt 2027 1 1) = none ∧
    bargeld250 true 200000 100000 (kt 2026 12 1) (kt 2027 1 1) (kt 2027 1 1) = some 0 ∧
    bargeld250 true 200000 100000 (kt 2026 12 1) (kt 2026 12 1) (kt 2027 1 1) = some 100000 ∧
    bargeld250 true 200000 100000 (kt 2026 12 1) (kt 2027 1 2) (kt 2027 1 1) = none ∧
    bargeld250 true 200000 100000 (kt 2026 12 1) (kt 2026 11 30) (kt 2027 1 1) = none ∧
    bargeld250 true 200000 100000 (kt 2026 12 1) (kt 2026 12 1) (kt 2026 12 1) = none := by decide +kernel

/-- **§ 250 Abs 1 Z 5 mit § 291a (Existenzminimum 2026):** Monatsbezug 2 500 Euro mit Sonderzahlungen, keine Unterhaltspflichten; Pfändung am 21. Dezember 2026, nächster Termin 1. Jänner 2027: der Freibetrag ist 1 665,60 Euro, von 1 000 Euro Bargeld sind 591,01 Euro unpfändbar. -/
theorem bargeld250_existenzminimum :
    bargeld250 true 100000 (Existenzminimum.freibetrag .monat Existenzminimum.richtsatz2026 true 0 250000)
      (kt 2026 12 1) (kt 2026 12 21) (kt 2027 1 1) = some 59101 := by decide +kernel

/-- **§ 250 Abs 1 Z 5 (für alle Beträge und Tage):** Unpfändbar ist nie mehr als das vorgefundene Bargeld. -/
theorem bargeld250_hoechstens (b : Bool) (bargeld f : Nat) (l p n : KalenderTag) (x : Nat)
    (h : bargeld250 b bargeld f l p n = some x) : x ≤ bargeld := by
  simp only [bargeld250] at h
  split at h
  · cases h
  · split at h
    · cases h
    · cases h; exact Nat.min_le_left _ _

/-- **§ 250 Abs 2 wie § 20 Abs 4 und § 39 Abs 1 Z 8 (für alle Erträge und Kosten):** Bei geringem Wert ist von der Pfändung genau dann abzusehen, wenn das Gericht auf Antrag des Gläubigers den Gegenstand nach § 20 Abs 4 überlassen kann (`Exekutionspaket19.ueberlassung20`) und der Tatbestand der Einstellung nach § 39 Abs 1 Z 8 erfüllt ist (`Einstellung39.tatbestand39`). -/
theorem nichtZuPfaenden250_wie_20_und_39 (ertrag kosten : Nat) (s : Sicht5b) (k : Fristkalender) (b t : KalenderTag) :
    (nichtZuPfaenden250 .ja ertrag kosten = .besteht ↔
      Exekutionspaket19.ueberlassung20 .betreibenderGlaeubiger ertrag kosten = .besteht) ∧
    (nichtZuPfaenden250 .ja ertrag kosten = .besteht ↔ Einstellung39.tatbestand39 s k b t (.z8 ertrag kosten) = .ja) := by
  by_cases h : ertrag ≤ kosten <;>
    simp [nichtZuPfaenden250, Exekutionspaket19.ueberlassung20, Einstellung39.tatbestand39, AbgEO.Einstellung.ertragNichtUeberKosten,
      h, Wertung.und, Wertung.ofBool, folgeWenn]

/-- **§ 250 Abs 2 (Grenze):** Ertrag 150,00 Euro bei Kosten 150,00 Euro: nicht pfänden; 150,01 Euro: Abs 2 sagt nichts. Ohne geringen Wert sagt Abs 2 nichts. -/
theorem nichtZuPfaenden250_grenze :
    nichtZuPfaenden250 .ja 15000 15000 = .besteht ∧ nichtZuPfaenden250 .ja 15001 15000 = .nichtGeregelt ∧
    nichtZuPfaenden250 .nein 100 15000 = .nichtGeregelt ∧ nichtZuPfaenden250 .offen 100 15000 = .offen := by decide

/-- **RS0003562 und RS0003438 mit § 39 Abs 1 Z 2:** War die Sache bei der Pfändung unpfändbar und ist sie es nicht mehr, ist nach dem Wortlaut nicht einzustellen (‚nicht geregelt‘), nach der Rechtsprechung schon (zusammen `offen`). Ist sie es erst nach der Pfändung geworden, ist in beiden Sichten einzustellen. -/
theorem einstellung251_beispiele :
    einstellungNach251 .wortlaut (argKalender .offen) (kt 2026 1 5) (kt 2026 12 1) .ja .nein = .nichtGeregelt ∧
    einstellungNach251 .rechtsprechung (argKalender .offen) (kt 2026 1 5) (kt 2026 12 1) .ja .nein = .besteht ∧
    einstellung251 (argKalender .offen) (kt 2026 1 5) (kt 2026 12 1) .ja .nein = .offen ∧
    einstellung251 (argKalender .offen) (kt 2026 1 5) (kt 2026 12 1) .nein .ja = .besteht ∧
    einstellung251 (argKalender .offen) (kt 2026 1 5) (kt 2026 12 1) .nein .nein = .nichtGeregelt := by decide +kernel

/-- **RS0003562 (für alle Wertungen):** Was nach dem Wortlaut der Exekution entzogen ist, ist es auch nach der Rechtsprechung. -/
theorem entzogen251_wortlaut_enger (beiPfaendung jetzt : Wertung) (h : entzogenNach251 .wortlaut beiPfaendung jetzt = .ja) :
    entzogenNach251 .rechtsprechung beiPfaendung jetzt = .ja := by
  cases beiPfaendung <;> cases jetzt <;> simp_all [entzogenNach251, Wertung.oder]

/-- **§ 251a Abs 1 und 2:** Eine unpfändbare Sache mit erheblich höherem Erlös darf der Gerichtsvollzieher und der Verwalter vorläufig pfänden; eine pfändbare Sache fällt nicht unter § 251a. Danach sind Verständigung und Ersatzwert mitzuteilen. -/
theorem vorlaeufig251a_beispiele :
    vorlaeufig251a (.organ .gerichtsvollzieher .nein .nein) (unpfaendbar250 (.beruf .ja .ja)) (angemessen251a .ja .nein) = .besteht ∧
    vorlaeufig251a (.verwalter .nein) (unpfaendbar250 (.beruf .ja .ja)) (angemessen251a .nein .ja) = .besteht ∧
    vorlaeufig251a (.organ .gerichtsvollzieher .nein .nein) (unpfaendbar250 (.beruf .ja .ja)) (angemessen251a .nein .nein) = .nichtGeregelt ∧
    vorlaeufig251a (.organ .gerichtsvollzieher .nein .nein) (unpfaendbar250 .sonstige) (angemessen251a .ja .nein) = .nichtGeregelt ∧
    vorlaeufig251a (.organ .gerichtsvollzieher .nein .nein) (unpfaendbar250 (.gebrauch .offen .nein)) (angemessen251a .ja .nein) = .offen ∧
    vorlaeufig251a (.organ .gerichtsvollzieher .nein .nein) (unpfaendbar250 (.gebrauch .offen .nein)) (angemessen251a .nein .nein) =
      .nichtGeregelt ∧
    vorlaeufig251a (.organ .keinGerichtsbediensteter .nein .nein) (unpfaendbar250 .ehering) (angemessen251a .ja .nein) = .nichtGeregelt ∧
    mitteilung251a true .verstaendigung = .besteht ∧ mitteilung251a true .ersatzwert = .besteht ∧
    mitteilung251a true .sonstige = .nichtGeregelt ∧ mitteilung251a false .verstaendigung = .nichtGeregelt := by decide

/-- **§ 251a Abs 3 (Feiertag):** Verständigung zugestellt am 24. November 2026, keine Erklärung: das rechnerische Ende ist der Feiertag 8. Dezember. Am 8. und 9. Dezember nicht erloschen (Art 5 EuFrÜb), ab 10. Dezember erloschen. Eine Erklärung am 7. oder 9. Dezember hält das Pfandrecht. -/
theorem erloschen251a_feiertag :
    erloschen251a (argKalender .offen) false false (some (kt 2026 11 24)) none none none false (kt 2026 12 8) = some .nichtGeregelt ∧
    erloschen251a (argKalender .offen) false false (some (kt 2026 11 24)) none none none false (kt 2026 12 9) = some .nichtGeregelt ∧
    erloschen251a (argKalender .offen) false false (some (kt 2026 11 24)) none none none false (kt 2026 12 10) = some .besteht ∧
    erloschen251a (argKalender .offen) false false (some (kt 2026 11 24)) none (some (kt 2026 12 9)) none false (kt 2026 12 20) =
      some .nichtGeregelt ∧
    erloschen251a (argKalender .offen) false false (some (kt 2026 11 24)) none (some (kt 2026 12 7)) none false (kt 2026 12 20) =
      some .nichtGeregelt ∧
    erloschen251a (argKalender .offen) false false (some (kt 2026 11 24)) none (some (kt 2026 12 21)) none false (kt 2026 12 20) =
      some .besteht := by decide +kernel

/-- **§ 251a Abs 3 und 4 (Fristende):** Zustellung am Mittwoch, 25. 11. 2026, ohne Beschwerde: Ende am Mittwoch, 9. 12. Zustellung am 24. 11., Beschwerde erst am 9. 12. (nach dem rechnerischen Ende): Es bleibt bei der ersten Frist, die vom Feiertag 8. 12. auf den 9. 12. rückt. Zustellung am 2. 11., Beschwerde am 10. 11.: die neue Frist ab Rechtskraft am 24. 11. und der Rest von sechs Tagen ab Rechtskraft am 2. 12. rücken ebenso. -/
theorem erklaerungsfrist251a_grenze :
    erklaerungsfrist251a .neu (argKalender .offen) (kt 2026 11 2) (some (kt 2026 11 10, kt 2026 11 24)) = some (.am (kt 2026 12 9).val.toTag) ∧
    erklaerungsfrist251a .rest (argKalender .offen) (kt 2026 11 2) (some (kt 2026 11 10, kt 2026 12 2)) = some (.am (kt 2026 12 9).val.toTag) ∧
    erklaerungsfrist251a .neu (argKalender .offen) (kt 2026 11 25) none = some (.am (kt 2026 12 9).val.toTag) ∧
    erklaerungsfrist251a .neu (argKalender .offen) (kt 2026 11 24) (some (kt 2026 12 9, kt 2026 12 20)) = some (.am (kt 2026 12 9).val.toTag) := by decide +kernel

/-- **§ 251a Abs 3 und 4, Ende am Karfreitag:** Zustellung am 20. 3. 2026 ohne Beschwerde oder mit einer erst nach der Frist erhobenen; Rechtskraft am 20. 3. (neue Frist) oder am 26. 3. (Rest von acht Tagen): rechnerisches Ende am Karfreitag, 3. 4. 2026. Die Frist ist materiell gerechnet, das Ende am 3. oder am 7. 4.; ohne Erklärung ist das Erlöschen am 7. 4. `offen`, am 8. 4. `besteht`. -/
theorem erklaerungsfrist251a_karfreitag :
    erklaerungsfrist251a .neu (argKalender .offen) (kt 2026 3 20) none = some (.offen (kt 2026 4 3).val.toTag (kt 2026 4 7).val.toTag) ∧
    erklaerungsfrist251a .neu (argKalender .offen) (kt 2026 3 20) (some (kt 2026 4 8, kt 2026 4 20)) = some (.offen (kt 2026 4 3).val.toTag (kt 2026 4 7).val.toTag) ∧
    erklaerungsfrist251a .neu (argKalender .offen) (kt 2026 3 9) (some (kt 2026 3 15, kt 2026 3 20)) = some (.offen (kt 2026 4 3).val.toTag (kt 2026 4 7).val.toTag) ∧
    erklaerungsfrist251a .rest (argKalender .offen) (kt 2026 3 9) (some (kt 2026 3 15, kt 2026 3 26)) = some (.offen (kt 2026 4 3).val.toTag (kt 2026 4 7).val.toTag) ∧
    erloschen251a (argKalender .offen) false false (some (kt 2026 3 20)) none none none false (kt 2026 4 7) = some .offen ∧
    erloschen251a (argKalender .offen) false false (some (kt 2026 3 20)) none none none false (kt 2026 4 8) = some .besteht := by
  decide +kernel

/-- **§ 251a Abs 3 (anwesend, Termin, ohne Zustellung):** War der Gläubiger bei der Pfändung anwesend und nicht bereit, ist das Pfandrecht erloschen; war er bereit, erst wenn der Termin ohne Überlassung verstrichen ist (am Termin selbst noch nicht). Ohne Zustellung läuft keine Frist. -/
theorem erloschen251a_anwesend :
    erloschen251a (argKalender .offen) true false none none none none false (kt 2026 12 1) = some .besteht ∧
    erloschen251a (argKalender .offen) true true none none none (some (kt 2026 12 10)) false (kt 2026 12 10) = some .nichtGeregelt ∧
    erloschen251a (argKalender .offen) true true none none none (some (kt 2026 12 10)) false (kt 2026 12 11) = some .besteht ∧
    erloschen251a (argKalender .offen) true true none none none (some (kt 2026 12 10)) true (kt 2026 12 11) = some .nichtGeregelt ∧
    erloschen251a (argKalender .offen) false false none none none none false (kt 2027 6 1) = some .nichtGeregelt ∧
    erloschen251a (argKalender .offen) false false (some (kt 2026 11 2)) none (some (kt 2026 11 10)) (some (kt 2026 12 10)) false
      (kt 2026 12 11) = some .besteht := by decide +kernel

/-- **§ 251a Abs 4 (Lesarten):** Zustellung am 2. November 2026, Vollzugsbeschwerde am 10. November, rechtskräftig entschieden am 1. Dezember. Neu: die Frist endet am 15. Dezember; Rest (sechs Tage): am 7. Dezember. Am 10. Dezember ohne Erklärung nach der ersten Lesart nicht erloschen, nach der zweiten erloschen (zusammen `offen`). Beschwerde nach dem rechnerischen Ende (am 17. November): keine Unterbrechung. Beschwerde vor der Zustellung: `none`. -/
theorem erloschen251a_lesarten :
    erklaerungsfrist251a .neu (argKalender .offen) (kt 2026 11 2) (some (kt 2026 11 10, kt 2026 12 1)) =
      some (Saeumnis55a.fristEnde56 .materiell (argKalender .offen) (kt 2026 12 1) 14) ∧
    erklaerungsfrist251a .rest (argKalender .offen) (kt 2026 11 2) (some (kt 2026 11 10, kt 2026 12 1)) =
      some (Saeumnis55a.fristEnde56 .materiell (argKalender .offen) (kt 2026 12 1) 6) ∧
    erloschenNach251a .neu (argKalender .offen) false false (some (kt 2026 11 2)) (some (kt 2026 11 10, kt 2026 12 1)) none none false
      (kt 2026 12 10) = some .nichtGeregelt ∧
    erloschenNach251a .rest (argKalender .offen) false false (some (kt 2026 11 2)) (some (kt 2026 11 10, kt 2026 12 1)) none none false
      (kt 2026 12 10) = some .besteht ∧
    erloschen251a (argKalender .offen) false false (some (kt 2026 11 2)) (some (kt 2026 11 10, kt 2026 12 1)) none none false
      (kt 2026 12 10) = some .offen ∧
    erloschen251a (argKalender .offen) false false (some (kt 2026 11 2)) (some (kt 2026 11 10, kt 2026 12 1)) none none false
      (kt 2026 12 16) = some .besteht ∧
    erloschen251a (argKalender .offen) false false (some (kt 2026 11 2)) (some (kt 2026 11 10, kt 2026 12 1)) none none false
      (kt 2026 12 7) = some .nichtGeregelt ∧
    erklaerungsfrist251a .neu (argKalender .offen) (kt 2026 11 2) (some (kt 2026 11 17, kt 2026 12 1)) =
      some (Saeumnis55a.fristEnde56 .materiell (argKalender .offen) (kt 2026 11 2) 14) ∧
    erklaerungsfrist251a .neu (argKalender .offen) (kt 2026 11 2) (some (kt 2026 11 16, kt 2026 12 1)) =
      some (Saeumnis55a.fristEnde56 .materiell (argKalender .offen) (kt 2026 12 1) 14) ∧
    erklaerungsfrist251a .rest (argKalender .offen) (kt 2026 11 2) (some (kt 2026 11 16, kt 2026 12 1)) =
      some (Saeumnis55a.fristEnde56 .materiell (argKalender .offen) (kt 2026 12 1) 0) ∧
    erklaerungsfrist251a .neu (argKalender .offen) (kt 2026 11 2) (some (kt 2026 11 1, kt 2026 12 1)) = none ∧
    erklaerungsfrist251a .neu (argKalender .offen) (kt 2026 11 2) (some (kt 2026 11 10, kt 2026 11 9)) = none := by decide +kernel

/-- **§ 251a Abs 4 (für alle Kalender, Zustellungen und Beschwerden):** Die neu beginnende Frist endet nie früher als die Restfrist. -/
theorem erklaerungsfrist251a_neu_nicht_frueher (k : Fristkalender) (z : KalenderTag) (b : Option (KalenderTag × KalenderTag))
    (e1 e2 : Ende) (h1 : erklaerungsfrist251a .rest k z b = some e1) (h2 : erklaerungsfrist251a .neu k z b = some e2) :
    e1.frueh ≤ e2.frueh := by
  rcases b with _ | ⟨e, r⟩
  · simp only [erklaerungsfrist251a, Option.some.injEq] at h1 h2
    subst h1; subst h2; exact Nat.le_refl _
  · simp only [erklaerungsfrist251a] at h1 h2
    by_cases c1 : (decide (e.val.toTag < z.val.toTag) || decide (r.val.toTag < e.val.toTag)) = true
    · simp [c1] at h1
    · by_cases c2 : z.val.toTag + 14 < e.val.toTag
      · simp only [c1, c2, ite_true, ite_false, Bool.false_eq_true, Option.some.injEq] at h1 h2
        subst h1; subst h2; exact Nat.le_refl _
      · simp only [c1, c2, ite_false, Bool.false_eq_true, Option.some.injEq] at h1 h2
        subst h1; subst h2
        simp only [Saeumnis55a.fristEnde56, Fristart78.ende78]
        have hez : z.val.toTag ≤ e.val.toTag := by simp at c1; omega
        have hle : r.val.toTag + (z.val.toTag + 14 - e.val.toTag) ≤ r.val.toTag + 14 := by omega
        exact (Grundlagen.Fristende.ende_mono Grundlagen.Fristende.Regel.zivilrecht k (r.val.toTag + (z.val.toTag + 14 - e.val.toTag)) (r.val.toTag + 14)
          hle).1

/-- **§ 252 mit RS0003780:** Eine Maschine, die dem Betrieb auf der Liegenschaft gewidmet ist und dem Liegenschaftseigentümer gehört, ist Zubehör; gehört sie einem Miteigentümer der Liegenschaft, ebenso (ohne RS0003780 bliebe es `offen`); mit Anmerkung nach § 297a ABGB nicht. Ein Zuwachs (Bestandteil) ist nach dem Wortlaut Zugehör, nach der Rechtsprechung nicht (`offen`). -/
theorem zubehoer252_beispiele :
    zubehoer252 ⟨false, true, false, true, true⟩ false false = .ja ∧
    zubehoer252 ⟨false, true, false, true, false⟩ true false = .ja ∧
    zubehoer252 ⟨false, true, false, true, false⟩ false false = .offen ∧
    zubehoer252 ⟨false, true, false, true, true⟩ false true = .nein ∧
    zubehoer252 ⟨true, false, true, true, true⟩ false false = .offen ∧
    zubehoer252 ⟨false, false, false, true, true⟩ false false = .nein := by decide

/-- **§ 252 wie § 140 Abs 3 (für alle Verbindungen, Miteigentum und Anmerkungen):** Ist die Sache nach § 252 EO genau dann Zubehör, wenn sie es nach § 140 Abs 3 EO ist? Ja: beide rechnen über `ABGB.SachenBeweglichkeit.istZugehoerMit294`, auch beim Miteigentümer der Liegenschaft (RS0003780). -/
theorem zubehoer252_wie_140 (v : ABGB.SachenBeweglichkeit.Verbindung294) (mit m : Bool) :
    zubehoer252 v mit m = Schaetzung140.zubehoer140 v mit m := rfl

/-- **Rechtssätze zu § 252 (Fortdauer):** Laufender und vorübergehend stillgelegter Betrieb: Zubehör dauert fort, bis es umgewidmet oder entfernt ist. Dauernd stillgelegt ohne neue Widmung und ohne Entfernung: nach RS0003689 nicht mehr, nach RS0003718 noch (zusammen `offen`). -/
theorem fortdauer252_beispiele :
    fortdauer252 .laufend .nein false = .ja ∧ fortdauer252 .voruebergehendStillgelegt .nein false = .ja ∧
    fortdauer252 .laufend .ja false = .nein ∧ fortdauer252 .laufend .nein true = .nein ∧
    fortdauerNach252 .dauerndEndet .dauerndStillgelegt .nein false = .nein ∧
    fortdauerNach252 .entfernungEntscheidet .dauerndStillgelegt .nein false = .ja ∧
    fortdauer252 .dauerndStillgelegt .nein false = .offen ∧ fortdauer252 .dauerndStillgelegt .ja false = .nein ∧
    fortdauer252 .dauerndStillgelegt .nein true = .nein ∧ fortdauer252 .laufend .offen false = .offen := by decide

/-- **§ 252 Abs 1 und 2:** Zubehör auf der Liegenschaft ist der abgesonderten Exekution entzogen, beim Superädifikat bleibt es `offen`; Zubehör von Bergwerk, Schiff und Floß ebenso entzogen; was nicht auf der Liegenschaft ist oder kein Zubehör ist, regelt § 252 nicht. -/
theorem abgesondert252_beispiele :
    abgesondert252 (.liegenschaft .liegenschaft true) .ja = .ausgeschlossen ∧
    abgesondert252 (.liegenschaft .liegenschaft true) .nein = .nichtGeregelt ∧
    abgesondert252 (.liegenschaft .liegenschaft true) .offen = .offen ∧
    abgesondert252 (.liegenschaft .liegenschaft false) .ja = .nichtGeregelt ∧
    abgesondert252 (.liegenschaft .superaedifikat true) .ja = .offen ∧
    abgesondert252 (.liegenschaft .superaedifikat true) .nein = .nichtGeregelt ∧
    abgesondert252 .bergwerk .ja = .ausgeschlossen ∧ abgesondert252 .schiff .ja = .ausgeschlossen ∧
    abgesondert252 .floss .ja = .ausgeschlossen ∧ abgesondert252 .floss .nein = .nichtGeregelt ∧
    abgesondert252 .keine .ja = .nichtGeregelt := by decide

/-- **§ 252 wie § 131 (für alle Gegenstände und Wertungen):** Auf der Liegenschaft rechnet § 252 Abs 1 wie `Zwangsverwaltung97.liegenschaft131` mit offener abweichender Bestimmung: was bei der Liegenschaft gilt, gilt bei Anteil, Superädifikat und Baurecht nur `offen`. -/
theorem abgesondert252_wie_131 (g : Gegenstand97) (z : Wertung) :
    abgesondert252 (.liegenschaft g true) z = Zwangsverwaltung97.liegenschaft131 .offen g (ausschlussWenn z) := by
  cases g <;> cases z <;> rfl

end AustrianLawLean.EO.Unpfaendbar250
