import AustrianLawLean.ZPO.Urteilsfaellung412
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Besitzstörungsverfahren (§§ 454 bis 459 ZPO)

Das Modul erfasst das besondere Verfahren über Besitzstörungsklagen: den Geltungsbereich mit der Frist von dreißig Tagen ab Kenntnis der Störung und der Bezeichnung der Klage von außen (§ 454), die Rücksicht auf die Dringlichkeit bei der Anberaumung (§ 455), das Verbot ohne Einvernehmung des Gegners auf Grund des Klagebegehrens (§ 456), die Beschränkung der Verhandlung auf Besitzstand und Störung (§ 457), die einstweiligen Vorkehrungen mit der Sicherstellung (§ 458) und den Endbeschluss mit Inhalt, Begründung, Leistungsfrist und gekürzter Ausfertigung (§ 459). Die Verschiebungsregel der Klagefrist (`Regel` aus `Fristende`) ist eine Eingabe ohne Standardwert, die gekürzte Ausfertigung ruft `Urteilsfaellung412` auf.

Fassung: RIS, geltende Fassung vom 18. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 454 (`NOR12020595`), § 455 (`NOR12020596`), § 456 (`NOR12020597`), § 457 (`NOR12020598`), § 458 (`NOR12020599`), § 459 (`NOR12020600`).

Zitate:
* **§ 454 ZPO:**
  * § 454 Abs 1 Satz 1: „Im Verfahren über Klagen wegen Störung des Besitzstandes bei Sachen und bei Rechten, in welchen das Klagebegehren nur auf den Schutz und die Wiederherstellung des letzten Besitzstandes gerichtet ist und welche innerhalb dreißig Tagen anhängig zu machen sind, nachdem der Kläger von der Störung Kenntnis erlangte, haben die nachfolgenden besonderen Bestimmungen (§§.“
  * § 454 Abs 1 Satz 2: „455 bis 460) zu gelten.“
  * § 454 Abs 2: „Schriftlich überreichte Klagen sind von außen als Besitzstörungsklagen zu bezeichnen.“
* **§ 455 ZPO:**
  * § 455: „Bei der Anberaumung der Tagsatzungen und Fristen ist stets auf die Dringlichkeit der Erledigung besonderer Bedacht zu nehmen.“
* **§ 456 ZPO:**
  * § 456 Satz 1: „Auf Grund des in der Klage gestellten Begehrens, im Sinne der §§.“
  * § 456 Satz 2: „340 bis 342 a. b. G. B. ein Verbot zu erlassen, hat der Richter sogleich bei Erledigung der Klage ohne Einvernehmung des Gegners das Erforderliche zu verfügen.“
* **§ 457 ZPO:**
  * § 457 Abs 1 Satz 1: „Die Verhandlung ist auf die Erörterung und den Beweis der Thatsache des letzten Besitzstandes und der erfolgten Störung zu beschränken, und es sind alle Erörterungen über das Recht zum Besitze, über Titel, Redlichkeit und Unredlichkeit des Besitzes oder über etwaige Entschädigungsansprüche auszuschließen.“
* **§ 458 ZPO:**
  * § 458 Satz 1: „Der Richter kann während der Verhandlung die Anwendung einer oder mehrerer der im Gesetze über das Executions- und Sicherungsverfahren zugelassenen einstweiligen Vorkehrungen anordnen, sofern dies zur Abwendung der dringenden Gefahr widerrechtlicher Beschädigung, zur Verhütung von Gewaltthätigkeiten oder zur Hintanhaltung eines unwiederbringlichen Schadens nöthig erscheint.“
  * § 458 Satz 2: „Die Erlassung einer derartigen Verfügung kann von der Leistung einer angemessenen Sicherstellung abhängig gemacht werden.“
* **§ 459 ZPO:**
  * § 459 Satz 1: „Die Entscheidung hat sogleich nach geschlossener Verhandlung mittels Beschlusses (Endbeschluss) zu erfolgen und sich darauf zu beschränken, eine einstweilige Norm für den thatsächlichen Besitzstand aufzustellen oder provisorisch nach dem Gesetze (§§.“
  * § 459 Satz 2: „340 bis 343a. b. G. B.) eine Untersagung oder Sicherstellung auszusprechen.“
  * § 459 Satz 3: „Die spätere gerichtliche Geltendmachung des Rechtes zum Besitze und der davon abhängigen Ansprüche wird dadurch nicht gehindert.“
  * § 459 Satz 4: „In der Begründung des Beschlusses ist auch eine gedrängte Darstellung des Sachverhaltes zu geben.“
  * § 459 Satz 5: „Die Frist zur Erfüllung der dem Verurtheilten auferlegten Verbindlichkeit hat der Richter nach den Umständen des einzelnen Falles zu bestimmen.“
  * § 459 Satz 6: „Der § 417 a gilt sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 18. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 454 (17 Treffer), § 455 (0 Treffer), § 456 (1 Treffer), § 457 (2 Treffer), § 458 (14 Treffer), § 459 (18 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 454, LG Eisenstadt (zweite Instanz, Rechtssatz RES0000134; nicht OGH) **RES0000134** (`ECLI:AT:LG00309:2007:RES0000134`, 37R66/07s; 2007-05-22): »1.) Ist die Besitzstörungsklage hinsichtlich des genauen Störungsortes widersprüchlich, liegt kein Verstoß gegen die Frist des § 454 Abs 1 ZPO vor, wenn die Klage nach Aufforderung durch den Richter nach § 182 ZPO oder auch ohne eine solche Aufforderung schlüssig gestellt wird. 2.) Mangelnde Eigenmacht durch Einwilligen des Besitzers setzt voraus, dass der durch den Eingriff gestörte Besitzer eingewilligt hat.« Einordnung: Ist die Besitzstörungsklage hinsichtlich des genauen Störungsortes widersprüchlich, liegt kein Verstoß gegen die Frist vor, wenn die Klage nach Aufforderung durch den Richter oder auch ohne sie schlüssig gestellt wird; die mangelnde Eigenmacht setzt die Einwilligung des gestörten Besitzers voraus; zweite Instanz, Schlüssigkeit der Klage und Eigenmacht sind Einzelfallfragen, nicht modelliert.
* § 454, LG (zweite Instanz, Rechtssatz RKL0000140; nicht OGH) **RKL0000140** (`ECLI:AT:LG00729:2015:RKL0000140`, 3R4/15w; 2015-02-04): »1) Bei der Frist des § 454 Abs 1 ZPO von 30 Tagen, binnen der eine Besitzstörungsklage einzubringen ist, handelt es sich um eine materiellrechtliche Präklusivfrist. 2) Auch im Besitzstörungsverfahren ist § 1497 ABGB anzuwenden. Daher ist nach einer Unterbrechung des Besitzstörungsverfahrens (hier: über entsprechenden Einwand des Beklagten) zu prüfen, ob die Klage gehörig fortgesetzt wurde. 3) Hier: Fortsetzung des Besitzstörungsverfahrens erst zweieinhalb Monaste nach objektiver Möglichkeit des Fortsetzungsantrags; gehörige Fortsetzung verneint.« Einordnung: Die Frist von dreißig Tagen ist eine materiellrechtliche Präklusivfrist, § 1497 ABGB gilt auch im Besitzstörungsverfahren; zweite Instanz, in `besitzstoerungsklageFristEnde` die Regel `Regel.zivilrecht` als eine der beiden Lesarten (neben `Regel.zpo126`, Eingabe), die Fortsetzung nach einer Unterbrechung ist nicht modelliert.
* § 454, LG (zweite Instanz, Rechtssatz RLE0000037; nicht OGH) **RLE0000037** (`ECLI:AT:LG00609:2015:RLE0000037`, 1R147/15g; 2015-08-20): »Die Wiederherstellung des letzten Besitzstandes iSd § 454 ZPO bedeutet nicht die Zurückversetzung in den vorigen Stand iSd § 1323 ABGB, sondern der neueren Lehre (vgl. Kodek in Fasching/Konecny, Kommentar zu den Zivilprozessgesetzen², Rz 101 ff zu § 454 ZPO; Kodek in Fenyves/Kerschner/Vonkilch, Großkommentar zum ABGB - Klang-Kommentar³, Rz 158 ff zu § 339 ABGB sowie tw. Grüblinger in Schwimann/Kodek, ABGB-Praxiskommentar4, Rz 52 zu § 339 ABGB) folgend, einen bloßen Unterfall des Beseitigungsanspruches. Das auf die Wiederherstellung des vorigen Zustandes gerichtete Begehren ist nur dann berechtigt, wenn die Störung noch fortwirkt und es sich nicht bloß um eine vorübergehende, abgeschlossene Besitzstörung handelt. Der besitzrechtliche Wiederherstellungsanspruch ist dabei einschränkend auszulegen, wobei darauf abzustellen ist, ob die Wiederherstellung leicht einer allfälligen späteren Korrektur im petitorium zugänglich ist. Es besteht insbesondere dann kein Wiederherstellungsanspruch, wenn dessen Erfüllung mit erheblichen Kosten oder der endgültigen Vernichtung erheblicher, wirtschaftlicher Werte verbunden wäre.« Einordnung: Der Anspruch auf Wiederherstellung des letzten Besitzstandes ist ein Unterfall des Beseitigungsanspruchs und besteht nur bei fortwirkender Störung und leicht korrigierbarer Wiederherstellung; zweite Instanz, materielles Besitzrecht, nicht modelliert.
* § 454, OGH **RS0013380** (`ECLI:AT:OGH0002:1977:RS0013380`, 9Os31/77; 2Ob155/08w; 2008-08-14): »Dem Mitbesitzer steht gegen den anderen Mitbesitzer die Besitzstörungsklage zu, wenn dieser den Besitz ganz an sich zieht.« Einordnung: Dem Mitbesitzer steht gegen den anderen Mitbesitzer die Besitzstörungsklage zu, wenn dieser den Besitz ganz an sich zieht; modelliert in `mitbesitzerEntziehtBesitz`.
* § 454, LG (zweite Instanz, Rechtssatz RWZ0000230; nicht OGH) **RWZ0000230** (`ECLI:AT:LG00003:2022:RWZ0000230`, 34R176/22t; 34R35/25m; 2025-07-22): »Außerhalb des Kernbereichs des § 345 ABGB ist ein possessorischer Wiederherstellungsanspruch nach § 346 (analog) ABGB nur dann anzuerkennen, wenn dessen Erfüllung nicht mit besonderen Kosten verbunden ist und nicht zu einer endgültigen Vernichtung wirtschaftlicher Werte führt. Aus diesem Grund ist eine Beseitigung der Bauführung im Besitzstörungsverfahren nicht (also weder nach § 339 ABGB noch nach § 340 ABGB) möglich.« Einordnung: Außerhalb des Kernbereichs des § 345 ABGB ist ein Wiederherstellungsanspruch nur anzuerkennen, wenn seine Erfüllung nicht mit besonderen Kosten verbunden ist und keine wirtschaftlichen Werte endgültig vernichtet; die Beseitigung einer Bauführung ist im Besitzstörungsverfahren nicht möglich; zweite Instanz, materielles Besitzrecht, nicht modelliert.
* § 456, OGH **RS0010311** (`ECLI:AT:OGH0002:1976:RS0010311`, 3Ob607/76; 1Ob6/00i; 2000-04-28): »Die Bestimmungen der §§ 340 bis 342 ABGB sind im § 456 ZPO aufrechterhalten und zufolge Artikel XXVII EGEO durch die Bestimmungen der Exekutionsordnung über einstweilige Verfügungen nicht berührt worden. Das Verfahren ist das in Besitzstörungsfällen vorgezeichnete ( §§ 454 ff ZPO ) und wird mit dem gerichtlichen Endbeschluß ( § 459 ZPO ) abgeschlossen.« Einordnung: Die Bestimmungen der §§ 340 bis 342 ABGB sind in § 456 aufrechterhalten und durch die einstweiligen Verfügungen der Exekutionsordnung nicht berührt; das Verfahren endet mit dem Endbeschluss nach § 459; modelliert in `verbotSogleichOhneGegner` und `inhaltDesEndbeschlusses`.
* § 457, LG (zweite Instanz, Rechtssatz RWZ0000240; nicht OGH) **RWZ0000240** (`ECLI:AT:LG00003:2023:RWZ0000240`, 34R210/23v; 34R35/25; 2025-07-22): »Bei einer Besitzstörungsklage gegen einen Mitbesitzer ist ausschließlich zu erörtern, ob dieser dem Kläger durch die Störung in der bisherigen Gebrauchsart den Besitz an der gemeinschaftlichen Sache gänzlich oder teilweise entzieht (bzw eine sonstige wesentliche Störung der Gebrauchsordnung vorliegt).« Einordnung: Bei der Klage gegen einen Mitbesitzer ist nur zu erörtern, ob er dem Kläger durch die Störung in der bisherigen Gebrauchsart den Besitz an der gemeinschaftlichen Sache ganz oder teilweise entzieht; zweite Instanz, modelliert in `erorterbarInVerhandlung` (Gegenstand `entziehungDurchMitbesitzer`).
* § 458, OGH **RS0004673** (`ECLI:AT:OGH0002:1970:RS0004673`, 3Ob139/69; 1970-01-28): »Keine Exekutionsführung auf Grund eines noch nicht rechtskräftigen Endbeschlusses, wenn die damit angestrebte Unterlassung durch eine einstweilige Vorkehrung im Sinne des § 458 ZPO gesichert ist.« Einordnung: Aus einem noch nicht rechtskräftigen Endbeschluss ist keine Exekution zu führen, wenn die angestrebte Unterlassung durch eine einstweilige Vorkehrung gesichert ist; modelliert in `exekutionAufNichtRechtskraeftigenEndbeschluss`.
* § 458, OGH **RS0005053** (`ECLI:AT:OGH0002:1977:RS0005053`, 3Ob106/77; 3Ob63/79; 1979-06-20): »Auf den Vollzug der gemäß § 458 ZPO im Besitzstörungsverfahren ergangenen einstweiligen Vorkehrungen sind die Bestimmungen der Exekutionsordnung über den Vollzug einstweiliger Verfügungen anzuwenden.« Einordnung: Auf den Vollzug der einstweiligen Vorkehrungen nach § 458 sind die Bestimmungen der Exekutionsordnung über den Vollzug einstweiliger Verfügungen anzuwenden; Vollzug nach der Exekutionsordnung, nicht modelliert.
* § 458, OGH **RS0005110** (`ECLI:AT:OGH0002:1948:RS0005110`, 1Ob321/48; 2Ob452/49; 2Ob312/48; 2Ob416/51; 6Ob175/03h; 2003-10-23): »Einstweilige Verfügungen, die in einem Besitzstörungsverfahren erlassen werden, sind in jedem Falle nach den Bestimmungen der §§ 458 und 518 Abs 2 ZPO zu beurteilen, auch dann, wenn sie auf Grund eines Antrages bewilligt werden, der schon in der Klage gestellt und auf die §§ 378 und 381 EO gegründet wird.« Einordnung: Einstweilige Verfügungen im Besitzstörungsverfahren sind in jedem Fall nach §§ 458 und 518 Abs 2 zu beurteilen, auch wenn sie schon in der Klage auf §§ 378 und 381 EO gestützt beantragt werden; Abgrenzung zu den einstweiligen Verfügungen der Exekutionsordnung und Rechtsmittelrecht, nicht modelliert.
* § 458, OGH **RS0005596** (`ECLI:AT:OGH0002:1950:RS0005596`, 3Ob219/50; 3Ob607/76; 3Ob176/98y; 2Ob6/26k; 2026-01-20): »Im Besitzstörungsverfahren ist ein Revisionsrekurs unter allen Umständen unzulässig, so auch dann, wenn es sich um die Aufhebung einer EV und um die Ausfolgung einer erlegten Sicherheit handelt. Auch ein Rechtskraftvorbehalt des Rekursgerichtes vermag hieran nichts zu ändern.« Einordnung: Im Besitzstörungsverfahren ist ein Revisionsrekurs unter allen Umständen unzulässig, auch bei Aufhebung einer einstweiligen Verfügung, Ausfolgung einer Sicherheit oder Rechtskraftvorbehalt des Rekursgerichts; modelliert in `revisionsrekursImBesitzstoerungsverfahren`.
* § 458, OGH **RS0036753** (`ECLI:AT:OGH0002:1926:RS0036753`, 1Ob375/26; 3Ob50/80; 3Ob34/87; 1987-06-17): »Eine in einem Besitzstörungsstreit gemäß § 458 ZPO erlassene einstweilige Verfügung wird durch ein von den Parteien vereinbartes Ruhen des Verfahrens wirkungslos. Der auf Grund der einstweiligen Verfügung erwirkten Exekution kann die Vereinbarung auf das Ruhen des Verfahrens mittels Klage nach § 35 EO entgegensetzt werden.« Einordnung: Eine nach § 458 erlassene einstweilige Verfügung wird durch ein von den Parteien vereinbartes Ruhen des Verfahrens wirkungslos; modelliert in `fortbestandDerVerfuegungBeiRuhen`.
* § 458, OGH **RS0041640** (`ECLI:AT:OGH0002:1952:RS0041640`, 1Ob715/52; 2Ob452/49; 1952-09-03): »Einstweilige Vorkehrungen sind auch nach Erlassung des Endbeschlusses bis zu dessen Rechtskraft zulässig. Derartige Vorkehrungen sind abgesondert anfechtbar (Spruch 215).« Einordnung: Einstweilige Vorkehrungen sind auch nach Erlassung des Endbeschlusses bis zu dessen Rechtskraft zulässig und abgesondert anfechtbar; modelliert in `einstweiligeVorkehrungAnordenbar` (Zeitpunkt `nachEndbeschlussBisRechtskraft`), siehe die Spannung zu § 458 Satz 1.
* § 458, OGH **RS0107697** (`ECLI:AT:OGH0002:1997:RS0107697`, 3Ob4/97b; 5Ob81/98t; 7Ob164/01w; 4Ob172/03b; 3Ob156/06x; 8Ob95/25s; 3Ob51/26k; 2026-04-29): »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält. Wird sie nicht rechtzeitig prolongiert, ist das Gericht verpflichtet, sie rechtzeitig abzurufen.« Einordnung: Eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält, und ist bei fehlender Prolongation rechtzeitig abzurufen; modelliert in `bankgarantieAlsSicherheitGeeignet` (die Pflicht zum Abruf nicht).
* § 458, OGH **RS0114383** (`ECLI:AT:OGH0002:2000:RS0114383`, 3Ob184/00f; 2Ob10/01m; 1Ob23/01s; 3Ob95/19w; 10Ob68/24h; 2025-04-24): »Der im Besitzstörungsverfahren erwirkte Rechtsschutz erlischt erst, wenn eine gegenteilige rechtskräftige petitorische Entscheidung vorliegt, die den Oppositionsgrund gemäß § 35 EO bildet. Wie eine petitorische Entscheidung in diesem Sinne ist auch eine zur Duldung des ursprünglich "besitzstörenden Verhaltens" verpflichtende Entscheidung im außerstreitigen Mietrechtsverfahren nach den §§ 8 Abs 2, 37 Abs 1 Z 5 MRG anzusehen. Das vollständige Erlöschen des im Besitzstörungsverfahren festgestellten Anspruchs kann aber im Verfahren um das Recht nur dann bewirkt werden, wenn ein spiegelgleiches Vollrecht festgestellt wird.« Einordnung: Der im Besitzstörungsverfahren erwirkte Rechtsschutz erlischt erst bei einer gegenteiligen rechtskräftigen petitorischen Entscheidung, die den Oppositionsgrund nach § 35 EO bildet; das vollständige Erlöschen setzt zudem ein festgestelltes spiegelgleiches Vollrecht voraus; modelliert in `provisorischerBesitzschutzDauert` (Eingabe `spiegelgleichesVollrecht`).
* § 459, OGH **RS0000886** (`ECLI:AT:OGH0002:1963:RS0000886`, 3Ob95/63; 3Ob57/64; 3Ob108/64 (3Ob109/64); 3Ob153/65; 3Ob28/67; 3Ob59/69; 3Ob63/71; 3Ob148/81; 3Ob29/82; 2Ob10/01m; 2001-03-15): »Bei Besitzstörungen kann nicht verlangt werden, daß bereits in der Klage konkrete Störungen und Eingriffshandlungen im Einzelnen vollständig aufgezählt werden, weil es sonst die beklagte Partei in der Hand hätte, durch Setzung immer neuer Störungen den auf einzelne Unterlassungen abgestellten Exekutionstitel unwirksam zu machen. Der Exekutionstitel knüpft zwar an eine konkrete Besitzstörungshandlung an, wehrt aber jede besitzstörende Handlung ab. Die Worte "derartige" Handlungen sind nicht wörtlich auszulegen, sie können nach Sinn und Zweck der Besitzstörungsklage nur so verstanden werden, daß alle Handlungen, durch welche in gleicher oder ähnlicher Weise der Besitz gestört wird, zu unterlassen sind (vgl EvBl 1955 Nr 314, 6 Ob 7/60 ua).« Einordnung: In der Klage müssen die Störungen und Eingriffshandlungen nicht im Einzelnen vollständig aufgezählt werden, der Exekutionstitel wehrt jede gleiche oder ähnliche besitzstörende Handlung ab; modelliert in `vollstaendigeAufzaehlungDerStoerungenErforderlich` (nur für die Besitzstörungsklage, sonst `nichtGeregelt`).
* § 459, OGH **RS0010259** (`ECLI:AT:OGH0002:1985:RS0010259`, 3Ob63/85; 10Ob68/24h; 2025-04-24): »Der provisorische Besitzschutz endet erst mit der rechtskräftigen Entscheidung im Streit über das Recht.« Einordnung: Der provisorische Besitzschutz endet erst mit der rechtskräftigen Entscheidung im Streit über das Recht; modelliert in `provisorischerBesitzschutzDauert`.
* § 459, OGH **RS0037411** (`ECLI:AT:OGH0002:1993:RS0037411`, 3Ob505/94; 4Ob69/95; 8ObA285/01x; 10Ob68/24h; 2025-04-24): »Stehen der Schaffung eines Doppeltitels weder Streitanhängigkeit noch Rechtskraft entgegen, kann die Klage nicht wegen fehlenden Rechtsschutzbedürfnisses zurückgewiesen werden.« Einordnung: Stehen der Schaffung eines Doppeltitels weder Streitanhängigkeit noch Rechtskraft entgegen, kann die Klage nicht wegen fehlenden Rechtsschutzbedürfnisses zurückgewiesen werden; allgemeines Prozessrecht, nicht modelliert.
* § 459, OGH **RS0041257** (`ECLI:AT:OGH0002:1952:RS0041257`, 1Ob742/51; 2Ob752/50; 1Ob990/53; 3Ob480/59; 4Ob301/89; 1989-09-26): »Eine Leistungsfrist ist nur für Urteile und Endbeschlüsse vorgeschrieben, nicht aber für sonstige Beschlüsse.« Einordnung: Eine Leistungsfrist ist nur für Urteile und Endbeschlüsse vorgeschrieben, nicht für sonstige Beschlüsse; modelliert in `erfuellungsfristZuBestimmen`.
* § 459, OGH **RS0041645** (`ECLI:AT:OGH0002:1965:RS0041645`, 6Ob155/65; 4Ob558/82; 3Ob505/94; 8Ob24/13g; 10Ob68/24h; 2025-04-24): »Mit dem Endbeschluss wird nur über die Frage des einstweiligen Besitzes entschieden, die spätere Geltendmachung des Rechtes zum Besitz und der davon abhängigen Ansprüche im petitorischen Wege wird dadurch nicht ausgeschlossen.« Einordnung: Der Endbeschluss entscheidet nur über den einstweiligen Besitz und schließt die spätere Geltendmachung des Rechts zum Besitz im petitorischen Weg nicht aus; modelliert in `spaetereGeltendmachungGehindert`.
* § 459, OGH **RS0041648** (`ECLI:AT:OGH0002:1985:RS0041648`, 3Ob63/85; 6Ob325/97f; 10Ob68/24h; 2025-04-24): »Durch den Endbeschluß soll der vor der Störung vorhandene tatsächliche Besitzstand bis zur rechtskräftigen Entscheidung des Sachverhaltes aufrecht erhalten bzw im Falle einer schon vollzogen eigenmächtigen Änderung wiederhergestellt werden und zwar unabhängig davon, ob dem im Besitzstreit sachfälligen "Störer" etwa ein "Recht" zur Vornahme der "Störung" gehabt hätte. Daß so im Besitzstörungsstreit das vielleicht "schwächere" Recht - wenn auch nur vorläufig - über das vielleicht "stärkere" Recht triumphiert, liegt im Wesen des österreichischen Besitzstörungsverfahrens.« Einordnung: Der Endbeschluss soll den vor der Störung vorhandenen tatsächlichen Besitzstand bis zur rechtskräftigen Entscheidung aufrechterhalten oder wiederherstellen, unabhängig von einem ‚Recht‘ des Störers; modelliert in `inhaltDesEndbeschlusses`.
* § 459, OGH **RS0041887** (`ECLI:AT:OGH0002:1994:RS0041887`, 9ObA100/94; 1994-07-13): »Die Bestimmung des § 461 Abs 2 ZPO über die Anmeldung der Berufung gilt im Rekursverfahren - mit der ausdrücklichen Ausnahme des § 459 ZPO in Verbindung mit § 417a ZPO für das Besitzstörungsverfahren - nicht.« Einordnung: Die Anmeldung der Berufung nach § 461 Abs 2 gilt im Rekursverfahren nicht, ausgenommen im Besitzstörungsverfahren durch § 459 in Verbindung mit § 417a; modelliert in `anmeldungImRekursverfahren`.

Gelesen und als nicht einschlägig gestrichen: Rechtssätze zum materiellen Besitzrecht ohne Bezug zum Verfahren nach §§ 454 bis 459 (Parken, Abstellen eines Wohnmobils und Begriff der Besitzstörung: RS0127922, RS0127923, RS0127924; Wiederholungsgefahr bei Unterlassungserklärung: RWN0000032; Aktivlegitimation der Eigentümergemeinschaft für Parkflächen: RFE0000168); Rechtssätze zum Exekutionsrecht und zu Folgeverfahren (Interessenklage nach § 368 EO: RS0004820; Oppositionsklage: RS0001386; Rechtszugbeschränkung im Exekutionsverfahren: RS0002311; Exekutionsantrag bei petitorischer Abweisung: RS0001189; Löschungsklage und Räumungsverpflichtung: RS0032970); Rechtssatz zur Streitanhängigkeit einer Unterlassungsklage aus dem Eheband (RS0039401).

## Spannungen

### Einstweilige Vorkehrungen auch nach dem Endbeschluss
**Art:** Ergänzung

**Wortlaut:** § 458 Satz 1 ZPO (`NOR12020599`): „Der Richter kann während der Verhandlung die Anwendung einer oder mehrerer der im Gesetze über das Executions- und Sicherungsverfahren zugelassenen einstweiligen Vorkehrungen anordnen, sofern dies zur Abwendung der dringenden Gefahr widerrechtlicher Beschädigung, zur Verhütung von Gewaltthätigkeiten oder zur Hintanhaltung eines unwiederbringlichen Schadens nöthig erscheint.“

**Rechtsprechung:** OGH RS0041640: »Einstweilige Vorkehrungen sind auch nach Erlassung des Endbeschlusses bis zu dessen Rechtskraft zulässig. Derartige Vorkehrungen sind abgesondert anfechtbar (Spruch 215).«

**Modell:** `einstweiligeVorkehrungAnordenbar` kennt den Zeitpunkt nach dem Endbeschluss bis zu dessen Rechtskraft (`Zeitpunkt458.nachEndbeschlussBisRechtskraft`) und behandelt ihn wie die Verhandlung; nach dem Wortlaut allein (‚während der Verhandlung‘) wäre er nicht erfasst. `vorkehrung458_beispiele` zeigt beide Zeitpunkte.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Rechtsnatur der Klagefrist und Regel der Verschiebung (§ 454 Abs 1):** Der Text sagt nur, die Klage sei „innerhalb dreißig Tagen anhängig zu machen“; ob eine materiellrechtliche Präklusivfrist oder eine Verfahrensfrist vorliegt, sagt er nicht. Das Landesgericht (zweite Instanz, RKL0000140) nimmt eine materiellrechtliche Präklusivfrist an (dann `Regel.zivilrecht`, Art 5 EuFrÜb), als Verfahrensfrist der ZPO gälte `Regel.zpo126`. Das Modell entscheidet das nicht: Die Regel ist eine Eingabe ohne Standardwert (`besitzstoerungsklageFristEnde`), und `klagefrist_regeln_unterscheiden` zeigt an einem Ende auf dem Karfreitag, dass die Antwort an ihr hängt. Der Rechtssatz ist kein OGH-Rechtssatz.
* **Beginn der Frist (§ 454 Abs 1):** Maßgeblich ist die Kenntnis des Klägers von der Störung; der Tag der Kenntnis zählt nicht mit (`klagefrist_beispiel`). Ob die Kenntnis fahrlässig verfehlt werden kann, sagt der Text nicht, das Modell nimmt den Kenntnistag als Eingabe.
* **„Sogleich“ und „das Erforderliche“ (§ 456):** Der Text sagt nicht, welche Verfügung erforderlich ist; das Modell bildet nur die Befugnis ohne Anhörung des Gegners ab (`verbotSogleichOhneGegner`).
* **„Sogleich“ im § 459 Satz 1:** Wie in § 456 sagt der Text nicht, wie lange nach Schluss der Verhandlung noch „sogleich“ ist, und ordnet für eine spätere Entscheidung keine Wirkung an (Ordnungsvorschrift). Das Modell trennt die Form (Beschluss statt Urteil: `ausgeschlossen` für das Urteil) von „sogleich“, einer Wertung der Eingabe; wird sie verfehlt, ist der Ausgang ‚nicht geregelt‘ (`entscheidungSogleichAlsEndbeschluss`, `endbeschluss459_beispiele`).
* **Ende des provisorischen Besitzschutzes (RS0010259, RS0114383):** ‚Erst‘ nennt eine notwendige Bedingung (ohne gegenteilige petitorische Entscheidung dauert der Schutz); ob er danach endet, hängt nach dem Schlusssatz von RS0114383 an einem festgestellten spiegelgleichen Vollrecht, einer Wertung der Eingabe (`provisorischerBesitzschutzDauert`, `besitzschutz_beispiele`).
* **„Nötig erscheint“ (§ 458 Satz 1) und „angemessen“ (Satz 2):** Wertungen der Eingabe (`einstweiligeVorkehrungAnordenbar`, `sicherstellungAlsBedingung`).
* **„Kann … abhängig gemacht werden“ (§ 458 Satz 2):** Ob die Sicherstellung auch bei Verzicht der Gegenseite verlangt werden kann, sagt der Text nicht; das Modell bildet nur die Befugnis ab.
* **Anmeldung nach § 417a (§ 459 Satz 6):** „Sinngemäß“ lässt offen, welche Teile des § 417a gelten; das Modell überträgt die Voraussetzungen und die Frist unverändert (`gekuerzteAusfertigungDesEndbeschlussesZulaessig`).

## Befunde

Das Modul `Besitzstoerung454` bildet § 454 bis § 459 in 28 Definitionen und Typen ab; alle Sätze sind ohne `sorry` bewiesen. Die Befunde im Einzelnen:

* **Klagefrist (`klagefrist_beispiel`, `klagefrist_ueber_feiertage`, `klagefrist_regeln_unterscheiden`):** Bei Kenntnis am 11. 11. 2026 endet die Frist von dreißig Tagen am 11. 12. 2026 (am 11. 12. rechtzeitig, am 12. 12. verspätet); bei Kenntnis am 25. 11. 2026 fällt das rechnerische Ende auf den Feiertag 25. 12., die Frist endet nach Feiertag, Stefanitag und Sonntag am Montag, 28. 12. 2026, und am 29. 12. ist die Klage verspätet (beide Beispiele nach `Regel.zivilrecht` und `Regel.zpo126` gleich). Bei Kenntnis am 4. 3. 2026 ist das rechnerische Ende der Karfreitag, 3. 4. 2026: Nach `Regel.zpo126` endet die Frist am 7. 4. 2026, nach `Regel.zivilrecht` am 3. 4. (Karfreitag kein freier Tag), am 7. 4. (freier Tag) oder, solange das offen ist, dazwischen; eine Klage am 7. 4. ist danach `ja`, `nein` oder `offen`.
* **Geltung und Bezeichnung (`geltung454_beispiele`, `bezeichnung454_beispiele`):** Die besonderen Bestimmungen gelten für Sachen und Rechte, wenn das Begehren nur auf den letzten Besitzstand geht und die Klage fristgerecht ist; ist die Fristwahrung offen, bleibt es offen. Schriftlich überreichte Klagen sind von außen als Besitzstörungsklagen zu bezeichnen.
* **Dringlichkeit und Verbot (`verbot455_456_beispiele`, `verbot_ohne_gegner_unabhaengig`):** Das Verbot nach §§ 340 bis 342 ABGB ergeht ohne Einvernehmung des Gegners; ob der Gegner vorher angehört wurde, ändert am Ergebnis nichts.
* **Verhandlungsgegenstand (`erorterung457_beispiele`):** Erörtert werden nur Besitzstand und Störung (bei der Klage gegen einen Mitbesitzer auch die Entziehung des Besitzes); Recht zum Besitz, Titel, Redlichkeit und Entschädigung sind ausgeschlossen.
* **Einstweilige Vorkehrungen (`vorkehrung458_beispiele`, `vorkehrung_monoton`):** Die Anordnung setzt eine der drei Gefahren und eine zugelassene Zeit voraus; die Notwendigkeit und die Angemessenheit der Sicherstellung sind Wertungen. Aus der Rechtsprechung: kein Revisionsrekurs, Wegfall der Verfügung bei vereinbartem Ruhen, keine Exekution aus dem nicht rechtskräftigen Endbeschluss bei gesicherter Unterlassung, Bankgarantie ohne zusätzliche Bedingungen und Effektivklausel.
* **Endbeschluss (`endbeschluss459_beispiele`, `gekuerzt459_beispiele`, `besitzschutz_beispiele`):** Der Endbeschluss ergeht als Beschluss (nicht als Urteil) und sogleich nach geschlossener Verhandlung (‚sogleich‘ ist eine Wertung, bei Verfehlung `nichtGeregelt`) und beschränkt sich auf eine einstweilige Norm, eine Untersagung oder Sicherstellung; er hindert die spätere Geltendmachung des Rechts nicht, enthält eine gedrängte Sachverhaltsdarstellung und eine Leistungsfrist. Die gekürzte Ausfertigung folgt § 417a: Bei Verkündung am 14. 12. 2026 in Anwesenheit beider Parteien und ohne Anmeldung ist die Abgabe bis zum 28. 12. 2026 rechtzeitig, am 29. 12. nicht mehr.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, Voraussetzung feststehend verfehlt oder Verbot = `ausgeschlossen`, ‚Norm schweigt‘ = `nichtGeregelt`.
* Die Regel der Verschiebung der Klagefrist ist eine Eingabe ohne Standardwert (`Regel.zivilrecht` nach dem Landesgericht RKL0000140, kein OGH-Rechtssatz, oder `Regel.zpo126`); der Tag der Kenntnis zählt nicht mit.
* Der Schutz nach dem Besitzstörungsverfahren dauert ohne gegenteilige petitorische Entscheidung; mit ihr hängt das Ende an der Wertung `spiegelgleichesVollrecht` (RS0114383).
* ‚Nötig erscheint‘, ‚angemessen‘, ‚sogleich‘ (§ 459 Satz 1), das spiegelgleiche Vollrecht und die Fristwahrung sind Wertungen der Eingabe; das Modell setzt keinen Standardwert (offene Eingaben bleiben `offen`).
* Einstweilige Vorkehrungen sind auch nach dem Endbeschluss bis zu dessen Rechtskraft zulässig (OGH RS0041640).
* Für die gekürzte Ausfertigung des Endbeschlusses gelten die Voraussetzungen des § 417a unverändert.

## Nicht modelliert

Nicht abgebildet sind das materielle Besitzrecht (Begriff der Besitzstörung, Eigenmacht, Wiederherstellungsanspruch: RES0000134, RLE0000037, RWZ0000230), die Fortsetzung des Verfahrens nach einer Unterbrechung (RKL0000140), der Vollzug der einstweiligen Vorkehrungen nach der Exekutionsordnung (RS0005053), das Rechtsmittelrecht zu einstweiligen Verfügungen (RS0005110), die Streitanhängigkeit beim Doppeltitel (RS0037411) und der Abruf einer Bankgarantie bei fehlender Prolongation (RS0107697).

* @nicht-modelliert p457/abs1/satz2: Anmerkung des Rechtsinformationssystems („Abs. 2 aufgehoben“), keine Rechtsnorm und kein Inhalt zum Abbilden.

## Mutationstest

Prüfung mit `tools/mutiere.py` (18. Dezember 2026, `-j 2`): 64 Mutanten, 62 gültig, 62 getötet, 0 überlebt, 2 ungültig (Fehler in einer Definition; zählen nicht).
* **Sätze ohne brechenden Mutanten (3 von 11):** `verbot_ohne_gegner_unabhaengig`, `erorterung457_beispiele`, `vorkehrung_monoton`. Jeder ist durch mindestens einen Handmutanten gebrochen (gezielte Handmutanten, siehe unten).
* **Definitionen ohne Killer (0):** –
* **Definitionen ohne gültigen Mutanten (3, Stand des ersten Laufs; `klageFristgerecht` auch im Nachlauf):** `klageFristgerecht`, `erorterbarInVerhandlung`, `inhaltDesEndbeschlusses`. Dafür Handmutanten (Konstruktoren `Ausgang`, Wertungen, Bool-Literale tauschen; offene Wertungen entscheiden; Zweige und Literale ändern), siehe unten: alle gebildet, gültig und getötet, 0 überlebt.
* **Überlebende (0):** –
* **Gezielte Handmutanten (22 des ersten Laufs, alle gültig und getötet; zu den nach dem Review geänderten Definitionen siehe den Nachlauf):**
  * `verbotSogleichOhneGegner`: Anhörung wirksam; Anhörung nötig: bricht `verbot455_456_beispiele`, `verbot_ohne_gegner_unabhaengig`.
  * `erorterbarInVerhandlung`: Besitzstand nicht geregelt; Störung ausgeschlossen; Entziehung nicht geregelt; Recht besteht; Titel nicht geregelt; Redlichkeit besteht; Entschädigung nicht geregelt; anderes ausgeschlossen: bricht `erorterung457_beispiele`.
  * `inhaltDesEndbeschlusses`: Norm nicht geregelt; Untersagung ausgeschlossen; Sicherstellung nicht geregelt; Recht besteht; anderes ausgeschlossen: bricht `endbeschluss459_beispiele`.
  * `klageFristgerecht`: Klagetag plus eins; Klagetag minus eins; Kenntnis plus eins: bricht `klagefrist_beispiel`, `klagefrist_ueber_feiertage`.
  * `einstweiligeVorkehrungAnordenbar`: offen als nicht geregelt; offen als besteht: bricht `vorkehrung458_beispiele`, `vorkehrung_monoton`.
  * `sicherstellungAlsBedingung`: offen als nicht geregelt; offen als besteht: bricht `vorkehrung458_beispiele`, `vorkehrung_monoton`.

* **Nachlauf nach dem Review (18. Dezember 2026, `tools/mutiere.py --def besitzstoerungsklageFristEnde --def klageFristgerecht --def vollstaendigeAufzaehlungDerStoerungenErforderlich --def entscheidungSogleichAlsEndbeschluss --def provisorischerBesitzschutzDauert`, `-j 2`):** Diese fünf Definitionen wurden nach dem Review geändert (Eingabe `Regel` der Klagefrist, Eingabe zur Besitzstörungsklage, ‚sogleich‘ als Wertung, Wertung `spiegelgleichesVollrecht`): 12 Mutanten, 9 gültig, 9 getötet, 0 überlebt, 3 ungültig (Fehler in einer Definition; zählen nicht); `klageFristgerecht` hat keinen gültigen Mutanten, die anderen haben je einen Killer. Gezielte Handmutanten dazu (alle gültig und getötet): `klageFristgerecht`: Klagetag und Kenntnistag vertauscht; Ergebnis verneint; Regel fest `Regel.zpo126`: bricht `klagefrist_beispiel`, `klagefrist_ueber_feiertage`, `klagefrist_regeln_unterscheiden`. `besitzstoerungsklageFristEnde`: Regel fest `Regel.zivilrecht` (der Mutant, den das Review nannte): bricht `klagefrist_regeln_unterscheiden`. `entscheidungSogleichAlsEndbeschluss`: Urteil wie Beschluss behandelt; ‚sogleich‘ `nein` als `ausgeschlossen`: bricht `endbeschluss459_beispiele`. `provisorischerBesitzschutzDauert`: offen als `nichtGeregelt`; kein spiegelgleiches Vollrecht als `besteht`; ja als `besteht`; Wertung schon ohne Entscheidung gelesen: bricht `besitzschutz_beispiele`, `besitzschutz_monoton`, `besitzschutz_ohne_entscheidung_unabhaengig`. Die Sätze ohne brechenden Mutanten des Nachlaufs (`besitzschutz_monoton` unter den neuen) sind durch die Handmutanten gebrochen. `vollstaendigeAufzaehlungDerStoerungenErforderlich`: Werkzeug-Mutanten gültig und getötet (`endbeschluss459_beispiele`).

**Frühjahr 2020:** Die Zeit vom 22. März bis 30. April 2020 wird nach § 2 1. COVID-19-JuBG nicht eingerechnet (`Grundlagen.HemmungFruehjahr2020`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 454 bis 459 ZPO, OGH RS0013380, RS0010311, RS0004673, RS0005596, RS0036753, RS0041640, RS0107697, RS0114383, RS0000886, RS0010259, RS0041257, RS0041645, RS0041648, RS0041887 | `klagefrist_beispiel`, `klagefrist_ueber_feiertage`, `geltung454_beispiele`, `bezeichnung454_beispiele`, `verbot455_456_beispiele`, `verbot_ohne_gegner_unabhaengig`, `erorterung457_beispiele`, `vorkehrung458_beispiele`, `vorkehrung_monoton`, `endbeschluss459_beispiele`, `gekuerzt459_beispiele`

namespace AustrianLawLean.ZPO.Besitzstoerung454

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende kalender2026 kalender2026Mit)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Geltungsbereich und Frist (§ 454) -/

/-- Das Ende der Frist von dreißig Tagen, binnen der die Besitzstörungsklage anhängig zu machen ist, nachdem der Kläger von der Störung Kenntnis erlangte: Der Tag der Kenntnis zählt nicht mit. Die **Regel `r`
    der Verschiebung** auf einen Werktag ist eine Eingabe ohne Standardwert, denn der Text sagt dazu nichts (er nennt nur „innerhalb dreißig Tagen anhängig zu machen“): Ein Landesgericht (zweite Instanz, RKL0000140,
    kein OGH-Rechtssatz) nennt die Frist eine ‚materiellrechtliche Präklusivfrist‘, dann gilt die Voreinstellung des Zivilrechts `Regel.zivilrecht` (Art 5 EuFrÜb, der Karfreitag ist dort eine offene Wertung des
    Kalenders); als Verfahrensfrist der ZPO wäre es `Regel.zpo126` (§ 126 Abs 2 ZPO, der Karfreitag ist dort frei). Der Unterschied zeigt sich an einem Ende auf dem Karfreitag (Satz `klagefrist_regeln_unterscheiden`).
    * @key p454/abs1/satz1 -/
def besitzstoerungsklageFristEnde (r : Regel) (k : Fristkalender) (kenntnisDerStoerung : Tag) : Ende := AustrianLawLean.Grundlagen.HemmungFruehjahr2020.ende r k kenntnisDerStoerung (kenntnisDerStoerung + 30)

/-- Ob die Klage am Tag `klageAm` binnen der Frist anhängig gemacht wurde, nach der Regel `r` (siehe `besitzstoerungsklageFristEnde`): `ja` bis zum frühesten möglichen Fristende, `nein` danach, dazwischen `offen`.
    * @key p454/abs1/satz1 -/
def klageFristgerecht (r : Regel) (k : Fristkalender) (kenntnisDerStoerung klageAm : Tag) : Wertung := (besitzstoerungsklageFristEnde r k kenntnisDerStoerung).rechtzeitig klageAm

/-- **§ 454 Abs 1:** Im Verfahren über Klagen wegen Störung des Besitzstandes bei Sachen und bei Rechten, in welchen das Klagebegehren nur auf den Schutz und die Wiederherstellung des letzten Besitzstandes
    gerichtet ist und welche innerhalb dreißig Tagen anhängig zu machen sind, nachdem der Kläger von der Störung Kenntnis erlangte, haben die besonderen Bestimmungen der §§ 455 bis 460 zu gelten (`besteht`):
    wenn Sache oder Recht betroffen ist, das Begehren nur auf den letzten Besitzstand geht und die Klage fristgerecht (Wertung, `klageFristgerecht`) anhängig gemacht ist; fehlt eine der beiden ersten Voraussetzungen oder ist
    die Frist versäumt, regelt der Absatz nichts (`nichtGeregelt`; die Klage wäre mangels Fristwahrung abzuweisen); ist die Fristwahrung offen, bleibt der Ausgang `offen`.
    * @key p454/abs1/satz1
    * @key p454/abs1/satz2 -/
def besondereBestimmungenDerBesitzstoerungGelten (sacheOderRecht begehrenNurAufLetztenBesitzstand : Bool) (klageFristgerechtAnhaengig : Wertung) : Ausgang :=
  if !(sacheOderRecht && begehrenNurAufLetztenBesitzstand) then .nichtGeregelt else Ausgang.ausWertung klageFristgerechtAnhaengig

/-- **§ 454 Abs 2:** Schriftlich überreichte Klagen sind von außen als Besitzstörungsklagen zu bezeichnen: `besteht`, wenn bezeichnet; ohne Bezeichnung ist die Pflicht verletzt (`ausgeschlossen`); bei
    mündlich zu Protokoll gegebener Klage regelt der Absatz nichts (`nichtGeregelt`).
    * @key p454/abs2 -/
def aeussereBezeichnungAlsBesitzstoerungsklage (schriftlichUeberreicht bezeichnet : Bool) : Ausgang :=
  if !schriftlichUeberreicht then .nichtGeregelt else if bezeichnet then .besteht else .ausgeschlossen

/-- Eine Besitzstörungsklage kann auch bei Mitbesitz gegen den anderen Mitbesitzer erhoben werden, wenn dieser den Besitz ganz an sich zieht (OGH RS0013380) oder durch die Störung in der bisherigen Gebrauchsart den
    Besitz an der gemeinschaftlichen Sache ganz oder teilweise entzieht (RWZ0000240); beides sind Fragen der Besitzstörung zwischen Mitbesitzern; das Modell führt die Entziehung als Gegenstand der Erörterung (siehe `Gegenstand457`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 454 und § 457. -/
def mitbesitzerEntziehtBesitz (zieheBesitzGanzAnSich entziehtGanzOderTeilweise : Bool) : Ausgang :=
  if zieheBesitzGanzAnSich || entziehtGanzOderTeilweise then .besteht else .nichtGeregelt

/-! ## Anberaumung und Verbot (§§ 455, 456) -/

/-- **§ 455:** Bei der Anberaumung der Tagsatzungen und Fristen ist stets auf die Dringlichkeit der Erledigung besonderer Bedacht zu nehmen (`besteht` im Verfahren über Besitzstörungsklagen; sonst regelt die
    Vorschrift nichts).
    * @key p455/t1 -/
def besondererBedachtAufDringlichkeit (imBesitzstoerungsverfahren : Bool) : Ausgang :=
  if imBesitzstoerungsverfahren then .besteht else .nichtGeregelt

/-- **§ 456 Satz 1 und 2:** Auf Grund des in der Klage gestellten Begehrens, im Sinn der §§ 340 bis 342 ABGB ein Verbot zu erlassen, hat der Richter sogleich bei Erledigung der Klage ohne Einvernehmung des Gegners
    das Erforderliche zu verfügen: `besteht` bei einem solchen Begehren; ohne dieses regelt die Vorschrift nichts. Die Verfügung ist das Erforderliche ohne Anhörung: Vor Verfügung ist der Gegner nicht zu hören
    (Satz `verbot_ohne_gegner_unabhaengig`). Die §§ 340 bis 342 ABGB blieben nach der Rechtsprechung neben den einstweiligen Verfügungen der EO aufrechterhalten (OGH RS0010311).
    * @key p456/t1/satz1
    * @key p456/t1/satz2 -/
def verbotSogleichOhneGegner (begehrenAufVerbotNach340bis342Abgb : Bool) (_gegnerVorherAngehoert : Bool) : Ausgang :=
  if begehrenAufVerbotNach340bis342Abgb then .besteht else .nichtGeregelt

/-! ## Gegenstand der Verhandlung (§ 457) -/

/-- Gegenstände, die in der Verhandlung über die Besitzstörungsklage vorkommen können. -/
inductive Gegenstand457 where
  /-- Die Tatsache des letzten Besitzstandes. -/
  | letzterBesitzstand
  /-- Die erfolgte Störung. -/
  | erfolgteStoerung
  /-- Das Recht zum Besitz. -/
  | rechtZumBesitz
  /-- Der Titel des Besitzes. -/
  | titel
  /-- Die Redlichkeit oder Unredlichkeit des Besitzes. -/
  | redlichkeitOderUnredlichkeit
  /-- Etwaige Entschädigungsansprüche. -/
  | entschaedigungsansprueche
  /-- Bei einer Klage gegen einen Mitbesitzer: ob dieser dem Kläger durch die Störung in der bisherigen Gebrauchsart den Besitz an der gemeinschaftlichen Sache ganz oder teilweise entzieht (Rechtssatz RWZ0000240 einer zweiten Instanz). -/
  | entziehungDurchMitbesitzer
  /-- Etwas anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 457 Abs 1 Satz 1:** Die Verhandlung ist auf die Erörterung und den Beweis der Tatsache des letzten Besitzstandes und der erfolgten Störung zu beschränken, alle Erörterungen über das Recht zum Besitz, über Titel,
    Redlichkeit und Unredlichkeit des Besitzes oder über etwaige Entschädigungsansprüche sind auszuschließen: `besteht` für Besitzstand und Störung (und bei Klage gegen einen Mitbesitzer für die Entziehung,
    LG RWZ0000240, zweite Instanz), `ausgeschlossen` für Recht, Titel, Redlichkeit und Entschädigung; für anderes regelt der Satz nichts.
    * @key p457/abs1/satz1 -/
def erorterbarInVerhandlung : Gegenstand457 → Ausgang
  | .letzterBesitzstand => .besteht
  | .erfolgteStoerung => .besteht
  | .entziehungDurchMitbesitzer => .besteht
  | .rechtZumBesitz => .ausgeschlossen
  | .titel => .ausgeschlossen
  | .redlichkeitOderUnredlichkeit => .ausgeschlossen
  | .entschaedigungsansprueche => .ausgeschlossen
  | .anderes => .nichtGeregelt

/-! ## Einstweilige Vorkehrungen (§ 458) -/

/-- Die Gefahr, die eine einstweilige Vorkehrung nach § 458 Satz 1 rechtfertigt. -/
inductive Gefahr458 where
  /-- Dringende Gefahr widerrechtlicher Beschädigung. -/
  | widerrechtlicheBeschaedigung
  /-- Verhütung von Gewalttätigkeiten. -/
  | gewalttaetigkeiten
  /-- Hintanhaltung eines unwiederbringlichen Schadens. -/
  | unwiederbringlicherSchaden
  /-- Eine andere Gefahr. -/
  | andere
  deriving DecidableEq, Repr

/-- Der Zeitpunkt der Anordnung. -/
inductive Zeitpunkt458 where
  /-- Während der Verhandlung. -/
  | waehrendDerVerhandlung
  /-- Nach Erlassung des Endbeschlusses bis zu dessen Rechtskraft (OGH RS0041640). -/
  | nachEndbeschlussBisRechtskraft
  /-- Ein anderer Zeitpunkt. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 458 Satz 1:** Der Richter kann während der Verhandlung die Anwendung einer oder mehrerer der im Gesetz über das Exekutions- und Sicherungsverfahren zugelassenen einstweiligen Vorkehrungen anordnen, sofern
    dies zur Abwendung der dringenden Gefahr widerrechtlicher Beschädigung, zur Verhütung von Gewalttätigkeiten oder zur Hintanhaltung eines unwiederbringlichen Schadens nötig erscheint (Wertung ‚nötig erscheint‘).
    Einstweilige Vorkehrungen sind auch nach Erlassung des Endbeschlusses bis zu dessen Rechtskraft zulässig (OGH RS0041640). Zu anderer Gefahr oder anderer Zeit regelt der Satz nichts.
    * @key p458/t1/satz1 -/
def einstweiligeVorkehrungAnordenbar (z : Zeitpunkt458) (g : Gefahr458) (noetigErscheint : Wertung) : Ausgang :=
  if z == .anderer || g == .andere then .nichtGeregelt else Ausgang.ausWertung noetigErscheint

/-- **§ 458 Satz 2:** Die Erlassung einer derartigen Verfügung kann von der Leistung einer angemessenen Sicherstellung abhängig gemacht werden: `besteht` für eine erlassene Verfügung, wenn die Sicherstellung
    angemessen ist (Wertung `angemessen`); ohne erlassene Verfügung regelt der Satz nichts.
    * @key p458/t1/satz2 -/
def sicherstellungAlsBedingung (verfuegungErlassen : Bool) (angemessen : Wertung) : Ausgang :=
  if !verfuegungErlassen then .nichtGeregelt else Ausgang.ausWertung angemessen

/-- Eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält (OGH RS0107697: `besteht`); sonst regelt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 458 Satz 2. -/
def bankgarantieAlsSicherheitGeeignet (enthaeltZusaetzlicheBedingungen enthaeltEffektivklausel : Bool) : Ausgang :=
  if !enthaeltZusaetzlicheBedingungen && !enthaeltEffektivklausel then .besteht else .nichtGeregelt

/-- Im Besitzstörungsverfahren ist ein Revisionsrekurs unter allen Umständen unzulässig, auch bei Aufhebung einer einstweiligen Verfügung, Ausfolgung einer Sicherheit oder Rechtskraftvorbehalt des Rekursgerichts
    (OGH RS0005596: `ausgeschlossen`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 458. -/
def revisionsrekursImBesitzstoerungsverfahren (imBesitzstoerungsverfahren : Bool) : Ausgang :=
  if imBesitzstoerungsverfahren then .ausgeschlossen else .nichtGeregelt

/-- Eine in einem Besitzstörungsstreit nach § 458 erlassene einstweilige Verfügung wird durch ein von den Parteien vereinbartes Ruhen des Verfahrens wirkungslos (OGH RS0036753): Der Fortbestand der
    Verfügung ist dann `ausgeschlossen`; ohne vereinbartes Ruhen regelt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 458. -/
def fortbestandDerVerfuegungBeiRuhen (ruhenVereinbart : Bool) : Ausgang :=
  if ruhenVereinbart then .ausgeschlossen else .nichtGeregelt

/-- Keine Exekutionsführung auf Grund eines noch nicht rechtskräftigen Endbeschlusses, wenn die damit angestrebte Unterlassung durch eine einstweilige Vorkehrung im Sinn des § 458 gesichert ist (OGH RS0004673:
    `ausgeschlossen`); sonst regelt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 458. -/
def exekutionAufNichtRechtskraeftigenEndbeschluss (endbeschlussRechtskraeftig unterlassungDurchVorkehrungGesichert : Bool) : Ausgang :=
  if !endbeschlussRechtskraeftig && unterlassungDurchVorkehrungGesichert then .ausgeschlossen else .nichtGeregelt

/-! ## Endbeschluss (§ 459) -/

/-- Die Form der Entscheidung. -/
inductive Form459 where
  /-- Ein Beschluss (Endbeschluss). -/
  | endbeschluss
  /-- Ein Urteil. -/
  | urteil
  deriving DecidableEq, Repr

/-- Der Inhalt des Endbeschlusses. -/
inductive Inhalt459 where
  /-- Eine einstweilige Norm für den tatsächlichen Besitzstand. -/
  | einstweiligeNormFuerBesitzstand
  /-- Eine provisorische Untersagung nach §§ 340 bis 343 ABGB. -/
  | untersagung
  /-- Eine provisorische Sicherstellung nach §§ 340 bis 343 ABGB. -/
  | sicherstellung
  /-- Eine Entscheidung über das Recht zum Besitz oder davon abhängige Ansprüche. -/
  | entscheidungUeberDasRecht
  /-- Etwas anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 459 Satz 1 erster Teil:** Die Entscheidung hat sogleich nach geschlossener Verhandlung mittels Beschlusses (Endbeschluss) zu erfolgen. Der Satz hat zwei Teile, die das Modell trennt:
    * **Form:** ‚mittels Beschlusses (Endbeschluss)‘ schreibt die Form vor, ein Urteil ist `ausgeschlossen` (auch bei offener Wertung: Feststehend schlägt offen).
    * **‚Sogleich‘:** ist eine Wertung der Eingabe (wie ‚sogleich‘ in § 456), denn der Text sagt nicht, wie lange nach Schluss der Verhandlung noch ‚sogleich‘ ist, und ordnet für eine spätere Entscheidung keine
      Wirkung an (Ordnungsvorschrift). Bei einem Endbeschluss ist `ja` `besteht`, `offen` `offen`; wird ‚sogleich‘ verfehlt (`nein`), sagt der Satz nichts mehr (`nichtGeregelt`), nicht `ausgeschlossen`: Eine
      verspätete Entscheidung ist deshalb nicht unwirksam.
    * @key p459/t1/satz1 -/
def entscheidungSogleichAlsEndbeschluss (f : Form459) (sogleichNachGeschlossenerVerhandlung : Wertung) : Ausgang :=
  if f == .urteil then .ausgeschlossen else Ausgang.ausWertung sogleichNachGeschlossenerVerhandlung

/-- **§ 459 Satz 1 zweiter Teil und Satz 2:** Die Entscheidung hat sich darauf zu beschränken, eine einstweilige Norm für den tatsächlichen Besitzstand aufzustellen oder provisorisch nach §§ 340 bis 343 ABGB eine
    Untersagung oder Sicherstellung auszusprechen: `besteht` für diese drei Inhalte, `ausgeschlossen` für eine Entscheidung über das Recht zum Besitz oder davon abhängige Ansprüche; für anderen Inhalt regelt der Satz nichts.
    Der Endbeschluss soll den vor der Störung vorhandenen Besitzstand bis zur rechtskräftigen Entscheidung aufrechterhalten oder wiederherstellen, unabhängig von einem ‚Recht‘ des Störers (OGH RS0041648).
    * @key p459/t1/satz1
    * @key p459/t1/satz2 -/
def inhaltDesEndbeschlusses : Inhalt459 → Ausgang
  | .einstweiligeNormFuerBesitzstand => .besteht
  | .untersagung => .besteht
  | .sicherstellung => .besteht
  | .entscheidungUeberDasRecht => .ausgeschlossen
  | .anderes => .nichtGeregelt

/-- **§ 459 Satz 3:** Die spätere gerichtliche Geltendmachung des Rechts zum Besitz und der davon abhängigen Ansprüche wird durch den Endbeschluss nicht gehindert (OGH RS0041645): Das Hindernis ist
    `ausgeschlossen`; ohne ergangenen Endbeschluss regelt der Satz nichts.
    * @key p459/t1/satz3 -/
def spaetereGeltendmachungGehindert (endbeschlussErgangen : Bool) : Ausgang :=
  if endbeschlussErgangen then .ausgeschlossen else .nichtGeregelt

/-- **§ 459 Satz 4:** In der Begründung des Beschlusses ist auch eine gedrängte Darstellung des Sachverhalts zu geben: `besteht`, wenn sie enthalten ist, sonst fehlt sie (`ausgeschlossen`).
    * @key p459/t1/satz4 -/
def begruendungMitSachverhaltsdarstellung (gedraengteDarstellungEnthalten : Bool) : Ausgang :=
  if gedraengteDarstellungEnthalten then .besteht else .ausgeschlossen

/-- **§ 459 Satz 5:** Die Frist zur Erfüllung der dem Verurteilten auferlegten Verbindlichkeit hat der Richter nach den Umständen des einzelnen Falles zu bestimmen (`besteht`, wenn eine Verbindlichkeit
    auferlegt wird; sonst regelt der Satz nichts). Eine Leistungsfrist ist nur für Urteile und Endbeschlüsse vorgeschrieben, nicht für sonstige Beschlüsse (OGH RS0041257: `ausgeschlossen`).
    * @key p459/t1/satz5 -/
def erfuellungsfristZuBestimmen (art : Form459) (verbindlichkeitAuferlegt : Bool) (sonstigerBeschluss : Bool) : Ausgang :=
  if sonstigerBeschluss then .ausgeschlossen
  else if verbindlichkeitAuferlegt && (art == .endbeschluss || art == .urteil) then .besteht else .nichtGeregelt

/-- Der Besitzschutz im Besitzstörungsverfahren ist ein provisorischer Schutz, der erst mit der rechtskräftigen Entscheidung im Streit über das Recht endet (OGH RS0010259, RS0114383). Der Rechtssatz nennt ‚erst‘
    (eine notwendige Bedingung) und fügt an, RS0114383: »Das vollständige Erlöschen des im Besitzstörungsverfahren festgestellten Anspruchs kann aber im Verfahren um das Recht nur dann bewirkt werden, wenn ein spiegelgleiches Vollrecht festgestellt wird.« Daher:
    * Ohne gegenteilige rechtskräftige petitorische Entscheidung `besteht` der Schutz.
    * Mit ihr ist ein Ende nur bei einem festgestellten spiegelgleichen Vollrecht anzunehmen (Wertung `spiegelgleichesVollrecht`): `ja` ist `ausgeschlossen`, `offen` bleibt `offen`.
    * Ohne spiegelgleiches Vollrecht (`nein`) sagt der Rechtssatz nur, dass das vollständige Erlöschen nicht bewirkt wird, nicht, wie weit der Schutz dann noch reicht: `nichtGeregelt`.
    Die Wertung wird nur gelesen, wenn eine petitorische Entscheidung vorliegt (Satz `besitzschutz_ohne_entscheidung_unabhaengig`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 459. -/
def provisorischerBesitzschutzDauert (gegenteiligeRechtskraeftigePetitorischeEntscheidung : Bool) (spiegelgleichesVollrecht : Wertung) : Ausgang :=
  if !gegenteiligeRechtskraeftigePetitorischeEntscheidung then .besteht
  else match spiegelgleichesVollrecht with
    | .ja => .ausgeschlossen
    | .offen => .offen
    | .nein => .nichtGeregelt

/-- Bei Besitzstörungen kann nicht verlangt werden, dass bereits in der Klage konkrete Störungen und Eingriffshandlungen im Einzelnen vollständig aufgezählt werden (OGH RS0000886: Die Aufzählung ist
    `ausgeschlossen` als Erfordernis, ob sie vollständig ist oder nicht); der Rechtssatz gilt für die Klage ‚bei Besitzstörungen‘, für andere Klagen regelt er nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 459. -/
def vollstaendigeAufzaehlungDerStoerungenErforderlich (besitzstoerungsklage : Bool) : Ausgang :=
  if besitzstoerungsklage then .ausgeschlossen else .nichtGeregelt

/-- **§ 459 Satz 6:** § 417a gilt sinngemäß: Das Modell überträgt die Voraussetzungen und die Frist der gekürzten Abfassung unverändert auf den Endbeschluss (`Urteilsfaellung412.gekuerzteAusfertigungZulaessig`).
    * @key p459/t1/satz6 -/
def gekuerzteAusfertigungDesEndbeschlussesZulaessig (k : Fristkalender) (inAnwesenheitBeiderVerkuendet keineAnmeldungRechtzeitig : Bool) (ablaufDerAnmeldefrist abgabeAm : Tag) : Ausgang :=
  AustrianLawLean.ZPO.Urteilsfaellung412.gekuerzteAusfertigungZulaessig k inAnwesenheitBeiderVerkuendet keineAnmeldungRechtzeitig ablaufDerAnmeldefrist abgabeAm

/-- Die Anmeldung der Berufung nach § 461 Abs 2 gilt im Rekursverfahren nicht, mit der ausdrücklichen Ausnahme des § 459 in Verbindung mit § 417a im Besitzstörungsverfahren (OGH RS0041887): `besteht`
    dort, sonst `ausgeschlossen`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 459 Satz 6. -/
def anmeldungImRekursverfahren (imBesitzstoerungsverfahrenNach417a : Bool) : Ausgang :=
  if imBesitzstoerungsverfahrenNach417a then .besteht else .ausgeschlossen

/-! ## Sätze und Beispiele -/

/-- Die Frist von dreißig Tagen ab Kenntnis (11. 11. 2026): Ende am 11. 12. 2026 (30 Tage, ein Freitag, kein freier Tag); am 11. 12. noch rechtzeitig, am 14. 12. verspätet. -/
theorem klagefrist_beispiel :
    besitzstoerungsklageFristEnde Regel.zivilrecht kalender2026 (tagNr 2026 11 11) = .am (tagNr 2026 12 11) ∧
    klageFristgerecht Regel.zivilrecht kalender2026 (tagNr 2026 11 11) (tagNr 2026 12 11) = .ja ∧
    klageFristgerecht Regel.zivilrecht kalender2026 (tagNr 2026 11 11) (tagNr 2026 12 12) = .nein ∧
    besitzstoerungsklageFristEnde Regel.zpo126 kalender2026 (tagNr 2026 11 11) = .am (tagNr 2026 12 11) := by decide

/-- Fällt das rechnerische Ende auf den 25. 12. 2026 (Feiertag), rückt die materiell-rechtliche Frist auf den nächsten Werktag: bei Kenntnis am 25. 11. 2026 endet die Frist am 25. 12. (Feiertag), damit am Samstag
    26. 12. (frei, Feiertag Stefanitag), Sonntag 27. 12.; sie endet am Montag, 28. 12. 2026. Weil bei Art 5 EuFrÜb offen ist, ob der Karfreitag zählt, hier aber nicht in die Rechnung eingeht, steht das Ende fest. -/
theorem klagefrist_ueber_feiertage :
    besitzstoerungsklageFristEnde Regel.zivilrecht kalender2026 (tagNr 2026 11 25) = .am (tagNr 2026 12 28) ∧
    klageFristgerecht Regel.zivilrecht kalender2026 (tagNr 2026 11 25) (tagNr 2026 12 28) = .ja ∧
    klageFristgerecht Regel.zivilrecht kalender2026 (tagNr 2026 11 25) (tagNr 2026 12 29) = .nein ∧
    besitzstoerungsklageFristEnde Regel.zpo126 kalender2026 (tagNr 2026 11 25) = .am (tagNr 2026 12 28) := by decide

/-- **Der Unterschied der Regeln:** Kenntnis am 4. 3. 2026, das rechnerische Ende ist der Karfreitag, 3. 4. 2026. Nach `Regel.zpo126` (§ 126 Abs 2 ZPO) ist der Karfreitag frei, das Ende rückt über Samstag, Sonntag und den
    Ostermontag auf Dienstag, 7. 4. 2026. Nach `Regel.zivilrecht` (Art 5 EuFrÜb) hängt es von der Wertung zur Notifikation des Karfreitags ab: Gilt er nicht als freier Tag (`kalender2026Mit .nein`), endet die Frist am 3. 4.; gilt
    er (`.ja`), am 7. 4.; bei offener Wertung steht das Ende zwischen beiden (`.offen`). Die Klage am Dienstag, 7. 4., ist also nach `zpo126` rechtzeitig, nach `zivilrecht` ohne freien Karfreitag verspätet und bei offener
    Wertung offen: Das Ergebnis hängt an der Regel, deshalb ist sie keine feste Annahme. -/
theorem klagefrist_regeln_unterscheiden :
    besitzstoerungsklageFristEnde Regel.zpo126 kalender2026 (tagNr 2026 3 4) = .am (tagNr 2026 4 7) ∧
    besitzstoerungsklageFristEnde Regel.zivilrecht (kalender2026Mit .nein) (tagNr 2026 3 4) = .am (tagNr 2026 4 3) ∧
    besitzstoerungsklageFristEnde Regel.zivilrecht (kalender2026Mit .ja) (tagNr 2026 3 4) = .am (tagNr 2026 4 7) ∧
    besitzstoerungsklageFristEnde Regel.zivilrecht kalender2026 (tagNr 2026 3 4) = .offen (tagNr 2026 4 3) (tagNr 2026 4 7) ∧
    klageFristgerecht Regel.zpo126 kalender2026 (tagNr 2026 3 4) (tagNr 2026 4 7) = .ja ∧
    klageFristgerecht Regel.zivilrecht (kalender2026Mit .nein) (tagNr 2026 3 4) (tagNr 2026 4 7) = .nein ∧
    klageFristgerecht Regel.zivilrecht kalender2026 (tagNr 2026 3 4) (tagNr 2026 4 7) = .offen := by decide

/-- Geltung der besonderen Bestimmungen: Sache oder Recht und nur auf den letzten Besitzstand gerichtetes Begehren sind notwendig; die Fristwahrung entscheidet danach (offen bleibt offen). -/
theorem geltung454_beispiele :
    besondereBestimmungenDerBesitzstoerungGelten true true .ja = .besteht ∧ besondereBestimmungenDerBesitzstoerungGelten true true .nein = .nichtGeregelt ∧
    besondereBestimmungenDerBesitzstoerungGelten true true .offen = .offen ∧ besondereBestimmungenDerBesitzstoerungGelten false true .ja = .nichtGeregelt ∧
    besondereBestimmungenDerBesitzstoerungGelten true false .ja = .nichtGeregelt ∧ besondereBestimmungenDerBesitzstoerungGelten false false .offen = .nichtGeregelt := by decide

/-- Die Bezeichnung als Besitzstörungsklage: nur bei schriftlicher Klage geboten. -/
theorem bezeichnung454_beispiele :
    aeussereBezeichnungAlsBesitzstoerungsklage true true = .besteht ∧ aeussereBezeichnungAlsBesitzstoerungsklage true false = .ausgeschlossen ∧
    aeussereBezeichnungAlsBesitzstoerungsklage false true = .nichtGeregelt ∧ aeussereBezeichnungAlsBesitzstoerungsklage false false = .nichtGeregelt ∧
    mitbesitzerEntziehtBesitz true false = .besteht ∧ mitbesitzerEntziehtBesitz false true = .besteht ∧ mitbesitzerEntziehtBesitz false false = .nichtGeregelt := by decide

/-- Dringlichkeit und Verbot. -/
theorem verbot455_456_beispiele :
    besondererBedachtAufDringlichkeit true = .besteht ∧ besondererBedachtAufDringlichkeit false = .nichtGeregelt ∧
    verbotSogleichOhneGegner true false = .besteht ∧ verbotSogleichOhneGegner false false = .nichtGeregelt := by decide

/-- Das Verbot ergeht ohne Einvernehmung des Gegners: Ob der Gegner vorher angehört wurde, ändert am Ergebnis nichts. -/
theorem verbot_ohne_gegner_unabhaengig (b : Bool) :
    verbotSogleichOhneGegner b true = verbotSogleichOhneGegner b false := rfl

/-- Gegenstand der Erörterung: nur Besitzstand und Störung; Recht, Titel, Redlichkeit und Entschädigung sind ausgeschlossen. -/
theorem erorterung457_beispiele :
    erorterbarInVerhandlung .letzterBesitzstand = .besteht ∧ erorterbarInVerhandlung .erfolgteStoerung = .besteht ∧
    erorterbarInVerhandlung .entziehungDurchMitbesitzer = .besteht ∧ erorterbarInVerhandlung .rechtZumBesitz = .ausgeschlossen ∧
    erorterbarInVerhandlung .titel = .ausgeschlossen ∧ erorterbarInVerhandlung .redlichkeitOderUnredlichkeit = .ausgeschlossen ∧
    erorterbarInVerhandlung .entschaedigungsansprueche = .ausgeschlossen ∧ erorterbarInVerhandlung .anderes = .nichtGeregelt := by decide

/-- Einstweilige Vorkehrungen: nur bei einer der drei Gefahren und zu den zugelassenen Zeitpunkten; die Notwendigkeit ist eine Wertung. -/
theorem vorkehrung458_beispiele :
    einstweiligeVorkehrungAnordenbar .waehrendDerVerhandlung .widerrechtlicheBeschaedigung .ja = .besteht ∧
    einstweiligeVorkehrungAnordenbar .waehrendDerVerhandlung .gewalttaetigkeiten .ja = .besteht ∧
    einstweiligeVorkehrungAnordenbar .waehrendDerVerhandlung .unwiederbringlicherSchaden .ja = .besteht ∧
    einstweiligeVorkehrungAnordenbar .nachEndbeschlussBisRechtskraft .gewalttaetigkeiten .ja = .besteht ∧
    einstweiligeVorkehrungAnordenbar .waehrendDerVerhandlung .widerrechtlicheBeschaedigung .offen = .offen ∧
    einstweiligeVorkehrungAnordenbar .waehrendDerVerhandlung .widerrechtlicheBeschaedigung .nein = .nichtGeregelt ∧
    einstweiligeVorkehrungAnordenbar .waehrendDerVerhandlung .andere .ja = .nichtGeregelt ∧
    einstweiligeVorkehrungAnordenbar .anderer .widerrechtlicheBeschaedigung .ja = .nichtGeregelt ∧
    sicherstellungAlsBedingung true .ja = .besteht ∧ sicherstellungAlsBedingung true .offen = .offen ∧ sicherstellungAlsBedingung true .nein = .nichtGeregelt ∧
    sicherstellungAlsBedingung false .ja = .nichtGeregelt ∧
    bankgarantieAlsSicherheitGeeignet false false = .besteht ∧ bankgarantieAlsSicherheitGeeignet true false = .nichtGeregelt ∧
    bankgarantieAlsSicherheitGeeignet false true = .nichtGeregelt ∧
    revisionsrekursImBesitzstoerungsverfahren true = .ausgeschlossen ∧ revisionsrekursImBesitzstoerungsverfahren false = .nichtGeregelt ∧
    fortbestandDerVerfuegungBeiRuhen true = .ausgeschlossen ∧ fortbestandDerVerfuegungBeiRuhen false = .nichtGeregelt ∧
    exekutionAufNichtRechtskraeftigenEndbeschluss false true = .ausgeschlossen ∧ exekutionAufNichtRechtskraeftigenEndbeschluss true true = .nichtGeregelt ∧
    exekutionAufNichtRechtskraeftigenEndbeschluss false false = .nichtGeregelt := by decide

/-- Die Befugnisse zur Anordnung und zur Sicherstellung sind monoton in der Wertung. -/
theorem vorkehrung_monoton (z : Zeitpunkt458) (g : Gefahr458) (v : Bool) :
    Monoton (einstweiligeVorkehrungAnordenbar z g) ∧ Monoton (sicherstellungAlsBedingung v) := by
  constructor <;> (intro w w' h; simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *; cases z <;> cases g <;> cases v <;> cases w <;> cases w' <;> revert h <;> decide)

/-- Der Endbeschluss: Form, Inhalt, Begründung, Frist. -/
theorem endbeschluss459_beispiele :
    entscheidungSogleichAlsEndbeschluss .endbeschluss .ja = .besteht ∧ entscheidungSogleichAlsEndbeschluss .urteil .ja = .ausgeschlossen ∧
    entscheidungSogleichAlsEndbeschluss .endbeschluss .nein = .nichtGeregelt ∧ entscheidungSogleichAlsEndbeschluss .endbeschluss .offen = .offen ∧
    entscheidungSogleichAlsEndbeschluss .urteil .offen = .ausgeschlossen ∧
    inhaltDesEndbeschlusses .einstweiligeNormFuerBesitzstand = .besteht ∧ inhaltDesEndbeschlusses .untersagung = .besteht ∧
    inhaltDesEndbeschlusses .sicherstellung = .besteht ∧ inhaltDesEndbeschlusses .entscheidungUeberDasRecht = .ausgeschlossen ∧
    inhaltDesEndbeschlusses .anderes = .nichtGeregelt ∧
    spaetereGeltendmachungGehindert true = .ausgeschlossen ∧ spaetereGeltendmachungGehindert false = .nichtGeregelt ∧
    begruendungMitSachverhaltsdarstellung true = .besteht ∧ begruendungMitSachverhaltsdarstellung false = .ausgeschlossen ∧
    erfuellungsfristZuBestimmen .endbeschluss true false = .besteht ∧ erfuellungsfristZuBestimmen .urteil true false = .besteht ∧
    erfuellungsfristZuBestimmen .endbeschluss false false = .nichtGeregelt ∧ erfuellungsfristZuBestimmen .endbeschluss true true = .ausgeschlossen ∧
    vollstaendigeAufzaehlungDerStoerungenErforderlich true = .ausgeschlossen ∧ vollstaendigeAufzaehlungDerStoerungenErforderlich false = .nichtGeregelt ∧
    anmeldungImRekursverfahren true = .besteht ∧ anmeldungImRekursverfahren false = .ausgeschlossen := by decide

/-- Der provisorische Besitzschutz (RS0010259, RS0114383): ohne gegenteilige rechtskräftige petitorische Entscheidung `besteht` er; mit ihr endet er nur bei festgestelltem spiegelgleichem Vollrecht (`ausgeschlossen`),
    bleibt bei offener Wertung `offen` und ist ohne spiegelgleiches Vollrecht `nichtGeregelt` (das vollständige Erlöschen wird nicht bewirkt, mehr sagt der Rechtssatz nicht). -/
theorem besitzschutz_beispiele :
    provisorischerBesitzschutzDauert false .nein = .besteht ∧
    provisorischerBesitzschutzDauert true .ja = .ausgeschlossen ∧ provisorischerBesitzschutzDauert true .offen = .offen ∧
    provisorischerBesitzschutzDauert true .nein = .nichtGeregelt := by decide

/-- Ohne gegenteilige rechtskräftige petitorische Entscheidung ist die Wertung zum spiegelgleichen Vollrecht ohne Belang: Der Schutz besteht (kein vorzeitiges Ende, RS0010259 „erst“). -/
theorem besitzschutz_ohne_entscheidung_unabhaengig (w w' : Wertung) :
    provisorischerBesitzschutzDauert false w = provisorischerBesitzschutzDauert false w' := rfl

/-- Der Schutz ist monoton in der Wertung zum spiegelgleichen Vollrecht (Schnittstelle `Grundlagen.WertungSchnittstelle`). -/
theorem besitzschutz_monoton (b : Bool) : Monoton (provisorischerBesitzschutzDauert b) := by
  intro w w' h; simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *; cases b <;> cases w <;> cases w' <;> revert h <;> decide

/-- Die gekürzte Abfassung des Endbeschlusses folgt § 417a: verkündet und keine Anmeldung, Abgabe binnen vierzehn Tagen (14. 12. 2026 plus 14 Tage: 28. 12.); danach ausgeschlossen, ohne Voraussetzungen nichts geregelt. -/
theorem gekuerzt459_beispiele :
    gekuerzteAusfertigungDesEndbeschlussesZulaessig kalender2026 true true (tagNr 2026 12 14) (tagNr 2026 12 28) = .besteht ∧
    gekuerzteAusfertigungDesEndbeschlussesZulaessig kalender2026 true true (tagNr 2026 12 14) (tagNr 2026 12 29) = .ausgeschlossen ∧
    gekuerzteAusfertigungDesEndbeschlussesZulaessig kalender2026 false true (tagNr 2026 12 14) (tagNr 2026 12 28) = .nichtGeregelt := by decide

/-- Frühjahr 2020: Kenntnis am 19. Februar, die 30 Tage enden am 20. März (vor dem Inkrafttreten). Kenntnis am 23. Februar: 40 Tage länger, Montag, 4. Mai. -/
example :
    besitzstoerungsklageFristEnde AustrianLawLean.Grundlagen.Fristende.Regel.zpo126 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 2 19) = .am (AustrianLawLean.AVG.Fristen.tagNr 2020 3 20) ∧
    besitzstoerungsklageFristEnde AustrianLawLean.Grundlagen.Fristende.Regel.zpo126 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 2 23) = .am (AustrianLawLean.AVG.Fristen.tagNr 2020 5 4) := by decide +kernel

end AustrianLawLean.ZPO.Besitzstoerung454
