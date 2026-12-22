import AustrianLawLean.EO.Vermoegensverzeichnis47
import AustrianLawLean.EO.Kosten74
import AustrianLawLean.EO.Pfandrecht88
import AustrianLawLean.EO.Einwendungen35

/-!
# Pfändung, Vermögensverzeichnis, Pfändungsregister, Pfandrecht und Nachpfändung (§§ 253 bis 257 EO)

Wie die Pfändung körperlicher Sachen bewirkt wird und was das Pfändungsprotokoll enthält (§ 253), wann das Vollstreckungsorgan am Vollzugsort ein Vermögensverzeichnis aufnimmt (§ 253a), wann die Kosten der Beteiligung am Vollzug nicht ersetzt werden (§ 253b), wie Pfändungen im Register ersichtlich werden und wer daraus Auskunft erhält (§§ 254, 255), wann das Pfandrecht entsteht, erlischt und welchen Rang es hat (§ 256) und wie bereits gepfändete Sachen nochmals gepfändet werden (§ 257). Die Voraussetzungen des § 47 Abs 1 Z 1, die Versuche und die Haft rechnen über `Vermoegensverzeichnis47`, die ziffermäßige Summe wie § 91 Abs 2 über `Pfandrecht88.pfaendung91`, der Kostenersatz über `Kosten74.ersatz74`, das unzulässig machende Recht wie `Einwendungen35.widerspruch37`, das offene Fristende über `Bewilligung7.rahmen7`. Die Verwahrung und die Pfändung bei Dritten (§§ 258 bis 263) stehen in `Verwahrung258`; die Beschreibung des Liegenschaftszubehörs (§ 140 Abs 3 Satz 2) ruft `weg257`, `pflicht253` und `vorlage254` aus `Schaetzung140`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 253 (`NOR40237113`), § 253a (`NOR40233763`), § 253b (`NOR40106042`), § 254 (`NOR12038132`), § 255 (`NOR40234120`), § 256 (`NOR40237114`), § 257 (`NOR40237115`).

Zitierte Normen außerhalb der Fassung: EO § 37 (`NOR40237068`), § 47 (`NOR40233559`), § 48 (`NOR40233560`), § 49 (`NOR40233561`), § 74 (`NOR40234045`), § 91 (`NOR40233598`), je über die genannten Module.

Zitate:
* **§ 253 EO:**
  * § 253 Abs 1 Satz 1: „Die Pfändung der in der Gewahrsame des Verpflichteten befindlichen körperlichen Sachen wird dadurch bewirkt, dass das Vollstreckungsorgan dieselben in einem Protokoll verzeichnet und beschreibt (Pfändungsprotokoll).“
  * § 253 Abs 1 Satz 2: „Das Vollstreckungsorgan hat auch den voraussichtlich erzielbaren Erlös anzugeben.“
  * § 253 Abs 1 Satz 3: „Werden die Pfandstücke nicht verwahrt, so ist die Pfändung in einer für jedermann leicht erkennbaren Weise durch Aufkleben von Pfändungsmarken oder, wenn dies nicht möglich ist oder nicht genügen würde, durch Anbringen von Pfändungsanzeigen an geeigneter Stelle, in denen angegeben wurde, was gepfändet wurde, ersichtlich zu machen.“
  * § 253 Abs 2 Satz 1: „In das Protokoll ist die Erklärung aufzunehmen, dass die verzeichneten Gegenstände zu Gunsten der vollstreckbaren Forderung des zu benennenden Gläubigers in Pfändung genommen wurden.“
  * § 253 Abs 2 Satz 2: „Die Forderung ist im Protokolle nach Kapital und Nebengebühren unter Bezugnahme auf den Exekutionstitel anzugeben.“
  * § 253 Abs 2 Satz 3: „Die Pfändung kann nur für eine ziffermäßig bestimmte Geldsumme stattfinden; ziffermäßige Angabe der vom Verpflichteten zu leistenden Nebengebühren ist nicht notwendig. im Pfändungsprotokoll ist der Wohnort des Gläubigers und seines Vertreters anzugeben.“
  * § 253 Abs 3 Satz 1: „Behaupten dritte Personen oder der Verpflichtete bei der Pfändung an den im Protokoll verzeichneten Sachen solche Rechte, die die Vornahme der Exekution unzulässig machen würden, so sind diese Ansprüche im Pfändungsprotokoll anzumerken.“
  * § 253 Abs 3 Satz 2: „Werden Name und genaue Anschrift des Dritten bekanntgegeben, so ist dieser vom Vollstreckungsorgan von der Pfändung zu verständigen.“
  * § 253 Abs 4 Satz 1: „Von dem Vollzug der Pfändung sind der betreibende Gläubiger und der Verpflichtete in Kenntnis zu setzen, es sei denn, dass sie bei der Pfändung anwesend oder vertreten waren oder dass ihnen eine Ausfertigung des Versteigerungsediktes unverweilt zugestellt wird.“
  * § 253 Abs 4 Satz 2: „Eine Ablichtung des Pfändungsprotokolls ist dem betreibenden Gläubiger auf Antrag und gegen Kostenersatz zu übersenden.“
* **§ 253a EO:**
  * § 253a Abs 1 Satz 1: „Liegen die Voraussetzungen des § 47 Abs. 1 Z 1 vor, so hat das Vollstreckungsorgan am Vollzugsort mit dem Verpflichteten ein Vermögensverzeichnis aufzunehmen.“
  * § 253a Abs 1 Satz 2: „Der betreibende Gläubiger kann dem Verpflichteten zur Ermittlung der in Exekution zu ziehenden Sachen Fragen durch das Vollstreckungsorgan stellen lassen oder mit dessen Zustimmung unmittelbar selbst stellen.“
  * § 253a Abs 2 Satz 1: „Wird der Verpflichtete zur Aufnahme eines Vermögensverzeichnisses nach Abs. 1 nicht angetroffen, so sind zwei weitere Versuche durchzuführen.“
  * § 253a Abs 2 Satz 2: „Verweigert der Verpflichtete ungerechtfertigter Weise die Abgabe des Vermögensverzeichnisses vor dem Vollstreckungsorgan, so hat das Vollstreckungsorgan den Verpflichteten zwangsweise vorzuführen.“
  * § 253a Abs 2 Satz 3: „Das Exekutionsgericht kann zu deren Erzwingung auch die Haft verhängen.“
  * § 253a Abs 3: „Hat der Verpflichtete zur Begleichung der Forderung einen Scheck zahlungshalber dem Vollstreckungsorgan übergeben, so ist das Vermögensverzeichnis erst aufzunehmen, wenn der rechtzeitig vorgelegte Scheck nicht eingelöst wird.“
  * § 253a Abs 4: „Wurde mit dem Verpflichteten kein Vermögensverzeichnis aufgenommen, weil dessen Aufnahme nach § 49 Abs. 1 unzulässig war, so kann der betreibende Gläubiger die Aufnahme eines Vermögensverzeichnisses nur gemeinsam mit einem neuerlichen Vollzug beantragen.“
* **§ 253b EO:**
  * § 253b Satz 1: „Der betreibende Gläubiger hat keinen Anspruch auf Ersatz der Kosten für die Beteiligung am Exekutionsvollzug, wenn die hereinzubringende Forderung an Kapital 2 700 Euro nicht übersteigt.“
  * § 253b Satz 2: „Prozesskosten oder Nebengebühren sind nur dann zu berücksichtigen, wenn sie allein Gegenstand des durchzusetzenden Anspruchs sind.“
* **§ 254 EO:**
  * § 254 Abs 1: „Das Vollstreckungsorgan hat jede vorgenommene Pfändung im Pfändungsregister ersichtlich zu machen.“
  * § 254 Abs 2: „Das Vollstreckungsorgan hat dem Exekutionsgericht das Pfändungsprotokoll vorzulegen.“
* **§ 255 EO:**
  * § 255: „Auskünfte aus dem Pfändungsregister sind allen Personen zu erteilen, welche glaubhaft machen, dass sie diese Auskünfte behufs Einleitung eines Rechtsstreites oder einer Exekution, zur Geltendmachung von Einwendungen gegen eine bereits eingeleitete Exekution oder aus anderen wichtigen Gründen bedürfen.“
* **§ 256 EO:**
  * § 256 Abs 1: „Durch die Pfändung erwirbt der betreibende Gläubiger für seine vollstreckbare Forderung ein Pfandrecht an den im Pfändungsprotokoll verzeichneten und beschriebenen körperlichen Sachen.“
  * § 256 Abs 2: „Das Pfandrecht erlischt nach zwei Jahren, wenn das Verkaufsverfahren nicht gehörig fortgesetzt wurde.“
  * § 256 Abs 3 Satz 1: „Erfolgt die Pfändung gleichzeitig zu Gunsten mehrerer Gläubiger, so stehen die hiedurch begründeten Pfandrechte im Range einander gleich.“
  * § 256 Abs 3 Satz 2: „Jedem dieser Gläubiger kommt die Stellung eines betreibenden Gläubigers zu.“
* **§ 257 EO:**
  * § 257 Abs 1 Satz 1: „Die Pfändung von körperlichen Sachen, welche bereits zu Gunsten einer anderen vollstreckbaren Forderung pfandweise verzeichnet und beschrieben sind, geschieht durch Anmerkung auf dem vorhandenen Pfändungsprotokoll.“
  * § 257 Abs 1 Satz 2: „In der Anmerkung ist der Name des betreibenden Gläubigers, auf dessen Antrag diese weitere Pfändung stattfindet, dessen und seines Vertreters Wohnort und die vollstreckbare Forderung (§ 253 Abs. 2) zu bezeichnen.“
  * § 257 Abs 3: „Jedem Gläubiger, zu dessen Gunsten Pfändung stattfindet, kommt die Stellung eines betreibenden Gläubigers zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 253 (19 Treffer; nur die ersten zehn gespeichert und gelesen), § 253a (4 Treffer), § 253b (4 Treffer), § 254 (0 Treffer), § 255 (1 Treffer), § 256 (19 Treffer; nur die ersten zehn gespeichert und gelesen), § 257 (2 Treffer). Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den gespeicherten Treffern: LG für ZRS Graz (RGZ0000011), LG Eisenstadt (RES0000101, RES0000084, RES0000026), LG Feldkirch (RFE0000140), Landesgericht mit ECLI-Gerichtscode LG00469 (RRD0000031), LG für ZRS Wien (RWZ0000091), LG Krems an der Donau (RKR0000206).

Frühere Fassungen (Geltung nach RIS): § 253 lautete von 1. 7. 1914 bis 30. 9. 1995 (`NOR12021176`) in Abs 1 nur wie der heutige Satz 1 (‚in einem Protokolle verzeichnet und beschreibt‘), ohne Erlös und Pfändungsmarken; Abs 3 nannte nur ‚dritte Personen‘, Abs 4 Satz 1 ordnete die Zustellung des Bewilligungsbeschlusses bei der Pfändung an. Von 1. 7. 1996 bis 29. 2. 2008 (`NOR12038130`) kamen der Erlös und die Ersichtlichmachung ‚in einer für jedermann leicht erkennbaren Weise‘ hinzu, von 1. 3. 2008 bis 30. 6. 2021 (`NOR40096464`) die Marken und Anzeigen. § 253a lautete von 1. 7. 1996 bis 31. 8. 2005 (`NOR12038131`) in Abs 1 Satz 1: ‚Der Verpflichtete hat am Vollzugsort dem Vollstreckungsorgan ein Vermögensverzeichnis vorzulegen und es zu unterfertigen, wenn der Vollzug erfolglos geblieben ist, …‘; Satz 2 und Abs 2 (Scheck) wie heute Abs 1 Satz 2 und Abs 3. § 47 Abs 2 lautete von 1. 10. 1995 bis 31. 8. 2005 (`NOR12038084`) mit Z 1 (erfolgloser Vollzug) und Z 2 (erfolglose Exekution nach § 294a). § 253b nannte von 1. 9. 2005 bis 30. 6. 2009 (`NOR40066144`) ‚2.000 Euro‘. § 255 lautete bis 30. 6. 1996 (`NOR12021179`, ab 1. 1. 1898) und bis 30. 6. 2021 (`NOR12038133`) wie heute. § 256 Abs 2 lautete von 1. 8. 1989 bis 30. 6. 1996 (`NOR12021180`): ‚(2) Dieses Pfandrecht erlischt, wenn der Antrag auf Bewilligung des Verkaufes (§. 264) nicht innerhalb eines Jahres seit dem Tage der Pfändungsvornahme gestellt und das Verkaufsverfahren gehörig fortgesetzt wird.‘; von 1. 7. 1996 bis 30. 6. 2021 (`NOR12038134`) wie heute. § 257 hatte von 1. 8. 1989 bis 30. 6. 1996 (`NOR12021181`) einen Abs 2 (Anmerkung ohne neuerliche Erhebungen), seit `NOR12038135` (ab 1. 7. 1996) aufgehoben.

Rechtssätze im Wortlaut:
* § 253, OGH **RS0003482** (`ECLI:AT:OGH0002:1956:RS0003482`, 7Ob522/56; 3Ob2021/96v; 10Ob49/14z; 2014-08-26): »Auf eine Sicherheistsleistung (Kaution) kann eine Exekution nach den §§ 253 oder 262 EO nicht geführt, sondern nur der allfällige Rückforderungsanspruch nach den Bestimmungen der §§ 294 ff EO in Exekution gezogen werden.« Einordnung: Kaution: keine Fahrnisexekution nach §§ 253 oder 262 auf die Sicherheitsleistung, nur auf den Rückforderungsanspruch (§§ 294 ff); Gegenstand der Exekution, nicht modelliert.
* § 253, OGH **RS0028107** (`ECLI:AT:OGH0002:1994:RS0028107`, 3Ob54/94; 3Ob28/99k; 1999-06-28): »Die pfandweise Beschreibung nach § 331 EO dienet der Klarstellung von Umfang und Beschaffenheit des Rechts, sie ist nicht rechtsbegründend. Festzuhalten sind die für die Ausübung des Rechtes dem Verpflichteten obliegende Gegenleistungen. Die pfandweise Beschreibung eines gepfändeten Wohnungseigentumsanwartschaftsrechts ist tunlich.« Einordnung: Anderer Inhalt: pfandweise Beschreibung nach § 331 bei der Exekution auf andere Vermögensrechte; außerhalb des Moduls, nicht modelliert.
* § 253, OGH **RS0110841** (`ECLI:AT:OGH0002:1998:RS0110841`, 3Ob236/98x; 1998-10-07): »Kraftfahrzeugwracks auf einem Schrottplatz, die eine Identifizierung nach Marke und Type nicht mehr mühelos ermöglichen, bedürfen keiner näheren Beschreibung im Pfändungsprotokoll. Nicht erforderlich ist auch deren Zählung, solange eine solche nicht wegen besonderer wertbestimmender Faktoren geboten ist.« Einordnung: Umfang der Beschreibung (Kraftfahrzeugwracks); ob die Beschreibung genügt, ist die Unterscheidung in `Beschreibung253`; nicht eigens gerechnet.
* § 253, OGH **RS0003544** (`ECLI:AT:OGH0002:1987:RS0003544`, 3Ob81/87; 3Ob71/92; 1Ob5/93; 3Ob236/98x; 1998-10-07): »Eine mangelhafte Verzeichnung und Beschreibung des Pfandgegenstandes im Pfändungsprotokoll hat auf die Gültigkeit der Pfändung keinen Einfluß, wenn nur kein Zweifel über die Identität des Pfandgegenstandes besteht.« Einordnung: Ergänzt § 253 Abs 1 Satz 1 und § 256 Abs 1 (siehe Spannungen); gerechnet in `pfandrechtNach256`. Die Entscheidungen fallen in die Fassungen `NOR12021176` und `NOR12038130`, deren Abs 1 Satz 1 bis auf ‚Protokolle‘ wie heute lautet.
* § 253, OGH **RS0010324** (`ECLI:AT:OGH0002:1993:RS0010324`, 1Ob5/93; 1993-06-22): »Eine Pfändung wird nicht schon allein deshalb unwirksam, daß der Vollstrecker die Pfändung an einer anderen Stelle oder an einem anderen Ort vornimmt als ihm aufgetragen wurde, oder daß er Sachen pfändet, die sich nicht in der Gewahrsame des Verpflichteten befinden.« Einordnung: Ergänzt § 253 Abs 1 Satz 1 (siehe Spannungen); gerechnet in `pfandrechtNach256`. Zur Fassung `NOR12021176`, Abs 1 Satz 1 wie heute.
* § 253, OGH **RS0003550** (`ECLI:AT:OGH0002:1992:RS0003550`, 3Ob71/92; 1992-08-26): »Der Bleistiftwert ist kein notwendiger Bestandteil der Beschreibung; er bildet keinen Teil der Beschreibung der Pfandgegenstände.« Einordnung: Zur Fassung `NOR12021176`, die den heutigen Abs 1 Satz 2 (Angabe des voraussichtlichen Erlöses) noch nicht enthielt. Dass der Erlös kein Teil der Beschreibung ist, gilt weiter: `pflicht253` verlangt die Angabe, `pfandrechtNach256` liest sie nicht; nicht eigens gerechnet.
* § 253, OGH **RS0003538** (`ECLI:AT:OGH0002:1992:RS0003538`, 3Ob71/92; 1992-08-26): »Bei der Beschreibung der Pfandgegenstände kommt es in erster Linie darauf an, ob der Verpflichtete die Identität der Gegenstände, die gepfändet werden sollten, eindeutig erkennen konnte. Ferner ist für die Frage der Identifizierbarkeit der im Pfändungsprotokoll verzeichneten Gegenstände die Anbringung von Pfändungsmarken von Bedeutung. Diese Anbringung ist zwar nicht Voraussetzung dafür, daß ein exekutives Pfandrecht erworben wird (Heller - Berger - Stix II 1693), sie dient aber gerade für die spätere Identifizierung der gepfändeten Gegenstände (Heller - Berger - Stix II 1736).« Einordnung: Zur Fassung `NOR12021176` ohne den heutigen Abs 1 Satz 3 (Pfändungsmarken). Die Erkennbarkeit der Identität ist die Wertung in `Beschreibung253.mangelhaft`; dass die Marken keine Voraussetzung des Pfandrechts sind, folgt `pfandrechtNach256`, das die Kennzeichnung (`kennzeichnung253`) nicht liest; nicht eigens gerechnet.
* § 253, OGH **RS0003496** (`ECLI:AT:OGH0002:1951:RS0003496`, 2Ob694/50; 3Ob146/88; 3Ob46/90; 1990-12-19): »Pfändung und Verkauf von Mobilien zur Hereinbringung der Forderung eines Devisenausländers bedürfen keiner Bewilligung der Österreichischen Nationalbank.« Einordnung: Anderer Inhalt: Devisenrecht; nicht modelliert.
* § 253, OGH **RS0002083** (`ECLI:AT:OGH0002:1962:RS0002083`, 3Ob42/62; 3Ob125/83; 3Ob56/84; 1984-05-23): »Mitgewahrsame eines Ehegatten hindert nicht die Pfändung.« Einordnung: Folgerung: Mitgewahrsame eines Ehegatten zählt als Gewahrsame des Verpflichteten (Tatsache in `pfandrechtNach256`); nicht eigens gerechnet.
* § 253, OGH **RS0003501** (`ECLI:AT:OGH0002:1934:RS0003501`, 3Ob713/34; 3Ob56/84; 1984-05-23): »Die vom Hauptmieter dem Untermieter in dem untervermieteten Raume zur Benützung überlassenen Fahrnisse des Hauptmieters befinden sich in der Mitgewahrsame des Mieters und des Untermieters.« Einordnung: Wer Gewahrsame hat, ist Tatfrage (Haupt- und Untermieter); nicht modelliert.
* § 253a, OGH **RS0113235** (`ECLI:AT:OGH0002:2000:RS0113235`, 3Ob166/99d; 2000-02-29): »Aufträge vom betreibenden Gläubiger zur Vorlage von Urkunden sind bei der Aufnahme eines Vermögensverzeichnisses nicht vorgesehen. Es dürfen nur zusätzliche Fragen des betreibenden Gläubigers in das Vermögensverzeichnis aufgenommen werden.« Einordnung: Zu § 253a in der Fassung `NOR12038131` (1. 7. 1996 bis 31. 8. 2005), deren Abs 1 Satz 2 wortgleich mit dem heutigen Abs 1 Satz 2 ist. Ergänzt § 253a Abs 1 Satz 2 (siehe Spannungen); gerechnet in `frageNach253a` wie `Vermoegensverzeichnis47.zusatzNach47` (`frage253a_wie_47`).
* § 253a, OGH **RS0113234** (`ECLI:AT:OGH0002:2000:RS0113234`, 3Ob166/99d; 2000-02-29): »Wird dem betreibenden Gläubiger die Möglichkeit, dem Verpflichteten zur Ermittlung der in Exekution zu ziehenden Sachen Fragen durch das Vollstreckungsorgan stellen lassen oder mit dessen Zustimmung unmittelbar selbst stellen, vor und bei der Aufnahme des Vermögensverzeichnisses nicht eingeräumt, ist grundsätzlich eine Ergänzung oder Berichtung zuzulassen.« Einordnung: Folge, wenn das Fragerecht des Abs 1 Satz 2 nicht eingeräumt wurde (Ergänzung oder Berichtigung des Verzeichnisses); zur Fassung `NOR12038131` mit gleichem Satz 2; nicht modelliert.
* § 253a, OGH **RS0107714** (`ECLI:AT:OGH0002:1997:RS0107714`, 3Ob2429/96v; 1997-03-26): »Beantragt der betreibende Gläubiger Lohnpfändung und Fahrnisexekution, ist ein Vermögensverzeichnis erst dann vorzulegen und zu unterfertigen, wenn beide Voraussetzungen des § 47 Abs 2 EO gegeben sind.« Einordnung: Frühere Gliederung: § 47 Abs 2 in der Fassung `NOR12038084` (1. 10. 1995 bis 31. 8. 2005) mit Z 1 (erfolgloser Vollzug) und Z 2 (erfolglose Exekution nach § 294a), heute § 47 Abs 1 Z 1 und Z 2 (§ 295). Schränkt § 253a Abs 1 Satz 1 ein (siehe Spannungen); gerechnet in `aufnahmeNach253a` wie `Vermoegensverzeichnis47.pflichtNach47`.
* § 253a, OGH **RS0107716** (`ECLI:AT:OGH0002:1997:RS0107716`, 3Ob2429/96v; 1997-03-26): »Unter den übrigen Voraussetzungen ist ein Antrag auf Vorlage und Unterfertigung des Vermögensverzeichnisses ohne neuerlichen Vollzug der Fahrnisexekution auch dann zu bewilligen, wenn - bei Untätigkeit des Gerichtes - zwischen dem erfolglosen Vollzug der Fahrnisexekution und dem Antrag mehr als neun Monate verstrichen sind.« Einordnung: Frühere Rechtslage: Antrag ohne neuerlichen Vollzug nach mehr als neun Monaten, zu § 47 in der Fassung `NOR12038084`; heute regeln § 49 Abs 1 und § 253a Abs 4 (`antrag253a`) den neuerlichen Antrag; keine Sicht des geltenden Rechts, nicht modelliert.
* § 253b, LG für ZRS Graz **RGZ0000011** (`ECLI:AT:LG00638:2006:RGZ0000011`, 4R474/05p; 2006-02-13; Gericht zweiter Instanz, nicht bindend): »Nach der neuen Rechtslage ist anders als aufgrund der "Vorgängerregelung" in § 74 Abs 1 letzter Satz EO in der Fassung der EO-Novelle 1995 die Notwendigkeit der Intervention im Sinn des § 74 Abs 1 EO zu prüfen.« Einordnung: Zu § 253b in der Fassung `NOR40066144` (1. 9. 2005 bis 30. 6. 2009, Grenze ‚2.000 Euro‘, sonst wie heute). Über der Grenze prüft § 74 Abs 1 die Notwendigkeit: gerechnet in `ersatz253b` über `Kosten74.ersatz74` (Notwendigkeit des Postens als Wertung).
* § 253b, LG Eisenstadt **RES0000101** (`ECLI:AT:LG00309:2005:RES0000101`, 13R285/05t; 2005-12-12; Gericht zweiter Instanz, nicht bindend): »1. Aus TP 7 RATG kann nicht abgeleitet werden, dass damit eine Intervention beim Vollzug einer Fahrnisexekution grundsätzlich als notwendig und deshalb auch als die Kostenersatzpflicht des Verpflichteten auslösend anzusehen ist. Die Anwendung dieser Bestimmung setzt vielmehr eine notwendige Intervention voraus. Nur wenn - als Ergebnis eines ersten Prüfungsschrittes - die Notwendigkeit bejaht wird, stellt sich überhaupt die Frage nach der Honorierung dieser Leistung. 2. Kosten für die Intervention beim Vollzug sind nur dann zuzusprechen, wenn über das normale Maß hinaus Schwierigkeiten tatsächlicher oder rechtlicher Art aufgetreten sind (oder zu erwarten waren), die der Gerichtsvollzieher allein nicht zu bewältigen imstande war.« Einordnung: Zur Fassung `NOR40066144`. Notwendigkeit der Intervention als Voraussetzung des Ersatzes: die Wertung des Postens in `ersatz253b`; die Honorierung nach TP 7 RATG ist nicht modelliert.
* § 253b, LG Eisenstadt **RES0000084** (`ECLI:AT:LG00309:2005:RES0000084`, 13R234/05t; 2005-10-31; Gericht zweiter Instanz, nicht bindend): »Aus TP 7 RATG kann nicht abgeleitet werden, dass damit eine Intervention als solche beim Vollzug einer Fahrnisexekution als grundsätzlich notwendig und deshalb auch als die Kostenersatzpflicht des Verpflichteten auslösend anzusehen ist. Diese Bestimmung setzt vielmehr eine notwendige Intervention voraus. Nur wenn - als Ergebnis eines ersten Prüfungsschrittes - die Notwendigkeit bejaht wird, stellt sich überhaupt die Frage nach der Honorierung dieser Leistung.« Einordnung: Wie RES0000101; gerechnet in `ersatz253b` (Notwendigkeit), TP 7 RATG nicht modelliert.
* § 253b, LG Feldkirch **RFE0000140** (`ECLI:AT:LG00929:2005:RFE0000140`, 2R245/05b; 2005-09-26; Gericht zweiter Instanz, nicht bindend): »1. Durch § 253b EO, neu geschaffen durch die EO-Nov 2005, wurde lediglich die vom VfGH im Erkenntnis vom 21.6.2001, G 198-200/01, als akzeptabel bezeichnete Bagatellgrenze eingeführt. An den Voraussetzungen für einen Kostenersatz bei der Beteiligung am Exekutionsvollzug, wenn die hereinzubringende Forderung an Kapital EUR 2.000,-- übersteigt, ändert diese Bestimmung nichts. 2. In Exekutionsverfahren, in denen die hereinzubringende Forderung an Kapital Eur2.000,- übersteigt, ist der Zuspruch von Inverventionskosten grundsätzlich davon abhängig, ob die Beteiligung - ex ante betrachtet- zur Rechtsverwirklichung notwendig war. Davon ist nur auszugehen, wenn sie entweder zielführend im Sinn eines ohne Beteiligung nicht erzielten Pfändungserfolgs oder der Behebung sonstiger Schwierigkeiten sachlicher oder rechtlicher Natur, die sich beim Vollzug ergeben, dienlich war. Ergeben sich die Umstände für die Notwendigkeit nicht aus der Aktenlage, sind sie vom betreibenden Gläubiger konkret zu behaupten und zu bescheinigen. Erst wenn die Notwendigkeit bejaht wird, ist die Beteiligung nach TP7 Abs 1 letzter Satz RAT zu honorieren, sofern nicht besondere Gründe vorliegen, die nur eine Entlohung nach TP 7 Abs 1 erster Satz RAT rechtfertigen.« Einordnung: Zur Fassung `NOR40066144` mit ‚2.000 Euro‘ (heute 2 700 Euro). Über der Grenze entscheidet die Notwendigkeit ex ante: gerechnet in `ersatz253b`; Bescheinigung und Tarif nicht modelliert.
* § 255, OGH **RS0003554** (`ECLI:AT:OGH0002:1989:RS0003554`, 3Ob527/89; 1989-06-14): »Die Erteilung von generellen Auskünften über Klagen und Zwangsvollstreckungen an Auskunfteien ist durch die Bestimmungen der §§ 219 Abs 2 ZPO und 255 EO nicht gedeckt.« Einordnung: Zu § 255 in der Fassung `NOR12021179` (1. 1. 1898 bis 30. 6. 1996), bis auf die Rechtschreibung wortgleich. Schränkt § 255 ein (siehe Spannungen); gerechnet in `auskunftNach255`.
* § 256, OGH **RS0034710** (`ECLI:AT:OGH0002:1960:RS0034710`, 2Ob413/60; 5Ob136/63; 4Ob514/64; 4Ob108/65; 4Ob33/67; 1Ob31/68 (1Ob32/68); 2Ob270/68; 6Ob335/68; 5Ob71/69; 5Ob7/70; 8Ob135/70; 8Ob217/70; 2Ob303/70 (2Ob306/70); 8Ob10/72; 1Ob104/72; 1Ob116/72; 1Ob64/73; 7Ob66/73; 8Ob107/73; 1Ob176/73; 7Ob9/74; 4Ob3/74 (4Ob4/74); 1Ob47/75; 8Ob142/75; 6Ob122/75; 1Ob327/75; 8Ob281/75; 7Ob4/76; 7Ob544/76; 8Ob44/76; 1Ob658/76; 4Ob95/76; 8Ob20/77; 1Ob555/77; 5Ob647/77; 8Ob140/77; 2Ob70/78; 8Ob141/78; 8Ob169/78; 8Ob218/78; 1Ob645/79; 8Ob81/79 (8Ob82/79); 2Ob165/79; 2Ob115/79; 8Ob11/80; 7Ob34/80; 4Ob335/80; 4Ob144/80; 7Ob512/81; 2Ob3/81; 2Ob25/81 (2Ob26/81); 4Ob550/81; 7Ob762/81; 5Ob563/81; 8Ob546/81; 2Ob232/82; 8Ob282/82; 7Ob723/83; 4Ob32/84; 2Ob39/84; 1Ob705/87; 6Ob683/87; 7Ob17/88; 4Ob83/88; 2Ob575/88; 2Ob102/88 (2Ob103/88); 8Ob33/89; 5Ob595/89; 2Ob77/89; 3Ob613/89; 2Ob38/91; 3Ob560/91; 1Ob568/91 (1Ob567/92); 8Ob1008/93; 3Ob531/94; 1Ob561/95; 2Ob2059/96z; 5Ob93/97f; 5Ob216/97v; 5Ob223/97y; 5Ob261/97m; 5Ob203/97g; 5Ob255/97d; 5Ob168/97k; 5Ob166/97s; 5Ob164/97x; 5Ob198/97x; 5Ob167/97p; 5Ob163/97z; 5Ob115/97s; 5Ob171/97a; 5Ob172/97y; 5Ob252/97p; 5Ob193/97m; 5Ob192/97i; 5Ob170/97d; 5Ob248/97z; 5Ob209/97i; 5Ob190/97w; 5Ob165/97v; 5Ob289/97d; 5Ob308/97y; 5Ob354/97p; 5Ob341/97a; 5Ob334/97x; 5Ob386/97v; 5Ob314/97f; 5Ob328/97i; 5Ob321/97k; 2Ob295/97m; 5Ob302/97s; 5Ob415/97h; 1Ob418/97w; 10Ob288/98w; 2Ob97/99z; 7Ob154/99v; 6Ob252/99y; 10Ob63/00p; 1Ob59/00h; 6Ob43/00t; 1Ob115/00v; 7Ob140/01s (7Ob141/01p); 3Ob194/02d; 6Ob52/03w; 7Ob291/03z; 5Ob222/05s; 10Ob10/08f; 5Ob215/08s; 1Ob165/09k; 4Ob125/09z; 6Ob183/10w; 8Ob58/10b; 4Ob191/10g; 17Ob9/11i; 8Ob16/11b; 7Ob23/12a; 2Ob7/12m; 9ObA129/14g; 1Ob211/14g; 6Ob223/16m; 2Ob32/20z; 1Ob116/20w; 1Ob215/22g; 2022-12-20): »Es kommt nicht auf die längere oder kürzere Dauer der Untätigkeit (hier: elf Monate) an, sondern auf den Umstand, ob diese Untätigkeit gerechtfertigt gewesen ist. In dieser Hinsicht trifft den Kläger die Behauptungspflicht und Beweispflicht. Keineswegs darf das Gericht von Amts wegen Erhebungen über die Ursache der Untätigkeit des Klägers durchführen (vgl zB 4 Ob 170/54 vom 10.05.1955 = JBl 1955,552).« Einordnung: Anderer Zusammenhang: gehörige Fortsetzung bei der Unterbrechung der Verjährung (§ 1497 ABGB); ob die Untätigkeit gerechtfertigt ist, steckt in der Wertung ‚nicht gehörig fortgesetzt‘ von `erloeschenNach256`; nicht modelliert.
* § 256, OGH **RS0003557** (`ECLI:AT:OGH0002:1960:RS0003557`, 3Ob134/60; 3Ob189/97h; 4Ob125/09z; 2010-02-23): »Eine Hemmung der einjährigen Frist des § 256 Abs 2 EO tritt nur insoweit ein, als die Ursache der Verzögerung des exekutiven Verkaufes außerhalb des Willensbereiches der betreibenden Partei liegt. Die Frist des § 256 EO beginnt bei einem Sicherungspfandrecht erst mit Eintritt der Vollstreckbarkeits zu laufen.« Einordnung: Nennt die ‚einjährige Frist‘ des § 256 Abs 2 in der Fassung `NOR12021180` (1. 8. 1989 bis 30. 6. 1996): ‚innerhalb eines Jahres seit dem Tage der Pfändungsvornahme‘; seit `NOR12038134` (ab 1. 7. 1996) und heute zwei Jahre. Die Kette reicht bis 4Ob125/09z (2010), also unter die Zweijahresfrist: lebende Sicht. Ergänzt § 256 Abs 2 (siehe Spannungen); gerechnet in `endeNach256`.
* § 256, OGH **RS0003582** (`ECLI:AT:OGH0002:1960:RS0003582`, 3Ob236/60; 3Ob189/97h; 4Ob125/09z; 2010-02-23): »Von einer nicht gehörigen Fortsetzung des Exekutionsverfahrens kann nur gesprochen werden, wenn der betreibende Gläubiger zwecklos die Ausnützung des Pfandrechtes verzögert.« Einordnung: Bedeutung von ‚nicht gehörig fortgesetzt‘: die Wertung in `erloeschenNach256`; nicht eigens gerechnet.
* § 256, Landesgericht (ECLI-Gerichtscode LG00469) **RRD0000031** (`ECLI:AT:LG00469:2008:RRD0000031`, 6R123/08t; 2008-05-15; Gericht zweiter Instanz, nicht bindend): »Die Aufschiebung der Exekution über Antrag des betreibenden Gläubigers gemäß § 45a EO führt nicht zu einer Hemmung der Frist des § 256 Abs.2 EO, weil die mit der Aufschiebung verbundene Verzögerung dem Willensbereich des betreibenden Gläubigers zuzuordnen ist.« Einordnung: Lesart `Lesart256.hemmtNicht` (siehe Spannungen); gerechnet in `endeNach256`.
* § 256, LG für ZRS Wien **RWZ0000091** (`ECLI:AT:LG00003:2006:RWZ0000091`, 46R988/05t; 2006-01-27; Gericht zweiter Instanz, nicht bindend): »Die Frist des § 256 Abs 2 EO wird durch eine Aufschiebung gemäß § 45a EO gehemmt.« Einordnung: Lesart `Lesart256.hemmt` (siehe Spannungen); gerechnet in `endeNach256`.
* § 256, LG Krems an der Donau **RKR0000206** (`ECLI:AT:LG00129:2004:RKR0000011`, 1R138/04f; 2004-07-23; Gericht zweiter Instanz, nicht bindend): »Zur Bewilligung der Fahrnisexekution ist dasjenige Gericht zuständig, in dessen Sprengel sich nach den Angaben des betreibenden Gläubigers die Sachen befinden, auf die Exekution geführt wird. Die in § 249 Abs 2 a EO vorgesehene Überweisung des Verfahrens ist gerade dann von Bedeutung, wenn die Exekution von einem Gericht bewilligt wurde, in dessen Sprengel sich keine Fahrnisse des Verpflichteten befanden, es ist nicht anzunehmen, dass der Gesetzgeber die Überweisung des Verfahrens an ein anderes Gericht vorschreibt, obwohl die dem Verfahren zugrunde liegende Exekutionsbewilligung nichtig ist.« Einordnung: Anderer Inhalt: Zuständigkeit für die Bewilligung der Fahrnisexekution und Überweisung nach § 249 Abs 2a; außerhalb des Moduls, nicht modelliert. Der gespeicherte Treffer trägt die ECLI-Endung ‚RKR0000011‘.
* § 256, LG Eisenstadt **RES0000026** (`ECLI:AT:LG00309:2004:RES0000026`, 13R34/04d; 2004-06-16; Gericht zweiter Instanz, nicht bindend): »Die Aufschiebung der Exekution infolge Abschlusses einer Zahlungsvereinbarung über Antrag des betreibenden Gläubigers führt nicht zu einer Hemmung der Frist des § 256 Abs. 2 EO führt. In diesem Fall liegt nämlich nicht die Ursache der Verzögerung des exekutiven Verkaufs außerhalb des Willensbereichs des betreibenden Gläubigers.« Einordnung: Wie RRD0000031: Lesart `Lesart256.hemmtNicht` (siehe Spannungen).
* § 256, OGH **RS0003586** (`ECLI:AT:OGH0002:1935:RS0003586`, 1Ob768/35; 3Ob100/03g; 2003-07-17): »Die Vorschrift des § 256 Abs2 EO über die zeitliche Begrenzung des richterlichen Sachpfandrechtes kann auf das Anspruchspfandrecht nicht ausgedehnt werden.« Einordnung: Umfang: § 256 Abs 2 gilt nur für das Pfandrecht an körperlichen Sachen; `erloeschenNach256` rechnet nur dieses; nicht eigens gerechnet.
* § 256, OGH **RS0003597** (`ECLI:AT:OGH0002:1965:RS0003597`, 3Ob146/65; 3Ob189/97h; 1997-12-17): »Der Schuldner hat Anspruch darauf, daß Pfändungen entweder zum Realisierungszwecke ausgenützt werden oder daß nach Ablauf der ausreichenden Frist des § 256 EO die Gebundenheit seines gepfändeten Vermögens aufhört, wenn der Gläubiger zwecklos die Ausnützung des Pfandrechtes verzögert (SZ 20/74). Es hätte ihm, wie der OGH schon in der Entscheidung GlUNF 677 ausgesprochen hat, nach der Verständigung von der Erfolglosigkeit der Fahrnisversteigerung oblegen, einen Antrag auf Fortsetzung des Verkaufsverfahrens innerhalb der noch offen Frist des § 256 Abs 2 EO zu stellen. Hieran kann auch der Umstand nichts ändern, daß die Verständigung von der Ergebnislosigkeit nicht mit E-Form 259, sondern mit Geo-Form Nr 13, also ohne Aufforderung zur Antragstellung, erfolgte (vgl die zitierte Entscheidung und Neumann-Lichtblau S 856).« Einordnung: Zweck der Frist und gehörige Fortsetzung durch einen Antrag innerhalb der offenen Frist (Entscheidung 1997 zur Fassung `NOR12038134`, wie heute): Wertung in `erloeschenNach256`; nicht eigens gerechnet.
* § 256, OGH **RS0011642** (`ECLI:AT:OGH0002:1993:RS0011642`, 3Ob166/93; 1993-10-20): »Im Fall der Abweisung des auf Fortsetzung des Verkaufsverfahrens gerichteten Antrags des betreibenden Gläubigers ist die Einstellung nicht erforderlich, um die vom Gesetzgeber durch die Regelung der §§279a und 280 Abs. 2 EO angestrebte ordnungsgemäße Beendigung des Exekutionsverfahrens zu erreichen. Der in diesen Bestimmungen vorgesehene Auftrag an den betreibenden Gläubiger ist nämlich nur zweckmäßig, um zu klären, ob sein Pfandrecht gemäß § 256 Abs. 2 EO erloschen ist. Hiefür ist die Einstellung aber nicht erforderlich, weil infolge der Abweisung des Antrags auch ohne sie feststeht, daß der betreibende Gläubiger das Verkaufsverfahren nicht gehörig fortgesetzt hat.« Einordnung: Folgerung: nach Abweisung des Fortsetzungsantrags ist das Verkaufsverfahren nicht gehörig fortgesetzt (Wertung `ja` in `erloeschenNach256`); zur Fassung `NOR12021180` mit gleichem ‚gehörig fortgesetzt‘; nicht eigens gerechnet.
* § 257, OGH **RS0003618** (`ECLI:AT:OGH0002:1957:RS0003618`, 1Ob21/57; 1Ob1/91; 1991-03-06): »Zum Wesen des Beitritts zu einem Exekutionsverfahren. Aus § 71 EO kann kein Anspruch jedes Verfahrensfremden abgeleitet werden, daß in allen Exekutionsverfahren zureichende Bekanntmachungen stattfinden müssen. Kein Amtshaftungsanspruch eines Betreibenden, der mangels eines wirksamen Pfandrechtes nicht vom Versteigerungstermin verständigt wurde.« Einordnung: Anderer Inhalt: Beitritt, Bekanntmachungen nach § 71, Amtshaftung; zur Fassung `NOR12021181` (1. 8. 1989 bis 30. 6. 1996, mit dem später aufgehobenen Abs 2); nicht modelliert.
* § 257, OGH **RS0001003** (`ECLI:AT:OGH0002:1971:RS0001003`, 3Ob95/71; 1971-09-15): »Rechte iS des § 37 EO sind zB Eigentum, Fruchtgenuß, Sicherungsübereignung, Besitz, Mietrechte, nicht aber Pfand- oder Vorzugsrechte, wenn sich der Dritte nicht im Besitz der Sache befindet. Solche Rechte können nur mit einer Feststellungsklage geltend gemacht werden. Das Verhältnis der Pfändungspfandgläubiger zueinander richtet sich nach den §§ 253, 256 Abs 3 und 257 EO.« Einordnung: Pfand- oder Vorzugsrechte ohne Besitz sind keine Rechte nach § 37 (dazu § 258 in `Verwahrung258`); das Verhältnis der Pfändungspfandgläubiger richtet sich nach §§ 253, 256 Abs 3 und 257: Quelle für `rang256` und `stellung257`; nicht eigens gerechnet.

## Spannungen

### Mangelhafte Beschreibung schadet nicht
**Art:** Ergänzung

**Wortlaut:** § 256 Abs 1 EO (`NOR40237114`): „Durch die Pfändung erwirbt der betreibende Gläubiger für seine vollstreckbare Forderung ein Pfandrecht an den im Pfändungsprotokoll verzeichneten und beschriebenen körperlichen Sachen.“

**Rechtsprechung:** OGH RS0003544, 3Ob81/87, zuletzt 3Ob236/98x, 1998-10-07: »Eine mangelhafte Verzeichnung und Beschreibung des Pfandgegenstandes im Pfändungsprotokoll hat auf die Gültigkeit der Pfändung keinen Einfluß, wenn nur kein Zweifel über die Identität des Pfandgegenstandes besteht.«

**Modell:** `pfandrechtNach256` gibt bei mangelhafter Beschreibung nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `folgeWenn` der Wertung, dass die Identität zweifelsfrei ist; zusammen `offen` (`pfandrecht256_beispiele`).

### Pfändung außerhalb der Gewahrsame des Verpflichteten
**Art:** Ergänzung

**Wortlaut:** § 253 Abs 1 Satz 1 EO (`NOR40237113`): „Die Pfändung der in der Gewahrsame des Verpflichteten befindlichen körperlichen Sachen wird dadurch bewirkt, dass das Vollstreckungsorgan dieselben in einem Protokoll verzeichnet und beschreibt (Pfändungsprotokoll).“

**Rechtsprechung:** OGH RS0010324, 1Ob5/93, 1993-06-22: »Eine Pfändung wird nicht schon allein deshalb unwirksam, daß der Vollstrecker die Pfändung an einer anderen Stelle oder an einem anderen Ort vornimmt als ihm aufgetragen wurde, oder daß er Sachen pfändet, die sich nicht in der Gewahrsame des Verpflichteten befinden.«

**Modell:** `pfandrechtNach256` gibt für Sachen außerhalb der Gewahrsame des Verpflichteten nach dem Wortlaut ‚nicht geregelt‘ (die Fälle des § 262 rechnet `Verwahrung258`), nach der Rechtsprechung wie bei Gewahrsame; zusammen `offen` (`pfandrecht256_beispiele`).

### Lohnpfändung und Fahrnisexekution: beide Voraussetzungen
**Art:** Einschränkung

**Wortlaut:** § 253a Abs 1 Satz 1 EO (`NOR40233763`): „Liegen die Voraussetzungen des § 47 Abs. 1 Z 1 vor, so hat das Vollstreckungsorgan am Vollzugsort mit dem Verpflichteten ein Vermögensverzeichnis aufzunehmen.“

**Rechtsprechung:** OGH RS0107714, 3Ob2429/96v, 1997-03-26: »Beantragt der betreibende Gläubiger Lohnpfändung und Fahrnisexekution, ist ein Vermögensverzeichnis erst dann vorzulegen und zu unterfertigen, wenn beide Voraussetzungen des § 47 Abs 2 EO gegeben sind.«

**Modell:** `aufnahmeNach253a` gibt, wenn beide Exekutionen beantragt sind und nur Z 1 vorliegt, nach dem Wortlaut `besteht`, nach der Rechtsprechung `ausgeschlossen`; zusammen `offen` (`aufnahme253a_beispiele`). Wie `Vermoegensverzeichnis47.pflichtNach47`.

### Keine Aufträge zur Urkundenvorlage
**Art:** Ergänzung

**Wortlaut:** § 253a Abs 1 Satz 2 EO (`NOR40233763`): „Der betreibende Gläubiger kann dem Verpflichteten zur Ermittlung der in Exekution zu ziehenden Sachen Fragen durch das Vollstreckungsorgan stellen lassen oder mit dessen Zustimmung unmittelbar selbst stellen.“

**Rechtsprechung:** OGH RS0113235, 3Ob166/99d, 2000-02-29: »Aufträge vom betreibenden Gläubiger zur Vorlage von Urkunden sind bei der Aufnahme eines Vermögensverzeichnisses nicht vorgesehen. Es dürfen nur zusätzliche Fragen des betreibenden Gläubigers in das Vermögensverzeichnis aufgenommen werden.«

**Modell:** `frageNach253a` gibt für die Urkundenvorlage nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `ausgeschlossen`; zusammen `offen` (`frage253a_beispiele`), wie beim Zusatz des Gerichts nach § 47 Abs 4 (`frage253a_wie_47`).

### Keine generellen Auskünfte an Auskunfteien
**Art:** Einschränkung

**Wortlaut:** § 255 EO (`NOR40234120`): „Auskünfte aus dem Pfändungsregister sind allen Personen zu erteilen, welche glaubhaft machen, dass sie diese Auskünfte behufs Einleitung eines Rechtsstreites oder einer Exekution, zur Geltendmachung von Einwendungen gegen eine bereits eingeleitete Exekution oder aus anderen wichtigen Gründen bedürfen.“

**Rechtsprechung:** OGH RS0003554, 3Ob527/89, 1989-06-14: »Die Erteilung von generellen Auskünften über Klagen und Zwangsvollstreckungen an Auskunfteien ist durch die Bestimmungen der §§ 219 Abs 2 ZPO und 255 EO nicht gedeckt.«

**Modell:** `auskunftNach255` gibt für generelle Auskünfte nach dem Wortlaut `folgeWenn` von Glaubhaftmachung und wichtigem Grund, nach der Rechtsprechung ‚nicht geregelt‘ (‚nicht gedeckt‘); zusammen `offen`, wenn der Wortlaut eine Pflicht ergibt (`register254_auskunft255_beispiele`).

### Beginn und Hemmung der zwei Jahre
**Art:** Ergänzung

**Wortlaut:** § 256 Abs 2 EO (`NOR40237114`): „Das Pfandrecht erlischt nach zwei Jahren, wenn das Verkaufsverfahren nicht gehörig fortgesetzt wurde.“

**Rechtsprechung:** OGH RS0003557, 3Ob134/60, zuletzt 4Ob125/09z, 2010-02-23: »Eine Hemmung der einjährigen Frist des § 256 Abs 2 EO tritt nur insoweit ein, als die Ursache der Verzögerung des exekutiven Verkaufes außerhalb des Willensbereiches der betreibenden Partei liegt. Die Frist des § 256 EO beginnt bei einem Sicherungspfandrecht erst mit Eintritt der Vollstreckbarkeits zu laufen.«

**Modell:** `endeNach256` rechnet nach dem Wortlaut zwei Jahre ab der Pfändung, nach der Rechtsprechung ab der Vollstreckbarkeit eines Sicherungspfandrechts und verlängert um die gehemmten Tage; `erloeschen256_sichten` zeigt den Unterschied (sieben Tage Hemmung; Sicherungspfandrecht).

### Aufschiebung nach § 45a und die Frist des § 256 Abs 2
**Art:** Gerichte

**Wortlaut:** § 256 Abs 2 EO (`NOR40237114`): „Das Pfandrecht erlischt nach zwei Jahren, wenn das Verkaufsverfahren nicht gehörig fortgesetzt wurde.“

**Rechtsprechung:** LG für ZRS Wien RWZ0000091, 46R988/05t, 2006-01-27 (Gericht zweiter Instanz): »Die Frist des § 256 Abs 2 EO wird durch eine Aufschiebung gemäß § 45a EO gehemmt.« Dagegen Landesgericht (ECLI-Gerichtscode LG00469) RRD0000031, 6R123/08t, 2008-05-15 (Gericht zweiter Instanz): »Die Aufschiebung der Exekution über Antrag des betreibenden Gläubigers gemäß § 45a EO führt nicht zu einer Hemmung der Frist des § 256 Abs.2 EO, weil die mit der Aufschiebung verbundene Verzögerung dem Willensbereich des betreibenden Gläubigers zuzuordnen ist.« Ebenso LG Eisenstadt RES0000026, 13R34/04d, 2004-06-16.

**Modell:** Die Lesart `Lesart256` ist eine Eingabe ohne Voreinstellung: `hemmt` zählt die Tage der Aufschiebung zur Hemmung, `hemmtNicht` nicht; `erloeschen256_sichten` rechnet beide (30 Tage Aufschiebung).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Liegen die Voraussetzungen des § 47 Abs. 1 Z 1 vor‘ (§ 253a Abs 1 Satz 1):** Ob der Einleitungssatz des § 47 Abs 1 (‚Wenn der betreibende Gläubiger nichts anderes beantragt‘) mitgemeint ist, bleibt offen: Lesart `Lesart253a` (`aufnahme253a_beispiele`).
* **‚nach zwei Jahren‘ (§ 256 Abs 2):** Den Beginn nennt der Satz nicht; nach dem Wortlaut zählt das Modell ab der Pfändung (Annahme, wie ‚seit dem Tage der Pfändungsvornahme‘ in `NOR12021180`). Ob sich ein Ende an einem freien Tag verschiebt, bleibt als Rahmen offen (`erloeschen256_feiertag`).
* **‚nur dann …, wenn sie allein Gegenstand … sind‘ (§ 253b Satz 2):** Notwendige, nicht hinreichende Bedingung (`beruecksichtigung253b`); sind Kosten oder Nebengebühren allein Gegenstand und übersteigen sie 2 700 Euro, bleibt der Ersatz `offen` (`ersatz253b_grenzen`).
* **‚es sei denn‘ (§ 253 Abs 4 Satz 1):** Die Ausnahme hebt die Pflicht auf (`ausgeschlossen` heißt: keine Pflicht), sie verbietet die Verständigung nicht (`verstaendigung253_beispiele`).
* **‚(§ 253 Abs. 2)‘ (§ 257 Abs 1 Satz 2):** Der Klammerverweis erfasst die Angaben zur Forderung, nicht Erlös und Erklärung (`anmerkung257_umfang`).
* **‚kann … auch die Haft verhängen‘ (§ 253a Abs 2 Satz 3):** Befugnis, anders als die Pflicht des § 48 Abs 2 bei Verweigerung vor Gericht (`haft253a_wie_48`).

## Befunde

Das Modul `Pfaendung253` bildet §§ 253 bis 257 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 253 Abs 3 mit § 37 (`anmerkung253_wie_37`):** Für alle Wertungen ist ein behauptetes Recht genau dann anzumerken, wenn es nach dem Wortlaut des § 37 einen Widerspruch trägt.
* **§ 253a Abs 2 Satz 3 mit § 48 (`haft253a_wie_48`):** Für alle Tatsachen und Wertungen hat die Haft dieselben Voraussetzungen wie die Haft wegen Verweigerung vor Gericht.
* **§ 253a Abs 1 Satz 2 mit § 47 Abs 4 (`frage253a_wie_47`):** Für alle Sichten rechnet die Urkundenvorlage wie beim Zusatz des Gerichts.
* **§ 253a Abs 3 (`aufnahme253a_scheck`):** Für alle Sichten, Lesarten und Wertungen ist das Verzeichnis vor der Nichteinlösung des Schecks nicht aufzunehmen, danach wie ohne Scheck.
* **§ 253b mit § 74 (`ersatz253b_wie_74`, `ersatz253b_grenzen`):** Bis 2 700 Euro Kapital ist der Ersatz der Beteiligungskosten ausgeschlossen, darüber rechnet § 74 Abs 1; Grenze zwischen 270 000 und 270 001 Cent.
* **§ 256 Abs 1 (`pfandrecht256_verzeichnet`):** Für alle Sichten trägt eine nicht verzeichnete Sache kein Pfandrecht, eine ausreichend beschriebene in der Gewahrsame des Verpflichteten stets.
* **§ 256 Abs 2 (`erloeschen256_gehoerig`):** Gehörig fortgesetzt, erlischt das Pfandrecht in keiner Sicht und Lesart.
* **Fristende auf einem Feiertag (`erloeschen256_feiertag`):** Pfändung am 8. 12. 2024: Ende am Feiertag 8. 12. 2026 oder am 9. 12.; am 9. 12. `offen`, am 10. 12. erloschen.
* **§ 253 Abs 1 Satz 3 (`kennzeichnung253_nie_beide`):** Marken und Anzeigen sind nie beide geboten.
* **§ 257 Abs 1 Satz 2 (`anmerkung257_umfang`):** Umfang des Klammerverweises auf § 253 Abs 2, ausgewiesen.
* **§ 256 Abs 2 mit § 282a Abs 2 (`endeNach256Mit_beispiel`), nachgezogen mit EO Paket 15:** `endeNach256Mit` nimmt die Verlängerung um die Dauer einer Aufschiebung des Verkaufsverfahrens als Eingabe; `endeNach256` ist sie mit null Tagen und rechnet wie bisher. 61 Tage Aufschiebung nach einer Pfändung am 8. 10. 2024 ergeben dasselbe Ende wie eine Pfändung am 8. 12. 2024.
* **§ 256 Abs 2 mit § 282a Abs 2 (`erloeschen256_aufschiebung`), nachgezogen mit dem Review zu EO Paket 15:** Auch `erloeschenNach256` und `erloeschen256` nehmen die Verlängerung in Tagen als Eingabe (Tage statt eines Aufrufs von `Verwertungsversuch280`, das dieses Modul importiert). Pfändung am 8. 10. 2024, nicht gehörig fortgesetzt, am 20. 11. 2026: ohne Aufschiebung erloschen, mit 61 Tagen Aufschiebung nicht; am 10. 12. 2026 erloschen.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ‚kann‘ = Befugnis (`besteht`); ‚nur‘, ‚erst‘ = notwendige Bedingung (fehlt sie, `ausgeschlossen`; liegt sie vor, ‚nicht geregelt‘, wenn der Satz die Folge nicht selbst gibt); ‚keinen Anspruch‘, ‚nicht notwendig‘ = `ausgeschlossen`; Schweigen des Textes = ‚nicht geregelt‘.
* **Bedeutung von `ausgeschlossen` bei Pflichten:** In `pflicht253` (ziffermäßige Nebengebühren, ‚nicht notwendig‘) und `verstaendigung253` (Ausnahme ‚es sei denn‘) heißt `ausgeschlossen`: die Pflicht besteht nicht, weil der Text sie ausdrücklich verneint. Ein Verbot, die Angabe zu machen oder die Partei zu verständigen, folgt daraus nicht. Sonst bedeutet `ausgeschlossen` im Modul ‚unzulässig‘ (etwa `summe253`, `frageNach253a`).
* Beträge in Cent. Verzeichnen, Gewahrsame, Verwahrung, Behauptung, Antrag, Kostenersatz, Anwesenheit, Zustellung des Edikts, Scheck, Verweigerung, Aufnahme, Verlangen, gleichzeitige Pfändung und bereits erfolgte Pfändung sind Tatsachen; Identität, unzulässig machendes Recht, Möglichkeit und Genügen der Marken, Voraussetzungen des § 47, Ungerechtfertigtheit, Glaubhaftmachung, wichtiger Grund, Notwendigkeit und gehörige Fortsetzung sind Wertungen.
* Tage als `KalenderTag`; Hemmung und Aufschiebung als Zahl von Tagen; das Ende der zwei Jahre über `Grundlagen.Datum.plusJahre` und `Bewilligung7.rahmen7`.
* Unmögliche Eingaben ergeben `none`: keine ziffermäßige Summe von null Cent (`summe253`), keine hereinzubringende Forderung (`beruecksichtigung253b`), ein Tag vor der Pfändung (`erloeschenNach256`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Pfaendung253`. Erster Lauf: 118 Mutanten, 101 gültig, 90 getötet, 11 überlebt, 17 ungültig (Fehler in einer Definition). Danach ein Fall in `erloeschen256_feiertag` (Tag der Pfändung: nicht erloschen statt unmöglich); Nachlauf `--def erloeschenNach256`: 8 Mutanten, 6 gültig, 6 getötet, 0 überlebt, 2 ungültig. Nach dem Review zu EO Paket 15 (Verlängerung nach § 282a Abs 2 als Eingabe) Nachlauf `--def erloeschenNach256 --def erloeschen256`: 16 Mutanten, 12 gültig, 9 getötet, 3 überlebt, 4 ungültig; die vertauschten Tage der Aufschiebung und der Verlängerung in der Sicht der Rechtsprechung tötet seither ein Fall mit `Lesart256.hemmtNicht` in `erloeschen256_aufschiebung` (Nachlauf `--def erloeschen256`: 8, 6 gültig, 4 getötet, 2 überlebt, gleichwertig wie unten). Die übrigen zehn Überlebenden sind gleichwertig:

* `frage253a`, `auskunft255` und `erloeschen256` mit vertauschten Sichten: `beide5b` ist symmetrisch.
* `kennzeichnung253`, `aufnahmeNach253a` und `auskunftNach255` mit vertauschten Argumenten von `Wertung.und`: die Konjunktion ist symmetrisch.
* `pfandrecht256` mit verneinter Gewahrsame in der Sicht der Rechtsprechung, `aufnahme253a` mit verneintem Doppelantrag und `erloeschen256` mit verneintem Sicherungspfandrecht in der Sicht des Wortlauts: diese Sichten lesen die Tatsache nicht.
* `endeNach256` mit `≤` statt `<` beim Vergleich von Vollstreckbarkeit und Pfändung: am selben Tag ergeben beide Zweige denselben Beginn (seit EO Paket 15 steht der Vergleich in `endeNach256Mit`).

Nachlauf nach dem Review (§ 253b Satz 2 als notwendige Bedingung: `beruecksichtigung253b` statt `massgeblich253b`), `--def beruecksichtigung253b --def beteiligung253b --def ersatz253b`: 21 Mutanten, 16 gültig, 16 getötet, 0 überlebt, 5 ungültig.

Nachlauf mit EO Paket 15 (Verlängerung nach § 282a Abs 2 in `endeNach256Mit`), `--def endeNach256Mit --def endeNach256`: 21 Mutanten, 17 gültig, 16 getötet, 1 überlebt, 4 ungültig; der Überlebende ist der oben genannte gleichwertige Vergleich `≤` statt `<`. Die drei Mutanten der Weiterleitung `endeNach256` (ein Tag Verlängerung, verneintes Sicherungspfandrecht, vertauschte Tage) sind getötet.

Ohne gültigen Mutanten blieben `pflicht253`, `summe253`, `versuch253a` und `anmerkung257` (Muster ohne Vergleich oder reine Weiterleitung); ihre Werte prüfen `protokoll253_beispiele`, `versuch253a_grenzen` und `nachpfaendung257_beispiele`.

## Nicht modelliert

* @nicht-modelliert p257/abs1/satz3: Die Anmerkung ‚Abs. 2 aufgehoben durch BGBl. Nr. 519/1995‘ hat keinen Regelungsinhalt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 253, 253a, 253b, 254, 255, 256, 257 EO, OGH RS0003544, RS0010324, RS0107714, RS0113235, RS0003554, RS0003557, LG für ZRS Wien RWZ0000091 | `pfandrecht256_verzeichnet`, `anmerkung253_wie_37`, `haft253a_wie_48`, `frage253a_wie_47`, `aufnahme253a_scheck`, `ersatz253b_wie_74`, `erloeschen256_gehoerig`, `erloeschen256_feiertag`, `erloeschen256_sichten`, `endeNach256Mit_beispiel`, `anmerkung257_umfang`

namespace AustrianLawLean.EO.Pfaendung253

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Kostenersatz41 (Posten)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)

/-! ## Pfändung und Pfandrecht (§ 253 Abs 1 Satz 1, § 256 Abs 1) -/

/-- Wie das Pfändungsprotokoll die Pfandstücke beschreibt (§ 253 Abs 1 Satz 1). -/
inductive Beschreibung253 where
  /-- Verzeichnet und so beschrieben, wie Abs 1 Satz 1 es verlangt. -/
  | ausreichend
  /-- Mangelhaft verzeichnet oder beschrieben; ob dennoch kein Zweifel über die Identität besteht, ist eine Wertung (OGH RS0003544, RS0003538). -/
  | mangelhaft (identitaetZweifelsfrei : Wertung)
  deriving DecidableEq, Repr

/-- **§ 253 Abs 1 Satz 1 und § 256 Abs 1 (je Sicht):** Erwirbt der betreibende Gläubiger durch die Pfändung ein Pfandrecht an der Sache? ‚Durch die Pfändung erwirbt der betreibende Gläubiger … ein Pfandrecht an den im Pfändungsprotokoll verzeichneten und beschriebenen körperlichen Sachen‘; die Pfändung der Sachen in der Gewahrsame des Verpflichteten (Tatsache; Mitgewahrsame eines Ehegatten hindert nach OGH RS0002083 nicht) wird durch Verzeichnen und Beschreiben im Protokoll bewirkt. Nicht verzeichnet: beide Sichten sagen nichts. Ausreichend beschrieben: `besteht`. Nach dem **Wortlaut** sagen die Sätze nichts zu einer mangelhaften Beschreibung und nichts zu Sachen außerhalb der Gewahrsame des Verpflichteten (§ 262 erweitert sie, `Verwahrung258.pfandrecht262`). Nach der **Rechtsprechung** hindert eine mangelhafte Beschreibung nicht, wenn kein Zweifel über die Identität besteht (OGH RS0003544, Wertung), und die Pfändung wird nicht schon dadurch unwirksam, dass die Sache nicht in der Gewahrsame des Verpflichteten war (OGH RS0010324). Der voraussichtliche Erlös (§ 253 Abs 1 Satz 2, ‚Bleistiftwert‘, OGH RS0003550) und die Pfändungsmarken (§ 253 Abs 1 Satz 3, OGH RS0003538) sind keine Voraussetzung; die Funktion liest sie darum nicht.
    * @key p253/abs1/satz1
    * @key p256/abs1 -/
def pfandrechtNach256 (s : Sicht5b) (gewahrsameVerpflichteter verzeichnet : Bool) (b : Beschreibung253) : Ausgang :=
  if !verzeichnet then .nichtGeregelt
  else
    let beschrieben : Ausgang := match s, b with
      | _, .ausreichend => .besteht
      | .wortlaut, .mangelhaft _ => .nichtGeregelt
      | .rechtsprechung, .mangelhaft w => folgeWenn w
    if gewahrsameVerpflichteter || s = .rechtsprechung then beschrieben else .nichtGeregelt

/-- **§ 253 Abs 1 Satz 1 und § 256 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p256/abs1 -/
def pfandrecht256 (gewahrsameVerpflichteter verzeichnet : Bool) (b : Beschreibung253) : Ausgang :=
  beide5b (pfandrechtNach256 .wortlaut gewahrsameVerpflichteter verzeichnet b)
    (pfandrechtNach256 .rechtsprechung gewahrsameVerpflichteter verzeichnet b)

/-! ## Inhalt des Pfändungsprotokolls (§ 253 Abs 1 Satz 2, Abs 2) -/

/-- Eine Angabe im Pfändungsprotokoll (§ 253 Abs 1 Satz 2 und Abs 2). -/
inductive Angabe253 where
  /-- Der voraussichtlich erzielbare Erlös (Abs 1 Satz 2). -/
  | erloes
  /-- Die Erklärung, dass die verzeichneten Gegenstände zugunsten der vollstreckbaren Forderung des zu benennenden Gläubigers in Pfändung genommen wurden (Abs 2 Satz 1). -/
  | erklaerung
  /-- Die Forderung nach Kapital und Nebengebühren unter Bezugnahme auf den Exekutionstitel (Abs 2 Satz 2). -/
  | kapitalUndNebengebuehren
  /-- Die ziffermäßige Angabe der vom Verpflichteten zu leistenden Nebengebühren (Abs 2 Satz 3, erster Halbsatz). -/
  | nebengebuehrenZiffermaessig
  /-- Der Wohnort des Gläubigers und seines Vertreters (Abs 2 Satz 3, letzter Halbsatz). -/
  | wohnort
  deriving DecidableEq, Repr

/-- **§ 253 Abs 1 Satz 2 und Abs 2:** Ist die Angabe in das Pfändungsprotokoll aufzunehmen? Erlös, Erklärung, Kapital und Nebengebühren, Wohnort: Pflicht (`besteht`). Die ziffermäßige Angabe der Nebengebühren ‚ist nicht notwendig‘: das Erfordernis ist `ausgeschlossen` (keine Pflicht; ein Verbot folgt daraus nicht). Eine Folge einer fehlenden Angabe nennt der Text nicht (Ordnungsvorschrift; das Pfandrecht rechnet `pfandrechtNach256` ohne sie).
    * @key p253/abs1/satz2
    * @key p253/abs2/satz1
    * @key p253/abs2/satz2
    * @key p253/abs2/satz3 -/
def pflicht253 : Angabe253 → Ausgang
  | .nebengebuehrenZiffermaessig => .ausgeschlossen
  | _ => .besteht

/-- **§ 253 Abs 2 Satz 3 erster Halbsatz:** Kann die Pfändung für die Summe stattfinden? ‚nur für eine ziffermäßig bestimmte Geldsumme‘: gleicher Wortlaut wie § 91 Abs 2 (`Pfandrecht88.pfaendung91`): keine bestimmte Summe (`none`) `ausgeschlossen`, eine Summe in Cent ‚nicht geregelt‘ (notwendige Bedingung), null Cent ist keine Summe (`none`).
    * @key p253/abs2/satz3 -/
def summe253 (summe : Option Nat) : Option Ausgang :=
  Pfandrecht88.pfaendung91 summe

/-- Wie die Pfändung nicht verwahrter Pfandstücke ersichtlich gemacht wird (§ 253 Abs 1 Satz 3). -/
inductive Kennzeichnung253 where
  /-- Durch Aufkleben von Pfändungsmarken. -/
  | marken
  /-- Durch Anbringen von Pfändungsanzeigen an geeigneter Stelle, in denen angegeben wird, was gepfändet wurde. -/
  | anzeigen
  deriving DecidableEq, Repr

/-- **§ 253 Abs 1 Satz 3:** Ist die Pfändung auf diese Weise ersichtlich zu machen? Werden die Pfandstücke verwahrt (Tatsache), sagt Satz 3 nichts. Sonst durch Pfändungsmarken, wenn das möglich ist und genügt (je eine Wertung); ‚wenn dies nicht möglich ist oder nicht genügen würde‘, durch Pfändungsanzeigen: je `besteht`, offen `offen`.
    * @key p253/abs1/satz3 -/
def kennzeichnung253 (verwahrt : Bool) (markenMoeglich markenGenuegen : Wertung) : Kennzeichnung253 → Ausgang
  | .marken => if verwahrt then .nichtGeregelt else folgeWenn (Wertung.und markenMoeglich markenGenuegen)
  | .anzeigen => if verwahrt then .nichtGeregelt else folgeWenn (Wertung.nicht (Wertung.und markenMoeglich markenGenuegen))

/-! ## Rechte Dritter und Verständigung (§ 253 Abs 3 und 4) -/

/-- **§ 253 Abs 3 Satz 1:** Ist der Anspruch im Pfändungsprotokoll anzumerken? Behaupten dritte Personen oder der Verpflichtete bei der Pfändung an den verzeichneten Sachen ein Recht (Tatsache), ‚die die Vornahme der Exekution unzulässig machen würden‘ (Wertung, dieselbe wie in `Einwendungen35.widerspruch37`): `besteht`; sonst sagt Satz 1 nichts.
    * @key p253/abs3/satz1 -/
def anmerkung253 (behauptet : Bool) (unzulaessigMachend : Wertung) : Ausgang :=
  if behauptet then folgeWenn unzulaessigMachend else .nichtGeregelt

/-- **§ 253 Abs 3 Satz 2:** Hat das Vollstreckungsorgan den Dritten von der Pfändung zu verständigen? Hat ein Dritter ein Recht behauptet (Tatsache) und werden Name und genaue Anschrift bekanntgegeben (Tatsache): `besteht`; sonst sagt Satz 2 nichts.
    * @key p253/abs3/satz2 -/
def verstaendigungDritter253 (dritterBehauptet nameUndAnschrift : Bool) : Ausgang :=
  if dritterBehauptet && nameUndAnschrift then .besteht else .nichtGeregelt

/-- Wen § 253 Abs 4 Satz 1 vom Vollzug der Pfändung in Kenntnis setzt. -/
inductive Partei253 where
  /-- Der betreibende Gläubiger. -/
  | glaeubiger
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 253 Abs 4 Satz 1:** Ist die Partei vom Vollzug der Pfändung in Kenntnis zu setzen? Betreibender Gläubiger und Verpflichteter: `besteht`, ‚es sei denn, dass sie bei der Pfändung anwesend oder vertreten waren oder dass ihnen eine Ausfertigung des Versteigerungsediktes unverweilt zugestellt wird‘ (Tatsachen): dann entfällt die Pflicht (`ausgeschlossen` heißt hier: keine Pflicht, kein Verbot). Andere Personen nennt Satz 1 nicht.
    * @key p253/abs4/satz1 -/
def verstaendigung253 (p : Partei253) (anwesendOderVertreten ediktUnverweiltZugestellt : Bool) : Ausgang :=
  match p with
  | .sonstiger => .nichtGeregelt
  | _ => if anwesendOderVertreten || ediktUnverweiltZugestellt then .ausgeschlossen else .besteht

/-- **§ 253 Abs 4 Satz 2:** Ist dem betreibenden Gläubiger eine Ablichtung des Pfändungsprotokolls zu übersenden? ‚auf Antrag und gegen Kostenersatz‘ (Tatsachen): `besteht`; sonst sagt Satz 2 nichts.
    * @key p253/abs4/satz2 -/
def ablichtung253 (antrag kostenersatz : Bool) : Ausgang :=
  if antrag && kostenersatz then .besteht else .nichtGeregelt

/-! ## Vermögensverzeichnis am Vollzugsort (§ 253a) -/

/-- Worauf sich ‚die Voraussetzungen des § 47 Abs. 1 Z 1‘ in § 253a Abs 1 Satz 1 beziehen (Wortlautfrage, keine Voreinstellung). -/
inductive Lesart253a where
  /-- Nur auf Z 1 (erfolgloser Vollzug, `Vermoegensverzeichnis47.z1_47`). -/
  | nurZ1
  /-- Auch auf den Einleitungssatz des § 47 Abs 1: ‚Wenn der betreibende Gläubiger nichts anderes beantragt‘. -/
  | mitEinleitungssatz
  deriving DecidableEq, Repr

/-- Ob der Verpflichtete dem Vollstreckungsorgan einen Scheck zahlungshalber übergeben hat (§ 253a Abs 3). -/
inductive Scheck253a where
  /-- Kein Scheck. -/
  | keiner
  /-- Ein Scheck; das Feld sagt, ob der rechtzeitig vorgelegte Scheck nicht eingelöst wurde (Tatsache). -/
  | uebergeben (rechtzeitigVorgelegtNichtEingeloest : Bool)
  deriving DecidableEq, Repr

/-- **§ 253a Abs 1 Satz 1 und Abs 3 (je Sicht und Lesart):** Hat das Vollstreckungsorgan am Vollzugsort mit dem Verpflichteten ein Vermögensverzeichnis aufzunehmen? ‚Liegen die Voraussetzungen des § 47 Abs. 1 Z 1 vor‘ (Wertung, etwa `Vermoegensverzeichnis47.z1_47`): Pflicht (`besteht`). In der Lesart `Lesart253a.mitEinleitungssatz` sagt Satz 1 nichts, wenn der Gläubiger etwas anderes beantragt (Tatsache). Nach der **Rechtsprechung** ist das Verzeichnis, wenn Lohnpfändung und Fahrnisexekution beantragt sind (Tatsache), erst abzugeben, wenn auch Z 2 vorliegt (OGH RS0107714, zu § 47 Abs 2 der früheren Gliederung; Wertung; fehlt eine, `ausgeschlossen`). Hat der Verpflichtete einen Scheck zahlungshalber übergeben, ist das Verzeichnis ‚erst aufzunehmen, wenn der rechtzeitig vorgelegte Scheck nicht eingelöst wird‘ (notwendige Bedingung; vorher `ausgeschlossen`).
    * @key p253a/abs1/satz1
    * @key p253a/abs3 -/
def aufnahmeNach253a (s : Sicht5b) (l : Lesart253a) (andererAntrag beideBeantragt : Bool) (z1 z2 : Wertung) (scheck : Scheck253a) : Ausgang :=
  let grund : Ausgang :=
    if l = .mitEinleitungssatz && andererAntrag then .nichtGeregelt
    else if s = .rechtsprechung && beideBeantragt then
      (match Wertung.und z1 z2 with
        | .ja => .besteht
        | .nein => .ausgeschlossen
        | .offen => .offen)
    else folgeWenn z1
  match scheck with
  | .keiner => grund
  | .uebergeben nichtEingeloest => if nichtEingeloest then grund else .ausgeschlossen

/-- **§ 253a Abs 1 Satz 1 und Abs 3 (beide Sichten, je Lesart):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p253a/abs1/satz1 -/
def aufnahme253a (l : Lesart253a) (andererAntrag beideBeantragt : Bool) (z1 z2 : Wertung) (scheck : Scheck253a) : Ausgang :=
  beide5b (aufnahmeNach253a .wortlaut l andererAntrag beideBeantragt z1 z2 scheck)
    (aufnahmeNach253a .rechtsprechung l andererAntrag beideBeantragt z1 z2 scheck)

/-- Wie der betreibende Gläubiger bei der Aufnahme des Vermögensverzeichnisses mitwirken will (§ 253a Abs 1 Satz 2). -/
inductive Frage253a where
  /-- Fragen durch das Vollstreckungsorgan stellen lassen. -/
  | durchOrgan
  /-- Fragen unmittelbar selbst stellen; das Feld sagt, ob das Vollstreckungsorgan zustimmt (Tatsache). -/
  | selbst (zustimmungOrgan : Bool)
  /-- Dem Verpflichteten die Vorlage von Urkunden auftragen. -/
  | urkundenvorlage
  deriving DecidableEq, Repr

/-- **§ 253a Abs 1 Satz 2 (je Sicht):** Kann der betreibende Gläubiger so mitwirken? Fragen durch das Vollstreckungsorgan: Befugnis (`besteht`); selbst gestellte Fragen ‚mit dessen Zustimmung‘: `besteht`, ohne sie sagt Satz 2 nichts. Aufträge zur Vorlage von Urkunden: nach dem **Wortlaut** nicht geregelt, nach der **Rechtsprechung** ‚nicht vorgesehen‘, es ‚dürfen nur zusätzliche Fragen … aufgenommen werden‘ (OGH RS0113235: `ausgeschlossen`).
    * @key p253a/abs1/satz2 -/
def frageNach253a (s : Sicht5b) : Frage253a → Ausgang
  | .durchOrgan => .besteht
  | .selbst z => if z then .besteht else .nichtGeregelt
  | .urkundenvorlage => if s = .rechtsprechung then .ausgeschlossen else .nichtGeregelt

/-- **§ 253a Abs 1 Satz 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p253a/abs1/satz2 -/
def frage253a (f : Frage253a) : Ausgang :=
  beide5b (frageNach253a .wortlaut f) (frageNach253a .rechtsprechung f)

/-- **§ 253a Abs 2 Satz 1:** Ist ein weiterer Versuch durchzuführen, nachdem der Verpflichtete zur Aufnahme so oft nicht angetroffen wurde? ‚so sind zwei weitere Versuche durchzuführen‘: dieselbe Regel wie bei der Vorführung (§ 48 Abs 1 Satz 3, `Vermoegensverzeichnis47.weitererVersuch48`): nach einem oder zwei Versuchen ohne Antreffen `besteht`, danach und ohne erfolglosen Versuch sagt der Satz nichts.
    * @key p253a/abs2/satz1 -/
def versuch253a (nichtAngetroffen : Nat) : Ausgang :=
  Vermoegensverzeichnis47.weitererVersuch48 nichtAngetroffen

/-- **§ 253a Abs 2 Satz 2:** Hat das Vollstreckungsorgan den Verpflichteten zwangsweise vorzuführen? Verweigert er die Abgabe vor dem Vollstreckungsorgan (Tatsache) ‚ungerechtfertigter Weise‘ (Wertung): Pflicht (`besteht`); sonst sagt Satz 2 nichts.
    * @key p253a/abs2/satz2 -/
def vorfuehrung253a (verweigert : Bool) (ungerechtfertigt : Wertung) : Ausgang :=
  if verweigert then folgeWenn ungerechtfertigt else .nichtGeregelt

/-- **§ 253a Abs 2 Satz 3:** Kann das Exekutionsgericht zur Erzwingung der Abgabe die Haft verhängen? Bei ungerechtfertigter Verweigerung vor dem Vollstreckungsorgan (Tatsache und Wertung): Befugnis (`besteht`, ‚kann … auch‘); sonst sagt Satz 3 nichts. Anders als § 48 Abs 2 Satz 1 (Pflicht bei Verweigerung vor Gericht) eine Befugnis (`haft253a_wie_48`).
    * @key p253a/abs2/satz3 -/
def haft253a (verweigert : Bool) (ungerechtfertigt : Wertung) : Ausgang :=
  if verweigert then folgeWenn ungerechtfertigt else .nichtGeregelt

/-- **§ 253a Abs 4:** Kann der betreibende Gläubiger die Aufnahme eines Vermögensverzeichnisses beantragen? Wurde keines aufgenommen (Tatsache), ‚weil dessen Aufnahme nach § 49 Abs. 1 unzulässig war‘ (das Ergebnis der Sperre, aus `Vermoegensverzeichnis47.neuerlicheAbgabe49`: `ausgeschlossen`, offen `offen`), ‚nur gemeinsam mit einem neuerlichen Vollzug‘ (notwendige Bedingung): ohne ihn `ausgeschlossen`, mit ihm ‚nicht geregelt‘ (die Befugnis gibt Abs 4 nicht). Ohne diesen Grund sagt Abs 4 nichts.
    * @key p253a/abs4 -/
def antrag253a (aufgenommen : Bool) (sperre49 : Ausgang) (mitNeuerlichemVollzug : Bool) : Ausgang :=
  if aufgenommen || mitNeuerlichemVollzug then .nichtGeregelt
  else match sperre49 with
    | .ausgeschlossen => .ausgeschlossen
    | .offen => .offen
    | _ => .nichtGeregelt

/-! ## Kosten der Beteiligung (§ 253b) -/

/-- **§ 253b Satz 2:** Sind Prozesskosten oder Nebengebühren für die Grenze zu berücksichtigen? ‚nur dann …, wenn sie allein Gegenstand des durchzusetzenden Anspruchs sind‘: notwendige Bedingung. Neben Kapital (Cent) `ausgeschlossen`; sind sie allein Gegenstand (Kapital null), sagt Satz 2 nicht, dass sie zu berücksichtigen sind (‚nicht geregelt‘). Ist weder Kapital noch Kosten oder Nebengebühren da, gibt es keine hereinzubringende Forderung: `none`.
    * @key p253b/t1/satz2 -/
def beruecksichtigung253b (kapital kostenOderNebengebuehren : Nat) : Option Ausgang :=
  if kapital = 0 then (if kostenOderNebengebuehren = 0 then none else some .nichtGeregelt)
  else some .ausgeschlossen

/-- **§ 253b Satz 1 mit Satz 2:** Hat der betreibende Gläubiger Anspruch auf Ersatz der Kosten für die Beteiligung am Exekutionsvollzug? Übersteigt das Kapital 2 700 Euro nicht: ‚keinen Anspruch‘ (`ausgeschlossen`); übersteigt es sie, sagt § 253b nichts. Sind Kosten oder Nebengebühren allein Gegenstand (Kapital null): bis 2 700 Euro `ausgeschlossen`, ob sie gezählt werden oder nicht; darüber `offen`, denn gezählt sagt § 253b nichts, ungezählt übersteigt das Kapital null die Grenze nicht (`beruecksichtigung253b`: Satz 2 ist nur notwendige Bedingung). Keine Forderung: `none`.
    * @key p253b/t1/satz1 -/
def beteiligung253b (kapital kostenOderNebengebuehren : Nat) : Option Ausgang :=
  (beruecksichtigung253b kapital kostenOderNebengebuehren).map fun r =>
    match r with
    | .ausgeschlossen => if kapital ≤ 270000 then .ausgeschlossen else .nichtGeregelt
    | _ => if kostenOderNebengebuehren ≤ 270000 then .ausgeschlossen else .offen

/-- **§ 253b mit § 74 Abs 1 (`Kosten74.ersatz74`):** Hat der Verpflichtete dem Gläubiger die Kosten der Beteiligung (Kostenposten) zu ersetzen? § 253b ist eine Anordnung ‚für einzelne Fälle‘ im Sinn des § 74 Abs 1 Satz 1 und geht als Sonderregel vor; darüber rechnet § 74 auf Verlangen mit der Notwendigkeit des Postens (Wertung; LG Feldkirch RFE0000140, LG für ZRS Graz RGZ0000011).
    * @key p253b/t1/satz1 -/
def ersatz253b (kapital kostenOderNebengebuehren : Nat) (verlangt : Bool) (p : Posten) : Option Ausgang :=
  (beteiligung253b kapital kostenOderNebengebuehren).map fun r => Kosten74.ersatz74 r verlangt p

/-! ## Pfändungsregister und Auskunft (§§ 254, 255) -/

/-- **§ 254 Abs 1:** Hat das Vollstreckungsorgan die Pfändung im Pfändungsregister ersichtlich zu machen? Jede vorgenommene Pfändung (Tatsache): `besteht`; sonst sagt Abs 1 nichts.
    * @key p254/abs1 -/
def register254 (vorgenommen : Bool) : Ausgang :=
  if vorgenommen then .besteht else .nichtGeregelt

/-- **§ 254 Abs 2:** Hat das Vollstreckungsorgan dem Exekutionsgericht das Pfändungsprotokoll vorzulegen? Wenn ein Protokoll aufgenommen ist (Tatsache): `besteht`; sonst sagt Abs 2 nichts.
    * @key p254/abs2 -/
def vorlage254 (protokollAufgenommen : Bool) : Ausgang :=
  if protokollAufgenommen then .besteht else .nichtGeregelt

/-- Wozu eine Person Auskunft aus dem Pfändungsregister begehrt (§ 255). -/
inductive Zweck255 where
  /-- Zur Einleitung eines Rechtsstreits. -/
  | rechtsstreit
  /-- Zur Einleitung einer Exekution. -/
  | exekution
  /-- Zur Geltendmachung von Einwendungen gegen eine bereits eingeleitete Exekution. -/
  | einwendungen
  /-- Aus einem anderen Grund; ob er wichtig ist, ist eine Wertung. -/
  | anderer (wichtig : Wertung)
  /-- Generelle Auskünfte, etwa an eine Auskunftei (OGH RS0003554); ob ein wichtiger Grund vorliegt, ist nach dem Wortlaut eine Wertung. -/
  | generell (wichtig : Wertung)
  deriving DecidableEq, Repr

/-- **§ 255 (je Sicht):** Ist der Person Auskunft aus dem Pfändungsregister zu erteilen? Macht sie glaubhaft (Wertung), dass sie die Auskunft zu einem der genannten Zwecke oder ‚aus anderen wichtigen Gründen‘ (Wertung) bedarf: `besteht`; sonst sagt § 255 nichts. Generelle Auskünfte an Auskunfteien sind nach der **Rechtsprechung** durch § 255 ‚nicht gedeckt‘ (OGH RS0003554: ‚nicht geregelt‘), nach dem **Wortlaut** ein möglicher wichtiger Grund.
    * @key p255/t1 -/
def auskunftNach255 (s : Sicht5b) (glaubhaft : Wertung) : Zweck255 → Ausgang
  | .anderer w => folgeWenn (Wertung.und glaubhaft w)
  | .generell w => if s = .rechtsprechung then .nichtGeregelt else folgeWenn (Wertung.und glaubhaft w)
  | _ => folgeWenn glaubhaft

/-- **§ 255 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p255/t1 -/
def auskunft255 (glaubhaft : Wertung) (z : Zweck255) : Ausgang :=
  beide5b (auskunftNach255 .wortlaut glaubhaft z) (auskunftNach255 .rechtsprechung glaubhaft z)

/-! ## Erlöschen und Rang (§ 256 Abs 2 und 3) -/

/-- Ob eine Aufschiebung nach § 45a auf Antrag des betreibenden Gläubigers die Frist des § 256 Abs 2 hemmt; die Gerichte zweiter Instanz entscheiden verschieden (keine Voreinstellung). -/
inductive Lesart256 where
  /-- Sie hemmt (LG für ZRS Wien RWZ0000091). -/
  | hemmt
  /-- Sie hemmt nicht, die Verzögerung liegt im Willensbereich des Gläubigers (RRD0000031, LG Eisenstadt RES0000026). -/
  | hemmtNicht
  deriving DecidableEq, Repr

/-- **§ 256 Abs 2 mit § 282a Abs 2 (Ende der zwei Jahre, je Sicht und Lesart, mit Verlängerung):** Wie `endeNach256`, dazu verlängert um die Tage einer Aufschiebung des Verkaufsverfahrens nach § 282a Abs 2 (‚Die Frist des § 256 Abs. 2 verlängert sich um die Dauer der Aufschiebung‘, Zahl der Tage, in beiden Sichten, weil das Gesetz sie anordnet; welche Aufschiebung zählt, bestimmt `Verwertungsversuch280`; eine Aufschiebung nach § 45a, die hier verlängert, gehört nicht zugleich in die Tage der Lesart `Lesart256.hemmt`). Nachgezogen mit EO Paket 15.
    * @key p256/abs2 -/
def endeNach256Mit (s : Sicht5b) (l : Lesart256) (k : Fristkalender) (sicherung : Bool) (pfaendung : KalenderTag)
    (vollstreckbar : Option KalenderTag) (hemmungTage aufschiebungTage verlaengerungTage : Nat) : Option Ende :=
  match s with
  | .wortlaut => some (Bewilligung7.rahmen7 .keine .zpo126 k ((Datum.plusJahre pfaendung.val 2).toTag + verlaengerungTage))
  | .rechtsprechung =>
    let beginn : Option KalenderTag :=
      if !sicherung then some pfaendung
      else match vollstreckbar with
        | none => none
        | some v => some (if v.val.toTag < pfaendung.val.toTag then pfaendung else v)
    let gehemmt := hemmungTage + (if l = .hemmt then aufschiebungTage else 0) + verlaengerungTage
    beginn.map fun b => Bewilligung7.rahmen7 .keine .zpo126 k ((Datum.plusJahre b.val 2).toTag + gehemmt)

/-- **§ 256 Abs 2 (Ende der zwei Jahre, je Sicht und Lesart):** Wann enden die zwei Jahre? Nach dem **Wortlaut** zwei Jahre ab der Pfändung (`Grundlagen.Datum.plusJahre`; Annahme: ab dem Erwerb des Pfandrechts, wie in der früheren Fassung ‚seit dem Tage der Pfändungsvornahme‘). Nach der **Rechtsprechung** beginnt die Frist beim Sicherungspfandrecht (Tatsache) erst mit dem Eintritt der Vollstreckbarkeit (OGH RS0003557; Tag; noch nicht eingetreten: kein Ende, `none`; vor der Pfändung eingetreten: ab der Pfändung), und sie ist um die Tage gehemmt, deren Ursache außerhalb des Willensbereichs des Gläubigers liegt (OGH RS0003557, Zahl der Tage), in der Lesart `Lesart256.hemmt` auch um die Tage einer Aufschiebung nach § 45a. Ob ein Ende an einem freien Tag sich verschiebt, sagt der Text nicht: Rahmen zwischen keiner Verschiebung und § 126 Abs 2 ZPO (`Bewilligung7.rahmen7`). Ohne Verlängerung nach § 282a Abs 2: `endeNach256Mit` mit null Tagen.
    * @key p256/abs2 -/
def endeNach256 (s : Sicht5b) (l : Lesart256) (k : Fristkalender) (sicherung : Bool) (pfaendung : KalenderTag)
    (vollstreckbar : Option KalenderTag) (hemmungTage aufschiebungTage : Nat) : Option Ende :=
  endeNach256Mit s l k sicherung pfaendung vollstreckbar hemmungTage aufschiebungTage 0

/-- **§ 256 Abs 2 (je Sicht und Lesart):** Ist das Pfandrecht am Tag erloschen? ‚nach zwei Jahren‘ (`endeNach256`, Ende vorbei: `Bewilligung7.fristAbgelaufen7`), ‚wenn das Verkaufsverfahren nicht gehörig fortgesetzt wurde‘ (Wertung; nach OGH RS0003582 nur, wenn der Gläubiger die Ausnützung des Pfandrechts zwecklos verzögert): `besteht`; offen `offen`; sonst sagt Abs 2 nichts. Läuft die Frist noch nicht (Sicherungspfandrecht vor der Vollstreckbarkeit): ‚nicht geregelt‘. Ein Tag vor der Pfändung ist unmöglich: `none`. Nur für das Pfandrecht an körperlichen Sachen (OGH RS0003586: nicht auf das Anspruchspfandrecht auszudehnen). Die Frist ist um die Tage einer Aufschiebung nach § 282a Abs 2 verlängert (`verlaengerungTage`, Zahl der Tage, über `endeNach256Mit`; welche Aufschiebung zählt, bestimmt `Verwertungsversuch280.fristEndeNach282a`; ohne Aufschiebung null). Nachgezogen mit dem Review zu EO Paket 15.
    * @key p256/abs2 -/
def erloeschenNach256 (s : Sicht5b) (l : Lesart256) (k : Fristkalender) (sicherung : Bool) (pfaendung : KalenderTag)
    (vollstreckbar : Option KalenderTag) (hemmungTage aufschiebungTage verlaengerungTage : Nat) (nichtGehoerigFortgesetzt : Wertung)
    (tag : KalenderTag) : Option Ausgang :=
  if tag.val.toTag < pfaendung.val.toTag then none
  else match endeNach256Mit s l k sicherung pfaendung vollstreckbar hemmungTage aufschiebungTage verlaengerungTage with
    | none => some .nichtGeregelt
    | some e => some (folgeWenn (Wertung.und nichtGehoerigFortgesetzt (Bewilligung7.fristAbgelaufen7 e tag.val.toTag)))

/-- **§ 256 Abs 2 mit § 282a Abs 2 (beide Sichten, je Lesart):** gleich, dann dieser Ausgang; sonst `offen`; die Verlängerung nach § 282a Abs 2 in Tagen wie in `erloeschenNach256`. Tag vor der Pfändung: `none`.
    * @key p256/abs2 -/
def erloeschen256 (l : Lesart256) (k : Fristkalender) (sicherung : Bool) (pfaendung : KalenderTag)
    (vollstreckbar : Option KalenderTag) (hemmungTage aufschiebungTage verlaengerungTage : Nat) (nichtGehoerigFortgesetzt : Wertung)
    (tag : KalenderTag) : Option Ausgang :=
  match erloeschenNach256 .wortlaut l k sicherung pfaendung vollstreckbar hemmungTage aufschiebungTage verlaengerungTage
      nichtGehoerigFortgesetzt tag,
    erloeschenNach256 .rechtsprechung l k sicherung pfaendung vollstreckbar hemmungTage aufschiebungTage verlaengerungTage
      nichtGehoerigFortgesetzt tag with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-- **§ 256 Abs 3 Satz 1:** Stehen die Pfandrechte mehrerer Gläubiger im Rang einander gleich? Erfolgt die Pfändung gleichzeitig zu ihren Gunsten (Tatsache): `besteht`; sonst sagt Satz 1 nichts (den Rang nicht gleichzeitiger Pfändungen regelt § 256 nicht).
    * @key p256/abs3/satz1 -/
def rang256 (gleichzeitig : Bool) : Ausgang :=
  if gleichzeitig then .besteht else .nichtGeregelt

/-! ## Nachpfändung (§ 257) -/

/-- Wie eine Pfändung bewirkt wird (§ 253 Abs 1 Satz 1 oder § 257 Abs 1 Satz 1). -/
inductive Weg257 where
  /-- Durch Anmerkung auf dem vorhandenen Pfändungsprotokoll. -/
  | anmerkung
  /-- Durch Verzeichnen und Beschreiben in einem (neuen) Pfändungsprotokoll. -/
  | protokoll
  deriving DecidableEq, Repr

/-- **§ 257 Abs 1 Satz 1 mit § 253 Abs 1 Satz 1:** Geschieht die Pfändung auf diesem Weg? Sind die Sachen bereits zugunsten einer anderen vollstreckbaren Forderung pfandweise verzeichnet und beschrieben (Tatsache): durch Anmerkung (`besteht`); ein neues Protokoll nennt Satz 1 dann nicht. Sonst durch Verzeichnen und Beschreiben (§ 253 Abs 1 Satz 1: `besteht`); eine Anmerkung nennt § 253 nicht.
    * @key p257/abs1/satz1 -/
def weg257 (bereitsGepfaendet : Bool) : Weg257 → Ausgang
  | .anmerkung => if bereitsGepfaendet then .besteht else .nichtGeregelt
  | .protokoll => if bereitsGepfaendet then .nichtGeregelt else .besteht

/-- Eine Angabe in der Anmerkung der Nachpfändung (§ 257 Abs 1 Satz 2). -/
inductive Angabe257 where
  /-- Der Name des betreibenden Gläubigers, auf dessen Antrag die weitere Pfändung stattfindet. -/
  | name
  /-- Sein und seines Vertreters Wohnort. -/
  | wohnort
  /-- Eine Angabe des Protokolls nach § 253 (die vollstreckbare Forderung ‚(§ 253 Abs. 2)‘). -/
  | nach253 (a : Angabe253)
  deriving DecidableEq, Repr

/-- **§ 257 Abs 1 Satz 2:** Ist die Angabe in der Anmerkung zu bezeichnen? Name und Wohnort: `besteht`. ‚die vollstreckbare Forderung (§ 253 Abs. 2)‘: so wie § 253 Abs 2 die Forderung angibt (`pflicht253` für Kapital und Nebengebühren und die nicht notwendige ziffermäßige Angabe der Nebengebühren); den Erlös und die Erklärung des § 253 verlangt Satz 2 nicht (‚nicht geregelt‘).
    * @key p257/abs1/satz2 -/
def anmerkung257 : Angabe257 → Ausgang
  | .name => .besteht
  | .wohnort => .besteht
  | .nach253 a =>
    match a with
    | .kapitalUndNebengebuehren => pflicht253 a
    | .nebengebuehrenZiffermaessig => pflicht253 a
    | _ => .nichtGeregelt

/-- **§ 257 Abs 3 und § 256 Abs 3 Satz 2:** Kommt dem Gläubiger die Stellung eines betreibenden Gläubigers zu? ‚Jedem Gläubiger, zu dessen Gunsten Pfändung stattfindet‘ (Tatsache; nach § 256 Abs 3 Satz 2 auch jedem von mehreren, zu deren Gunsten gleichzeitig gepfändet wird): `besteht`; sonst sagen beide nichts.
    * @key p257/abs3
    * @key p256/abs3/satz2 -/
def stellung257 (zuGunstenGepfaendet : Bool) : Ausgang :=
  if zuGunstenGepfaendet then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- **§ 253 Abs 1 Satz 1 und § 256 Abs 1 (Beispiele), Spannungen (OGH RS0003544, RS0010324):** Ausreichend verzeichnet und beschrieben, in der Gewahrsame des Verpflichteten: Pfandrecht. Mangelhaft beschrieben, Identität zweifelsfrei: nach dem Wortlaut nichts, nach der Rechtsprechung Pfandrecht (zusammen `offen`). Außerhalb der Gewahrsame des Verpflichteten: nach dem Wortlaut nichts (ohne § 262), nach der Rechtsprechung nicht unwirksam (zusammen `offen`). Nicht verzeichnet: nichts. -/
theorem pfandrecht256_beispiele :
    pfandrecht256 true true .ausreichend = .besteht ∧
    pfandrechtNach256 .wortlaut true true (.mangelhaft .ja) = .nichtGeregelt ∧
    pfandrechtNach256 .rechtsprechung true true (.mangelhaft .ja) = .besteht ∧
    pfandrecht256 true true (.mangelhaft .ja) = .offen ∧
    pfandrecht256 true true (.mangelhaft .nein) = .nichtGeregelt ∧
    pfandrecht256 true true (.mangelhaft .offen) = .offen ∧
    pfandrechtNach256 .wortlaut false true .ausreichend = .nichtGeregelt ∧
    pfandrechtNach256 .rechtsprechung false true .ausreichend = .besteht ∧
    pfandrecht256 false true .ausreichend = .offen ∧
    pfandrecht256 true false .ausreichend = .nichtGeregelt := by decide

/-- **§ 256 Abs 1 (für alle Sichten, Gewahrsamslagen und Beschreibungen):** Eine Sache, die nicht im Pfändungsprotokoll verzeichnet ist, trägt in keiner Sicht ein Pfandrecht aus § 256 Abs 1; eine ausreichend beschriebene Sache in der Gewahrsame des Verpflichteten in jeder. -/
theorem pfandrecht256_verzeichnet (s : Sicht5b) (g : Bool) (b : Beschreibung253) :
    pfandrechtNach256 s g false b = .nichtGeregelt ∧ pfandrechtNach256 s true true .ausreichend = .besteht := by
  cases s <;> cases g <;> cases b <;> simp [pfandrechtNach256]

/-- **§ 253 Abs 1 Satz 2, Abs 2 (Beispiele):** Erlös, Erklärung, Forderung und Wohnort sind anzugeben, die ziffermäßigen Nebengebühren nicht. Die Pfändung braucht eine ziffermäßig bestimmte Summe (wie § 91 Abs 2): ohne sie ausgeschlossen, mit einem Cent nicht ausgeschlossen, null Cent keine Summe. -/
theorem protokoll253_beispiele :
    pflicht253 .erloes = .besteht ∧ pflicht253 .erklaerung = .besteht ∧ pflicht253 .kapitalUndNebengebuehren = .besteht ∧
    pflicht253 .wohnort = .besteht ∧ pflicht253 .nebengebuehrenZiffermaessig = .ausgeschlossen ∧
    summe253 none = some .ausgeschlossen ∧ summe253 (some 1) = some .nichtGeregelt ∧ summe253 (some 0) = none := by decide

/-- **§ 253 Abs 1 Satz 3 (für alle Wertungen):** Pfändungsmarken und Pfändungsanzeigen sind nie beide geboten; bei verwahrten Pfandstücken keines. -/
theorem kennzeichnung253_nie_beide (v : Bool) (m g : Wertung) :
    ¬ (kennzeichnung253 v m g .marken = .besteht ∧ kennzeichnung253 v m g .anzeigen = .besteht) ∧
    kennzeichnung253 true m g .marken = .nichtGeregelt ∧ kennzeichnung253 true m g .anzeigen = .nichtGeregelt := by
  cases v <;> cases m <;> cases g <;> decide

/-- **§ 253 Abs 1 Satz 3 (Beispiele):** Marken möglich und genügend: Marken; nicht möglich oder nicht genügend: Anzeigen; offen: beides offen. -/
theorem kennzeichnung253_beispiele :
    kennzeichnung253 false .ja .ja .marken = .besteht ∧ kennzeichnung253 false .ja .ja .anzeigen = .nichtGeregelt ∧
    kennzeichnung253 false .nein .ja .anzeigen = .besteht ∧ kennzeichnung253 false .ja .nein .anzeigen = .besteht ∧
    kennzeichnung253 false .ja .nein .marken = .nichtGeregelt ∧
    kennzeichnung253 false .offen .ja .marken = .offen ∧ kennzeichnung253 false .offen .ja .anzeigen = .offen := by decide

/-- **§ 253 Abs 3 Satz 1 und § 37 Abs 1 (für alle Wertungen):** Behauptet ein Dritter ein Recht an der verzeichneten Sache, ist es genau dann anzumerken, wenn er nach dem Wortlaut des § 37 Widerspruch erheben könnte (`Einwendungen35.widerspruch37`). -/
theorem anmerkung253_wie_37 (w : Wertung) :
    anmerkung253 true w = Einwendungen35.widerspruch37 .wortlaut true true .gegenstand .rechtAmGegenstand w := by
  cases w <;> rfl

/-- **§ 253 Abs 3 und 4 (Beispiele):** Ohne Behauptung keine Anmerkung; Verständigung des Dritten nur mit Name und Anschrift. Gläubiger und Verpflichteter sind zu verständigen, außer sie waren anwesend oder vertreten oder ihnen wird das Edikt unverweilt zugestellt; Ablichtung auf Antrag gegen Kostenersatz. -/
theorem verstaendigung253_beispiele :
    anmerkung253 false .ja = .nichtGeregelt ∧ anmerkung253 true .nein = .nichtGeregelt ∧
    verstaendigungDritter253 true true = .besteht ∧ verstaendigungDritter253 true false = .nichtGeregelt ∧
    verstaendigungDritter253 false true = .nichtGeregelt ∧
    verstaendigung253 .glaeubiger false false = .besteht ∧ verstaendigung253 .verpflichteter false false = .besteht ∧
    verstaendigung253 .glaeubiger true false = .ausgeschlossen ∧ verstaendigung253 .verpflichteter false true = .ausgeschlossen ∧
    verstaendigung253 .sonstiger false false = .nichtGeregelt ∧
    ablichtung253 true true = .besteht ∧ ablichtung253 true false = .nichtGeregelt ∧ ablichtung253 false true = .nichtGeregelt := by
  decide

/-- **§ 253a Abs 1 Satz 1 (Lesarten und Sichten), Spannung (OGH RS0107714):** Z 1 erfüllt: aufzunehmen. Beantragt der Gläubiger anderes: in der Lesart nur Z 1 aufzunehmen, mit Einleitungssatz nichts. Lohnpfändung und Fahrnisexekution beantragt, Z 2 nicht erfüllt: nach dem Wortlaut aufzunehmen, nach der Rechtsprechung nicht (zusammen `offen`). Scheck übergeben und noch nicht unbezahlt: nicht aufzunehmen; nach Nichteinlösung aufzunehmen. -/
theorem aufnahme253a_beispiele :
    aufnahme253a .nurZ1 false false .ja .nein .keiner = .besteht ∧
    aufnahme253a .nurZ1 true false .ja .nein .keiner = .besteht ∧
    aufnahme253a .mitEinleitungssatz true false .ja .nein .keiner = .nichtGeregelt ∧
    aufnahme253a .nurZ1 false false .nein .ja .keiner = .nichtGeregelt ∧
    aufnahmeNach253a .wortlaut .nurZ1 false true .ja .nein .keiner = .besteht ∧
    aufnahmeNach253a .rechtsprechung .nurZ1 false true .ja .nein .keiner = .ausgeschlossen ∧
    aufnahme253a .nurZ1 false true .ja .nein .keiner = .offen ∧
    aufnahme253a .nurZ1 false true .ja .ja .keiner = .besteht ∧
    aufnahme253a .nurZ1 false false .ja .nein (.uebergeben false) = .ausgeschlossen ∧
    aufnahme253a .nurZ1 false false .ja .nein (.uebergeben true) = .besteht := by decide

/-- **§ 253a Abs 3 (für alle Sichten, Lesarten und Wertungen):** Solange der rechtzeitig vorgelegte Scheck nicht uneingelöst ist, ist das Vermögensverzeichnis nicht aufzunehmen; danach rechnet Abs 1 wie ohne Scheck. -/
theorem aufnahme253a_scheck (s : Sicht5b) (l : Lesart253a) (a b : Bool) (z1 z2 : Wertung) :
    aufnahmeNach253a s l a b z1 z2 (.uebergeben false) = .ausgeschlossen ∧
    aufnahmeNach253a s l a b z1 z2 (.uebergeben true) = aufnahmeNach253a s l a b z1 z2 .keiner := by
  constructor <;> rfl

/-- **§ 253a Abs 1 Satz 2 (Beispiele), Spannung (OGH RS0113235):** Fragen durch das Organ; selbst nur mit seiner Zustimmung; Urkundenvorlage nach dem Wortlaut nichts, nach der Rechtsprechung ausgeschlossen (zusammen `offen`). -/
theorem frage253a_beispiele :
    frage253a .durchOrgan = .besteht ∧ frage253a (.selbst true) = .besteht ∧ frage253a (.selbst false) = .nichtGeregelt ∧
    frageNach253a .wortlaut .urkundenvorlage = .nichtGeregelt ∧ frageNach253a .rechtsprechung .urkundenvorlage = .ausgeschlossen ∧
    frage253a .urkundenvorlage = .offen := by decide

/-- **§ 253a Abs 1 Satz 2 und § 47 Abs 4 (für alle Sichten):** Ein Auftrag zur Vorlage von Urkunden rechnet bei der Aufnahme durch das Vollstreckungsorgan wie beim Zusatz des Gerichts (`Vermoegensverzeichnis47.zusatzNach47`), auch wenn er dienlich wäre: nach dem Wortlaut nicht geregelt, nach OGH RS0113235 ausgeschlossen. -/
theorem frage253a_wie_47 (s : Sicht5b) :
    frageNach253a s .urkundenvorlage = Vermoegensverzeichnis47.zusatzNach47 s .urkundenvorlage .ja := by
  cases s <;> rfl

/-- **§ 253a Abs 2 (Grenzen):** Nach dem ersten und zweiten Nichtantreffen ein weiterer Versuch, nach dem dritten nicht mehr; ohne Nichtantreffen nichts. Bei ungerechtfertigter Verweigerung Vorführung und Haft, sonst nichts. -/
theorem versuch253a_grenzen :
    versuch253a 0 = .nichtGeregelt ∧ versuch253a 1 = .besteht ∧ versuch253a 2 = .besteht ∧ versuch253a 3 = .nichtGeregelt ∧
    vorfuehrung253a true .ja = .besteht ∧ vorfuehrung253a true .nein = .nichtGeregelt ∧
    vorfuehrung253a false .ja = .nichtGeregelt ∧ vorfuehrung253a true .offen = .offen ∧
    haft253a true .ja = .besteht ∧ haft253a false .ja = .nichtGeregelt ∧ haft253a true .offen = .offen := by decide

/-- **§ 253a Abs 2 Satz 3 und § 48 Abs 2 Satz 1 (für alle Tatsachen und Wertungen):** Die Haft nach § 253a hat dieselben Voraussetzungen wie die Haft wegen Verweigerung vor Gericht (`Vermoegensverzeichnis47.haftWegenVerweigerung48`); dort ist sie Pflicht, hier Befugnis. -/
theorem haft253a_wie_48 (v : Bool) (w : Wertung) :
    haft253a v w = Vermoegensverzeichnis47.haftWegenVerweigerung48 true v w := by
  cases v <;> cases w <;> rfl

/-- **§ 253a Abs 4 (Beispiele):** Wegen der Sperre nach § 49 Abs 1 nicht aufgenommen: Antrag nur mit neuerlichem Vollzug; Sperre offen: ohne Vollzug `offen`; aus anderem Grund oder aufgenommen: nichts. -/
theorem antrag253a_beispiele :
    antrag253a false .ausgeschlossen false = .ausgeschlossen ∧ antrag253a false .ausgeschlossen true = .nichtGeregelt ∧
    antrag253a false .offen false = .offen ∧ antrag253a false .besteht false = .nichtGeregelt ∧
    antrag253a true .ausgeschlossen false = .nichtGeregelt := by decide

/-- **§ 253b (Grenzen):** Kapital 2 700 Euro: kein Ersatz; 2 700,01 Euro: § 74 entscheidet (auf Verlangen, notwendig: Ersatz; ohne Verlangen nichts). Nur Kosten von 2 700,01 Euro, Kapital null: `offen` (Satz 2 ist nur notwendige Bedingung); nur Kosten von 2 700 Euro: kein Ersatz; Kosten neben Kapital zählen nicht. Nichts hereinzubringen: unmöglich. -/
theorem ersatz253b_grenzen :
    ersatz253b 270000 0 true ⟨5000, .ja, .ja⟩ = some .ausgeschlossen ∧
    ersatz253b 270001 0 true ⟨5000, .ja, .ja⟩ = some .besteht ∧
    ersatz253b 270001 0 false ⟨5000, .ja, .ja⟩ = some .nichtGeregelt ∧
    ersatz253b 270001 0 true ⟨5000, .ja, .nein⟩ = some .nichtGeregelt ∧
    ersatz253b 0 270001 true ⟨5000, .ja, .ja⟩ = some .offen ∧
    beruecksichtigung253b 0 5 = some .nichtGeregelt ∧ beruecksichtigung253b 1 5 = some .ausgeschlossen ∧
    ersatz253b 0 270000 true ⟨5000, .ja, .ja⟩ = some .ausgeschlossen ∧
    ersatz253b 100000 900000 true ⟨5000, .ja, .ja⟩ = some .ausgeschlossen ∧
    ersatz253b 0 0 true ⟨5000, .ja, .ja⟩ = none := by decide

/-- **§ 253b mit § 74 (für alle Beträge, Posten und Verlangen):** Bis 2 700 Euro Kapital ist der Ersatz der Beteiligungskosten ausgeschlossen, gleich wie notwendig sie waren; darüber rechnet § 74 Abs 1 wie ohne Sonderregel. -/
theorem ersatz253b_wie_74 (k n : Nat) (v : Bool) (p : Posten) (h : 0 < k) :
    (k ≤ 270000 → ersatz253b k n v p = some .ausgeschlossen) ∧
    (270000 < k → ersatz253b k n v p = some (Kosten74.ersatz74 .nichtGeregelt v p)) := by
  have hk : k ≠ 0 := by omega
  constructor
  · intro hle
    simp [ersatz253b, beteiligung253b, beruecksichtigung253b, hk, hle, Kosten74.ersatz74]
  · intro hlt
    have : ¬ k ≤ 270000 := by omega
    simp [ersatz253b, beteiligung253b, beruecksichtigung253b, hk, this]

/-- **§§ 254, 255 (Beispiele), Spannung (OGH RS0003554):** Register und Vorlage bei jeder Pfändung. Auskunft bei glaubhaftem Zweck; zu einem anderen wichtigen Grund nur mit dessen Wertung. Generelle Auskunft an eine Auskunftei: nach dem Wortlaut bei wichtigem Grund ja, nach der Rechtsprechung nicht gedeckt (zusammen `offen`). -/
theorem register254_auskunft255_beispiele :
    register254 true = .besteht ∧ register254 false = .nichtGeregelt ∧
    vorlage254 true = .besteht ∧ vorlage254 false = .nichtGeregelt ∧
    auskunft255 .ja .rechtsstreit = .besteht ∧ auskunft255 .ja .exekution = .besteht ∧
    auskunft255 .ja .einwendungen = .besteht ∧ auskunft255 .nein .exekution = .nichtGeregelt ∧
    auskunft255 .offen .einwendungen = .offen ∧
    auskunft255 .ja (.anderer .ja) = .besteht ∧ auskunft255 .ja (.anderer .nein) = .nichtGeregelt ∧
    auskunftNach255 .wortlaut .ja (.generell .ja) = .besteht ∧ auskunftNach255 .rechtsprechung .ja (.generell .ja) = .nichtGeregelt ∧
    auskunft255 .ja (.generell .ja) = .offen ∧ auskunft255 .ja (.generell .nein) = .nichtGeregelt := by decide

/-- **§ 256 Abs 2, Fristende auf einem Feiertag:** Pfändung am 8. 12. 2024: die zwei Jahre enden am Feiertag 8. 12. 2026 oder am 9. 12. Nicht gehörig fortgesetzt: am 8. 12. nicht erloschen, am 9. 12. `offen`, am 10. 12. erloschen; gehörig fortgesetzt nichts; offen fortgesetzt `offen`. Am Tag der Pfändung nicht erloschen, ein Tag davor ist unmöglich. -/
theorem erloeschen256_feiertag :
    endeNach256 .wortlaut .hemmt (argKalender .offen) false (kt 2024 12 8) none 0 0 =
      some (.offen (kt 2026 12 8).val.toTag (kt 2026 12 9).val.toTag) ∧
    erloeschen256 .hemmt (argKalender .offen) false (kt 2024 12 8) none 0 0 0 .ja (kt 2026 12 8) = some .nichtGeregelt ∧
    erloeschen256 .hemmt (argKalender .offen) false (kt 2024 12 8) none 0 0 0 .ja (kt 2026 12 9) = some .offen ∧
    erloeschen256 .hemmt (argKalender .offen) false (kt 2024 12 8) none 0 0 0 .ja (kt 2026 12 10) = some .besteht ∧
    erloeschen256 .hemmt (argKalender .offen) false (kt 2024 12 8) none 0 0 0 .nein (kt 2026 12 10) = some .nichtGeregelt ∧
    erloeschen256 .hemmt (argKalender .offen) false (kt 2024 12 8) none 0 0 0 .offen (kt 2026 12 10) = some .offen ∧
    erloeschen256 .hemmt (argKalender .offen) false (kt 2024 12 8) none 0 0 0 .ja (kt 2024 12 8) = some .nichtGeregelt ∧
    erloeschen256 .hemmt (argKalender .offen) false (kt 2024 12 8) none 0 0 0 .ja (kt 2024 12 7) = none := by
  decide +kernel

/-- **§ 256 Abs 2 (Sichten und Lesarten), Spannungen ‚Beginn und Hemmung der zwei Jahre‘ und ‚Aufschiebung nach § 45a‘:** Pfändung am 2. 3. 2026, Ende am Donnerstag, 2. 3. 2028. Sieben Tage Hemmung aus Ursachen außerhalb des Willensbereichs: nach dem Wortlaut am 3. 3. 2028 erloschen, nach der Rechtsprechung erst ab 10. 3. (zusammen `offen`). Dazu 30 Tage Aufschiebung nach § 45a: in der Lesart ‚hemmt‘ am 10. 3. nicht erloschen, in der Lesart ‚hemmt nicht‘ schon (nach der Rechtsprechung). Sicherungspfandrecht, noch nicht vollstreckbar: nach der Rechtsprechung läuft keine Frist; vollstreckbar seit 2. 3. 2027: Ende 2. 3. 2029. -/
theorem erloeschen256_sichten :
    erloeschenNach256 .wortlaut .hemmt (argKalender .offen) false (kt 2026 3 2) none 7 0 0 .ja (kt 2028 3 3) = some .besteht ∧
    erloeschenNach256 .rechtsprechung .hemmt (argKalender .offen) false (kt 2026 3 2) none 7 0 0 .ja (kt 2028 3 3) = some .nichtGeregelt ∧
    erloeschenNach256 .rechtsprechung .hemmt (argKalender .offen) false (kt 2026 3 2) none 7 0 0 .ja (kt 2028 3 9) = some .nichtGeregelt ∧
    erloeschenNach256 .rechtsprechung .hemmt (argKalender .offen) false (kt 2026 3 2) none 7 0 0 .ja (kt 2028 3 10) = some .besteht ∧
    erloeschen256 .hemmt (argKalender .offen) false (kt 2026 3 2) none 7 0 0 .ja (kt 2028 3 3) = some .offen ∧
    erloeschenNach256 .rechtsprechung .hemmt (argKalender .offen) false (kt 2026 3 2) none 7 30 0 .ja (kt 2028 3 10) = some .nichtGeregelt ∧
    erloeschenNach256 .rechtsprechung .hemmtNicht (argKalender .offen) false (kt 2026 3 2) none 7 30 0 .ja (kt 2028 3 10) = some .besteht ∧
    erloeschenNach256 .rechtsprechung .hemmt (argKalender .offen) true (kt 2026 3 2) none 0 0 0 .ja (kt 2030 1 2) = some .nichtGeregelt ∧
    endeNach256 .rechtsprechung .hemmt (argKalender .offen) true (kt 2026 3 2) (some (kt 2027 3 2)) 0 0 =
      some (.am (kt 2029 3 2).val.toTag) := by
  decide +kernel

/-- **§ 256 Abs 2 mit § 282a Abs 2 (Verlängerung, Beispiel):** Pfändung am 8. 10. 2024, 61 Tage Aufschiebung: in beiden Sichten dasselbe Ende wie ohne Verlängerung bei einer Pfändung am 8. 12. 2024 (offen zwischen dem Feiertag 8. 12. 2026 und dem 9. 12.); in der Rechtsprechung kommen gehemmte Tage dazu. -/
theorem endeNach256Mit_beispiel :
    endeNach256Mit .wortlaut .hemmt (argKalender .offen) false (kt 2024 10 8) none 0 0 61 =
      endeNach256 .wortlaut .hemmt (argKalender .offen) false (kt 2024 12 8) none 0 0 ∧
    endeNach256Mit .rechtsprechung .hemmtNicht (argKalender .offen) false (kt 2024 10 8) none 0 30 61 =
      endeNach256 .rechtsprechung .hemmtNicht (argKalender .offen) false (kt 2024 12 8) none 0 0 ∧
    endeNach256Mit .rechtsprechung .hemmt (argKalender .offen) false (kt 2024 10 8) none 1 0 60 =
      endeNach256 .wortlaut .hemmt (argKalender .offen) false (kt 2024 12 8) none 0 0 ∧
    endeNach256Mit .wortlaut .hemmt (argKalender .offen) false (kt 2024 10 8) none 0 0 61 =
      some (.offen (kt 2026 12 8).val.toTag (kt 2026 12 9).val.toTag) := by
  decide +kernel

/-- **§ 256 Abs 2 mit § 282a Abs 2 (Erlöschen nach Aufschiebung, Beispiel):** Pfändung am 8. 10. 2024, nicht gehörig fortgesetzt, am 20. 11. 2026: ohne Verlängerung in beiden Sichten erloschen; mit 61 Tagen Aufschiebung nach § 282a Abs 2 läuft die Frist noch (bis 8. oder 9. 12. 2026), ‚nicht geregelt‘; am 10. 12. 2026 erloschen. Die Verlängerung wirkt auch in der Lesart `Lesart256.hemmtNicht` (sie ist keine Hemmung nach § 45a). Die Verlängerung wirkt auch in der Lesart `Lesart256.hemmtNicht` (sie ist keine Aufschiebung nach § 45a im Sinn der Lesart). -/
theorem erloeschen256_aufschiebung :
    erloeschen256 .hemmt (argKalender .offen) false (kt 2024 10 8) none 0 0 0 .ja (kt 2026 11 20) = some .besteht ∧
    erloeschenNach256 .wortlaut .hemmt (argKalender .offen) false (kt 2024 10 8) none 0 0 61 .ja (kt 2026 11 20) =
      some .nichtGeregelt ∧
    erloeschenNach256 .rechtsprechung .hemmtNicht (argKalender .offen) false (kt 2024 10 8) none 0 0 61 .ja (kt 2026 11 20) =
      some .nichtGeregelt ∧
    erloeschen256 .hemmt (argKalender .offen) false (kt 2024 10 8) none 0 0 61 .ja (kt 2026 11 20) = some .nichtGeregelt ∧
    erloeschen256 .hemmtNicht (argKalender .offen) false (kt 2024 10 8) none 0 0 61 .ja (kt 2026 11 20) = some .nichtGeregelt ∧
    erloeschen256 .hemmt (argKalender .offen) false (kt 2024 10 8) none 0 0 61 .ja (kt 2026 12 9) = some .offen ∧
    erloeschen256 .hemmt (argKalender .offen) false (kt 2024 10 8) none 0 0 61 .ja (kt 2026 12 10) = some .besteht := by
  decide +kernel

/-- **§ 256 Abs 2 (für alle Sichten, Lesarten, Kalender, Tage):** Ist das Verkaufsverfahren gehörig fortgesetzt worden (Wertung `nein`), erlischt das Pfandrecht nach Abs 2 nie. -/
theorem erloeschen256_gehoerig (s : Sicht5b) (l : Lesart256) (k : Fristkalender) (sich : Bool) (p : KalenderTag)
    (v : Option KalenderTag) (h a z : Nat) (t : KalenderTag) :
    erloeschenNach256 s l k sich p v h a z .nein t ≠ some .besteht := by
  unfold erloeschenNach256
  split
  · simp
  · split <;> simp [Wertung.und, folgeWenn]

/-- **§ 256 Abs 3 und § 257 (Beispiele):** Gleichzeitige Pfändung: gleicher Rang, sonst sagt Abs 3 nichts. Bereits gepfändete Sachen werden durch Anmerkung gepfändet, andere im Protokoll. In der Anmerkung Name, Wohnort und Forderung; der Erlös nicht. Jeder Gläubiger, zu dessen Gunsten gepfändet wird, ist betreibender Gläubiger. -/
theorem nachpfaendung257_beispiele :
    rang256 true = .besteht ∧ rang256 false = .nichtGeregelt ∧
    weg257 true .anmerkung = .besteht ∧ weg257 true .protokoll = .nichtGeregelt ∧
    weg257 false .anmerkung = .nichtGeregelt ∧ weg257 false .protokoll = .besteht ∧
    anmerkung257 .name = .besteht ∧ anmerkung257 .wohnort = .besteht ∧
    anmerkung257 (.nach253 .kapitalUndNebengebuehren) = .besteht ∧
    anmerkung257 (.nach253 .nebengebuehrenZiffermaessig) = .ausgeschlossen ∧
    anmerkung257 (.nach253 .erloes) = .nichtGeregelt ∧ anmerkung257 (.nach253 .erklaerung) = .nichtGeregelt ∧
    stellung257 true = .besteht ∧ stellung257 false = .nichtGeregelt := by decide

/-- **§ 257 Abs 1 Satz 2 mit § 253 Abs 2 (Umfang des Verweises, ausgewiesen):** Für die Angaben zur Forderung (Kapital und Nebengebühren, ziffermäßige Nebengebühren) rechnet die Anmerkung wie das Protokoll nach § 253 Abs 2; Erlös, Erklärung und Wohnort nach § 253 erfasst der Klammerverweis nicht (der Wohnort steht in § 257 eigens). -/
theorem anmerkung257_umfang (a : Angabe253) :
    (a = .kapitalUndNebengebuehren ∨ a = .nebengebuehrenZiffermaessig → anmerkung257 (.nach253 a) = pflicht253 a) ∧
    (a = .erloes ∨ a = .erklaerung ∨ a = .wohnort → anmerkung257 (.nach253 a) = .nichtGeregelt) := by
  cases a <;> simp [anmerkung257]

end AustrianLawLean.EO.Pfaendung253
