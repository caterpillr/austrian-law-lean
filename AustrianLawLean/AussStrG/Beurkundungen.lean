import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.NO.Beurkundung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Beurkundungen: Amtsbestätigungen, Zeugnisse, Beglaubigungen (§§ 186 bis 191, 206, 207b, 207l AußStrG)

Amtsbestätigung und Gesetzeszeugnis (§ 186), Beglaubigung von Abschriften und Ausdrucken (§ 187), von Unterschriften (§ 188), Überbeglaubigung (§ 189), Übersetzungen (§ 190) und die Zuständigkeit für Einwände gegen die Authentizität einer öffentlichen Urkunde (§ 191). **Ab wann:** §§ 186 und 190 Abs 2 gelten seit 1. Jänner 2005 im heutigen Wortlaut (§ 206). §§ 187 bis 189 und § 190 Abs 1 lauten seit 1. Jänner 2010 neu und sind auf Beglaubigungen nach diesem Tag anzuwenden (§ 207b); § 188 Abs 2 gilt im heutigen Wortlaut seit 1. Juli 2016 (§ 207l), davor verwies er auf das Signaturgesetz. § 191 gilt seit 17. August 2015 und ist anzuwenden, wenn der Verstorbene an oder nach diesem Tag gestorben ist (§ 207k Abs 3); Eingabe ist der Todestag.

**Die eine Funktion, die über das zeitliche Regime der §§ 186 bis 190 entscheidet, ist `beurkundungsRecht`.** Sie verwendet `Geltung.stand` und ergänzt nur den 1. Jänner 2010, für den der Wortlaut offen bleibt. § 191 knüpft an den Todestag und geht direkt über `Geltung.stand`.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 186 (`NOR40046814`), § 187 (`NOR40072367`), § 188 (`NOR40182060`), § 189 (`NOR40072369`), § 190 (`NOR40072370`), § 191 (`NOR40173174`), § 206 (`NOR40046834`), § 207b (`NOR40095165`), § 207k (`NOR40173175`), § 207l (`NOR40182061`). Vorfassungen, gelesen am 23. Dezember 2026 und verglichen (bis 31. Dezember 2009): § 187 (`NOR40046815`, alt), § 188 (`NOR40046816`, alt; von 1. Jänner 2010 bis 30. Juni 2016: `NOR40072368`), § 189 (`NOR40046817`, alt), § 190 (`NOR40046818`, alt).

Zitate:
* **§ 186 AußStrG:**
  * § 186 Abs 1: „Auf Antrag sind den Parteien Amtsbestätigungen über aktenmäßig bei Gericht bekannte Tatsachen auszustellen.“
  * § 186 Abs 2: „Zeugnisse über den Wortlaut gesetzlicher Bestimmungen, die in der Republik Österreich in Geltung stehen oder gestanden sind, hat das Bundesministerium für Justiz Personen zu erteilen, die eines solchen Zeugnisses zur Verfolgung oder Verteidigung ihrer Rechte im Ausland bedürfen.“
* **§ 187 AußStrG:**
  * § 187 Abs 1 Satz 1: „Auf Antrag ist die Übereinstimmung der vorgelegten, für das Gericht - nach Maßgabe seiner technischen Ausstattung - auch eindeutig lesbaren“
  * § 187 Abs 1 Z 1: „Papierurkunde mit deren elektronischer oder sonstiger Abschrift (Kopie) oder“
  * § 187 Abs 1 Z 2: „elektronischen Urkunde mit deren Papierausdruck“
  * § 187 Abs 1 Schlussteil Satz 1: „durch einen Beglaubigungsvermerk zu bestätigen.“
  * § 187 Abs 1 Schlussteil Satz 2: „Dieser ist entsprechend dem Antrag entweder auf der bei Gericht angefertigten oder genau geprüften Papierabschrift oder sonstigen Papierkopie der Papierurkunde beziehungsweise auf dem bei Gericht angefertigten Papierausdruck der elektronischen Urkunde anzubringen (beglaubigte Papierabschrift) oder - nach Maßgabe der technischen und personellen Möglichkeiten - der elektronischen Abschrift einer Papierurkunde beizufügen (beglaubigte elektronische Abschrift).“
  * § 187 Abs 2 Satz 1: „Im Beglaubigungsvermerk sind jedenfalls anzuführen“
  * § 187 Abs 2 Z 1: „Ort und Tag der Beglaubigung;“
  * § 187 Abs 2 Z 2: „ob die vorgewiesene Urkunde eine Papierurkunde oder elektronische Urkunde, eine Urschrift, Ausfertigung, Abschrift, eine sonstige Kopie oder ein Ausdruck ist;“
  * § 187 Abs 2 Z 3: „ob die Kopie, die Abschrift oder der Ausdruck die ganze Urkunde oder nur einen Teil davon wiedergibt.“
  * § 187 Abs 3 Satz 1: „Ergeben sich die folgenden Umstände nicht ohnehin eindeutig aus der Kopie, der Abschrift oder dem Ausdruck, so ist weiters anzuführen,“
  * § 187 Abs 3 Z 1: „ob und mit welchen Signaturen, Sicherheitsmerkmalen oder Stampiglien die Urkunde versehen ist;“
  * § 187 Abs 3 Z 2: „gegebenenfalls, dass sie zerrissen oder sonst nach ihrer äußeren Form auffallend bedenklich ist;“
  * § 187 Abs 3 Z 3: „gegebenenfalls, dass in ihr Stellen erkennbar geändert, durchgestrichen, eingeschaltet oder am Rand hinzugesetzt sind.“
  * § 187 Abs 4 Satz 1: „Beglaubigte Abschriften sind mit Zustimmung der Partei in das Beglaubigungsarchiv der Justiz einzustellen.“
  * § 187 Abs 4 Satz 2: „Die Berechtigung zur Einsicht in die in das Beglaubigungsarchiv der Justiz eingestellten beglaubigten elektronischen Abschriften kommt dem Antragsteller und den von ihm ermächtigten Personen zu.“
  * § 187 Abs 4 Satz 3: „Diesen ist gemäß § 91b Abs. 2 GOG Zugang zu den Urkunden zu gewähren.“
  * § 187 Abs 5: „Im Übrigen sind die §§ 91b und 91d GOG anzuwenden.“
* **§ 188 AußStrG:**
  * § 188 Abs 1 Satz 1: „Auf Antrag ist die Echtheit einer händischen Unterschrift (firmenmäßigen Zeichnung) oder eines Handzeichens auf einer Papierurkunde oder - nach Maßgabe der technischen und personellen Möglichkeiten - die Echtheit einer elektronischen Signatur (firmenmäßigen Zeichnung) auf einer elektronisch errichteten Urkunde durch einen Beglaubigungsvermerk zu bestätigen, wenn der Antragsteller“
  * § 188 Abs 1 Z 1: „seine Identität und gegebenenfalls auch sein Geburtsdatum durch eines der im § 55 Notariatsordnung genannten Mittel ausweist und“
  * § 188 Abs 1 Z 2: „im Falle der Verwendung einer elektronischen Signatur auch nachweist, dass die elektronische Signatur ihm zugeordnet ist, und“
  * § 188 Abs 1 Z 3: „er die Unterschrift oder das Handzeichen beziehungsweise die Signatur vor Gericht setzt oder ausdrücklich anerkennt, dass die Unterschrift oder das Handzeichen oder die Signatur von ihm stammt.“
  * § 188 Abs 1 Schlussteil Satz 1: „Der Beglaubigungsvermerk ist entsprechend dem Antrag entweder auf der Papierurkunde (beglaubigte Papierurkunde) anzubringen oder der elektronischen Urkunde beizufügen (beglaubigte elektronische Urkunde).“
  * § 188 Abs 1 Schlussteil Satz 2: „Im Falle elektronisch unterfertigter Urkunden hat die Beglaubigung der Unterschrift in elektronischer Form unter Verwendung der elektronischen Signatur der Justiz zu erfolgen.“
  * § 188 Abs 1 Schlussteil Satz 3: „Die beglaubigten Urkunden sind mit Zustimmung der Partei in das Beglaubigungsarchiv der Justiz einzustellen.“
  * § 188 Abs 1 Schlussteil Satz 4: „Falls der Antragsteller nicht anderes bestimmt, sind die Urkunden im Beglaubigungsarchiv der Justiz mindestens zehn Jahre aufzubewahren.“
  * § 188 Abs 2: „Sämtliche nach den Bestimmungen dieses Hauptstückes beglaubigten elektronischen Signaturen entfalten auch die Rechtswirkungen der Schriftlichkeit im Sinne des § 886 ABGB; § 4 Abs. 2 SVG ist insoweit nicht anzuwenden.“
  * § 188 Abs 3 Satz 1: „Über die Beglaubigung ist ein gerichtliches Protokoll aufzunehmen, das den Ausweis mit Ausstellungsdatum und ausstellender Behörde und den Gegenstand der Urkunde zu bezeichnen hat.“
  * § 188 Abs 3 Satz 2: „Das Protokoll ist vom Antragsteller zu unterschreiben.“
  * § 188 Abs 3 Satz 3: „Kann der Antragsteller nicht schreiben, so hat er - unter Beiziehung zweier Zeugen, von denen einer den Namen des Unterzeichneten beisetzt - dem Protokoll sein Handzeichen beizufügen.“
  * § 188 Abs 4 Satz 1: „Der Beglaubigungsvermerk hat den Vor- und Familiennamen sowie die Anschrift des Antragstellers zu enthalten.“
  * § 188 Abs 4 Satz 2: „Auf Verlangen des Antragstellers, in Grundbuchssachen auch von Amts wegen, ist der Tag - auf besonderen Wunsch auch der Ort - seiner Geburt in den Beglaubigungsvermerk aufzunehmen.“
  * § 188 Abs 4 Satz 3: „Auf die Aufnahme in das Beglaubigungsarchiv der Justiz ist im Beglaubigungsvermerk hinzuweisen.“
  * § 188 Abs 4 Satz 4: „Das Protokoll kann sich auf einen Hinweis über die Aufnahme in das Beglaubigungsarchiv beschränken, wenn auch der Identitätsnachweis des Antragstellers in elektronischer Form (insbesondere eingescannt) aufbewahrt werden kann.“
  * § 188 Abs 5 Satz 1: „Die Berechtigung zur Einsicht in die in das Beglaubigungsarchiv der Justiz eingestellten beglaubigten Urkunden kommt dem Antragsteller und den von ihm ermächtigten Personen zu.“
  * § 188 Abs 5 Satz 2: „Diesen ist gemäß § 91b Abs. 2 GOG Zugang zu den Urkunden zu gewähren.“
  * § 188 Abs 6: „Im Übrigen sind die §§ 91b und 91d GOG anzuwenden.“
  * § 188 Abs 7: „Von den Gerichten ausgestellte öffentliche Urkunden, die den Namen des gerichtlichen Entscheidungsorgans enthalten, sind durch Beifügung der elektronischen Signatur der Justiz zu beglaubigen.“
  * § 188 Abs 8 Satz 1: „Der Bundesminister für Justiz wird ermächtigt, mit Verordnung nähere Regelungen festzulegen für“
  * § 188 Abs 8 Z 1: „die händische und die elektronische Beglaubigung von Unterschriften (Abs. 1 bis 5) und gerichtlichen Urkunden (Abs. 7), die Beglaubigung von Abschriften und Ausdrucken (§ 187) sowie die Überbeglaubigung (§ 189) jeweils durch Richter oder die hiezu bestimmten Beamten des Fachdienstes,“
  * § 188 Abs 8 Z 2: „die Form und Gestaltung der Beglaubigungsvermerke und der Registerführung.“
* **§ 189 AußStrG:**
  * § 189 Satz 1: „Auf Antrag hat der Präsident des Landesgerichts öffentliche Urkunden, die Gerichte oder Notare seines Sprengels ausgestellt haben, durch Bestätigung der Echtheit der Unterschrift und gegebenenfalls des Siegels des Ausstellers zu beglaubigen.“
  * § 189 Satz 2: „Die Bestätigung der Authentizität und Integrität der elektronischen Signatur der Justiz erfolgt durch die Beglaubigung im Wege der sicheren elektronischen Signatur.“
  * § 189 Satz 3: „§ 188 gilt sinngemäß.“
* **§ 190 AußStrG:**
  * § 190 Abs 1 Satz 1: „Die genaue Übereinstimmung einer Übersetzung mit dem Original ist von einem allgemein beeideten und gerichtlich zertifizierten Dolmetsch unter Beifügung des Datums der Übersetzung, der Unterschrift und des Siegels des Dolmetsches (§§ 14, 8 Abs. 5 SDG) zu beglaubigen.“
  * § 190 Abs 1 Satz 2: „Der Bundesminister für Justiz wird ermächtigt, mit Verordnung nähere Regelungen über Form und Gestaltung derartiger Übersetzungen sowie der Beglaubigungsvermerke zu erlassen.“
  * § 190 Abs 2: „Kann ein allgemein beeideter und gerichtlich zertifizierter Dolmetsch nicht beigezogen werden, so hat das Gericht eine dazu befähigte Person als Dolmetsch zu beeiden.“
* **§ 191 AußStrG:**
  * § 191: „Über Einwände gegen die Authentizität einer öffentlichen Urkunde nach Art. 59 Abs. 2 EuErbVO ist nach den Bestimmungen dieses Bundesgesetzes zu entscheiden.“
* **§ 206 AußStrG:**
  * § 206: „Die Bestimmungen über Beurkundungen (§§ 186 bis 190) sind auf alle Beurkundungen anzuwenden, die nach dem In-Kraft-Treten dieses Bundesgesetzes vorgenommen werden.“
* **§ 207b AußStrG:**
  * § 207b: „§§ 187, 188, 189 und 190 Abs. 1 jeweils in der Fassung des Bundesgesetzes BGBl. I Nr. 164/2005 treten mit 1. Jänner 2010 in Kraft und sind auf Beglaubigungen anzuwenden, die nach dem 1. Jänner 2010 erfolgen.“
* **§ 207k AußStrG:**
  * § 207k Abs 3: „§§ 143 Abs. 2, 147 Abs. 4, 150, 153, 154 Abs. 1, 160a, 165 Abs. 1 Z 6 und 7, 181a, 181b, 182 Abs. 4, 182a, 184 Abs. 1 erster Satz, 184a und 191 in der Fassung des ErbRÄG 2015 treten mit 17. August 2015 in Kraft und sind anzuwenden, wenn der Verstorbene an oder nach diesem Tag gestorben ist.“
* **§ 207l AußStrG:**
  * § 207l: „§ 188 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 50/2016 tritt mit 1. Juli 2016 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (RIS Justiz, Norm ‚AußStrG §186‘ bis ‚§191‘, bei § 187 alle 12 Treffer; dazu Volltextsuche in den Entscheidungstexten nach ‚§ 186 AußStrG‘ und ‚§ 188 AußStrG‘; VfGH je Paragraf: keine Treffer; VwGH nur zu § 188: keine Treffer, sonst nicht abgefragt).

* § 186, OGH **RS0008645** (`ECLI:AT:OGH0002:1991:RS0008645`, 1Ob510/91; 3Ob324/97m; 1998-03-11), zu § 281 AußStrG 1854: »Bei der gemäß § 281 AußStrG über Antrag zu verfügenden Ausstellung von Amtszeugnisses über aktenmäßig bekannte Tatsachen durch das Gericht handelt es sich um eine Angelegenheit des Verfahrens außer Streitsachen, selbst wenn diese Tatsachen, deren Bestätigung begehrt wird, in Akten festgehalten sind, die kein außerstreitiges Verfahren zum Gegestand haben.« Einordnung: nicht modelliert (Zuständigkeit); OGH 8 Ob 48/25d wendet das auf § 186 an.
* § 186, OGH 8 Ob 48/25d (`ECLI:AT:OGH0002:2025:0080OB00048.25D.0328.000`, 28. März 2025, Zurückweisung, ohne Rechtssatz): »Die Ausstellung einer Amtsbestätigung nach § 186 AußStrG ist nach der Rechtsprechung des Obersten Gerichtshofs auf eine reine Beurkundungstätigkeit reduziert; setzt die Bestätigung eine rechtliche Qualifikation (bzw Subsumtion) voraus, hat sie zu unterbleiben« (dort: Überschuldung). Einordnung: `bestaetigung186`.
* § 186, OGH 6 Ob 30/08t (`ECLI:AT:OGH0002:2008:0060OB00030.08T.0508.000`, ohne Rechtssatz): »Nach dieser Bestimmung, die § 281 AußStrG 1854 entspricht, hat nämlich zwar der Antragsteller ein über das bloße Informationsbedürfnis hinaus gehendes rechtliches Interesse an der Ausstellung einer derartigen Amtsbestätigung zu behaupten und zu bescheinigen« (in einem Obsorgefall). Einordnung: `bestaetigung186`, siehe Spannungen.
* § 186, OGH **RS0008643** (`ECLI:AT:OGH0002:1992:RS0008643`, 1Ob553/92; 6Ob30/08t), zu § 281 AußStrG 1854: »Das Begehren auf Ausstellung eines Amtszeugnisses gemäß § 281 AußStrG bedarf eines ausreichenden rechtlichen Interesses, das über das bloße Informationsbedürfnis hinausgeht und behauptet und bescheinigt werden muss.« Einordnung: Lesart, siehe oben.
* § 186, OGH **RS0008644** (`ECLI:AT:OGH0002:1985:RS0008644`), zu § 281 AußStrG 1854: »Durch eine Amtsbestätigung nach § 281 AußStrG kann ein der Rechtskraft fähiger Ausspruch über einen strittigen Rechtsschutzantrag nicht erfolgen.« Einordnung: nicht modelliert (Wirkung der Bestätigung).
* § 186, OGH **RS0122835** (`ECLI:AT:OGH0002:2007:RS0122835`, 10Ob3/07z; 2Ob243/07k; 1Ob241/11i): »Die Ausstellung einer Amtsbestätigung für die erbsantrittserklärten Erben gemäß § 172 AußStrG ist gänzlich an den Gerichtskommissär ausgelagert, eine Ausstellung durch das Gericht ist nicht vorgesehen.« Einordnung: `bestaetigung186` (Ausgang für den Gerichtskommissär); § 172 selbst: Paket 7.
* § 186 Abs 2, OGH **RS0129392** (`ECLI:AT:OGH0002:2014:RS0129392`, 6Ob79/14g; 6Ob97/14d): »Die österreichische Rechtsgrundlage für eine Widerrechtlichkeitsbescheiningung nach Art 15 HKÜ liegt in § 4 Abs 2 DG‑HKÜ, § 186 Abs 2 AußStrG. Derartige Bescheinigungen sind vom Bundesministerium für Justiz auszustellen.« Einordnung: nicht modelliert (Kindesentführung, keine Bescheinigung über den Gesetzeswortlaut).
* § 186, OGH **RS0127991** (`ECLI:AT:OGH0002:2012:RS0127991`, 8Ob62/12v ua): Kein Anspruch auf Bestätigung der Pflegeelterneigenschaft. »Ein Anspruch auf „Bestätigung bzw Feststellung der Pflegeelterneigenschaft“ kann weder aus § 186 ABGB noch aus § 186 AußStrG abgeleitet werden.« Einordnung: Fall des Merkmals rechtliche Qualifikation in `bestaetigung186`.
* § 188, OGH 7 Ob 91/06t (`ECLI:AT:OGH0002:2006:0070OB00091.06T.0426.000`, Zurückweisung, ohne Rechtssatz, zur Fassung 2005): »Die Urkundsbeamtin bei der Beglaubigung hatte nur zu bestätigen, dass die geleistete Unterschrift vom Unterschrift Leistenden stammt (§ 188 AußStrG). Die willensmäßige Übereinstimmung des Inhaltes dieser Urkunde kann daraus daher nicht abgeleitet werden.« Einordnung: `vermerkBestaetigt`.
* § 188, OGH 5 Ob 14/08g (`ECLI:AT:OGH0002:2008:0050OB00014.08G.0415.000`): Ungeachtet § 188 AußStrG braucht es in Grundbuchssachen nach § 27 Abs 2 GBG kein Geburtsdatum eines Parteienvertreters. Einordnung: nicht modelliert, betrifft das Grundbuchsrecht, nicht den Inhalt des Vermerks.
* § 188, OGH 6 Ob 92/19a und 6 Ob 232/24x: Beglaubigungen ausländischer Rechtsanwälte bzw Notare im Firmenbuchverfahren. Einordnung: nicht modelliert (Anerkennung ausländischer Beglaubigungen, Firmenbuchrecht).
* § 190, OGH **RS0129390** (`ECLI:AT:OGH0002:2014:RS0129390`, 6Ob224/13d): »Das Gesetz schließt nicht kategorisch aus, dass ein Parteienvertreter in einem Verfahren von ihm selbst übersetzte und beglaubigte Urkunden vorlegte.« Einordnung: nicht modelliert (Beweiswürdigung).
* §§ 187 bis 191, Rechtssätze zum AußStrG 1854 (Pflegschaftsgenehmigung: RS0008447, RS0008437, RS0049204, RS0006054, RS0008448, RS0116470, RS0116439, RS0008438, RS0008436, RS0008443 ua.; Eheschließung: RS0008452, RS0008455, RS0086422, RS0008454): zu den Paragrafen mit diesen Nummern im alten Außerstreitpatent, nicht einschlägig.

## Spannungen

### Amtsbestätigung: Rechtliches Interesse (§ 186 Abs 1, sonstige)
**Art:** Ergänzung

§ 186 Abs 1 verlangt nur einen Antrag einer Partei und eine aktenmäßig bekannte Tatsache. OGH 6 Ob 30/08t verlangt wie RS0008643 zum alten Recht ein bescheinigtes rechtliches Interesse. Wo das Interesse nicht feststeht, gibt das Modell darum ‚offen‘; steht es fest, stimmen beide überein.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 207b lässt die neuen §§ 187 bis 190 Abs 1 mit dem 1. Jänner 2010 in Kraft treten, wendet sie aber auf Beglaubigungen ‚nach dem‘ 1. Jänner 2010 an. Was am 1. Jänner 2010 selbst gilt, bleibt offen.
* § 206 spricht von Beurkundungen ‚nach dem In-Kraft-Treten‘. Lesart: der 1. Jänner 2005 zählt schon, weil das Gesetz mit Beginn dieses Tages gilt.
* Ob der Ort der Geburt ohne Verlangen nach dem Tag und außerhalb der Grundbuchssachen aufgenommen wird, sagt Abs 4 nicht (`fehlt188`: offen, sofern sonst nichts fehlt).
* Ob ein nach § 188 Abs 4 Satz 4 auf den Hinweis beschränktes Protokoll zu unterschreiben ist (Abs 3 Satz 2), sagt Satz 4 nicht.
* Beim nach § 190 Abs 2 beeideten Dolmetsch ist offen, ob ein Siegel beizusetzen ist.

## Befunde

* **Die Beglaubigung sagt nichts über den Vertrag** (`ausstr_vermerkBestaetigt_nicht_den_willen`): Sie bestätigt die Echtheit der Unterschrift, nicht den Willen und nicht die Gültigkeit.
* **Gericht und Notar verlangen nicht dasselbe** (`ausstr_gericht_ohne_erklaerung`): § 79 Abs 1 Z 2 NO verlangt die Erklärung, den Inhalt zu kennen und frei von Zwang zu unterfertigen; § 188 nicht.
* **Grundbuch** (`ausstr_grundbuch_vermerk_mit_geburtstag`): In Grundbuchssachen verlangt § 188 Abs 4 den Tag der Geburt, den § 31 Abs 1 GBG für die Parteien im Beglaubigungsvermerk braucht (für Parteienvertreter nicht, OGH 5 Ob 14/08g).
* **Die Bestimmungen davor** waren für Unterschriften nur auf Papier, mit Handzeichen als Wahlmöglichkeit auch für Schreibkundige (`ausstr_handzeichen_vor_2010_waehlbar`).

## Annahmen

* ‚Gegebenenfalls auch sein Geburtsdatum‘ (§ 188 Abs 1 Z 1): nur wenn der Tag der Geburt in den Vermerk kommt (Lesart).
* Die zehn Jahre der Aufbewahrung zählen ab dem Tag der Einstellung in das Archiv; der Jahrestag zählt noch (§ 902 ABGB).
* Fehlt bei einer Vorschrift mit ‚ist … zu bestätigen, wenn‘ eine Voraussetzung, ist nicht zu bestätigen; schweigt der Text zu einem Fall, ist er nicht geregelt.

## Nicht modelliert

@nicht-modelliert p187/abs5: Verweis auf §§ 91b und 91d GOG (Urkundenarchiv), nicht in diesem Modell.
@nicht-modelliert p187/abs4/satz3: Zugang nach § 91b Abs 2 GOG, Ausführung der Einsicht im GOG.
@nicht-modelliert p188/abs5/satz2: Zugang nach § 91b Abs 2 GOG, Ausführung der Einsicht im GOG.
@nicht-modelliert p188/abs6: Verweis auf §§ 91b und 91d GOG, nicht in diesem Modell.
@nicht-modelliert p188/abs8/satz1: Verordnungsermächtigung an die Bundesministerin oder den Bundesminister für Justiz.
@nicht-modelliert p188/abs8/z1: Gegenstand der Verordnungsermächtigung, ohne eigene Regel.
@nicht-modelliert p188/abs8/z2: Gegenstand der Verordnungsermächtigung, ohne eigene Regel.
@nicht-modelliert p189/t1/satz3: ‚§ 188 gilt sinngemäß‘: welche Regeln des § 188 auf eine Bestätigung der Echtheit einer Unterschrift eines Gerichts oder Notars passen (Protokoll, Vermerk, Archiv), sagt der Text nicht.
@nicht-modelliert p190/abs1/satz2: Verordnungsermächtigung.

* Nachweise nach § 55 NO im Einzelnen (Eingabe), Rechtsmittel gegen die Verweigerung (allgemeine Regeln des Außerstreitverfahrens), Gebühren (Gerichtsgebührengesetz), ausländische Urkunden und Apostille, die Art 59 EuErbVO selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 186 bis 191, 206, 207b, 207l AußStrG (Amtsbestätigung, Zeugnis, Beglaubigung von Abschriften und Unterschriften, Übersetzung, Überbeglaubigung), OGH 8 Ob 48/25d, 7 Ob 91/06t | `ausstr_vermerkBestaetigt_nicht_den_willen`, `ausstr_gericht_ohne_erklaerung`, `ausstr_beurkundung_grenzen`

namespace AustrianLawLean.AussStrG.Beurkundungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AussStrG.Geltung
open AustrianLawLean.NO.Beurkundung (Urkundenform)

/-! ## Zeitliches Regime -/

/-- **§§ 206, 207b, 207l:** Welches Recht gilt für eine Beurkundung dieses Tages? `none`: der Wortlaut lässt es offen (1. Jänner 2010, §§ 187 bis 190 Abs 1: in Kraft getreten, anzuwenden aber nur auf Beglaubigungen ‚nach‘ diesem Tag).
    Die einzige Funktion, die hier über das Regime entscheidet; außer für diesen Tag folgt sie `Geltung.stand`.
    * @key 20003047/p206/t1
    * @key 20003047/p207b/t1
    * @key 20003047/p207l/t1 -/
def beurkundungsRecht (paragraph absatz : Nat) (tag : Datum) : Option Stand :=
  if tag = ⟨2010, 1, 1⟩ && (paragraph == 187 || paragraph == 188 || paragraph == 189 || (paragraph == 190 && absatz == 1)) then none
  else some (stand paragraph absatz tag)

/-! ## § 186: Amtsbestätigungen und Zeugnisse -/

/-- Antrag auf eine Amtsbestätigung. -/
structure Antrag186 where
  /-- Ein Antrag liegt vor. -/
  antrag : Bool
  /-- Antragsteller ist Partei (‚den Parteien‘). -/
  partei : Bool
  /-- Die Tatsache ist bei Gericht aktenmäßig bekannt. -/
  aktenmaessigBekannt : Wertung := .offen
  /-- Die Bestätigung setzte eine rechtliche Qualifikation voraus (OGH 8 Ob 48/25d). -/
  rechtlicheQualifikation : Wertung := .offen
  /-- Gewollt ist die Vertretung der Verlassenschaft durch die erbantrittserklärten Erben (§ 172; OGH RS0122835). -/
  vertretungNach810 : Bool
  /-- Ein über das bloße Informationsbedürfnis hinausgehendes rechtliches Interesse (vom Wortlaut nicht verlangt; OGH 6 Ob 30/08t). -/
  rechtlichesInteresse : Wertung := .offen

/-- Ergebnis des Antrags nach § 186 Abs 1. -/
inductive Bestaetigung186 where
  /-- Die Amtsbestätigung ist auszustellen. -/
  | auszustellen
  /-- Sie ist nicht auszustellen. -/
  | nichtAuszustellen
  /-- Das Gericht stellt sie nicht aus, sondern der Gerichtskommissär (§ 172). -/
  | gerichtskommissaer
  /-- § 186 Abs 1 sagt zu Nichtparteien nichts. -/
  | nichtGeregelt
  /-- Eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 186 Abs 1:** Ist die Amtsbestätigung auszustellen? Nur auf Antrag einer Partei und nur über aktenmäßig bekannte Tatsachen, ohne rechtliche Qualifikation (OGH 8 Ob 48/25d). Ohne rechtliches Interesse gehen Wortlaut (auszustellen) und OGH 6 Ob 30/08t (nicht) auseinander: offen. `none` vor dem 1. Jänner 2005.
    * @key 20003047/p186/abs1 -/
def bestaetigung186 (tag : Datum) (a : Antrag186) : Option Bestaetigung186 :=
  nurGeltend 186 1 tag
    (if !a.partei then .nichtGeregelt
    else if !a.antrag then .nichtAuszustellen
    else if a.vertretungNach810 then .gerichtskommissaer
    else if a.aktenmaessigBekannt = .nein || a.rechtlicheQualifikation = .ja then .nichtAuszustellen
    else if a.aktenmaessigBekannt = .offen || a.rechtlicheQualifikation = .offen || a.rechtlichesInteresse != .ja then .offen
    else .auszustellen)

/-- **§ 186 Abs 2:** Muss das Bundesministerium für Justiz ein Zeugnis über den Wortlaut erteilen? Wenn die Bestimmung in Österreich in Geltung steht oder gestanden ist und die Person es zur Verfolgung oder Verteidigung ihrer Rechte im Ausland braucht; sonst sagt der Absatz nichts. `none` vor dem 1. Jänner 2005.
    * @key 20003047/p186/abs2 -/
def zeugnis186 (tag : Datum) (stehtInGeltung istInGeltungGestanden : Bool) (zurVerfolgung zurVerteidigung : Wertung) : Option Ausgang :=
  nurGeltend 186 2 tag
    (if !(stehtInGeltung || istInGeltungGestanden) then .nichtGeregelt
    else if zurVerfolgung = .ja || zurVerteidigung = .ja then .besteht
    else if zurVerfolgung = .offen || zurVerteidigung = .offen then .offen
    else .nichtGeregelt)

/-! ## § 187: Beglaubigung von Abschriften und Ausdrucken -/

/-- Antrag auf Beglaubigung einer Abschrift oder eines Ausdrucks. -/
structure Abschrift187 where
  /-- Ein Antrag liegt vor. -/
  antrag : Bool
  /-- Form der vorgelegten Urkunde. -/
  vorlage : Urkundenform
  /-- Gewünschte Form der beglaubigten Kopie. -/
  ziel : Urkundenform
  /-- Die Vorlage ist für das Gericht (nach seiner technischen Ausstattung) eindeutig lesbar. -/
  lesbar : Wertung := .offen
  /-- Technische und personelle Möglichkeiten für eine elektronische Abschrift. -/
  elektronischMoeglich : Wertung := .offen
  /-- Die Papierkopie oder der Papierausdruck wurde bei Gericht angefertigt. -/
  beiGerichtAngefertigt : Bool
  /-- Die Papierkopie wurde bei Gericht genau geprüft. -/
  genauGeprueft : Bool

/-- **§ 187 Abs 1:** Ist die Übereinstimmung zu bestätigen? Papier zu Papier oder elektronisch (nach Maßgabe der Möglichkeiten), elektronisch zu Papier. Der Vermerk kommt auf die bei Gericht angefertigte oder genau geprüfte Papierkopie einer Papierurkunde oder auf den bei Gericht angefertigten Ausdruck einer elektronischen Urkunde (Schlussteil Satz 2). Elektronisch zu elektronisch nennt der Text nicht; die Fassung bis 2009 spricht nur von Abschrift oder Kopie einer Urkunde, das Modell rechnet dort Papier zu Papier.
    * @key 20003047/p187/abs1/satz1
    * @key 20003047/p187/abs1/z1
    * @key 20003047/p187/abs1/z2
    * @key 20003047/p187/abs1/s1/satz1
    * @key 20003047/p187/abs1/s1/satz2 -/
def abschrift187 (tag : Datum) (a : Abschrift187) : Option Ausgang :=
  let pruefen (s : Stand) : Ausgang :=
    if !a.antrag then .ausgeschlossen
    else if a.lesbar = .nein then .ausgeschlossen
    else
      let formen : Ausgang :=
        match a.vorlage, a.ziel with
        | .papier, .papier =>
          if s = .fruehereFassung || a.beiGerichtAngefertigt || a.genauGeprueft then .besteht else .ausgeschlossen
        | .papier, .elektronisch =>
          if s = .fruehereFassung then .nichtGeregelt
          else match a.elektronischMoeglich with
            | .ja => .besteht
            | .nein => .ausgeschlossen
            | .offen => .offen
        | .elektronisch, .papier =>
          if s = .fruehereFassung then .nichtGeregelt else if a.beiGerichtAngefertigt then .besteht else .ausgeschlossen
        | .elektronisch, .elektronisch => .nichtGeregelt
      if formen = .besteht && a.lesbar = .offen then .offen else formen
  match beurkundungsRecht 187 1 tag with
  | some .altesRecht => none
  | some s => some (pruefen s)
  | none => some .offen

/-- Was der Beglaubigungsvermerk einer Abschrift anführt und was aus der Kopie ohnehin eindeutig erkennbar ist. -/
structure Vermerk187 where
  /-- Ort und Tag der Beglaubigung sind angeführt. -/
  ortUndTag : Bool
  /-- Art der vorgewiesenen Urkunde ist angeführt. -/
  artDerUrkunde : Bool
  /-- Ganz oder nur ein Teil ist angeführt. -/
  ganzOderTeil : Bool
  /-- Signaturen, Sicherheitsmerkmale, Stampiglien: angeführt. -/
  merkmaleAngefuehrt : Bool
  /-- Diese sind aus der Kopie ohnehin eindeutig erkennbar. -/
  merkmaleErkennbar : Bool
  /-- Die Urkunde ist zerrissen oder auffallend bedenklich. -/
  bedenklich : Bool
  /-- Das ist angeführt. -/
  bedenklichAngefuehrt : Bool
  /-- Das ist aus der Kopie ohnehin eindeutig erkennbar. -/
  bedenklichErkennbar : Bool
  /-- Es gibt erkennbare Änderungen, Streichungen, Einschaltungen oder Randzusätze. -/
  geaendert : Bool
  /-- Das ist angeführt. -/
  geaendertAngefuehrt : Bool
  /-- Das ist aus der Kopie ohnehin eindeutig erkennbar. -/
  geaendertErkennbar : Bool

/-- Eine im Vermerk fehlende Angabe. -/
inductive Angabe187 where
  | ortUndTag
  | artDerUrkunde
  | ganzOderTeil
  | merkmale
  | bedenklich
  | geaendert
  deriving DecidableEq, Repr

/-- **§ 187 Abs 2 und 3:** Fehlende Angaben. Abs 2 jedenfalls, Abs 3 nur, wenn die Umstände nicht ohnehin eindeutig erkennbar sind; Z 2 und 3 nur, wenn sie vorliegen. Die Liste der Angaben ist seit 2005 dieselbe, ihr Inhalt ist 2010 um elektronische Formen und Signaturen erweitert worden. Ohne Tag: Die Antwort gilt für Beglaubigungen ab 2005, für das Recht davor sagt die Funktion nichts.
    * @key 20003047/p187/abs2/satz1
    * @key 20003047/p187/abs2/z1
    * @key 20003047/p187/abs2/z2
    * @key 20003047/p187/abs2/z3
    * @key 20003047/p187/abs3/satz1
    * @key 20003047/p187/abs3/z1
    * @key 20003047/p187/abs3/z2
    * @key 20003047/p187/abs3/z3 -/
def fehlt187 (v : Vermerk187) : List Angabe187 :=
  (if v.ortUndTag then [] else [.ortUndTag]) ++
  (if v.artDerUrkunde then [] else [.artDerUrkunde]) ++
  (if v.ganzOderTeil then [] else [.ganzOderTeil]) ++
  (if v.merkmaleErkennbar || v.merkmaleAngefuehrt then [] else [.merkmale]) ++
  (if v.bedenklich && !v.bedenklichErkennbar && !v.bedenklichAngefuehrt then [.bedenklich] else []) ++
  (if v.geaendert && !v.geaendertErkennbar && !v.geaendertAngefuehrt then [.geaendert] else [])

/-- **§ 187 Abs 4 Satz 1, § 188 Abs 1 Schlussteil Satz 3:** Kommt die beglaubigte Abschrift oder Urkunde in das Beglaubigungsarchiv? Mit Zustimmung ja, ohne Zustimmung nicht. `none` vor dem 1. Jänner 2010.
    * @key 20003047/p187/abs4/satz1
    * @key 20003047/p188/abs1/s1/satz3 -/
def archivEinstellen (tag : Datum) (zustimmung : Bool) : Option Ausgang :=
  match beurkundungsRecht 187 4 tag with
  | some .geltendeFassung => some (if zustimmung then .besteht else .ausgeschlossen)
  | some _ => none
  | none => some .offen

/-- **§ 187 Abs 4 Satz 2, § 188 Abs 5 Satz 1:** Wer ist einsichtsberechtigt? Der Antragsteller und die von ihm Ermächtigten; über andere sagt der Text nichts. `none` vor 2010 (kein Beglaubigungsarchiv im Gesetz).
    * @key 20003047/p187/abs4/satz2
    * @key 20003047/p188/abs5/satz1 -/
def einsicht (tag : Datum) (antragsteller ermaechtigt : Bool) : Option Ausgang :=
  match beurkundungsRecht 187 4 tag with
  | some .geltendeFassung => some (if antragsteller || ermaechtigt then .besteht else .nichtGeregelt)
  | some _ => none
  | none => some .offen

/-! ## § 188: Beglaubigung von Unterschriften -/

/-- Antrag auf Beglaubigung einer Unterschrift, eines Handzeichens oder einer elektronischen Signatur. -/
structure Lage188 where
  /-- Ein Antrag liegt vor. -/
  antrag : Bool
  /-- Papierurkunde oder elektronisch errichtete Urkunde. -/
  form : Urkundenform
  /-- Identität durch ein Mittel nach § 55 NO ausgewiesen. -/
  identitaetNach55 : Bool
  /-- Der Tag der Geburt kommt in den Vermerk. -/
  geburtstagImVermerk : Bool
  /-- Das Geburtsdatum durch ein Mittel nach § 55 NO ausgewiesen. -/
  geburtsdatumNach55 : Bool
  /-- Nachgewiesen, dass die elektronische Signatur ihm zugeordnet ist. -/
  signaturZugeordnet : Bool
  /-- Setzt die Unterschrift, das Handzeichen oder die Signatur vor Gericht. -/
  setztVorGericht : Bool
  /-- Erkennt ausdrücklich an, dass sie von ihm stammt. -/
  erkenntAn : Bool
  /-- Technische und personelle Möglichkeiten für die elektronische Signatur. -/
  technischMoeglich : Wertung := .offen

/-- Eine fehlende Voraussetzung. -/
inductive Voraussetzung188 where
  | antrag
  | identitaet
  | geburtsdatum
  | zuordnung
  | setztOderErkennt
  | moeglichkeit
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 188 Abs 1. -/
inductive Beglaubigung188 where
  /-- Die Echtheit ist durch Vermerk zu bestätigen. -/
  | zuBestaetigen
  /-- Sie ist nicht zu bestätigen, es fehlt das Genannte. -/
  | nichtZuBestaetigen (fehlt : List Voraussetzung188)
  /-- Der Text regelt den Fall nicht (elektronische Signatur vor 2010). -/
  | nichtGeregelt
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die aus den Tatsachen feststehenden Mängel; die Voraussetzungen zur elektronischen Signatur und zum Geburtsdatum gibt es erst im heutigen Wortlaut. -/
def maengel188 (s : Stand) (l : Lage188) : List Voraussetzung188 :=
  (if l.antrag then [] else [.antrag]) ++
  (if l.identitaetNach55 then [] else [.identitaet]) ++
  (if s = .geltendeFassung && l.geburtstagImVermerk && !l.geburtsdatumNach55 then [.geburtsdatum] else []) ++
  (if l.form == .elektronisch && !l.signaturZugeordnet then [.zuordnung] else []) ++
  (if l.setztVorGericht || l.erkenntAn then [] else [.setztOderErkennt]) ++
  (if l.form == .elektronisch && l.technischMoeglich == .nein then [.moeglichkeit] else [])

/-- **§ 188 Abs 1:** Ist die Echtheit zu bestätigen? Die Voraussetzungen sind kumulativ; die elektronische Signatur nach Maßgabe der Möglichkeiten. Vor 2010 nur Unterschrift und Handzeichen. `none` vor dem 1. Jänner 2005.
    * @key 20003047/p188/abs1/satz1
    * @key 20003047/p188/abs1/z1
    * @key 20003047/p188/abs1/z2
    * @key 20003047/p188/abs1/z3 -/
def unterschrift188 (tag : Datum) (l : Lage188) : Option Beglaubigung188 :=
  let pruefen (s : Stand) : Beglaubigung188 :=
    if s = .fruehereFassung && l.form == .elektronisch then .nichtGeregelt
    else
      let m := maengel188 s l
      if !m.isEmpty then .nichtZuBestaetigen m
      else if l.form == .elektronisch && l.technischMoeglich == .offen then .offen
      else .zuBestaetigen
  match beurkundungsRecht 188 1 tag with
  | some .altesRecht => none
  | some s => some (pruefen s)
  | none => some .offen

/-- Wie der Vermerk angebracht wird. -/
inductive Anbringung188 where
  /-- Auf der Papierurkunde. -/
  | aufPapierurkunde
  /-- Der elektronischen Urkunde beigefügt, mit der elektronischen Signatur der Justiz. -/
  | elektronischMitSignaturDerJustiz
  /-- Eine händisch unterfertigte Papierurkunde soll elektronisch beglaubigt werden: dazu sagt der Text nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 188 Abs 1 Schlussteil Satz 1 und 2:** ‚Entsprechend dem Antrag‘ auf der Papierurkunde oder an der elektronischen Urkunde; bei elektronisch unterfertigten Urkunden zwingend elektronisch mit der Signatur der Justiz. `none` vor 2010 (der frühere Wortlaut regelt die Anbringung nicht), `some none` am offenen 1. Jänner 2010.
    * @key 20003047/p188/abs1/s1/satz1
    * @key 20003047/p188/abs1/s1/satz2 -/
def anbringung188 (tag : Datum) (form beantragt : Urkundenform) : Option (Option Anbringung188) :=
  let wie : Anbringung188 :=
    match form, beantragt with
    | .elektronisch, _ => .elektronischMitSignaturDerJustiz
    | .papier, .papier => .aufPapierurkunde
    | .papier, .elektronisch => .nichtGeregelt
  match beurkundungsRecht 188 1 tag with
  | some .geltendeFassung => some (some wie)
  | some _ => none
  | none => some none

/-- **§ 188 Abs 1 Schlussteil Satz 4:** Muss die Urkunde an diesem Tag noch im Archiv bleiben? Mindestens zehn Jahre ab Einstellung, außer der Antragsteller bestimmt anderes (dann sagt der Satz nichts); danach ist nichts angeordnet. `none` für eine Einstellung vor 2010.
    * @key 20003047/p188/abs1/s1/satz4 -/
def aufbewahrung188 (einstellung tag : Datum) (imArchiv antragstellerBestimmtAnderes : Bool) : Option Ausgang :=
  match beurkundungsRecht 188 1 einstellung with
  | some .geltendeFassung =>
    some (if !imArchiv || antragstellerBestimmtAnderes then .nichtGeregelt else if (einstellung.plusJahre 10).lt tag then .nichtGeregelt else .besteht)
  | some _ => none
  | none => some .offen

/-- **§ 188 Abs 2:** Haben die nach diesem Hauptstück beglaubigten elektronischen Signaturen die Wirkung der Schriftform des § 886 ABGB? Seit 2010 ja; bis 30. Juni 2016 schloss der Absatz § 4 Abs 2 Signaturgesetz aus, seither Signatur- und Vertrauensdienstegesetz. Über andere Signaturen sagt er nichts.
    * @key 20003047/p188/abs2 -/
def schriftform188 (tag : Datum) (nachDiesemHauptstueckBeglaubigt : Bool) : Option Ausgang :=
  let wirkung : Ausgang := if nachDiesemHauptstueckBeglaubigt then .besteht else .nichtGeregelt
  match beurkundungsRecht 188 2 tag with
  | some .geltendeFassung => some wirkung
  | some .altesRecht => none
  | some .fruehereFassung => some (if (tag.lt ⟨2010, 1, 1⟩) then .nichtGeregelt else wirkung)
  | some .nichtInGeltung => none
  | none => some .offen

/-- Das Protokoll über die Beglaubigung. -/
structure Protokoll188 where
  /-- Der Ausweis ist bezeichnet. -/
  ausweisBezeichnet : Bool
  /-- Mit Ausstellungsdatum. -/
  ausstellungsdatum : Bool
  /-- Mit ausstellender Behörde. -/
  behoerde : Bool
  /-- Gegenstand der Urkunde bezeichnet. -/
  gegenstandBezeichnet : Bool
  /-- Der Antragsteller kann schreiben. -/
  kannSchreiben : Bool
  /-- Er hat unterschrieben. -/
  unterschrieben : Bool
  /-- Er hat ein Handzeichen beigefügt. -/
  handzeichen : Bool
  /-- Zahl der beigezogenen Zeugen. -/
  zeugen : Nat
  /-- Ein Zeuge hat den Namen des Unterzeichneten beigesetzt. -/
  zeugeSetztNamenBei : Bool
  /-- Die Urkunde ist in das Beglaubigungsarchiv aufgenommen. -/
  imArchiv : Bool
  /-- Auch der Identitätsnachweis kann in elektronischer Form aufbewahrt werden. -/
  nachweisElektronisch : Bool
  /-- Das Protokoll enthält den Hinweis auf die Aufnahme in das Archiv. -/
  archivHinweis : Bool

/-- Ein Mangel des Protokolls. -/
inductive Protokollmangel188 where
  | ausweis
  | gegenstand
  | unterschrift
  deriving DecidableEq, Repr

/-- **§ 188 Abs 3 und Abs 4 Satz 4:** Mängel des Protokolls. Unterschreiben, wer schreiben kann; sonst Handzeichen mit zwei Zeugen, von denen einer den Namen beisetzt. Die Fassung bis 2009 ließ das Handzeichen mit zwei Zeugen auch Schreibkundigen offen. Seit 2010 kann sich das Protokoll auf den Hinweis auf das Archiv beschränken, wenn auch der Identitätsnachweis elektronisch aufbewahrt werden kann: Dann sind fehlender Ausweis und Gegenstand kein Mangel; fehlt in einem so beschränkten Protokoll die Unterschrift, ist das offen (Satz 4 sagt dazu nichts). `none` vor dem 1. Jänner 2005, `some none` offen.
    * @key 20003047/p188/abs3/satz1
    * @key 20003047/p188/abs3/satz2
    * @key 20003047/p188/abs3/satz3
    * @key 20003047/p188/abs4/satz4 -/
def protokoll188 (tag : Datum) (p : Protokoll188) : Option (Option (List Protokollmangel188)) :=
  let mitHandzeichen := p.handzeichen && 2 ≤ p.zeugen && p.zeugeSetztNamenBei
  let inhalt : List Protokollmangel188 :=
    (if p.ausweisBezeichnet && p.ausstellungsdatum && p.behoerde then [] else [.ausweis]) ++
    (if p.gegenstandBezeichnet then [] else [.gegenstand])
  let unterfertigung (s : Stand) : List Protokollmangel188 :=
    if s = .fruehereFassung then (if p.unterschrieben || mitHandzeichen then [] else [.unterschrift])
    else if p.kannSchreiben then (if p.unterschrieben then [] else [.unterschrift])
    else (if mitHandzeichen then [] else [.unterschrift])
  let ergebnis (s : Stand) : Option (List Protokollmangel188) :=
    if s = .geltendeFassung && p.imArchiv && p.nachweisElektronisch && p.archivHinweis && !inhalt.isEmpty then
      (if (unterfertigung s).isEmpty then some [] else none)
    else some (inhalt ++ unterfertigung s)
  match beurkundungsRecht 188 3 tag with
  | some .altesRecht => none
  | some s => some (ergebnis s)
  | none => some none

/-- **§ 188 Abs 4 Satz 4:** Darf sich das Protokoll auf den Hinweis auf das Archiv beschränken? Nur, wenn die Urkunde im Archiv ist und der Identitätsnachweis elektronisch aufbewahrt werden kann; sonst gilt Abs 3 voll. `none` vor 2010.
    * @key 20003047/p188/abs4/satz4 -/
def nurHinweis188 (tag : Datum) (imArchiv nachweisElektronisch : Bool) : Option Ausgang :=
  match beurkundungsRecht 188 4 tag with
  | some .geltendeFassung => some (if imArchiv && nachweisElektronisch then .besteht else .ausgeschlossen)
  | some _ => none
  | none => some .offen

/-- Der Beglaubigungsvermerk auf der Urkunde. -/
structure Vermerk188 where
  /-- Vorname angeführt. -/
  vorname : Bool
  /-- Familienname angeführt. -/
  familienname : Bool
  /-- Anschrift angeführt. -/
  anschrift : Bool
  /-- Tag der Geburt angeführt. -/
  geburtstag : Bool
  /-- Ort der Geburt angeführt. -/
  geburtsort : Bool
  /-- Auf die Aufnahme in das Archiv hingewiesen. -/
  archivHinweis : Bool
  /-- Der Antragsteller verlangt den Tag der Geburt. -/
  geburtstagVerlangt : Bool
  /-- Grundbuchssache. -/
  grundbuchssache : Bool
  /-- Besonderer Wunsch nach dem Geburtsort. -/
  ortGewuenscht : Bool
  /-- Die Urkunde kommt in das Archiv. -/
  imArchiv : Bool

/-- Eine im Vermerk fehlende Angabe nach § 188 Abs 4. -/
inductive Angabe188 where
  | name
  | anschrift
  | geburtstag
  | geburtsort
  | archivHinweis
  deriving DecidableEq, Repr

/-- **§ 188 Abs 4 Satz 1 bis 3:** Fehlende Angaben. Tag der Geburt auf Verlangen oder in Grundbuchssachen, der Ort nur auf besonderen Wunsch dazu; der Archivhinweis erst im heutigen Wortlaut. Ist nur der Ort gewünscht und der Tag nicht verlangt, sagt Abs 4 nichts: offen, sofern sonst nichts fehlt. `none` vor dem 1. Jänner 2005, `some none` am offenen 1. Jänner 2010 und im offenen Fall des Ortes.
    * @key 20003047/p188/abs4/satz1
    * @key 20003047/p188/abs4/satz2
    * @key 20003047/p188/abs4/satz3 -/
def fehlt188 (tag : Datum) (v : Vermerk188) : Option (Option (List Angabe188)) :=
  let tagPflicht := v.geburtstagVerlangt || v.grundbuchssache
  let fehlende (s : Stand) : List Angabe188 :=
    (if v.vorname && v.familienname then [] else [.name]) ++
    (if v.anschrift then [] else [.anschrift]) ++
    (if tagPflicht && !v.geburtstag then [.geburtstag] else []) ++
    (if tagPflicht && v.ortGewuenscht && !v.geburtsort then [.geburtsort] else []) ++
    (if s = .geltendeFassung && v.imArchiv && !v.archivHinweis then [.archivHinweis] else [])
  match beurkundungsRecht 188 4 tag with
  | some .altesRecht => none
  | some s =>
    some (if (fehlende s).isEmpty && !tagPflicht && v.ortGewuenscht && !v.geburtsort then none else some (fehlende s))
  | none => some none

/-- Was man dem Beglaubigungsvermerk entnehmen kann. -/
inductive Aussage188 where
  /-- Die Unterschrift stammt von der Person. -/
  | echtheitDerUnterschrift
  /-- Der Inhalt entspricht ihrem Willen. -/
  | willenEntsprochen
  /-- Der Vertrag oder die Erklärung ist gültig. -/
  | gueltigkeitDerErklaerung
  deriving DecidableEq, Repr

/-- **§ 188 Abs 1 (OGH 7 Ob 91/06t):** Bestätigt der Vermerk die Aussage? Die Echtheit ja; die willensmäßige Übereinstimmung kann nicht abgeleitet werden; zur Gültigkeit sagt weder der Text noch die Entscheidung etwas. -/
def vermerkBestaetigt : Aussage188 → Ausgang
  | .echtheitDerUnterschrift => .besteht
  | .willenEntsprochen => .ausgeschlossen
  | .gueltigkeitDerErklaerung => .nichtGeregelt

/-! ## § 189: Überbeglaubigung -/

/-- Wer die Urkunde ausgestellt hat. -/
inductive Aussteller189 where
  | gericht
  | notar
  | andere
  deriving DecidableEq, Repr

/-- Wer überbeglaubigt. -/
inductive Stelle189 where
  /-- Bis 2009. -/
  | praesidentGerichtshofErsterInstanz
  /-- Seit 2010. -/
  | praesidentLandesgericht
  deriving DecidableEq, Repr

/-- **§ 189 Satz 1:** Wer beglaubigt die Echtheit? `none` vor 2005, `some none` am offenen 1. Jänner 2010.
    * @key 20003047/p189/t1/satz1 -/
def stelle189 (tag : Datum) : Option (Option Stelle189) :=
  match beurkundungsRecht 189 1 tag with
  | some .geltendeFassung => some (some .praesidentLandesgericht)
  | some .fruehereFassung => some (some .praesidentGerichtshofErsterInstanz)
  | some _ => none
  | none => some none

/-- **§ 189 Satz 1:** Muss der Präsident beglaubigen? Auf Antrag, bei öffentlichen Urkunden von Gerichten oder Notaren seines Sprengels; für andere Urkunden, Aussteller und fremde Sprengel sagt der Satz nichts. Die Voraussetzungen lauteten bis 2009 ebenso. `none` vor dem 1. Jänner 2005.
    * @key 20003047/p189/t1/satz1 -/
def ueberbeglaubigung189 (tag : Datum) (antrag oeffentlicheUrkunde : Bool) (aussteller : Aussteller189) (eigenerSprengel : Bool) : Option Ausgang :=
  nurAb inkrafttreten tag
    (if !oeffentlicheUrkunde || aussteller == .andere || !eigenerSprengel then .nichtGeregelt else if antrag then .besteht else .ausgeschlossen)

/-- **§ 189 Satz 1:** Gehört das Siegel zur Bestätigung? Heute ‚gegebenenfalls‘, also wenn ein Siegel vorhanden ist; bis 2009 Unterschrift und Siegel ohne Vorbehalt. `none` und `some none` wie `stelle189`.
    * @key 20003047/p189/t1/satz1 -/
def siegelBestaetigen189 (tag : Datum) (siegelVorhanden : Bool) : Option (Option Bool) :=
  match beurkundungsRecht 189 1 tag with
  | some .geltendeFassung => some (some siegelVorhanden)
  | some .fruehereFassung => some (some true)
  | some _ => none
  | none => some none

/-- **§ 189 Satz 2:** Bei elektronischer Signatur der Justiz geschieht die Bestätigung von Authentizität und Integrität durch Beglaubigung mit sicherer elektronischer Signatur; sonst sagt der Satz nichts. `none` vor 2010, am 1. Jänner 2010 `.offen`.
    * @key 20003047/p189/t1/satz2 -/
def signaturUeberbeglaubigung189 (tag : Datum) (elektronischeSignaturDerJustiz : Bool) : Option Ausgang :=
  match beurkundungsRecht 189 2 tag with
  | some .geltendeFassung => some (if elektronischeSignaturDerJustiz then .besteht else .nichtGeregelt)
  | some _ => none
  | none => some .offen

/-- **§ 188 Abs 7:** Gerichtliche öffentliche Urkunden mit dem Namen des Entscheidungsorgans sind durch die elektronische Signatur der Justiz zu beglaubigen. `none` vor 2010, am 1. Jänner 2010 `.offen`.
    * @key 20003047/p188/abs7 -/
def gerichtsurkundeSignieren188 (tag : Datum) (gerichtlicheOeffentlicheUrkunde mitNameDesOrgans : Bool) : Option Ausgang :=
  match beurkundungsRecht 188 7 tag with
  | some .geltendeFassung => some (if gerichtlicheOeffentlicheUrkunde && mitNameDesOrgans then .besteht else .nichtGeregelt)
  | some _ => none
  | none => some .offen

/-! ## § 190: Beglaubigung von Übersetzungen -/

/-- **§ 190 Abs 1 Satz 1, Abs 2:** Darf diese Person die Übersetzung beglaubigen? Der allgemein beeidete und gerichtlich zertifizierte Dolmetsch; ist keiner beiziehbar, die dazu befähigte, vom Gericht beeidete Person. Inhaltlich seit 2005 unverändert. Vor 2005 `none`.
    * @key 20003047/p190/abs1/satz1
    * @key 20003047/p190/abs2 -/
def uebersetzer190 (tag : Datum) (zertifiziert zertifizierterBeiziehbar befaehigt vomGerichtBeeidet : Bool) : Option Ausgang :=
  nurAb inkrafttreten tag
    (if zertifiziert then .besteht else if !zertifizierterBeiziehbar && befaehigt && vomGerichtBeeidet then .besteht else .ausgeschlossen)

/-- **§ 190 Abs 1 Satz 1:** Ist die Übersetzung mit den Beifügungen ordnungsgemäß beglaubigt? Datum, Unterschrift und Siegel des Dolmetschs; beim nur vom Gericht Beeideten ist das Siegel offen. Vor 2005 `none`.
    * @key 20003047/p190/abs1/satz1 -/
def beifuegungen190 (tag : Datum) (zertifiziert datum unterschrift siegel : Bool) : Option Ausgang :=
  nurAb inkrafttreten tag
    (if !datum || !unterschrift then .ausgeschlossen
    else if siegel then .besteht else if zertifiziert then .ausgeschlossen else .offen)

/-! ## § 191: Einwände gegen die Authentizität -/

/-- **§ 191 mit § 207k Abs 3:** Ist über den Einwand nach dem AußStrG zu entscheiden? Bei einem Einwand nach Art 59 Abs 2 EuErbVO gegen eine öffentliche Urkunde, wenn der Verstorbene am 17. August 2015 oder danach gestorben ist; sonst sagt § 191 nichts.
    * @key 20003047/p191/t1
    * @key 20003047/p207k/abs3 -/
def einwand191 (einwandNachArt59 : Bool) (todestag : Datum) : Ausgang :=
  if einwandNachArt59 && stand 191 1 todestag = .geltendeFassung then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- Die Grenztage der Beurkundungen. -/
theorem ausstr_beurkundung_grenzen :
    beurkundungsRecht 186 1 ⟨2004, 12, 31⟩ = some .altesRecht ∧ beurkundungsRecht 186 1 ⟨2005, 1, 1⟩ = some .geltendeFassung ∧
    beurkundungsRecht 190 2 ⟨2010, 1, 1⟩ = some .geltendeFassung ∧
    beurkundungsRecht 187 1 ⟨2009, 12, 31⟩ = some .fruehereFassung ∧ beurkundungsRecht 187 1 ⟨2010, 1, 1⟩ = none ∧
    beurkundungsRecht 187 1 ⟨2010, 1, 2⟩ = some .geltendeFassung ∧ beurkundungsRecht 188 1 ⟨2010, 1, 1⟩ = none ∧
    beurkundungsRecht 189 1 ⟨2010, 1, 1⟩ = none ∧ beurkundungsRecht 190 1 ⟨2010, 1, 1⟩ = none ∧
    beurkundungsRecht 188 2 ⟨2016, 6, 30⟩ = some .fruehereFassung ∧ beurkundungsRecht 188 2 ⟨2016, 7, 1⟩ = some .geltendeFassung := by
  decide

/-- Außer am 1. Jänner 2010 sagt `beurkundungsRecht` dasselbe wie das allgemeine Regime `Geltung.stand`. -/
theorem ausstr_beurkundungsRecht_wie_stand (p a : Nat) (tag : Datum) (h : tag ≠ ⟨2010, 1, 1⟩) : beurkundungsRecht p a tag = some (stand p a tag) := by
  simp [beurkundungsRecht, h]

/-- Eine vollständige Lage auf Papier. -/
def musterLage188 : Lage188 :=
  { antrag := true, form := .papier, identitaetNach55 := true, geburtstagImVermerk := false, geburtsdatumNach55 := false,
    signaturZugeordnet := false, setztVorGericht := true, erkenntAn := false }

/-- Jede Voraussetzung des § 188 Abs 1 ist nötig; die elektronische Signatur verlangt zusätzlich die Zuordnung und die Möglichkeit. -/
theorem ausstr_voraussetzungen188 :
    unterschrift188 ⟨2026, 12, 1⟩ musterLage188 = some .zuBestaetigen ∧
    unterschrift188 ⟨2026, 12, 1⟩ { musterLage188 with antrag := false } = some (.nichtZuBestaetigen [.antrag]) ∧
    unterschrift188 ⟨2026, 12, 1⟩ { musterLage188 with identitaetNach55 := false } = some (.nichtZuBestaetigen [.identitaet]) ∧
    unterschrift188 ⟨2026, 12, 1⟩ { musterLage188 with setztVorGericht := false } = some (.nichtZuBestaetigen [.setztOderErkennt]) ∧
    unterschrift188 ⟨2026, 12, 1⟩ { musterLage188 with setztVorGericht := false, erkenntAn := true } = some .zuBestaetigen ∧
    unterschrift188 ⟨2026, 12, 1⟩ { musterLage188 with geburtstagImVermerk := true } = some (.nichtZuBestaetigen [.geburtsdatum]) ∧
    unterschrift188 ⟨2026, 12, 1⟩ { musterLage188 with geburtstagImVermerk := true, geburtsdatumNach55 := true } = some .zuBestaetigen ∧
    unterschrift188 ⟨2026, 12, 1⟩ { musterLage188 with form := .elektronisch } = some (.nichtZuBestaetigen [.zuordnung]) ∧
    unterschrift188 ⟨2026, 12, 1⟩ { musterLage188 with form := .elektronisch, signaturZugeordnet := true } = some .offen ∧
    unterschrift188 ⟨2026, 12, 1⟩ { musterLage188 with form := .elektronisch, signaturZugeordnet := true, technischMoeglich := .ja } = some .zuBestaetigen ∧
    unterschrift188 ⟨2026, 12, 1⟩ { musterLage188 with form := .elektronisch, signaturZugeordnet := true, technischMoeglich := .nein } =
      some (.nichtZuBestaetigen [.moeglichkeit]) := by
  decide

/-- Vor 2010 kennt § 188 nur Unterschrift und Handzeichen, ohne Geburtsdatum-Erfordernis; der 1. Jänner 2010 bleibt offen. -/
theorem ausstr_unterschrift188_vor_2010 :
    unterschrift188 ⟨2009, 12, 31⟩ musterLage188 = some .zuBestaetigen ∧
    unterschrift188 ⟨2009, 12, 31⟩ { musterLage188 with geburtstagImVermerk := true } = some .zuBestaetigen ∧
    unterschrift188 ⟨2009, 12, 31⟩ { musterLage188 with form := .elektronisch, signaturZugeordnet := true, technischMoeglich := .ja } = some .nichtGeregelt ∧
    unterschrift188 ⟨2010, 1, 1⟩ musterLage188 = some .offen ∧ unterschrift188 ⟨2004, 12, 31⟩ musterLage188 = none := by
  decide

/-- Die Beglaubigung sagt nichts darüber, ob der Inhalt gewollt oder gültig ist. -/
theorem ausstr_vermerkBestaetigt_nicht_den_willen :
    vermerkBestaetigt .echtheitDerUnterschrift = .besteht ∧ vermerkBestaetigt .willenEntsprochen = .ausgeschlossen ∧
    vermerkBestaetigt .gueltigkeitDerErklaerung = .nichtGeregelt := by decide

/-- Wer die Erklärung nach § 79 Abs 1 Z 2 NO nicht abgibt, kann beim Gericht beglaubigen lassen, beim Notar nicht. -/
theorem ausstr_gericht_ohne_erklaerung :
    unterschrift188 ⟨2026, 12, 1⟩ musterLage188 = some .zuBestaetigen ∧
    NO.Beurkundung.beglaubigung .papier ⟨true, false, false, true⟩ = .nichtMoeglich [.erklaerung] := by
  decide

/-- § 188 Abs 4: In Grundbuchssachen gehört der Tag der Geburt in den Vermerk, den § 31 Abs 1 GBG verlangt; ohne Grundbuchssache und Verlangen nicht. -/
theorem ausstr_grundbuch_vermerk_mit_geburtstag :
    fehlt188 ⟨2026, 12, 1⟩ ⟨true, true, true, false, false, false, false, true, false, false⟩ = some (some [.geburtstag]) ∧
    fehlt188 ⟨2026, 12, 1⟩ ⟨true, true, true, false, false, false, false, false, false, false⟩ = some (some []) ∧
    fehlt188 ⟨2026, 12, 1⟩ ⟨true, true, true, false, false, false, true, false, true, false⟩ = some (some [.geburtstag, .geburtsort]) ∧
    fehlt188 ⟨2026, 12, 1⟩ ⟨false, false, false, true, true, false, false, false, false, true⟩ = some (some [.name, .anschrift, .archivHinweis]) ∧
    fehlt188 ⟨2026, 12, 1⟩ ⟨true, false, true, false, false, false, false, false, false, false⟩ = some (some [.name]) ∧
    fehlt188 ⟨2009, 12, 31⟩ ⟨true, true, true, false, false, false, false, false, false, true⟩ = some (some []) ∧
    fehlt188 ⟨2010, 1, 1⟩ ⟨true, true, true, true, true, true, false, false, false, false⟩ = some none := by
  decide

/-- Vor 2010 durfte auch, wer schreiben kann, das Handzeichen mit zwei Zeugen setzen; seither nicht. -/
theorem ausstr_handzeichen_vor_2010_waehlbar :
    protokoll188 ⟨2009, 12, 31⟩ ⟨true, true, true, true, true, false, true, 2, true, false, false, false⟩ = some (some []) ∧
    protokoll188 ⟨2026, 12, 1⟩ ⟨true, true, true, true, true, false, true, 2, true, false, false, false⟩ = some (some [.unterschrift]) ∧
    protokoll188 ⟨2026, 12, 1⟩ ⟨true, true, true, true, false, false, true, 2, true, false, false, false⟩ = some (some []) ∧
    protokoll188 ⟨2026, 12, 1⟩ ⟨true, true, true, true, false, false, true, 1, true, false, false, false⟩ = some (some [.unterschrift]) ∧
    protokoll188 ⟨2026, 12, 1⟩ ⟨true, true, true, true, false, false, true, 2, false, false, false, false⟩ = some (some [.unterschrift]) ∧
    protokoll188 ⟨2026, 12, 1⟩ ⟨true, true, true, true, false, false, false, 2, true, false, false, false⟩ = some (some [.unterschrift]) ∧
    protokoll188 ⟨2026, 12, 1⟩ ⟨false, false, false, false, true, true, false, 0, false, false, false, false⟩ = some (some [.ausweis, .gegenstand]) ∧
    protokoll188 ⟨2026, 12, 1⟩ ⟨true, false, true, true, true, true, false, 0, false, false, false, false⟩ = some (some [.ausweis]) ∧
    protokoll188 ⟨2026, 12, 1⟩ ⟨true, true, false, true, true, true, false, 0, false, false, false, false⟩ = some (some [.ausweis]) ∧
    protokoll188 ⟨2010, 1, 1⟩ ⟨true, true, true, true, true, true, false, 0, false, false, false, false⟩ = some none ∧
    protokoll188 ⟨2004, 12, 31⟩ ⟨true, true, true, true, true, true, false, 0, false, false, false, false⟩ = none := by
  decide

/-- § 188 Abs 4 Satz 4: Ein auf den Hinweis beschränktes Protokoll braucht weder Ausweis noch Gegenstand, nur mit Archivaufnahme, elektronischem Nachweis und Hinweis, erst seit 2010; die fehlende Unterschrift bleibt dabei offen. -/
theorem ausstr_protokoll188_nur_hinweis :
    protokoll188 ⟨2026, 12, 1⟩ ⟨false, false, false, false, true, true, false, 0, false, true, true, true⟩ = some (some []) ∧
    protokoll188 ⟨2026, 12, 1⟩ ⟨false, false, false, false, true, false, false, 0, false, true, true, true⟩ = some none ∧
    protokoll188 ⟨2026, 12, 1⟩ ⟨true, true, true, true, true, false, false, 0, false, true, true, true⟩ = some (some [.unterschrift]) ∧
    protokoll188 ⟨2026, 12, 1⟩ ⟨false, false, false, false, true, true, false, 0, false, false, true, true⟩ = some (some [.ausweis, .gegenstand]) ∧
    protokoll188 ⟨2026, 12, 1⟩ ⟨false, false, false, false, true, true, false, 0, false, true, false, true⟩ = some (some [.ausweis, .gegenstand]) ∧
    protokoll188 ⟨2026, 12, 1⟩ ⟨false, false, false, false, true, true, false, 0, false, true, true, false⟩ = some (some [.ausweis, .gegenstand]) ∧
    protokoll188 ⟨2009, 12, 31⟩ ⟨false, false, false, false, true, true, false, 0, false, true, true, true⟩ = some (some [.ausweis, .gegenstand]) ∧
    protokoll188 ⟨2010, 1, 2⟩ ⟨false, false, false, false, true, true, false, 0, false, true, true, true⟩ = some (some []) := by
  decide

/-- § 188 Abs 4 Satz 2: Ist nur der Geburtsort gewünscht, sagt der Text nichts; fehlt sonst etwas, wird das gemeldet. -/
theorem ausstr_geburtsort_ohne_tag :
    fehlt188 ⟨2026, 12, 1⟩ ⟨true, true, true, false, false, false, false, false, true, false⟩ = some none ∧
    fehlt188 ⟨2026, 12, 1⟩ ⟨true, true, true, false, true, false, false, false, true, false⟩ = some (some []) ∧
    fehlt188 ⟨2026, 12, 1⟩ ⟨true, true, false, false, false, false, false, false, true, false⟩ = some (some [.anschrift]) ∧
    fehlt188 ⟨2007, 1, 1⟩ ⟨true, true, true, false, false, false, false, false, true, false⟩ = some none := by
  decide

/-- Zehn Jahre Aufbewahrung: am zehnten Jahrestag noch, am Tag danach nicht mehr angeordnet. -/
theorem ausstr_aufbewahrung188_grenze :
    aufbewahrung188 ⟨2016, 12, 1⟩ ⟨2026, 12, 1⟩ true false = some .besteht ∧ aufbewahrung188 ⟨2016, 12, 1⟩ ⟨2026, 12, 2⟩ true false = some .nichtGeregelt ∧
    aufbewahrung188 ⟨2016, 12, 1⟩ ⟨2020, 1, 1⟩ true true = some .nichtGeregelt ∧
    aufbewahrung188 ⟨2016, 12, 1⟩ ⟨2020, 1, 1⟩ false false = some .nichtGeregelt ∧ aufbewahrung188 ⟨2009, 12, 31⟩ ⟨2015, 1, 1⟩ true false = none ∧
    aufbewahrung188 ⟨2010, 1, 1⟩ ⟨2015, 1, 1⟩ true false = some .offen := by
  decide

theorem ausstr_amtsbestaetigung186_faelle :
    bestaetigung186 ⟨2026, 12, 1⟩ ⟨true, true, .ja, .nein, false, .ja⟩ = some .auszustellen ∧
    bestaetigung186 ⟨2026, 12, 1⟩ ⟨true, true, .ja, .ja, false, .ja⟩ = some .nichtAuszustellen ∧
    bestaetigung186 ⟨2026, 12, 1⟩ ⟨true, true, .nein, .offen, false, .offen⟩ = some .nichtAuszustellen ∧
    bestaetigung186 ⟨2026, 12, 1⟩ ⟨true, true, .ja, .nein, false, .nein⟩ = some .offen ∧
    bestaetigung186 ⟨2026, 12, 1⟩ ⟨true, true, .ja, .nein, false, .offen⟩ = some .offen ∧
    bestaetigung186 ⟨2026, 12, 1⟩ ⟨true, true, .ja, .offen, false, .ja⟩ = some .offen ∧
    bestaetigung186 ⟨2026, 12, 1⟩ ⟨true, true, .offen, .nein, false, .ja⟩ = some .offen ∧
    bestaetigung186 ⟨2026, 12, 1⟩ ⟨false, true, .ja, .nein, false, .ja⟩ = some .nichtAuszustellen ∧
    bestaetigung186 ⟨2026, 12, 1⟩ ⟨true, false, .ja, .nein, false, .ja⟩ = some .nichtGeregelt ∧
    bestaetigung186 ⟨2026, 12, 1⟩ ⟨true, true, .ja, .nein, true, .ja⟩ = some .gerichtskommissaer ∧
    bestaetigung186 ⟨2004, 12, 31⟩ ⟨true, true, .ja, .nein, false, .ja⟩ = none := by
  decide

theorem ausstr_zeugnis186_faelle :
    zeugnis186 ⟨2026, 12, 1⟩ true false .ja .nein = some .besteht ∧ zeugnis186 ⟨2026, 12, 1⟩ false true .nein .ja = some .besteht ∧
    zeugnis186 ⟨2026, 12, 1⟩ true true .nein .nein = some .nichtGeregelt ∧ zeugnis186 ⟨2026, 12, 1⟩ true false .offen .nein = some .offen ∧
    zeugnis186 ⟨2026, 12, 1⟩ true false .nein .offen = some .offen ∧ zeugnis186 ⟨2026, 12, 1⟩ false false .ja .ja = some .nichtGeregelt ∧
    zeugnis186 ⟨2004, 12, 31⟩ true true .ja .ja = none := by
  decide

/-- § 187 Abs 1: beide Richtungen, die Möglichkeiten und die Lesbarkeit. -/
theorem ausstr_abschrift187_faelle :
    abschrift187 ⟨2026, 12, 1⟩ ⟨true, .papier, .papier, .ja, .offen, true, false⟩ = some .besteht ∧
    abschrift187 ⟨2026, 12, 1⟩ ⟨true, .papier, .elektronisch, .ja, .ja, true, false⟩ = some .besteht ∧
    abschrift187 ⟨2026, 12, 1⟩ ⟨true, .papier, .elektronisch, .ja, .nein, true, false⟩ = some .ausgeschlossen ∧
    abschrift187 ⟨2026, 12, 1⟩ ⟨true, .papier, .elektronisch, .ja, .offen, true, false⟩ = some .offen ∧
    abschrift187 ⟨2026, 12, 1⟩ ⟨true, .elektronisch, .papier, .ja, .offen, true, false⟩ = some .besteht ∧
    abschrift187 ⟨2026, 12, 1⟩ ⟨true, .elektronisch, .elektronisch, .ja, .ja, true, false⟩ = some .nichtGeregelt ∧
    abschrift187 ⟨2026, 12, 1⟩ ⟨true, .papier, .papier, .offen, .offen, true, false⟩ = some .offen ∧
    abschrift187 ⟨2026, 12, 1⟩ ⟨true, .papier, .papier, .nein, .offen, true, false⟩ = some .ausgeschlossen ∧
    abschrift187 ⟨2026, 12, 1⟩ ⟨false, .papier, .papier, .ja, .offen, true, false⟩ = some .ausgeschlossen ∧
    abschrift187 ⟨2009, 12, 31⟩ ⟨true, .elektronisch, .papier, .ja, .ja, true, false⟩ = some .nichtGeregelt ∧
    abschrift187 ⟨2009, 12, 31⟩ ⟨true, .papier, .papier, .ja, .ja, true, false⟩ = some .besteht ∧
    abschrift187 ⟨2009, 12, 31⟩ ⟨true, .papier, .elektronisch, .ja, .ja, true, false⟩ = some .nichtGeregelt ∧
    abschrift187 ⟨2010, 1, 1⟩ ⟨true, .papier, .papier, .ja, .ja, true, false⟩ = some .offen ∧
    abschrift187 ⟨2026, 12, 1⟩ ⟨true, .papier, .papier, .ja, .offen, false, true⟩ = some .besteht ∧
    abschrift187 ⟨2026, 12, 1⟩ ⟨true, .papier, .papier, .ja, .offen, false, false⟩ = some .ausgeschlossen ∧
    abschrift187 ⟨2026, 12, 1⟩ ⟨true, .elektronisch, .papier, .ja, .offen, false, true⟩ = some .ausgeschlossen ∧
    abschrift187 ⟨2026, 12, 1⟩ ⟨true, .papier, .elektronisch, .ja, .ja, false, false⟩ = some .besteht ∧
    abschrift187 ⟨2009, 12, 31⟩ ⟨true, .papier, .papier, .ja, .ja, false, false⟩ = some .besteht ∧
    abschrift187 ⟨2004, 12, 31⟩ ⟨true, .papier, .papier, .ja, .ja, true, false⟩ = none := by
  decide

theorem ausstr_vermerk187_faelle :
    fehlt187 ⟨true, true, true, true, false, false, false, false, false, false, false⟩ = [] ∧
    fehlt187 ⟨false, false, false, false, false, false, false, false, false, false, false⟩ = [.ortUndTag, .artDerUrkunde, .ganzOderTeil, .merkmale] ∧
    fehlt187 ⟨true, true, true, false, true, true, false, false, true, false, false⟩ = [.bedenklich, .geaendert] ∧
    fehlt187 ⟨true, true, true, false, true, true, false, true, true, false, true⟩ = [] ∧
    fehlt187 ⟨true, true, true, true, false, true, true, false, true, true, false⟩ = [] ∧
    fehlt187 ⟨true, true, true, true, false, false, false, false, false, false, false⟩ = [] := by
  decide

/-- Archiv und Einsicht. -/
theorem ausstr_archiv_und_einsicht :
    archivEinstellen ⟨2026, 12, 1⟩ true = some .besteht ∧ archivEinstellen ⟨2026, 12, 1⟩ false = some .ausgeschlossen ∧
    archivEinstellen ⟨2009, 12, 31⟩ true = none ∧ archivEinstellen ⟨2010, 1, 1⟩ true = some .offen ∧
    einsicht ⟨2026, 12, 1⟩ true false = some .besteht ∧ einsicht ⟨2026, 12, 1⟩ false true = some .besteht ∧ einsicht ⟨2026, 12, 1⟩ false false = some .nichtGeregelt ∧
    einsicht ⟨2009, 12, 31⟩ true true = none ∧ einsicht ⟨2010, 1, 1⟩ true true = some .offen ∧ einsicht ⟨2010, 1, 2⟩ true false = some .besteht ∧
    nurHinweis188 ⟨2010, 1, 1⟩ true true = some .offen ∧ nurHinweis188 ⟨2010, 1, 2⟩ true true = some .besteht ∧
    nurHinweis188 ⟨2026, 12, 1⟩ true true = some .besteht ∧ nurHinweis188 ⟨2026, 12, 1⟩ true false = some .ausgeschlossen ∧
    nurHinweis188 ⟨2026, 12, 1⟩ false true = some .ausgeschlossen ∧ nurHinweis188 ⟨2009, 12, 31⟩ true true = none := by
  decide

theorem ausstr_form_und_signatur188 :
    anbringung188 ⟨2026, 12, 1⟩ .papier .papier = some (some .aufPapierurkunde) ∧
    anbringung188 ⟨2026, 12, 1⟩ .elektronisch .elektronisch = some (some .elektronischMitSignaturDerJustiz) ∧
    anbringung188 ⟨2026, 12, 1⟩ .elektronisch .papier = some (some .elektronischMitSignaturDerJustiz) ∧
    anbringung188 ⟨2026, 12, 1⟩ .papier .elektronisch = some (some .nichtGeregelt) ∧
    anbringung188 ⟨2009, 12, 31⟩ .papier .papier = none ∧ anbringung188 ⟨2010, 1, 1⟩ .papier .papier = some none ∧
    gerichtsurkundeSignieren188 ⟨2010, 1, 1⟩ true true = some .offen ∧ gerichtsurkundeSignieren188 ⟨2010, 1, 2⟩ true true = some .besteht ∧
    schriftform188 ⟨2026, 12, 1⟩ true = some .besteht ∧ schriftform188 ⟨2015, 1, 1⟩ true = some .besteht ∧
    schriftform188 ⟨2016, 6, 30⟩ false = some .nichtGeregelt ∧ schriftform188 ⟨2009, 12, 31⟩ true = some .nichtGeregelt ∧
    schriftform188 ⟨2010, 1, 1⟩ true = some .offen ∧ schriftform188 ⟨2004, 12, 31⟩ true = none ∧
    gerichtsurkundeSignieren188 ⟨2026, 12, 1⟩ true true = some .besteht ∧ gerichtsurkundeSignieren188 ⟨2026, 12, 1⟩ true false = some .nichtGeregelt ∧
    gerichtsurkundeSignieren188 ⟨2026, 12, 1⟩ false true = some .nichtGeregelt ∧ gerichtsurkundeSignieren188 ⟨2009, 12, 31⟩ true true = none := by
  decide

theorem ausstr_ueberbeglaubigung189_faelle :
    stelle189 ⟨2026, 12, 1⟩ = some (some .praesidentLandesgericht) ∧ stelle189 ⟨2009, 12, 31⟩ = some (some .praesidentGerichtshofErsterInstanz) ∧
    stelle189 ⟨2010, 1, 1⟩ = some none ∧ stelle189 ⟨2004, 12, 31⟩ = none ∧
    ueberbeglaubigung189 ⟨2026, 12, 1⟩ true true .gericht true = some .besteht ∧ ueberbeglaubigung189 ⟨2026, 12, 1⟩ true true .notar true = some .besteht ∧
    ueberbeglaubigung189 ⟨2026, 12, 1⟩ true true .andere true = some .nichtGeregelt ∧ ueberbeglaubigung189 ⟨2026, 12, 1⟩ true true .gericht false = some .nichtGeregelt ∧
    ueberbeglaubigung189 ⟨2026, 12, 1⟩ false true .gericht true = some .ausgeschlossen ∧
    ueberbeglaubigung189 ⟨2026, 12, 1⟩ true false .gericht true = some .nichtGeregelt ∧
    siegelBestaetigen189 ⟨2026, 12, 1⟩ false = some (some false) ∧ siegelBestaetigen189 ⟨2026, 12, 1⟩ true = some (some true) ∧
    siegelBestaetigen189 ⟨2009, 12, 31⟩ false = some (some true) ∧ siegelBestaetigen189 ⟨2010, 1, 1⟩ true = some none ∧
    siegelBestaetigen189 ⟨2004, 12, 31⟩ true = none ∧ signaturUeberbeglaubigung189 ⟨2010, 1, 1⟩ true = some .offen ∧
    signaturUeberbeglaubigung189 ⟨2026, 12, 1⟩ true = some .besteht ∧ signaturUeberbeglaubigung189 ⟨2026, 12, 1⟩ false = some .nichtGeregelt ∧
    signaturUeberbeglaubigung189 ⟨2009, 12, 31⟩ true = none := by
  decide

theorem ausstr_uebersetzung190_faelle :
    uebersetzer190 ⟨2026, 12, 1⟩ true true false false = some .besteht ∧ uebersetzer190 ⟨2026, 12, 1⟩ false false true true = some .besteht ∧
    uebersetzer190 ⟨2026, 12, 1⟩ false true true true = some .ausgeschlossen ∧ uebersetzer190 ⟨2026, 12, 1⟩ false false true false = some .ausgeschlossen ∧
    uebersetzer190 ⟨2026, 12, 1⟩ false false false true = some .ausgeschlossen ∧ uebersetzer190 ⟨2004, 12, 31⟩ true true false false = none ∧
    beifuegungen190 ⟨2026, 12, 1⟩ true true true true = some .besteht ∧ beifuegungen190 ⟨2026, 12, 1⟩ true false true true = some .ausgeschlossen ∧
    beifuegungen190 ⟨2026, 12, 1⟩ true true false true = some .ausgeschlossen ∧ beifuegungen190 ⟨2026, 12, 1⟩ true true true false = some .ausgeschlossen ∧
    beifuegungen190 ⟨2026, 12, 1⟩ false true true false = some .offen ∧ beifuegungen190 ⟨2004, 12, 31⟩ true true true true = none := by
  decide

/-- § 207k Abs 3: Der Todestag entscheidet, beide Seiten des 17. August 2015. -/
theorem ausstr_einwand191_faelle :
    einwand191 true ⟨2015, 8, 16⟩ = .nichtGeregelt ∧ einwand191 true ⟨2015, 8, 17⟩ = .besteht ∧ einwand191 true ⟨2007, 1, 1⟩ = .nichtGeregelt ∧
    einwand191 false ⟨2026, 12, 1⟩ = .nichtGeregelt := by
  decide

/-- Zwischen 2010 und 30. Juni 2016 ist nur Abs 2 des § 188 in früherer Fassung: die übrigen Regeln gelten schon im heutigen Wortlaut; vor 2010 verlangt das Protokoll eine Unterschrift oder ein Handzeichen mit Zeugen. § 186 gilt schon seit 2005. -/
theorem ausstr_beurkundung_zwischenzeit :
    unterschrift188 ⟨2012, 1, 1⟩ { musterLage188 with geburtstagImVermerk := true } = some (.nichtZuBestaetigen [.geburtsdatum]) ∧
    aufbewahrung188 ⟨2012, 1, 1⟩ ⟨2015, 1, 1⟩ true false = some .besteht ∧
    signaturUeberbeglaubigung189 ⟨2012, 1, 1⟩ true = some .besteht ∧
    protokoll188 ⟨2012, 1, 1⟩ ⟨true, true, true, true, true, false, true, 2, true, false, false, false⟩ = some (some [.unterschrift]) ∧
    protokoll188 ⟨2008, 1, 1⟩ ⟨true, true, true, true, true, false, false, 0, false, false, false, false⟩ = some (some [.unterschrift]) ∧
    schriftform188 ⟨2010, 1, 2⟩ true = some .besteht ∧
    bestaetigung186 ⟨2007, 1, 1⟩ { antrag := true, partei := false, vertretungNach810 := false } = some .nichtGeregelt ∧
    zeugnis186 ⟨2007, 1, 1⟩ true false .ja .nein = some .besteht := by
  decide

end AustrianLawLean.AussStrG.Beurkundungen
