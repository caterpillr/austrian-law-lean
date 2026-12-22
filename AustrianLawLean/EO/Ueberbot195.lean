import AustrianLawLean.EO.Zuschlag182

/-!
# Überbot (§§ 195, 196, 197, 198, 199 EO)

Das Modul erfasst das Überbot nach dem Zuschlag: wann es zulässig ist (Meistbot unter drei Vierteln des Schätzwerts, § 195 Abs 1, mit der Brücke zur Bekanntmachung nach `Zuschlag182.schritt183`), wann es zu berücksichtigen ist (Preis mindestens ein Viertel über dem Meistbot, kein Hindernis, Erklärung zu den Bedingungen, Grundverkehrsrecht, § 195 Abs 2); die Anbringung binnen 14 Tagen nach der Bekanntmachung, die Sicherheit von einem Viertel binnen sieben Tagen nach Aufforderung, Wirksamkeit, Ordnungsstrafe (Rahmen wie `Termin177.strafrahmen180`), Zurückweisung und Zurückziehen (§ 196); Verständigung und Entkräftung durch den Ersteher binnen drei Tagen (§ 197); die Zulassung des höchsten wirksamen Überbots, die Verständigung und die Folge der Nichtanfechtung (§ 198); und die Folgen der rechtskräftigen Annahme (§ 199): neuer Zuschlag, Zustellung binnen acht Tagen (wie `Zuschlag182.achtTage183`), der Überbieter als Ersteher, Rückstellung (Hypothekarforderung über `Verwaltung188.sicherheit188`) und die einstweilige Verwaltung (Brücken zu `Verwaltung188.antrag190` und `Verwaltung188.fortdauer192`). Fristen über `Saeumnis55a.fristEnde56`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 195 (`NOR40234082`), § 196 (`NOR40234083`), § 197 (`NOR40234084`), § 198 (`NOR40234085`), § 199 (`NOR40233729`).

Zitierte Normen (nicht vollständig modelliert): § 56 und § 58 EO (über `Saeumnis55a`), § 180 Abs 1 EO (über `Termin177.strafrahmen180`), § 183 EO (über `Zuschlag182`), § 188 Abs 1 und §§ 190 bis 192 EO (über `Verwaltung188`), § 238 EO (`NOR40233749`, über `Versteigerung133.liegenschaft238`).

Frühere Fassungen (gelesen, zum Einordnen der Rechtsprechung; die §§ 195 bis 199 haben ihre Nummern behalten): Fassung vom 30. Juni 2021: § 195 (`NOR40009564`), § 196 (`NOR40163862`), § 197 (`NOR40096462`), § 198 (`NOR40163865`), § 199 (`NOR40009568`), gleicher Wortlaut bis auf die Schreibung; § 199 Abs 4 verwies damals auf § 158 und §§ 159 ff (heute § 190 und §§ 191 ff). Fassung vom 1. Jänner 2008: § 196 (`NOR40009565`; Abs 1 nur mit den heutigen Sätzen 1 und 2) und § 197 (`NOR40009566`; Satz 1 ‚Von jedem Überbote ist der Ersteher zu verständigen‘).

Zitate:
* **§ 195 EO:**
  * § 195 Abs 1: „Wenn das Meistbot, für das der Zuschlag erteilt wurde, drei Viertel des Schätzungswertes der Liegenschaft und des Zubehörs nicht erreicht, kann die Versteigerung durch ein Überbot unwirksam gemacht werden.“
  * § 195 Abs 2 Satz 1: „Ein solches Überbot ist zu berücksichtigen, wenn dem Überbieter kein ihn vom Bieten im Versteigerungstermin ausschließendes Hindernis entgegensteht und wenn er sich bereit erklärt, einen das frühere Meistbot mindestens um ein Viertel übersteigenden Preis zu entrichten und die für die frühere Versteigerung geltenden Versteigerungsbedingungen zu erfüllen.“
  * § 195 Abs 2 Satz 2: „Unterliegt die Übertragung des Eigentums landesgesetzlichen Grundverkehrsgesetzen, so sind die entsprechenden Vorschriften zu beachten.“
* **§ 196 EO:**
  * § 196 Abs 1 Satz 1: „Das Überbot ist innerhalb von 14 Tagen nach öffentlicher Bekanntmachung der Zuschlagserteilung beim Exekutionsgericht anzubringen.“
  * § 196 Abs 1 Satz 2: „Gleichzeitig ist dem Gericht anzubieten, dass ein Viertel des angebotenen Kaufpreises durch gerichtlichen oder notariellen Erlag von Bargeld oder Sparurkunden binnen sieben Tagen nach gerichtlicher Aufforderung sichergestellt werden wird.“
  * § 196 Abs 1 Satz 3: „Das Überbot wird wirksam, wenn die angebotene Sicherheit geleistet wird.“
  * § 196 Abs 1 Satz 4: „Dies ist dem Gericht nachzuweisen.“
  * § 196 Abs 1 Satz 5: „Erlegt der Überbieter die Sicherheitsleistung nicht oder kommt er einem Verbesserungsauftrag nicht nach, so ist über ihn eine Ordnungsstrafe bis zu 10 000 Euro zu verhängen.“
  * § 196 Abs 1 Satz 6: „Ist das Überbot unbestimmt, so ist es ohne Verbesserungsauftrag zurückzuweisen.“
  * § 196 Abs 2: „Ein Zurückziehen des Überbots ist unzulässig.“
* **§ 197 EO:**
  * § 197 Satz 1: „Von dem höchsten Überbot, für das eine Sicherheit erlegt wurde, ist der Ersteher zu verständigen.“
  * § 197 Satz 2: „Er kann die angebrachten Überbote dadurch entkräften, dass er innerhalb dreier Tage, nachdem ihm das letzte rechtzeitig eingelangte Überbot mitgeteilt wurde, sein Meistbot auf den Betrag des höchsten Überbots erhöht.“
  * § 197 Satz 3: „Die Erklärung darüber ist beim Exekutionsgericht mittels Schriftsatz oder zu Protokoll abzugeben; sobald der Schriftsatz beim Exekutionsgericht eingelangt oder das Protokoll geschlossen ist, kann die Erklärung nicht mehr zurückgezogen werden.“
* **§ 198 EO:**
  * § 198 Abs 1 Satz 1: „Wenn der Ersteher das Meistbot gemäß § 197 erhöht, sind sämtliche Überbote zurückzuweisen.“
  * § 198 Abs 1 Satz 2: „Sonst ist unter mehreren Überbietern derjenige zuzulassen, welcher den höchsten Preis angeboten hat; bei Gleichheit der Überbote gibt das Zuvorkommen den Ausschlag.“
  * § 198 Abs 2 Satz 1: „Der Ersteher, die Überbieter, der betreibende Gläubiger, der Verpflichtete, sowie alle Personen, welche gegen die dem Überbote vorausgegangene Zuschlagserteilung Rekurs erhoben haben, sind von der Entscheidung zu verständigen und können sie mittels Rekurs anfechten.“
  * § 198 Abs 2 Satz 2: „Das Unterlassen der Anfechtung der gerichtlichen Überbotsannahme seitens derjenigen, welche gegen die Zuschlagserteilung Rekurs erhoben haben, gilt als Zurücknahme dieses Rekurses.“
* **§ 199 EO:**
  * § 199 Abs 1 Satz 1: „Mit Eintritt der Rechtskraft einer gerichtlichen Überbotsannahme verliert die frühere Versteigerung ihre Wirksamkeit.“
  * § 199 Abs 1 Satz 2: „Das Gericht hat von amtswegen den früheren Zuschlag aufzuheben und dem Überbieter den Zuschlag zu erteilen.“
  * § 199 Abs 1 Satz 3: „Dieser Beschluss ist dem Überbieter, dessen Überbot angenommen wurde, dem Verpflichteten, dem betreibenden Gläubiger und dem früheren Ersteher innerhalb acht Tagen nach Rechtskraft der Überbotsannahme in schriftlicher Ausfertigung zuzustellen (§ 183 Abs. 2).“
  * § 199 Abs 1 Satz 4: „Binnen derselben Frist ist die Erteilung des Zuschlages öffentlich bekannt zu machen und im Grundbuch anzumerken; dieser Anmerkung kommt die Rechtswirkung einer Anmerkung der Erteilung des Zuschlages (§ 72 GBG) zu.“
  * § 199 Abs 1 Satz 5: „Gegen den Beschluss, durch welchen der Zuschlag erteilt wird, ist ein weiteres Überbot unzulässig.“
  * § 199 Abs 2: „Der Überbieter, dessen Überbot angenommen wurde, gilt von dem Tag der Erteilung des Zuschlags an als Ersteher und hat alle in Gemäßheit der Vorschriften dieses Gesetzes dem Ersteher obliegenden Verpflichtungen zu erfüllen, dagegen hat er von diesem Tag auf alle Nutzungen Anspruch, die dem Ersteher nach den Vorschriften dieses Gesetzes vom Tag der Zuschlagserteilung an gebühren.“
  * § 199 Abs 3: „Das in gerichtlicher Verwahrung befindliche Vadium des früheren Erstehers samt den aufgelaufenen Zinsen, der von ihm schon erlegte Betrag des Meistbots samt den hinzugekommenen Zinsen und die von den nicht zugelassenen Überbietern erlegten Gelder und Sparurkunden sind zurückzustellen; in Ansehung der als Vadium dienenden Hypothekarforderungen ist nach § 188 Abs. 1 vorzugehen.“
  * § 199 Abs 4 Satz 1: „Eine nach § 190 bewilligte einstweilige Verwaltung der Liegenschaft findet von Erteilung des Zuschlages an zu Gunsten des Überbieters statt.“
  * § 199 Abs 4 Satz 2: „War die Liegenschaft schon dem Ersteher übergeben, so hat das Exekutionsgericht von amtswegen eine einstweilige Verwaltung (§§ 191 ff) anzuordnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text: § 195 (11 Treffer, alle gelesen), § 196 (10 Treffer), § 197 (7 Treffer), § 198 (5 Treffer), § 199 (3 Treffer), alle gelesen; ein Rechtssatz, der unter mehreren Paragraphen erscheint, steht nur einmal. VwGH und VfGH: nicht abgefragt. Bei nicht einschlägigen Rechtssätzen ist meist nur der erste Satz wiedergegeben. Rechtssätze:
* §§ 195 und 196, OGH **RS0130887** (`ECLI:AT:OGH0002:2016:RS0130887`, 1Ob261/15m; 2016-06-21): »Maßgeblicher Zeitpunkt für den guten Glauben beim Eigentumserwerb an einer nicht dem Verpflichteten gehörenden Liegenschaft in der Zwangsversteigerung ist für den Überbieter jener der Abgabe des Überbots.« Einordnung: Betrifft den guten Glauben des Überbieters beim Erwerb einer fremden Liegenschaft; nicht modelliert.
* §§ 195 und 197, OGH **RS0002259** (`ECLI:AT:OGH0002:1963:RS0002259`, 3Ob30/63; 3Ob22/10x; 2010-03-24): »Die Erhöhung des Meistbotes auf das Überbot kann nur durch eine Erklärung des Erstehers, nicht aber durch einen Gerichtsbeschluß erfolgen. Rechtsmittelinteresse des Erstehers.« Einordnung: Bestätigt § 197 Satz 2 und 3: Erhöhung nur durch Erklärung des Erstehers (Quelle für `form197`, Form `Form197.andere` nicht geregelt).
* §§ 195, 197 und 198, OGH **RS0122977** (`ECLI:AT:OGH0002:2007:RS0122977`, 3Ob160/07m; 2007-12-19): »Die mangelnde Erhöhung durch den Ersteher ist nicht von vornherein als Wirksamkeitsvoraussetzung für das Überbot, wohl aber dessen Entkräftung als ein Hindernis für dessen Annahme nach § 198 Abs1 EO anzusehen. Der Entkräftung bedarf nur ein iSd § 195 Abs 2 EO iVm dem jeweiligen Landesgrundverkehrsrecht wirksames Überbot.« Einordnung: Bestätigt § 198 Abs 1: Die Entkräftung hindert die Annahme; nur ein wirksames Überbot bedarf der Entkräftung (Quelle für `zulassung198`, das nicht wirksame Überbote nicht zulässt). Vor der EO-Novelle 2008 entschieden; die Wirksamkeit nach dem heutigen § 196 Abs 1 Satz 3 setzt `wirksam196` ein (Folgerung).
* § 195, OGH **RS0116084** (`ECLI:AT:OGH0002:2002:RS0116084`, 8Ob248/01f; 2002-01-24): »Die Verjährung des Schadenersatzanspruches wegen rechtswidriger Versteigerung beginnt jedenfalls mit Erteilung (und grundverkehrsbehördlicher Genehmigung) des Zuschlags, woran auch ein Überbot im Sinne der §§ 195 ff EO nichts ändert.« Einordnung: Betrifft die Verjährung von Schadenersatz wegen rechtswidriger Versteigerung; nicht modelliert.
* § 195, OGH **RS0003113** (`ECLI:AT:OGH0002:1991:RS0003113`, 3Ob37/91; 1991-04-24): »Ein vom Vertreter des Verpflichteten vertretener Dritter selbst ist vom Bieten nicht ausgeschlossen.« Einordnung: Bestätigt § 195 Abs 2 Satz 1: ein vom Vertreter des Verpflichteten vertretener Dritter ist nicht vom Bieten ausgeschlossen; das Hindernis ist Eingabe von `beruecksichtigung195` (Wertung).
* §§ 195 und 196, OGH **RS0002910** (`ECLI:AT:OGH0002:1988:RS0002910`, 3Ob111/88 (3Ob112/88 - 3Ob116/88); 1988-10-19): »Das Überbot ist eine Prozeßhandlung.« Einordnung: Das Überbot ist eine Prozesshandlung; nicht eigens modelliert (Grund für `aenderung196`).
* § 195, OGH **RS0002914** (`ECLI:AT:OGH0002:1962:RS0002914`, 3Ob132/62; 3Ob111/88 (3Ob112/88 - 3Ob116/88); 1988-10-19): »Die im § 195 Abs 2 EO geforderte Erklärung, die für die frühere Versteigerung festgestellten Bedingungen zu erfüllen, kann nur noch als eine Formvorschrift angesehen werden, die nachgeholt werden kann (entgegen GlU 15521).« Einordnung: Die Erklärung, die Versteigerungsbedingungen zu erfüllen, ist eine nachholbare Formvorschrift. Folgerung: `beruecksichtigung195` gibt ohne Erklärung ‚nicht geregelt‘ (keine Zurückweisung); die Verbesserung ist nicht modelliert.
* § 195, OGH **RS0002918** (`ECLI:AT:OGH0002:1934:RS0002918`, 2Ob139/34; 3Ob524/78; 1978-02-21): »Das Hofdekret vom 06.06.1938, JGSlg Nr 277, findet auch auf die Vereinbarung der Unterlassung eines Überbotes gegen Bezahlung eines Betrages Anwendung.« Einordnung: Betrifft die Unterlassung eines Überbots gegen Entgelt (Hofdekret 1838); nicht modelliert.
* §§ 195, 198 und 199, OGH **RS0002916** (`ECLI:AT:OGH0002:1973:RS0002916`, 3Ob44/73; 1973-03-06): »Zulässigkeit eines Überbotes eines Bieters, dem der Zuschlag nach der Versteigerung gemäß § 8 Abs 6 BgldGVG versagt wurde.« Einordnung: Betrifft ein Überbot nach Burgenländischem Grundverkehrsrecht; über `grundverkehr195` nur als Wertung, nicht modelliert.
* § 195, OGH **RS0002911** (`ECLI:AT:OGH0002:1972:RS0002911`, 3Ob26/72; 1972-02-24): »Überbot nur unter den Voraussetzungen des § 195 Abs 1 EO zulässig.« Einordnung: Überbot nur unter den Voraussetzungen des Abs 1. Spannung (siehe dort), gerechnet in `zulaessigNach195 .rechtsprechung`. § 195 Abs 1 lautet seit der Stammfassung gleich (Fassung vom 30. 6. 2021 gelesen, `NOR40009564`).
* § 195, OGH **RS0002993** (`ECLI:AT:OGH0002:1968:RS0002993`, 3Ob139/68; 1968-11-20): »Ein Überbieter, der nicht unter die im § 187 EO genannten Personen fällt, kann den Zuschlag nicht wegen Verletzung des § 171 Abs 6 EO anfechten.« Einordnung: Betrifft die Anfechtung des Zuschlags durch einen Überbieter (§§ 171, 187); nicht modelliert.
* § 196, **OGH 3 Ob 37/91** (24. 4. 1991, `JJT_19910424_OGH0002_0030OB00037_9100000_000`): »Die Ausführungen des Rekursgerichtes über die Rechtzeitigkeit des Überbotes entsprechen den Bestimmungen des § 126 Abs 2 und § 125 Abs 1 ZPO iVm § 78 EO und der ständigen Rechtsprechung«. Einordnung: Die 14 Tage endeten am 1. Jänner; die Frist für das Überbot rückt nach § 126 Abs 2 ZPO auf den nächsten Werktag. Gerechnet in `fristEnde196` (siehe `Fristart78`).
* § 196, OGH **RS0107697** (`ECLI:AT:OGH0002:1997:RS0107697`, 3Ob4/97b; 5Ob81/98t; 7Ob164/01w; 4Ob172/03b; 3Ob156/06x; 8Ob95/25s; 3Ob51/26k; 2026-04-29): »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält.« Einordnung: Ergänzt § 196 Abs 1 Satz 2 (§ 196 steht in den Normen des Rechtssatzes): Die Bankgarantie ohne zusätzliche Bedingungen und Effektivklauseln ist eine geeignete Sicherheit, auch befristet. Spannung (siehe dort), gerechnet in `tauglich196` (`Sicherheit196.bankgarantie` mit der Wertung ‚ohne Bedingungen‘ als Eingabe).
* § 196, OGH **RS0108248** (`ECLI:AT:OGH0002:1997:RS0108248`, 3Ob2194/96k (3Ob2195/96g); 1997-07-09): »Ein wirksames Überbot kann auch vor Anschlag der Zuschlagserteilung an der Gerichtstafel abgegeben werden.« Einordnung: Ein wirksames Überbot kann schon vor dem Anschlag der Zuschlagserteilung abgegeben werden. Zur Fassung vor der EO-Novelle 2008 (Fassung vom 1. 1. 2008 gelesen, `NOR40009565`: § 196 Abs 1 bestand nur aus den heutigen Sätzen 1 und 2, gleich lautend); der Anschlag an der Gerichtstafel ist heute die öffentliche Bekanntmachung. Spannung (siehe dort), gerechnet in `anbringungNach196 .rechtsprechung`.
* § 196, OGH **RS0002935** (`ECLI:AT:OGH0002:1988:RS0002935`, 3Ob111/88 (3Ob112/88 - 3Ob116/88); 1988-10-19): »Auch ein Auswechseln der Person des Überbieters ist unzulässig.« Einordnung: Auswechseln des Überbieters unzulässig. Spannung (siehe dort), gerechnet in `aenderungNach196 .rechtsprechung`.
* § 196, OGH **RS0002928** (`ECLI:AT:OGH0002:1988:RS0002928`, 3Ob78/88; 1988-10-19): »Fehlt der Nachweis der gemäß § 10 Abs 7 TirGVG erforderlichen Zustimmungserklärung des Landesgrundverkehrsreferenten zu einem Überbot, so ist dieser Mangel innerhalb einer zu setzenden 14-tägigen Verbesserungsfrist im Sinne des §§ 84 f ZPO behebbar.« Einordnung: Betrifft die Zustimmung nach Tiroler Grundverkehrsrecht und ihre Verbesserung; nicht modelliert.
* § 196, OGH **RS0003158** (`ECLI:AT:OGH0002:1973:RS0003158`, 3Ob151/72; 1973-01-12): »Der Umstand, daß die Überbotsfrist angeblich noch nicht abgelaufen ist, ändert nichts an der bereits eingetretenen Rechtskraft des Zuschlages.« Einordnung: Betrifft die Rechtskraft des Zuschlags trotz laufender Überbotsfrist; nicht modelliert.
* § 196, OGH **RS0002924** (`ECLI:AT:OGH0002:1972:RS0002924`, 3Ob108/72 (3Ob109/72); 1972-09-28): »"Gleichzeitig" bedeutet nach dieser Bestimmung, daß der Erlag und Nachweis zwar nicht schon bei der Anbringung des Überbotes, aber doch innerhalb der gesetzlichen Frist von 14 Tagen geschehen müsse (vgl JBl 1890,361). Auch diese Voraussetzung ist wie die anderen der §§ 195 und 196 EO für die Wirksamkeit eines Überbotes unerläßlich.« Einordnung: Rechtssatz zu früherer Fassung: Erlag und Nachweis der Sicherheit innerhalb der 14 Tage; heute binnen sieben Tagen nach Aufforderung (Satz 2) und wirksam mit der Leistung (Satz 3). Zur Fassung vor der EO-Novelle 2008 (Fassung vom 1. 1. 2008 gelesen, `NOR40009565`: § 196 Abs 1 bestand nur aus den heutigen Sätzen 1 und 2, gleich lautend). Nicht als Sicht verwendet.
* § 196, OGH **RS0002921** (`ECLI:AT:OGH0002:1970:RS0002921`, 3Ob113/70; 3Ob108/72 (3Ob109/72); 1972-09-28): »Die 14-tägige Frist des § 196 EO hat Zwangswirkung und ist gemäß § 58 EO unerstreckbar. Daher kann auch ein geringfügiger, durch einen Rechenfehler verursachter Abgang an dem zu erlegenden Überbotsviertel nicht nach Ablauf der Frist ersetzt werden (unter Ablehnung von GlUNF 7331). Ein § 196 EO nicht entsprechendes Überbot ist zurückzuweisen.« Einordnung: Die 14-tägige Frist hat Zwangswirkung und ist nach § 58 unerstreckbar; ein nicht entsprechendes Überbot ist zurückzuweisen. Zur Fassung vor der EO-Novelle 2008 (Fassung vom 1. 1. 2008 gelesen, `NOR40009565`: § 196 Abs 1 bestand nur aus den heutigen Sätzen 1 und 2, gleich lautend); der Teil über den Abgang am Überbotsviertel betrifft den damaligen Erlag binnen 14 Tagen und ist nicht verwendet. Spannung (siehe dort), gerechnet in `anbringungNach196 .rechtsprechung`; die Unerstreckbarkeit folgt auch aus `Saeumnis55a.erstreckung58`.
* § 196, OGH **RS0003167** (`ECLI:AT:OGH0002:1968:RS0003167`, 3Ob139/68; 3Ob108/72 (3Ob109/72); 1972-09-28): »Die 14-tägige Frist des § 196 Abs 1 EO läuft ab Anschlag der Erteilung des Zuschlages an der Gerichtstafel.« Einordnung: Frist ab dem Anschlag an der Gerichtstafel. Zur Fassung vor der EO-Novelle 2008 (Fassung vom 1. 1. 2008 gelesen, `NOR40009565`: § 196 Abs 1 bestand nur aus den heutigen Sätzen 1 und 2, gleich lautend); heute ‚nach öffentlicher Bekanntmachung‘, wie `fristEnde196` rechnet (Quelle für den Beginn).
* §§ 197 und 198, OGH **RS0125881** (`ECLI:AT:OGH0002:2010:RS0125881`, 3Ob22/10x; 2010-03-24): »Die Antinomie zwischen § 197 Satz 1 EO idF der EO-Novelle 2008 und § 198 Abs 1 Satz 1 EO ist im Hinblick auf den Gesetzeszweck, Missbräuche zu vermeiden, dahin aufzulösen, dass § 198 Abs 1 Satz 1 EO berichtigend dahin auszulegen ist, dass nach Einlangen eines Überbots die Aufforderung zum Erlag der Sicherheit bereits nach Ablauf der für die Anbringung des Überbots offenstehenden Frist zu erlassen ist.« Einordnung: Berichtigende Auslegung von § 198 Abs 1 Satz 1: Aufforderung zum Erlag der Sicherheit nach Ablauf der Anbringungsfrist; zur Fassung der EO-Novelle 2008 (wie heute). Spannung (siehe dort), gerechnet in `aufforderungNach198 .rechtsprechung`.
* § 197, OGH **RS0122975** (`ECLI:AT:OGH0002:2007:RS0122975`, 3Ob160/07m; 2007-12-19): »Die Pflicht zur Verständigung des Erstehers von einem Überbot nach § 197 erster Satz EO entsteht erst mit dem Vorliegen des wirksamen Überbots des letzten Überbieters. Erst mit einer solchen Verständigung beginnt die Frist des § 197 zweiter Satz EO.« Einordnung: Pflicht zur Verständigung erst mit dem wirksamen Überbot des letzten Überbieters; erst damit beginnt die Frist. Zur Fassung vor der EO-Novelle 2008 (Fassung vom 1. 1. 2008 gelesen, `NOR40009566`: ‚Von jedem Überbote ist der Ersteher zu verständigen‘); Satz 2 gleich lautend. Spannung (siehe dort), gerechnet in `verstaendigungNach197 .rechtsprechung`.
* § 197, OGH **RS0122976** (`ECLI:AT:OGH0002:2007:RS0122976`, 3Ob160/07m; 2007-12-19): »Der Beginn der in § 197 Satz 2 EO genannten dreitägigen Frist setzt voraus, dass dem Ersteher die Eigenschaft des bekanntgegebenen Überbots als letztes (oder auch als einziges und damit zwangsläufig auch letztes) ausdrücklich mitgeteilt wird.« Einordnung: Die dreitägige Frist beginnt nur, wenn das Überbot ausdrücklich als letztes mitgeteilt wird. Zu Satz 2, der seit 2008 gleich lautet (`NOR40009566`). Spannung (siehe dort), gerechnet in `entkraeftungNach197 .rechtsprechung`.
* § 197, OGH **RS0002938** (`ECLI:AT:OGH0002:1971:RS0002938`, 3Ob147/70; 1971-01-13): »Ein ordnungsgemäß zugelassener Bieter ohne Bietgenehmigung, dem der Zuschlag erteilt wurde, kann das Überbot eines Überbieters mit Bietgenehmigung durch seine Erklärung im Sinne des § 197 EO entkräften.« Einordnung: Betrifft die Entkräftung durch einen Bieter ohne grundverkehrsbehördliche Bietgenehmigung; nicht modelliert.
* § 197, OGH **RS0002950** (`ECLI:AT:OGH0002:1936:RS0002950`, 3Ob742/36; 1936-09-02): »Erhöht der Ersteher sein Meistbot im Sinne des § 197 EO, so ist ein weiteres Überbot unzulässig.« Einordnung: Nach der Erhöhung ist ein weiteres Überbot unzulässig; bestätigt § 198 Abs 1 Satz 1 (`zulassung198` mit erhöht: `ausgeschlossen`).
* § 198, OGH **RS0002952** (`ECLI:AT:OGH0002:1988:RS0002952`, 3Ob111/88 (3Ob112/88 -3Ob116/88); 3Ob63/97d; 3Ob70/07a; 3Ob160/07m; 2007-12-19): »Bei der Entscheidung über die Annahme eines Überbotes ist dessen Höhe für den Wert des Streitgegenstandes maßgebend.« Einordnung: Betrifft den Streitwert der Entscheidung über das Überbot; nicht modelliert.
* § 198, OGH **RS0002953** (`ECLI:AT:OGH0002:1979:RS0002953`, 3Ob25/79 (3Ob26/79); 1979-03-28): »Eine Belehrung von Personen, die gegen die Zuschlagserteilung Rekurs ergriffen haben, anläßlich der Verständigung von einem Überbot über die Folgen der Nichtanfechtung der Überbotsannahme, ist nicht gesetzlich vorgeschrieben. Das Unterbleiben einer derartigen Rechtsbelehrung vermag daher am Eintritt der in § 198 Abs 2 EO normierten Rechtsfolge nichts zu ändern.« Einordnung: Keine Belehrung über die Folge der Nichtanfechtung nötig; bestätigt § 198 Abs 2 Satz 2 (`zuruecknahme198` liest keine Belehrung).
* § 199, OGH **RS0002955** (`ECLI:AT:OGH0002:1930:RS0002955`, 3Ob713/30; 3Ob255/07g; 2008-02-27): »Wird die Liegenschaft durch Annahme eines Überbotes verwertet, so sind die dreijährigen Zinsen vom Zeitpunkt der Annahme des Überbotes und nicht von dem bei der Versteigerung erteilten Zuschlages zu berechnen.« Einordnung: Die dreijährigen Zinsen (Verteilung) rechnen ab der Annahme des Überbots, nicht ab dem früheren Zuschlag. Betrifft die Verteilung; zur Lesart des § 199 Abs 2 (`Lesart199`) nur mittelbar (Folgerung: spricht gegen den früheren Zuschlag als Beginn), nicht als Sicht verwendet.
* § 199, OGH **RS0111339** (`ECLI:AT:OGH0002:1998:RS0111339`, 3Ob252/98z; 1998-12-16): »Zur Anfechtbarkeit des Zuschlags an einen Überbieter.« Einordnung: Betrifft die Anfechtbarkeit des Zuschlags an einen Überbieter (Rechtssatz ohne Inhalt); nicht modelliert.

## Spannungen

### Ein Überbot nur unter den Voraussetzungen des Abs 1
**Art:** Einschränkung

**Wortlaut:** § 195 Abs 1 EO: „Wenn das Meistbot, für das der Zuschlag erteilt wurde, drei Viertel des Schätzungswertes der Liegenschaft und des Zubehörs nicht erreicht, kann die Versteigerung durch ein Überbot unwirksam gemacht werden.“ (`NOR40234082`)

**Rechtsprechung:** OGH RS0002911, 3 Ob 26/72, 24. 2. 1972: »Überbot nur unter den Voraussetzungen des § 195 Abs 1 EO zulässig.«

**Modell:** `zulaessigNach195` rechnet beide Sichten: Erreicht das Meistbot drei Viertel, nach dem Wortlaut ‚nicht geregelt‘ (kein ‚nur‘), nach der Rechtsprechung `ausgeschlossen`; `zulaessig195_grenze` zeigt den Unterschied.

### Überbot vor der Bekanntmachung und verspätetes Überbot
**Art:** Ergänzung

**Wortlaut:** § 196 Abs 1 Satz 1 EO: „Das Überbot ist innerhalb von 14 Tagen nach öffentlicher Bekanntmachung der Zuschlagserteilung beim Exekutionsgericht anzubringen.“ (`NOR40234083`)

**Rechtsprechung:** OGH RS0108248, 3 Ob 2194/96k, 9. 7. 1997: »Ein wirksames Überbot kann auch vor Anschlag der Zuschlagserteilung an der Gerichtstafel abgegeben werden.« OGH RS0002921, 3 Ob 113/70 (zuletzt 3 Ob 108/72, 28. 9. 1972): »Die 14-tägige Frist des § 196 EO hat Zwangswirkung und ist gemäß § 58 EO unerstreckbar.« … »Ein § 196 EO nicht entsprechendes Überbot ist zurückzuweisen.« Beide zur Fassung vor der EO-Novelle 2008 mit gleich lautendem Satz 1 (`NOR40009565`).

**Modell:** `anbringungNach196` rechnet beide Sichten: vor der Bekanntmachung nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung rechtzeitig; nach dem Fristende nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `ausgeschlossen`. `anbringung196_feiertag` zeigt beides.

### Auswechseln des Überbieters
**Art:** Ergänzung

**Wortlaut:** § 196 Abs 2 EO: „Ein Zurückziehen des Überbots ist unzulässig.“ (`NOR40234083`)

**Rechtsprechung:** OGH RS0002935, 3 Ob 111/88, 19. 10. 1988: »Auch ein Auswechseln der Person des Überbieters ist unzulässig.«

**Modell:** `aenderungNach196` rechnet beide Sichten: das Auswechseln nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `ausgeschlossen`; `unbestimmt196_beispiele` zeigt den Unterschied.

### Verständigung erst vom wirksamen letzten Überbot
**Art:** Einschränkung

**Wortlaut:** § 197 Satz 1 EO: „Von dem höchsten Überbot, für das eine Sicherheit erlegt wurde, ist der Ersteher zu verständigen.“ (`NOR40234084`)

**Rechtsprechung:** OGH RS0122975, 3 Ob 160/07m, 19. 12. 2007: »Die Pflicht zur Verständigung des Erstehers von einem Überbot nach § 197 erster Satz EO entsteht erst mit dem Vorliegen des wirksamen Überbots des letzten Überbieters. Erst mit einer solchen Verständigung beginnt die Frist des § 197 zweiter Satz EO.« Zur Fassung vor der EO-Novelle 2008 (‚Von jedem Überbote‘, `NOR40009566`); der heutige Satz 1 beschränkt die Verständigung schon auf das höchste Überbot mit Sicherheit, die zeitliche Grenze ‚erst‘ nennt er nicht.

**Modell:** `verstaendigungNach197` rechnet beide Sichten: nach der Rechtsprechung vor dem wirksamen letzten Überbot `ausgeschlossen` (‚erst‘); `verstaendigung197_beispiele` zeigt den Unterschied.

### Die Entkräftungsfrist beginnt erst mit der Mitteilung als letztes Überbot
**Art:** Ergänzung

**Wortlaut:** § 197 Satz 2 EO: „Er kann die angebrachten Überbote dadurch entkräften, dass er innerhalb dreier Tage, nachdem ihm das letzte rechtzeitig eingelangte Überbot mitgeteilt wurde, sein Meistbot auf den Betrag des höchsten Überbots erhöht.“ (`NOR40234084`)

**Rechtsprechung:** OGH RS0122976, 3 Ob 160/07m, 19. 12. 2007: »Der Beginn der in § 197 Satz 2 EO genannten dreitägigen Frist setzt voraus, dass dem Ersteher die Eigenschaft des bekanntgegebenen Überbots als letztes (oder auch als einziges und damit zwangsläufig auch letztes) ausdrücklich mitgeteilt wird.«

**Modell:** `entkraeftungNach197` rechnet beide Sichten: ohne ausdrückliche Mitteilung als letztes läuft die Frist nach der Rechtsprechung nicht (die Erhöhung ist rechtzeitig), nach dem Wortlaut ab der Mitteilung. `entkraeftung197_feiertag` zeigt den Unterschied.

### Bankgarantie als Sicherheit für das Überbot
**Art:** Ergänzung

**Wortlaut:** § 196 Abs 1 Satz 2 EO: „Gleichzeitig ist dem Gericht anzubieten, dass ein Viertel des angebotenen Kaufpreises durch gerichtlichen oder notariellen Erlag von Bargeld oder Sparurkunden binnen sieben Tagen nach gerichtlicher Aufforderung sichergestellt werden wird.“ (`NOR40234083`)

**Rechtsprechung:** OGH RS0107697, 3 Ob 4/97b, zuletzt 3 Ob 51/26k, 29. 4. 2026: »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält.«

**Modell:** `tauglich196` rechnet die Bankgarantie (`Sicherheit196.bankgarantie`) mit der Wertung ‚weder zusätzliche Bedingungen noch Effektivklauseln‘ als Eingabe: reicht das Viertel nicht, `nein`; sonst `ja` bei `ja`, sonst `offen` (kein Umkehrschluss aus dem Rechtssatz). Andere Sicherheiten nennt Satz 2 nicht, ohne sie auszuschließen: `offen`. `tauglich196_grenze`, `wirksam196_feiertag`.

### Aufforderung zum Erlag erst nach Ablauf der Anbringungsfrist
**Art:** Ergänzung

**Wortlaut:** § 198 Abs 1 Satz 1 EO: „Wenn der Ersteher das Meistbot gemäß § 197 erhöht, sind sämtliche Überbote zurückzuweisen.“ (`NOR40234085`)

**Rechtsprechung:** OGH RS0125881, 3 Ob 22/10x, 24. 3. 2010: »Die Antinomie zwischen § 197 Satz 1 EO idF der EO-Novelle 2008 und § 198 Abs 1 Satz 1 EO ist im Hinblick auf den Gesetzeszweck, Missbräuche zu vermeiden, dahin aufzulösen, dass § 198 Abs 1 Satz 1 EO berichtigend dahin auszulegen ist, dass nach Einlangen eines Überbots die Aufforderung zum Erlag der Sicherheit bereits nach Ablauf der für die Anbringung des Überbots offenstehenden Frist zu erlassen ist.«

**Modell:** `aufforderungNach198` rechnet beide Sichten: Der Wortlaut nennt keinen Zeitpunkt (‚nicht geregelt‘), nach der Rechtsprechung nach dem Fristende `besteht`; vorher sagt auch der Rechtssatz nichts (‚nicht geregelt‘, kein Umkehrschluss aus ‚nach Ablauf‘); `aufforderung198_beispiele`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚von dem Tag der Erteilung des Zuschlags an‘ (§ 199 Abs 2):** der Zuschlag im Termin oder der an den Überbieter: `Lesart199`, beide gerechnet (`ersteher199_lesarten`).
* **Wirksamkeit ohne Sicherheit (§ 196 Abs 1 Satz 3):** ‚wird wirksam, wenn‘ ohne ‚nur‘: ohne Leistung ‚nicht geregelt‘ (`wirksam196`); zugelassen wird nach § 198 Abs 1 Satz 2 nur ein wirksames Überbot (`zulassung198`).
* **Bargeld (§ 196 Abs 1 Satz 2):** Anders als das Vadium nach § 179 Abs 1 (nur Sparurkunden, `Termin177.geeignet179`) genügt für das Überbot auch Bargeld (`tauglich196`).
* **Viertel und drei Viertel:** ohne Rundung über Vielfache gerechnet (`Zuschlag182.unterDreiViertel195`, `reichtPreis195`, `tauglich196`); der bekannt zu machende Mindestbetrag ist auf Cent aufgerundet (`mindestpreis195`, `reichtPreis195_gdw`).
* **Fristen ohne eigene Verschiebungsregel:** Ob ein Fristende an einem freien Tag rückt, sagt die EO für §§ 196, 197 und 199 nicht selbst. Die Fristen für die Anbringung des Überbots, die Sicherheit und die Entkräftung sind Verfahrensfristen: § 126 Abs 2 ZPO gilt über § 78 Abs 1 EO (`Saeumnis55a.fristEnde56`; zur Anbringung OGH 3 Ob 37/91, siehe „Rechtsprechung“). Die acht Tage des § 199 treffen das Gericht; ihr Ende bleibt im offenen Rahmen (`Zuschlag182.achtTage183`).
* **Gleichstand (§ 198 Abs 1 Satz 2):** Gleicher Preis und gleicher Zeitpunkt des Einlangens: das Zuvorkommen entscheidet nicht, `offen` (`zulassung198`).
* **‚Liegenschaft‘ und § 238:** Anmerkung im Grundbuch und Übergabe der Liegenschaft (§ 199 Abs 1 Satz 4, Abs 4 Satz 2) beim Anteil, beim Superädifikat und beim Baurecht über `Versteigerung133.liegenschaft238`.

## Befunde

* **Schwelle und Bekanntmachung (`zulaessig195_wie_183`):** Die Schwelle des § 195 Abs 1 steht in `Zuschlag182.unterDreiViertel195` (nachgezogen mit EO Paket 12, damit § 183 Abs 3 Satz 3 sie ohne Import-Zyklus rechnet). Für alle Eingaben ist das Überbot genau dann zulässig, wenn nach § 183 Abs 3 Satz 3 Frist und Mindestbetrag bekannt zu machen sind; der Mindestbetrag ist der kleinste reichende Preis (`reichtPreis195_gdw`).
* **Ordnungsstrafe wie § 180 (`strafe196_wie_180`):** Für jeden Betrag ist der Rahmen der Ordnungsstrafe nach § 196 Abs 1 Satz 5 derselbe wie nach § 180 Abs 1 Satz 2.
* **Höchstens ein Überbieter (`vorrang198_asymm`):** Der Vorrang nach Preis und Zuvorkommen ist für alle Überbote asymmetrisch.
* **Bekanntmachung und Anmerkung wie § 183 (`schritt199_wie_183`):** für alle Gegenstände.
* **Verwaltung nach Übergabe (`anordnung199_wie_190`):** Nach der Übergabe kann niemand mehr nach § 190 beantragen; nach der Annahme des Überbots ordnet das Gericht von Amts wegen an.
* **Fristen (`anbringung196_feiertag`, `wirksam196_feiertag`, `entkraeftung197_feiertag`, `achtTage199_feiertag`):** Rechnerische Enden am Feiertag 8. 12. 2026 rücken nach §§ 196 und 197 auf den 9. 12.; bei der Zustellung nach § 199 ist das Ende offen bis 9. 12.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`); nach einem Beitritt kommt es auf den Antrag des führenden betreibenden Gläubigers an (§ 502 Abs 5). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung wie `EO.Termin177`: Pflicht, Befugnis oder Rechtsfolge = `besteht`; ausdrücklich verneint (‚unzulässig‘, ‚ohne Verbesserungsauftrag‘, ‚nicht mehr‘, ‚zurückzuweisen‘) = `ausgeschlossen`; Norm schweigt = ‚nicht geregelt‘; ‚kann … wenn‘ und ‚wird wirksam, wenn‘ ohne Umkehrschluss.
* Beträge in Cent; der Schätzwert der Liegenschaft und des Zubehörs als eine Zahl; der Zeitpunkt des Einlangens eines Überbots als Zahl (früher ist kleiner); Tage als `KalenderTag`.

## Mutationstest

`tools/mutiere.py`, 21. Dezember 2026, `-j 1`: 134 Mutanten, 111 gültig, 102 getötet, 9 überlebt, 23 ungültig (Fehler in einer Definition). Danach getötet mit neuen Gliedern: der Faktor 5 statt 4 bei Sparurkunden in `tauglich196` (`tauglich196_grenze`) und ‚≤‘ statt ‚<‘ in `ersteherNach199` (`ersteher199_lesarten`, beide Zuschläge am selben Tag). Nachlauf mit `--def tauglich196 --def ersteherNach199`: 14 Mutanten, 12 gültig, 12 getötet, 0 überlebt, 2 ungültig. Die sieben übrigen Überlebenden sind gleichwertig: vertauschte Argumente von `beide5b` in `zulaessig195`, `anbringung196`, `aenderung196`, `aufforderung198` und `ersteher199` (`beide5b` ist symmetrisch), vertauschte Glieder des Kleene-‚oder‘ in `strafe196` (kommutativ) und die Negation des wirksamen letzten Überbots im Aufruf `verstaendigungNach197 .wortlaut` (die Wortlautsicht liest es nicht).

Nachlauf nach dem Review (Bankgarantie nach OGH RS0107697, andere Sicherheit `offen`, Aufforderung vor dem Fristende ‚nicht geregelt‘; `--def tauglich196 --def aufforderungNach198`, `-j 1`): 19 Mutanten, 17 gültig, 17 getötet, 0 überlebt, 2 ungültig.

## Nicht modelliert

Nicht abgebildet sind die Pflicht, die Sicherheit gleichzeitig mit dem Überbot anzubieten (§ 196 Abs 1 Satz 2, als Tatsache vorausgesetzt), die Verbesserung einer fehlenden Erklärung zu den Versteigerungsbedingungen (RS0002914), die Landesgrundverkehrsgesetze (nur als Wertung), die Wirkung der Anmerkung nach § 72 GBG (§ 199 Abs 1 Satz 4), die Rekursfrist nach § 198 Abs 2 (allgemein `Rekurs65`) und die Nutzungen des Überbieters im Einzelnen (§ 199 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 195, 196, 197, 198, 199 EO, OGH RS0002911, RS0108248, RS0002921, RS0002935, RS0122975, RS0122976, RS0125881, RS0107697 | `zulaessig195_wie_183`, `reichtPreis195_gdw`, `strafe196_wie_180`, `vorrang198_asymm`, `schritt199_wie_183`, `anordnung199_wie_190`

namespace AustrianLawLean.EO.Ueberbot195

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97)
open AustrianLawLean.EO.Versteigerung133 (liegenschaft238)
open AustrianLawLean.EO.Termin177 (Vadium180 strafrahmen180)
open AustrianLawLean.EO.Verwaltung188 (Massnahme188 Wegfall192 Zuschlag190 Antragsteller190)

/-! ## Voraussetzungen des Überbots (§ 195) -/

/-- **§ 195 Abs 1 (je Sicht):** Kann die Versteigerung durch ein Überbot unwirksam gemacht werden? Erreicht das Meistbot drei Viertel des Schätzwerts nicht (`Zuschlag182.unterDreiViertel195`): `besteht` (‚kann … wenn‘). Sonst nach dem **Wortlaut** ‚nicht geregelt‘ (kein ‚nur‘), nach der **Rechtsprechung** `ausgeschlossen` (OGH RS0002911: ‚nur unter den Voraussetzungen des § 195 Abs 1 EO zulässig‘).
    * @key p195/abs1 -/
def zulaessigNach195 (s : Sicht5b) (meistbot schaetzwert : Nat) : Ausgang :=
  if Zuschlag182.unterDreiViertel195 meistbot schaetzwert then .besteht
  else match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .ausgeschlossen

/-- **§ 195 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p195/abs1 -/
def zulaessig195 (meistbot schaetzwert : Nat) : Ausgang :=
  beide5b (zulaessigNach195 .wortlaut meistbot schaetzwert) (zulaessigNach195 .rechtsprechung meistbot schaetzwert)

/-- **§ 195 Abs 2 Satz 1 (Preis):** Übersteigt der angebotene Preis (Cent) das frühere Meistbot (Cent) ‚mindestens um ein Viertel‘? Genau dann, wenn das Vierfache des Preises mindestens das Fünffache des Meistbots ist.
    * @key p195/abs2/satz1 -/
def reichtPreis195 (meistbot preis : Nat) : Bool :=
  decide (5 * meistbot ≤ 4 * preis)

/-- **§ 195 Abs 2 Satz 1 mit § 183 Abs 3 Satz 3:** Welcher Mindestbetrag (Cent) des zulässigen Überbots ist bekannt zu machen? Das Meistbot und ein Viertel davon, auf ganze Cent aufgerundet (der kleinste Preis, der nach `reichtPreis195` reicht, `reichtPreis195_gdw`).
    * @key p195/abs2/satz1 -/
def mindestpreis195 (meistbot : Nat) : Nat :=
  (5 * meistbot + 3) / 4

/-- **§ 195 Abs 2 Satz 1:** Ist das Überbot zu berücksichtigen? ‚wenn dem Überbieter kein ihn vom Bieten im Versteigerungstermin ausschließendes Hindernis entgegensteht‘ (Wertung, ja: ein Hindernis steht entgegen), der Preis reicht (`reichtPreis195`) und er sich bereit erklärt, die Versteigerungsbedingungen zu erfüllen (Tatsache): `besteht`, ist das Hindernis offen `offen`; sonst sagt Satz 1 nichts (kein ‚nur‘; ohne Erklärung siehe OGH RS0002914: nachholbare Formvorschrift).
    * @key p195/abs2/satz1 -/
def beruecksichtigung195 (hindernis : Wertung) (meistbot preis : Nat) (bedingungenErklaert : Bool) : Ausgang :=
  folgeWenn (Wertung.und (Wertung.nicht hindernis)
    (Wertung.ofBool (reichtPreis195 meistbot preis && bedingungenErklaert)))

/-- **§ 195 Abs 2 Satz 2:** Was folgt aus den Grundverkehrsgesetzen für das Überbot? Unterliegt die Übertragung landesgesetzlichen Grundverkehrsgesetzen (Tatsache), ‚so sind die entsprechenden Vorschriften zu beachten‘: Sind sie nicht erfüllt (Wertung), ist das Überbot nicht zu berücksichtigen (`ausgeschlossen`), sonst folgt daraus allein nichts (`ZPO.Revisionszulaessigkeit502.notwendigeBedingung`). Ohne Grundverkehrsrecht sagt Satz 2 nichts.
    * @key p195/abs2/satz2 -/
def grundverkehr195 (unterliegt : Bool) (erfuellt : Wertung) : Ausgang :=
  if unterliegt then notwendigeBedingung erfuellt else .nichtGeregelt

/-! ## Anbringung und Sicherheit (§ 196) -/

/-- **§ 196 Abs 1 Satz 1 (Fristende):** ‚innerhalb von 14 Tagen nach öffentlicher Bekanntmachung der Zuschlagserteilung‘: der Tag der Bekanntmachung zählt nicht; ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO (`Saeumnis55a.fristEnde56`, Verfahrensfrist; OGH 3 Ob 37/91).
    * @key p196/abs1/satz1 -/
def fristEnde196 (k : Fristkalender) (bekanntmachung : KalenderTag) : Ende :=
  Saeumnis55a.fristEnde56 .verfahren k bekanntmachung 14

/-- **§ 196 Abs 1 Satz 1 (je Sicht):** Ist das am Tag angebrachte Überbot rechtzeitig? Nach der Bekanntmachung bis zum Fristende `besteht`. Danach nach dem **Wortlaut** ‚nicht geregelt‘ (die Folge der Verspätung nennt § 196 nicht), nach der **Rechtsprechung** `ausgeschlossen` (OGH RS0002921: Zwangswirkung, ein nicht entsprechendes Überbot ist zurückzuweisen). Vor der Bekanntmachung (keine oder später): nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `besteht` (OGH RS0108248: ein wirksames Überbot auch vor dem Anschlag).
    * @key p196/abs1/satz1 -/
def anbringungNach196 (s : Sicht5b) (k : Fristkalender) (bekanntmachung : Option KalenderTag) (anbringung : KalenderTag) :
    Ausgang :=
  let vorher : Ausgang := match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .besteht
  match bekanntmachung with
  | none => vorher
  | some b =>
    if anbringung.val.toTag < b.val.toTag then vorher
    else match (fristEnde196 k b).rechtzeitig anbringung.val.toTag with
      | .ja => .besteht
      | .offen => .offen
      | .nein => match s with
        | .wortlaut => .nichtGeregelt
        | .rechtsprechung => .ausgeschlossen

/-- **§ 196 Abs 1 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p196/abs1/satz1 -/
def anbringung196 (k : Fristkalender) (bekanntmachung : Option KalenderTag) (anbringung : KalenderTag) : Ausgang :=
  beide5b (anbringungNach196 .wortlaut k bekanntmachung anbringung) (anbringungNach196 .rechtsprechung k bekanntmachung anbringung)

/-- Die Sicherheit für das Überbot (§ 196 Abs 1 Satz 2), Beträge in Cent. -/
inductive Sicherheit196 where
  /-- Gerichtlicher oder notarieller Erlag von Bargeld. -/
  | bargeld (betrag : Nat)
  /-- Gerichtlicher oder notarieller Erlag von Sparurkunden. -/
  | sparurkunde (betrag : Nat)
  /-- Eine Bankgarantie über den Betrag; die Wertung sagt, ob sie weder zusätzliche Bedingungen noch Effektivklauseln enthält (OGH RS0107697; Befristung schadet nicht). -/
  | bankgarantie (betrag : Nat) (ohneBedingungen : Wertung)
  /-- Eine andere Sicherheit. -/
  | andere (betrag : Nat)
  deriving DecidableEq, Repr

/-- **§ 196 Abs 1 Satz 2:** Taugt die Sicherheit für den angebotenen Kaufpreis (Cent)? ‚ein Viertel des angebotenen Kaufpreises durch gerichtlichen oder notariellen Erlag von Bargeld oder Sparurkunden‘: Bargeld oder Sparurkunden, deren vierfacher Betrag mindestens den Preis erreicht (`ja`), sonst `nein`. Andere Sicherheiten nennt Satz 2 nicht, schließt sie aber nicht aus (kein ‚nur‘): `offen`. Die Bankgarantie ist nach OGH RS0107697 ‚als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält‘ (auch befristet): reicht der Betrag nicht, `nein`; sonst bei Wertung `ja` `ja`, andernfalls `offen` (der Rechtssatz sagt nicht, dass eine Garantie mit Bedingungen untauglich ist).
    * @key p196/abs1/satz2 -/
def tauglich196 (preis : Nat) : Sicherheit196 → Wertung
  | .bargeld b => Wertung.ofBool (decide (preis ≤ 4 * b))
  | .sparurkunde b => Wertung.ofBool (decide (preis ≤ 4 * b))
  | .bankgarantie b ohneBedingungen =>
      Wertung.und (Wertung.ofBool (decide (preis ≤ 4 * b)))
        (match ohneBedingungen with
         | .ja => .ja
         | _ => .offen)
  | .andere _ => .offen

/-- **§ 196 Abs 1 Satz 2 (Fristende):** ‚binnen sieben Tagen nach gerichtlicher Aufforderung‘: der Tag der Aufforderung zählt nicht; Verschiebung wie `fristEnde196`.
    * @key p196/abs1/satz2 -/
def erlagEnde196 (k : Fristkalender) (aufforderung : KalenderTag) : Ende :=
  Saeumnis55a.fristEnde56 .verfahren k aufforderung 7

/-- Der Erlag der Sicherheit für ein Überbot (Tatsachen). -/
structure Erlag196 where
  /-- Tag des Erlags. -/
  tag : KalenderTag
  /-- Die erlegte Sicherheit. -/
  sicherheit : Sicherheit196
  deriving DecidableEq, Repr

/-- **§ 196 Abs 1 Satz 2 und 3:** Ist die angebotene Sicherheit geleistet? Tauglich (`tauglich196`) und binnen sieben Tagen nach der Aufforderung erlegt (`erlagEnde196`; ein Erlag vor der Aufforderung zählt): `ja`, offen, wenn eines offen ist; kein Erlag: `nein`.
    * @key p196/abs1/satz2
    * @key p196/abs1/satz3 -/
def geleistet196 (k : Fristkalender) (preis : Nat) (aufforderung : KalenderTag) : Option Erlag196 → Wertung
  | none => .nein
  | some e => Wertung.und (tauglich196 preis e.sicherheit) ((erlagEnde196 k aufforderung).rechtzeitig e.tag.val.toTag)

/-- **§ 196 Abs 1 Satz 3:** Wird das Überbot wirksam? ‚wenn die angebotene Sicherheit geleistet wird‘ (`geleistet196`): `besteht`, offen `offen`; sonst sagt Satz 3 nichts (kein ‚nur‘; nicht wirksame Überbote lässt § 198 nicht zu, `zulassung198`).
    * @key p196/abs1/satz3 -/
def wirksam196 (k : Fristkalender) (preis : Nat) (aufforderung : KalenderTag) (e : Option Erlag196) : Ausgang :=
  folgeWenn (geleistet196 k preis aufforderung e)

/-- **§ 196 Abs 1 Satz 4:** Ist die Leistung der Sicherheit dem Gericht nachzuweisen? ‚Dies ist dem Gericht nachzuweisen‘: Pflicht des Überbieters, sobald er leistet (Tatsache): `besteht`; ohne Leistung sagt Satz 4 nichts.
    * @key p196/abs1/satz4 -/
def nachweis196 (geleistet : Bool) : Ausgang :=
  if geleistet then .besteht else .nichtGeregelt

/-- **§ 196 Abs 1 Satz 5:** Ist über den Überbieter eine Ordnungsstrafe in dieser Höhe (Cent) zu verhängen? ‚Erlegt der Überbieter die Sicherheitsleistung nicht oder kommt er einem Verbesserungsauftrag nicht nach‘ (Wertungen erlegt und verbessert; ohne Verbesserungsauftrag gilt verbessert als `ja`): Pflicht (`besteht`), offen `offen`, sonst nichts. ‚bis zu 10 000 Euro‘ wie § 180 Abs 1 Satz 2 (`Termin177.strafrahmen180`): darüber `ausgeschlossen`; null Cent `none`.
    * @key p196/abs1/satz5 -/
def strafe196 (erlegt verbessert : Wertung) (betrag : Nat) : Option Ausgang :=
  match strafrahmen180 betrag with
  | none => none
  | some .ausgeschlossen => some .ausgeschlossen
  | some _ => some (folgeWenn (Wertung.oder (Wertung.nicht erlegt) (Wertung.nicht verbessert)))

/-- Was das Gericht mit einem unbestimmten Überbot tut (§ 196 Abs 1 Satz 6). -/
inductive Massnahme196 where
  /-- Zurückweisen. -/
  | zurueckweisung
  /-- Einen Verbesserungsauftrag erteilen. -/
  | verbesserungsauftrag
  deriving DecidableEq, Repr

/-- **§ 196 Abs 1 Satz 6:** Ist die Maßnahme beim Überbot geboten? ‚Ist das Überbot unbestimmt‘ (Wertung), ‚so ist es ohne Verbesserungsauftrag zurückzuweisen‘: Zurückweisung `besteht`, Verbesserungsauftrag `ausgeschlossen`; offen, wenn die Unbestimmtheit offen ist; ein bestimmtes Überbot: Satz 6 sagt nichts.
    * @key p196/abs1/satz6 -/
def unbestimmt196 (unbestimmt : Wertung) : Massnahme196 → Ausgang
  | .zurueckweisung => folgeWenn unbestimmt
  | .verbesserungsauftrag => ZPO.Revisionszulaessigkeit502.ausschlussWenn unbestimmt

/-- Eine Änderung des angebrachten Überbots durch den Überbieter. -/
inductive Aenderung196 where
  /-- Das Überbot zurückziehen. -/
  | zurueckziehen
  /-- Einen anderen an die Stelle des Überbieters setzen. -/
  | auswechseln
  deriving DecidableEq, Repr

/-- **§ 196 Abs 2 (je Sicht):** Ist die Änderung des angebrachten Überbots zulässig? ‚Ein Zurückziehen des Überbots ist unzulässig‘: `ausgeschlossen`. Das Auswechseln der Person nennt Abs 2 nicht: nach dem **Wortlaut** ‚nicht geregelt‘, nach der **Rechtsprechung** `ausgeschlossen` (OGH RS0002935).
    * @key p196/abs2 -/
def aenderungNach196 (s : Sicht5b) : Aenderung196 → Ausgang
  | .zurueckziehen => .ausgeschlossen
  | .auswechseln => match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .ausgeschlossen

/-- **§ 196 Abs 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p196/abs2 -/
def aenderung196 (a : Aenderung196) : Ausgang :=
  beide5b (aenderungNach196 .wortlaut a) (aenderungNach196 .rechtsprechung a)

/-! ## Entkräftung (§ 197) -/

/-- **§ 197 Satz 1 (je Sicht):** Ist der Ersteher vom Überbot zu verständigen? ‚Von dem höchsten Überbot, für das eine Sicherheit erlegt wurde‘ (Tatsache): nach dem **Wortlaut** `besteht`. Nach der **Rechtsprechung** entsteht die Pflicht ‚erst mit dem Vorliegen des wirksamen Überbots des letzten Überbieters‘ (OGH RS0122975; Tatsache: alle Überbote wirksam oder erledigt): vorher `ausgeschlossen`. Für andere Überbote sagt Satz 1 nichts.
    * @key p197/t1/satz1 -/
def verstaendigungNach197 (s : Sicht5b) (hoechstesMitSicherheit letztesWirksam : Bool) : Ausgang :=
  if !hoechstesMitSicherheit then .nichtGeregelt
  else match s with
    | .wortlaut => .besteht
    | .rechtsprechung => if letztesWirksam then .besteht else .ausgeschlossen

/-- **§ 197 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p197/t1/satz1 -/
def verstaendigung197 (hoechstesMitSicherheit letztesWirksam : Bool) : Ausgang :=
  beide5b (verstaendigungNach197 .wortlaut hoechstesMitSicherheit letztesWirksam)
    (verstaendigungNach197 .rechtsprechung hoechstesMitSicherheit letztesWirksam)

/-- **§ 197 Satz 2 (Fristende):** ‚innerhalb dreier Tage, nachdem ihm das letzte rechtzeitig eingelangte Überbot mitgeteilt wurde‘: der Tag der Mitteilung zählt nicht; Verschiebung wie `fristEnde196`.
    * @key p197/t1/satz2 -/
def entkraeftungEnde197 (k : Fristkalender) (mitteilung : KalenderTag) : Ende :=
  Saeumnis55a.fristEnde56 .verfahren k mitteilung 3

/-- Die Mitteilung des letzten Überbots an den Ersteher (Tatsachen). -/
structure Mitteilung197 where
  /-- Tag der Mitteilung. -/
  tag : KalenderTag
  /-- Ob dem Ersteher ausdrücklich mitgeteilt wurde, dass es das letzte (oder einzige) Überbot ist. -/
  alsLetztes : Bool
  deriving DecidableEq, Repr

/-- **§ 197 Satz 2 (je Sicht):** Entkräftet der Ersteher die angebrachten Überbote, wenn er am Tag sein Meistbot auf den Betrag (Cent) erhöht? Ein Betrag unter dem höchsten Überbot (Cent) entkräftet nicht (‚auf den Betrag des höchsten Überbots‘: ‚nicht geregelt‘). Sonst ‚kann … entkräften, dass er innerhalb dreier Tage‘ nach der Mitteilung erhöht (`entkraeftungEnde197`): `besteht`, offen `offen`, danach ‚nicht geregelt‘ (kein ‚nur‘). Nach der **Rechtsprechung** beginnt die Frist erst, wenn das Überbot ausdrücklich als letztes mitgeteilt wurde (OGH RS0122976); vorher ist die Erhöhung rechtzeitig. Ohne Mitteilung (`none`) läuft die Frist nicht: `besteht`. Erhöhung vor der Mitteilung ebenso.
    * @key p197/t1/satz2 -/
def entkraeftungNach197 (s : Sicht5b) (k : Fristkalender) (m : Option Mitteilung197) (erhoehung : KalenderTag)
    (betrag hoechstes : Nat) : Ausgang :=
  if betrag < hoechstes then .nichtGeregelt
  else match m with
    | none => .besteht
    | some mt =>
      if s = .rechtsprechung && !mt.alsLetztes then .besteht
      else folgeWenn ((entkraeftungEnde197 k mt.tag).rechtzeitig erhoehung.val.toTag)

/-- **§ 197 Satz 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p197/t1/satz2 -/
def entkraeftung197 (k : Fristkalender) (m : Option Mitteilung197) (erhoehung : KalenderTag) (betrag hoechstes : Nat) : Ausgang :=
  beide5b (entkraeftungNach197 .wortlaut k m erhoehung betrag hoechstes)
    (entkraeftungNach197 .rechtsprechung k m erhoehung betrag hoechstes)

/-- Wie der Ersteher die Erhöhung erklärt (§ 197 Satz 3). -/
inductive Form197 where
  /-- Mit Schriftsatz beim Exekutionsgericht. -/
  | schriftsatz
  /-- Zu Protokoll beim Exekutionsgericht. -/
  | protokoll
  /-- Auf andere Weise (etwa durch einen Antrag auf Gerichtsbeschluss). -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 197 Satz 3 erster Halbsatz:** Ist die Erklärung in dieser Form abzugeben (genügt sie)? ‚mittels Schriftsatz oder zu Protokoll‘: `besteht`; eine andere Form nennt Satz 3 nicht (die Erhöhung durch Gerichtsbeschluss verneint OGH RS0002259, Quelle).
    * @key p197/t1/satz3 -/
def form197 : Form197 → Ausgang
  | .schriftsatz => .besteht
  | .protokoll => .besteht
  | .andere => .nichtGeregelt

/-- **§ 197 Satz 3 zweiter Halbsatz:** Kann der Ersteher die Erklärung zurückziehen? ‚sobald der Schriftsatz beim Exekutionsgericht eingelangt oder das Protokoll geschlossen ist‘ (Tatsache): ‚nicht mehr‘ (`ausgeschlossen`); vorher sagt Satz 3 nichts.
    * @key p197/t1/satz3 -/
def zurueckziehen197 (eingelangtOderGeschlossen : Bool) : Ausgang :=
  if eingelangtOderGeschlossen then .ausgeschlossen else .nichtGeregelt

/-! ## Annahme des Überbots (§ 198) -/

/-- Ein Überbot im Verfahren nach § 198 (Tatsachen): der angebotene Preis (Cent), der Zeitpunkt des Einlangens (Zahl, früher ist kleiner) und ob es wirksam ist (§ 196 Abs 1 Satz 3, `wirksam196`). -/
structure Ueberbot198 where
  /-- Angebotener Preis. -/
  preis : Nat
  /-- Zeitpunkt des Einlangens. -/
  eingelangt : Nat
  /-- Wirksam (Sicherheit geleistet). -/
  wirksam : Bool
  deriving DecidableEq, Repr

/-- **§ 198 Abs 1 Satz 2 (Rang):** Geht das Überbot a dem Überbot b vor? Höherer Preis; ‚bei Gleichheit der Überbote gibt das Zuvorkommen den Ausschlag‘ (`GBG.Rangordnung.geht_vor` mit dem Zeitpunkt des Einlangens).
    * @key p198/abs1/satz2 -/
def vorrang198 (a b : Ueberbot198) : Bool :=
  decide (b.preis < a.preis) || (decide (a.preis = b.preis) && GBG.Rangordnung.geht_vor a.eingelangt b.eingelangt)

/-- **§ 198 Abs 1:** Ist der Überbieter mit dem Überbot u zuzulassen, wenn die anderen Überbote vorliegen? Hat der Ersteher das Meistbot nach § 197 erhöht (Tatsache), ‚sind sämtliche Überbote zurückzuweisen‘ (`ausgeschlossen`). Sonst unter den wirksamen Überboten der, ‚welcher den höchsten Preis angeboten hat‘, bei Gleichheit der frühere (`vorrang198`): `besteht`; geht ihm ein anderes wirksames vor, `ausgeschlossen` (nur einer ist zuzulassen). Gleicher Preis und gleicher Zeitpunkt: `offen`. Ein nicht wirksames Überbot lässt Satz 2 nicht zu (‚nicht geregelt‘; OGH RS0122977: nur das wirksame bedarf der Entkräftung).
    * @key p198/abs1/satz1
    * @key p198/abs1/satz2 -/
def zulassung198 (erhoeht : Bool) (u : Ueberbot198) (andere : List Ueberbot198) : Ausgang :=
  if erhoeht then .ausgeschlossen
  else if !u.wirksam then .nichtGeregelt
  else
    let wirksame := andere.filter (·.wirksam)
    if wirksame.any (fun b => vorrang198 b u) then .ausgeschlossen
    else if wirksame.all (fun b => vorrang198 u b) then .besteht
    else .offen

/-- **§ 198 Abs 1 Satz 1 mit § 196 Abs 1 Satz 2 (je Sicht):** Darf das Gericht den Überbieter am Tag zum Erlag der Sicherheit auffordern? Der **Wortlaut** nennt keinen Zeitpunkt (‚nicht geregelt‘). Nach der **Rechtsprechung** ist § 198 Abs 1 Satz 1 berichtigend so auszulegen, dass die Aufforderung ‚bereits nach Ablauf der für die Anbringung des Überbots offenstehenden Frist‘ zu erlassen ist (OGH RS0125881): nach dem Fristende `besteht`. Vor dem Fristende sagt der Rechtssatz nichts (er verbietet die frühere Aufforderung nicht, kein Umkehrschluss): `nichtGeregelt`.
    * @key p198/abs1/satz1 -/
def aufforderungNach198 (s : Sicht5b) (k : Fristkalender) (bekanntmachung tag : KalenderTag) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung =>
    match (fristEnde196 k bekanntmachung).rechtzeitig tag.val.toTag with
    | .ja => .nichtGeregelt
    | .offen => .offen
    | .nein => .besteht

/-- **§ 198 Abs 1 Satz 1 mit § 196 Abs 1 Satz 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p198/abs1/satz1 -/
def aufforderung198 (k : Fristkalender) (bekanntmachung tag : KalenderTag) : Ausgang :=
  beide5b (aufforderungNach198 .wortlaut k bekanntmachung tag) (aufforderungNach198 .rechtsprechung k bekanntmachung tag)

/-- Wer von der Entscheidung über das Überbot zu verständigen ist (§ 198 Abs 2 Satz 1). -/
inductive Beteiligter198 where
  /-- Der Ersteher. -/
  | ersteher
  /-- Ein Überbieter. -/
  | ueberbieter
  /-- Der betreibende Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Wer gegen die vorausgegangene Zuschlagserteilung Rekurs erhoben hat. -/
  | rekurrent
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 198 Abs 2 Satz 1:** Ist der Beteiligte von der Entscheidung zu verständigen, und kann er sie mit Rekurs anfechten? Die Genannten: `besteht` (Pflicht und Befugnis); andere nennt Satz 1 nicht.
    * @key p198/abs2/satz1 -/
def verstaendigung198 : Beteiligter198 → Ausgang
  | .sonstiger => .nichtGeregelt
  | _ => .besteht

/-- **§ 198 Abs 2 Satz 2:** Gilt der Rekurs gegen die Zuschlagserteilung als zurückgenommen? Wer ihn erhoben hat (Tatsache) und die Überbotsannahme nicht anficht (Tatsache): `besteht` (‚gilt als Zurücknahme‘; ohne Rücksicht auf eine Belehrung, OGH RS0002953); sonst sagt Satz 2 nichts.
    * @key p198/abs2/satz2 -/
def zuruecknahme198 (rekursGegenZuschlag angefochten : Bool) : Ausgang :=
  if rekursGegenZuschlag && !angefochten then .besteht else .nichtGeregelt

/-! ## Rechtsfolgen der Annahme (§ 199) -/

/-- Ein Schritt des Gerichts nach der rechtskräftigen Überbotsannahme (§ 199 Abs 1). -/
inductive Schritt199 where
  /-- Aufhebung des früheren Zuschlags. -/
  | aufhebung
  /-- Erteilung des Zuschlags an den Überbieter. -/
  | zuschlag
  /-- Öffentliche Bekanntmachung der Erteilung. -/
  | bekanntmachung
  /-- Anmerkung im Grundbuch. -/
  | anmerkung
  deriving DecidableEq, Repr

/-- **§ 199 Abs 1 Satz 1 und 2, Satz 4 erster Halbsatz:** Ist der Schritt zu setzen? ‚Mit Eintritt der Rechtskraft einer gerichtlichen Überbotsannahme‘ (Tatsache) verliert die frühere Versteigerung ihre Wirksamkeit; das Gericht hat von Amts wegen den früheren Zuschlag aufzuheben, dem Überbieter den Zuschlag zu erteilen und die Erteilung öffentlich bekannt zu machen: `besteht`; die Anmerkung ‚im Grundbuch‘ beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`). Vor der Rechtskraft sagt Abs 1 nichts. Die Wirkung der Anmerkung (wie § 72 GBG) ist nicht modelliert.
    * @key p199/abs1/satz1
    * @key p199/abs1/satz2
    * @key p199/abs1/satz4 -/
def schritt199 (g : Gegenstand97) (rechtskraeftig : Bool) : Schritt199 → Ausgang
  | .anmerkung => if rechtskraeftig then liegenschaft238 g .besteht else .nichtGeregelt
  | _ => if rechtskraeftig then .besteht else .nichtGeregelt

/-- Wem der Beschluss über den Zuschlag an den Überbieter zuzustellen ist (§ 199 Abs 1 Satz 3). -/
inductive Empfaenger199 where
  /-- Der Überbieter, dessen Überbot angenommen wurde. -/
  | ueberbieter
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Der betreibende Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Der frühere Ersteher. -/
  | fruehererErsteher
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 199 Abs 1 Satz 3:** Ist der Beschluss dem Empfänger in schriftlicher Ausfertigung zuzustellen (Inhalt nach § 183 Abs 2, `Zuschlag182.bezeichnung183`)? Die Genannten: `besteht`; andere nennt Satz 3 nicht.
    * @key p199/abs1/satz3 -/
def zustellung199 : Empfaenger199 → Ausgang
  | .sonstiger => .nichtGeregelt
  | _ => .besteht

/-- **§ 199 Abs 1 Satz 3 und 4:** Ist die Zustellung, Bekanntmachung oder Anmerkung am Tag innerhalb der Frist? ‚innerhalb acht Tagen nach Rechtskraft der Überbotsannahme‘, ‚binnen derselben Frist‘: wie die acht Tage des § 183 (`Zuschlag182.achtTage183`) ab dem Tag der Rechtskraft. Ein Tag vor der Rechtskraft: `none`.
    * @key p199/abs1/satz3
    * @key p199/abs1/satz4 -/
def achtTage199 (k : Fristkalender) (rechtskraft tag : KalenderTag) : Option Wertung :=
  Zuschlag182.achtTage183 k rechtskraft tag

/-- **§ 199 Abs 1 Satz 5:** Ist gegen den Beschluss, durch den der Zuschlag (an den Überbieter) erteilt wird, ein weiteres Überbot zulässig? ‚unzulässig‘: `ausgeschlossen`. Gegen einen Zuschlag im Versteigerungstermin sagt Satz 5 nichts (dort § 195).
    * @key p199/abs1/satz5 -/
def weiteresUeberbot199 (zuschlagAnUeberbieter : Bool) : Ausgang :=
  if zuschlagAnUeberbieter then .ausgeschlossen else .nichtGeregelt

/-- Von welchem Tag an der Überbieter als Ersteher gilt: ‚von dem Tag der Erteilung des Zuschlags an‘ (§ 199 Abs 2) kann den früheren Zuschlag im Versteigerungstermin oder den Zuschlag an den Überbieter nach Abs 1 Satz 2 meinen (Lesart, keine Voreinstellung). -/
inductive Lesart199 where
  /-- Der Zuschlag im Versteigerungstermin. -/
  | frueherer
  /-- Der Zuschlag an den Überbieter. -/
  | neuer
  deriving DecidableEq, Repr

/-- **§ 199 Abs 2 (je Lesart):** Gilt der Überbieter am Tag als Ersteher (mit den Pflichten und dem Anspruch auf die Nutzungen eines Erstehers)? ‚von dem Tag der Erteilung des Zuschlags an‘: ab diesem Tag `besteht`, vorher sagt Abs 2 nichts. Der neue Zuschlag vor dem früheren: unmöglich, `none`.
    * @key p199/abs2 -/
def ersteherNach199 (l : Lesart199) (frueherer neuer tag : KalenderTag) : Option Ausgang :=
  if neuer.val.toTag < frueherer.val.toTag then none
  else
    let ab := match l with
      | .frueherer => frueherer
      | .neuer => neuer
    some (if ab.val.toTag ≤ tag.val.toTag then .besteht else .nichtGeregelt)

/-- **§ 199 Abs 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort.
    * @key p199/abs2 -/
def ersteher199 (frueherer neuer tag : KalenderTag) : Option Ausgang :=
  match ersteherNach199 .frueherer frueherer neuer tag, ersteherNach199 .neuer frueherer neuer tag with
  | some x, some y => some (beide5b x y)
  | _, _ => none

/-- Was nach § 199 Abs 3 zurückzustellen sein könnte. -/
inductive Rueckstellung199 where
  /-- Das in gerichtlicher Verwahrung befindliche Vadium des früheren Erstehers samt Zinsen. -/
  | vadium
  /-- Der vom früheren Ersteher schon erlegte Betrag des Meistbots samt Zinsen. -/
  | meistbot
  /-- Gelder und Sparurkunden eines nicht zugelassenen Überbieters. -/
  | nichtZugelassen
  /-- Die Sicherheit des zugelassenen Überbieters. -/
  | zugelassen
  deriving DecidableEq, Repr

/-- **§ 199 Abs 3 erster Halbsatz:** Ist der Gegenstand zurückzustellen? Vadium und erlegtes Meistbot des früheren Erstehers samt Zinsen und die Sicherheiten der nicht zugelassenen Überbieter: `besteht`; zur Sicherheit des zugelassenen Überbieters sagt Abs 3 nichts.
    * @key p199/abs3 -/
def rueckstellung199 : Rueckstellung199 → Ausgang
  | .zugelassen => .nichtGeregelt
  | _ => .besteht

/-- **§ 199 Abs 3 zweiter Halbsatz:** Hat das Gericht bei der als Vadium dienenden Hypothekarforderung des früheren Erstehers die Maßnahme zu treffen? ‚nach § 188 Abs. 1 vorzugehen‘: wie nach der rechtskräftigen Versagung des Zuschlags (`Verwaltung188.sicherheit188` mit rechtskräftig versagt); `none` wie dort.
    * @key p199/abs3 -/
def hypothek199 (g : Gegenstand97) (v : Vadium180) (m : Massnahme188) : Option Ausgang :=
  Verwaltung188.sicherheit188 true g v m

/-- **§ 199 Abs 4 Satz 1:** Findet die nach § 190 bewilligte einstweilige Verwaltung zugunsten des Überbieters statt? Ist sie bewilligt (Tatsache): ‚von Erteilung des Zuschlages an‘ `besteht`; sonst sagt Satz 1 nichts.
    * @key p199/abs4/satz1 -/
def verwaltung199 (bewilligt : Bool) : Ausgang :=
  if bewilligt then .besteht else .nichtGeregelt

/-- **§ 199 Abs 4 Satz 2:** Hat das Exekutionsgericht von Amts wegen eine einstweilige Verwaltung (§§ 191 ff) anzuordnen? ‚War die Liegenschaft schon dem Ersteher übergeben‘ (Tatsache): `besteht`, beim Anteil, beim Superädifikat und beim Baurecht über § 238; sonst sagt Satz 2 nichts.
    * @key p199/abs4/satz2 -/
def anordnung199 (g : Gegenstand97) (uebergeben : Bool) : Ausgang :=
  if uebergeben then liegenschaft238 g .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- **§ 195 Abs 1, Grenze und Sichten:** Schätzwert 400 000 Euro: Meistbot 299 999,99 Euro unter drei Vierteln (Überbot zulässig), genau 300 000 Euro nicht mehr (nach dem Wortlaut nicht geregelt, nach der Rechtsprechung ausgeschlossen, zusammen `offen`). -/
theorem zulaessig195_grenze :
    zulaessig195 29999999 40000000 = .besteht ∧
    zulaessigNach195 .wortlaut 30000000 40000000 = .nichtGeregelt ∧
    zulaessigNach195 .rechtsprechung 30000000 40000000 = .ausgeschlossen ∧
    zulaessig195 30000000 40000000 = .offen := by decide

/-- **§ 195 Abs 1 und § 183 Abs 3 Satz 3 (für alle Eingaben):** Das Überbot ist nach `zulaessig195` genau dann zulässig, wenn nach `Zuschlag182.schritt183` (mit derselben Schwelle `Zuschlag182.unterDreiViertel195` aus Meistbot und Schätzwert) die Frist und der Mindestbetrag bekannt zu machen sind. -/
theorem zulaessig195_wie_183 (g : Gegenstand97) (m sw : Nat) :
    zulaessig195 m sw = .besteht ↔ Zuschlag182.schritt183 g true m sw .ueberbot = .besteht := by
  unfold zulaessig195 zulaessigNach195 Zuschlag182.schritt183
  cases Zuschlag182.unterDreiViertel195 m sw <;> simp [beide5b]

/-- **§ 195 Abs 2 Satz 1 (für alle Eingaben):** Der Preis reicht genau dann, wenn er mindestens den Mindestbetrag `mindestpreis195` erreicht. -/
theorem reichtPreis195_gdw (m p : Nat) : reichtPreis195 m p = true ↔ mindestpreis195 m ≤ p := by
  unfold reichtPreis195 mindestpreis195
  simp only [decide_eq_true_eq]
  omega

/-- **§ 195 Abs 2 Satz 1, Grenze:** Meistbot 100 000 Euro: Mindestbetrag 125 000 Euro, 124 999,99 Euro reichen nicht; Meistbot 3 Cent: 3,75 Cent, aufgerundet 4 Cent. -/
theorem mindestpreis195_grenze :
    mindestpreis195 10000000 = 12500000 ∧ reichtPreis195 10000000 12500000 = true ∧
    reichtPreis195 10000000 12499999 = false ∧ mindestpreis195 3 = 4 ∧ reichtPreis195 3 3 = false := by decide

/-- **§ 195 Abs 2, Beispiele:** Ohne Hindernis, mit reichendem Preis und Erklärung zu berücksichtigen; mit offenem Hindernis `offen`; zu niedriger Preis oder ohne Erklärung: nicht geregelt. Grundverkehrsrecht nicht erfüllt: `ausgeschlossen`. -/
theorem beruecksichtigung195_beispiele :
    beruecksichtigung195 .nein 10000000 12500000 true = .besteht ∧
    beruecksichtigung195 .offen 10000000 12500000 true = .offen ∧
    beruecksichtigung195 .ja 10000000 12500000 true = .nichtGeregelt ∧
    beruecksichtigung195 .nein 10000000 12499999 true = .nichtGeregelt ∧
    beruecksichtigung195 .nein 10000000 12500000 false = .nichtGeregelt ∧
    grundverkehr195 true .nein = .ausgeschlossen ∧ grundverkehr195 true .ja = .nichtGeregelt ∧
    grundverkehr195 true .offen = .offen ∧ grundverkehr195 false .nein = .nichtGeregelt := by decide

/-- **§ 196 Abs 1 Satz 1, Fristende auf einem Feiertag:** Bekanntmachung am 24. 11. 2026: der 14. Tag ist der Feiertag 8. 12., verschoben auf den 9. 12.; Überbot am 8. und 9. 12. rechtzeitig; am 10. 12. nach dem Wortlaut nicht geregelt, nach der Rechtsprechung zurückzuweisen (zusammen `offen`). Vor der Bekanntmachung und ohne Bekanntmachung: nach der Rechtsprechung rechtzeitig, nach dem Wortlaut nicht geregelt. -/
theorem anbringung196_feiertag :
    anbringung196 kalender2026 (some (kt 2026 11 24)) (kt 2026 12 8) = .besteht ∧
    anbringung196 kalender2026 (some (kt 2026 11 24)) (kt 2026 12 9) = .besteht ∧
    anbringungNach196 .wortlaut kalender2026 (some (kt 2026 11 24)) (kt 2026 12 10) = .nichtGeregelt ∧
    anbringungNach196 .rechtsprechung kalender2026 (some (kt 2026 11 24)) (kt 2026 12 10) = .ausgeschlossen ∧
    anbringung196 kalender2026 (some (kt 2026 11 24)) (kt 2026 11 24) = .besteht ∧
    anbringungNach196 .wortlaut kalender2026 (some (kt 2026 11 24)) (kt 2026 11 23) = .nichtGeregelt ∧
    anbringungNach196 .rechtsprechung kalender2026 (some (kt 2026 11 24)) (kt 2026 11 23) = .besteht ∧
    anbringungNach196 .rechtsprechung kalender2026 none (kt 2026 11 23) = .besteht ∧
    anbringung196 kalender2026 none (kt 2026 11 23) = .offen := by
  decide +kernel

/-- **§§ 196 und 197, Ende an einem Werktag:** Bekanntmachung am 25. 11. (vierzehn Tage), Aufforderung am 2. 12. (sieben Tage) und Mitteilung am 6. 12. 2026 (drei Tage): alle drei Fristen enden am Mittwoch, 9. 12. Bindet die Längen der Fristen. -/
theorem fristen196_197_werktag :
    fristEnde196 kalender2026 (kt 2026 11 25) = .am (kt 2026 12 9).val.toTag ∧
    erlagEnde196 kalender2026 (kt 2026 12 2) = .am (kt 2026 12 9).val.toTag ∧
    entkraeftungEnde197 kalender2026 (kt 2026 12 6) = .am (kt 2026 12 9).val.toTag := by
  decide +kernel

/-- **§§ 196 und 197, Ende am Karfreitag:** Bekanntmachung am 20. 3., Aufforderung am 27. 3. oder Mitteilung am 31. 3. 2026: rechnerisches Ende am Karfreitag, 3. 4. 2026, als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. -/
theorem fristen196_197_karfreitag :
    fristEnde196 kalender2026 (kt 2026 3 20) = .am (kt 2026 4 7).val.toTag ∧
    erlagEnde196 kalender2026 (kt 2026 3 27) = .am (kt 2026 4 7).val.toTag ∧
    entkraeftungEnde197 kalender2026 (kt 2026 3 31) = .am (kt 2026 4 7).val.toTag := by
  decide +kernel

/-- **§ 196 Abs 1 Satz 2, Grenze:** Welche Sicherheit reicht? Preis 125 000 Euro: Bargeld oder Sparurkunden über 31 250 Euro reichen, über 31 249,99 Euro nicht. Eine Bankgarantie über 31 250 Euro ohne Bedingungen reicht (OGH RS0107697), mit Bedingungen oder wenn das offen ist: `offen`; unter dem Viertel nicht. Eine andere Sicherheit nennt Satz 2 nicht, ohne sie auszuschließen: `offen`. -/
theorem tauglich196_grenze :
    tauglich196 12500000 (.bargeld 3125000) = .ja ∧ tauglich196 12500000 (.sparurkunde 3125000) = .ja ∧
    tauglich196 12500000 (.bargeld 3124999) = .nein ∧ tauglich196 12500000 (.sparurkunde 3124999) = .nein ∧
    tauglich196 12500000 (.andere 12500000) = .offen ∧
    tauglich196 12500000 (.bankgarantie 3125000 .ja) = .ja ∧
    tauglich196 12500000 (.bankgarantie 3124999 .ja) = .nein ∧
    tauglich196 12500000 (.bankgarantie 3125000 .nein) = .offen ∧
    tauglich196 12500000 (.bankgarantie 3125000 .offen) = .offen ∧
    tauglich196 12500000 (.bankgarantie 3124999 .offen) = .nein := by decide

/-- **§ 196 Abs 1 Satz 2 und 3, Fristende auf einem Feiertag:** Aufforderung am 1. 12. 2026: der 7. Tag ist der Feiertag 8. 12., verschoben auf den 9. 12. Wird das Überbot wirksam? Erlag reichenden Bargelds am 8. oder 9. 12.: wirksam; am 10. 12. oder zu wenig oder kein Erlag: nicht geregelt. Eine reichende Bankgarantie ohne Bedingungen (OGH RS0107697) am 8. 12.: wirksam; ist offen, ob sie Bedingungen enthält, oder eine andere Sicherheit: `offen`. -/
theorem wirksam196_feiertag :
    wirksam196 kalender2026 12500000 (kt 2026 12 1) (some ⟨kt 2026 12 8, .bargeld 3125000⟩) = .besteht ∧
    wirksam196 kalender2026 12500000 (kt 2026 12 1) (some ⟨kt 2026 12 9, .bargeld 3125000⟩) = .besteht ∧
    wirksam196 kalender2026 12500000 (kt 2026 12 1) (some ⟨kt 2026 12 10, .bargeld 3125000⟩) = .nichtGeregelt ∧
    wirksam196 kalender2026 12500000 (kt 2026 12 1) (some ⟨kt 2026 12 8, .bargeld 3124999⟩) = .nichtGeregelt ∧
    wirksam196 kalender2026 12500000 (kt 2026 12 1) none = .nichtGeregelt ∧
    wirksam196 kalender2026 12500000 (kt 2026 12 1) (some ⟨kt 2026 12 8, .bankgarantie 3125000 .ja⟩) = .besteht ∧
    wirksam196 kalender2026 12500000 (kt 2026 12 1) (some ⟨kt 2026 12 8, .bankgarantie 3125000 .offen⟩) = .offen ∧
    wirksam196 kalender2026 12500000 (kt 2026 12 1) (some ⟨kt 2026 12 8, .andere 12500000⟩) = .offen ∧
    nachweis196 true = .besteht ∧ nachweis196 false = .nichtGeregelt := by
  decide +kernel

/-- **§ 196 Abs 1 Satz 5 und § 180 Abs 1 Satz 2 (für alle Eingaben):** Der Rahmen der Ordnungsstrafe ist derselbe wie in § 180: Ein Betrag ist hier genau dann `ausgeschlossen` (über 10 000 Euro) oder unmöglich (null), wenn er es nach `Termin177.strafrahmen180` ist. -/
theorem strafe196_wie_180 (e v : Wertung) (b : Nat) :
    (strafe196 e v b = none ↔ strafrahmen180 b = none) ∧
    (strafe196 e v b = some .ausgeschlossen ↔ strafrahmen180 b = some .ausgeschlossen) := by
  unfold strafe196
  cases h : strafrahmen180 b with
  | none => simp
  | some a => cases a <;> cases e <;> cases v <;> simp [folgeWenn, Wertung.oder, Wertung.nicht]

/-- **§ 196 Abs 1 Satz 5, Grenze:** Sicherheit nicht erlegt: Strafe bis 10 000 Euro Pflicht, 10 000,01 Euro `ausgeschlossen`; erlegt, aber Verbesserungsauftrag nicht befolgt: Pflicht; erlegt und verbessert: nicht geregelt; offen: `offen`; null Cent `none`. -/
theorem strafe196_grenze :
    strafe196 .nein .ja 1000000 = some .besteht ∧ strafe196 .nein .ja 1000001 = some .ausgeschlossen ∧
    strafe196 .ja .nein 500000 = some .besteht ∧ strafe196 .ja .ja 500000 = some .nichtGeregelt ∧
    strafe196 .offen .ja 500000 = some .offen ∧ strafe196 .nein .ja 0 = none := by decide

/-- **§ 196 Abs 1 Satz 6 und Abs 2, Beispiele:** Ein unbestimmtes Überbot ist zurückzuweisen, ein Verbesserungsauftrag ausgeschlossen; beim bestimmten sagt Satz 6 nichts. Zurückziehen ist unzulässig, Auswechseln nach der Rechtsprechung auch (`offen`). -/
theorem unbestimmt196_beispiele :
    unbestimmt196 .ja .zurueckweisung = .besteht ∧ unbestimmt196 .ja .verbesserungsauftrag = .ausgeschlossen ∧
    unbestimmt196 .nein .zurueckweisung = .nichtGeregelt ∧ unbestimmt196 .nein .verbesserungsauftrag = .nichtGeregelt ∧
    unbestimmt196 .offen .zurueckweisung = .offen ∧
    aenderung196 .zurueckziehen = .ausgeschlossen ∧ aenderung196 .auswechseln = .offen ∧
    aenderungNach196 .rechtsprechung .auswechseln = .ausgeschlossen := by decide

/-- **§ 197 Satz 1, Beispiele:** Vom höchsten Überbot mit Sicherheit ist der Ersteher zu verständigen; liegt das wirksame letzte Überbot noch nicht vor, nach der Rechtsprechung noch nicht (`offen`); von anderen Überboten sagt Satz 1 nichts. -/
theorem verstaendigung197_beispiele :
    verstaendigung197 true true = .besteht ∧ verstaendigung197 true false = .offen ∧
    verstaendigungNach197 .rechtsprechung true false = .ausgeschlossen ∧ verstaendigung197 false true = .nichtGeregelt := by decide

/-- Musterfall der Mitteilung: am 5. 12. 2026, ausdrücklich als letztes Überbot oder nicht. -/
def mitteilungBsp197 (alsLetztes : Bool) : Mitteilung197 := ⟨kt 2026 12 5, alsLetztes⟩

/-- **§ 197 Satz 2, Fristende auf einem Feiertag:** Mitteilung am 5. 12. 2026: der dritte Tag ist der Feiertag 8. 12., verschoben auf den 9. 12. Erhöhung auf das höchste Überbot (125 000 Euro) am 8. oder 9. 12.: entkräftet; am 10. 12. nicht geregelt. Wurde das Überbot nicht ausdrücklich als letztes mitgeteilt, ist die Erhöhung am 10. 12. nach der Rechtsprechung noch rechtzeitig (`offen`). Erhöhung um einen Cent zu wenig: nicht geregelt. Ohne Mitteilung: entkräftet. -/
theorem entkraeftung197_feiertag :
    entkraeftung197 kalender2026 (some (mitteilungBsp197 true)) (kt 2026 12 8) 12500000 12500000 = .besteht ∧
    entkraeftung197 kalender2026 (some (mitteilungBsp197 true)) (kt 2026 12 9) 12500000 12500000 = .besteht ∧
    entkraeftung197 kalender2026 (some (mitteilungBsp197 true)) (kt 2026 12 10) 12500000 12500000 = .nichtGeregelt ∧
    entkraeftung197 kalender2026 (some (mitteilungBsp197 false)) (kt 2026 12 10) 12500000 12500000 = .offen ∧
    entkraeftungNach197 .rechtsprechung kalender2026 (some (mitteilungBsp197 false)) (kt 2026 12 10) 12500000 12500000 = .besteht ∧
    entkraeftung197 kalender2026 (some (mitteilungBsp197 true)) (kt 2026 12 8) 12499999 12500000 = .nichtGeregelt ∧
    entkraeftung197 kalender2026 none (kt 2026 12 10) 12500000 12500000 = .besteht := by
  decide +kernel

/-- **§ 197 Satz 3, Beispiele:** Schriftsatz und Protokoll genügen, eine andere Form nennt Satz 3 nicht; nach dem Einlangen kein Zurückziehen. -/
theorem form197_beispiele :
    form197 .schriftsatz = .besteht ∧ form197 .protokoll = .besteht ∧ form197 .andere = .nichtGeregelt ∧
    zurueckziehen197 true = .ausgeschlossen ∧ zurueckziehen197 false = .nichtGeregelt := by decide

/-- **§ 198 Abs 1 Satz 2 (für alle Überbote):** Der Vorrang ist asymmetrisch: Geht a dem b vor, geht b nicht dem a vor. Es ist also höchstens einer zuzulassen. -/
theorem vorrang198_asymm (a b : Ueberbot198) (h : vorrang198 a b = true) : vorrang198 b a = false := by
  unfold vorrang198 GBG.Rangordnung.geht_vor at *
  simp only [Bool.or_eq_true, decide_eq_true_eq, Bool.and_eq_true] at h
  simp only [Bool.or_eq_false_iff, decide_eq_false_iff_not, Bool.and_eq_false_imp, decide_eq_true_eq]
  omega

/-- **§ 198 Abs 1, Beispiele:** Überbote zu 130 000 Euro (eingelangt 2) und 125 000 Euro (eingelangt 1): das höhere ist zuzulassen, das niedrigere nicht. Gleicher Preis: das frühere; gleicher Preis und Zeitpunkt: `offen`. Ein nicht wirksames höheres Überbot zählt nicht. Hat der Ersteher erhöht: alle zurückzuweisen. -/
theorem zulassung198_beispiele :
    zulassung198 false ⟨13000000, 2, true⟩ [⟨12500000, 1, true⟩] = .besteht ∧
    zulassung198 false ⟨12500000, 1, true⟩ [⟨13000000, 2, true⟩] = .ausgeschlossen ∧
    zulassung198 false ⟨12500000, 1, true⟩ [⟨12500000, 2, true⟩] = .besteht ∧
    zulassung198 false ⟨12500000, 2, true⟩ [⟨12500000, 1, true⟩] = .ausgeschlossen ∧
    zulassung198 false ⟨12500000, 1, true⟩ [⟨12500000, 1, true⟩] = .offen ∧
    zulassung198 false ⟨12500000, 1, true⟩ [⟨13000000, 2, false⟩] = .besteht ∧
    zulassung198 false ⟨13000000, 2, false⟩ [] = .nichtGeregelt ∧
    zulassung198 true ⟨13000000, 2, true⟩ [] = .ausgeschlossen := by decide

/-- **§ 198 Abs 1 Satz 1 mit § 196 Abs 1 Satz 2, Beispiele:** Bekanntmachung am 24. 11. 2026, Anbringungsfrist bis 9. 12. (der 8. 12. ist Feiertag): Wann hat das Gericht zum Erlag aufzufordern? Nach der Rechtsprechung ab 10. 12.; zum 8. und 9. 12. sagt auch der Rechtssatz nichts (nicht geregelt, in beiden Sichten); der Wortlaut nennt keinen Zeitpunkt. -/
theorem aufforderung198_beispiele :
    aufforderungNach198 .rechtsprechung kalender2026 (kt 2026 11 24) (kt 2026 12 8) = .nichtGeregelt ∧
    aufforderung198 kalender2026 (kt 2026 11 24) (kt 2026 12 8) = .nichtGeregelt ∧
    aufforderungNach198 .rechtsprechung kalender2026 (kt 2026 11 24) (kt 2026 12 9) = .nichtGeregelt ∧
    aufforderungNach198 .rechtsprechung kalender2026 (kt 2026 11 24) (kt 2026 12 10) = .besteht ∧
    aufforderungNach198 .wortlaut kalender2026 (kt 2026 11 24) (kt 2026 12 10) = .nichtGeregelt ∧
    aufforderung198 kalender2026 (kt 2026 11 24) (kt 2026 12 10) = .offen := by
  decide +kernel

/-- **§ 198 Abs 2, Beispiele:** Ersteher und Rekurswerber sind zu verständigen, andere nicht genannt; wer gegen den Zuschlag Rekurs erhoben hat und die Annahme nicht anficht, hat den Rekurs zurückgenommen. -/
theorem verstaendigung198_beispiele :
    verstaendigung198 .ersteher = .besteht ∧ verstaendigung198 .rekurrent = .besteht ∧
    verstaendigung198 .sonstiger = .nichtGeregelt ∧
    zuruecknahme198 true false = .besteht ∧ zuruecknahme198 true true = .nichtGeregelt ∧
    zuruecknahme198 false false = .nichtGeregelt := by decide

/-- **§ 199 Abs 1 Satz 4 und § 183 Abs 3 Satz 1 (für alle Gegenstände):** Bekanntmachung und Anmerkung nach der rechtskräftigen Überbotsannahme sind beim Gegenstand genau so geboten wie nach der Erteilung des Zuschlags im Versteigerungstermin (`Zuschlag182.schritt183`). -/
theorem schritt199_wie_183 (g : Gegenstand97) (m sw : Nat) :
    schritt199 g true .anmerkung = Zuschlag182.schritt183 g true m sw .anmerkung ∧
    schritt199 g true .bekanntmachung = Zuschlag182.schritt183 g true m sw .bekanntmachung := by
  simp [schritt199, Zuschlag182.schritt183]

/-- **§ 199 Abs 1, Beispiele:** Nach der Rechtskraft Aufhebung, Zuschlag und Anmerkung (beim Anteil über § 238 `offen`); vorher nichts. Zustellung an den früheren Ersteher. Kein weiteres Überbot gegen den Zuschlag an den Überbieter. -/
theorem schritt199_beispiele :
    schritt199 .liegenschaft true .aufhebung = .besteht ∧ schritt199 .liegenschaft true .zuschlag = .besteht ∧
    schritt199 (.anteil false) true .anmerkung = .offen ∧ schritt199 .liegenschaft false .zuschlag = .nichtGeregelt ∧
    zustellung199 .fruehererErsteher = .besteht ∧ zustellung199 .ueberbieter = .besteht ∧
    zustellung199 .sonstiger = .nichtGeregelt ∧
    weiteresUeberbot199 true = .ausgeschlossen ∧ weiteresUeberbot199 false = .nichtGeregelt := by decide

/-- **§ 199 Abs 1 Satz 3, Fristende auf einem Feiertag:** Rechtskraft der Überbotsannahme am 30. 11. 2026: der achte Tag ist der Feiertag 8. 12., offen bis 9. 12.; Zustellung am 8. 12. rechtzeitig, am 9. 12. `offen`, am 10. 12. nicht; vor der Rechtskraft `none`. -/
theorem achtTage199_feiertag :
    achtTage199 kalender2026 (kt 2026 11 30) (kt 2026 12 8) = some .ja ∧
    achtTage199 kalender2026 (kt 2026 11 30) (kt 2026 12 9) = some .offen ∧
    achtTage199 kalender2026 (kt 2026 11 30) (kt 2026 12 10) = some .nein ∧
    achtTage199 kalender2026 (kt 2026 11 30) (kt 2026 11 29) = none := by
  decide +kernel

/-- **§ 199 Abs 2, Lesarten:** Zuschlag im Termin am 1. 10. 2026, an den Überbieter am 1. 12.: am 15. 10. gilt er nach der einen Lesart schon als Ersteher, nach der anderen nicht (`offen`); ab 1. 12. nach beiden; am 30. 9. nach keiner. Beide am selben Tag: ab diesem Tag. Ein neuer Zuschlag vor dem früheren: `none`. -/
theorem ersteher199_lesarten :
    ersteher199 (kt 2026 10 1) (kt 2026 12 1) (kt 2026 10 15) = some .offen ∧
    ersteher199 (kt 2026 10 1) (kt 2026 12 1) (kt 2026 12 1) = some .besteht ∧
    ersteher199 (kt 2026 10 1) (kt 2026 12 1) (kt 2026 9 30) = some .nichtGeregelt ∧
    ersteher199 (kt 2026 10 1) (kt 2026 10 1) (kt 2026 10 1) = some .besteht ∧
    ersteher199 (kt 2026 12 1) (kt 2026 10 1) (kt 2026 12 5) = none := by
  decide +kernel

/-- **§ 199 Abs 3, Beispiele:** Vadium, Meistbot und Sicherheiten nicht zugelassener Überbieter zurückzustellen, die des zugelassenen nicht genannt. Hypothekarforderung als Vadium (Schätzwert 200 000 Euro, 5 000 Euro erlassen, 15 000 Euro erlegt): Verbot aufheben und Anmerkung löschen wie nach § 188 Abs 1; mehr erlassen als das Vadium: `none`. -/
theorem rueckstellung199_beispiele :
    rueckstellung199 .vadium = .besteht ∧ rueckstellung199 .meistbot = .besteht ∧
    rueckstellung199 .nichtZugelassen = .besteht ∧ rueckstellung199 .zugelassen = .nichtGeregelt ∧
    hypothek199 .liegenschaft (Verwaltung188.vadium188 500000 1500000) .aufhebungVerbot = some .besteht ∧
    hypothek199 .liegenschaft (Verwaltung188.vadium188 500000 1500000) .loeschungAnmerkung = some .besteht ∧
    hypothek199 .liegenschaft (Verwaltung188.vadium188 0 2000000) .aufhebungVerbot = some .nichtGeregelt ∧
    hypothek199 .liegenschaft (Verwaltung188.vadium188 2000001 0) .rueckgabe = none := by decide

/-- **§ 199 Abs 4 und § 190 (für alle Antragsteller):** Ist die Liegenschaft schon dem Ersteher übergeben, kann niemand mehr die einstweilige Verwaltung nach § 190 beantragen (`Verwaltung188.antrag190`: `ausgeschlossen`); nach der Annahme des Überbots hat das Gericht sie dann von Amts wegen anzuordnen. -/
theorem anordnung199_wie_190 (a : Antragsteller190) :
    Verwaltung188.antrag190 .liegenschaft .erteilt true a = some .ausgeschlossen ∧ anordnung199 .liegenschaft true = .besteht := by
  cases a <;> first | decide | (rename_i b; cases b <;> decide)

/-- **§ 199 Abs 4 Satz 1 und § 192 Satz 1, Beispiel:** Die nach § 190 bewilligte Verwaltung findet zugunsten des Überbieters statt; § 192 lässt sie nach dem Wegfall des Zuschlags durch Überbot bis zur Übergabe an den neuen Ersteher fortdauern. Beim Superädifikat ordnet das Gericht die Verwaltung nach Übergabe über § 238 an (`offen`), ohne Übergabe nennt Abs 4 Satz 2 nichts. -/
theorem verwaltung199_wie_192 :
    verwaltung199 true = .besteht ∧ Verwaltung188.fortdauer192 (some .ueberbot) false = .besteht ∧
    verwaltung199 false = .nichtGeregelt ∧ anordnung199 .superaedifikat true = .offen ∧
    anordnung199 .liegenschaft false = .nichtGeregelt := by decide


end AustrianLawLean.EO.Ueberbot195
