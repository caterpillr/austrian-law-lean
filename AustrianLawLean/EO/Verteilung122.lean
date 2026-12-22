import AustrianLawLean.EO.Ertraege113
import AustrianLawLean.EO.Einstellung128
import AustrianLawLean.EO.Ediktsdatei71

/-!
# Verteilung der Ertragsüberschüsse (§§ 122, 123, 124, 125, 126, 127 EO)

Das Modul erfasst den Zeitpunkt der Verteilung der Ertragsüberschüsse nach der Verwaltungsrechnung, nach einer Zwischenrechnung oder nach mehreren Rechnungsperioden (§ 122); die Ladung zur Verteilungstagsatzung und ihre Bekanntmachung in der Ediktsdatei (§ 123); die Reihenfolge vor dem betreibenden Gläubiger mit Verwalter, Gebühren, Steuern und wiederkehrenden Leistungen (§ 124); die Tilgung der betriebenen Forderungen mehrerer Gläubiger nach dem Zeitpunkt des § 104, nach Pfandrecht und nach dem Verhältnis (§ 125); die nachstehenden Leistungen und den Rest für den Verpflichteten (§ 126); und die Anmeldung mit § 210 (§ 127). Die Ertragsüberschüsse, die Auslagen, die Zeiträume des § 120 und die Zahlungen nach § 121 kommen aus `Ertraege113` (`ueberschuss121`, `Posten120`, `Auslage120`, `zeitraum120`, `unmittelbar120`, `rangZ5_121`, `zahlungen121`, mit den Mustern `einleitung113` und `posten113`); der Rang über `GBG.Rangordnung.geht_vor` und `Wirkung102.vorrang104`, die Bekanntmachung über `Ediktsdatei71.bekanntmachung71`, die Zählung der Jahre über `Verwalter79.innerhalb80b`, der Abgleich mit § 129 Abs 2 über `Einstellung128.ertragsfall129`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 122 (`NOR40234056`), § 123 (`NOR40233686`), § 124 (`NOR40233687`), § 125 (`NOR40237160`), § 126 (`NOR40234058`), § 127 (`NOR40233688`).

Verweisziel des § 127 Abs 2 Satz 2 (gleiche Gesetzesnummer, sinngemäß gerechnet): § 210 (`NOR40009578`) in `anmeldefristEnde127`, `beruecksichtigungNach127` und `kosten127`. Frühere Fassungen, nur für die Einordnung der Rechtsprechung gelesen: § 127 vom 1. 8. 1989 bis 29. 2. 2008 (`NOR12021050`) und vom 1. 3. 2008 bis 30. 6. 2021 (`NOR40096434`), § 113 vom 1. 3. 2008 bis 30. 6. 2021 (`NOR40096287`).

Zitate:
* **§ 122 EO:**
  * § 122 Satz 1: „Die Verteilung der nach Abzug der unmittelbar berichtigten Auslagen (§ 120) erübrigenden Erträgnisse (Ertragsüberschüsse) hat in der Regel nach Erledigung jeder einzelnen Verwaltungsrechnung stattzufinden.“
  * § 122 Satz 2: „Das Gericht kann jedoch solche Verteilungen beim Vorhandensein hinreichender Zahlungsmittel auf Antrag während des Laufes einer Rechnungsperiode nach einer Zwischenrechnung oder, wenn die Einleitung einer besonderen Verteilungsverhandlung wegen der Geringfügigkeit der jährlichen Ertragsüberschüsse dem Gericht unzweckmäßig erscheint und die Rechte der Gläubiger durch eine solche Aufschiebung nicht leiden, auf Antrag oder von Amts wegen erst nach Verstreichen mehrerer Rechnungsperioden vornehmen.“
* **§ 123 EO:**
  * § 123 Abs 1: „Zur Verteilungstagsatzung sind außer dem Verpflichteten und dem betreibenden Gläubiger alle Personen zu laden, für welche nach den dem Gericht vorliegenden Ausweisen auf der Liegenschaft oder auf den an der Liegenschaft haftenden Rechten zu Geldleistungen verpflichtende Forderungen und Rechte begründet sind.“
  * § 123 Abs 2: „Die Verteilungstagsatzung ist in der Ediktsdatei öffentlich bekannt zu machen.“
* **§ 124 EO:**
  * § 124 Satz 1: „Aus den zur Verteilung gelangenden Ertragsüberschüssen sind nach den in §§ 120 und 121 genannten Forderungen in der nachstehend angegebenen Reihenfolge zu berichtigen:“
  * § 124 Z 1: „die Ansprüche des Verwalters auf Entlohnung und Ersatz der Barauslagen, soweit sie nicht schon durch die gewährten Vorschüsse (§ 113) gedeckt sind;“
  * § 124 Z 2: „die nicht länger als drei Jahre vor Bewilligung der Zwangsverwaltung rückständigen, von der Liegenschaft zu entrichtenden Vermögensübertragungsgebühren und, soweit sie nicht schon im Sinne des § 120 unmittelbar aus den Erträgnissen berichtigt wurden, die im § 120 Abs. 2 Z 1 bezeichneten Steuern und öffentlichen Abgaben samt Verzugszinsen;“
  * § 124 Z 3: „soweit nicht gleichfalls schon deren Berichtigung gemäß § 120 Abs. 2 Z 5 erfolgt ist, die während der Zwangsverwaltung fällig werdenden oder aus dem letzten Jahre vor Bewilligung der Zwangsverwaltung rückständigen Zinsen, Renten, Unterhaltsgelder und sonstigen wiederkehrenden Leistungen aus Forderungen und Rechten, die auf der Liegenschaft sichergestellt sind, einschließlich der im § 120 Abs. 2 Z 5 bezeichneten Kapitalsabschlagszahlungen, in der den Bezugsrechten selbst zukommenden Rangordnung, vorausgesetzt, dass diesen Bezugsrechten der Vorrang vor dem betreibenden Gläubiger gebührt.“
* **§ 125 EO:**
  * § 125 Abs 1 Satz 1: „Die nach Berichtigung dieser Zahlungen verbleibenden Summen sind zur Tilgung der Forderung zu verwenden, zu deren Hereinbringung die Zwangsverwaltung bewilligt worden ist.“
  * § 125 Abs 1 Satz 2: „Beim Vorhandensein mehrerer durch Zwangsverwaltung Exekution führender Gläubiger entscheidet der im § 104 angegebene Zeitpunkt über die Reihenfolge der Tilgung ihrer Forderungen, sofern nicht einzelnen derselben auf Grund eines vorher erworbenen Pfandrechtes der Vorrang gebührt.“
  * § 125 Abs 1 Satz 3: „Der hiernach zurückstehende Gläubiger gelangt zum Zug, wenn sämtliche vorausgehende Forderungen der übrigen betreibenden Gläubiger mit den dreijährigen Zinsen und sonstigen Rückständen, Prozess- und Exekutionskosten getilgt sind.“
  * § 125 Abs 2 Satz 1: „Forderungen, die untereinander in gleicher Rangordnung stehen, sind nach Verhältnis ihrer Gesamtbeträge zu tilgen.“
  * § 125 Abs 2 Satz 2: „Die Forderungen der betreibenden Gläubiger gehen in Bezug auf die Befriedigung aus den Ertragsüberschüssen den länger als drei Jahre rückständigen pfandrechtlich nicht sichergestellten Steuern, Gebühren und öffentlichen Abgaben voraus.“
* **§ 126 EO:**
  * § 126 Satz 1: „Der gemäß §§ 124 und 125 nicht zur Verwendung gelangende Teil der Ertragsüberschüsse ist zur Berichtigung derjenigen im § 124 Z 3 bezeichneten, während der Zwangsverwaltung fällig werdenden oder aus dem letzten Jahre vor deren Bewilligung rückständigen Leistungen zu verwenden, die dem Befriedigungsrecht des betreibenden Gläubigers im Range nachstehen.“
  * § 126 Satz 2: „Ein nach Berichtigung aller dieser Ansprüche erübrigender Rest ist dem Verpflichteten zuzuweisen.“
* **§ 127 EO:**
  * § 127 Abs 1 Satz 1: „Die Ansprüche werden bei der Verteilung nur nach Anmeldung der Gläubiger berücksichtigt.“
  * § 127 Abs 1 Satz 2: „Die Forderungen, zu deren Gunsten die Zwangsverwaltung bewilligt wurde, sind von Amts wegen einzubeziehen.“
  * § 127 Abs 2 Satz 1: „In der Anmeldung ist der beanspruchte, aus den Ertragsüberschüssen zuzuweisende Betrag anzugeben.“
  * § 127 Abs 2 Satz 2: „§ 210 gilt sinngemäß.“
  * Verweisziel § 210 Abs 1 (`NOR40009578`): „Die mit ihren Ansprüchen auf das Meistbot gewiesenen Personen sind bei der Ladung aufzufordern, ihre Ansprüche an Kapital, Zinsen, wiederkehrenden Leistungen, Kosten und sonstigen Nebenforderungen spätestens 14 Tage vor der Tagsatzung anzumelden und die zum Nachweis ihrer Ansprüche dienenden Urkunden, falls sich diese nicht schon bei den Zwangsversteigerungsakten befinden, gleichzeitig in Urschrift oder Abschrift vorzulegen, widrigens ihre Ansprüche bei der Verteilung nur insoweit berücksichtigt würden, als sie sich aus dem Grundbuch als rechtsbeständig und zur Befriedigung geeignet ergeben.“
  * Verweisziel § 210 Abs 2 Satz 1 (`NOR40009578`): „Auch Forderungen, die nach Ablauf der in Abs. 1 genannten Frist, spätestens aber bei der Tagsatzung angemeldet werden, sind bei der Verteilung zu berücksichtigen.“
  * Verweisziel § 210 Abs 2 Satz 2 (`NOR40009578`): „Muss auf Grund der verspäteten Anmeldung die Verhandlung von Amts wegen oder auf Antrag eines anwesenden Gläubigers erstreckt werden, so hat das Exekutionsgericht nach freier Überzeugung (§ 273 ZPO) die Kosten jedes nach § 209 Abs. 2 und 3 zu verständigenden und bei der erstreckten Tagsatzung anwesenden Beteiligten für die Teilnahme an der erstreckten Verhandlung festzusetzen und deren Bezahlung dem säumigen Gläubiger aufzuerlegen.“
* **Frühere Fassungen:**
  * § 127 Abs 2 idF bis 29. 2. 2008 (`NOR12021050`): „Die Anmeldung hat bei Vermeidung des Ausschlusses von der jeweils in Frage stehenden Vertheilung spätestens bei der anberaumten Tagsatzung zu geschehen; sie kann auch schriftlich erfolgen. In der Anmeldung ist der beanspruchte, aus den Ertragsüberschüssen zuzuweisende Betrag anzugeben.“
  * § 113 Abs 2 idF bis 30. 6. 2021 (`NOR40096287`): „Das Exekutionsgericht kann den Verwalter auf seinen Antrag jederzeit ermächtigen, aus den Erträgnissen angemessene Vorschüsse zu entnehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 122 (2 Treffer, beide gelesen), § 123 (1 Treffer, gelesen), § 124 (13 Treffer, die ersten zehn gelesen, die übrigen drei nicht gelesen), § 125 (1 Treffer, gelesen), § 126 (1 Treffer, gelesen), § 127 (6 Treffer, alle gelesen). VwGH und VfGH: nicht abgefragt. Die Fassungen der §§ 122 bis 124 vor dem 1. 7. 2021 (§ 122 und § 124 ab 1. 3. 2008, `NOR40096428`, `NOR40096431`; § 123 ab 1. 7. 2008, `NOR40096430`) stimmen in den Stellen, die die Rechtssätze betreffen, bis auf die Schreibung mit der geltenden überein; ältere Fassungen sind nicht gelesen. Rechtssätze im Wortlaut:
* § 122, OGH **RS0002533** (`ECLI:AT:OGH0002:1989:RS0002533`, 3Ob10/89; 1989-04-12): »Wurde nur eine Tagsatzung zur Verteilung der Ertragsüberschüsse (E-Form 193), nicht aber auch eine zur Erledigung der Verwaltungsrechnung (E-Form 191) anberaumt, dennoch aber über die Verwaltungsrechnung verhandelt, ist der Masseverwalter im Konkurs des Verpflichteten mangels Bekanntgabe dieses zusätzlichen Verhandlungsgegenstandes und der Rechtsfolge des Nichterscheinens iS des § 116 Abs 2 EO nicht gehörig geladen. Daran ändert auch der Umstand nichts, daß der Masseverwalter schriftlich Erinnerungen einbrachte. Als nicht oder jedenfalls nicht gehörig Geladener kann der Masseverwalter vielmehr trotz der Bestimmung des § 117 Abs 2 EO die Entscheidung über die Genehmigung der Verwaltungsrechnung anfechten.« Einordnung: Betrifft die Ladung zur Verhandlung über die Verwaltungsrechnung (§§ 116, 117); für § 122 nur Hintergrund (Verteilung und Rechnung sind getrennte Gegenstände); nicht modelliert.
* § 122, OGH **RS0002611** (`ECLI:AT:OGH0002:1955:RS0002611`, 3Ob670/55; 3Ob73/67; 1967-10-17): »Eine Verteilung von Ertragsüberschüssen bei Vorhandensein hinreichender Zahlungsmittel kann nur dann vor Ablauf einer Rechnungsperiode vorgenommen werden, wenn unzweifelhaft und unbestritten feststeht, daß es sich bei dem vorhandenen Betrag überhaupt um einen Ertragsüberschuß handelt.« Einordnung: Über den Wortlaut des Satzes 2 hinaus (siehe Spannungen), gerechnet in `zeitpunktNach122`.
* § 123, OGH **RS0115269** (`ECLI:AT:OGH0002:2001:RS0115269`, 7Ob45/01w; 3Ob91/12x; 2012-06-14): »Zur Erreichung des Zieles der Zwangsverwaltung, nämlich der Befriedigung der betreibenden Gläubiger, dient die Feststellung und Verteilung der Ertragsüberschüsse, wobei beide Schritte in getrennten Verfahrensabschnitten vor sich gehen. Der Feststellung der Ertragsüberschüsse dient die Rechnungslegung durch den Verwalter, die nach der Genehmigung die Grundlage für die Verteilung der Ertragsüberschüsse bildet. Im Verfahren über die Rechnungslegung sind nur die Parteien des Exekutionsverfahrens, nämlich der Verpflichtete und die betreibenden Gläubiger, sowie der Zwangsverwalter zu beteiligen. Erst dem Verteilungsverfahren sind neben den Parteien des Exekutionsverfahrens, also dem Verpflichteten und den betreibenden Gläubigern, auch die im § 99 Abs 2 EO genannten öffentlichen Organe (Abgabenbehörden) und alle Personen beizuziehen, die auf Geldleistungen aus den Erträgnissen Anspruch zu erheben berechtigt sind, falls ihre Ansprüche nicht unmittelbar befriedigt wurden.« Einordnung: Der letzte Satz geht über den Wortlaut des Abs 1 hinaus (Abgabenbehörden; Berechtigte, soweit nicht unmittelbar befriedigt; siehe Spannungen), gerechnet in `ladungNach123`; die Beteiligten der Rechnungslegung betreffen § 116 und sind hier nicht modelliert.
* § 124, OGH **RS0113915** (`ECLI:AT:OGH0002:2000:RS0113915`, 3Ob317/99k; 2000-07-12): »Aus dem Wortlaut des § 124 Z 3 EO kann nicht entnommen werden, dass die Sicherstellung dieser Ansprüche zur Zeit der Verteilungstagsatzung gegeben sein muss. Aus dem Gesetzeswortlaut geht hervor, dass es in erster Linie auf die Fälligkeit der wiederkehrenden Leistungen ankommt und dass die Forderung, aufgrund derer sie gebühren, zur Zeit der Fälligkeit auf der verwalteten Liegenschaft sichergestellt sein muss. Es schadet daher nicht, wenn das Pfandrecht zur Zeit der Verteilungstagsatzung schon gelöscht war.« Einordnung: Legt den Zeitpunkt der Sicherstellung fest, den der Wortlaut nicht nennt (siehe Spannungen), gerechnet in `sichergestelltNach124`.
* § 124, OGH **RS0002622** (`ECLI:AT:OGH0002:1937:RS0002622`, 3Ob304/37; 3Ob3/66; 3Ob18/69; 3Ob41/94; 1994-06-28): »Wenn neben der Zwangsverwaltung der Liegenschaft eine abgesonderte Zwangsverwaltung des auf der Liegenschaft betriebenen gewerblichen Unternehmens stattfindet, sind die das Unternehmen betreffenden Steuern und sozialen Abgaben aus den Erträgnissen der Zwangsverwaltung des Unternehmens zu berichten oder zuzuweisen.« Einordnung: Ordnet Steuern bei zwei Zwangsverwaltungen der richtigen Masse zu; das Modell rechnet eine Masse; nicht modelliert.
* § 124, OGH **RS0002606** (`ECLI:AT:OGH0002:1985:RS0002606`, 3Ob76/85; 1985-07-03): »Zinsen aus Kreditforderungen, für die ein Höchstbetragspfandrecht einverleibt ist, bilden jedenfalls Ansprüche iSd § 120 Abs 2 Z 5 und § 124 Z 3 EO, die bei der Verteilung zum Zuge gelangen, sofern sie während der Zwangsverwaltung fällig werden oder aus dem letzten Jahr vor der Bewilligung der Zwangsverwaltung rückständig sind und rechtzeitig zur Verteilung angemeldet werden (so schon SZ 54/53).« Einordnung: Deckt sich mit Z 3 und § 127 (Quelle); `leistung124` (Zeitraum) und `beruecksichtigungNach127` (Anmeldung); die Art des Pfandrechts ist keine Eingabe.
* § 124, OGH **RS0002634** (`ECLI:AT:OGH0002:1985:RS0002634`, 3Ob76/85; 1985-07-03): »Die bei sonstigem Ausschluß von der jeweils in Frage stehenden Verteilung nach § 127 Abs 2 EO spätestens bei der Tagsatzung zur Verteilung der Ertragsüberschüsse vorzunehmende Anmeldung nicht betreibender Gläubiger hat die im § 124 Z 3 EO bezeichneten Leistungen aus Forderungen und Rechten, die auf der Liegenschaft sichergestellt sind, so aufgeschlüsselt anzugeben, daß die Anmeldung auch überprüfbar ist, weil nur dann bei der Tagsatzung über die erfolgten Anmeldungen und die von Amts wegen zu beachtenden Ansprüche, sowie über deren Reihenfolge und Art ihrer Befriedigung verhandelt werden kann (§ 128 Abs 1 EO).« Einordnung: Zitiert § 127 Abs 2 in einer früheren Fassung (‚bei Vermeidung des Ausschlusses … spätestens bei der anberaumten Tagsatzung‘, `NOR12021050`). Der geltende Text sagt zu einer Anmeldung nach der Tagsatzung nichts ausdrücklich (Lesart `Spaet127`); der Rechtssatz ist in `beruecksichtigungNach127` die Rechtsprechungs-Sicht (`ausgeschlossen`). Die Aufschlüsselung ist nicht modelliert.
* § 124, OGH **RS0002614** (`ECLI:AT:OGH0002:1967:RS0002614`, 3Ob74/67; 1967-08-13): »Das Judikat Nr 201 kommt für die Verteilung der Ertragsüberschüsse einer Zwangsverwaltung nicht zur Anwendung.« Einordnung: Das Judikat ist nicht gelesen; nicht modelliert.
* § 124, OGH **RS0002569** (`ECLI:AT:OGH0002:1966:RS0002569`, 3Ob94/66; 1966-10-12): »Auch wenn gleichzeitig die Zwangsverwaltung mehrerer Grundbuchskörper bewilligt und derselben Verwalter bestellt worden ist, darf die Berichtigung von Auslagen und Verteilung von Ertragsüberschüssen nur nach Maßgabe der auf den einzelnen Grundbuchskörpern haftenden Lasten stattfinden.« Einordnung: Folgerung: Jede Verteilung betrifft einen Grundbuchskörper; das Modell rechnet die Verteilung für einen Körper; nicht eigens modelliert.
* § 124, OGH **RS0002628** (`ECLI:AT:OGH0002:1934:RS0002628`, 1Ob800/34; 3Ob3/66; 1966-01-21): »Dem Verpächter steht an den vom Zwangsverwalter des Pächters abgesonderten und verkauften Früchten der verpachteten Liegenschaft kein gesetzliches Pfandrecht zu. Die von einem unter Zwangsverwaltung stehenden Unternehmen zu entrichtende Erwerbsteuer ist im bevorzugten Range aus den Verwaltungserträgnissen zu berichtigen.« Einordnung: Betrifft das Pfandrecht des Verpächters und eine Steuer des verwalteten Unternehmens (die Steuern des Unternehmens rechnet `Ertraege113.unmittelbarNach120`, OGH RS0002581); nicht modelliert.
* § 124, OGH **RS0002619** (`ECLI:AT:OGH0002:1962:RS0002619`, 3Ob63/62; 1962-06-20): »Da die Anmeldung Angelegenheit des Buchgläubigers ist und eine Zuweisung nur im Rahmen einer solchen Anmeldung erfolgen kann, gehen die Mängel der Anmeldung zu Lasten des Buchgläubigers. Der Verpflichtete kann durch seine Erklärungen bei der Verteilungstagsatzung die Anmeldung nicht ergänzen, weil nur der Buchgläubiger selbst anmeldungsberechtigt ist.« Einordnung: Über den Wortlaut des § 127 Abs 2 Satz 1 hinaus (Zuweisung höchstens im angemeldeten Betrag, siehe Spannungen), gerechnet in `zuweisungNach127`; wer anmelden kann, ist nicht modelliert. Die Fassung des § 127 von 1962 ist nicht gelesen.
* § 124, OGH **RS0002575** (`ECLI:AT:OGH0002:1958:RS0002575`, 3Ob203/58; 1958-05-30): »Bei der Gebarung mit den Verwaltungserträgnissen und bei der Verteilung der Ertragsüberschüsse sind die Bestimmungen des § 120 bzw der §§ 124 ff EO sinngemäß anzuwenden.« Einordnung: Ohne Angabe, worauf sinngemäß anzuwenden ist; Quelle dafür, dass die Verteilung auf § 120 aufbaut (`verteilung126` mit `Ertraege113.ueberschuss121`); nicht eigens modelliert.
* § 124, OGH **RS0002627** (`ECLI:AT:OGH0002:1958:RS0002627`, 6Ob86/58; 1958-04-23): »Zu der vom Exekutionsgericht entlohnten Tätigkeit eines Zwangsverwalters gehören Interventionen beim Finanzamt wegen Ermässigung von Steuerrückständen des zwangsverwalteten Unternehmens auch dann, wenn ein Steuerberater zum Zwangsverwalter bestellt worden ist. Die Vereinbarung eines Anteiles an der vom Stuerberater zu erwirkdenden Steuerermässigung ist nach § 107 Abs 8 AbgO nichtig.« Einordnung: Betrifft den Umfang der Entlohnung (§ 113); die Entlohnung ist in `verwalter124` Eingabe; nicht modelliert.
* § 125, OGH **RS0002638** (`ECLI:AT:OGH0002:1934:RS0002638`, 2Ob85/34; 1934-02-08): »§ 125 Abs 1 EO bezieht sich nur auf das Verhältnis mehrerer betreibender Gläubiger untereinander, nicht aber auf Rechtsverhältnisse zwischen den Hypothekargläubiger.« Einordnung: Deckt sich mit dem Wortlaut (Quelle); `vorgehend125` vergleicht nur betreibende Gläubiger, die Hypothekargläubiger ordnet Z 3 und § 126 nach ihrem Rang (`vorrang124`).
* § 126, OGH **RS0002198** (`ECLI:AT:OGH0002:1983:RS0002198`, 3Ob95/82; 1983-02-23): »Wem der Anspruch des Verpflichteten im Sinne des § 126 EO gepfändet und überwiesen wurde, ist nicht zum Rekurs gegen eine vorher in Durchführung der Zwangsverwaltung ergangenen Anordnung legitimiert.« Einordnung: Betrifft die Rekurslegitimation; nicht modelliert.
* § 127, OGH **RS0002606**: wie bei § 124 (Quelle).
* § 127, OGH **RS0002643** (`ECLI:AT:OGH0002:1985:RS0002643`, 3Ob76/85; 1985-07-03): »Im § 127 Abs 2 EO fehlt das Erfordernis des § 210 EO, daß die angemeldeten Ansprüche, wenn sie nicht aus dem Grundbuch oder den Exekutionsakten entnommen werden können, durch Urkunden nachzuweisen sind, die spätestens bei der Verteilungstagsatzung vorgelegt werden müssen.« Einordnung: Rechtssatz zu einer früheren Fassung; § 127 Abs 2 idF bis 29. 2. 2008 (`NOR12021050`) verwies nicht auf § 210, seit 1. 3. 2008 (`NOR40096434`) gilt § 210 sinngemäß (siehe Spannungen); überholt, nicht gerechnet: `beruecksichtigungNach127` folgt in beiden Sichten dem geltenden Wortlaut.
* § 127, OGH **RS0002634**: wie bei § 124 (frühere Fassung, Rechtsprechungs-Sicht für die Anmeldung nach der Tagsatzung).
* § 127, OGH **RS0002648** (`ECLI:AT:OGH0002:1985:RS0002648`, 3Ob76/85; 1985-07-03): »Der urkundliche Nachweis der Höhe einer pfandrechtlich sichergestellten Forderung wird aber im § 127 Abs 2 EO in der Anmeldung nicht verlangt.« Einordnung: wie RS0002643 (Rechtsprechung zur früheren Fassung, überholt, nicht gerechnet; siehe Spannungen).
* § 127, OGH **RS0002641** (`ECLI:AT:OGH0002:1985:RS0002641`, 3Ob76/85; 1985-07-03): »Es ist zu prüfen, inwieweit die Anmeldung den Anforderungen des § 127 Abs 2 EO entspricht und eine Grundlage für die Zuweisung angemeldeter Forderungen aus den Ertragsüberschüssen bildet.« Einordnung: Prüfauftrag ohne eigene Rechtsfolge (Quelle); die Grundlage der Zuweisung rechnen `beruecksichtigungNach127` und `zuweisungNach127`.
* § 127, OGH **RS0002645** (`ECLI:AT:OGH0002:1985:RS0002645`, 3Ob76/85; 1985-07-03): »Eine Barzuweisung des Ertragserlöses an den im Rang dem Betreibenden vorangehenden Höchstbetragsgläubiger darf nicht deshalb abgelehnt werden, weil seine Anmeldung an Zinsen unvollständig und daher nicht zu berücksichtigen war.« Einordnung: Folgerung: Die Anmeldung wirkt je Anspruch; das Modell prüft jeden Anspruch für sich (`beruecksichtigungNach127`); nicht eigens modelliert.

## Spannungen

### Vor Ablauf der Rechnungsperiode nur, wenn der Ertragsüberschuss unzweifelhaft feststeht
**Art:** Einschränkung

**Wortlaut:** § 122 Satz 2 EO: „Das Gericht kann jedoch solche Verteilungen beim Vorhandensein hinreichender Zahlungsmittel auf Antrag während des Laufes einer Rechnungsperiode nach einer Zwischenrechnung oder, wenn die Einleitung einer besonderen Verteilungsverhandlung wegen der Geringfügigkeit der jährlichen Ertragsüberschüsse dem Gericht unzweckmäßig erscheint und die Rechte der Gläubiger durch eine solche Aufschiebung nicht leiden, auf Antrag oder von Amts wegen erst nach Verstreichen mehrerer Rechnungsperioden vornehmen.“ (`NOR40234056`)

**Rechtsprechung:** OGH RS0002611, 3Ob670/55, 3Ob73/67, 1967-10-17: »Eine Verteilung von Ertragsüberschüssen bei Vorhandensein hinreichender Zahlungsmittel kann nur dann vor Ablauf einer Rechnungsperiode vorgenommen werden, wenn unzweifelhaft und unbestritten feststeht, daß es sich bei dem vorhandenen Betrag überhaupt um einen Ertragsüberschuß handelt.«

**Modell:** `zeitpunktNach122` rechnet beide Sichten: nach dem Wortlaut genügen Antrag und hinreichende Zahlungsmittel, nach der Rechtsprechung muss zusätzlich feststehen, dass ein Ertragsüberschuss vorliegt (sonst ausgeschlossen). `zeitpunkt122_beispiele` zeigt den Unterschied (beide Sichten `offen`).

### Dem Verteilungsverfahren sind auch die Abgabenbehörden beizuziehen
**Art:** Ergänzung

**Wortlaut:** § 123 Abs 1 EO: „Zur Verteilungstagsatzung sind außer dem Verpflichteten und dem betreibenden Gläubiger alle Personen zu laden, für welche nach den dem Gericht vorliegenden Ausweisen auf der Liegenschaft oder auf den an der Liegenschaft haftenden Rechten zu Geldleistungen verpflichtende Forderungen und Rechte begründet sind.“ (`NOR40233686`)

**Rechtsprechung:** OGH RS0115269, 7Ob45/01w, 3Ob91/12x, 2012-06-14: »Erst dem Verteilungsverfahren sind neben den Parteien des Exekutionsverfahrens, also dem Verpflichteten und den betreibenden Gläubigern, auch die im § 99 Abs 2 EO genannten öffentlichen Organe (Abgabenbehörden) und alle Personen beizuziehen, die auf Geldleistungen aus den Erträgnissen Anspruch zu erheben berechtigt sind, falls ihre Ansprüche nicht unmittelbar befriedigt wurden.«

**Modell:** `ladungNach123` lädt nach dem Wortlaut die ausgewiesenen Berechtigten, nach der Rechtsprechung auch die Abgabenbehörde und die Berechtigten, soweit sie nicht unmittelbar befriedigt sind; für einen unmittelbar befriedigten Berechtigten sagt der Rechtssatz nichts. `ladung123_beispiele` zeigt beide Unterschiede (`offen`).

### Die Sicherstellung muss bei Fälligkeit bestehen, nicht bei der Tagsatzung
**Art:** Ergänzung

**Wortlaut:** § 124 Z 3 EO: „… Zinsen, Renten, Unterhaltsgelder und sonstigen wiederkehrenden Leistungen aus Forderungen und Rechten, die auf der Liegenschaft sichergestellt sind, …“ (`NOR40233687`)

**Rechtsprechung:** OGH RS0113915, 3Ob317/99k, 2000-07-12: »Aus dem Gesetzeswortlaut geht hervor, dass es in erster Linie auf die Fälligkeit der wiederkehrenden Leistungen ankommt und dass die Forderung, aufgrund derer sie gebühren, zur Zeit der Fälligkeit auf der verwalteten Liegenschaft sichergestellt sein muss. Es schadet daher nicht, wenn das Pfandrecht zur Zeit der Verteilungstagsatzung schon gelöscht war.«

**Modell:** `sichergestelltNach124` gibt nach dem Wortlaut (‚sichergestellt sind‘, ohne Zeitpunkt) `offen`, wenn die Sicherstellung nur zu einer der beiden Zeiten bestand; nach der Rechtsprechung entscheidet die Fälligkeit. `sichergestellt124_wortlaut_und_rechtsprechung` zeigt den Unterschied.

### Ohne Urkunden nach der Rechtsprechung zur früheren Fassung zu berücksichtigen
**Art:** Novelle

**Wortlaut:** § 127 Abs 2 Satz 2 EO: „§ 210 gilt sinngemäß.“ (`NOR40233688`); § 210 Abs 1 EO: „… die zum Nachweis ihrer Ansprüche dienenden Urkunden, falls sich diese nicht schon bei den Zwangsversteigerungsakten befinden, gleichzeitig in Urschrift oder Abschrift vorzulegen, widrigens ihre Ansprüche bei der Verteilung nur insoweit berücksichtigt würden, als sie sich aus dem Grundbuch als rechtsbeständig und zur Befriedigung geeignet ergeben.“ (`NOR40009578`)

**Rechtsprechung:** OGH RS0002643, 3Ob76/85, 1985-07-03: »Im § 127 Abs 2 EO fehlt das Erfordernis des § 210 EO, daß die angemeldeten Ansprüche, wenn sie nicht aus dem Grundbuch oder den Exekutionsakten entnommen werden können, durch Urkunden nachzuweisen sind, die spätestens bei der Verteilungstagsatzung vorgelegt werden müssen.«

**Modell:** Wortlaut und Rechtssatz widersprechen sich; der Rechtssatz erging zur Fassung bis 29. 2. 2008 (`NOR12021050`), die nicht auf § 210 verwies; seit 1. 3. 2008 (`NOR40096434`) gilt § 210 sinngemäß. Das Modell folgt dem geltenden Wortlaut und rechnet den Rechtssatz nicht: `beruecksichtigungNach127` berücksichtigt in beiden Sichten einen Anspruch ohne Urkunden nur, soweit er aus dem Grundbuch hervorgeht (§ 210 Abs 1 sinngemäß); `beruecksichtigung127_beispiele` zeigt das Ergebnis ohne Urkunden (nach Grundbuch, nicht `offen`). Dasselbe gilt für den Rechtssatz RS0002648.

### Zuweisung nur im Rahmen der Anmeldung
**Art:** Ergänzung

**Wortlaut:** § 127 Abs 2 Satz 1 EO: „In der Anmeldung ist der beanspruchte, aus den Ertragsüberschüssen zuzuweisende Betrag anzugeben.“ (`NOR40233688`)

**Rechtsprechung:** OGH RS0002619, 3Ob63/62, 1962-06-20: »Da die Anmeldung Angelegenheit des Buchgläubigers ist und eine Zuweisung nur im Rahmen einer solchen Anmeldung erfolgen kann, gehen die Mängel der Anmeldung zu Lasten des Buchgläubigers.«

**Modell:** `zuweisungNach127` sagt nach dem Wortlaut nichts über eine Zuweisung über den angemeldeten Betrag hinaus (‚nicht geregelt‘), nach der Rechtsprechung ist sie ausgeschlossen. `zuweisung127_wortlaut_und_rechtsprechung` zeigt den Unterschied (`offen`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚in der Regel‘ (§ 122 Satz 1):** Ob Satz 2 die Ausnahmen abschließend nennt, sagt der Text nicht: Lesart als Eingabe (`Lesart122`); ohne die Voraussetzungen des Satzes 2 `ausgeschlossen` oder ‚nicht geregelt‘ (`zeitpunkt122_beispiele`).
* **Gebühren, die erst ab der Bewilligung fällig werden (§ 124 Z 2):** Z 2 nennt nur Gebühren, die ‚nicht länger als drei Jahre vor Bewilligung‘ rückständig sind; ob später fällige darunter fallen, sagt der Text nicht (`gebuehr124`: `offen`).
* **Tilgung innerhalb einer Stufe der §§ 124 und 126 (Analogie):** § 124 Satz 1 ordnet die Ziffern; wie unter mehreren Forderungen der Z 2 oder unter Leistungen der Z 3 (oder des § 126 Satz 1) gleichen Rangs zu teilen ist, sagt der Wortlaut der §§ 124 und 126 nicht. § 125 Abs 2 Satz 1 (‚Forderungen, die untereinander in gleicher Rangordnung stehen, sind nach Verhältnis ihrer Gesamtbeträge zu tilgen‘) steht bei der Tilgung der Forderungen der betreibenden Gläubiger (Abs 1; RS0002638: Abs 1 betrifft nur sie); ihn auf die Stufen der §§ 124 und 126 zu übertragen, ist eine Analogie. Unter den abgefragten Rechtssätzen zu §§ 124 bis 126 sagt keiner etwas dazu. Lesart `Teilung124` (nach dem Verhältnis oder offen): Die Zahlen von `verteilung126` folgen dem Verhältnis, `bestimmt126` sagt, ob sie nach der Lesart bestimmt sind (`bestimmt126_beispiele`); `rangstufen126` führt die Z 2 als eine Stufe.
* **Kapitalsabschlagszahlungen und Sicherstellung (§ 124 Z 3):** ‚einschließlich der im § 120 Abs. 2 Z 5 bezeichneten Kapitalsabschlagszahlungen‘ steht nach den ‚Leistungen aus Forderungen und Rechten, die auf der Liegenschaft sichergestellt sind‘; das Modell liest sie als Teil dieser Leistungen und verlangt die Sicherstellung auch für sie (`leistung124`, `stelle124_beispiele`).
* **‚dem betreibenden Gläubiger‘ (§ 124 Z 3, § 126 Satz 1):** Bei mehreren betreibenden Gläubigern sagt der Text nicht, wessen Rang maßgebend ist; der Rang ist Eingabe (`vorrang124`). Gleicher Rang ist weder ‚Vorrang‘ noch ‚im Range nachstehen‘ (`offen`).
* **Bezugstag der ‚länger als drei Jahre rückständigen‘ Abgaben (§ 125 Abs 2 Satz 2):** Anders als § 124 Z 2 nennt Satz 2 keinen Bezugstag: Lesart Bewilligung oder Tagsatzung (`Bezug125`, `abgabe125_feiertag`).
* **‚dreijährigen Zinsen‘ (§ 125 Abs 1 Satz 3):** Von wann an die drei Jahre zählen, sagt der Text nicht; der Betrag samt Zinsen und Kosten ist Eingabe (`Glaeubiger125`).
* **§ 210 sinngemäß (§ 127 Abs 2 Satz 2):** § 210 Abs 1 lässt einen nicht angemeldeten Anspruch zu, soweit er aus dem Grundbuch hervorgeht; § 127 Abs 1 Satz 1 berücksichtigt Ansprüche ‚nur nach Anmeldung‘. Das Modell folgt § 127 Abs 1 (ohne Anmeldung ausgeschlossen) und wendet die Grundbuchregel nur auf fehlende Urkunden an. Eine Anmeldung erst nach der Tagsatzung regeln weder § 127 noch § 210 Abs 2 Satz 1 (‚spätestens aber bei der Tagsatzung‘) ausdrücklich, und kein Rechtssatz zur geltenden Fassung: Lesart `Spaet127` (wie keine Anmeldung oder nach dem Grundbuchstand nach § 210 Abs 1); RS0002634 zur früheren Fassung (‚bei sonstigem Ausschluß‘) ist die Rechtsprechungs-Sicht; sie widerspricht dem geltenden Text nicht, anders als RS0002643 und RS0002648 zu den Urkunden (überholt, siehe Spannungen). Die Frist des § 210 Abs 1 (14 Tage vor der Tagsatzung) wirkt wegen § 210 Abs 2 Satz 1 nur auf die Kosten der Erstreckung (`kosten127`).
* **Rundung (§ 125 Abs 2 Satz 1):** Eine Rundung nennt der Text nicht: Lesart `Rundung125` (abwärts mit unverteiltem Restcent oder Restcent der Reihe nach an die ersten Forderungen der Stufe, je nur bis zu ihrem Betrag; findet er keine Luft, bleibt er unverteilt), beide zusammen als Rahmen je Forderung (`tilgung125`). Für alle Eingaben ist nach beiden Lesarten die Summe der Zuweisungen höchstens die Summe und keine Zuweisung höher als die Forderung; die Lesarten weichen um weniger Cent ab, als die Stufe Forderungen hat, und nach der zweiten erhält jede Forderung mindestens so viel wie nach der ersten (`tilgung125_hoechstens`, `rundung125_grenze`, `tilgung125_beispiele`).

## Befunde

Das Modul `Verteilung122` bildet §§ 122 bis 127 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 124 Z 1 verweist auf ‚Vorschüsse (§ 113)‘:** Der geltende § 113 (`NOR40233680`) nennt keine Vorschüsse; die Ermächtigung stand in § 113 Abs 2 idF bis 30. 6. 2021 (`NOR40096287`). § 124 gilt in der Fassung seit 1. 7. 2021 (`NOR40233687`) und verweist weiter auf § 113. Die Ermächtigung steht heute in § 82 Abs 5 (`Taetigkeit81.vorschuss82`, über § 79 Abs 4, so der Kopf von `Ertraege113`). `verwalter124` nimmt die gewährten Vorschüsse als Eingabe; decken sie Entlohnung und Barauslagen, ist nach Z 1 nichts zu berichtigen (`verwalter124_gedeckt`).
* **Reihenfolge (`verteilung126_beispiel`, `zurueckstehend125`, `stufen124_erhaltung`, `rundung125_grenze`, `bestimmt126_beispiele`):** Erträgnisse 10 000 Euro, Auslagen 3 000 Euro: alle Stufen gedeckt, dem Verpflichteten bleiben 500 Euro; bei 6 000 Euro erhalten zwei gleichrangige betreibende Gläubiger 750 und 250 Euro, die nachstehenden nichts. Für alle Überschüsse und Stufen erhält eine Stufe nur etwas, wenn die vorige ganz berichtigt ist, und Zuweisungen und Rest übersteigen die Ertragsüberschüsse nie; sind alle Stufen gedeckt, ergeben sie sie genau. Das gilt nach beiden Rundungen; sie weichen je Stufe um weniger Cent ab, als die Stufe Forderungen hat. Ist offen, ob § 125 Abs 2 Satz 1 in Z 2 gilt, ist die Teilung von 300 Euro auf Abgaben von 200 und 400 Euro nicht bestimmt.
* **Abgleich mit `Ertraege113` (`stufen124_wie_121`, `offen124_beispiele`):** Stufen aus je einer Forderung rechnen für alle Beträge wie `Ertraege113.zahlungen121`; was unmittelbar berichtigt ist, bleibt in Z 2 und Z 3 außer Ansatz (Grundsteuer 500 Euro, davon 200 Euro berichtigt: 300 Euro in Z 2).
* **§ 125 und § 104 (`vorgehend125_wie_104`, `vorgehend125_beispiele`):** Ohne vorher erworbenes Pfandrecht geht ein betreibender Gläubiger für alle Zeitpunkte genau dann vor, wenn `Wirkung102.vorrang104` ihn gegenüber dem später Betreibenden vorgehen lässt (bei der Liegenschaft, für alle Wertungen der Frage nach § 131); ein früheres Pfandrecht kehrt die Reihenfolge um.
* **Z 3 und § 126 getrennt (`stelle124_getrennt`, `stelle124_beispiele`):** Für alle Eingaben steht eine Leistung nie zugleich vor und nach dem betreibenden Gläubiger.
* **Grenze je Anspruch (`stufen124_je`):** Für alle Rundungen, Überschüsse und Stufen erhält kein Anspruch mehr als seinen Betrag, und jede Stufe behält ihre Länge (nachgezogen mit EO Paket 11).
* **Bekanntmachung (`bekanntmachung123_wie_71`):** Für alle Wege rechnet § 123 Abs 2 wie § 71 für ein Edikt, das kein Versteigerungsedikt ist.
* **Fristen am Feiertag (`gebuehr124_feiertag`, `abgabe125_feiertag`, `kosten127_feiertag`):** Der Zeitraum von drei Jahren vor der Bewilligung am 8. 12. 2026 endet am Jahrestag ohne Verschiebung. Bei der Tagsatzung am 22. 12. 2026 fällt das rechnerische Ende der Anmeldefrist auf den Feiertag 8. 12.: offen bis zum 7. 12.
* **§ 129 Abs 2 (`einstellung129_aus_verteilung`):** Was dem betreibenden Gläubiger nach den Vorrangigen bleibt, ist die Eingabe von `Einstellung128.ertragsfall129`: 1 000 Euro bei 4 000 Euro Jahreszinsen sind genau ein Viertel, bei 4 000,04 Euro weniger.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Befugnis = `besteht`; ‚nur nach Anmeldung‘, ‚nur dann … wenn‘ = notwendige Bedingung (fehlt sie, `ausgeschlossen`); ‚vorausgesetzt, dass‘ = Bedingung der Zuordnung; Schweigen des Textes = ‚nicht geregelt‘.
* Beträge in Cent. Entlohnung, Barauslagen, Vorschüsse, berichtigte Beträge, Erträgnisse, Auslagen und die Forderungen der betreibenden Gläubiger samt Zinsen und Kosten sind Eingaben; die Einordnung der Ansprüche in die Stufen nimmt der Aufrufer mit `abgabe124`, `stelle124` und `vorgehend125` vor. Ränge sind Zahlen (kleiner ist früher, `GBG.Rangordnung`).
* Tage als `KalenderTag`. Hinreichende Zahlungsmittel, Feststehen des Überschusses, Unzweckmäßigkeit, Leiden der Rechte, Sicherstellung, Unanfechtbarkeit und Grundbuchstand sind Wertungen; Antrag, Ausweis, unmittelbare Befriedigung, Urkunden, Pfandrecht und Erstreckung sind Tatsachen. Die Jahre zählen mit `Verwalter79.innerhalb80b` (Jahrestag `offen`, keine Verschiebung); die Anmeldefrist ist zurückberechnet (`Fristfunktion.rueckwaerts`).
* Unmögliche Eingaben ergeben `none`: Ende der Zwangsverwaltung vor der Bewilligung (`abgabe124`), keine Leistung der Z 5 (`vorrang124`, `stelle124`), mehr berichtigt als der Betrag der Auslage (`offen124`, `offen124_unmoeglich`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, ohne das Muster `zinsen124`. Erster Lauf: 128 Mutanten, 106 gültig, 79 getötet, 27 überlebt, 22 ungültig. Danach weitere Fälle in `zeitpunkt122_beispiele`, `gebuehr124_feiertag` und `stelle124_beispiele`. Zweiter Lauf: 128 Mutanten, 106 gültig, 89 getötet, 17 überlebt, 22 ungültig (in beiden Läufen gleich viele, Typfehler in der Definition, kein paralleler Build). Alle 17 Überlebenden sind gleichwertig:

* Vertauschte Argumente von `Wertung.und`, `beide5b` und `GBG.Rangordnung.gleicherRang` (`zeitpunktNach122`, `zeitpunkt122`, `ladung123`, `leistung124`, `vorrang124`, `stelle124`, `zuweisung127`; elf Mutanten): die Verknüpfungen sind symmetrisch.
* `zeitpunkt122` mit der anderen Lesart in drei der vier Aufrufe: Die Lesarten unterscheiden sich nur über den Ausgang ohne die Voraussetzungen des Satzes 2 (`ausgeschlossen` gegen ‚nicht geregelt‘). Unterscheiden sie sich in einer Sicht, ist die andere Sicht entweder ebenfalls verschieden oder gibt `ausgeschlossen`, das die Wortlaut-Sicht mit der offenen Regel nie gibt; das Ergebnis bleibt `offen`. Der vierte Mutant (Wortlaut-Sicht, offene Regel) wird getötet.
* `beruecksichtigung127` mit verneinten Urkunden in der Rechtsprechungs-Sicht: sie liest die Urkunden nicht.

Nachlauf nach den Lesarten `Rundung125`, `Teilung124` und `Spaet127` (nur die geänderten Definitionen `tilgungNach125`, `tilgung125`, den damaligen Baustein für den Restcent, `stufen124`, `ersteUngedeckte124`, `verteilung126`, `bestimmt126`, `beruecksichtigungNach127`, `beruecksichtigung127`, `--def`, `-j 1`): 69 Mutanten, 55 gültig, 48 getötet, 7 überlebt, 14 ungültig. Danach weitere Fälle in `bestimmt126_beispiele`; ein Lauf über `ersteUngedeckte124` und `bestimmt126`: 32 Mutanten, 28 gültig, 28 getötet, 4 ungültig. Die fünf übrigen Überlebenden in `beruecksichtigung127` sind gleichwertig: Die Rechtsprechungs-Sicht liest weder die Lesart noch die Urkunden (vier Mutanten: andere Lesart oder verneinte Urkunden in ihren beiden Aufrufen); setzt man in der Wortlaut-Sicht beide Lesarten auf ‚Grundbuch‘ (fünfter Mutant), ändert das nur Fälle mit einer Anmeldung nach der Tagsatzung, in denen die Rechtsprechungs-Sicht `ausgeschlossen` gibt und das Ergebnis `offen` bleibt, oder in denen beide Lesarten ohnehin gleich rechnen.

Nachlauf nach dem Review (Restcent nur bis zum Betrag der Forderung, `luft125` statt des früheren Bausteins; Kapitalsabschlagszahlungen mit Sicherstellung; `offen124` mit `none`, `verwalter124` ausdrücklich gedeckt; RS0002643 und RS0002648 nicht mehr als Sicht gerechnet), `--def` für `luft125`, `tilgungNach125`, `tilgung125`, `beruecksichtigungNach127`, `beruecksichtigung127`, `leistung124`, `verwalter124`, `offen124`, `-j 1`: 61 Mutanten, 53 gültig, 48 getötet, 5 überlebt, 8 ungültig (Typfehler im Mutanten). Die fünf Überlebenden sind gleichwertig: zwei vertauschte Argumente von `Wertung.und` in `leistung124` (symmetrisch); in `beruecksichtigung127` zwei Mal die andere Lesart in der Rechtsprechungs-Sicht (sie liest die Lesart nicht) und beide Wortlaut-Lesarten auf ‚Grundbuch‘ (bei einer Anmeldung nach der Tagsatzung gibt die Rechtsprechungs-Sicht `ausgeschlossen`, das Ergebnis bleibt gleich). Handmutanten unter `~/scratch/eo/tmp-Verteilung122/`: der Restcent ohne Grenze an die erste Forderung (der frühere Fehler) bricht `tilgung125_beispiele` und `luft125_summe`; die Rechtsprechungs-Sicht ohne Urkunden wieder `besteht` bricht `beruecksichtigung127_beispiele`: beide getötet.

Für `bekanntmachung123` und `rangstufen126` erzeugt das Werkzeug keinen gültigen Mutanten. Handmutanten (Kopien unter `~/scratch/eo/tmp-Verteilung122/`): `bekanntmachung123` mit ‚nicht geregelt‘ für die Ediktsdatei oder `besteht` für andere Wege bricht `bekanntmachung123_wie_71`; `rangstufen126` mit vertauschten Stufen (Z 1 und Z 2, Z 3 und § 125, § 125 und § 126) bricht `verteilung126_beispiel` (und `einstellung129_aus_verteilung`). Sätze ohne brechenden Mutanten des Werkzeugs sind Hilfssätze (`add_div125`, `summe_anteile125`, `summe_null124`, `summe_null124_stufen`, `zahlungen121_null`) oder lesen nur `bekanntmachung123`.

## Nicht modelliert

Alle Stellen der §§ 122 bis 127 sind mit `@key` abgebildet. Nicht abgebildet sind die Höhe der Kosten der Erstreckung (§ 210 Abs 2 Satz 2 und 3), wer zur Anmeldung berechtigt ist (RS0002619), die Aufschlüsselung der Anmeldung (RS0002634), die Zuordnung zu mehreren Grundbuchskörpern oder Massen (RS0002569, RS0002622) und die Rekurslegitimation (RS0002198). Die Wirkung des § 129 Abs 4 Satz 2 (der zurücktretende Gläubiger nur noch nach §§ 124 Z 3 und 126) rechnet `Einstellung128.antrag129`; hier ist sie nicht eigens abgebildet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 122, 123, 124, 125, 126, 127 EO, OGH RS0002611, RS0115269, RS0113915, RS0002643, RS0002619 | `verteilung126_beispiel`, `zurueckstehend125`, `stufen124_erhaltung`, `rundung125_grenze`, `stufen124_wie_121`, `vorgehend125_wie_104`, `kosten127_feiertag`, `beruecksichtigung127_beispiele`

namespace AustrianLawLean.EO.Verteilung122

open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Fristfunktion argKalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Einleitung97)
open AustrianLawLean.EO.Ertraege113 (Posten120 Auslage120)
open AustrianLawLean.EO.Ediktsdatei71 (Weg71)

/-! ## Zeitpunkt der Verteilung (§ 122) -/

/-- Wann eine Verteilung stattfindet (§ 122). -/
inductive Zeitpunkt122 where
  /-- Nach Erledigung einer Verwaltungsrechnung (Satz 1, die Regel). -/
  | nachRechnung
  /-- Während des Laufes einer Rechnungsperiode nach einer Zwischenrechnung (Satz 2, erster Fall). -/
  | zwischenrechnung
  /-- Erst nach Verstreichen mehrerer Rechnungsperioden (Satz 2, zweiter Fall). -/
  | nachMehrerenPerioden
  deriving DecidableEq, Repr

/-- Ob Satz 2 die Ausnahmen von der Regel des Satzes 1 (‚in der Regel‘) abschließend nennt (Lesart, keine Voreinstellung). -/
inductive Lesart122 where
  /-- Andere Zeitpunkte als die des Satzes 2 sind ausgeschlossen. -/
  | abschliessend
  /-- ‚in der Regel‘ lässt weitere Ausnahmen zu; zu ihnen sagt § 122 nichts. -/
  | offeneRegel
  deriving DecidableEq, Repr

/-- **§ 122 (je Sicht und Lesart):** Darf die Verteilung zu diesem Zeitpunkt stattfinden? Nach Erledigung der Verwaltungsrechnung stets (`besteht`, Satz 1). Nach einer Zwischenrechnung, wenn ein Antrag vorliegt (Tatsache) und hinreichende Zahlungsmittel vorhanden sind (Wertung); erst nach mehreren Rechnungsperioden, ‚auf Antrag oder von Amts wegen‘, wenn die besondere Verteilungsverhandlung wegen der Geringfügigkeit der jährlichen Ertragsüberschüsse unzweckmäßig erscheint und die Rechte der Gläubiger nicht leiden (je eine Wertung): Befugnis (‚kann‘, `besteht`). Liegen die Voraussetzungen des Satzes 2 nicht vor, gilt die Regel: nach `Lesart122` `ausgeschlossen` oder ‚nicht geregelt‘. Nach der **Rechtsprechung** ist die Verteilung vor Ablauf einer Rechnungsperiode ‚nur dann‘ zulässig, ‚wenn unzweifelhaft und unbestritten feststeht, daß es sich bei dem vorhandenen Betrag überhaupt um einen Ertragsüberschuß handelt‘ (OGH RS0002611; Wertung): notwendige Bedingung.
    * @key p122/t1/satz1
    * @key p122/t1/satz2 -/
def zeitpunktNach122 (s : Sicht5b) (l : Lesart122) (z : Zeitpunkt122) (antrag : Bool)
    (hinreichend feststehend unzweckmaessig leidenNicht : Wertung) : Ausgang :=
  let sonst : Ausgang := match l with
    | .abschliessend => .ausgeschlossen
    | .offeneRegel => .nichtGeregelt
  let nachGrund : Wertung → Ausgang := fun g => match g with
    | .ja => .besteht
    | .nein => sonst
    | .offen => .offen
  match z, s with
  | .nachRechnung, _ => .besteht
  | .zwischenrechnung, .wortlaut => nachGrund (Wertung.und (Wertung.ofBool antrag) hinreichend)
  | .zwischenrechnung, .rechtsprechung =>
    if feststehend = .nein then .ausgeschlossen
    else nachGrund (Wertung.und (Wertung.ofBool antrag) (Wertung.und hinreichend feststehend))
  | .nachMehrerenPerioden, _ => nachGrund (Wertung.und unzweckmaessig leidenNicht)

/-- **§ 122 (beide Sichten und Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p122/t1/satz1
    * @key p122/t1/satz2 -/
def zeitpunkt122 (z : Zeitpunkt122) (antrag : Bool) (hinreichend feststehend unzweckmaessig leidenNicht : Wertung) : Ausgang :=
  beide5b
    (beide5b (zeitpunktNach122 .wortlaut .abschliessend z antrag hinreichend feststehend unzweckmaessig leidenNicht)
      (zeitpunktNach122 .wortlaut .offeneRegel z antrag hinreichend feststehend unzweckmaessig leidenNicht))
    (beide5b (zeitpunktNach122 .rechtsprechung .abschliessend z antrag hinreichend feststehend unzweckmaessig leidenNicht)
      (zeitpunktNach122 .rechtsprechung .offeneRegel z antrag hinreichend feststehend unzweckmaessig leidenNicht))

/-! ## Ladung und Bekanntmachung (§ 123) -/

/-- Wer zur Verteilungstagsatzung zu laden sein kann (§ 123 Abs 1, OGH RS0115269). -/
inductive Person123 where
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Ein betreibender Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Wer auf Geldleistungen aus der Liegenschaft oder den an ihr haftenden Rechten Anspruch hat; die Felder sagen, ob das ‚nach den dem Gericht vorliegenden Ausweisen‘ begründet ist und ob sein Anspruch schon unmittelbar (§ 120) befriedigt wurde. -/
  | berechtigter (ausweis unmittelbarBefriedigt : Bool)
  /-- Ein in § 99 Abs 2 genanntes öffentliches Organ (Abgabenbehörde) ohne eigenen Ausweis. -/
  | abgabenbehoerde
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 123 Abs 1 (je Sicht):** Ist die Person zur Verteilungstagsatzung zu laden? Nach dem **Wortlaut** der Verpflichtete, der betreibende Gläubiger und alle Personen, für die nach den Ausweisen zu Geldleistungen verpflichtende Forderungen und Rechte begründet sind (`besteht`); zu anderen sagt Abs 1 nichts. Nach der **Rechtsprechung** sind dem Verteilungsverfahren neben den Parteien ‚auch die im § 99 Abs 2 EO genannten öffentlichen Organe (Abgabenbehörden) und alle Personen beizuziehen, die auf Geldleistungen aus den Erträgnissen Anspruch zu erheben berechtigt sind, falls ihre Ansprüche nicht unmittelbar befriedigt wurden‘ (OGH RS0115269): die Abgabenbehörde `besteht`; der Berechtigte, wenn er nicht unmittelbar befriedigt ist; ist er es, sagt der Rechtssatz nichts.
    * @key p123/abs1 -/
def ladungNach123 (s : Sicht5b) (p : Person123) : Ausgang :=
  match p, s with
  | .verpflichteter, _ => .besteht
  | .betreibenderGlaeubiger, _ => .besteht
  | .berechtigter a _, .wortlaut => if a then .besteht else .nichtGeregelt
  | .berechtigter a u, .rechtsprechung => if a && !u then .besteht else .nichtGeregelt
  | .abgabenbehoerde, .wortlaut => .nichtGeregelt
  | .abgabenbehoerde, .rechtsprechung => .besteht
  | .sonstiger, _ => .nichtGeregelt

/-- **§ 123 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p123/abs1 -/
def ladung123 (p : Person123) : Ausgang :=
  beide5b (ladungNach123 .wortlaut p) (ladungNach123 .rechtsprechung p)

/-- **§ 123 Abs 2:** Ist die Verteilungstagsatzung auf dem Weg öffentlich bekannt zu machen? In der Ediktsdatei: `besteht`; zu anderen Wegen sagt Abs 2 nichts.
    * @key p123/abs2 -/
def bekanntmachung123 (w : Weg71) : Ausgang :=
  match w with
  | .ediktsdatei => .besteht
  | _ => .nichtGeregelt

/-! ## Reihenfolge vor dem betreibenden Gläubiger (§ 124) -/

/-- **§ 124 Z 1:** Der zu berichtigende Betrag des Verwalters in Cent: Entlohnung und Barauslagen, ‚soweit sie nicht schon durch die gewährten Vorschüsse (§ 113) gedeckt sind‘. Die Vorschüsse sind Eingabe (der geltende § 113 nennt keine Vorschüsse, siehe Befunde). Decken die Vorschüsse Entlohnung und Barauslagen ganz oder übersteigen sie sie, ist nach Z 1 nichts zu berichtigen (0, `verwalter124_gedeckt`); was mit dem Überschuss der Vorschüsse geschieht, sagt Z 1 nicht (nicht modelliert).
    * @key p124/z1 -/
def verwalter124 (entlohnung barauslagen vorschuesse : Nat) : Nat :=
  if vorschuesse ≤ entlohnung + barauslagen then entlohnung + barauslagen - vorschuesse else 0

/-- **§ 124 Z 2, erster Teil:** Ist die von der Liegenschaft zu entrichtende Vermögensübertragungsgebühr (Fälligkeit als Eingabe) ‚nicht länger als drei Jahre vor Bewilligung der Zwangsverwaltung rückständig‘? Vor der Bewilligung fällig: gezählt mit `Verwalter79.innerhalb80b` (Jahrestag; genau am Jahrestag `offen`; keine Verschiebung an freien Tagen, das ist keine Frist für eine Handlung). Ab der Bewilligung fällig: ob Z 2 sie erfasst, sagt der Text nicht (`offen`).
    * @key p124/z2 -/
def gebuehr124 (ein : Einleitung97) (faellig : KalenderTag) : Wertung :=
  if ein.bewilligung.val.toTag ≤ faellig.val.toTag then .offen
  else Verwalter79.innerhalb80b 3 faellig ein.bewilligung

/-- **§ 124 Z 2, zweiter Teil:** Ist die Auslage eine der ‚im § 120 Abs. 2 Z 1 bezeichneten Steuern und öffentlichen Abgaben samt Verzugszinsen‘? Eine Abgabe, die § 120 unmittelbar zu berichtigen anordnet (`Ertraege113.unmittelbar120`, mit dem Zeitraum von drei Jahren): `besteht` gibt `ja`, `offen` gibt `offen`, sonst `nein`; andere Auslagen `nein`. Ende der Zwangsverwaltung vor der Bewilligung: `none`.
    * @key p124/z2 -/
def abgabe124 (ein : Einleitung97) (ende : Option KalenderTag) (p : Posten120) : Option Wertung :=
  match p.auslage with
  | .abgabe _ =>
    match Ertraege113.unmittelbar120 ein ende p with
    | some .besteht => some .ja
    | some .offen => some .offen
    | some _ => some .nein
    | none => none
  | _ => match Ertraege113.unmittelbar120 ein ende p with
    | none => none
    | some _ => some .nein

/-- **§ 124 Z 2 und Z 3:** Der zu berichtigende Betrag einer Auslage in Cent, ‚soweit nicht … schon im Sinne des § 120 unmittelbar aus den Erträgnissen berichtigt‘ (der berichtigte Betrag in Cent, etwa aus `Ertraege113.zahlungen121`). Mehr berichtigt als der Betrag der Auslage ist eine unmögliche Eingabe: `none` (`offen124_unmoeglich`).
    * @key p124/z2
    * @key p124/z3 -/
def offen124 (p : Posten120) (berichtigt : Nat) : Option Nat :=
  if berichtigt ≤ p.betrag then some (p.betrag - berichtigt) else none

/-- Wann die Sicherstellung nach § 124 Z 3 bestehen muss (OGH RS0113915). -/
inductive Sicherstellung124 where
  /-- Bei Fälligkeit und bei der Verteilungstagsatzung sichergestellt. -/
  | beide
  /-- Nur bei Fälligkeit; das Pfandrecht ist bei der Tagsatzung gelöscht. -/
  | nurBeiFaelligkeit
  /-- Nur bei der Tagsatzung, nicht schon bei Fälligkeit. -/
  | nurBeiTagsatzung
  /-- Zu keiner der beiden Zeiten. -/
  | keine
  deriving DecidableEq, Repr

/-- **§ 124 Z 3 (je Sicht), Sicherstellung:** Ist die Forderung oder das Recht ‚auf der Liegenschaft sichergestellt‘? Nach dem **Wortlaut** (‚sichergestellt sind‘, ohne Zeitpunkt): zu beiden Zeiten `ja`, zu keiner `nein`, sonst `offen`. Nach der **Rechtsprechung** muss die Forderung ‚zur Zeit der Fälligkeit auf der verwalteten Liegenschaft sichergestellt sein‘; ‚Es schadet daher nicht, wenn das Pfandrecht zur Zeit der Verteilungstagsatzung schon gelöscht war‘ (OGH RS0113915).
    * @key p124/z3 -/
def sichergestelltNach124 (s : Sicht5b) (x : Sicherstellung124) : Wertung :=
  match x, s with
  | .beide, _ => .ja
  | .keine, _ => .nein
  | _, .wortlaut => .offen
  | .nurBeiFaelligkeit, .rechtsprechung => .ja
  | .nurBeiTagsatzung, .rechtsprechung => .nein

/-- **§ 124 Z 3, Leistung:** Ist die Auslage eine der in Z 3 bezeichneten Leistungen? Wiederkehrende Leistungen (`Auslage120.wiederkehrend`; ob die Forderung unangefochten ist, verlangt Z 3 anders als § 120 Abs 2 Z 5 nicht): ‚während der Zwangsverwaltung fällig werdenden oder aus dem letzten Jahre vor Bewilligung der Zwangsverwaltung rückständigen‘ (`Ertraege113.zeitraum120` mit einem Jahr) und sichergestellt (Wertung, etwa aus `sichergestelltNach124`). Kapitalsabschlagszahlungen, wie § 120 Abs 2 Z 5 sie bezeichnet (Vereinbarung vor der Bewilligung, Raten in Abschnitten von höchstens einem Jahr, Tatsachen; Vereinbarung unanfechtbar, Wertung): ‚einschließlich‘ ordnet sie den Leistungen ‚aus Forderungen und Rechten, die auf der Liegenschaft sichergestellt sind‘, zu, daher verlangt das Modell auch für sie die Sicherstellung (dieselbe Wertung); im Zeitraum nach den Wertungen, außerhalb `offen` (ob der Zeitraum sie begrenzt, sagt der Satzbau nicht, wie bei `Ertraege113.unmittelbarNach120`). Andere: `nein`.
    * @key p124/z3 -/
def leistung124 (ein : Einleitung97) (ende : Option KalenderTag) (sichergestellt : Wertung) (p : Posten120) : Wertung :=
  match p.auslage with
  | .wiederkehrend _ _ _ _ => Wertung.und (Ertraege113.zeitraum120 ein ende 1 p.faellig) sichergestellt
  | .abschlag vor unanfechtbar raten _ _ =>
    if vor && raten then
      Wertung.und (Wertung.und unanfechtbar sichergestellt)
        (if Ertraege113.zeitraum120 ein ende 1 p.faellig = .ja then .ja else .offen)
    else .nein
  | _ => .nein

/-- **§ 124 Z 3 und § 126 Satz 1, Rang:** Gebührt dem Bezugsrecht der Vorrang vor dem betreibenden Gläubiger? Sein bücherlicher Rang (`Ertraege113.rangZ5_121`) gegen den Rang des betreibenden Gläubigers (§ 104, etwa aus `Wirkung102.zeitpunkt104`), mit `GBG.Rangordnung.geht_vor`: früher `ja`, später `nein`; gleicher Rang (§ 29 Abs 2 GBG): weder Vorrang noch ‚im Range nachstehen‘, `offen`. Keine Leistung der Z 5: `none`.
    * @key p124/z3
    * @key p126/t1/satz1 -/
def vorrang124 (p : Posten120) (betreibender : Nat) : Option Wertung :=
  (Ertraege113.rangZ5_121 p).map fun r =>
    if GBG.Rangordnung.geht_vor r betreibender then .ja
    else if GBG.Rangordnung.gleicherRang r betreibender then .offen
    else .nein

/-- **§ 124 Z 3 und § 126 Satz 1:** Wohin die Leistung gehört: in Z 3 (vor dem betreibenden Gläubiger, `true`) oder nach § 126 (nach ihm, `false`); je eine Wertung aus `leistung124` und `vorrang124`. Keine Leistung der Z 5: `none`.
    * @key p124/z3
    * @key p126/t1/satz1 -/
def stelle124 (ein : Einleitung97) (ende : Option KalenderTag) (sichergestellt : Wertung) (p : Posten120) (betreibender : Nat)
    (z3 : Bool) : Option Wertung :=
  (vorrang124 p betreibender).map fun v =>
    Wertung.und (leistung124 ein ende sichergestellt p) (if z3 then v else Wertung.nicht v)

/-! ## Tilgung der betriebenen Forderungen (§ 125) -/

/-- Ein betreibender Gläubiger bei der Verteilung (§ 125). -/
structure Glaeubiger125 where
  /-- Der Zeitpunkt nach § 104 (`Wirkung102.zeitpunkt104`). -/
  zeitpunkt : Nat
  /-- Der Rang eines vorher erworbenen Pfandrechts für die Forderung, wenn es eines gibt. -/
  pfandrecht : Option Nat
  /-- Die Forderung samt den dreijährigen Zinsen, sonstigen Rückständen, Prozess- und Exekutionskosten (Abs 1 Satz 3), in Cent. -/
  betrag : Nat
  deriving DecidableEq, Repr

/-- **§ 125 Abs 1 Satz 2:** Der für die Reihenfolge maßgebende Rang: der Zeitpunkt nach § 104, ‚sofern nicht … auf Grund eines vorher erworbenen Pfandrechtes der Vorrang gebührt‘ (dann der Rang des Pfandrechts, wenn er früher ist, `GBG.Rangordnung.geht_vor`).
    * @key p125/abs1/satz2 -/
def rang125 (g : Glaeubiger125) : Nat :=
  match g.pfandrecht with
  | some p => if GBG.Rangordnung.geht_vor p g.zeitpunkt then p else g.zeitpunkt
  | none => g.zeitpunkt

/-- **§ 125 Abs 1 Satz 2 und 3, Abs 2 Satz 1:** Ist die Forderung des ersten Gläubigers vor der des zweiten zu tilgen? Früherer Rang (`rang125`): `besteht`; späterer: `ausgeschlossen` (Satz 2: der Zeitpunkt ‚entscheidet … über die Reihenfolge der Tilgung‘; Satz 3: er ‚gelangt zum Zug, wenn sämtliche vorausgehende Forderungen … getilgt sind‘); gleicher Rang: keine Reihenfolge, Tilgung nach dem Verhältnis (‚nicht geregelt‘, `tilgung125`).
    * @key p125/abs1/satz2
    * @key p125/abs1/satz3
    * @key p125/abs2/satz1 -/
def vorgehend125 (a b : Glaeubiger125) : Ausgang :=
  if GBG.Rangordnung.geht_vor (rang125 a) (rang125 b) then .besteht
  else if GBG.Rangordnung.geht_vor (rang125 b) (rang125 a) then .ausgeschlossen
  else .nichtGeregelt

/-- Wie die Tilgung nach dem Verhältnis auf ganze Cent kommt (§ 125 Abs 2 Satz 1 nennt keine Rundung; Lesart, keine Voreinstellung). -/
inductive Rundung125 where
  /-- Jeder Anteil wird abgerundet; der Rundungsrest bleibt unverteilt. -/
  | abwaerts
  /-- Jeder Anteil wird abgerundet; der Rundungsrest geht der Reihe nach an die ersten Forderungen der Stufe, je nur bis zu ihrem Betrag. -/
  | restAnErsten
  deriving DecidableEq, Repr

/-- Der Rest (Cent) der Reihe nach an die Forderungen, je bis zu ihrer Luft (Betrag minus abgerundeter Anteil, der Anteil nach der Funktion); was keine Luft findet, bleibt unverteilt.
    * Keine Stelle des Gesetzes; Baustein für `tilgungNach125`. -/
def luft125 (n : Nat) (f : Nat → Nat) : List Nat → List Nat
  | [] => []
  | b :: bs => (f b + min n (b - f b)) :: luft125 (n - min n (b - f b)) f bs

/-- **§ 125 Abs 2 Satz 1 (je Rundung):** Die Tilgung von Forderungen gleicher Rangordnung (Beträge in Cent) aus der Summe in Cent: reicht sie, jede ganz; sonst ‚nach Verhältnis ihrer Gesamtbeträge‘, auf ganze Cent nach `Rundung125`. Keine Forderung erhält mehr als ihren Betrag (`tilgung125_hoechstens`).
    * @key p125/abs2/satz1 -/
def tilgungNach125 (r : Rundung125) (summe : Nat) (betraege : List Nat) : List Nat :=
  if betraege.sum ≤ summe then betraege
  else
    let f := fun b => b * summe / betraege.sum
    match r with
    | .abwaerts => betraege.map f
    | .restAnErsten => luft125 (summe - (betraege.map f).sum) f betraege

/-- **§ 125 Abs 2 Satz 1 (beide Rundungen):** je Forderung der Rahmen zwischen der Zuweisung nach `Rundung125.abwaerts` und der nach `Rundung125.restAnErsten` (gleich, wo die Rundung nichts ändert).
    * @key p125/abs2/satz1 -/
def tilgung125 (summe : Nat) (betraege : List Nat) : List (Nat × Nat) :=
  List.zip (tilgungNach125 .abwaerts summe betraege) (tilgungNach125 .restAnErsten summe betraege)

/-- Ob innerhalb einer Stufe des § 124 (Z 2, Z 3 gleichen Rangs) und des § 126 Satz 1 nach dem Verhältnis getilgt wird. § 125 Abs 2 Satz 1 steht bei der Tilgung der Forderungen der betreibenden Gläubiger; die Übertragung auf die Stufen der §§ 124 und 126 ist eine Analogie (Lesart, keine Voreinstellung). -/
inductive Teilung124 where
  /-- Nach dem Verhältnis wie § 125 Abs 2 Satz 1 (Analogie). -/
  | verhaeltnis
  /-- Die Teilung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§§ 124 bis 126, Reihenfolge (je Rundung):** Die Zuweisungen an die Rangstufen (je eine Liste von Beträgen gleicher Rangordnung in Cent) aus den Ertragsüberschüssen in Cent, in der Reihenfolge der Stufen. Reicht der Rest für eine Stufe, wird sie ganz berichtigt und der Rest geht weiter; reicht er nicht, wird sie nach `tilgungNach125` getilgt (in den Stufen der §§ 124 und 126 nach `Teilung124.verhaeltnis`, siehe `bestimmt126`), und die späteren Stufen erhalten nichts (‚in der nachstehend angegebenen Reihenfolge‘, § 124 Satz 1; ‚gelangt zum Zug, wenn sämtliche vorausgehende Forderungen … getilgt sind‘, § 125 Abs 1 Satz 3).
    * @key p124/t1/satz1
    * @key p125/abs1/satz1
    * @key p125/abs1/satz3 -/
def stufen124 (r : Rundung125) : Nat → List (List Nat) → List (List Nat)
  | _, [] => []
  | rest, l :: ls =>
    if l.sum ≤ rest then l :: stufen124 r (rest - l.sum) ls
    else tilgungNach125 r rest l :: ls.map (fun m => m.map fun _ => 0)

/-- Die Stelle der ersten Stufe, die der Rest nicht ganz deckt; alle gedeckt: `none`.
    * Keine Stelle des Gesetzes; Baustein für `bestimmt126`. -/
def ersteUngedeckte124 : Nat → List (List Nat) → Option Nat
  | _, [] => none
  | rest, l :: ls => if l.sum ≤ rest then (ersteUngedeckte124 (rest - l.sum) ls).map (· + 1) else some 0

/-- **§ 126 Satz 2:** Der Rest für den Verpflichteten in Cent: was ‚nach Berichtigung aller dieser Ansprüche erübrigt‘; bleibt eine Stufe unberichtigt, nichts.
    * @key p126/t1/satz2 -/
def rest126 : Nat → List (List Nat) → Nat
  | rest, [] => rest
  | rest, l :: ls => if l.sum ≤ rest then rest126 (rest - l.sum) ls else 0

/-- Die Rangstufen der Verteilung (§§ 124 bis 126): Z 1 (Verwalter), Z 2 (Gebühren, Steuern und Abgaben als eine Stufe), Z 3 nach Rang, die betriebenen Forderungen nach Rang (§ 125), die nachstehenden Leistungen nach Rang (§ 126 Satz 1).
    * Keine Stelle des Gesetzes; Baustein für `verteilung126`. -/
def rangstufen126 (verwalter : Nat) (z2 : List Nat) (z3 betriebene nachrangig : List (List Nat)) : List (List Nat) :=
  [verwalter] :: z2 :: (z3 ++ betriebene ++ nachrangig)

/-- **§§ 122 und 124 bis 126 (je Rundung):** Die Verteilung der Ertragsüberschüsse: Die Ertragsüberschüsse sind die Erträgnisse nach Abzug der unmittelbar berichtigten Auslagen (§ 122 Satz 1, `Ertraege113.ueberschuss121`; Beträge in Cent). Sie gehen in der Reihenfolge von `rangstufen126` an die Stufen (`stufen124`); ein Rest geht an den Verpflichteten (`rest126`).
    * @key p122/t1/satz1
    * @key p124/t1/satz1
    * @key p125/abs1/satz1
    * @key p126/t1/satz1
    * @key p126/t1/satz2 -/
def verteilung126 (r : Rundung125) (ertraegnisse : Nat) (auslagen : List Nat) (verwalter : Nat) (z2 : List Nat)
    (z3 betriebene nachrangig : List (List Nat)) : List (List Nat) × Nat :=
  let u := Ertraege113.ueberschuss121 ertraegnisse auslagen
  let st := rangstufen126 verwalter z2 z3 betriebene nachrangig
  (stufen124 r u st, rest126 u st)

/-- **§§ 124 bis 126 (je Lesart `Teilung124`):** Ist die Teilung in `verteilung126` bestimmt? Nach dem Verhältnis stets (`ja`). Ist die Analogie offen: `offen`, wenn die erste nicht ganz gedeckte Stufe eine des § 124 (Z 2, Z 3) oder des § 126 mit mindestens zwei Forderungen ist; reicht der Überschuss für alle, steht die nicht gedeckte Stufe bei § 125 (dessen Abs 2 Satz 1 gilt unmittelbar) oder hat sie nur eine Forderung: `ja`.
    * @key p124/t1/satz1
    * @key p126/t1/satz1 -/
def bestimmt126 (a : Teilung124) (ertraegnisse : Nat) (auslagen : List Nat) (verwalter : Nat) (z2 : List Nat)
    (z3 betriebene nachrangig : List (List Nat)) : Wertung :=
  let st := rangstufen126 verwalter z2 z3 betriebene nachrangig
  match a, ersteUngedeckte124 (Ertraege113.ueberschuss121 ertraegnisse auslagen) st with
  | .verhaeltnis, _ => .ja
  | .offen, none => .ja
  | .offen, some i =>
    let analog := decide (i < 2 + z3.length) || decide (2 + z3.length + betriebene.length ≤ i)
    if analog && decide (2 ≤ (st.getD i []).length) then .offen else .ja

/-- Worauf sich ‚länger als drei Jahre rückständig‘ in § 125 Abs 2 Satz 2 bezieht (Lesart, keine Voreinstellung). -/
inductive Bezug125 where
  /-- Auf die Bewilligung der Zwangsverwaltung (wie § 124 Z 2). -/
  | bewilligung
  /-- Auf die Verteilungstagsatzung. -/
  | tagsatzung
  deriving DecidableEq, Repr

/-- **§ 125 Abs 2 Satz 2 (je Lesart):** Gehen die Forderungen der betreibenden Gläubiger der Steuer, Gebühr oder öffentlichen Abgabe bei der Befriedigung aus den Ertragsüberschüssen voraus? Ist sie ‚pfandrechtlich nicht sichergestellt‘ (Tatsache) und ‚länger als drei Jahre rückständig‘ (gezählt mit `Verwalter79.innerhalb80b` bis zum Bezugstag nach `Bezug125`; Jahrestag `offen`): `besteht`; sonst sagt Satz 2 nichts.
    * @key p125/abs2/satz2 -/
def abgabeNach125 (b : Bezug125) (ein : Einleitung97) (tagsatzung faellig : KalenderTag) (pfandrechtlich : Bool) : Ausgang :=
  let bezug := match b with
    | .bewilligung => ein.bewilligung
    | .tagsatzung => tagsatzung
  if pfandrechtlich then .nichtGeregelt
  else match Verwalter79.innerhalb80b 3 faellig bezug with
    | .nein => .besteht
    | .offen => .offen
    | .ja => .nichtGeregelt

/-- **§ 125 Abs 2 Satz 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p125/abs2/satz2 -/
def abgabe125 (ein : Einleitung97) (tagsatzung faellig : KalenderTag) (pfandrechtlich : Bool) : Ausgang :=
  beide5b (abgabeNach125 .bewilligung ein tagsatzung faellig pfandrechtlich)
    (abgabeNach125 .tagsatzung ein tagsatzung faellig pfandrechtlich)

/-! ## Anmeldung (§ 127) -/

/-- **§ 127 Abs 2 Satz 2 mit § 210 Abs 1 (sinngemäß), Fristende:** Der Tag, bis zu dem anzumelden ist: ‚spätestens 14 Tage vor der Tagsatzung‘. Zurückberechnete Frist (`Fristfunktion.rueckwaerts`): Fällt der Tag auf einen Sonntag oder Feiertag, ist offen, ob schon am vorangehenden Werktag anzumelden ist.
    * @key p127/abs2/satz2 -/
def anmeldefristEnde127 (k : Fristkalender) (tagsatzung : KalenderTag) : Ende :=
  Fristfunktion.rueckwaerts.ende k (tagsatzung.val.toTag - 14)

/-- Wie eine Anmeldung erst nach der Tagsatzung wirkt (§ 127 mit § 210 sinngemäß; Lesart, keine Voreinstellung). -/
inductive Spaet127 where
  /-- Wie keine Anmeldung (§ 127 Abs 1 Satz 1, ‚nur nach Anmeldung‘; die Verteilung ist dann verhandelt). -/
  | wieKeine
  /-- Nach § 210 Abs 1 ‚widrigens … nur insoweit …, als sie sich aus dem Grundbuch … ergeben‘. -/
  | grundbuch
  deriving DecidableEq, Repr

/-- **§ 127 (je Sicht und Lesart):** Ist der Anspruch bei der Verteilung im angemeldeten Umfang zu berücksichtigen? Forderungen, zu deren Gunsten die Zwangsverwaltung bewilligt wurde: von Amts wegen (`besteht`, Abs 1 Satz 2). Sonst ‚nur nach Anmeldung‘ (Abs 1 Satz 1): ohne Anmeldung `ausgeschlossen`; bis zur Tagsatzung sind auch verspätete Anmeldungen zu berücksichtigen (§ 210 Abs 2 Satz 1 sinngemäß, ‚spätestens aber bei der Tagsatzung‘). Eine Anmeldung erst nach der Tagsatzung (Tag der Anmeldung als Eingabe) regelt weder § 127 noch § 210 Abs 2 ausdrücklich: nach dem **Wortlaut** je Lesart `Spaet127` wie keine (`ausgeschlossen`) oder nach dem Grundbuchstand (Wertung); nach der **Rechtsprechung** zur früheren Fassung ‚bei sonstigem Ausschluß … spätestens bei der Tagsatzung‘ (OGH RS0002634): `ausgeschlossen`. Nach dem **Wortlaut** mit § 210 Abs 1 sinngemäß: Fehlen die Urkunden zum Nachweis und liegen sie nicht schon bei den Akten (Tatsache), wird der Anspruch ‚nur insoweit berücksichtigt …, als [er sich] aus dem Grundbuch als rechtsbeständig und zur Befriedigung geeignet [ergibt]‘ (Wertung: ja `besteht`, nein `ausgeschlossen`). Das gilt in beiden Sichten: Die Rechtsprechung, nach der in § 127 Abs 2 das Erfordernis des § 210 fehle, erging zur Fassung vor dem Verweis auf § 210 und ist nicht gerechnet (siehe Spannungen).
    * @key p127/abs1/satz1
    * @key p127/abs1/satz2
    * @key p127/abs2/satz2 -/
def beruecksichtigungNach127 (s : Sicht5b) (l : Spaet127) (betrieben : Bool) (anmeldung : Option KalenderTag)
    (tagsatzung : KalenderTag) (urkunden : Bool) (ausGrundbuch : Wertung) : Ausgang :=
  let nachGrundbuch : Ausgang := match ausGrundbuch with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen
  if betrieben then .besteht
  else match anmeldung with
    | none => .ausgeschlossen
    | some a =>
      if tagsatzung.val.toTag < a.val.toTag then
        match s, l with
        | .wortlaut, .grundbuch => nachGrundbuch
        | _, _ => .ausgeschlossen
      else if urkunden then .besteht
      else nachGrundbuch

/-- **§ 127 (beide Sichten und Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p127/abs1/satz1 -/
def beruecksichtigung127 (betrieben : Bool) (anmeldung : Option KalenderTag) (tagsatzung : KalenderTag) (urkunden : Bool)
    (ausGrundbuch : Wertung) : Ausgang :=
  beide5b
    (beide5b (beruecksichtigungNach127 .wortlaut .wieKeine betrieben anmeldung tagsatzung urkunden ausGrundbuch)
      (beruecksichtigungNach127 .wortlaut .grundbuch betrieben anmeldung tagsatzung urkunden ausGrundbuch))
    (beide5b (beruecksichtigungNach127 .rechtsprechung .wieKeine betrieben anmeldung tagsatzung urkunden ausGrundbuch)
      (beruecksichtigungNach127 .rechtsprechung .grundbuch betrieben anmeldung tagsatzung urkunden ausGrundbuch))

/-- **§ 127 Abs 2 Satz 2 mit § 210 Abs 2 Satz 2 (sinngemäß):** Sind dem säumigen Gläubiger die Kosten der Beteiligten für die erstreckte Verhandlung aufzuerlegen? Angemeldet nach dem Ende der Frist des § 210 Abs 1 (`anmeldefristEnde127`), spätestens bei der Tagsatzung, und die Verhandlung musste ‚auf Grund der verspäteten Anmeldung‘ erstreckt werden (Tatsache): `besteht`; am offenen Ende `offen`; sonst sagt Satz 2 nichts. Die Höhe setzt das Gericht nach freier Überzeugung fest (nicht modelliert).
    * @key p127/abs2/satz2 -/
def kosten127 (k : Fristkalender) (anmeldung tagsatzung : KalenderTag) (erstreckt : Bool) : Ausgang :=
  if !erstreckt || decide (tagsatzung.val.toTag < anmeldung.val.toTag) then .nichtGeregelt
  else match (anmeldefristEnde127 k tagsatzung).rechtzeitig anmeldung.val.toTag with
    | .ja => .nichtGeregelt
    | .nein => .besteht
    | .offen => .offen

/-- **§ 127 Abs 2 Satz 1 (je Sicht):** Darf dem Gläubiger mehr zugewiesen werden als der in der Anmeldung angegebene Betrag (Cent)? Nach dem **Wortlaut** ist der Betrag ‚anzugeben‘; eine Folge für die Zuweisung nennt Satz 1 nicht (‚nicht geregelt‘, bis zum Betrag `besteht`). Nach der **Rechtsprechung** kann eine Zuweisung ‚nur im Rahmen einer solchen Anmeldung erfolgen‘ (OGH RS0002619): darüber `ausgeschlossen`.
    * @key p127/abs2/satz1 -/
def zuweisungNach127 (s : Sicht5b) (angemeldet zugewiesen : Nat) : Ausgang :=
  if zugewiesen ≤ angemeldet then .besteht
  else match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .ausgeschlossen

/-- **§ 127 Abs 2 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p127/abs2/satz1 -/
def zuweisung127 (angemeldet zugewiesen : Nat) : Ausgang :=
  beide5b (zuweisungNach127 .wortlaut angemeldet zugewiesen) (zuweisungNach127 .rechtsprechung angemeldet zugewiesen)

/-! ## Sätze -/

/-- **§ 122 (Beispiele), Spannung (OGH RS0002611):** Nach der Rechnung stets. Nach einer Zwischenrechnung auf Antrag mit hinreichenden Zahlungsmitteln: steht unbestritten fest, dass ein Ertragsüberschuss vorliegt, nach beiden Sichten zulässig; ist das nicht so, nach dem Wortlaut zulässig, nach der Rechtsprechung ausgeschlossen (beide zusammen `offen`). Ohne Antrag: nach der Lesart `ausgeschlossen` oder ‚nicht geregelt‘. Nach mehreren Perioden von Amts wegen, wenn die Verhandlung unzweckmäßig ist und niemand leidet: zulässig. Steht der Überschuss nicht fest, ist die Zwischenverteilung nach der Rechtsprechung in jeder Lesart ausgeschlossen, ist das offen, `offen`; ohne Antrag oder ohne hinreichende Mittel gilt die Lesart. -/
theorem zeitpunkt122_beispiele :
    zeitpunkt122 .nachRechnung false .nein .nein .nein .nein = .besteht ∧
    zeitpunkt122 .zwischenrechnung true .ja .ja .nein .nein = .besteht ∧
    zeitpunktNach122 .wortlaut .abschliessend .zwischenrechnung true .ja .nein .nein .nein = .besteht ∧
    zeitpunktNach122 .rechtsprechung .abschliessend .zwischenrechnung true .ja .nein .nein .nein = .ausgeschlossen ∧
    zeitpunkt122 .zwischenrechnung true .ja .nein .nein .nein = .offen ∧
    zeitpunktNach122 .wortlaut .abschliessend .zwischenrechnung false .ja .ja .nein .nein = .ausgeschlossen ∧
    zeitpunktNach122 .wortlaut .offeneRegel .zwischenrechnung false .ja .ja .nein .nein = .nichtGeregelt ∧
    zeitpunkt122 .zwischenrechnung false .ja .ja .nein .nein = .offen ∧
    zeitpunkt122 .nachMehrerenPerioden false .nein .nein .ja .ja = .besteht ∧
    zeitpunktNach122 .rechtsprechung .offeneRegel .nachMehrerenPerioden false .nein .nein .ja .nein = .nichtGeregelt ∧
    zeitpunkt122 .nachMehrerenPerioden false .nein .nein .offen .ja = .offen ∧
    zeitpunkt122 .zwischenrechnung false .ja .nein .nein .nein = .offen ∧
    zeitpunktNach122 .rechtsprechung .offeneRegel .zwischenrechnung true .ja .nein .nein .nein = .ausgeschlossen ∧
    zeitpunktNach122 .rechtsprechung .offeneRegel .zwischenrechnung true .ja .offen .nein .nein = .offen ∧
    zeitpunktNach122 .rechtsprechung .abschliessend .zwischenrechnung false .ja .ja .nein .nein = .ausgeschlossen ∧
    zeitpunktNach122 .rechtsprechung .abschliessend .zwischenrechnung true .nein .ja .nein .nein = .ausgeschlossen := by decide

/-- **§ 123 Abs 1 (Beispiele), Spannung (OGH RS0115269):** Verpflichteter, betreibender Gläubiger und ein ausgewiesener, nicht unmittelbar befriedigter Berechtigter: zu laden. Die Abgabenbehörde ohne Ausweis: nach dem Wortlaut nicht geregelt, nach der Rechtsprechung beizuziehen (`offen`). Ein ausgewiesener, schon unmittelbar befriedigter Berechtigter: nach dem Wortlaut zu laden, der Rechtssatz sagt nichts (`offen`). Ohne Ausweis und für andere: nicht geregelt. -/
theorem ladung123_beispiele :
    ladung123 .verpflichteter = .besteht ∧ ladung123 .betreibenderGlaeubiger = .besteht ∧
    ladung123 (.berechtigter true false) = .besteht ∧
    ladungNach123 .wortlaut .abgabenbehoerde = .nichtGeregelt ∧ ladungNach123 .rechtsprechung .abgabenbehoerde = .besteht ∧
    ladung123 .abgabenbehoerde = .offen ∧
    ladung123 (.berechtigter true true) = .offen ∧
    ladung123 (.berechtigter false false) = .nichtGeregelt ∧ ladung123 .sonstiger = .nichtGeregelt := by decide

/-- **§ 123 Abs 2 und § 71 (für alle Wege und Verfügungen):** Die Bekanntmachung der Verteilungstagsatzung rechnet wie § 71 für ein Edikt, das kein Versteigerungsedikt ist (`Ediktsdatei71.bekanntmachung71`): in der Ediktsdatei stets, in Zeitungen oder sonst auch dann nicht, wenn das Gericht es verfügt. -/
theorem bekanntmachung123_wie_71 (w : Weg71) (verfuegt : Bool) :
    bekanntmachung123 w = Ediktsdatei71.bekanntmachung71 w false verfuegt := by
  cases w <;> cases verfuegt <;> rfl

/-- **§ 124 Z 1 (Beispiele):** Entlohnung 1 000 Euro, Barauslagen 200 Euro, Vorschüsse 500 Euro: zu berichtigen 700 Euro. Vorschüsse von 1 500 Euro decken alles: nichts. -/
theorem verwalter124_beispiele :
    verwalter124 100000 20000 50000 = 70000 ∧ verwalter124 100000 20000 150000 = 0 ∧
    verwalter124 100000 20000 120000 = 0 ∧ verwalter124 100000 20000 119999 = 1 := by decide

/-- **§ 124 Z 1 (für alle Beträge):** Decken die Vorschüsse Entlohnung und Barauslagen, ist nichts zu berichtigen; sonst ergeben zu berichtigender Betrag und Vorschüsse zusammen genau Entlohnung und Barauslagen. -/
theorem verwalter124_gedeckt (e b v : Nat) :
    (e + b ≤ v → verwalter124 e b v = 0) ∧ (v ≤ e + b → verwalter124 e b v + v = e + b) := by
  constructor
  · intro h
    by_cases hv : v ≤ e + b
    · simp only [verwalter124, hv, ↓reduceIte]; omega
    · simp only [verwalter124, hv, ↓reduceIte]
  · intro h
    simp only [verwalter124, h, ↓reduceIte]; omega

/-- **§ 124 Z 2 (Zeitraum am Feiertag):** Bewilligung am 8. 12. 2026 (Feiertag, `Ertraege113.einleitung113`). Gebühr fällig am 9. 12. 2023: nicht länger als drei Jahre rückständig; am 8. 12. 2023 `offen` (der Jahrestag ist der Feiertag, nichts verschiebt sich); am 7. 12. 2023 länger. Ab der Bewilligung fällig: `offen`. Grundsteuer zwei Jahre rückständig: Abgabe der Z 2; fällig am Jahrestag 8. 12. 2023: `offen`; Lohn: keine. -/
theorem gebuehr124_feiertag :
    gebuehr124 Ertraege113.einleitung113 (kt 2023 12 9) = .ja ∧
    gebuehr124 Ertraege113.einleitung113 (kt 2023 12 8) = .offen ∧
    gebuehr124 Ertraege113.einleitung113 (kt 2023 12 7) = .nein ∧
    gebuehr124 Ertraege113.einleitung113 (kt 2026 12 8) = .offen ∧
    gebuehr124 Ertraege113.einleitung113 (kt 2027 1 4) = .offen ∧
    abgabe124 Ertraege113.einleitung113 none (Ertraege113.posten113 (.abgabe .steuerLiegenschaft) (kt 2024 12 9) 1000)
      = some .ja ∧
    abgabe124 Ertraege113.einleitung113 none (Ertraege113.posten113 (.abgabe .steuerLiegenschaft) (kt 2021 12 9) 1000)
      = some .nein ∧
    abgabe124 Ertraege113.einleitung113 none (Ertraege113.posten113 (.abgabe .steuerLiegenschaft) (kt 2023 12 8) 1000)
      = some .offen ∧
    abgabe124 Ertraege113.einleitung113 none (Ertraege113.posten113 (.lohn .anderes) (kt 2026 12 9) 1000) = some .nein ∧
    abgabe124 Ertraege113.einleitung113 (some (kt 2026 1 1)) (Ertraege113.posten113 .kosten (kt 2026 12 9) 1000) = none := by
  decide

/-- **§ 124 Z 2 und Z 3 (Beispiele):** Grundsteuer von 500 Euro, davon 200 Euro schon nach § 120 unmittelbar berichtigt: in Z 2 noch 300 Euro. Ganz berichtigt: nichts mehr. Nichts berichtigt: 500 Euro. -/
theorem offen124_beispiele :
    offen124 (Ertraege113.posten113 (.abgabe .steuerLiegenschaft) (kt 2026 1 15) 50000) 20000 = some 30000 ∧
    offen124 (Ertraege113.posten113 (.abgabe .steuerLiegenschaft) (kt 2026 1 15) 50000) 50000 = some 0 ∧
    offen124 (Ertraege113.posten113 (.abgabe .steuerLiegenschaft) (kt 2026 1 15) 50000) 0 = some 50000 ∧
    offen124 (Ertraege113.posten113 (.abgabe .steuerLiegenschaft) (kt 2026 1 15) 50000) 50001 = none := by decide

/-- **§ 124 Z 2 und Z 3 (für alle Auslagen und Beträge):** Mehr berichtigt als der Betrag ist eine unmögliche Eingabe (`none`); sonst ergeben der offene und der berichtigte Betrag zusammen genau den Betrag der Auslage. -/
theorem offen124_unmoeglich (p : Posten120) (x : Nat) :
    (p.betrag < x → offen124 p x = none) ∧ (x ≤ p.betrag → (offen124 p x).map (· + x) = some p.betrag) := by
  constructor
  · intro h
    have : ¬ x ≤ p.betrag := by omega
    simp only [offen124, this, ↓reduceIte]
  · intro h
    simp only [offen124, h, ↓reduceIte, Option.map_some, Option.some.injEq]; omega

/-- **Spannung (OGH RS0113915):** Das Pfandrecht ist bei der Tagsatzung schon gelöscht, bestand aber bei Fälligkeit: nach dem Wortlaut `offen`, nach der Rechtsprechung sichergestellt. Bestand es zu beiden Zeiten, nach beiden. -/
theorem sichergestellt124_wortlaut_und_rechtsprechung :
    sichergestelltNach124 .wortlaut .nurBeiFaelligkeit = .offen ∧
    sichergestelltNach124 .rechtsprechung .nurBeiFaelligkeit = .ja ∧
    sichergestelltNach124 .rechtsprechung .nurBeiTagsatzung = .nein ∧
    sichergestelltNach124 .wortlaut .beide = .ja ∧ sichergestelltNach124 .rechtsprechung .beide = .ja ∧
    sichergestelltNach124 .wortlaut .keine = .nein := by decide

/-- Muster: Hypothekarzinsen mit dem Rang 3, unangefochten, sichergestellt und mit unbestrittenem Vorrang, fällig am Tag, 500 Euro.
    * Keine Stelle des Gesetzes; Eingabe für die Sätze. -/
def zinsen124 (rang : Nat) (faellig : KalenderTag) : Posten120 :=
  Ertraege113.posten113 (.wiederkehrend .ja .ja .ja rang) faellig 50000

/-- **§ 124 Z 3 und § 126 Satz 1 (Beispiele, Bewilligung am 8. 12. 2026):** Zinsen mit Rang 3, fällig am 1. 6. 2026: Der betreibende Gläubiger hat Rang 5: Z 3; Rang 2: § 126; Rang 3 (gleicher Rang): `offen`. Fällig am 1. 6. 2025 (außerhalb des letzten Jahres): weder Z 3 noch § 126. Eine Abschlagszahlung nach einer Vereinbarung erst nach der Bewilligung oder nach einer anfechtbaren: nicht erfasst; nach einer unanfechtbaren aus der Zeit vor der Bewilligung, fällig im letzten Jahr: Z 3, fällig am 1. 6. 2025: `offen`; nicht sichergestellt: nicht erfasst, Sicherstellung offen: `offen`. Lohn: keine Leistung der Z 5 (`none`). -/
theorem stelle124_beispiele :
    stelle124 Ertraege113.einleitung113 none .ja (zinsen124 3 (kt 2026 6 1)) 5 true = some .ja ∧
    stelle124 Ertraege113.einleitung113 none .ja (zinsen124 3 (kt 2026 6 1)) 5 false = some .nein ∧
    stelle124 Ertraege113.einleitung113 none .ja (zinsen124 3 (kt 2026 6 1)) 2 true = some .nein ∧
    stelle124 Ertraege113.einleitung113 none .ja (zinsen124 3 (kt 2026 6 1)) 2 false = some .ja ∧
    stelle124 Ertraege113.einleitung113 none .ja (zinsen124 3 (kt 2026 6 1)) 3 true = some .offen ∧
    stelle124 Ertraege113.einleitung113 none .ja (zinsen124 3 (kt 2025 6 1)) 5 true = some .nein ∧
    stelle124 Ertraege113.einleitung113 none .ja (zinsen124 3 (kt 2025 6 1)) 2 false = some .nein ∧
    stelle124 Ertraege113.einleitung113 none .offen (zinsen124 3 (kt 2026 6 1)) 5 true = some .offen ∧
    stelle124 Ertraege113.einleitung113 none .ja
      (Ertraege113.posten113 (.abschlag false .ja true .ja 3) (kt 2026 6 1) 1000) 5 true = some .nein ∧
    stelle124 Ertraege113.einleitung113 none .ja
      (Ertraege113.posten113 (.abschlag true .ja true .ja 3) (kt 2026 6 1) 1000) 5 true = some .ja ∧
    stelle124 Ertraege113.einleitung113 none .ja
      (Ertraege113.posten113 (.abschlag true .nein true .ja 3) (kt 2026 6 1) 1000) 5 true = some .nein ∧
    stelle124 Ertraege113.einleitung113 none .ja
      (Ertraege113.posten113 (.abschlag true .ja true .ja 3) (kt 2025 6 1) 1000) 5 true = some .offen ∧
    stelle124 Ertraege113.einleitung113 none .nein
      (Ertraege113.posten113 (.abschlag true .ja true .ja 3) (kt 2026 6 1) 1000) 5 true = some .nein ∧
    stelle124 Ertraege113.einleitung113 none .offen
      (Ertraege113.posten113 (.abschlag true .ja true .ja 3) (kt 2026 6 1) 1000) 5 true = some .offen ∧
    leistung124 Ertraege113.einleitung113 none .ja (Ertraege113.posten113 (.lohn .anderes) (kt 2026 6 1) 1000) = .nein ∧
    stelle124 Ertraege113.einleitung113 none .ja (Ertraege113.posten113 (.lohn .anderes) (kt 2026 6 1) 1000) 5 true
      = none := by decide

/-- **§ 124 Z 3 und § 126 Satz 1 (für alle Ränge):** Eine Leistung steht nie zugleich in Z 3 und in § 126: Ist sie nach dem Rang in Z 3 (`ja`), ist sie es nach § 126 nicht (`nein`), und umgekehrt. -/
theorem stelle124_getrennt (ein : Einleitung97) (ende : Option KalenderTag) (si : Wertung) (p : Posten120) (b : Nat) (w : Wertung)
    (h : stelle124 ein ende si p b true = some w) (hw : w = .ja) : stelle124 ein ende si p b false = some .nein := by
  subst hw
  unfold stelle124 at *
  cases hv : vorrang124 p b with
  | none => simp [hv] at h
  | some v =>
    simp only [hv, Option.map_some, Option.some.injEq] at h ⊢
    cases hl : leistung124 ein ende si p <;> cases v <;> simp_all [Wertung.und, Wertung.nicht]

/-- **§ 125 Abs 1 Satz 2 und § 104 (für alle Zeitpunkte):** Ohne vorher erworbenes Pfandrecht geht ein betreibender Gläubiger dem anderen genau dann vor, wenn er nach § 104 Abs 1 Satz 2 dem vorgeht, der die Zwangsverwaltung erst nach seinem Zeitpunkt erwirkt (`Wirkung102.vorrang104`). -/
theorem vorgehend125_wie_104 (w : Wertung) (za zb ba bb : Nat) :
    (vorgehend125 ⟨za, none, ba⟩ ⟨zb, none, bb⟩ = .besteht) ↔
      Wirkung102.vorrang104 w .liegenschaft (some za) .zwangsverwaltung zb = .besteht := by
  simp only [vorgehend125, rang125, Wirkung102.vorrang104, Zwangsverwaltung97.liegenschaft131]
  by_cases h : GBG.Rangordnung.geht_vor za zb = true
  · simp [h]
  · by_cases h2 : GBG.Rangordnung.geht_vor zb za = true <;> simp [h, h2]

/-- **§ 125 Abs 1 Satz 2 (Beispiele):** A hat den Zeitpunkt 10, B den Zeitpunkt 20: A geht vor. Hat B für seine Forderung ein vorher erworbenes Pfandrecht mit Rang 5, geht B vor. Gleicher Zeitpunkt ohne Pfandrecht: keine Reihenfolge (Tilgung nach dem Verhältnis). Ein Pfandrecht mit späterem Rang ändert nichts. -/
theorem vorgehend125_beispiele :
    vorgehend125 ⟨10, none, 100⟩ ⟨20, none, 100⟩ = .besteht ∧
    vorgehend125 ⟨10, none, 100⟩ ⟨20, some 5, 100⟩ = .ausgeschlossen ∧
    vorgehend125 ⟨20, some 5, 100⟩ ⟨10, none, 100⟩ = .besteht ∧
    vorgehend125 ⟨10, none, 100⟩ ⟨10, none, 300⟩ = .nichtGeregelt ∧
    vorgehend125 ⟨10, none, 100⟩ ⟨20, some 30, 100⟩ = .besteht := by decide

/-- **§ 125 Abs 2 Satz 1 (Beispiele):** 1 000 Euro für Forderungen von 3 000 und 1 000 Euro gleichen Rangs: 750 und 250 Euro nach beiden Rundungen. Reicht die Summe, jede ganz. 100 Euro für drei Forderungen zu je 100 Euro: abwärts je 33,33 Euro und ein Cent unverteilt, sonst erhält die erste 33,34 Euro. Zwei Cent für drei Forderungen zu je einem Cent: abwärts je null, sonst je ein Cent an die ersten beiden (keine mehr als ihren Betrag); der Rahmen je Forderung reicht von null bis einen Cent. Ein Cent für Forderungen von null, einem und einem Cent: die erste hat keine Luft, der Cent geht an die zweite. -/
theorem tilgung125_beispiele :
    tilgungNach125 .abwaerts 100000 [300000, 100000] = [75000, 25000] ∧
    tilgungNach125 .restAnErsten 100000 [300000, 100000] = [75000, 25000] ∧
    tilgungNach125 .restAnErsten 500000 [300000, 100000] = [300000, 100000] ∧
    tilgungNach125 .abwaerts 10000 [10000, 10000, 10000] = [3333, 3333, 3333] ∧
    tilgungNach125 .restAnErsten 10000 [10000, 10000, 10000] = [3334, 3333, 3333] ∧
    tilgungNach125 .abwaerts 2 [1, 1, 1] = [0, 0, 0] ∧
    tilgungNach125 .restAnErsten 2 [1, 1, 1] = [1, 1, 0] ∧
    tilgungNach125 .restAnErsten 1 [0, 1, 1] = [0, 1, 0] ∧
    tilgung125 2 [1, 1, 1] = [(0, 1), (0, 1), (0, 0)] ∧
    tilgung125 100000 [300000, 100000] = [(75000, 75000), (25000, 25000)] := by decide

/-- Hilfssatz: Die Summe zweier abgerundeter Anteile ist höchstens der abgerundete Anteil der Summe.
    * Keine Stelle des Gesetzes; Baustein für `summe_anteile125`. -/
theorem add_div125 (a b t : Nat) : a / t + b / t ≤ (a + b) / t := by
  rcases Nat.eq_zero_or_pos t with h0 | h0
  · subst h0; simp
  · rw [Nat.le_div_iff_mul_le h0, Nat.add_mul]
    have := Nat.div_mul_le_self a t
    have := Nat.div_mul_le_self b t
    omega

/-- Hilfssatz: Die Summe abgerundeter Anteile ist höchstens der abgerundete Anteil der Summe.
    * Keine Stelle des Gesetzes; Baustein für `tilgung125_hoechstens`. -/
theorem summe_anteile125 (s t : Nat) : ∀ l : List Nat, (l.map fun b => b * s / t).sum ≤ l.sum * s / t
  | [] => by simp
  | b :: l => by
    have ih := summe_anteile125 s t l
    simp only [List.map_cons, List.sum_cons]
    have h1 := add_div125 (b * s) (l.sum * s) t
    have h2 : (b + l.sum) * s = b * s + l.sum * s := Nat.add_mul _ _ _
    rw [h2]; omega

/-- Hilfssatz: Eine Stufe aus lauter Nullen ergibt null.
    * Keine Stelle des Gesetzes; Baustein für die Sätze über `stufen124`. -/
theorem summe_null124 : ∀ m : List Nat, (m.map fun _ => (0 : Nat)).sum = 0
  | [] => rfl
  | _ :: m => by simp only [List.map_cons, List.sum_cons, summe_null124 m]

/-- Hilfssatz: Stufen aus lauter Nullen ergeben null.
    * Keine Stelle des Gesetzes; Baustein für `stufen124_erhaltung`. -/
theorem summe_null124_stufen : ∀ ls : List (List Nat), ((ls.map fun m => m.map fun _ => (0 : Nat)).map List.sum).sum = 0
  | [] => rfl
  | m :: ls => by simp only [List.map_cons, List.sum_cons, summe_null124 m, summe_null124_stufen ls]

/-- Hilfssatz: In einer Liste, die mit sich selbst gepaart ist, ist jedes erste Glied höchstens das zweite.
    * Keine Stelle des Gesetzes; Baustein für `tilgung125_hoechstens`. -/
theorem zip_selbst125 : ∀ l : List Nat, ∀ p ∈ l.zip l, p.1 ≤ p.2
  | [] => by simp
  | b :: l => by
    intro p hp
    simp only [List.zip_cons_cons, List.mem_cons] at hp
    rcases hp with rfl | hp
    · exact Nat.le_refl _
    · exact zip_selbst125 l p hp

/-- Hilfssatz: Ist jeder Anteil höchstens der Betrag, so auch in der gepaarten Liste.
    * Keine Stelle des Gesetzes; Baustein für `tilgung125_hoechstens`. -/
theorem zip_map125 (f : Nat → Nat) (hf : ∀ b, f b ≤ b) : ∀ l : List Nat, ∀ p ∈ (l.map f).zip l, p.1 ≤ p.2
  | [] => by simp
  | b :: l => by
    intro p hp
    simp only [List.map_cons, List.zip_cons_cons, List.mem_cons] at hp
    rcases hp with rfl | hp
    · exact hf b
    · exact zip_map125 f hf l p hp

/-- Hilfssatz: Länge und Summe nach `luft125`: so lang wie die Beträge, mindestens die Summe der Anteile, höchstens sie plus der Rest.
    * Keine Stelle des Gesetzes; Baustein für `tilgung125_hoechstens` und `rundung125_grenze`. -/
theorem luft125_summe (f : Nat → Nat) : ∀ (n : Nat) (l : List Nat),
    (luft125 n f l).length = l.length ∧ (l.map f).sum ≤ (luft125 n f l).sum ∧ (luft125 n f l).sum ≤ (l.map f).sum + n
  | _, [] => by simp [luft125]
  | n, b :: l => by
    have ih := luft125_summe f (n - min n (b - f b)) l
    simp only [luft125, List.length_cons, List.map_cons, List.sum_cons]
    have hm : min n (b - f b) ≤ n := Nat.min_le_left _ _
    generalize min n (b - f b) = m at *
    omega

/-- Hilfssatz: Ist jeder Anteil höchstens der Betrag, erhält nach `luft125` keine Forderung mehr als ihren Betrag.
    * Keine Stelle des Gesetzes; Baustein für `tilgung125_hoechstens`. -/
theorem luft125_je (f : Nat → Nat) (hf : ∀ b, f b ≤ b) : ∀ (n : Nat) (l : List Nat), ∀ p ∈ (luft125 n f l).zip l, p.1 ≤ p.2
  | _, [] => by simp [luft125]
  | n, b :: l => by
    intro p hp
    simp only [luft125, List.zip_cons_cons, List.mem_cons] at hp
    rcases hp with rfl | hp
    · have := hf b
      have : min n (b - f b) ≤ b - f b := Nat.min_le_right _ _
      show f b + min n (b - f b) ≤ b
      omega
    · exact luft125_je f hf _ l p hp

/-- Hilfssatz: Nach `luft125` erhält jede Forderung mindestens ihren abgerundeten Anteil.
    * Keine Stelle des Gesetzes; Baustein für `rundung125_grenze`. -/
theorem luft125_ueber (f : Nat → Nat) : ∀ (n : Nat) (l : List Nat), ∀ p ∈ (l.map f).zip (luft125 n f l), p.1 ≤ p.2
  | _, [] => by simp [luft125]
  | n, b :: l => by
    intro p hp
    simp only [luft125, List.map_cons, List.zip_cons_cons, List.mem_cons] at hp
    rcases hp with rfl | hp
    · exact Nat.le_add_right _ _
    · exact luft125_ueber f _ l p hp

/-- Hilfssatz: Ist die Summe kleiner als der Nenner, ist jeder abgerundete Anteil höchstens der Betrag.
    * Keine Stelle des Gesetzes; Baustein für `tilgung125_hoechstens`. -/
theorem anteil125 (s t : Nat) (h : s ≤ t) (b : Nat) : b * s / t ≤ b := by
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm t b]
  exact Nat.mul_le_mul_left b h

/-- **§ 125 Abs 2 Satz 1 (für alle Rundungen, Summen und Beträge):** Die Tilgung nach dem Verhältnis verteilt nie mehr als die Summe, gibt jeder Forderung einen Betrag und keiner Forderung mehr als ihren Betrag. -/
theorem tilgung125_hoechstens (r : Rundung125) (s : Nat) (l : List Nat) :
    (tilgungNach125 r s l).sum ≤ s ∧ (tilgungNach125 r s l).length = l.length ∧
    ∀ p ∈ (tilgungNach125 r s l).zip l, p.1 ≤ p.2 := by
  by_cases h : l.sum ≤ s
  · have e : tilgungNach125 r s l = l := by simp [tilgungNach125, h]
    rw [e]; exact ⟨h, rfl, zip_selbst125 l⟩
  · have h1 := summe_anteile125 s l.sum l
    have h2 : l.sum * s / l.sum ≤ s := by
      rcases Nat.eq_zero_or_pos l.sum with h0 | h0
      · omega
      · rw [Nat.mul_comm]; exact Nat.le_of_eq (Nat.mul_div_cancel s h0)
    have hf : ∀ b, b * s / l.sum ≤ b := anteil125 s l.sum (by omega)
    cases r with
    | abwaerts =>
      have e : tilgungNach125 .abwaerts s l = l.map fun b => b * s / l.sum := by simp [tilgungNach125, h]
      rw [e]; exact ⟨by omega, by simp, zip_map125 _ hf l⟩
    | restAnErsten =>
      have e : tilgungNach125 .restAnErsten s l
          = luft125 (s - (l.map fun b => b * s / l.sum).sum) (fun b => b * s / l.sum) l := by
        simp [tilgungNach125, h]
      rw [e]
      have k := luft125_summe (fun b => b * s / l.sum) (s - (l.map fun b => b * s / l.sum).sum) l
      exact ⟨by omega, k.1, luft125_je _ hf _ l⟩

/-- Hilfssatz: Jeder abgerundete Anteil verliert weniger als einen Cent: Summe mal Anteil plus Zahl der Forderungen ist höchstens der Nenner mal (Summe der Anteile plus Zahl).
    * Keine Stelle des Gesetzes; Baustein für `rundung125_grenze`. -/
theorem rest_anteile125 (s t : Nat) (ht : 0 < t) : ∀ l : List Nat,
    l.sum * s + l.length ≤ t * ((l.map fun b => b * s / t).sum + l.length)
  | [] => by simp
  | b :: l => by
    have ih := rest_anteile125 s t ht l
    have hd := Nat.div_add_mod (b * s) t
    have hm := Nat.mod_lt (b * s) ht
    simp only [List.sum_cons, List.map_cons, List.length_cons, Nat.add_mul, Nat.mul_add] at ih ⊢
    generalize b * s / t = q at *
    generalize b * s % t = m at *
    generalize t * q = tq at *
    omega

/-- **§ 125 Abs 2 Satz 1, Rundung (für alle Summen und Beträge):** Nach beiden Rundungen ist die Summe der Zuweisungen höchstens die Summe und keine Zuweisung höher als die Forderung (`tilgung125_hoechstens`); die Lesarten weichen in der Summe um weniger Cent ab, als die Stufe Forderungen hat, und nach der zweiten erhält jede Forderung mindestens so viel wie nach der ersten. -/
theorem rundung125_grenze (s : Nat) (l : List Nat) (hl : l ≠ []) :
    (tilgungNach125 .abwaerts s l).sum ≤ (tilgungNach125 .restAnErsten s l).sum ∧
    (tilgungNach125 .restAnErsten s l).sum < (tilgungNach125 .abwaerts s l).sum + l.length ∧
    ∀ p ∈ (tilgungNach125 .abwaerts s l).zip (tilgungNach125 .restAnErsten s l), p.1 ≤ p.2 := by
  have hlen : 0 < l.length := List.length_pos_iff.mpr hl
  by_cases h : l.sum ≤ s
  · simp only [tilgungNach125, h, ↓reduceIte]; exact ⟨Nat.le_refl _, by omega, zip_selbst125 l⟩
  · have ht : 0 < l.sum := by omega
    have hs := (tilgung125_hoechstens .restAnErsten s l).1
    simp only [tilgungNach125, h, ↓reduceIte] at hs ⊢
    have k := luft125_summe (fun b => b * s / l.sum) (s - (l.map fun b => b * s / l.sum).sum) l
    have hr := rest_anteile125 s l.sum ht l
    have hlt : l.sum * s < l.sum * ((l.map fun b => b * s / l.sum).sum + l.length) := by omega
    have := Nat.lt_of_mul_lt_mul_left hlt
    exact ⟨k.2.1, by omega, luft125_ueber _ _ l⟩

/-- Hilfssatz: `zahlungen121` ohne Erträgnisse zahlt nichts.
    * Keine Stelle des Gesetzes; Baustein für `stufen124_wie_121`. -/
theorem zahlungen121_null : ∀ k : List Nat, Ertraege113.zahlungen121 0 k = k.map fun _ => 0
  | [] => rfl
  | x :: k => by simp only [Ertraege113.zahlungen121, Nat.zero_min, Nat.sub_zero, zahlungen121_null k, List.map_cons]

/-- **§ 119 Abs 1 und §§ 124, 125 (für alle Rundungen, Summen und Beträge):** Besteht jede Stufe aus einer einzigen Forderung, rechnet die Reihenfolge der Verteilung wie die Zahlungen nach `Ertraege113.zahlungen121`. -/
theorem stufen124_wie_121 (r : Rundung125) : ∀ (u : Nat) (l : List Nat),
    stufen124 r u (l.map fun b => [b]) = (Ertraege113.zahlungen121 u l).map fun b => [b]
  | _, [] => rfl
  | u, b :: l => by
    simp only [List.map_cons, stufen124, Ertraege113.zahlungen121]
    have hs : [b].sum = b := by simp
    by_cases h : b ≤ u
    · simp only [hs, h, ↓reduceIte, Nat.min_eq_right h, stufen124_wie_121 r (u - b) l]
    · have h0 : 0 < b := by omega
      have e : tilgungNach125 r u [b] = [u] := by
        cases r <;> simp [tilgungNach125, h, Nat.mul_div_cancel_left u h0, luft125]
      simp only [hs, h, ↓reduceIte, e, Nat.min_eq_left (Nat.le_of_lt (Nat.lt_of_not_le h)), Nat.sub_self,
        zahlungen121_null, List.map_map]
      rfl

/-- **§ 125 Abs 1 Satz 3 (für alle Rundungen, Überschüsse und Stufen):** Die zweite Stufe erhält nur etwas, wenn die erste ganz berichtigt ist. -/
theorem zurueckstehend125 (r : Rundung125) (u : Nat) (l m : List Nat) (ls : List (List Nat))
    (h : 0 < ((stufen124 r u (l :: m :: ls)).getD 1 []).sum) : (stufen124 r u (l :: m :: ls)).head? = some l := by
  by_cases hl : l.sum ≤ u
  · simp only [stufen124, hl, ↓reduceIte, List.head?_cons]
  · simp only [stufen124, hl, ↓reduceIte, List.map_cons, List.getD_cons_succ, List.getD_cons_zero, summe_null124] at h
    omega

/-- **§§ 124 bis 126 (für alle Rundungen, Überschüsse und Stufen):** Die Zuweisungen und der Rest für den Verpflichteten zusammen sind höchstens die Ertragsüberschüsse; sind alle Stufen gedeckt, genau sie. -/
theorem stufen124_erhaltung (r : Rundung125) : ∀ (u : Nat) (ls : List (List Nat)),
    ((stufen124 r u ls).map List.sum).sum + rest126 u ls ≤ u ∧
      ((ls.map List.sum).sum ≤ u → ((stufen124 r u ls).map List.sum).sum + rest126 u ls = u)
  | u, [] => by simp [stufen124, rest126]
  | u, l :: ls => by
    have ih := stufen124_erhaltung r (u - l.sum) ls
    by_cases h : l.sum ≤ u
    · simp only [stufen124, rest126, h, ↓reduceIte, List.map_cons, List.sum_cons]
      refine ⟨by omega, fun h2 => ?_⟩
      have := ih.2 (by omega)
      omega
    · have ht := (tilgung125_hoechstens r u l).1
      simp only [stufen124, rest126, h, ↓reduceIte, List.map_cons, List.sum_cons, summe_null124_stufen]
      refine ⟨by omega, fun h2 => by omega⟩

/-- Hilfssatz: In Stufen aus lauter Nullen ist jede Zuweisung höchstens der Betrag.
    * Keine Stelle des Gesetzes; Baustein für `stufen124_je`. -/
theorem null124_je : ∀ ls : List (List Nat), ∀ p ∈ (ls.map fun m => m.map fun _ => (0 : Nat)).zip ls, ∀ q ∈ p.1.zip p.2, q.1 ≤ q.2
  | [] => by simp
  | m :: ls => by
    intro p hp q hq
    simp only [List.map_cons, List.zip_cons_cons, List.mem_cons] at hp
    rcases hp with rfl | hp
    · have : ∀ m : List Nat, ∀ q ∈ (m.map fun _ => (0 : Nat)).zip m, q.1 ≤ q.2 := by
        intro m
        induction m with
        | nil => simp
        | cons x m ih =>
          intro q hq
          simp only [List.map_cons, List.zip_cons_cons, List.mem_cons] at hq
          rcases hq with rfl | hq
          · exact Nat.zero_le _
          · exact ih q hq
      exact this m q hq
    · exact null124_je ls p hp q hq

/-- **§§ 124 und 125 (für alle Rundungen, Überschüsse und Stufen):** Behält jede Stufe ihre Länge, und erhält kein Anspruch mehr als seinen Betrag? Ja; Grenze je Anspruch neben der Summe in `stufen124_erhaltung`. -/
theorem stufen124_je (r : Rundung125) : ∀ (u : Nat) (ls : List (List Nat)),
    (stufen124 r u ls).map List.length = ls.map List.length ∧
    ∀ p ∈ (stufen124 r u ls).zip ls, ∀ q ∈ p.1.zip p.2, q.1 ≤ q.2
  | _, [] => by simp [stufen124]
  | u, l :: ls => by
    by_cases h : l.sum ≤ u
    · have ih := stufen124_je r (u - l.sum) ls
      simp only [stufen124, h, ↓reduceIte, List.map_cons, List.zip_cons_cons, List.mem_cons]
      refine ⟨by rw [ih.1], ?_⟩
      intro p hp
      rcases hp with rfl | hp
      · exact zip_selbst125 l
      · exact ih.2 p hp
    · have ht := tilgung125_hoechstens r u l
      simp only [stufen124, h, ↓reduceIte, List.map_cons, List.zip_cons_cons, List.mem_cons, List.map_map]
      refine ⟨?_, ?_⟩
      · rw [ht.2.1]
        congr 1
        apply List.map_congr_left
        intro m _
        simp
      · intro p hp
        rcases hp with rfl | hp
        · exact ht.2.2
        · exact null124_je ls p hp

/-- **Verteilung (Beispiel):** Erträgnisse 10 000 Euro, unmittelbar berichtigte Auslagen 2 000 und 1 000 Euro: Ertragsüberschüsse 7 000 Euro. Verwalter 700 Euro (Z 1), Grundsteuer 300 Euro (Z 2), Hypothekarzinsen mit Vorrang 1 000 Euro (Z 3), zwei betreibende Gläubiger gleichen Rangs mit 3 000 und 1 000 Euro (§ 125), nachstehende Zinsen 500 Euro (§ 126 Satz 1): alle ganz berichtigt, dem Verpflichteten bleiben 500 Euro (§ 126 Satz 2). Bei Erträgnissen von 6 000 Euro bleiben für die betreibenden Gläubiger 1 000 Euro: 750 und 250 Euro nach dem Verhältnis, die nachstehenden Zinsen und der Verpflichtete erhalten nichts. -/
theorem verteilung126_beispiel :
    verteilung126 .abwaerts 1000000 [200000, 100000] 70000 [30000] [[100000]] [[300000, 100000]] [[50000]] =
      ([[70000], [30000], [100000], [300000, 100000], [50000]], 50000) ∧
    verteilung126 .abwaerts 600000 [200000, 100000] 70000 [30000] [[100000]] [[300000, 100000]] [[50000]] =
      ([[70000], [30000], [100000], [75000, 25000], [0]], 0) ∧
    bestimmt126 .offen 600000 [200000, 100000] 70000 [30000] [[100000]] [[300000, 100000]] [[50000]] = .ja := by decide

/-- **Analogie zu § 125 Abs 2 Satz 1 (Beispiele):** Erträgnisse 4 000 Euro, Auslagen 3 000 Euro, Verwalter 700 Euro: für zwei Abgaben der Z 2 von 200 und 400 Euro bleiben 300 Euro. Nach dem Verhältnis 100 und 200 Euro; ist die Analogie offen, ist die Teilung nicht bestimmt (`offen`). Mit nur einer Abgabe von 600 Euro erhält sie die 300 Euro (`ja`). Reicht der Überschuss nur für einen Teil der betreibenden Gläubiger, gilt § 125 Abs 2 Satz 1 unmittelbar (`ja`). Decken die 300 Euro zwei Abgaben von 100 und 200 Euro genau, oder reicht der Überschuss für alle Stufen, ist nichts zu teilen (`ja`). -/
theorem bestimmt126_beispiele :
    (verteilung126 .abwaerts 400000 [200000, 100000] 70000 [20000, 40000] [] [[100000]] []).1.getD 1 [] = [10000, 20000] ∧
    bestimmt126 .verhaeltnis 400000 [200000, 100000] 70000 [20000, 40000] [] [[100000]] [] = .ja ∧
    bestimmt126 .offen 400000 [200000, 100000] 70000 [20000, 40000] [] [[100000]] [] = .offen ∧
    bestimmt126 .offen 400000 [200000, 100000] 70000 [60000] [] [[100000]] [] = .ja ∧
    bestimmt126 .offen 400000 [200000, 100000] 70000 [] [[10000, 10000]] [[100000, 100000]] [[5000, 5000]] = .ja ∧
    bestimmt126 .offen 400000 [200000, 100000] 70000 [] [[100000, 100000]] [] [] = .offen ∧
    bestimmt126 .offen 400000 [200000, 100000] 70000 [] [] [[10000]] [[100000, 100000]] = .offen ∧
    bestimmt126 .offen 400000 [200000, 100000] 70000 [10000, 20000] [] [] [] = .ja ∧
    bestimmt126 .offen 1000000 [200000, 100000] 70000 [30000] [[100000]] [[300000, 100000]] [[50000]] = .ja := by decide

/-- **§ 125 Abs 2 Satz 2 (am Feiertag):** Bewilligung am 8. 12. 2026, Tagsatzung am 21. 12. 2026, eine pfandrechtlich nicht sichergestellte Abgabe. Fällig am 1. 12. 2023: bezogen auf die Bewilligung länger als drei Jahre rückständig, auf die Tagsatzung auch (beide `besteht`). Fällig am 8. 12. 2023: bezogen auf die Bewilligung genau der Jahrestag (`offen`, keine Verschiebung am Feiertag), auf die Tagsatzung länger: zusammen `offen`. Fällig am 15. 12. 2023: nach der Bewilligung nicht, nach der Tagsatzung schon (`offen`). Fällig am 1. 1. 2024: nach beiden nicht. Pfandrechtlich sichergestellt: nicht geregelt. -/
theorem abgabe125_feiertag :
    abgabe125 Ertraege113.einleitung113 (kt 2026 12 21) (kt 2023 12 1) false = .besteht ∧
    abgabeNach125 .bewilligung Ertraege113.einleitung113 (kt 2026 12 21) (kt 2023 12 8) false = .offen ∧
    abgabeNach125 .tagsatzung Ertraege113.einleitung113 (kt 2026 12 21) (kt 2023 12 8) false = .besteht ∧
    abgabeNach125 .bewilligung Ertraege113.einleitung113 (kt 2026 12 21) (kt 2023 12 15) false = .nichtGeregelt ∧
    abgabe125 Ertraege113.einleitung113 (kt 2026 12 21) (kt 2023 12 15) false = .offen ∧
    abgabe125 Ertraege113.einleitung113 (kt 2026 12 21) (kt 2024 1 1) false = .nichtGeregelt ∧
    abgabe125 Ertraege113.einleitung113 (kt 2026 12 21) (kt 2023 12 1) true = .nichtGeregelt := by decide

/-- **§ 127 mit § 210 (Frist am Feiertag):** Tagsatzung am 22. 12. 2026. Rechnerisch ist bis zum 8. 12. anzumelden (Feiertag), nach der zweiten Lesart schon bis zum 7. 12. (offener Rahmen). Bei erstreckter Verhandlung: Anmeldung am 7. 12. rechtzeitig (keine Kosten), am 8. 12. `offen`, am 9. 12. und am Tag der Tagsatzung trägt der Säumige die Kosten; ohne Erstreckung sagt Satz 2 nichts; nach der Tagsatzung ist die Anmeldung ohnehin ausgeschlossen (`beruecksichtigung127_beispiele`). -/
theorem kosten127_feiertag :
    anmeldefristEnde127 (argKalender .offen) (kt 2026 12 22) = .offen (kt 2026 12 7).val.toTag (kt 2026 12 8).val.toTag ∧
    kosten127 (argKalender .offen) (kt 2026 12 7) (kt 2026 12 22) true = .nichtGeregelt ∧
    kosten127 (argKalender .offen) (kt 2026 12 8) (kt 2026 12 22) true = .offen ∧
    kosten127 (argKalender .offen) (kt 2026 12 9) (kt 2026 12 22) true = .besteht ∧
    kosten127 (argKalender .offen) (kt 2026 12 22) (kt 2026 12 22) true = .besteht ∧
    kosten127 (argKalender .offen) (kt 2026 12 9) (kt 2026 12 22) false = .nichtGeregelt ∧
    kosten127 (argKalender .offen) (kt 2026 12 23) (kt 2026 12 22) true = .nichtGeregelt := by decide +kernel

/-- **§ 127 (Beispiele):** Tagsatzung am 22. 12. 2026. Die betriebene Forderung: stets. Ohne Anmeldung: ausgeschlossen. Anmeldung am 23. 12.: nach der Rechtsprechung zur früheren Fassung und nach der Lesart ‚wie keine‘ ausgeschlossen, nach der Lesart ‚Grundbuch‘ soweit der Anspruch aus dem Grundbuch hervorgeht (zusammen `offen`, nicht ersichtlich: ausgeschlossen). Anmeldung am 22. 12. mit Urkunden: zu berücksichtigen. Ohne Urkunden, nicht aus dem Grundbuch ersichtlich: nach § 210 Abs 1 sinngemäß in beiden Sichten ausgeschlossen (die überholte Rechtsprechung zur früheren Fassung ist nicht gerechnet, Spannung zu OGH RS0002643); aus dem Grundbuch ersichtlich: zu berücksichtigen; offen: `offen`. -/
theorem beruecksichtigung127_beispiele :
    beruecksichtigung127 true none (kt 2026 12 22) false .nein = .besteht ∧
    beruecksichtigung127 false none (kt 2026 12 22) true .ja = .ausgeschlossen ∧
    beruecksichtigung127 false (some (kt 2026 12 23)) (kt 2026 12 22) true .nein = .ausgeschlossen ∧
    beruecksichtigungNach127 .wortlaut .grundbuch false (some (kt 2026 12 23)) (kt 2026 12 22) true .ja = .besteht ∧
    beruecksichtigungNach127 .wortlaut .wieKeine false (some (kt 2026 12 23)) (kt 2026 12 22) true .ja = .ausgeschlossen ∧
    beruecksichtigungNach127 .rechtsprechung .grundbuch false (some (kt 2026 12 23)) (kt 2026 12 22) true .ja
      = .ausgeschlossen ∧
    beruecksichtigung127 false (some (kt 2026 12 23)) (kt 2026 12 22) true .ja = .offen ∧
    beruecksichtigung127 false (some (kt 2026 12 23)) (kt 2026 12 22) true .offen = .offen ∧
    beruecksichtigung127 false (some (kt 2026 12 22)) (kt 2026 12 22) true .nein = .besteht ∧
    beruecksichtigungNach127 .wortlaut .wieKeine false (some (kt 2026 12 1)) (kt 2026 12 22) false .nein = .ausgeschlossen ∧
    beruecksichtigungNach127 .rechtsprechung .wieKeine false (some (kt 2026 12 1)) (kt 2026 12 22) false .nein = .ausgeschlossen ∧
    beruecksichtigung127 false (some (kt 2026 12 1)) (kt 2026 12 22) false .nein = .ausgeschlossen ∧
    beruecksichtigung127 false (some (kt 2026 12 1)) (kt 2026 12 22) false .ja = .besteht ∧
    beruecksichtigung127 false (some (kt 2026 12 1)) (kt 2026 12 22) false .offen = .offen := by decide

/-- **Spannung (OGH RS0002619):** Angemeldet 500 Euro: 500 Euro zuzuweisen ist nach beiden Sichten zulässig; 500,01 Euro nach dem Wortlaut nicht geregelt, nach der Rechtsprechung ausgeschlossen (`offen`). -/
theorem zuweisung127_wortlaut_und_rechtsprechung :
    zuweisung127 50000 50000 = .besteht ∧ zuweisungNach127 .wortlaut 50000 50001 = .nichtGeregelt ∧
    zuweisungNach127 .rechtsprechung 50000 50001 = .ausgeschlossen ∧ zuweisung127 50000 50001 = .offen := by decide

/-- **§ 129 Abs 2 mit §§ 124 und 125 (Beispiel, OGH RS0124638):** Erträgnisse von 6 000 Euro wie in `verteilung126_beispiel` lassen dem einzigen betreibenden Gläubiger nach den Vorrangigen 1 000 Euro; bei Jahreszinsen von 4 000 Euro ist das ein Viertel (keine Einstellung nach dem dritten Fall), bei 4 000,04 Euro weniger als ein Viertel (`Einstellung128.ertragsfall129`). -/
theorem einstellung129_aus_verteilung :
    (verteilung126 .abwaerts 600000 [200000, 100000] 70000 [30000] [[100000]] [[400000]] []).1.getD 3 [] = [100000] ∧
    Einstellung128.ertragsfall129 100000 400000 = none ∧
    Einstellung128.ertragsfall129 100000 400004 = some .unterEinemViertel := by decide

end AustrianLawLean.EO.Verteilung122
