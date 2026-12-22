import AustrianLawLean.EO.Anfechtungsfrist444
import AustrianLawLean.EO.Rechtshandlung438
import AustrianLawLean.EO.Verteilung209
import AustrianLawLean.GBG.Rangordnung
import AustrianLawLean.ABGB.VerjaehrungHemmung

/-!
# Anfechtungsbefugnis, Anfechtungsklage und Anmerkung (§§ 443, 445, 446, 453 EO)

Das Modul rechnet, wer in welcher Form anfechten kann (§ 443, § 445 für Einrede und Verteilungsverfahren), was die Anfechtungsklage
enthalten muss und wann sie die Frist des § 444-Bausteins wahrt (§ 446), und die Anmerkung der Klage im Grundbuch samt ihrer Wirkung
(§ 453).

**Annahme (Übergangsrecht, § 502 Abs 8 EO, `NOR40237142`):** Die angefochtene Rechtshandlung liegt nach dem 30. Juni 2021; nur dann gelten die
§§ 443, 445, 446 und 453. Keine Funktion dieses Moduls prüft das, auch `klageWahrt446` nicht (den Tag der Handlung prüft
`Anfechtungsgruende439.anfechtbar439`). Für frühere Handlungen gilt weiter die AnfO (nicht modelliert).

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 443 (`NOR40233973`), § 445
(`NOR40233975`), § 446 (`NOR40233976`), § 453 (`NOR40233983`).

Verweisziel § 61 GBG (RIS `10001941`, `NOR12025576`; Abs 1: die Streitanmerkung kann beim Prozessgericht und beim
Grundbuchsgericht begehrt werden; nicht modelliert). Zur Verbesserung fristgebundener Schriftsätze § 84 Abs 3 und § 85 Abs 2 ZPO (RIS
`10001699`, `NOR40243645`, `NOR40243646`, in `ZPO.SchriftsatzVerbesserung`).

Zitate:
* **§ 443 EO:**
  * § 443 Abs 1: „Zur Anfechtung ist jeder Gläubiger, dessen Forderung vollstreckbar ist, ohne Rücksicht auf die Zeit ihrer Entstehung befugt, sofern die Exekution in das Vermögen des Schuldners nicht zu einer vollständigen Befriedigung des Gläubigers geführt hat oder anzunehmen ist, dass sie zu einer solchen nicht führen würde.“
  * § 443 Abs 2: „Die Anfechtung kann durch Klage oder Einrede geltend gemacht werden.“
* **§ 445 EO:**
  * § 445 Satz 1: „Die Anfechtung kann mittels Einrede ausgeübt werden, bevor die Forderung des Gläubigers vollstreckbar geworden ist.“
  * § 445 Satz 2: „Ebenso kann die Anfechtung im Verfahren zur Verteilung eines im Wege der Zwangsvollstreckung erzielten Erlöses auch stattfinden, bevor die Forderung des anfechtenden Gläubigers vollstreckbar geworden ist.“
* **§ 446 EO:**
  * § 446: „In der Klage ist anzugeben, in welchem Umfang und in welcher Weise der Beklagte zum Zweck der Befriedigung des Gläubigers etwas leisten oder dulden soll.“
* **§ 453 EO:**
  * § 453 Abs 1: „Wird die Anfechtung mit Klage geltend gemacht, so kann der Anfechtungsberechtigte beim Prozessgericht die Anmerkung der Klage im jeweiligen Grundbuch beantragen.“
  * § 453 Abs 2: „Diese Anmerkung bewirkt, dass das Urteil über die Anfechtungsklage auch gegen Personen wirkt, die nach der Anmerkung bücherliche Rechte erworben haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz: ‚EO §443‘ (2 Treffer), ‚EO §445‘ (0), ‚EO §446‘ (3), ‚EO §453‘ (0). Zur früheren
Anfechtungsordnung: ‚AnfO §8‘ (43 Treffer, die ersten zehn gelesen), ‚AnfO §10‘ (5, alle), ‚AnfO §12‘ (19, die ersten zehn), ‚AnfO §20‘
(18, die ersten zehn). VwGH und VfGH: nicht abgefragt. § 443 entspricht dem § 8 AnfO (`NOR12023214`; nur die Wortstellung weicht
ab), § 445 dem § 10 AnfO (`NOR12023216`), § 446 dem § 12 AnfO (`NOR12023218`, dort beginnend mit ‚Findet eine Anfechtung mittels Klage
statt‘). § 453 weicht von § 20 AnfO (`NOR12023226`) ab: Dort hieß es ‚bei den bücherlichen Einlagen … , bei denen die Durchführung des
Anfechtungsanspruches Eintragungen erfordert‘, heute nur ‚im jeweiligen Grundbuch‘ (beide Lesarten in `anmerkung453`).

* OGH **RS0050303** (`ECLI:AT:OGH0002:1976:RS0050303`, 4Ob516/76; 4Ob538/77 (4Ob539/77); 1Ob627/95; 7Ob284/00s und weitere; 2017-10-25): »1.) Der Gläubiger ist nicht genötigt, voraussichtlich aussichtslose Exekutionen zu führen, nur um die Voraussetzung für die Anfechtbarkeit nachzuweisen. 2.) Für die Anfechtung genügt es, wenn der Gläubiger durch sie wenigstens teilweise eine Befriedigung seiner Forderung erreichen kann (SZ 35/35, SZ 32/56 ua).« Einordnung: früherer § 8 AnfO; keine aussichtslose Exekution nötig (`befugnis443` mit der Wertung zur Aussicht), teilweise Befriedigung genügt (Befriedigungstauglichkeit bei § 438, nicht hier).
* OGH **RS0050296** (`ECLI:AT:OGH0002:1962:RS0050296`, 5Ob30/62; 4Ob516/76; 4Ob538/77 (4Ob539/77); 2Ob599/84 und weitere; 2017-06-07): »Unter einem befriedigungstauglichen Vermögen kann nur ein der Exekution augenblicklich unterziehbares Vermögen verstanden werden. Der Gläubiger, der voraussichtlich nicht ganz durch Exekution befriedigt werden kann, braucht die Exekution nicht vorzunehmen, sondern kann anfechten.« Einordnung: früherer § 8 AnfO; in der Wertung zur Aussicht (befriedigungstauglich ist nur augenblicklich unterziehbares Vermögen).
* OGH **RS0086611** (`ECLI:AT:OGH0002:1995:RS0086611`, 1Ob627/95; 7Ob284/00s; 3Ob207/12f; 3Ob73/17g; 3Ob174/17k; 2017-10-25): »Die Behauptungslast und Beweislast dafür, daß die Exekution in das Vermögen des Schuldners nicht zur vollständigen Befriedigung des Gläubigers geführt hat oder anzunehmen ist, daß eine - erst einzuleitende - Exekution zu einer solchen nicht führen würde, trifft den Anfechtungskläger. Der Beweis einer Befriedigungsverletzung ist schon dann als erbracht anzusehen, wenn die Aussichtslosigkeit der anstehenden Exekutionsführung wahrscheinlich ist.« Einordnung: früherer § 8 AnfO; die Befriedigungsverletzung ist Voraussetzung, die der Kläger behauptet und beweist; Wahrscheinlichkeit genügt (Wertung).
* OGH **RS0112663** (`ECLI:AT:OGH0002:1999:RS0112663`, 6Ob169/99t; 1999-11-11): »1. In die Prüfung der Erfolgsaussichten einer Exekutionsführung auf eine Liegenschaft nach § 8 AnfO ist nicht nur die Einbringlichkeit der vollstreckbaren Forderung sondern auch die Einbringlichkeit noch nicht titulierter Forderungen einzubeziehen, die auf der Liegenschaft hypothekarisch sichergestellt sind. 2. Ein Geschenkgeber, der sich im Schenkungsvertrag ein Veräußerungsverbot und Belastungsverbot auf der verschenkten Liegenschaft einräumen ließ, ist im Anfechtungsprozeß als Rechtsnehmer des Anfechtungsgegners passiv klagslegitimiert.« Einordnung: zu früheren §§ 8 und 11 AnfO; Punkt 1 in der Wertung zur Aussicht (auch nicht titulierte, hypothekarisch sichergestellte Forderungen), Punkt 2 betrifft den Gegner (Teil der Anfechtbarkeit, nicht hier).
* OGH **RS0003345** (`ECLI:AT:OGH0002:1975:RS0003345`, 3Ob82/74; 3Ob45/88; 1988-05-18): »Der Ersteher ist nicht zur Geltendmachung eines Anfechtungsanspruches berechtigt, da die Anfechtungsbefugnis, wie sich aus § 8 AnfO ergibt, nur zugunsten von Geldforderungen besteht.« Einordnung: früherer § 8 und § 10 AnfO; nur Geldforderungen (`Glaeubiger443`).
* OGH **RS0050438** (`ECLI:AT:OGH0002:1928:RS0050438`, 2Ob786/28; 1Ob756/82; 17Ob19/25f; 2026-02-25): »Anfechtbarkeit zugunsten von Forderungen mit Exekutionstiteln für künftige Leistungen.« Einordnung: § 443; Exekutionstitel für künftige Leistungen: in der Tatsache ‚vollstreckbar‘.
* OGH **RS0050578** (`ECLI:AT:OGH0002:1979:RS0050578`, 7Ob765/79; 8Ob523/87; 1Ob671/87; 7Ob721/89 und weitere; 2026-02-25): »Die Befriedigungsuntauglichkeit ist vom Anfechtungsgegner zu beweisen.« Einordnung: früherer §§ 1 und 8 AnfO; Beweislast zur Befriedigungstauglichkeit, gerechnet bei § 438.
* OGH **RS0050288** (`ECLI:AT:OGH0002:1990:RS0050288`, 1Ob694/89; 2Ob547/94; 1Ob627/95; 7Ob503/96 (7Ob504/96 und weitere; 2025-05-27): »Dem Anfechtungsgegner stehen im Anfechtungsprozess auch die Einwendungen zu, die der Schuldner nicht mehr erheben könnte, so, dass die vollstreckbare Forderung schon im Zeitpunkt der Schaffung des Exekutionstitels nicht zu Recht bestand (ausdrückliche Ablehnung von JBl 1956,647).« Einordnung: früherer § 8 AnfO; Einwendungen gegen den Bestand, siehe Spannung.
* OGH **RS0050572** (`ECLI:AT:OGH0002:1956:RS0050572`, 2Ob411/56; 2Ob151/58; 3Ob1/10h; 2010-05-26): »Dem Beklagten als Anfechtungsgegner stehen zwar alle Einwendungen zu, die auch die Schuldnerin gegen den Exekutionstitel hätte und er könnte auch unter dem Gesichtspunkte der exceptio doli im Anfechtungsprozesse gegen die Gläubigerin die Einwendung der zwischen Schuldner und Gläubiger zwecks seiner Schädigung unternommenen Kollusion erheben. Der Anfechtungsgegner ist jedoch nicht berechtigt, den Bestand der Forderung des Gläubigers gegen den Schuldner zu bestreiten.« Einordnung: früherer §§ 1 und 12 AnfO; Einwendungen gegen den Bestand, siehe Spannung.
* OGH **RS0050702** (`ECLI:AT:OGH0002:1954:RS0050702`, 1Ob37/54; 7Ob8/70; 1Ob515/82; 1Ob756/82 und weitere; 2016-04-27): »Die Anfechtung kann sich auch auf Rechtshandlungen beziehen, die noch vor dem Entstehen der Forderung des Anfechtenden gesetzt wurden, denn nach § 3 erster Satz und § 8 Abs 1 AnfO ist nur maßgebend, ob die anfechtbare Verfügung in den letzten zwei Jahren vor der Anfechtung vorgenommen wurde. Ob innerhalb dieser Zeit die Forderung des Anfechtenden erst begründet wurde, ist ohne Belang. Die durch solche Rechtshandlungen hervorgerufenen Schädigungen der Gläubiger sollen nach der Absicht des Gesetzgebers jedenfalls verhindert und auf die Weise behoben werden, dass die anfechtbare Verfügung dem Gläubiger gegenüber unwirksam ist. Dies gilt nur für die Absichtsanfechtung, sondern auch für die Anfechtung unentgeltlicher Verfügungen.« Einordnung: früherer §§ 2, 3 und 8 AnfO; Zeit der Entstehung der Forderung ohne Belang: deshalb keine Eingabe.
* OGH **RS0033190** (`ECLI:AT:OGH0002:1954:RS0033190`, 3Ob824/54; 3Ob76/68; 7Ob765/79; 8Ob29/18z; 2018-04-27): »Daß der Gläubiger gemäß §1409 ABGB gegen den Übernehmer Klage und Exekution führen kann, hindert nicht das Entstehen seines Anfechtungsanspruches.« Einordnung: früherer § 8 AnfO; § 1409 ABGB hindert den Anfechtungsanspruch nicht; nicht modelliert.
* OGH **RS0005025** (`ECLI:AT:OGH0002:1939:RS0005025`, 3Ob28/39; 3Ob876/30; 5Ob70/73; 5Ob182/73 und weitere; 2005-05-19): »Die Sicherung eines Anfechtungsanspruches erfolgt, abgesehen vom Fall des § 20 AnfO, nach den Bestimmungen der Exekutionsordnung. Der Nachweis der Vollstreckbarkeit der Forderung ist zur Bewilligung einer einstweiligen Verfügung zur Sicherung des Anfechtungsanspruches nicht erforderlich.« Einordnung: früherer §§ 8 und 20 AnfO; Sicherung durch einstweilige Verfügung; nicht modelliert.
* OGH **RS0003315** (`ECLI:AT:OGH0002:1926:RS0003315`, 1Ob583/26; 1Ob144/73; 3Ob82/74; 3Ob145/99s; 3Ob14/17f; 2017-03-29): »Ausübung des Anfechtungsrechtes durch Erhebung des Widerspruches bei der Meistbotsverteilung. Frist zur Einbringung der Anfechtungsklage.« Einordnung: früherer § 10 AnfO; Widerspruch bei der Meistbotsverteilung als Ausübung (`Geltendmachung443`).
* OGH **RS0003338** (`ECLI:AT:OGH0002:1975:RS0003338`, 3Ob82/74; 3Ob14/17f; 2017-03-29): »Ist der eine Anfechtung geltend machende Widerspruchswerber auf den Rechtsweg zu verweisen, so ist gleichviel die Anfechtung bereits mit der Erhebung des Widerspruches geltend gemacht, wenn der Widerspruch in die Anfechtungsfrist gefallen« Einordnung: früherer § 10 AnfO; der Widerspruch macht die Anfechtung geltend, auch bei Verweisung auf den Rechtsweg (`tagDerGeltendmachung443`).
* OGH **RS0003117** (`ECLI:AT:OGH0002:1975:RS0003117`, 3Ob82/74; 3Ob14/17f; 2017-03-29): »Die Form der Geltendmachung der Anfechtung gemäß § 10 AnfO im Meistbotsverteilungsverfahren richtet sich nach den Regeln des Exekutionsrechtes. Die Anfechtung ist daher mittels Widerspruches bei der Verteilungstagsatzung geltend zu machen.« Einordnung: früherer § 10 AnfO; im Verteilungsverfahren mittels Widerspruchs (`Geltendmachung443`); `Verteilung209.widerspruch213` führt ihn als ‚anderes‘ (`anfechtungswiderspruch_nicht_213`).
* OGH **RS0125591** (`ECLI:AT:OGH0002:2009:RS0125591`, 5Ob153/09z; 2009-11-24): »Dass Einverleibungen und Vormerkungen über unbewegliche Sachen nur dann nach Eröffnung des Ausgleichsverfahrens bewilligt und vollzogen werden können, wenn sich der Rang der Eintragung nach einem vor der Eröffnung des Verfahrens liegenden Tag richtet, gilt nicht nur für die in § 10 Abs 1 AO erwähnten richterlichen Absonderungsrechte, sondern auch für vertraglich begründete.« Einordnung: früherer §§ 8, 10 und 13 AnfO; Eintragungen nach Eröffnung des Ausgleichsverfahrens; nicht modelliert.
* OGH **RS0050318** (`ECLI:AT:OGH0002:1973:RS0050318`, 1Ob144/73; 3Ob558/76; 3Ob584/84; 8Ob636/85 und weitere; 2026-02-25): »Ein Begehren, zwischen dem Anfechtungsgegner und dem Schuldner gesetzte Rechtshandlungen dem Kläger gegenüber als unwirksam zu erklären, ist verfehlt (JBl 1954,464). § 12 AnfO lässt keinen Raum für eine bloße Feststellungsklage; eine Klage; die nur den Ausspruch der Unwirksamkeit einer Rechtshandlung des Anfechtungsgegners begehrt, ist unzulässig und nicht geeignet, die im Gesetz vorgesehene Anfechtungsfrist zu wahren. Für die Geltendmachung der Anfechtung durch Klage, deren Inhaltserfordernisse § 12 AnfO umschreibt, ist bloß die Leistungsklage zulässig (vgl Bartsch - Pollak II, 569 Anmerkung 3 und 4 sowie 570 Anmerkung 7 zu § 12 AnfO, SZ 3/114, SZ 11/262, SZ 12/69).« Einordnung: früherer § 12 AnfO; `begehrenWahrt446` und `klageWahrt446`, keine bloße Feststellungsklage.
* OGH **RS0050321** (`ECLI:AT:OGH0002:1978:RS0050321`, 7Ob738/77; 7Ob513/80; 4Ob547/81 (4Ob548/81); 3Ob2178/96g; 17Ob19/25f; 2026-02-25): »Die Verbindung eines Feststellungsbegehren mit einem Leistungsbegehren ist bei der Anfechtungsklage unzulässig.« Einordnung: früherer §§ 12 und 13 AnfO; keine Verbindung von Feststellungs- und Leistungsbegehren (`inhalt446`).
* OGH **RS0050448** (`ECLI:AT:OGH0002:1928:RS0050448`, 3Ob1229/27; 5Ob296/70; 1Ob144/73; 3Ob558/76 und weitere; 2023-07-11): »Die Anfechtungsklage nach § 1 AnfO ist weder eine Feststellungsklage noch eine Gestaltungsklage, sondern eine Leistungsklage.« Einordnung: früherer §§ 1, 12 und 13 AnfO; Leistungsklage (`Begehren446`).
* OGH **RS0050715** (`ECLI:AT:OGH0002:1985:RS0050715`, 3Ob584/84; 3Ob49/10t; 17Ob5/22t; 2022-07-12): »Maßgebend ist für die Wahrung der Fristen des § 2 AnfO ist nicht die Einbringung irgend einer Klage, sondern nur die Einbringung einer wirklichen Anfechtungsklage mit einem dem Gesetz entsprechenden und richtigen Begehren.« Einordnung: früherer §§ 2 und 12 AnfO; nur die Klage mit dem richtigen Begehren wahrt die Frist (`klageWahrt446`).
* OGH **RS0005133** (`ECLI:AT:OGH0002:1958:RS0005133`, 6Ob175/58; 7Ob153/04g; 2004-09-08): »Da der Anfechtungsanspruch nur relativ wirkt, bedarf es zu seiner Individualisierung außer der Angabe der angefochtenen Rechtshandlung auch der Bezugnahme auf die Forderung, deren Befriedigung durch sie beeinträchtigt wurde und die nunmehr im Anfechtungsprozess erzielt werden soll. Ist zu Gunsten des Anfechtungsgläubigers ein auf eine bestimmte vollstreckbare Forderung abgestellter Anfechtungsprozess anhängig, ist zur Erledigung des Antrages auf einstweilige Verfügung mit dem ein zwar auf die gleiche anzufechtende Rechtshandlung, aber auf eine andere, noch nicht vollstreckbare Forderung des Gläubigers abgestellter Anfechtungsanspruch gesichert werden soll, gemäß § 387 Abs 2 EO das Bezirksgericht zuständig. Dass der zweite Anfechtungsprozess noch nicht anhängig gemacht werden kann, ist bedeutungslos (SZ 12/259, SZ 18/137).« Einordnung: früherer § 12 AnfO und § 387 Abs 2 EO; Angabe der Rechtshandlung und der Forderung (`Klage446`); die Zuständigkeit zur einstweiligen Verfügung ist nicht modelliert.
* OGH **RS0050316** (`ECLI:AT:OGH0002:1978:RS0050316`, 7Ob738/77; 7Ob602/79; 7Ob628/82 (7Ob629/82); 3Ob584/84 und weitere; 2026-02-25): »Anfechtungsgegner ist nicht der Schuldner, sondern derjenige, zu dessen Gunsten die anfechtbare Rechtshandlung gesetzt wurde und der aus dieser einen Vorteil erlangt hat.« Einordnung: früherer §§ 11 bis 13 AnfO; Anfechtungsgegner (`beklagter446`).
* OGH **RS0050367** (`ECLI:AT:OGH0002:1954:RS0050367`, 3Ob824/54; 3Ob219/53; 1Ob98/54; 3Ob725/54 und weitere; 2026-02-25): »Die Unwirksamkeit der anfechtbaren Rechtshandlung gegenüber dem anfechtenden Gläubiger hat nur soweit Bedeutung, als sie die Voraussetzung für eine Leistung an den anfechtenden Gläubiger und damit eine Rückgängigmachung der eingetretenen Befriedigungsverletzung bildet. Sie ist daher immer nur als Voraussetzung oder Vorfrage der Leistungspflicht des Anfechtungsgegners von Bedeutung und gehört als solche nicht in den Urteilsspruch, sondern in die Urteilsgründe.« Einordnung: früherer §§ 1 und 13 AnfO; die Unwirksamkeit ist Vorfrage, nicht Spruch; Leistungsbegehren (`Begehren446`).
* OGH **RS0035051** (`ECLI:AT:OGH0002:1986:RS0035051`, 1Ob563/86; 1Ob670/90; 17Ob17/24k; 2025-03-03): »Auf ein Anfechtungsrecht kann ein Rechnungslegungsanspruch (Anspruch auf Auskunftserteilung) nur dann gestützt werden, wenn bestimmte Rechtshandlungen bereits erfolgreich angefochten wurden oder der Anfechtungsanspruch dem Grunde nach bejaht wird.« Einordnung: früherer §§ 12 und 13 AnfO; Rechnungslegungsanspruch erst nach Erfolg oder dem Grunde nach; nicht modelliert.
* OGH **RS0042521** (`ECLI:AT:OGH0002:1933:RS0042521`, 1Ob659/33; 5Ob575/81; 1Ob635/84; 7Ob715/87 und weitere; 2023-02-14): »Der Wert des Streitgegenstandes einer Anfechtungsklage kann höchstens der Wert des zu schützenden Anspruches sein.« Einordnung: früherer § 12 AnfO mit § 55 JN; Streitwert höchstens der Wert des zu schützenden Anspruchs (`streitwert446`).
* OGH **RS0042300** (`ECLI:AT:OGH0002:1974:RS0042300`, 3Ob114/74; 6Ob595/80; 8Ob620/84; 2Ob593/86 und weitere; 2022-07-12): »Beim Anfechtungsanspruch auf Duldung einer Exekution (zur Hereinbringung einer Geldforderung) besteht der Streitgegenstand nicht in einem Geldbetrag. Es ist daher im Sinne des § 500 Z 2 ZPO zu bewerten.« Einordnung: früherer § 12 AnfO mit § 500 ZPO; Bewertung bei Duldungsbegehren; nicht modelliert.
* OGH **RS0050390** (`ECLI:AT:OGH0002:1979:RS0050390`, 3Ob15/79; 6Ob691/79; 3Ob118/90; 3Ob78/91 und weitere; 2010-04-28): »Der Anmerkung der Anfechtungsklage kommt nicht die Rechtswirkung zu, dass sie für die im Fall des Obsiegens im Anfechtungsprozess vorzunehmenden bücherlichen Eintragungen eine Rangordnung im Sinne des § 53 GBG 1955 begründet. Die Anmerkung der Anfechtungsklage soll bloß den guten Glauben der Person ausschließen, die nach der Anmerkung bücherlichen Rechte haben.« Einordnung: früherer § 20 AnfO; die Anmerkung begründet keine Rangordnung i. S. des § 53 GBG, sie schließt nur den guten Glauben aus: der Rang folgt weiter `GBG.Rangordnung.rang`, die Wirkung nach Abs 2 rechnet `urteilWirktGegen453`.
* OGH **RS0050402** (`ECLI:AT:OGH0002:1964:RS0050402`, 7Ob45/64; 6Ob691/79; 6Ob145/99p; 3Ob37/01i; 3Ob87/09d; 3Ob72/10z; 2010-04-28): »Voraussetzung für eine Anmerkung nach § 20 AnfO ist lediglich, dass die Leistung des Anfechtungsgegners eine grundbücherliche Eintragung erfordert. Der voraussichtliche Erfolg der Klage ist für die Anmerkung im Grundbuch nicht entscheidend.« Einordnung: früherer § 20 AnfO (alter Wortlaut); Eintragungserfordernis als Lesart (`Lesart453`), der Erfolg der Klage ist unerheblich (keine Eingabe).
* OGH **RS0050410** (`ECLI:AT:OGH0002:1952:RS0050410`, 2Ob394/52; 6Ob691/79; 6Ob217/97y; 6Ob145/99p; 1999-09-16): »Die Anmerkung der Anfechtungsklage ist nicht auf jene Fälle beschränkt, in denen das Urteilsbegehren auf Anfechtung der grundbücherlichen Eintragung gerichtet ist.« Einordnung: früherer § 20 AnfO; nicht auf Begehren zur Anfechtung der Eintragung beschränkt.
* OGH **RS0050415** (`ECLI:AT:OGH0002:1993:RS0050415`, 1Ob617/93; 6Ob263/01x; 3Ob37/01i; 3Ob87/09d; 2009-06-23): »Bei der Anmerkung der Anfechtungsklage gemäß § 20 AnfO handelt es sich um eine besondere Form der Streitanmerkung (siehe EvBl 1993/136).« Einordnung: früherer § 20 AnfO; besondere Form der Streitanmerkung; nicht modelliert.
* OGH **RS0050391** (`ECLI:AT:OGH0002:1953:RS0050391`, 3Ob766/53; 6Ob691/79; 5Ob5/86; 3Ob37/01i; 2002-07-18): »Voraussetzungen einer Anmerkung nach § 20 AnfO.« Einordnung: früherer § 20 AnfO; Voraussetzungen (ohne Wortlaut); nicht einschlägig.
* OGH **RS0050399** (`ECLI:AT:OGH0002:1993:RS0050399`, 1Ob511/93; 2Ob170/00i; 2000-06-29): »Zur Entscheidung über den Antrag einer Prozesspartei auf Löschung der Anmerkung der Anfechtungsklage ist nicht das Prozeßgericht, sondern das Grundbuchsgericht zuständig. Bei rechtskräftiger Stattgebung des Anfechtungsbegehrens darf die Anmerkung der Anfechtungsklage - außer bei Einwilligung durch den Anfechtungsberechtigten - nicht vor Durchsetzung, also Erfüllung des Anfechtungsanspruches gelöscht werden.« Einordnung: früherer § 20 AnfO; Löschung: Grundbuchsgericht, nicht vor Erfüllung (`loeschung453`).
* OGH **RS0113961** (`ECLI:AT:OGH0002:2000:RS0113961`, 2Ob170/00i; 5Ob161/01i; 3Ob121/07a; 2007-06-28): »Die Löschung der Anmerkung der Hypothekarklage kann auch vom Prozessgericht bewilligt werden.« Einordnung: früherer § 20 AnfO; Löschung der Anmerkung der Hypothekarklage (andere Klage); nicht einschlägig.
* OGH **RS0044551** (`ECLI:AT:OGH0002:1934:RS0044551`, 2Ob381/34; 5Ob270/58; 5Ob608/88; 5Ob602/89; 7Ob1/01z; 6Ob263/01x; 2001-11-29): »Die Anmerkung einer Wiederaufnahmsklage in sinngemäßer Anwendung des § 20 AnfO (mit dem Hinweis darauf, dass dem Hauptprozess ein Anfechtungsanspruch zugrunde lag), ist nicht zulässig.« Einordnung: früherer § 20 AnfO; keine Anmerkung einer Wiederaufnahmsklage (`Geltendmachung443`: andere Form).
* OGH **RS0050315** (`ECLI:AT:OGH0002:1995:RS0050315`, 7Ob501/95; 7Ob260/01p; 6Ob263/01x; 2001-11-29): »Die bloße Anfechtungsmitteilung im Sinne des § 9 AnfO kann im Grundbuch nicht angemerkt werden.« Einordnung: früherer §§ 9 und 20 AnfO; die bloße Mitteilung wird nicht angemerkt (`Geltendmachung443`: andere Form).

## Spannungen

### Klageinhalt und Fristwahrung: Folge eines unrichtigen Begehrens
**Art:** Höchstgericht

**Wortlaut:** § 446 „In der Klage ist anzugeben, in welchem Umfang und in welcher Weise der Beklagte zum Zweck der Befriedigung des Gläubigers etwas leisten oder dulden soll.“ (`NOR40233976`). Eine Folge nennt der Text nicht.

**Rechtsprechung:** OGH RS0050715 und RS0050318 (zur AnfO): nur die Anfechtungsklage mit dem richtigen Leistungsbegehren wahrt die Frist.

**Modell:** Das bloße Unwirksamkeitsbegehren wahrt die Frist nie (`begehren_falsch_wahrt_nicht_446`), das vollständige Leistungs- oder Duldungsbegehren schon. Fehlt nur eine Angabe, ist es offen (`begehrenWahrt446_nein_gdw`): Die Rechtssätze sagen dazu nichts, und fehlendes Vorbringen in einem fristgebundenen Schriftsatz ist nach § 84 Abs 3 und § 85 Abs 2 ZPO verbesserbar.

### Darf der Anfechtungsgegner den Bestand der Forderung bestreiten?
**Art:** Höchstgericht

**Wortlaut:** § 443 Abs 1 nennt den Gläubiger, ‚dessen Forderung vollstreckbar ist‘ (`NOR40233973`), zu Einwendungen des Gegners sagt er nichts.

**Rechtsprechung:** OGH RS0050572 (1956): nicht berechtigt; OGH RS0050288 (1990): der Gegner darf auch Einwendungen erheben, die der Schuldner nicht mehr erheben könnte.

**Modell:** `einwandBestand443` mit dem Rechtssatz als Lesart, ohne Wahl offen (`einwand_443`). RS0050288 ist jünger und lehnt eine frühere Gegenmeinung ausdrücklich ab; das Modell wählt nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Verbindung von Feststellung und Leistung:** RS0050321 nennt sie unzulässig; ob die Klage insoweit die Frist wahrt, sagt er nicht (`begehrenWahrt446` offen).
* **‚auch … wenn anzunehmen ist‘ bei der Einrede vor Vollstreckbarkeit:** § 445 erlässt nur die Vollstreckbarkeit; die Befriedigungsverletzung verlangt das Modell auch dort.
* **§ 453 Abs 2, gleicher Rang:** Ob ein Erwerb im selben Rang wie die Anmerkung ‚nach der Anmerkung‘ liegt, sagt der Text nicht (offen).

## Befunde

* **Klage verlangt Vollstreckbarkeit, Einrede nicht (`klage_braucht_vollstreckbarkeit_443`, `einrede_ohne_vollstreckbarkeit_443`):** Für alle Gläubiger.
* **Nur Geldforderungen (`nur_geldforderungen_443`):** Für andere Forderungen ist in Klage, Einrede und Verteilung keine Befugnis.
* **Falsches Begehren wahrt nie (`begehren_falsch_wahrt_nicht_446`):** Für alle Tage, Zeiträume und Hemmungen ist das Ergebnis nicht `ja`.
* **Rechtsfolge der Anmerkung (`anmerkung_wirkt_nur_gegen_spaetere_453`):** Gegen Erwerber im früheren Rang sagt Abs 2 nichts.

**Annahmen:**

* § 443 Abs 1 ist mit § 445 gelesen: die Befugnis nach Abs 1 verlangt die Befriedigungsverletzung; fehlt eine Voraussetzung, ist sie ‚ausgeschlossen‘ (Folgerung aus RS0086611), weil kein anderer Text sie gibt.
* Die Geltendmachung in anderer Form als Klage, Einrede oder Widerspruch im Verteilungsverfahren ist nicht geregelt.
* Die Verjährung der Klage ist nicht gerechnet; die Unterbrechung und die gehörige Fortsetzung analog § 1497 ABGB (RS0034507) folgt `ABGB.VerjaehrungHemmung.Prozess.gehoerigW`.
* Beträge in Cent; unmögliche Eingaben (Anspruch oder Wert null) ergeben none.

## Mutationstest

`tools/mutiere.py` (22. Dezember 2026): 57 Mutanten, 51 gültig, 48 getötet, 3 überlebt, 6 ungültig. Alle drei Überlebenden sind gleichwertig: die vertauschten Argumente einer kommutativen Verknüpfung (`klageWahrt446`) und des symmetrischen Ranggleichstands (`urteilWirktGegen453`), und in `anmerkungBeide453` die Verneinung eines Arguments, das die Lesart `jeweiligesGrundbuch` nicht liest. Von Hand (10 Mutanten, alle getötet): `einwandBestand443`, `tagDerGeltendmachung443`, `beklagter446` (keine gültigen Werkzeugmutanten) und die Verneinung der Befugnis für andere Forderungen; dazu fünf zu den Zweigen von `anmerkung453`. Kein brechender Mutant für `anfechtungswiderspruch_nicht_213`: der Satz spricht über `Verteilung209`, das dieses Modul nicht ändert. Nach dem Review (22. 12. 2026) neu gerechnet; dazu 2 Handmutanten an den geänderten Stellen (`begehrenWahrt446`), alle getötet.

## Nicht modelliert

* Die Befriedigungstauglichkeit und die Benachteiligung (§ 438), der Rechnungslegungsanspruch (RS0035051), die Streitwertbewertung bei Duldung (RS0042300), die einstweilige Verfügung zur Sicherung, die Erledigung des Widerspruchs (§§ 231, 232: `Verteilungsbeschluss229`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 443, 445, 446, 453 EO, OGH RS0050715, RS0050318, RS0050288, RS0050572 | `begehrenWahrt446_nein_gdw`, `klage_braucht_vollstreckbarkeit_443`, `einrede_ohne_vollstreckbarkeit_443`, `begehren_falsch_wahrt_nicht_446`, `anmerkung_wirkt_nur_gegen_spaetere_453`

namespace AustrianLawLean.EO.Anfechtungsbefugnis443

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b)
open AustrianLawLean.EO.Anfechtungsfrist444 (Zeitraum439 Lage444 innerhalbBeide444)
open AustrianLawLean.ABGB.VerjaehrungHemmung (Prozess)

/-! ## Befugnis und Formen (§§ 443, 445) -/

/-- Die Forderung des Gläubigers. -/
inductive Forderung443 where
  /-- Eine Geldforderung. -/
  | geld
  /-- Eine andere Forderung. -/
  | andere
  deriving DecidableEq, Repr

/-- Der Stand der Exekution in das Vermögen des Schuldners (§ 443 Abs 1). -/
inductive Exekution443 where
  /-- Eine Exekution wurde geführt, mit dem Ergebnis: vollständig befriedigt oder nicht (Tatsache). -/
  | gefuehrt (vollBefriedigt : Bool)
  /-- Keine (abgeschlossene) Exekution: Ist anzunehmen, dass sie nicht zur vollständigen Befriedigung führen würde? Wertung
      (RS0050303, RS0050296, RS0086611, RS0112663: auch nicht titulierte hypothekarisch sichergestellte Forderungen zählen). -/
  | nichtGefuehrt (aussichtslos : Wertung)
  deriving DecidableEq, Repr

/-- Der anfechtende Gläubiger. Die Zeit der Entstehung der Forderung ist unerheblich (RS0050702) und keine Eingabe. -/
structure Glaeubiger443 where
  /-- Die Art der Forderung. -/
  forderung : Forderung443
  /-- Ist die Forderung vollstreckbar (auch mit Titel für künftige Leistungen, RS0050438)? -/
  vollstreckbar : Bool
  /-- Der Stand der Exekution. -/
  exekution : Exekution443

/-- Die Form der Geltendmachung (§ 443 Abs 2, § 445, RS0003117). -/
inductive Geltendmachung443 where
  /-- Durch Klage. -/
  | klage
  /-- Durch Einrede. -/
  | einrede
  /-- Durch Widerspruch im Verteilungsverfahren (RS0003117). -/
  | verteilung
  /-- Auf andere Weise, etwa durch bloße Mitteilung der Anfechtungsabsicht oder durch Wiederaufnahmsklage. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Befriedigungsverletzung nach § 443 Abs 1.
    * @key p443/abs1 -/
def befriedigungVerletzt443 : Exekution443 → Wertung
  | .gefuehrt true => .nein
  | .gefuehrt false => .ja
  | .nichtGefuehrt w => w

/-- **§§ 443 und 445:** Ist der Gläubiger zur Anfechtung in dieser Form befugt? Nur Geldforderungen (RS0003345). Die Klage verlangt die
    Vollstreckbarkeit; Einrede und Widerspruch im Verteilungsverfahren nicht (§ 445). Immer die Befriedigungsverletzung. Andere Formen
    sind nicht geregelt. `besteht` heißt: befugt.
    * @key p443/abs1
    * @key p443/abs2
    * @key p445/t1/satz1
    * @key p445/t1/satz2 -/
def befugnis443 (f : Geltendmachung443) (g : Glaeubiger443) : Ausgang :=
  match f with
  | .andere => .nichtGeregelt
  | _ =>
    match g.forderung with
    | .andere => .ausgeschlossen
    | .geld =>
      let titel := if f = .klage then Wertung.ofBool g.vollstreckbar else .ja
      match Wertung.und titel (befriedigungVerletzt443 g.exekution) with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen

/-- Die Rechtssätze zur Frage, ob der Gegner den Bestand der Forderung bestreiten darf. -/
inductive Rechtssatz443 where
  /-- RS0050288: Auch Einwendungen, die der Schuldner nicht mehr erheben könnte. -/
  | rs0050288
  /-- RS0050572: Der Gegner darf den Bestand nicht bestreiten. -/
  | rs0050572
  deriving DecidableEq, Repr

/-- **Darf der Anfechtungsgegner den Bestand der Forderung bestreiten?** Nach dem Rechtssatz; ohne Wahl (`none`) offen. -/
def einwandBestand443 : Option Rechtssatz443 → Ausgang
  | some .rs0050288 => .besteht
  | some .rs0050572 => .ausgeschlossen
  | none => .offen

/-! ## Der Tag der Geltendmachung -/

/-- Wie und wann die Anfechtung geltend gemacht wird. -/
inductive Akt443 where
  /-- Klage an diesem Tag. -/
  | klage (tag : KalenderTag)
  /-- Einrede an diesem Tag. -/
  | einrede (tag : KalenderTag)
  /-- Widerspruch an diesem Tag, mit dem Tag einer späteren Widerspruchsklage, wenn auf den Rechtsweg verwiesen wurde. -/
  | widerspruch (tag : KalenderTag) (spaetereKlage : Option KalenderTag)

/-- **Der Tag, auf den die Frist zurückgerechnet wird:** Beim Widerspruch der Tag des Widerspruchs, auch bei späterer Klage (RS0003338). -/
def tagDerGeltendmachung443 : Akt443 → KalenderTag
  | .klage t => t
  | .einrede t => t
  | .widerspruch t _ => t

/-! ## Die Klage (§ 446) -/

/-- Der Inhalt des Begehrens. -/
inductive Begehren446 where
  /-- Ein Leistungs- oder Duldungsbegehren. -/
  | leistungOderDuldung
  /-- Nur der Ausspruch der Unwirksamkeit (RS0050318). -/
  | nurUnwirksamkeit
  /-- Feststellung und Leistung verbunden (RS0050321). -/
  | feststellungUndLeistung
  deriving DecidableEq, Repr

/-- Was die Anfechtungsklage angibt (§ 446, RS0005133). -/
structure Klage446 where
  /-- Ist angegeben, in welchem Umfang der Beklagte leisten oder dulden soll? -/
  umfang : Bool
  /-- Ist angegeben, in welcher Weise? -/
  weise : Bool
  /-- Sind die Rechtshandlung und die beeinträchtigte Forderung bezeichnet (RS0005133)? -/
  individualisiert : Bool
  /-- Das Begehren. -/
  begehren : Begehren446

/-- **§ 446:** Entspricht der Inhalt der Klage den Anforderungen? Umfang und Weise angegeben, Rechtshandlung und Forderung bezeichnet und
    ein Leistungs- oder Duldungsbegehren: `besteht`; sonst `ausgeschlossen`.
    * @key p446/t1 -/
def inhalt446 (b : Klage446) : Ausgang :=
  if b.umfang && b.weise && b.individualisiert && b.begehren == .leistungOderDuldung then .besteht else .ausgeschlossen

/-- **Wahrt das Begehren die Frist** (RS0050715, RS0050318)? Mit den Angaben und Leistung oder Duldung `ja`; verbunden mit Feststellung
    offen (RS0050321 spricht nur von Unzulässigkeit); fehlt eine Angabe, offen (verbesserbar nach §§ 84 und 85 ZPO, die Folge für die Frist
    nennt weder § 446 noch ein Rechtssatz); bloße Feststellung der Unwirksamkeit `nein`. -/
def begehrenWahrt446 (b : Klage446) : Wertung :=
  match b.begehren with
  | .leistungOderDuldung => if b.umfang && b.weise && b.individualisiert then .ja else .offen
  | .feststellungUndLeistung => .offen
  | .nurUnwirksamkeit => .nein

/-- **Die Klage wahrt die Frist:** nur wenn die Handlung zum Klagetag innerhalb des Zeitraums (mit Hemmung, `innerhalbBeide444`) ist, das
    Begehren dem Gesetz entspricht und die Klage gehörig fortgesetzt wird (§ 1497 ABGB analog, RS0034507). Unmögliche Lage: `none`. Setzt eine Handlung
    nach dem 30. Juni 2021 voraus (§ 502 Abs 8).
    * @key p446/t1 -/
def klageWahrt446 (k : Fristkalender) (z : Zeitraum439) (handlung klageTag : KalenderTag) (hemmung : Option Lage444) (b : Klage446)
    (p : Prozess) : Option Wertung :=
  (innerhalbBeide444 k z handlung klageTag hemmung).map (fun frist => Wertung.und frist (Wertung.und (begehrenWahrt446 b) p.gehoerigW))

/-- Wer beklagt wird. -/
inductive Beklagter446 where
  /-- Wer aus der Handlung den Vorteil erlangt hat. -/
  | beguenstigter
  /-- Der Schuldner. -/
  | schuldner
  /-- Jemand anderer. Ob gegen einen Rechtsnachfolger angefochten werden kann, rechnet `Rechtshandlung438.gegenNachfolger38` (§ 38 IO). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **RS0050316:** Kann die Person Anfechtungsgegner sein? Der Begünstigte `besteht`, der Schuldner `ausgeschlossen`, andere nicht
    geregelt. -/
def beklagter446 : Beklagter446 → Ausgang
  | .beguenstigter => .besteht
  | .schuldner => .ausgeschlossen
  | .sonstiger => .nichtGeregelt

/-- **RS0042521:** Ist der Streitwert zulässig? Höchstens der Wert des zu schützenden Anspruchs (bis dahin nicht geregelt, darüber
    `ausgeschlossen`). Cent; null ist kein Betrag. -/
def streitwert446 (angesetzt anspruch : Nat) : Option Ausgang :=
  if angesetzt = 0 ∨ anspruch = 0 then none
  else some (if angesetzt ≤ anspruch then .nichtGeregelt else .ausgeschlossen)

/-! ## Anmerkung der Klage (§ 453) -/

/-- Welches Gericht den Antrag behandelt. -/
inductive Gericht453 where
  /-- Das Prozessgericht. -/
  | prozessgericht
  /-- Das Grundbuchsgericht. -/
  | grundbuchsgericht
  /-- Ein anderes Gericht. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Ob die Anmerkung voraussetzt, dass die Durchführung des Anspruchs eine Eintragung erfordert. -/
inductive Lesart453 where
  /-- Wortlaut heute: ‚im jeweiligen Grundbuch‘, keine weitere Voraussetzung. -/
  | jeweiligesGrundbuch
  /-- Früherer § 20 AnfO (RS0050402): nur wo eine Eintragung nötig ist. -/
  | eintragungErforderlich
  deriving DecidableEq, Repr

/-- **§ 453 Abs 1 (je Lesart):** Kann die Anmerkung beantragt werden? Bei Klage, auf Antrag, beim Prozessgericht: ja; nach der
    Lesart des früheren Textes nur, wenn die Durchführung eine Eintragung erfordert (sonst `ausgeschlossen`, RS0050402: ‚Voraussetzung‘).
    Die bloße Mitteilung wird nicht angemerkt (RS0050315). Für Einrede und Widerspruch, ohne Antrag und bei einem anderen Gericht sagt
    § 453 nichts (kein ‚nur‘; ob § 61 GBG daneben gilt, rechnet das Modul nicht). Der Erfolg der Klage ist unerheblich (RS0050402).
    * @key p453/abs1 -/
def anmerkung453 (l : Lesart453) (f : Geltendmachung443) (antrag : Bool) (gericht : Gericht453) (eintragungNoetig : Bool) : Ausgang :=
  match f with
  | .andere => .ausgeschlossen
  | .einrede => .nichtGeregelt
  | .verteilung => .nichtGeregelt
  | .klage =>
    if l == .eintragungErforderlich && !eintragungNoetig then .ausgeschlossen
    else if antrag && gericht == .prozessgericht then .besteht
    else .nichtGeregelt

/-- **§ 453 Abs 1 (beide Lesarten):** gleich, dann dieser Ausgang; sonst offen.
    * @key p453/abs1 -/
def anmerkungBeide453 (f : Geltendmachung443) (antrag : Bool) (gericht : Gericht453) (eintragungNoetig : Bool) : Ausgang :=
  AustrianLawLean.EO.Zustaendigkeit5b.beide5b (anmerkung453 .jeweiligesGrundbuch f antrag gericht eintragungNoetig)
    (anmerkung453 .eintragungErforderlich f antrag gericht eintragungNoetig)

/-- **§ 453 Abs 2:** Wirkt das Urteil gegen den Erwerber eines bücherlichen Rechts? Nur eine bewilligte Anmerkung hat eine Wirkung; die
    Ränge sind die des Grundbuchs (`GBG.Rangordnung`): Erwerb nach der Anmerkung `besteht`, gleicher Rang offen, früher oder kein
    bücherliches Recht: nicht geregelt (dann § 38 IO).
    * @key p453/abs2 -/
def urteilWirktGegen453 (anmerkung : Option Nat) (erwerb : Nat) (buecherlich : Bool) : Ausgang :=
  match anmerkung with
  | none => .nichtGeregelt
  | some a =>
    if !buecherlich then .nichtGeregelt
    else if GBG.Rangordnung.geht_vor a erwerb then .besteht
    else if GBG.Rangordnung.gleicherRang a erwerb then .offen
    else .nichtGeregelt

/-- **RS0050399:** Darf die Anmerkung gelöscht werden? Nur das Grundbuchsgericht (nicht das Prozessgericht); nach rechtskräftiger
    Stattgebung nicht vor der Erfüllung, außer der Berechtigte willigt ein. Sonst nicht geregelt. -/
def loeschung453 (gericht : Gericht453) (stattgegeben erfuellt einwilligung : Bool) : Ausgang :=
  if gericht != .grundbuchsgericht then .ausgeschlossen
  else if stattgegeben && !erfuellt && !einwilligung then .ausgeschlossen
  else .nichtGeregelt

/-! ## Sätze -/

/-- **Die Klage verlangt die Vollstreckbarkeit** (§§ 443, 445): für alle Gläubiger ohne vollstreckbare Forderung nicht befugt. -/
theorem klage_braucht_vollstreckbarkeit_443 (g : Glaeubiger443) (h : g.vollstreckbar = false) :
    befugnis443 .klage g ≠ .besteht := by
  obtain ⟨f, v, e⟩ := g
  subst h
  cases f
  · simp [befugnis443, Wertung.ofBool, Wertung.und]
  · simp [befugnis443]

/-- **Einrede und Verteilung brauchen keine Vollstreckbarkeit** (§ 445): sie wirkt dort nicht auf das Ergebnis. -/
theorem einrede_ohne_vollstreckbarkeit_443 (ford : Forderung443) (a b : Bool) (e : Exekution443) :
    befugnis443 .einrede ⟨ford, a, e⟩ = befugnis443 .einrede ⟨ford, b, e⟩ ∧
    befugnis443 .verteilung ⟨ford, a, e⟩ = befugnis443 .verteilung ⟨ford, b, e⟩ := by
  cases ford <;> exact ⟨rfl, rfl⟩

/-- **Nur Geldforderungen** (RS0003345). -/
theorem nur_geldforderungen_443 (v : Bool) (e : Exekution443) :
    befugnis443 .klage ⟨.andere, v, e⟩ = .ausgeschlossen ∧ befugnis443 .einrede ⟨.andere, v, e⟩ = .ausgeschlossen ∧
    befugnis443 .verteilung ⟨.andere, v, e⟩ = .ausgeschlossen := ⟨rfl, rfl, rfl⟩

/-- Alle Ausgänge der Befugnis: vollstreckbar und nicht befriedigt, voll befriedigt, Aussicht offen, nicht vollstreckbar bei Klage und
    Einrede, andere Form. -/
theorem befugnis_beispiele_443 :
    befugnis443 .klage ⟨.geld, true, .gefuehrt false⟩ = .besteht ∧ befugnis443 .klage ⟨.geld, true, .gefuehrt true⟩ = .ausgeschlossen ∧
    befugnis443 .klage ⟨.geld, true, .nichtGefuehrt .ja⟩ = .besteht ∧ befugnis443 .klage ⟨.geld, true, .nichtGefuehrt .nein⟩ = .ausgeschlossen ∧
    befugnis443 .klage ⟨.geld, true, .nichtGefuehrt .offen⟩ = .offen ∧ befugnis443 .klage ⟨.geld, false, .nichtGefuehrt .ja⟩ = .ausgeschlossen ∧
    befugnis443 .einrede ⟨.geld, false, .nichtGefuehrt .ja⟩ = .besteht ∧ befugnis443 .einrede ⟨.geld, false, .nichtGefuehrt .nein⟩ = .ausgeschlossen ∧
    befugnis443 .verteilung ⟨.geld, false, .nichtGefuehrt .offen⟩ = .offen ∧ befugnis443 .andere ⟨.geld, true, .gefuehrt false⟩ = .nichtGeregelt := by
  decide

/-- **Einwand gegen den Bestand:** die Rechtssätze weichen ab. -/
theorem einwand_443 :
    einwandBestand443 (some .rs0050288) = .besteht ∧ einwandBestand443 (some .rs0050572) = .ausgeschlossen ∧
    einwandBestand443 none = .offen := by decide

/-- **§ 445 Satz 2 und § 213 EO:** Der Anfechtungswiderspruch ist in `Verteilung209.widerspruch213` ein anderer Gegenstand (nicht
    geregelt); die Befugnis im Verteilungsverfahren gibt § 445. -/
theorem anfechtungswiderspruch_nicht_213 (l : Verteilung209.Lesart213) (p : Einstellung128.Person128) (m v : Nat)
    (t i g e : Bool) : Verteilung209.widerspruch213 l .anderes p m v t i g e = .nichtGeregelt := by
  simp [Verteilung209.widerspruch213, Verteilung209.widerspruchNach213, AustrianLawLean.EO.Zustaendigkeit5b.beide5b]

/-- Der Tag des Widerspruchs zählt auch bei späterer Klage (RS0003338): Er wahrt die Frist, die spätere Klage allein nicht. -/
theorem widerspruch_tag_443 :
    tagDerGeltendmachung443 (.widerspruch (kt 2026 3 9) (some (kt 2026 4 9))) = kt 2026 3 9 ∧
    tagDerGeltendmachung443 (.klage (kt 2026 4 9)) = kt 2026 4 9 ∧ tagDerGeltendmachung443 (.einrede (kt 2026 5 4)) = kt 2026 5 4 ∧
    innerhalbBeide444 kalender2026 .einJahr (kt 2025 3 10)
      (tagDerGeltendmachung443 (.widerspruch (kt 2026 3 9) (some (kt 2026 4 9)))) none = some .ja ∧
    innerhalbBeide444 kalender2026 .einJahr (kt 2025 3 10) (tagDerGeltendmachung443 (.klage (kt 2026 4 9))) none = some .nein := by
  decide

/-- Die Klage der Beispiele: gesetzmäßig. -/
def beispielKlage446 (begehren : Begehren446) : Klage446 := ⟨true, true, true, begehren⟩

/-- Die fortgesetzte Klage der Beispiele. -/
def beispielProzess446 : Prozess := ⟨.nein, true, .ja⟩

/-- Die gesetzmäßige Klage am letzten Tag wahrt, am Tag danach nicht; bloße Feststellung nie, die Verbindung und eine fehlende Angabe offen; ohne gehörige
    Fortsetzung nicht; unmögliche Lage `none`. -/
theorem klageWahrt_beispiele_446 :
    klageWahrt446 kalender2026 .zweiJahre (kt 2024 3 10) (kt 2026 3 10) none (beispielKlage446 .leistungOderDuldung) beispielProzess446 = some .ja ∧
    klageWahrt446 kalender2026 .zweiJahre (kt 2024 3 10) (kt 2026 3 11) none (beispielKlage446 .leistungOderDuldung) beispielProzess446 = some .nein ∧
    klageWahrt446 kalender2026 .zweiJahre (kt 2024 3 10) (kt 2026 3 10) none (beispielKlage446 .nurUnwirksamkeit) beispielProzess446 = some .nein ∧
    klageWahrt446 kalender2026 .zweiJahre (kt 2024 3 10) (kt 2026 3 10) none (beispielKlage446 .feststellungUndLeistung) beispielProzess446 = some .offen ∧
    klageWahrt446 kalender2026 .zweiJahre (kt 2024 3 10) (kt 2026 3 10) none ⟨false, true, true, .leistungOderDuldung⟩ beispielProzess446 = some .offen ∧
    klageWahrt446 kalender2026 .zweiJahre (kt 2024 3 10) (kt 2026 3 10) none (beispielKlage446 .leistungOderDuldung) ⟨.ja, false, .nein⟩ = some .nein ∧
    klageWahrt446 kalender2026 .zweiJahre (kt 2024 3 10) (kt 2026 3 10)
      (some ⟨kt 2025 1 1, none, kt 2023 1 1, .keine, none⟩) (beispielKlage446 .leistungOderDuldung) beispielProzess446 = none := by
  decide

/-- **Falsches Begehren wahrt die Frist nie** (RS0050715, RS0050318). -/
theorem begehren_falsch_wahrt_nicht_446 (k : Fristkalender) (z : Zeitraum439) (h t : KalenderTag) (hem : Option Lage444)
    (u w i : Bool) (p : Prozess) (r : Wertung) (hr : klageWahrt446 k z h t hem ⟨u, w, i, .nurUnwirksamkeit⟩ p = some r) :
    r = .nein := by
  unfold klageWahrt446 at hr
  have hb : begehrenWahrt446 ⟨u, w, i, .nurUnwirksamkeit⟩ = .nein := by
    cases u <;> cases w <;> cases i <;> rfl
  simp only [hb, Option.map_eq_some_iff] at hr
  obtain ⟨f, _, hf⟩ := hr
  rw [← hf]
  cases f <;> cases p.gehoerigW <;> rfl

/-- **Nur das bloße Unwirksamkeitsbegehren wahrt sicher nicht** (RS0050318); fehlende Angaben allein ergeben nie `nein`. -/
theorem begehrenWahrt446_nein_gdw (b : Klage446) : begehrenWahrt446 b = .nein ↔ b.begehren = .nurUnwirksamkeit := by
  obtain ⟨u, w, i, beg⟩ := b
  cases u <;> cases w <;> cases i <;> cases beg <;> decide

/-- Jede fehlende Angabe macht den Inhalt ungenügend, lässt die Fristwahrung aber offen; die Angaben allein genügen mit Leistung oder Duldung. -/
theorem inhalt_beispiele_446 :
    inhalt446 ⟨true, true, true, .leistungOderDuldung⟩ = .besteht ∧ inhalt446 ⟨false, true, true, .leistungOderDuldung⟩ = .ausgeschlossen ∧
    inhalt446 ⟨true, false, true, .leistungOderDuldung⟩ = .ausgeschlossen ∧ inhalt446 ⟨true, true, false, .leistungOderDuldung⟩ = .ausgeschlossen ∧
    inhalt446 ⟨true, true, true, .nurUnwirksamkeit⟩ = .ausgeschlossen ∧ inhalt446 ⟨true, true, true, .feststellungUndLeistung⟩ = .ausgeschlossen ∧
    begehrenWahrt446 ⟨false, true, true, .leistungOderDuldung⟩ = .offen ∧ begehrenWahrt446 ⟨true, false, true, .leistungOderDuldung⟩ = .offen ∧
    begehrenWahrt446 ⟨true, true, false, .leistungOderDuldung⟩ = .offen := by decide

/-- Gegner und Streitwert. -/
theorem beklagter_streitwert_446 :
    beklagter446 .beguenstigter = .besteht ∧ beklagter446 .schuldner = .ausgeschlossen ∧ beklagter446 .sonstiger = .nichtGeregelt ∧
    streitwert446 100 100 = some .nichtGeregelt ∧ streitwert446 101 100 = some .ausgeschlossen ∧ streitwert446 0 100 = none ∧
    streitwert446 100 0 = none := by decide

/-- Anmerkung: bei Klage, auf Antrag, beim Prozessgericht; ohne Eintragungsbedarf sind die Lesarten uneins; die bloße Mitteilung nie; sonst nicht geregelt. -/
theorem anmerkung_beispiele_453 :
    anmerkungBeide453 .klage true .prozessgericht true = .besteht ∧ anmerkungBeide453 .klage true .prozessgericht false = .offen ∧
    anmerkung453 .jeweiligesGrundbuch .klage true .prozessgericht false = .besteht ∧
    anmerkung453 .eintragungErforderlich .klage true .prozessgericht false = .ausgeschlossen ∧
    anmerkungBeide453 .einrede true .prozessgericht true = .nichtGeregelt ∧ anmerkungBeide453 .verteilung true .prozessgericht true = .nichtGeregelt ∧ anmerkungBeide453 .andere true .prozessgericht true = .ausgeschlossen ∧
    anmerkungBeide453 .klage false .prozessgericht true = .nichtGeregelt ∧ anmerkungBeide453 .klage true .grundbuchsgericht true = .nichtGeregelt ∧
    anmerkungBeide453 .klage true .sonstiges true = .nichtGeregelt := by decide

/-- **Nur spätere Erwerber:** Die Wirkung nach Abs 2 besteht nie gegen Erwerb in früherem oder gleichem Rang. -/
theorem anmerkung_wirkt_nur_gegen_spaetere_453 (a e : Nat) (b : Bool) (h : e ≤ a) :
    urteilWirktGegen453 (some a) e b ≠ .besteht := by
  have h' : GBG.Rangordnung.geht_vor a e = false := by
    simp [GBG.Rangordnung.geht_vor, Nat.not_lt.mpr h]
  cases b
  · simp [urteilWirktGegen453]
  · simp only [urteilWirktGegen453, h', Bool.not_true, Bool.false_eq_true, ite_false]
    split <;> simp

/-- Anmerkung im Rang 10: späterer Erwerb erfasst, gleicher offen, früherer und nicht bücherlicher nicht geregelt, ohne Anmerkung
    nichts. -/
theorem urteil_beispiele_453 :
    urteilWirktGegen453 (some 10) 11 true = .besteht ∧ urteilWirktGegen453 (some 10) 10 true = .offen ∧
    urteilWirktGegen453 (some 10) 9 true = .nichtGeregelt ∧ urteilWirktGegen453 (some 10) 11 false = .nichtGeregelt ∧
    urteilWirktGegen453 none 11 true = .nichtGeregelt := by decide

/-- Löschung: nur das Grundbuchsgericht, nach Stattgebung erst mit Erfüllung oder Einwilligung. -/
theorem loeschung_beispiele_453 :
    loeschung453 .prozessgericht false false false = .ausgeschlossen ∧ loeschung453 .sonstiges false false false = .ausgeschlossen ∧
    loeschung453 .grundbuchsgericht true false false = .ausgeschlossen ∧ loeschung453 .grundbuchsgericht true true false = .nichtGeregelt ∧
    loeschung453 .grundbuchsgericht true false true = .nichtGeregelt ∧ loeschung453 .grundbuchsgericht false false false = .nichtGeregelt := by
  decide

end AustrianLawLean.EO.Anfechtungsbefugnis443
