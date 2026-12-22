import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.GBG.Rangordnung
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Verwalter79
import AustrianLawLean.EO.Taetigkeit81
import AustrianLawLean.EO.Zwangsverwaltung97
import AustrianLawLean.EO.Wirkung102

/-!
# Entlohnung des Zwangsverwalters, Erlag, Verwaltungserträgnisse und unmittelbare Berichtigung (§§ 113, 114, 115, 119, 120, 121 EO)

Das Modul erfasst die Entlohnung des Zwangsverwalters mit dem Mindestbetrag und der Regel von 10 % der eingezogenen Mieten und Pachten (§ 113), ihre Erhöhung und Verminderung nach den Umständen des § 114, den Erlag der Ertragsüberschüsse bei Gericht (§ 115), die Verwaltungserträgnisse mit Früchten und Einkünften, Pfändung, Übertragung und Sicherung vor der Anmerkung (§ 119), die unmittelbare Berichtigung der Auslagen aus den Erträgnissen (§ 120) und ihre Rangordnung (§ 121). Es legt die gemeinsamen Größen der §§ 119 bis 127 an: den Ertrag (`Ertrag119`), die Auslage (`Auslage120`, `Posten120`), die Zahlungen aus den Erträgnissen (`zahlungen121`) und den Überschuss (`ueberschuss121`). Der Anspruch auf Entlohnung, Umsatzsteuer und Barauslagen kommt aus `Taetigkeit81.Anspruch82` (§ 113 Abs 1 Satz 1 lautet wie § 82 Abs 1 Satz 1), die Lesarten des Mindestbetrags und der Rundung aus `Taetigkeit81.Lesart82b` und `Taetigkeit81.Rundung82`; der Vergleich mit § 82 rechnet `Taetigkeit81.regel82` und `Taetigkeit81.zuspruchNach82`, der Erlag nach § 81 Abs 6 `Taetigkeit81.erlag81`, die Mindestentlohnung bei beiden Tätigkeiten `Taetigkeit81.auchZwangsverwalter82`. Die Einleitung (`Zwangsverwaltung97.Einleitung97`) und der Zeitpunkt der Anmerkung (`Wirkung102.anmerkungZeitpunkt102`) kommen aus den Modulen der §§ 97 bis 105, die Jahre der Rückstände rechnet `Verwalter79.innerhalb80b`, Ränge `GBG.Rangordnung.geht_vor`. Die Pflicht zur Rechnungslegung des Zwangsverwalters regelt nicht § 115, sondern § 83 über § 79 Abs 4 (`Rechnungslegung83.pflichtArt83`).

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 113 (`NOR40233680`), § 114 (`NOR40233681`), § 115 (`NOR40233683`), § 119 (`NOR40233684`), § 120 (`NOR40233685`), § 121 (`NOR40234055`).

Zitate:
* **§ 113 EO:**
  * § 113 Abs 1 Satz 1: „Der Verwalter hat Anspruch auf eine Entlohnung zuzüglich Umsatzsteuer sowie auf Ersatz seiner Barauslagen.“
  * § 113 Abs 1 Satz 2: „Die Entlohnung ist nach dem Umfang, der Schwierigkeit und der Sorgfalt der Geschäftsführung zu bemessen.“
  * § 113 Abs 1 Satz 3: „Die Entlohnung beträgt in der Regel mindestens 500 Euro.“
  * § 113 Abs 2: „Bei der Zwangsverwaltung von Liegenschaften, die durch Vermietung oder Verpachtung genutzt werden, beträgt die Entlohnung in der Regel 10% des an Mieten oder Pachten eingezogenen Bruttobetrags, mindestens aber 500 Euro.“
* **§ 114 EO:**
  * § 114 Abs 1 Satz 1: „Die Entlohnung erhöht sich, soweit dies unter Berücksichtigung außergewöhnlicher Umstände geboten ist, und zwar insbesondere im Hinblick auf“
  * § 114 Abs 1 Z 1: „die Größe und Schwierigkeit des Verfahrens,“
  * § 114 Abs 1 Z 2: „den mit der Bearbeitung der Arbeitsverhältnisse, komplexer Bestand-, Werk- und sonstiger Rechtsverhältnisse sowie mit der Fertigstellung von Bauvorhaben und der Vornahme von größeren Reparaturen verbundenen besonderen Aufwand,“
  * § 114 Abs 1 Z 3: „den mit der Prüfung von Exszindierungsansprüchen und vorrangigen Pfandrechten verbundenen besonderen Aufwand oder“
  * § 114 Abs 1 Z 4: „den für die betreibenden Gläubiger erzielten besonderen Erfolg.“
  * § 114 Abs 2 Satz 1: „Die Entlohnung verringert sich, soweit dies unter Berücksichtigung außergewöhnlicher Umstände geboten ist, und zwar insbesondere im Hinblick auf“
  * § 114 Abs 2 Z 1: „die Einfachheit oder Kürze des Verfahrens“
  * § 114 Abs 2 Z 2: „das Fehlen von Arbeitnehmern bei verwalteten Unternehmen“
  * § 114 Abs 2 Z 3: „die Tatsache, dass der Zwangsverwalter auf bestehende Strukturen des zwangsverwalteten Unternehmens zurückgreifen konnte, oder“
  * § 114 Abs 2 Z 4: „die Tatsache, dass der erzielte Erfolg nicht auf die Tätigkeit des Zwangsverwalters zurückzuführen war, sondern auf Leistungen des Verpflichteten oder Dritter.“
* **§ 115 EO:**
  * § 115 Satz 1: „Das Gericht kann bestimmen, dass der Verwalter die Ertragsüberschüsse bei Gericht zu erlegen hat.“
  * § 115 Satz 2: „Dabei hat das Gericht die Perioden im Hinblick auf die hinsichtlich der Liegenschaftseinkünfte üblichen Fälligkeitstermine zu bestimmen.“
* **§ 119 EO:**
  * § 119 Abs 1: „Die Erträgnisse der verwalteten Liegenschaft sind nach den folgenden Bestimmungen zur Berichtigung der Verwaltungsauslagen sowie zur Befriedigung des betreibenden Gläubigers und der sonst Berechtigten zu verwenden.“
  * § 119 Abs 2 Satz 1: „Zu diesen Erträgnissen gehören alle dem Verpflichteten gebührenden, der Exekution nicht entzogenen Nutzungen und Einkünfte der Liegenschaft, und zwar insbesondere“
  * § 119 Abs 2 Z 1: „die nach Anmerkung der Zwangsverwaltung gewonnenen Früchte,“
  * § 119 Abs 2 Z 2: „die zur Zeit der Anmerkung schon abgesonderten und auf der Liegenschaft befindlichen Früchte,“
  * § 119 Abs 2 Z 3: „die in diesem Zeitpunkt schon fälligen, jedoch noch nicht gezahlten Einkünfte und“
  * § 119 Abs 2 Z 4: „die erst nach Anmerkung der Zwangsverwaltung fällig werdenden Einkünfte.“
  * § 119 Abs 3: „Wenn Früchte oder Einkünfte schon vor Anmerkung der Zwangsverwaltung von Gläubigern des Verpflichteten gepfändet wurden, so gehört nur der nach Berichtigung der Pfandforderung samt Nebengebühren erübrigende Teil zu den Verwaltungserträgnissen.“
  * § 119 Abs 4 Satz 1: „Die Zwangsverwaltung erfasst Sachen und Einkünfte nicht, die vor der Anmerkung der Zwangsverwaltung übertragen worden sind.“
  * § 119 Abs 4 Satz 2: „Bei einer Verpfändung und einer Übereignung oder Zession zur Sicherstellung gehört der nach Berichtigung der gesicherten Forderung samt Nebengebühren erübrigende Teil zu den Verwaltungserträgnissen.“
* **§ 120 EO:**
  * § 120 Abs 1: „Die mit der Verwaltung und gewöhnlichen wirtschaftlichen Benützung der Liegenschaft verbundenen Auslagen sind vom Verwalter ohne weiteres Verfahren aus den Erträgnissen zu berichtigen.“
  * § 120 Abs 2 Satz 1: „Zu diesen Auslagen gehören insbesondere:“
  * § 120 Abs 2 Z 1: „die zur Zeit der Bewilligung der Zwangsverwaltung nicht länger als drei Jahre rückständigen, sowie die während der Zwangsverwaltung fällig werdenden, von der Liegenschaft zu entrichtenden Steuern samt Zuschlägen, die sonstigen von der Liegenschaft zu entrichtenden öffentlichen Abgaben, sowie die nicht länger als drei Jahre rückständigen Verzugszinsen dieser Steuern und Abgaben;“
  * § 120 Abs 2 Z 2: „die dem Verpflichteten aus Versicherungsverträgen obliegenden Leistungen, sofern diese Verträge in Ansehung der verwalteten Liegenschaft, einzelner Teile derselben, des Zubehörs oder der in die Verwaltung einbezogenen Vorräte geschlossen sind;“
  * § 120 Abs 2 Z 3: „die während der Zwangsverwaltung fällig werdenden und die aus dem letzten Jahre vor Bewilligung der Zwangsverwaltung rückständigen Beträge an Lohn und anderen Arbeitseinkommen der bei Bewirtschaftung eines zur Forst- oder Landwirtschaft bestimmten Grundstückes oder zur Überwachung und Instandhaltung von Wohnhäusern verwendeten Personen; erstreckt sich die Zwangsverwaltung auf Unternehmen, die mit dem forst- oder landwirtschaftlichen Betriebe verbunden sind, so sind auch die Arbeitseinkommen der in diesen Unternehmen verwendeten Personen im gleichen Umfange unmittelbar aus den Erträgnissen zu berichtigen;“
  * § 120 Abs 2 Z 4: „die Kosten der Zwangsverwaltung, die Kosten der Erhaltung und notwendigen Verbesserung der Liegenschaft und die zur einstweiligen Bestreitung dieser Kosten geleisteten Vorschüsse;“
  * § 120 Abs 2 Z 5: „die während der Zwangsverwaltung fällig werdenden und die aus dem letzten Jahre vor Bewilligung der Zwangsverwaltung rückständigen Zinsen, Renten, Unterhaltsgelder und sonstigen wiederkehrenden Leistungen, die aus unangefochtenen, auf der Liegenschaft sichergestellten Forderungen und Rechten gebühren, einschließlich der aus Ausgedingen gebührenden Leistungen, sowie die auf eine Kapitalstilgung berechneten Abschlagszahlungen, welche kraft einer bereits vor Bewilligung der Zwangsverwaltung getroffenen, unanfechtbaren Vereinbarung durch Annuitäten oder durch gleichmäßige, in Zeitabschnitten von höchstens einem Jahre fällige Raten zu bewirken sind.“
  * § 120 Abs 3: „Die unmittelbare Berichtigung der unter Abs. 2 Z 5 angeführten Ausgaben ist nur insoweit zulässig, als die fraglichen Bezugsrechte unbestritten den Vorrang vor dem Befriedigungsrecht des betreibenden Gläubigers genießen.“
* **§ 121 EO:**
  * § 121 Abs 1: „Die zur Erhaltung und Bewirtschaftung der Liegenschaft notwendigen Auslagen, einschließlich der im § 120 Abs. 2 Z 2 und 3, bezeichneten Leistungen, sind aus den Erträgnissen vor den rückständigen oder während der Zwangsverwaltung fällig werdenden Steuern und öffentlichen Abgaben (§ 120 Abs. 2 Z 1) zu berichtigen.“
  * § 121 Abs 2: „Für die übrigen in § 120 Abs. 2 Z 5 bezeichneten Zahlungen ist die nach dem Grundbuchsstand oder nach dem Inhalt des Protokolls über die pfandweise Beschreibung den Bezugsrechten selbst zukommende Rangordnung maßgebend.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 113 (5 Treffer, alle gelesen), § 114 (5 Treffer, alle gelesen), § 115 (5 Treffer, alle gelesen), § 119 (10 Treffer, alle gelesen), § 120 (21 Treffer, nur die ersten zehn gelesen, die übrigen elf nicht), § 121 (2 Treffer, alle gelesen). VwGH/VfGH: nicht abgefragt. Die Fassungsgeschichte der §§ 113 bis 115 ist nicht gelesen; wo ein Rechtssatz einen Inhalt nennt, den der geltende Paragraph nicht hat, ist ‚frühere Fassung‘ eine **Folgerung**. Rechtssätze im Wortlaut:
* § 113, OGH **RS0002687** (`ECLI:AT:OGH0002:1934:RS0002687`, 4Ob187/34; 3Ob424/56; 3Ob72/55; 3Ob66/73; 7Ob718/79; 3Ob121/12h; 2012-10-17): »Gegen die Entscheidung der zweiten Instanz über die Belohnung des Verwalters ist der Revisionsrekurs unzulässig.« Einordnung: Rechtsmittel gegen die Entscheidung über die Entlohnung (heute § 82c über § 79 Abs 4); nicht modelliert.
* § 113, OGH **RS0002681** (`ECLI:AT:OGH0002:1938:RS0002681`, 2Ob465/38; 1Ob223/69; 1Ob296/71; 10Ob517/87 (10Ob518/87); 1Ob577/92; 3Ob281/00w; 7Ob45/01w; 2001-05-17): »Das Exekutionsgericht hat bei Erledigung der Verwaltungsrechnung auch darüber zu entscheiden, ob und in welchem Maß der Verwalter zum Ersatze zu verhalten ist, weil durch Mängel seiner Geschäftsführung Ausfälle an den Erträgnissen der verwalteten Liegenschaft entstanden sind. Die Geltendmachung solcher Ersatzansprüche im Rechtswege ist im Sinne des § 118 EO ausgeschlossen.« Einordnung: Ersatzpflicht des Verwalters bei der Rechnung (§ 118 in früherer Fassung, Folgerung; heute §§ 81a, 83b, 83c); nicht modelliert.
* § 113, OGH **RS0002590** (`ECLI:AT:OGH0002:1989:RS0002590`, 5Ob567/89; 1Ob28/94; 1995-01-27): »Gemäß § 109 Abs 4 EO sind dem Verwalter vom Gericht auf Antrag Anweisungen für die Geschäftsführung und über Art und Weise der Verwaltung zu erteilen. Daraus folgt, daß der Eigentümer der Liegenschaft bzw des Unternehmens sein Ziel, zu erreichen, daß der Verwalter sich auf das beschränkt, was ihm mit EV im Aufteilungsverfahren zugestanden wurde, nicht im Weg der Klage (verbunden mit einstweiliger Verfügung), sondern nur durch entsprechende Antragsstellung im Aufteilungsverfahren durchsetzen kann.« Einordnung: Rechtssatz zu früherer Fassung (§ 109 Abs 4, den es nicht mehr gibt) und zum Verwalter im Aufteilungsverfahren; betrifft die Entlohnung nicht; nicht modelliert.
* § 113, OGH **RS0002627** (`ECLI:AT:OGH0002:1958:RS0002627`, 6Ob86/58; 1958-04-23): »Zu der vom Exekutionsgericht entlohnten Tätigkeit eines Zwangsverwalters gehören Interventionen beim Finanzamt wegen Ermässigung von Steuerrückständen des zwangsverwalteten Unternehmens auch dann, wenn ein Steuerberater zum Zwangsverwalter bestellt worden ist. Die Vereinbarung eines Anteiles an der vom Stuerberater zu erwirkdenden Steuerermässigung ist nach § 107 Abs 8 AbgO nichtig.« Einordnung: Umfang der entlohnten Tätigkeit (Ergänzung, keine Spannung zum Wortlaut); ob ein Betrag zuzusprechen ist, rechnet das Modell aus der Regel und den Umständen, nicht aus einzelnen Tätigkeiten; nicht modelliert.
* § 113, OGH **RS0002695** (`ECLI:AT:OGH0002:1927:RS0002695`, 1Ob434/27; 1927-06-15): »Der auf Vorschlag des betreibenden Gläubigers bestellte Zwangsverwalter kann nach Einstellung der Zwangsverwaltung vom betreibenden Gläubiger eine Entlohnung für seine Dienste verlangen.« Einordnung: Wer die Entlohnung schuldet (Rechtssatz von 1927, frühere Fassung als Folgerung); nicht modelliert.
* § 114, OGH **RS0002682** (`ECLI:AT:OGH0002:1928:RS0002682`, 4Ob450/28; 3Ob12/02i (3Ob13/02m); 3Ob233/09z; 5Ob3/11v; 5Ob211/13k; 5Ob221/14g; 2015-01-27): »Unanfechtbarkeit des Beschlusses des Rekursgerichtes auf Enthebung des Zwangsverwalters.« Einordnung: Rechtssatz zu früherer Fassung (Folgerung: § 114 regelte die Enthebung; heute § 80c über § 79 Abs 4); betrifft Erhöhung und Verminderung nicht; nicht modelliert.
* § 114, OGH **RS0002590** (`ECLI:AT:OGH0002:1989:RS0002590`, 5Ob567/89; 1Ob28/94; 1995-01-27): »Gemäß § 109 Abs 4 EO sind dem Verwalter vom Gericht auf Antrag Anweisungen für die Geschäftsführung und über Art und Weise der Verwaltung zu erteilen.« Einordnung: wie bei § 113; nicht modelliert.
* § 114, OGH **RS0002698** (`ECLI:AT:OGH0002:1984:RS0002698`, 3Ob178/83; 1984-01-11): »Der Eigentümer der Sache, auf welche sich das gepfändete Recht bezieht ist als Beteiligter anzusehen; es steht ihm gegen anfechtbare Entscheidungen des Gerichtes in Ansehung der Verwaltung das Rekursrecht zu. Durch die Bestimmungen des § 337 EO werden für ihn keine zusätzlichen Anfechtungsmöglichkeiten geschaffen.« Einordnung: Rekursrecht des Eigentümers bei der Verwaltung eines gepfändeten Rechts (frühere Fassung, Folgerung); nicht modelliert.
* § 114, OGH **RS0002646** (`ECLI:AT:OGH0002:1984:RS0002646`, 3Ob178/83; 1984-01-11): »Dem Eigentümer der mit dem zwangsverwalteten Nutzungsrecht belasteten Liegenschaft steht nicht die Befugnis zu, wegen der geltend gemachten Unterlassung der Berichtigung von Auslagen im Sinne des § 120 EO, die Genehmigung der Rechnungslegung anzufechten (SZ 20/28).« Einordnung: Anfechtung der Rechnung (§ 83b); nicht modelliert.
* § 114, OGH **RS0002630** (`ECLI:AT:OGH0002:1930:RS0002630`, 2Ob1220/29; 2Ob96/56; 1956-02-15): »Bloß die Möglichkeit, daß ein Erhaltungsaufwand aus den Erträgnissen notwendig sein würde, steht der Bewilligung der Zwangsverwaltung nicht entgegen.« Einordnung: Bewilligung der Zwangsverwaltung (§ 97); betrifft § 114 nicht; nicht modelliert.
* § 115, OGH **RS0115269** (`ECLI:AT:OGH0002:2001:RS0115269`, 7Ob45/01w; 3Ob91/12x; 2012-06-14): »Zur Erreichung des Zieles der Zwangsverwaltung, nämlich der Befriedigung der betreibenden Gläubiger, dient die Feststellung und Verteilung der Ertragsüberschüsse, wobei beide Schritte in getrennten Verfahrensabschnitten vor sich gehen. Der Feststellung der Ertragsüberschüsse dient die Rechnungslegung durch den Verwalter, die nach der Genehmigung die Grundlage für die Verteilung der Ertragsüberschüsse bildet.« Einordnung: Deckt sich mit der Abfolge im Modell: Erträgnisse, unmittelbare Berichtigung und Überschuss (`ueberschuss121`) vor der Verteilung (§§ 122 ff); die Beteiligung am Verfahren ist nicht modelliert. Quelle, kein eigener Rechtsprechungssatz.
* § 115, OGH **RS0116289** (`ECLI:AT:OGH0002:2002:RS0116289`, 3Ob12/02i (3Ob13/02m); 2002-03-20): »Die vom Exekutionsgericht verfügte Änderung des Termins der dem Zwangsverwalter obliegenden Rechnungslegung (§ 115 EO) ist jedenfalls zufolge § 132 Z 5 EO unanfechtbar.« Einordnung: Rechtssatz zu früherer Fassung (Folgerung: der geltende § 115 nennt keinen Termin der Rechnungslegung, sondern den Erlag); nicht modelliert.
* § 115, OGH **RS0002681** (`ECLI:AT:OGH0002:1938:RS0002681`, 2Ob465/38; 1Ob223/69; 1Ob296/71; 10Ob517/87 (10Ob518/87); 1Ob577/92; 3Ob281/00w; 7Ob45/01w; 2001-05-17): »Das Exekutionsgericht hat bei Erledigung der Verwaltungsrechnung auch darüber zu entscheiden, ob und in welchem Maß der Verwalter zum Ersatze zu verhalten ist, weil durch Mängel seiner Geschäftsführung Ausfälle an den Erträgnissen der verwalteten Liegenschaft entstanden sind.« Einordnung: wie bei § 113; nicht modelliert.
* § 115, OGH **RS0002704** (`ECLI:AT:OGH0002:1989:RS0002704`, 3Ob10/89; 1989-04-12): »Im Gesetz ist ein Beschluß auf Nichtgenehmigung der Rechnung als Ganzes nicht vorgesehen; es muß vielmehr ausgesprochen werden, inwieweit die Rechnung genehmigt wird und in welchem Punkt sie unrichtig ist und daher berichtigt werden muß, und welches Rechnungsergebnis demnach als richtig zu gelten hat.« Einordnung: Entscheidung über die Rechnung (heute § 83b); nicht modelliert.
* § 115, OGH **RS0002701** (`ECLI:AT:OGH0002:1972:RS0002701`, 5Ob2/72; 1972-02-01): »Solange die Anordnung der Verwaltung aufrecht ist, können weder die Parteien noch das Gericht auf die ordnungsgemäße Durchführung der Verwaltung, zu der auch die Rechnungslegung des Verwalters gehört, verzichten.« Einordnung: Rechnungslegung (§ 83); nicht modelliert.
* § 119, OGH **RS0123187** (`ECLI:AT:OGH0002:2008:RS0123187`, 3Ob240/07a; 2008-02-27): »Erträgnisse aus einer Dienstbarkeit sind grundsätzlich als […] im Sinn der Bestimmungen über die Zwangsverwaltung anzusehen.« (ausgelassen: die Wendung ‚Erträgnisse der Liegenschaft‘ in inneren Anführungszeichen) Einordnung: Gerechnet in `Zwangsverwaltung97.erfasst97` (Sicht der Rechtsprechung); hier über die Wertung ‚gebührend‘ eines Ertrags.
* § 119, OGH **RS0123186** (`ECLI:AT:OGH0002:2008:RS0123186`, 3Ob240/07a; 2008-02-27): »Als Nutzungen einer Liegenschaft iSd § 119 Abs 2 EO werden jene Vorteile angesehen, die (nach Bearbeitung) aus der Sache nach ihrer wirtschaftlichen Bedeutung ohne Verringerung der Substanz gewonnen werden. Einkünfte iSd § 119 Abs 2 EO sind jene Vorteile, die man für den einem Anderen gestatteten Gebrauch einer Sache erhält, wie etwa Miet- und Pachtzinse, die nach Übergabe der Liegenschaft an den Zwangsverwalter erzielt werden.« Einordnung: Begriffe von Nutzungen und Einkünften (`Art119`); Quelle, kein eigener Rechtsprechungssatz.
* § 119, OGH **RS0123189** (`ECLI:AT:OGH0002:2008:RS0123189`, 3Ob240/07a; 2008-02-27): »Wurden vor der Übergabe der Liegenschaft an den Verwalter bereits Forderungen gepfändet, die Einkünfte der Liegenschaft zum Gegenstand haben, so verliert das Pfandrecht seine Wirkungen bezüglich der Einkünfte, die erst nach der Übergabe der Liegenschaft fällig werden.« Einordnung: Über den Wortlaut des Abs 3 hinaus (siehe Spannungen); gerechnet in `nurRestNach119`.
* § 119, OGH **RS0002651** (`ECLI:AT:OGH0002:1990:RS0002651`, 5Ob601/90; 1990-12-20): »Zedierte Mietzinsforderungen für eine nach Einleitung der Zwangsverwaltung fallende Zinsperiode sind mangels grundbücherlicher Ersichtlichmachung der Zession in die Zwangsverwaltung miteinzubeziehen. Diesbezüglich ist § 1102 ABGB analog anzuwenden.« Einordnung: Einschränkung des Abs 4 Satz 1 (siehe Spannungen); gerechnet in `zugehoerigNach119` (‚nach Einleitung‘ als nach der Anmerkung gelesen, Folgerung).
* § 119, OGH **RS0002654** (`ECLI:AT:OGH0002:1990:RS0002654`, 5Ob601/90; 1990-12-20): »§ 1102 ABGB kommt nicht nur in allen Fällen zum Tragen, in denen die Zahlungspflicht aufgehoben wurde, sondern auch dann, wenn der Bestandgeber seinen Mietzinsanspruch für spätere Zinsperioden zediert und in der Folge die Bestandsache erfassende Zwangsverwaltung eingeleitet wird.« Einordnung: wie RS0002651.
* § 119, OGH **RS0002520** (`ECLI:AT:OGH0002:1987:RS0002520`, 3Ob85/87; 1987-09-02): »Die Vorschriften über den Beitritt sind zwingendes Recht und von Amts wegen zu beachten. Der Beitritt wird nicht "bewilligt".« Einordnung: Beitritt (§ 103, `Wirkung102.weitererGlaeubiger103`); betrifft § 119 nicht.
* § 119, OGH **RS0002804** (`ECLI:AT:OGH0002:1973:RS0002804`, 3Ob64/73 (3Ob65/73); 1973-04-24): »Wurden die Hauptmietzinse rechtsgültig abgetreten - sie sind damit keine Erträgnisse iS der §§ 97 Abs 3, 119 Abs 1 EO der verwalteten Liegenschaft -, wird die Zwangsverwaltung in der Regel auch dann gem § 129 Abs 2 EO einzustellen sein, wenn Zessionar die betreibende Gläubigerin ist.« Einordnung: Rechtssatz zu früherer Fassung (‚§ 97 Abs 3‘, ‚§ 119 Abs 1‘ in anderer Gliederung); deckt sich mit dem Wortlaut des Abs 4 Satz 1 (rechtsgültig abgetretene Mietzinse gehören nicht dazu); die Einstellung (§ 129) ist nicht modelliert.
* § 119, OGH **RS0002558** (`ECLI:AT:OGH0002:1963:RS0002558`, 3Ob102/63; 1963-07-10): »Sind künftige Erträgnisse nicht mehr zu erwarten, kann wegen des Vorhandenseins von abgesonderten Früchten allein die Zwangsverwaltung der Liegenschaft nicht durchgeführt werden.« Einordnung: Durchführung und Einstellung der Zwangsverwaltung (§ 129); die Zuordnung abgesonderter Früchte (Abs 2 Z 2) bleibt unberührt; nicht modelliert.
* § 119, OGH **RS0002201** (`ECLI:AT:OGH0002:1955:RS0002201`, 3Ob670/55; 1955-11-30): »Rekursinteresse der verpflichteten Partei, wenn es sich um einen Antrag auf Berücksichtigung von Forderungen als Verwaltungsauslagen handelt.« Einordnung: Rekursinteresse; nicht modelliert.
* § 119, OGH **RS0002555** (`ECLI:AT:OGH0002:1939:RS0002555`, 1Ob11/39; 1939-01-17): »Wurden abgesonderte Früchte dem Käufer noch nicht übergeben, dann gehört der ausständige Kaufschillingbetrag zu den Erträgnissen.« Einordnung: Ein Ertrag außerhalb der Ziffern des Abs 2 (‚insbesondere‘); im Modell `offen` (`zugehoerig119_beispiele`), die Rechtsprechung bejaht für diesen Fall; nicht eigens gerechnet.
* § 120, OGH **RS0125581** (`ECLI:AT:OGH0002:2009:RS0125581`, 1Ob154/09t; 6Ob245/10p; 2011-04-14): »Auch wenn § 120 EO die dort bezeichneten Auslagen nur beispielsweise anführt, sind unter Verwaltungsauslagen nur solche zu verstehen, die durch die Geschäftsführung des Zwangsverwalters und aus Anlass seiner Verwaltung und der ihm obliegenden wirtschaftlichen Benützung der Liegenschaft entstanden sind.« Einordnung: Einschränkung des Abs 1 (siehe Spannungen); gerechnet in `unmittelbarNach120` für andere Auslagen (die Ziffern nennen ausdrücklich Rückstände aus der Zeit vor der Bewilligung, dort wendet das Modell den Rechtssatz nicht an, Folgerung).
* § 120, OGH **RS0002600** (`ECLI:AT:OGH0002:1985:RS0002600`, 3Ob93/85; 3Ob12/89; 10Ob434/97i; 3Ob177/00a; 3Ob258/08z; 2008-12-17): »Es muß sich dabei nicht gerade um eine Verwaltung im Rahmen eines gerichtlichen Verfahrens handeln, sondern auch wer im Zuge einer privatrechtlichen Verwaltung oder auch nur einer Quasiverwaltung, zB im Rahmen einer Geschäftsführung ohne Auftrag, der Verwendung einer Sache zum Nutzen eines anderen und dergleichen, tätig wird, kann Ansprüche gem § 216 Abs 1 Z 1 EO erheben.« Einordnung: Meistbotsverteilung (§ 216); nicht modelliert.
* § 120, OGH **RS0002591** (`ECLI:AT:OGH0002:1934:RS0002591`, 4Ob189/34; 3Ob152/87; 3Ob144/07h; 2007-08-16): »Als eine Verwaltung, die zugunsten der auf das Meistbot gewiesenen Personen stattgefunden hat, ist eine Zwangsverwaltung iS des § 216 Abs 1 EO dann anzusehen, wenn sie sich für die im Meistbotsverteilungsverfahren zur Verteilung gelangende Masse günstig auswirkt.« Einordnung: Meistbotsverteilung (§§ 210, 216); nicht modelliert.
* § 120, OGH **RS0002602** (`ECLI:AT:OGH0002:1987:RS0002602`, 3Ob152/87; 3Ob177/00a; 2001-03-21): »Zu den in erster Linie vorzugsweise aus dem Meistbot zu befriedigenden Ansprüchen gehören die Kosten der Verwaltung, Erhaltung und notwendigen Verbesserung der Liegenschaft und die zur Bestreitung dieser Auslagen geleisteten Vorschüsse während der Zeit, in der die Verwaltung zugunsten der Verteilungsmasse (§ 159 Z 4 EO) geführt wird.« Einordnung: Meistbotsverteilung; nicht modelliert.
* § 120, OGH **RS0002597** (`ECLI:AT:OGH0002:1985:RS0002597`, 3Ob93/85; 3Ob177/00a; 2001-03-21): »Kosten iSd § 120 Abs 2 Z 4 EO sind nämlich nur Auslagen, die entweder dem Schutz der Liegenschaft gegen Entwertung oder zu einer Erhöhung des Wertes dienen und damit jeweils allen Meistbotsinteressenten zugute kommen.« Einordnung: Im Zusammenhang der Meistbotsverteilung; deckt sich mit ‚Erhaltung und notwendigen Verbesserung‘ (Wertung in `Auslage120.erhaltung`); Quelle, kein eigener Rechtsprechungssatz.
* § 120, OGH **RS0002581** (`ECLI:AT:OGH0002:1989:RS0002581`, 3Ob10/89; 1989-04-12): »Von der Liegenschaft zu entrichtende Steuern sind nicht etwa nur die reinen Realsteuern oder solche, denen ein Vorzugsrecht nach § 216 Abs 1 Z 2 EO zukommt, sondern alle Steuern, welche bei einer Betriebsliegenschaft von dem Unternehmen zu entrichten sind, das von der Zwangsverwaltung der Liegenschaft erfaßt wird, insbesondere auch die Umsatzsteuer aus den Einnahmen einer Vermietung der verwalteten Liegenschaft.« Einordnung: Ergänzung des Abs 2 Z 1 (siehe Spannungen); gerechnet in `unmittelbarNach120` (`Abgabe120.steuerUnternehmen`).
* § 120, OGH **RS0002578** (`ECLI:AT:OGH0002:1987:RS0002578`, 3Ob39/87; 1987-03-18): »Gewerbesteuer und Lohnsummensteuer gehören zwar gemäß § 120 Abs 2 Z 1 EO unter Umständen zu den gemäß § 120 Abs 1 EO ohne weiteres Verfahren unmittelbar aus den Erträgnissen einer verwalteten Liegenschaft zu berichtigenden Auslagen, es kommt ihnen aber kein gesetzliches Pfand- oder Vorzugsrecht gemäß § 216 Abs 1 Z 2 EO zu.« Einordnung: wie RS0002581 (Steuern des Unternehmens unter Umständen nach Z 1); das Vorzugsrecht nach § 216 ist nicht modelliert.
* § 120, OGH **RS0002606** (`ECLI:AT:OGH0002:1985:RS0002606`, 3Ob76/85; 1985-07-03): »Zinsen aus Kreditforderungen, für die ein Höchstbetragspfandrecht einverleibt ist, bilden jedenfalls Ansprüche iSd § 120 Abs 2 Z 5 und § 124 Z 3 EO, die bei der Verteilung zum Zuge gelangen, sofern sie während der Zwangsverwaltung fällig werden oder aus dem letzten Jahr vor der Bewilligung der Zwangsverwaltung rückständig sind und rechtzeitig zur Verteilung angemeldet werden (so schon SZ 54/53).« Einordnung: Deckt sich mit Abs 2 Z 5 (sichergestellt auch durch ein Höchstbetragspfandrecht, Zeitraum des letzten Jahres, `zeitraum120`); die Anmeldung zur Verteilung betrifft § 124; Quelle.
* § 120, OGH **RS0002646** (`ECLI:AT:OGH0002:1984:RS0002646`, 3Ob178/83; 1984-01-11): »Dem Eigentümer der mit dem zwangsverwalteten Nutzungsrecht belasteten Liegenschaft steht nicht die Befugnis zu, wegen der geltend gemachten Unterlassung der Berichtigung von Auslagen im Sinne des § 120 EO, die Genehmigung der Rechnungslegung anzufechten (SZ 20/28).« Einordnung: wie bei § 114; nicht modelliert.
* § 120, OGH **RS0002571** (`ECLI:AT:OGH0002:1938:RS0002571`, 3Ob527/38; 3Ob178/83; 1984-01-11): »Auch gegen die Verweigerung der Anweisungserteilung an den Verwalter iS des § 120 EO ist ein Rechtsmittel unzulässig.« Einordnung: Rechtsmittel (heute § 132); nicht modelliert.
* § 121, OGH **RS0002610** (`ECLI:AT:OGH0002:1938:RS0002610`, 2Ob350/38; 1938-05-10): »Die nach der Bewilligung der Zwangsverwaltung fällig gewordenen Wasser- und Kehrichtgebühren sind vor den Steuern aus den Verwaltungserträgnissen zu berichtigen.« Einordnung: Ergänzung des Abs 1 (siehe Spannungen); gerechnet in `erhaltung121`.
* § 121, OGH **RS0002589** (`ECLI:AT:OGH0002:1936:RS0002589`, 1Ob480/36; 1936-06-30): »Rückständige Brandschadenversicherungsprämien sind, auch wenn sie vor der Einleitung der Zwangsverwaltung fällig wurden, als Verwaltungsauslagen an erster Stelle vor den Vorzugsposten zuzuweisen.« Einordnung: Deckt sich mit § 120 Abs 2 Z 2 (ohne Zeitgrenze) und § 121 Abs 1 (Versicherung vor den Steuern); Quelle (`unmittelbar120_beispiele`, `vorrang121_beispiele`).

## Spannungen

### Vor der Anmerkung zedierte künftige Mietzinse werden erfasst, wenn die Zession nicht ersichtlich ist
**Art:** Einschränkung

**Wortlaut:** § 119 Abs 4 Satz 1 EO: „Die Zwangsverwaltung erfasst Sachen und Einkünfte nicht, die vor der Anmerkung der Zwangsverwaltung übertragen worden sind.“ (`NOR40233684`)

**Rechtsprechung:** OGH RS0002651, 5Ob601/90, 1990-12-20: »Zedierte Mietzinsforderungen für eine nach Einleitung der Zwangsverwaltung fallende Zinsperiode sind mangels grundbücherlicher Ersichtlichmachung der Zession in die Zwangsverwaltung miteinzubeziehen.«

**Modell:** `zugehoerigNach119` rechnet beide Sichten; `zugehoerig119_uebertragen` zeigt den Unterschied (Mietzins fällig nach der Anmerkung, Zession davor, nicht ersichtlich: Wortlaut `ausgeschlossen`, Rechtsprechung `besteht`, zusammen `offen`). RS0002804 (1973) deckt sich mit dem Wortlaut, spricht aber von ‚rechtsgültig abgetreten‘.

### Ein vor der Übergabe begründetes Pfandrecht wirkt nicht für später fällige Einkünfte
**Art:** Einschränkung

**Wortlaut:** § 119 Abs 3 EO: „Wenn Früchte oder Einkünfte schon vor Anmerkung der Zwangsverwaltung von Gläubigern des Verpflichteten gepfändet wurden, so gehört nur der nach Berichtigung der Pfandforderung samt Nebengebühren erübrigende Teil zu den Verwaltungserträgnissen.“ (`NOR40233684`)

**Rechtsprechung:** OGH RS0123189, 3Ob240/07a, 2008-02-27: »Wurden vor der Übergabe der Liegenschaft an den Verwalter bereits Forderungen gepfändet, die Einkünfte der Liegenschaft zum Gegenstand haben, so verliert das Pfandrecht seine Wirkungen bezüglich der Einkünfte, die erst nach der Übergabe der Liegenschaft fällig werden.«

**Modell:** `nurRestNach119` rechnet beide Sichten; `nurRest119_beispiele` zeigt den Unterschied (gepfändet vor der Anmerkung, fällig nach der Übergabe: Wortlaut `ja`, Rechtsprechung `nein`, zusammen `offen`).

### Auch Steuern des erfassten Unternehmens sind ‚von der Liegenschaft zu entrichten‘
**Art:** Ergänzung

**Wortlaut:** § 120 Abs 2 Z 1 EO: „die zur Zeit der Bewilligung der Zwangsverwaltung nicht länger als drei Jahre rückständigen, sowie die während der Zwangsverwaltung fällig werdenden, von der Liegenschaft zu entrichtenden Steuern samt Zuschlägen, die sonstigen von der Liegenschaft zu entrichtenden öffentlichen Abgaben, sowie die nicht länger als drei Jahre rückständigen Verzugszinsen dieser Steuern und Abgaben;“ (`NOR40233685`)

**Rechtsprechung:** OGH RS0002581, 3Ob10/89, 1989-04-12: »Von der Liegenschaft zu entrichtende Steuern sind nicht etwa nur die reinen Realsteuern oder solche, denen ein Vorzugsrecht nach § 216 Abs 1 Z 2 EO zukommt, sondern alle Steuern, welche bei einer Betriebsliegenschaft von dem Unternehmen zu entrichten sind, das von der Zwangsverwaltung der Liegenschaft erfaßt wird, insbesondere auch die Umsatzsteuer aus den Einnahmen einer Vermietung der verwalteten Liegenschaft.«

**Modell:** `unmittelbarNach120` lässt nach dem Wortlaut offen, ob die Steuer des Unternehmens ‚von der Liegenschaft‘ zu entrichten ist, und berichtigt sie nach der Rechtsprechung; `unmittelbar120_spannung` zeigt den Unterschied.

### Verwaltungsauslagen sind nur Auslagen aus der Geschäftsführung des Verwalters
**Art:** Einschränkung

**Wortlaut:** § 120 Abs 1 EO: „Die mit der Verwaltung und gewöhnlichen wirtschaftlichen Benützung der Liegenschaft verbundenen Auslagen sind vom Verwalter ohne weiteres Verfahren aus den Erträgnissen zu berichtigen.“ (`NOR40233685`)

**Rechtsprechung:** OGH RS0125581, 1Ob154/09t, 2011-04-14: »Auch wenn § 120 EO die dort bezeichneten Auslagen nur beispielsweise anführt, sind unter Verwaltungsauslagen nur solche zu verstehen, die durch die Geschäftsführung des Zwangsverwalters und aus Anlass seiner Verwaltung und der ihm obliegenden wirtschaftlichen Benützung der Liegenschaft entstanden sind.«

**Modell:** `unmittelbarNach120` verlangt nach der Rechtsprechung für andere Auslagen (Abs 1) zusätzlich die Entstehung aus der Geschäftsführung (Wertung); die Ziffern des Abs 2 nennen Rückstände aus der Zeit vor der Bewilligung ausdrücklich, dort greift der Rechtssatz im Modell nicht (Folgerung). `unmittelbar120_spannung` zeigt den Unterschied.

### Wasser- und Kehrichtgebühren gehen den Steuern vor
**Art:** Ergänzung

**Wortlaut:** § 121 Abs 1 EO: „Die zur Erhaltung und Bewirtschaftung der Liegenschaft notwendigen Auslagen, einschließlich der im § 120 Abs. 2 Z 2 und 3, bezeichneten Leistungen, sind aus den Erträgnissen vor den rückständigen oder während der Zwangsverwaltung fällig werdenden Steuern und öffentlichen Abgaben (§ 120 Abs. 2 Z 1) zu berichtigen.“ (`NOR40234055`)

**Rechtsprechung:** OGH RS0002610, 2Ob350/38, 1938-05-10: »Die nach der Bewilligung der Zwangsverwaltung fällig gewordenen Wasser- und Kehrichtgebühren sind vor den Steuern aus den Verwaltungserträgnissen zu berichtigen.«

**Modell:** Nach dem Wortlaut sind die Gebühren öffentliche Abgaben der Z 1 und stehen mit den Steuern auf einer Stufe; nach der Rechtsprechung gehören die nach der Bewilligung fälligen zur Bewirtschaftung (`erhaltung121`). `vorrang121_beispiele` zeigt den Unterschied (nicht geregelt gegen `besteht`, zusammen `offen`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚in der Regel‘ (§ 113 Abs 1 Satz 3 und Abs 2):** wie bei § 82: ohne gebotene Abweichung ist die Regel zuzusprechen, ein anderer Betrag ist dann ‚nicht geregelt‘ (kein Umkehrschluss); ob die Verminderung unter 500 Euro führen kann, ist Lesart (`Taetigkeit81.Lesart82b`, `zuspruch113_mindest_grenze`). Ohne Vermietung nennt Abs 1 nur den Mindestbetrag; darüber bemisst das Gericht (`offen`).
* **Auslagen für Dritte (§ 113 Abs 1 Satz 1):** Satz 1 nennt die Barauslagen ohne Einschränkung; ob er gegenüber § 82 Abs 4 (Zustimmung des Gerichts, über § 79 Abs 4) ‚anderes anordnet‘, ist Wertung (`barauslage113`, `barauslage113_beispiele`).
* **Rundung und Bruttobetrag (§ 113 Abs 2):** Eine Rundung nennt § 113 nicht (Lesart `Taetigkeit81.Rundung82`, `regelCent113_rundung`). Was zum ‚eingezogenen Bruttobetrag‘ gehört (etwa Umsatzsteuer und Betriebskosten), ist Eingabe.
* **Vermietung oder Verpachtung (§ 113 Abs 2):** Ob eine teilweise vermietete Liegenschaft ‚durch Vermietung oder Verpachtung genutzt‘ wird, ist Wertung (`Vermietet113`); ist sie offen, rechnet das Modell beide Absätze.
* **Zeitraum der Abschlagszahlungen (§ 120 Abs 2 Z 5):** Ob ‚während der Zwangsverwaltung fällig werdenden und die aus dem letzten Jahre … rückständigen‘ auch die Abschlagszahlungen begrenzt, sagt der Satzbau nicht: außerhalb des Zeitraums `offen` (`unmittelbar120_beispiele`).
* **Kosten der Zwangsverwaltung im Rang (§ 121 Abs 1):** Ob die Kosten der Zwangsverwaltung (§ 120 Abs 2 Z 4) zu den ‚zur Erhaltung und Bewirtschaftung … notwendigen Auslagen‘ gehören und so vor den Steuern kommen, sagt der Text nicht (`erhaltung121`: `offen`). Ebenso wenig ordnet § 121 die Zahlungen der Z 5 gegenüber den Steuern und der Erhaltung (‚nicht geregelt‘).
* **§ 124 Z 1 nennt ‚Vorschüsse (§ 113)‘:** Der geltende § 113 nennt keine Vorschüsse; die Ermächtigung zur Entnahme von Vorschüssen steht in § 82 Abs 5 (`Taetigkeit81.vorschuss82`), über § 79 Abs 4. Den Verweis rechnet das Modul der §§ 122 ff.

## Befunde

Das Modul `Ertraege113` bildet §§ 113, 114, 115, 119, 120 und 121 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **10 % gegen die Staffel (`regel113_gegen_82`):** Für alle Grundlagen ergibt die Staffel des § 82 bis 155 000 Euro mindestens so viel wie die 10 % des § 113 Abs 2, darüber höchstens so viel; bei 155 000 Euro sind beide 15 500 Euro. Der Zwangsverwalter erhält also bei kleinen Mieterträgen weniger, bei großen mehr als ein Verwalter nach § 82 bei gleichem Erlös.
* **Gleiche Wirkung der Abweichungen (`zuspruch113_wie_82`, `geboten114_getrennt`):** Für alle Eingaben wirken Erhöhung und Verminderung nach § 114 auf die Regel des § 113 Abs 2 wie §§ 82a und 82b auf die Regel des § 82; Umstände der einen Richtung machen die andere nie geboten.
* **Mindestbetrag (`regel113_grenzen`, `zuspruch113_mindest_grenze`, `auchZwangsverwalter82_mit_113`):** 10 % erreichen 500 Euro bei 5 000 Euro eingezogenen Mieten. Für alle Beträge liegt die Regelentlohnung bei beiden Tätigkeiten nach § 82 Abs 3 nie über der Summe beider Regelentlohnungen (2 000 Euro Erlös und 1 000 Euro Mieten: 500 statt 1 000 Euro).
* **Erlag (`erlag115_gegen_81`):** Für alle Aufträge verpflichtet jede Bestimmung des Gerichts zum Erlag der Ertragsüberschüsse, auch von Amts wegen, wo § 81 Abs 6 ihn mangels Antrags ausschließt.
* **Erträgnisse (`zugehoerig119_beispiele`, `zugehoerig119_uebertragen`, `zugehoerig119_ersichtlich`, `nurRest119_beispiele`):** Ziffern des § 119 Abs 2 je um den Zeitpunkt der Anmerkung; für alle Erträge erfasst die Zwangsverwaltung eine vor der Anmerkung übertragene und grundbücherlich ersichtliche Sache nicht; vor der Anmerkung gepfändet für 300 Euro: von 1 000 Euro gehören 700 Euro dazu.
* **Unmittelbare Berichtigung (`zeitraum120_grenzen`, `unmittelbar120_beispiele`, `unmittelbar120_abs3`):** Bewilligung am 8. Dezember 2026 (Feiertag, keine Verschiebung): Steuern bis 9. Dezember 2023 zurück, am 8. Dezember 2023 offen; Zinsen und Lohn bis 9. Dezember 2025 zurück. Für alle Eingaben ist die Berichtigung wiederkehrender Leistungen ohne unbestrittenen Vorrang ausgeschlossen.
* **Rangordnung (`vorrang121_beispiele`, `vorrangNach121_gegenseitig`):** Versicherung und Lohn vor den Steuern; für alle Posten und Sichten ist der Vorrang nie wechselseitig.
* **Überschuss (`ueberschuss121_summe`, `berichtigung121_beispiel`):** Für alle Erträgnisse und Listen ergeben die Zahlungen und der Überschuss genau die Erträgnisse. Erträgnisse 10 000 Euro, Auslagen 11 000 Euro in der Reihenfolge des § 121: die Steuer erhält 5 000 Euro, kein Überschuss.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Rechtsfolge = `besteht`; ‚nur insoweit zulässig‘ = notwendige Bedingung (fehlt sie, `ausgeschlossen`); ‚erfasst … nicht‘ = `ausgeschlossen`; ‚in der Regel‘ ist kein ‚nur‘; ‚insbesondere‘ und das Schweigen des Textes = ‚nicht geregelt‘ oder `offen`.
* Beträge in Cent, die Regelentlohnung in Hundertstel Cent; Tage als `KalenderTag`; Zeitpunkte der Anmerkung, Pfändung, Übertragung, Übergabe und Fälligkeit der Erträge im Maß der Anmerkung (wie `Wirkung102`). Zählweise der Jahre: Jahrestag mit `Datum.plusJahre` (29. Februar wird zum 28.), genau am Jahrestag `offen`; ‚während der Zwangsverwaltung‘ beginnt mit der Bewilligung und endet mit ihrem Ende (Eingabe).
* Tatsachen: Bruttobetrag, Beträge, Zeitpunkte, Bestimmung des Erlags, Vereinbarung vor der Bewilligung, Raten, Ränge, Ersichtlichmachung. Wertungen: Nutzung durch Vermietung, außergewöhnliche Umstände, Gebühren des Ertrags, Ansehung der Versicherung, Erhaltung, unangefochten, sichergestellt, unbestrittener Vorrang, unanfechtbar, Verbindung mit der Verwaltung, Entstehung aus der Geschäftsführung.
* Unmögliche Eingaben ergeben `none`: ein Ende der Zwangsverwaltung vor ihrer Bewilligung (`unmittelbarNach120`). Eine Pfandforderung über dem Wert ist möglich (es erübrigt nichts, `rest119`).

## Mutationstest

`python3 tools/mutiere.py … -j 1`. **Lauf 1 (ganzes Modul):** 211 Mutanten, 163 gültig, 123 getötet, 40 überlebt, 48 ungültig. Die echten Überlebenden (Mindestbetrag und Richtung in `regelCent113`, `erhoehend114`, `geboten114`, Grenze 500 Euro in `zuspruchNach113`, `ziffer119`, `zugehoerigNach119`, `nurRestNach119`, Jahre und Grund in `unmittelbarNach120`, `zeitraum120`, `erhaltung121`) töten die neuen Sätze `regelCent113_mindest`, `erhoehend114_richtung`, `zuspruch113_abs1_grenze`, `zugehoerig119_grenzen`, `unmittelbar120_zeitraeume` und `berichtigung121_posten`. **Lauf 2 (mit `--def` auf die Definitionen mit Überlebenden aus Lauf 1):** 93 Mutanten, 77 gültig, 69 getötet, 8 überlebt, 16 ungültig, und 65 Mutanten, 50 gültig, 44 getötet, 6 überlebt, 15 ungültig. Die 14 Überlebenden sind gleichwertig:

* vertauschte Argumente von `beide5b` (`zuspruchNach113`, `zugehoerig119`, `unmittelbar120`, `vorrang121`), von Kleene-‚und‘ und ‚oder‘ (`geboten114`, `unmittelbarNach120`) und von `GBG.Rangordnung.gleicherRang` (`zugehoerigNach119`, `nurRestNach119`): alle symmetrisch;
* vertauschte Argumente von `Taetigkeit81.auslagenDritte82` in `barauslage113`: dort mit ‚oder‘ verknüpft;
* `+ 98` statt `+ 99` und `+ 51` statt `+ 50` in `regelCent113`: Die Regelentlohnung ist ein Vielfaches von 10 Hundertstel Cent, die Rundung ändert sich nicht.

Handmutanten für Definitionen ohne gültigen Mutanten (`erlag115` zweimal, `zuspruch113` nur mit einer Lesart, `posten113` mit geändertem Betrag): alle getötet. `Vermietet113` ist eine Abkürzung für `Wertung` (kein Mutant möglich).

## Nicht modelliert

Alle Stellen der §§ 113 bis 121 sind mit `@key` abgebildet; es gibt keine `@nicht-modelliert`-Stelle. Nicht abgebildet sind die Bemessung im Einzelnen (Umfang, Schwierigkeit, Sorgfalt: Ermessen, `offen`), der Satz der Umsatzsteuer, die Perioden des Erlags im Einzelnen (Fälligkeitstermine), wer die Entlohnung schuldet (RS0002695), die Ersatzpflicht des Verwalters (RS0002681), die Rechtsmittel (RS0002687, RS0002571), die Meistbotsverteilung (RS0002600, RS0002591, RS0002602) und die Anmeldung zur Verteilung (§ 124).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 113, 114, 115, 119, 120, 121 EO, OGH RS0002651, RS0123189, RS0002581, RS0125581, RS0002610 | `regel113_gegen_82`, `zuspruch113_wie_82`, `geboten114_getrennt`, `auchZwangsverwalter82_mit_113`, `erlag115_gegen_81`, `zugehoerig119_ersichtlich`, `unmittelbar120_abs3`, `vorrangNach121_gegenseitig`, `ueberschuss121_summe`

namespace AustrianLawLean.EO.Ertraege113

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Einleitung97)
open AustrianLawLean.EO.Taetigkeit81 (Lesart82b Rundung82)

/-! ## Entlohnung (§ 113) -/

/-- **§ 113 Abs 1 Satz 1 mit § 79 Abs 4 und § 82 Abs 4:** Kann der Zwangsverwalter den Ersatz einer Barauslage verlangen? Satz 1 gibt den Anspruch auf Entlohnung zuzüglich Umsatzsteuer und auf Ersatz der Barauslagen (dieselben drei Teile wie `Taetigkeit81.Anspruch82`). Ist es eine Auslage für die Heranziehung Dritter, gilt über § 79 Abs 4 die Bedingung des § 82 Abs 4 (`Taetigkeit81.auslagenDritte82`), soweit für den Zwangsverwalter nicht ‚anderes angeordnet‘ ist (Wertung, `Verwalter79.fuerArt79`; § 113 Abs 1 Satz 1 nennt die Barauslagen ohne Einschränkung): schließt sie aus, `ausgeschlossen`; ist das offen, `offen`; sonst `besteht`. Andere Barauslagen: `besteht`.
    * @key p113/abs1/satz1 -/
def barauslage113 (dritte : Bool) (andersAngeordnet : Wertung) (sachverstaendiger zugestimmt : Bool) : Ausgang :=
  if dritte then
    match Verwalter79.fuerArt79 .zwangsverwalter andersAngeordnet
        (Taetigkeit81.auslagenDritte82 sachverstaendiger zugestimmt) with
    | .ausgeschlossen => .ausgeschlossen
    | .offen => .offen
    | _ => .besteht
  else .besteht

/-- **§ 113 Abs 2 (ohne Mindestbetrag):** ‚10% des an Mieten oder Pachten eingezogenen Bruttobetrags‘ für den eingezogenen Bruttobetrag in Cent, **in Hundertstel Cent** (wie `Taetigkeit81.staffel82`; so bleibt das Ergebnis ganz). Was zum Bruttobetrag gehört, ist Eingabe.
    * @key p113/abs2 -/
def zehnProzent113 (brutto : Nat) : Nat := 10 * brutto

/-- **§ 113 Abs 2:** Die Regelentlohnung bei Vermietung oder Verpachtung in Hundertstel Cent: 10 % des eingezogenen Bruttobetrags (`zehnProzent113`), ‚mindestens aber 500 Euro‘ (5 000 000 Hundertstel Cent).
    * @key p113/abs2 -/
def regel113 (brutto : Nat) : Nat := max (zehnProzent113 brutto) 5000000

/-- **§ 113 Abs 2 (eine Rundung):** Die Regelentlohnung (`regel113`) auf ganze Cent gerundet; wie gerundet wird, sagt § 113 nicht (Lesart `Taetigkeit81.Rundung82`, dieselbe Frage wie bei § 82).
    * @key p113/abs2 -/
def regelCent113 (r : Rundung82) (brutto : Nat) : Nat :=
  match r with
  | .ab => regel113 brutto / 100
  | .auf => (regel113 brutto + 99) / 100
  | .kaufmaennisch => (regel113 brutto + 50) / 100

/-! ## Erhöhung und Verminderung (§ 114) -/

/-- Ein Umstand, auf den § 114 die Erhöhung oder die Verminderung stützt (‚insbesondere im Hinblick auf‘; andere Umstände je Richtung). -/
inductive Umstand114 where
  /-- Abs 1 Z 1: ‚die Größe und Schwierigkeit des Verfahrens‘. -/
  | groesseSchwierigkeit
  /-- Abs 1 Z 2: besonderer Aufwand mit Arbeitsverhältnissen, komplexen Rechtsverhältnissen, Bauvorhaben und größeren Reparaturen. -/
  | aufwandRechtsverhaeltnisse
  /-- Abs 1 Z 3: besonderer Aufwand mit der Prüfung von Exszindierungsansprüchen und vorrangigen Pfandrechten. -/
  | aufwandPruefung
  /-- Abs 1 Z 4: ‚den für die betreibenden Gläubiger erzielten besonderen Erfolg‘. -/
  | besondererErfolg
  /-- Ein anderer Umstand, der für eine Erhöhung spricht (Abs 1, ‚insbesondere‘). -/
  | andererErhoehend
  /-- Abs 2 Z 1: ‚die Einfachheit oder Kürze des Verfahrens‘. -/
  | einfachheitKuerze
  /-- Abs 2 Z 2: ‚das Fehlen von Arbeitnehmern bei verwalteten Unternehmen‘. -/
  | keineArbeitnehmer
  /-- Abs 2 Z 3: Rückgriff auf bestehende Strukturen des Unternehmens. -/
  | bestehendeStrukturen
  /-- Abs 2 Z 4: der Erfolg geht auf Leistungen des Verpflichteten oder Dritter zurück. -/
  | erfolgNichtVerwalter
  /-- Ein anderer Umstand, der für eine Verminderung spricht (Abs 2, ‚insbesondere‘). -/
  | andererMindernd
  deriving DecidableEq, Repr

/-- **§ 114 Abs 1 und 2:** Spricht der Umstand für eine Erhöhung (Abs 1 Z 1 bis 4) oder für eine Verminderung (Abs 2 Z 1 bis 4)?
    * @key p114/abs1/z1-4
    * @key p114/abs2/z1-4 -/
def erhoehend114 : Umstand114 → Bool
  | .groesseSchwierigkeit => true
  | .aufwandRechtsverhaeltnisse => true
  | .aufwandPruefung => true
  | .besondererErfolg => true
  | .andererErhoehend => true
  | _ => false

/-- **§ 114 Abs 1 Satz 1 oder Abs 2 Satz 1 (eine Richtung):** Ist die Erhöhung (erster Parameter wahr) oder die Verminderung geboten? Die Umstände des Falls je mit einer Wertung, ob er ein außergewöhnlicher Umstand ist, der die Abweichung gebietet (‚soweit dies unter Berücksichtigung außergewöhnlicher Umstände geboten ist‘). Nur Umstände der Richtung zählen (`erhoehend114`), Kleene-‚oder‘; keiner: `nein`. Erhöhung und Verminderung werden getrennt gewertet.
    * @key p114/abs1/satz1
    * @key p114/abs2/satz1 -/
def geboten114 (erhoehen : Bool) : List (Umstand114 × Wertung) → Wertung
  | [] => .nein
  | (u, w) :: r => if erhoehend114 u = erhoehen then Wertung.oder w (geboten114 erhoehen r) else geboten114 erhoehen r

/-- Ob die Liegenschaft ‚durch Vermietung oder Verpachtung genutzt‘ wird, entscheidet zwischen § 113 Abs 1 Satz 3 und Abs 2 (Wertung, etwa bei teilweiser Vermietung offen). -/
abbrev Vermietet113 := Wertung

/-- **§ 113 Abs 1 Satz 2 und 3, Abs 2, § 114 (eine Lesart des Mindestbetrags, eine Rundung):** Ist der Betrag (in Cent) als Entlohnung des Zwangsverwalters zuzusprechen? Wird die Liegenschaft durch Vermietung oder Verpachtung genutzt (`ja`), gilt die Regelentlohnung des Abs 2 (`regelCent113`) wie in `Taetigkeit81.zuspruchNach82`: ohne gebotene Abweichung (`geboten114`) `besteht` sie; ein höherer Betrag hängt nur an der Erhöhung (Abs 1), ein niedrigerer nur an der Verminderung (Abs 2): geboten oder offen, dann Bemessung (`offen`), nicht geboten, dann ‚nicht geregelt‘ (‚in der Regel‘ ist kein ‚nur‘). Sonst (`nein`) nennt Abs 1 Satz 3 nur ‚in der Regel mindestens 500 Euro‘: ab 500 Euro bemisst das Gericht nach Umfang, Schwierigkeit und Sorgfalt (Satz 2, `offen`); darunter wie bei der Verminderung. Unter 500 Euro nach `Taetigkeit81.Lesart82b.mindestBleibt` stets `ausgeschlossen`. Ist die Nutzung offen, beide Wege, gleich dann dieser Ausgang, sonst `offen`.
    * @key p113/abs1/satz2
    * @key p113/abs1/satz3
    * @key p113/abs2
    * @key p114/abs1
    * @key p114/abs2 -/
def zuspruchNach113 (l : Lesart82b) (r : Rundung82) (vermietet : Vermietet113) (brutto betrag : Nat)
    (umstaende : List (Umstand114 × Wertung)) : Ausgang :=
  let erh := geboten114 true umstaende
  let min := geboten114 false umstaende
  let unter : Ausgang :=
    if l = .mindestBleibt && betrag < 50000 then .ausgeschlossen
    else match min with
      | .nein => .nichtGeregelt
      | _ => .offen
  let abs2 : Ausgang :=
    let regel := regelCent113 r brutto
    if betrag = regel then
      match Wertung.oder erh min with
      | .nein => .besteht
      | _ => .offen
    else if regel < betrag then
      match erh with
      | .nein => .nichtGeregelt
      | _ => .offen
    else unter
  let abs1 : Ausgang := if 50000 ≤ betrag then .offen else unter
  match vermietet with
  | .ja => abs2
  | .nein => abs1
  | .offen => beide5b abs1 abs2

/-- **§§ 113 und 114 (beide Lesarten des Mindestbetrags, eine Rundung):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p114/abs2/satz1 -/
def zuspruch113 (r : Rundung82) (vermietet : Vermietet113) (brutto betrag : Nat) (umstaende : List (Umstand114 × Wertung)) : Ausgang :=
  beide5b (zuspruchNach113 .mindestBleibt r vermietet brutto betrag umstaende)
    (zuspruchNach113 .unterschreitbar r vermietet brutto betrag umstaende)

/-! ## Erlag der Ertragsüberschüsse (§ 115) -/

/-- **§ 115 Satz 1 und 2:** Hat der Zwangsverwalter die Ertragsüberschüsse bei Gericht zu erlegen, und hat das Gericht dabei die Perioden nach den üblichen Fälligkeitsterminen der Liegenschaftseinkünfte zu bestimmen? ‚Das Gericht kann bestimmen‘: hat es den Erlag bestimmt (`Taetigkeit81.Auftrag81`, von Amts wegen oder auf Antrag gleich wessen), `besteht` beides; ohne Bestimmung sagt § 115 nichts. Anders als § 81 Abs 6 (`Taetigkeit81.erlag81`) verlangt § 115 keinen Antrag.
    * @key p115/t1/satz1
    * @key p115/t1/satz2 -/
def erlag115 (a : Taetigkeit81.Auftrag81) : Ausgang :=
  match a with
  | .keiner => .nichtGeregelt
  | _ => .besteht

/-! ## Verwaltungserträgnisse (§ 119) -/

/-- Was vor der Anmerkung mit dem Ertrag geschehen ist (§ 119 Abs 3 und 4); Zeitpunkte im selben Maß wie die Anmerkung (`Wirkung102.anmerkungZeitpunkt102`), Forderungen in Cent samt Nebengebühren. -/
inductive Vorgriff119 where
  /-- Nichts davon. -/
  | keiner
  /-- Von Gläubigern des Verpflichteten gepfändet (Abs 3): Zeitpunkt der Pfändung und Pfandforderung samt Nebengebühren. -/
  | gepfaendet (zeitpunkt forderung : Nat)
  /-- Übertragen (Abs 4 Satz 1): Zeitpunkt; das Feld sagt, ob die Übertragung (etwa die Zession künftiger Mietzinse) grundbücherlich ersichtlich gemacht ist (OGH RS0002651). -/
  | uebertragen (zeitpunkt : Nat) (ersichtlich : Bool)
  /-- Verpfändet, zur Sicherstellung übereignet oder zediert (Abs 4 Satz 2): Zeitpunkt und gesicherte Forderung samt Nebengebühren. -/
  | sicherung (zeitpunkt forderung : Nat)
  deriving DecidableEq, Repr

/-- Früchte oder Einkünfte (§ 119 Abs 2 Z 1 bis 4). -/
inductive Art119 where
  /-- Früchte; das Feld sagt, ob sie sich zur Zeit der Anmerkung (schon abgesondert) auf der Liegenschaft befinden (Z 2). -/
  | frucht (aufLiegenschaft : Bool)
  /-- Einkünfte; das Feld sagt, ob sie vor der Anmerkung schon gezahlt sind (Z 3). -/
  | einkunft (gezahlt : Bool)
  deriving DecidableEq, Repr

/-- Ein Ertrag der Liegenschaft (§ 119 Abs 2): Art, Zeitpunkt (bei Früchten der Gewinnung oder Absonderung, bei Einkünften der Fälligkeit, im Maß der Anmerkung), ob er ‚dem Verpflichteten gebührend, der Exekution nicht entzogen‘ ist (Wertung), Wert in Cent und was vor der Anmerkung geschah. Gemeinsamer Typ für §§ 119 bis 127; Tatsachen und Wertungen ohne Voreinstellungen. -/
structure Ertrag119 where
  /-- Früchte oder Einkünfte. -/
  art : Art119
  /-- Gewinnung oder Absonderung (Früchte), Fälligkeit (Einkünfte). -/
  zeitpunkt : Nat
  /-- ‚dem Verpflichteten gebührend, der Exekution nicht entzogen‘ (Abs 2 Satz 1). -/
  gebuehrt : Wertung
  /-- Der Wert in Cent. -/
  wert : Nat
  /-- Pfändung, Übertragung oder Sicherung (Abs 3 und 4). -/
  vorgriff : Vorgriff119
  deriving DecidableEq, Repr

/-- **§ 119 Abs 2:** Fällt der Ertrag unter Z 1 bis 4 (Anmerkung im Zeitpunkt des ersten Parameters)? Früchte nach der Anmerkung gewonnen (Z 1) oder davor abgesondert und auf der Liegenschaft (Z 2); Einkünfte nach der Anmerkung fällig (Z 4) oder davor fällig und nicht gezahlt (Z 3): `ja`. Davor und nicht mehr auf der Liegenschaft oder schon gezahlt: `nein`. Im selben Zeitpunkt wie die Anmerkung ist die Reihenfolge nicht bekannt (`offen`), außer beide Zweige gehen gleich aus.
    * @key p119/abs2/z1-4 -/
def ziffer119 (a : Nat) (e : Ertrag119) : Wertung :=
  let vorher : Bool := match e.art with
    | .frucht auf => auf
    | .einkunft gezahlt => !gezahlt
  if GBG.Rangordnung.geht_vor a e.zeitpunkt then .ja
  else if GBG.Rangordnung.geht_vor e.zeitpunkt a then Wertung.ofBool vorher
  else if vorher then .ja else .offen

/-- **§ 119 Abs 2 und Abs 4 (je Sicht):** Gehört der Ertrag zu den Verwaltungserträgnissen? Anmerkung nach `Wirkung102.anmerkungZeitpunkt102` (beim Superädifikat im Protokoll); noch nicht angemerkt: § 119 knüpft an die Anmerkung an und sagt nichts. Vor der Anmerkung übertragen: ‚erfasst … nicht‘ (`ausgeschlossen`), im selben Zeitpunkt `offen`. Nach der **Rechtsprechung** (OGH RS0002651, RS0002654: § 1102 ABGB analog) erfasst die Zwangsverwaltung abgetretene Einkünfte, die nach der Anmerkung fällig werden, wenn die Zession nicht grundbücherlich ersichtlich ist (Folgerung: ‚nach Einleitung‘ als nach der Anmerkung gelesen). Sonst: unter Z 1 bis 4 (`ziffer119`) und dem Verpflichteten gebührend, der Exekution nicht entzogen (Wertung), `besteht`; außerhalb der Ziffern sagt die Aufzählung nichts, ‚insbesondere‘ lässt andere Erträge zu (`offen`, außer die Wertung ist `nein`).
    * @key p119/abs2/satz1
    * @key p119/abs4/satz1 -/
def zugehoerigNach119 (s : Sicht5b) (ein : Einleitung97) (protokoll : Option Nat) (e : Ertrag119) : Ausgang :=
  match Wirkung102.anmerkungZeitpunkt102 ein protokoll with
  | none => .nichtGeregelt
  | some a =>
    let regel : Ausgang := match ziffer119 a e with
      | .ja => folgeWenn e.gebuehrt
      | .offen => if e.gebuehrt = .nein then .nichtGeregelt else .offen
      | .nein => if e.gebuehrt = .nein then .nichtGeregelt else .offen
    match e.vorgriff with
    | .uebertragen t ersichtlich =>
      let rspr : Bool := match s, e.art with
        | .rechtsprechung, .einkunft _ => !ersichtlich && GBG.Rangordnung.geht_vor a e.zeitpunkt
        | _, _ => false
      if rspr then regel
      else if GBG.Rangordnung.geht_vor t a then .ausgeschlossen
      else if GBG.Rangordnung.gleicherRang t a then .offen
      else regel
    | _ => regel

/-- **§ 119 Abs 2 und 4 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p119/abs4/satz1 -/
def zugehoerig119 (ein : Einleitung97) (protokoll : Option Nat) (e : Ertrag119) : Ausgang :=
  beide5b (zugehoerigNach119 .wortlaut ein protokoll e) (zugehoerigNach119 .rechtsprechung ein protokoll e)

/-- **§ 119 Abs 3 und Abs 4 Satz 2:** Der ‚nach Berichtigung der Pfandforderung‘ bzw. ‚der gesicherten Forderung samt Nebengebühren erübrigende Teil‘ in Cent: der Wert abzüglich der Forderung; übersteigt die Forderung den Wert, erübrigt nichts (0, eine mögliche Lage). Ohne Pfändung oder Sicherung der ganze Wert.
    * @key p119/abs3
    * @key p119/abs4/satz2 -/
def rest119 (e : Ertrag119) : Nat :=
  match e.vorgriff with
  | .gepfaendet _ f => e.wert - f
  | .sicherung _ f => e.wert - f
  | _ => e.wert

/-- **§ 119 Abs 3 und Abs 4 Satz 2 (je Sicht):** Gehört ‚nur‘ der erübrigende Teil (`rest119`) zu den Verwaltungserträgnissen (`ja`), oder der ganze Ertrag (`nein`)? Pfändung ‚schon vor Anmerkung‘ oder Verpfändung, Sicherungsübereignung oder Sicherungszession vor der Anmerkung: `ja`; im selben Zeitpunkt `offen`; danach oder ohne beides `nein`. Nach der **Rechtsprechung** (OGH RS0123189) verliert ein vor der Übergabe an den Verwalter begründetes Pfandrecht an Einkünften seine Wirkung für Einkünfte, die erst nach der Übergabe fällig werden (Zeitpunkt der Übergabe im selben Maß; keine: `none`): dann `nein`; gleicher Zeitpunkt wie die Übergabe: `offen`. Noch nicht angemerkt: `nein` (§ 119 knüpft an die Anmerkung an).
    * @key p119/abs3
    * @key p119/abs4/satz2 -/
def nurRestNach119 (s : Sicht5b) (ein : Einleitung97) (protokoll uebergabe : Option Nat) (e : Ertrag119) : Wertung :=
  match Wirkung102.anmerkungZeitpunkt102 ein protokoll with
  | none => .nein
  | some a =>
    let vor (t : Nat) : Wertung :=
      if GBG.Rangordnung.geht_vor t a then .ja
      else if GBG.Rangordnung.gleicherRang t a then .offen
      else .nein
    match e.vorgriff with
    | .gepfaendet t _ =>
      match s, e.art, uebergabe with
      | .rechtsprechung, .einkunft _, some u =>
        if GBG.Rangordnung.geht_vor u e.zeitpunkt then .nein
        else if GBG.Rangordnung.gleicherRang u e.zeitpunkt then Wertung.und (vor t) .offen
        else vor t
      | _, _, _ => vor t
    | .sicherung t _ => vor t
    | _ => .nein

/-- **§ 119 Abs 3 und Abs 4 Satz 2 (beide Sichten):** gleich, dann diese Wertung; sonst `offen`.
    * @key p119/abs3 -/
def nurRest119 (ein : Einleitung97) (protokoll uebergabe : Option Nat) (e : Ertrag119) : Wertung :=
  let w := nurRestNach119 .wortlaut ein protokoll uebergabe e
  let r := nurRestNach119 .rechtsprechung ein protokoll uebergabe e
  if w = r then w else .offen

/-! ## Unmittelbare Berichtigung (§ 120) -/

/-- Steuern und öffentliche Abgaben (§ 120 Abs 2 Z 1). -/
inductive Abgabe120 where
  /-- Eine ‚von der Liegenschaft zu entrichtende‘ Steuer samt Zuschlägen (etwa die Grundsteuer). -/
  | steuerLiegenschaft
  /-- Eine Steuer, die das von der Zwangsverwaltung erfasste Unternehmen zu entrichten hat, etwa die Umsatzsteuer aus der Vermietung (OGH RS0002581). -/
  | steuerUnternehmen
  /-- Eine Gebühr der Bewirtschaftung als öffentliche Abgabe, etwa Wasser- und Kehrichtgebühren (OGH RS0002610). -/
  | gebuehrBewirtschaftung
  /-- Eine sonstige von der Liegenschaft zu entrichtende öffentliche Abgabe. -/
  | sonstigeAbgabe
  /-- Verzugszinsen dieser Steuern und Abgaben. -/
  | verzugszinsen
  deriving DecidableEq, Repr

/-- Bei wessen Bewirtschaftung die Lohnempfänger verwendet werden (§ 120 Abs 2 Z 3). -/
inductive Personal120 where
  /-- Bei Bewirtschaftung eines zur Forst- oder Landwirtschaft bestimmten Grundstücks oder zur Überwachung und Instandhaltung von Wohnhäusern. -/
  | grundstueckOderWohnhaus
  /-- In einem mit dem forst- oder landwirtschaftlichen Betrieb verbundenen Unternehmen; das Feld sagt, ob sich die Zwangsverwaltung darauf erstreckt. -/
  | verbundenesUnternehmen (erstreckt : Bool)
  /-- Anderswo. -/
  | anderes
  deriving DecidableEq, Repr

/-- Eine Auslage (§ 120 Abs 1 und Abs 2 Z 1 bis 5). Gemeinsamer Typ für §§ 120 bis 127; Tatsachen und Wertungen ohne Voreinstellungen. -/
inductive Auslage120 where
  /-- Z 1: Steuern, öffentliche Abgaben, Verzugszinsen. -/
  | abgabe (a : Abgabe120)
  /-- Z 2: Leistungen aus Versicherungsverträgen; das Feld wertet, ob der Vertrag ‚in Ansehung der verwalteten Liegenschaft, einzelner Teile derselben, des Zubehörs oder der in die Verwaltung einbezogenen Vorräte geschlossen‘ ist. -/
  | versicherung (inAnsehung : Wertung)
  /-- Z 3: Lohn und andere Arbeitseinkommen. -/
  | lohn (p : Personal120)
  /-- Z 4: die Kosten der Zwangsverwaltung. -/
  | kosten
  /-- Z 4: Kosten der Erhaltung und notwendigen Verbesserung samt Vorschüssen dazu; das Feld wertet, ob die Auslage der Erhaltung oder notwendigen Verbesserung dient. -/
  | erhaltung (notwendig : Wertung)
  /-- Z 5 erster Teil: Zinsen, Renten, Unterhaltsgelder und sonstige wiederkehrende Leistungen (auch aus Ausgedingen): Forderung unangefochten, auf der Liegenschaft sichergestellt, Vorrang vor dem betreibenden Gläubiger unbestritten (Abs 3), je eine Wertung; der bücherliche Rang (kleiner ist früher, wie `GBG.Rangordnung`). -/
  | wiederkehrend (unangefochten sichergestellt vorrangUnbestritten : Wertung) (rang : Nat)
  /-- Z 5 zweiter Teil: Abschlagszahlungen auf eine Kapitalstilgung: Vereinbarung vor der Bewilligung getroffen (Tatsache), unanfechtbar (Wertung), Annuitäten oder gleichmäßige Raten in Abschnitten von höchstens einem Jahr (Tatsache), Vorrang unbestritten (Abs 3, Wertung), Rang. -/
  | abschlag (vorBewilligung : Bool) (unanfechtbar : Wertung) (ratenHoechstensJahr : Bool) (vorrangUnbestritten : Wertung) (rang : Nat)
  /-- Abs 1: eine andere Auslage; die Felder werten, ob sie ‚mit der Verwaltung und gewöhnlichen wirtschaftlichen Benützung der Liegenschaft verbunden‘ ist und ob sie durch die Geschäftsführung des Verwalters entstanden ist (OGH RS0125581). -/
  | sonstige (verbunden ausGeschaeftsfuehrung : Wertung)
  deriving DecidableEq, Repr

/-- Eine Auslage mit Fälligkeit und Betrag in Cent (§§ 120 und 121). Gemeinsamer Typ für §§ 120 bis 127. -/
structure Posten120 where
  /-- Die Auslage. -/
  auslage : Auslage120
  /-- Der Tag der Fälligkeit. -/
  faellig : KalenderTag
  /-- Der Betrag in Cent. -/
  betrag : Nat
  deriving DecidableEq, Repr

/-- **§ 120 Abs 2 Z 1, 3 und 5 (Zeitraum):** Ist die Auslage ‚zur Zeit der Bewilligung der Zwangsverwaltung nicht länger als‘ die Zahl der Jahre (drei bei Z 1, ‚aus dem letzten Jahre‘ bei Z 3 und 5) ‚rückständig‘ oder ‚während der Zwangsverwaltung fällig‘? Gezählt mit `Verwalter79.innerhalb80b` (Jahrestag, genau am Jahrestag `offen`; keine Verschiebung an freien Tagen, das ist keine Frist für eine Handlung); jede Fälligkeit ab der Bewilligung liegt darin. Fällig nach dem Ende der Zwangsverwaltung (keines: sie läuft): `nein`.
    * @key p120/abs2/z1
    * @key p120/abs2/z3
    * @key p120/abs2/z5 -/
def zeitraum120 (ein : Einleitung97) (ende : Option KalenderTag) (jahre : Nat) (faellig : KalenderTag) : Wertung :=
  match ende with
  | some x => if x.val.toTag < faellig.val.toTag then .nein else Verwalter79.innerhalb80b jahre faellig ein.bewilligung
  | none => Verwalter79.innerhalb80b jahre faellig ein.bewilligung

/-- **§ 120 Abs 1 bis 3 (je Sicht):** Ist die Auslage vom Verwalter ‚ohne weiteres Verfahren aus den Erträgnissen zu berichtigen‘ (`besteht`)? Z 1 mit drei Jahren (`zeitraum120`), Z 2 nach der Wertung des Vertrags, Z 3 mit dem letzten Jahr beim genannten Personal (sonst sagt Z 3 nichts), Z 4 die Kosten der Zwangsverwaltung und der Erhaltung (Wertung). Z 5: Abs 3 ‚nur insoweit zulässig, als die … Bezugsrechte unbestritten den Vorrang … genießen‘ ist notwendige Bedingung (fehlt der unbestrittene Vorrang, `ausgeschlossen`); die Pflicht selbst gibt Abs 1 mit Abs 2 Z 5 (letztes Jahr, unangefochten, sichergestellt). Ob der Zeitraum auch für die Abschlagszahlungen gilt, sagt der Satzbau nicht: außerhalb `offen`. ‚insbesondere‘ (Abs 2): eine andere Auslage nach Abs 1, wenn sie mit der Verwaltung und gewöhnlichen Benützung verbunden ist (Wertung). Außerhalb der Ziffern und Zeiträume sagt § 120 nichts (kein ‚nur‘). Nach der **Rechtsprechung** zählen auch die Steuern des erfassten Unternehmens (OGH RS0002581; nach dem Wortlaut `offen`, ob sie ‚von der Liegenschaft‘ zu entrichten sind) und andere Auslagen nur, wenn sie durch die Geschäftsführung des Verwalters entstanden sind (OGH RS0125581). Ende vor der Bewilligung: `none`.
    * @key p120/abs1
    * @key p120/abs2/satz1
    * @key p120/abs2/z1-5
    * @key p120/abs3 -/
def unmittelbarNach120 (s : Sicht5b) (ein : Einleitung97) (ende : Option KalenderTag) (p : Posten120) : Option Ausgang :=
  let unmoeglich : Bool := match ende with
    | some x => decide (x.val.toTag < ein.bewilligung.val.toTag)
    | none => false
  if unmoeglich then none
  else some (match p.auslage with
    | .abgabe .steuerUnternehmen =>
      match s with
      | .wortlaut => if zeitraum120 ein ende 3 p.faellig = .nein then .nichtGeregelt else .offen
      | .rechtsprechung => folgeWenn (zeitraum120 ein ende 3 p.faellig)
    | .abgabe _ => folgeWenn (zeitraum120 ein ende 3 p.faellig)
    | .versicherung w => folgeWenn w
    | .lohn .grundstueckOderWohnhaus => folgeWenn (zeitraum120 ein ende 1 p.faellig)
    | .lohn (.verbundenesUnternehmen true) => folgeWenn (zeitraum120 ein ende 1 p.faellig)
    | .lohn _ => .nichtGeregelt
    | .kosten => .besteht
    | .erhaltung w => folgeWenn w
    | .wiederkehrend u si v _ =>
      if v = .nein then .ausgeschlossen
      else folgeWenn (Wertung.und (zeitraum120 ein ende 1 p.faellig) (Wertung.und u (Wertung.und si v)))
    | .abschlag vor unanf raten v _ =>
      if v = .nein then .ausgeschlossen
      else if !vor || !raten then .nichtGeregelt
      else
        let grund := Wertung.und unanf v
        if zeitraum120 ein ende 1 p.faellig = .ja then folgeWenn grund
        else if grund = .nein then .nichtGeregelt else .offen
    | .sonstige v g =>
      match s with
      | .wortlaut => folgeWenn v
      | .rechtsprechung => folgeWenn (Wertung.und v g))

/-- **§ 120 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`; unmögliche Eingaben `none`.
    * @key p120/abs1 -/
def unmittelbar120 (ein : Einleitung97) (ende : Option KalenderTag) (p : Posten120) : Option Ausgang :=
  match unmittelbarNach120 .wortlaut ein ende p, unmittelbarNach120 .rechtsprechung ein ende p with
  | some x, some y => some (beide5b x y)
  | _, _ => none

/-! ## Rangordnung der unmittelbaren Berichtigung (§ 121) -/

/-- **§ 121 Abs 1 (je Sicht):** Gehört die Auslage zu den ‚zur Erhaltung und Bewirtschaftung der Liegenschaft notwendigen Auslagen, einschließlich der im § 120 Abs. 2 Z 2 und 3, bezeichneten Leistungen‘? Versicherung und Lohn: `ja`; Erhaltung nach ihrer Wertung; die Kosten der Zwangsverwaltung und andere Auslagen: `offen` (der Text ordnet sie nicht zu); Z 1 und Z 5: `nein`. Nach der **Rechtsprechung** gehören nach der Bewilligung fällig gewordene Wasser- und Kehrichtgebühren dazu (OGH RS0002610), nach dem Wortlaut sind sie öffentliche Abgaben der Z 1.
    * @key p121/abs1 -/
def erhaltung121 (s : Sicht5b) (ein : Einleitung97) (p : Posten120) : Wertung :=
  match p.auslage with
  | .versicherung _ => .ja
  | .lohn _ => .ja
  | .erhaltung w => w
  | .kosten => .offen
  | .sonstige _ _ => .offen
  | .abgabe .gebuehrBewirtschaftung =>
    match s with
    | .rechtsprechung => Wertung.ofBool (decide (ein.bewilligung.val.toTag ≤ p.faellig.val.toTag))
    | .wortlaut => .nein
  | _ => .nein

/-- **§ 121 Abs 1 (je Sicht):** Ist die Auslage eine der ‚rückständigen oder während der Zwangsverwaltung fällig werdenden Steuern und öffentlichen Abgaben (§ 120 Abs. 2 Z 1)‘, die nach den Auslagen der Erhaltung kommen? Jede Abgabe der Z 1, außer sie gehört nach `erhaltung121` zur Erhaltung.
    * @key p121/abs1 -/
def steuer121 (s : Sicht5b) (ein : Einleitung97) (p : Posten120) : Bool :=
  match p.auslage with
  | .abgabe _ => erhaltung121 s ein p = .nein
  | _ => false

/-- Der Rang einer Zahlung der Z 5 (§ 121 Abs 2); andere Auslagen: keiner.
    * Keine Stelle des Gesetzes; Baustein für `vorrangNach121`. -/
def rangZ5_121 (p : Posten120) : Option Nat :=
  match p.auslage with
  | .wiederkehrend _ _ _ r => some r
  | .abschlag _ _ _ _ r => some r
  | _ => none

/-- **§ 121 (je Sicht):** Ist die erste Auslage vor der zweiten aus den Erträgnissen zu berichtigen? Abs 1: die Auslagen der Erhaltung und Bewirtschaftung (`erhaltung121`) ‚vor‘ den Steuern und Abgaben der Z 1 (`steuer121`): `besteht`, umgekehrt `ausgeschlossen`, bei offener Zuordnung `offen`. Abs 2: unter den Zahlungen der Z 5 ‚die … den Bezugsrechten selbst zukommende Rangordnung‘ (`GBG.Rangordnung.geht_vor`; gleicher Rang: ‚nicht geregelt‘). Für andere Paare sagt § 121 nichts.
    * @key p121/abs1
    * @key p121/abs2 -/
def vorrangNach121 (s : Sicht5b) (ein : Einleitung97) (a b : Posten120) : Ausgang :=
  match rangZ5_121 a, rangZ5_121 b with
  | some ra, some rb =>
    if GBG.Rangordnung.geht_vor ra rb then .besteht
    else if GBG.Rangordnung.geht_vor rb ra then .ausgeschlossen
    else .nichtGeregelt
  | _, _ =>
    if steuer121 s ein b then
      match erhaltung121 s ein a with
      | .ja => .besteht
      | .offen => .offen
      | .nein => .nichtGeregelt
    else if steuer121 s ein a then
      match erhaltung121 s ein b with
      | .ja => .ausgeschlossen
      | .offen => .offen
      | .nein => .nichtGeregelt
    else .nichtGeregelt

/-- **§ 121 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p121/abs1 -/
def vorrang121 (ein : Einleitung97) (a b : Posten120) : Ausgang :=
  beide5b (vorrangNach121 .wortlaut ein a b) (vorrangNach121 .rechtsprechung ein a b)

/-- **§ 121:** Ist die Reihenfolge der Liste mit § 121 vereinbar? Keine spätere Auslage ist vor einer früheren zu berichtigen (`vorrang121`): sonst `nein`, bei offenem Vorrang `offen`.
    * @key p121/abs1
    * @key p121/abs2 -/
def geordnet121 (ein : Einleitung97) : List Posten120 → Wertung
  | [] => .ja
  | p :: r =>
    Wertung.und
      (r.foldr (fun q acc => Wertung.und (match vorrang121 ein q p with
        | .besteht => .nein
        | .offen => .offen
        | _ => .ja) acc) .ja)
      (geordnet121 ein r)

/-- **§ 119 Abs 1 mit §§ 120 und 121:** Die Zahlungen aus den Erträgnissen (Cent) an die Auslagen der Liste (Beträge in Cent) in ihrer Reihenfolge: jede so weit, wie die verbliebenen Erträgnisse reichen.
    * @key p119/abs1 -/
def zahlungen121 : Nat → List Nat → List Nat
  | _, [] => []
  | rest, b :: l => min rest b :: zahlungen121 (rest - min rest b) l

/-- **§ 119 Abs 1 mit § 120:** Was von den Erträgnissen nach der unmittelbaren Berichtigung der Auslagen (Beträge in Cent) erübrigt, für die Befriedigung des betreibenden Gläubigers und der sonst Berechtigten (die ‚Ertragsüberschüsse‘ des § 122); reichen die Erträgnisse nicht, erübrigt nichts.
    * @key p119/abs1 -/
def ueberschuss121 (ertraegnisse : Nat) (auslagen : List Nat) : Nat := ertraegnisse - auslagen.sum

/-! ## Sätze: Entlohnung und Erlag -/

/-- **§ 113 Abs 1 Satz 1 (Beispiele):** Eine Barauslage ohne Heranziehung Dritter: `besteht`. Für Dritte ohne Zustimmung des Gerichts und ohne Schätzung durch einen Sachverständigen, wenn § 113 nicht ‚anderes anordnet‘: `ausgeschlossen`; mit Zustimmung oder bei der Schätzung: `besteht`. Ordnet § 113 ‚anderes‘ an: `besteht`; ist das offen: `offen`, mit Zustimmung aber `besteht`. -/
theorem barauslage113_beispiele :
    barauslage113 false .nein false false = .besteht ∧
    barauslage113 true .nein false false = .ausgeschlossen ∧
    barauslage113 true .nein false true = .besteht ∧
    barauslage113 true .nein true false = .besteht ∧
    barauslage113 true .ja false false = .besteht ∧
    barauslage113 true .offen false false = .offen ∧
    barauslage113 true .offen false true = .besteht := by decide

/-- **§ 113 Abs 2 (Grenzen des Mindestbetrags, in Hundertstel Cent):** Eingezogen 5 000 Euro: 10 % sind genau 500 Euro; 4 999,99 Euro: der Mindestbetrag von 500 Euro; 5 000,01 Euro: 500,001 Euro. Nichts eingezogen: 500 Euro. -/
theorem regel113_grenzen :
    regel113 500000 = 5000000 ∧ regel113 499999 = 5000000 ∧ zehnProzent113 499999 = 4999990 ∧
    regel113 500001 = 5000010 ∧ regel113 0 = 5000000 := by decide

/-- **§ 113 Abs 2 gegen § 82 Abs 1 Satz 2 (für alle Beträge, Abweichung):** Bei derselben Grundlage (Bruttobetrag der Mieten und Pachten, Bemessungsgrundlage nach § 82) ergibt die Staffel des § 82 bis 155 000 Euro mindestens so viel wie die 10 % des § 113 Abs 2, ab 155 000 Euro höchstens so viel; bei 155 000 Euro sind beide 15 500 Euro. § 113 ordnet für den Zwangsverwalter ‚anderes‘ an (§ 79 Abs 4), die Staffel des § 82 gilt für ihn nicht. -/
theorem regel113_gegen_82 (b : Nat) :
    (b ≤ 15500000 → regel113 b ≤ Taetigkeit81.regel82 b) ∧ (15500000 ≤ b → Taetigkeit81.regel82 b ≤ regel113 b) ∧
    regel113 15500000 = 155000000 ∧ Taetigkeit81.regel82 15500000 = 155000000 := by
  refine ⟨fun h => ?_, fun h => ?_, by decide +kernel, by decide +kernel⟩
  · unfold regel113 zehnProzent113 Taetigkeit81.regel82 Taetigkeit81.staffel82
    omega
  · unfold regel113 zehnProzent113 Taetigkeit81.regel82 Taetigkeit81.staffel82
    omega

/-- **§ 113 Abs 2 mit § 114 und §§ 82 bis 82b (für alle Lesarten, Rundungen, Beträge und Umstände, Konsistenz):** Ergeben § 113 Abs 2 und § 82 dieselbe gerundete Regelentlohnung, so geht der Zuspruch bei vermieteter Liegenschaft für jeden Betrag gleich aus wie `Taetigkeit81.zuspruchNach82` mit den nach § 114 gebotenen Abweichungen (`geboten114`): §§ 114 und 82a, 82b wirken gleich auf die Regel. -/
theorem zuspruch113_wie_82 (l : Lesart82b) (r : Rundung82) (brutto b betrag : Nat) (u : List (Umstand114 × Wertung))
    (h : regelCent113 r brutto = Taetigkeit81.regelCent82 r b) :
    zuspruchNach113 l r .ja brutto betrag u =
      Taetigkeit81.zuspruchNach82 l r b betrag (geboten114 true u) (geboten114 false u) := by
  simp only [zuspruchNach113, Taetigkeit81.zuspruchNach82, h]
  rfl

/-- **§ 114 (für alle Listen von Umständen):** Erhöhung und Verminderung werden getrennt gewertet: Umstände nur der einen Richtung machen die andere nie geboten. -/
theorem geboten114_getrennt (l : List (Umstand114 × Wertung)) (erh : Bool) (h : ∀ x ∈ l, erhoehend114 x.1 = erh) :
    geboten114 (!erh) l = .nein := by
  induction l with
  | nil => rfl
  | cons x r ih =>
    obtain ⟨u, w⟩ := x
    have hu : erhoehend114 u = erh := h (u, w) (List.mem_cons_self ..)
    have hr : ∀ y ∈ r, erhoehend114 y.1 = erh := fun y hy => h y (List.mem_cons_of_mem _ hy)
    have ih' := ih hr
    simp only [geboten114, hu]
    cases erh <;> simp_all

/-- **§§ 113 und 114 (Beispiele):** Vermietet, eingezogen 20 000 Euro (Regel 2 000 Euro): ohne Umstände 2 000 Euro zuzusprechen; 2 500 Euro bei gebotener Erhöhung wegen der Größe des Verfahrens offen (Bemessung), bei bloß mindernden Umständen nicht geregelt; 1 500 Euro bei gebotener Verminderung wegen Einfachheit offen, ist sie nicht geboten, nicht geregelt. Nicht vermietet: 600 Euro sind Bemessung (`offen`), 400 Euro ohne gebotene Verminderung nicht geregelt (nach ‚Mindestbetrag bleibt‘ ausgeschlossen, zusammen offen). Ist die Vermietung offen, bleibt auch die Regel offen. -/
theorem zuspruch113_beispiele :
    zuspruch113 .ab .ja 2000000 200000 [] = .besteht ∧
    zuspruch113 .ab .ja 2000000 250000 [(.groesseSchwierigkeit, .ja)] = .offen ∧
    zuspruch113 .ab .ja 2000000 250000 [(.einfachheitKuerze, .ja)] = .nichtGeregelt ∧
    zuspruch113 .ab .ja 2000000 150000 [(.einfachheitKuerze, .ja)] = .offen ∧
    zuspruch113 .ab .ja 2000000 150000 [(.einfachheitKuerze, .nein)] = .nichtGeregelt ∧
    zuspruch113 .ab .ja 2000000 150000 [(.besondererErfolg, .ja)] = .nichtGeregelt ∧
    zuspruch113 .ab .nein 2000000 60000 [] = .offen ∧
    zuspruchNach113 .unterschreitbar .ab .nein 0 40000 [] = .nichtGeregelt ∧
    zuspruchNach113 .mindestBleibt .ab .nein 0 40000 [] = .ausgeschlossen ∧
    zuspruch113 .ab .nein 0 40000 [] = .offen ∧
    zuspruch113 .ab .offen 2000000 200000 [] = .offen ∧
    zuspruch113 .ab .ja 2000000 200000 [(.andererErhoehend, .offen)] = .offen ∧
    zuspruch113 .ab .ja 2000000 150000 [(.erfolgNichtVerwalter, .offen), (.keineArbeitnehmer, .nein)] = .offen := by decide

/-- **§ 113 Abs 1 Satz 3 und Abs 2 (Grenze von 500 Euro):** Nach der Lesart ‚Mindestbetrag bleibt‘ sind bei gebotener Verminderung 500 Euro Bemessung, 499,99 Euro ausgeschlossen; nach der anderen Lesart ist auch dieser Betrag offen. Ebenso bei vermieteter Liegenschaft mit Regel 2 000 Euro. -/
theorem zuspruch113_mindest_grenze :
    zuspruchNach113 .mindestBleibt .ab .nein 0 50000 [(.einfachheitKuerze, .ja)] = .offen ∧
    zuspruchNach113 .mindestBleibt .ab .nein 0 49999 [(.einfachheitKuerze, .ja)] = .ausgeschlossen ∧
    zuspruchNach113 .unterschreitbar .ab .nein 0 49999 [(.einfachheitKuerze, .ja)] = .offen ∧
    zuspruchNach113 .mindestBleibt .ab .ja 2000000 50000 [(.keineArbeitnehmer, .ja)] = .offen ∧
    zuspruchNach113 .mindestBleibt .ab .ja 2000000 49999 [(.keineArbeitnehmer, .ja)] = .ausgeschlossen := by decide

/-- **§ 113 Abs 2 (Rundung):** Eingezogen 5 000,01 Euro: 10 % sind 500,001 Euro; abgerundet und kaufmännisch 500,00 Euro, aufgerundet 500,01 Euro. Eingezogen 30 000,05 Euro: 3 000,005 Euro, kaufmännisch und aufgerundet 3 000,01 Euro, abgerundet 3 000,00 Euro. -/
theorem regelCent113_rundung :
    regelCent113 .ab 500001 = 50000 ∧ regelCent113 .kaufmaennisch 500001 = 50000 ∧ regelCent113 .auf 500001 = 50001 ∧
    regelCent113 .ab 3000005 = 300000 ∧ regelCent113 .kaufmaennisch 3000005 = 300001 ∧ regelCent113 .auf 3000005 = 300001 ∧
    regelCent113 .kaufmaennisch 3000004 = 300000 := by decide

/-- **§ 82 Abs 3 mit § 113 Abs 2 (für alle Beträge und Lesarten, Brücke):** Wird der Verwalter auch als Zwangsverwalter tätig und ist dessen Entlohnung ohne Mindestbetrag 10 % der eingezogenen Mieten (`zehnProzent113`), so liegt die gemeinsame Regelentlohnung nach `Taetigkeit81.auchZwangsverwalter82` nie über der Summe beider Regelentlohnungen mit je eigenem Mindestbetrag; bei kleinen Beträgen darunter (2 000 Euro Erlös und 1 000 Euro Mieten: 500 statt 1 000 Euro). -/
theorem auchZwangsverwalter82_mit_113 (l : Taetigkeit81.Lesart82) (b m : Nat) :
    Taetigkeit81.auchZwangsverwalter82 l b (zehnProzent113 m) ≤ Taetigkeit81.regel82 b + regel113 m ∧
    Taetigkeit81.auchZwangsverwalter82 .zusammen 200000 (zehnProzent113 100000) = 5000000 ∧
    Taetigkeit81.regel82 200000 + regel113 100000 = 10000000 := by
  refine ⟨?_, by decide, by decide⟩
  cases l <;> simp only [Taetigkeit81.auchZwangsverwalter82, Taetigkeit81.regel82, regel113, zehnProzent113] <;> omega

/-- **§ 115 gegen § 81 Abs 6 (für alle Aufträge, Abweichung):** Jede Bestimmung des Gerichts verpflichtet den Zwangsverwalter zum Erlag der Ertragsüberschüsse, auch von Amts wegen, wo § 81 Abs 6 den Erlag ohne Antrag des Gläubigers oder des Verpflichteten ausschließt; ohne Bestimmung sagt § 115 nichts. -/
theorem erlag115_gegen_81 (a : Taetigkeit81.Auftrag81) :
    (a ≠ .keiner → erlag115 a = .besteht) ∧ erlag115 .keiner = .nichtGeregelt ∧
    Taetigkeit81.erlag81 .vonAmtsWegen = .ausgeschlossen ∧ erlag115 .vonAmtsWegen = .besteht := by
  refine ⟨fun h => ?_, rfl, rfl, rfl⟩
  cases a <;> simp_all [erlag115]

/-! ## Sätze: Verwaltungserträgnisse -/

/-- Eine Einleitung zum Rechnen: Liegenschaft, bewilligt am 8. Dezember 2026 (Feiertag), Anmerkung im Zeitpunkt 100. -/
def einleitung113 : Einleitung97 := { Zwangsverwaltung97.musterEinleitung97 with bewilligung := kt 2026 12 8 }

/-- Ein Ertrag zum Rechnen: Wert 1 000 Euro, dem Verpflichteten gebührend.
    * Keine Stelle des Gesetzes; Muster für Beispiele. -/
def ertrag113 (a : Art119) (t : Nat) (v : Vorgriff119) : Ertrag119 := ⟨a, t, .ja, 100000, v⟩

/-- **§ 119 Abs 2 (Ziffern, Grenzen um die Anmerkung im Zeitpunkt 100):** Früchte nach der Anmerkung gewonnen (Z 1) oder davor abgesondert und auf der Liegenschaft (Z 2), Einkünfte nach der Anmerkung fällig (Z 4) oder davor fällig und nicht gezahlt (Z 3): dazu. Davor abgesondert und weggebracht oder schon gezahlt: außerhalb der Ziffern, nach ‚insbesondere‘ offen, nicht dazu, wenn sie dem Verpflichteten nicht gebühren. Im Zeitpunkt der Anmerkung selbst: gezahlte Einkünfte offen, nicht gezahlte dazu. Beim Superädifikat ohne Anmerkung im Protokoll sagt § 119 nichts. -/
theorem zugehoerig119_beispiele :
    zugehoerig119 einleitung113 none (ertrag113 (.frucht false) 101 .keiner) = .besteht ∧
    zugehoerig119 einleitung113 none (ertrag113 (.frucht true) 99 .keiner) = .besteht ∧
    zugehoerig119 einleitung113 none (ertrag113 (.frucht false) 99 .keiner) = .offen ∧
    zugehoerig119 einleitung113 none ⟨.frucht false, 99, .nein, 100000, .keiner⟩ = .nichtGeregelt ∧
    zugehoerig119 einleitung113 none ⟨.frucht true, 101, .offen, 100000, .keiner⟩ = .offen ∧
    zugehoerig119 einleitung113 none (ertrag113 (.einkunft false) 99 .keiner) = .besteht ∧
    zugehoerig119 einleitung113 none (ertrag113 (.einkunft true) 99 .keiner) = .offen ∧
    zugehoerig119 einleitung113 none (ertrag113 (.einkunft true) 101 .keiner) = .besteht ∧
    zugehoerig119 einleitung113 none (ertrag113 (.einkunft true) 100 .keiner) = .offen ∧
    zugehoerig119 einleitung113 none (ertrag113 (.einkunft false) 100 .keiner) = .besteht ∧
    zugehoerig119 { einleitung113 with gegenstand := .superaedifikat } none (ertrag113 (.einkunft false) 99 .keiner) = .nichtGeregelt ∧
    zugehoerig119 { einleitung113 with gegenstand := .superaedifikat } (some 100) (ertrag113 (.einkunft false) 99 .keiner) = .besteht := by
  decide

/-- **§ 119 Abs 4 Satz 1 (Grenze und Spannung):** Übertragen im Zeitpunkt 99 (vor der Anmerkung): nicht erfasst; im Zeitpunkt 100: offen; im Zeitpunkt 101: wie ohne Übertragung. Künftige Mietzinse (fällig im Zeitpunkt 150), vor der Anmerkung zediert und nicht grundbücherlich ersichtlich: nach dem Wortlaut nicht erfasst, nach der Rechtsprechung (RS0002651) erfasst, zusammen `offen`; ersichtlich gemacht in beiden Sichten nicht erfasst. Früchte erfasst die Rechtsprechung nicht ebenso. -/
theorem zugehoerig119_uebertragen :
    zugehoerig119 einleitung113 none (ertrag113 (.einkunft false) 150 (.uebertragen 99 true)) = .ausgeschlossen ∧
    zugehoerig119 einleitung113 none (ertrag113 (.einkunft false) 150 (.uebertragen 100 true)) = .offen ∧
    zugehoerig119 einleitung113 none (ertrag113 (.einkunft false) 150 (.uebertragen 101 true)) = .besteht ∧
    zugehoerigNach119 .wortlaut einleitung113 none (ertrag113 (.einkunft false) 150 (.uebertragen 99 false)) = .ausgeschlossen ∧
    zugehoerigNach119 .rechtsprechung einleitung113 none (ertrag113 (.einkunft false) 150 (.uebertragen 99 false)) = .besteht ∧
    zugehoerig119 einleitung113 none (ertrag113 (.einkunft false) 150 (.uebertragen 99 false)) = .offen ∧
    zugehoerig119 einleitung113 none (ertrag113 (.einkunft false) 90 (.uebertragen 80 false)) = .ausgeschlossen ∧
    zugehoerig119 einleitung113 none (ertrag113 (.frucht true) 150 (.uebertragen 99 false)) = .ausgeschlossen := by
  decide

/-- **§ 119 Abs 4 Satz 1 (für alle Erträge und Einleitungen):** Ist die Übertragung vor der Anmerkung grundbücherlich ersichtlich gemacht, erfasst die Zwangsverwaltung den Ertrag in beiden Sichten nicht. -/
theorem zugehoerig119_ersichtlich (ein : Einleitung97) (protokoll : Option Nat) (e : Ertrag119) (a t : Nat)
    (ha : Wirkung102.anmerkungZeitpunkt102 ein protokoll = some a) (hv : e.vorgriff = .uebertragen t true) (ht : t < a) :
    zugehoerig119 ein protokoll e = .ausgeschlossen := by
  have hg : GBG.Rangordnung.geht_vor t a = true := by simp [GBG.Rangordnung.geht_vor, ht]
  cases hart : e.art <;>
    simp [zugehoerig119, zugehoerigNach119, ha, hv, hg, hart, beide5b]

/-- **§ 119 Abs 3 und Abs 4 Satz 2 (Beispiele):** Wert 1 000 Euro, vor der Anmerkung gepfändet für 300 Euro samt Nebengebühren: nur 700 Euro gehören dazu; Pfandforderung über dem Wert: nichts. Pfändung im Zeitpunkt der Anmerkung offen, danach der ganze Ertrag. Einkünfte fällig im Zeitpunkt 150, Übergabe im Zeitpunkt 120: nach dem Wortlaut nur der Rest, nach der Rechtsprechung (RS0123189) der ganze Ertrag, zusammen `offen`; Übergabe erst im Zeitpunkt 200: in beiden Sichten nur der Rest. Sicherungszession vor der Anmerkung: nur der Rest. -/
theorem nurRest119_beispiele :
    rest119 (ertrag113 (.einkunft false) 90 (.gepfaendet 50 30000)) = 70000 ∧
    rest119 (ertrag113 (.einkunft false) 90 (.gepfaendet 50 130000)) = 0 ∧
    rest119 (ertrag113 (.einkunft false) 90 .keiner) = 100000 ∧
    nurRest119 einleitung113 none none (ertrag113 (.einkunft false) 90 (.gepfaendet 50 30000)) = .ja ∧
    nurRest119 einleitung113 none none (ertrag113 (.einkunft false) 90 (.gepfaendet 100 30000)) = .offen ∧
    nurRest119 einleitung113 none none (ertrag113 (.einkunft false) 150 (.gepfaendet 101 30000)) = .nein ∧
    nurRestNach119 .wortlaut einleitung113 none (some 120) (ertrag113 (.einkunft false) 150 (.gepfaendet 50 30000)) = .ja ∧
    nurRestNach119 .rechtsprechung einleitung113 none (some 120) (ertrag113 (.einkunft false) 150 (.gepfaendet 50 30000)) = .nein ∧
    nurRest119 einleitung113 none (some 120) (ertrag113 (.einkunft false) 150 (.gepfaendet 50 30000)) = .offen ∧
    nurRest119 einleitung113 none (some 200) (ertrag113 (.einkunft false) 150 (.gepfaendet 50 30000)) = .ja ∧
    nurRest119 einleitung113 none (some 150) (ertrag113 (.einkunft false) 150 (.gepfaendet 50 30000)) = .offen ∧
    nurRest119 einleitung113 none (some 120) (ertrag113 (.frucht true) 150 (.gepfaendet 50 30000)) = .ja ∧
    nurRest119 einleitung113 none none (ertrag113 (.einkunft false) 150 (.sicherung 99 30000)) = .ja ∧
    rest119 (ertrag113 (.einkunft false) 150 (.sicherung 99 30000)) = 70000 ∧
    nurRest119 einleitung113 none none (ertrag113 (.einkunft false) 150 (.uebertragen 99 true)) = .nein := by
  decide

/-! ## Sätze: Unmittelbare Berichtigung und Rangordnung -/

/-- Ein Posten zum Rechnen.
    * Keine Stelle des Gesetzes; Muster für Beispiele. -/
def posten113 (a : Auslage120) (f : KalenderTag) (b : Nat) : Posten120 := ⟨a, f, b⟩

/-- **§ 120 Abs 2 Z 1, 3 und 5 (Zeitraum, Grenzen):** Bewilligung am 8. Dezember 2026 (Feiertag; der Zeitraum verschiebt sich nicht): Steuer fällig am 9. Dezember 2023 noch nicht drei Jahre rückständig, am 8. Dezember 2023 genau am Jahrestag (`offen`), am 7. Dezember 2023 länger. Lohn und Zinsen aus dem letzten Jahr: 9. Dezember 2025 ja, 8. Dezember 2025 offen, 7. Dezember 2025 nein. Fällig während der Zwangsverwaltung: ja; nach ihrem Ende (31. Dezember 2026) nein, am Tag des Endes ja. -/
theorem zeitraum120_grenzen :
    zeitraum120 einleitung113 none 3 (kt 2023 12 9) = .ja ∧ zeitraum120 einleitung113 none 3 (kt 2023 12 8) = .offen ∧
    zeitraum120 einleitung113 none 3 (kt 2023 12 7) = .nein ∧
    zeitraum120 einleitung113 none 1 (kt 2025 12 9) = .ja ∧ zeitraum120 einleitung113 none 1 (kt 2025 12 8) = .offen ∧
    zeitraum120 einleitung113 none 1 (kt 2025 12 7) = .nein ∧
    zeitraum120 einleitung113 none 1 (kt 2027 6 1) = .ja ∧
    zeitraum120 einleitung113 (some (kt 2026 12 31)) 1 (kt 2027 1 1) = .nein ∧
    zeitraum120 einleitung113 (some (kt 2026 12 31)) 1 (kt 2026 12 31) = .ja := by decide

/-- **§ 120 (Beispiele je Ziffer):** Grundsteuer, zwei Jahre rückständig: zu berichtigen; fünf Jahre: § 120 sagt nichts. Versicherung der Liegenschaft, auch weit rückständig (OGH RS0002589): zu berichtigen. Lohn des Hausbesorgers aus dem letzten Jahr: ja, Lohn anderswo: nichts. Kosten der Zwangsverwaltung: ja. Hypothekarzinsen aus dem letzten Jahr, unangefochten und sichergestellt: ja; ist der Vorrang bestritten: ausgeschlossen (Abs 3); offen: offen. Abschlagszahlung nach einer Vereinbarung erst nach der Bewilligung: nichts; aus dem Zeitraum: ja, außerhalb offen. Ende vor der Bewilligung: `none`. -/
theorem unmittelbar120_beispiele :
    unmittelbar120 einleitung113 none (posten113 (.abgabe .steuerLiegenschaft) (kt 2024 12 8) 1) = some .besteht ∧
    unmittelbar120 einleitung113 none (posten113 (.abgabe .steuerLiegenschaft) (kt 2021 12 8) 1) = some .nichtGeregelt ∧
    unmittelbar120 einleitung113 none (posten113 (.versicherung .ja) (kt 2020 1 1) 1) = some .besteht ∧
    unmittelbar120 einleitung113 none (posten113 (.lohn .grundstueckOderWohnhaus) (kt 2026 3 1) 1) = some .besteht ∧
    unmittelbar120 einleitung113 none (posten113 (.lohn (.verbundenesUnternehmen false)) (kt 2026 3 1) 1) = some .nichtGeregelt ∧
    unmittelbar120 einleitung113 none (posten113 (.lohn .anderes) (kt 2026 3 1) 1) = some .nichtGeregelt ∧
    unmittelbar120 einleitung113 none (posten113 .kosten (kt 2027 3 1) 1) = some .besteht ∧
    unmittelbar120 einleitung113 none (posten113 (.erhaltung .offen) (kt 2027 3 1) 1) = some .offen ∧
    unmittelbar120 einleitung113 none (posten113 (.wiederkehrend .ja .ja .ja 5) (kt 2026 3 1) 1) = some .besteht ∧
    unmittelbar120 einleitung113 none (posten113 (.wiederkehrend .ja .ja .nein 5) (kt 2026 3 1) 1) = some .ausgeschlossen ∧
    unmittelbar120 einleitung113 none (posten113 (.wiederkehrend .ja .ja .offen 5) (kt 2026 3 1) 1) = some .offen ∧
    unmittelbar120 einleitung113 none (posten113 (.wiederkehrend .ja .ja .ja 5) (kt 2025 3 1) 1) = some .nichtGeregelt ∧
    unmittelbar120 einleitung113 none (posten113 (.abschlag false .ja true .ja 5) (kt 2027 3 1) 1) = some .nichtGeregelt ∧
    unmittelbar120 einleitung113 none (posten113 (.abschlag true .ja true .ja 5) (kt 2027 3 1) 1) = some .besteht ∧
    unmittelbar120 einleitung113 none (posten113 (.abschlag true .ja true .ja 5) (kt 2025 3 1) 1) = some .offen ∧
    unmittelbar120 einleitung113 none (posten113 (.abschlag true .ja false .ja 5) (kt 2027 3 1) 1) = some .nichtGeregelt ∧
    unmittelbar120 einleitung113 none (posten113 (.abschlag true .ja true .nein 5) (kt 2027 3 1) 1) = some .ausgeschlossen ∧
    unmittelbar120 einleitung113 (some (kt 2026 12 7)) (posten113 .kosten (kt 2027 3 1) 1) = none := by
  decide

/-- **§ 120 Abs 1 und Abs 2 Z 1 (Spannungen):** Umsatzsteuer aus der Vermietung im Zeitraum: nach dem Wortlaut offen, nach OGH RS0002581 zu berichtigen; außerhalb des Zeitraums in beiden Sichten nichts. Eine andere mit der Verwaltung verbundene Auslage, die nicht aus der Geschäftsführung des Verwalters stammt: nach dem Wortlaut zu berichtigen, nach OGH RS0125581 nicht (‚nicht geregelt‘); zusammen je `offen`. -/
theorem unmittelbar120_spannung :
    unmittelbarNach120 .wortlaut einleitung113 none (posten113 (.abgabe .steuerUnternehmen) (kt 2026 1 1) 1) = some .offen ∧
    unmittelbarNach120 .rechtsprechung einleitung113 none (posten113 (.abgabe .steuerUnternehmen) (kt 2026 1 1) 1) = some .besteht ∧
    unmittelbar120 einleitung113 none (posten113 (.abgabe .steuerUnternehmen) (kt 2020 1 1) 1) = some .nichtGeregelt ∧
    unmittelbarNach120 .wortlaut einleitung113 none (posten113 (.sonstige .ja .nein) (kt 2027 1 1) 1) = some .besteht ∧
    unmittelbarNach120 .rechtsprechung einleitung113 none (posten113 (.sonstige .ja .nein) (kt 2027 1 1) 1) = some .nichtGeregelt ∧
    unmittelbar120 einleitung113 none (posten113 (.sonstige .ja .nein) (kt 2027 1 1) 1) = some .offen ∧
    unmittelbar120 einleitung113 none (posten113 (.sonstige .ja .ja) (kt 2027 1 1) 1) = some .besteht := by
  decide

/-- **§ 120 Abs 3 (für alle Einleitungen, Enden, Fälligkeiten, Beträge und Wertungen):** Ist der Vorrang der Bezugsrechte vor dem betreibenden Gläubiger nicht unbestritten, ist die unmittelbare Berichtigung der Z 5 in beiden Sichten ausgeschlossen, auch wenn alle anderen Merkmale vorliegen. -/
theorem unmittelbar120_abs3 (ein : Einleitung97) (ende : Option KalenderTag) (f : KalenderTag) (b r : Nat) (u si : Wertung)
    (vor raten : Bool) (h : ∀ x, ende = some x → ein.bewilligung.val.toTag ≤ x.val.toTag) :
    unmittelbar120 ein ende ⟨.wiederkehrend u si .nein r, f, b⟩ = some .ausgeschlossen ∧
    unmittelbar120 ein ende ⟨.abschlag vor u raten .nein r, f, b⟩ = some .ausgeschlossen := by
  cases ende with
  | none => constructor <;> simp [unmittelbar120, unmittelbarNach120, beide5b]
  | some x =>
    have hx : ¬ x.val.toTag < ein.bewilligung.val.toTag := Nat.not_lt.mpr (h x rfl)
    constructor <;> simp [unmittelbar120, unmittelbarNach120, hx, beide5b]

/-- **§ 121 (Beispiele):** Versicherung vor der Grundsteuer, Lohn vor der Grundsteuer (umgekehrt ausgeschlossen). Wasser- und Kehrichtgebühren, nach der Bewilligung fällig, vor der Grundsteuer: nach dem Wortlaut nicht geregelt (beides Z 1), nach OGH RS0002610 ja, zusammen offen; vor der Bewilligung fällig: in beiden Sichten nicht geregelt. Kosten der Zwangsverwaltung gegen die Steuer: offen. Zinsen im Rang 3 vor solchen im Rang 5; gleicher Rang nicht geregelt. Zinsen gegen Steuer: § 121 sagt nichts. -/
theorem vorrang121_beispiele :
    vorrang121 einleitung113 (posten113 (.versicherung .ja) (kt 2027 1 1) 1) (posten113 (.abgabe .steuerLiegenschaft) (kt 2027 1 1) 1) = .besteht ∧
    vorrang121 einleitung113 (posten113 (.abgabe .steuerLiegenschaft) (kt 2027 1 1) 1) (posten113 (.lohn .grundstueckOderWohnhaus) (kt 2027 1 1) 1) = .ausgeschlossen ∧
    vorrangNach121 .wortlaut einleitung113 (posten113 (.abgabe .gebuehrBewirtschaftung) (kt 2027 1 1) 1) (posten113 (.abgabe .steuerLiegenschaft) (kt 2027 1 1) 1) = .nichtGeregelt ∧
    vorrangNach121 .rechtsprechung einleitung113 (posten113 (.abgabe .gebuehrBewirtschaftung) (kt 2027 1 1) 1) (posten113 (.abgabe .steuerLiegenschaft) (kt 2027 1 1) 1) = .besteht ∧
    vorrang121 einleitung113 (posten113 (.abgabe .gebuehrBewirtschaftung) (kt 2027 1 1) 1) (posten113 (.abgabe .steuerLiegenschaft) (kt 2027 1 1) 1) = .offen ∧
    vorrang121 einleitung113 (posten113 (.abgabe .gebuehrBewirtschaftung) (kt 2026 12 7) 1) (posten113 (.abgabe .steuerLiegenschaft) (kt 2027 1 1) 1) = .nichtGeregelt ∧
    vorrang121 einleitung113 (posten113 (.abgabe .gebuehrBewirtschaftung) (kt 2026 12 8) 1) (posten113 (.abgabe .steuerLiegenschaft) (kt 2027 1 1) 1) = .offen ∧
    vorrang121 einleitung113 (posten113 .kosten (kt 2027 1 1) 1) (posten113 (.abgabe .steuerLiegenschaft) (kt 2027 1 1) 1) = .offen ∧
    vorrang121 einleitung113 (posten113 (.erhaltung .nein) (kt 2027 1 1) 1) (posten113 (.abgabe .steuerLiegenschaft) (kt 2027 1 1) 1) = .nichtGeregelt ∧
    vorrang121 einleitung113 (posten113 (.wiederkehrend .ja .ja .ja 3) (kt 2027 1 1) 1) (posten113 (.abschlag true .ja true .ja 5) (kt 2027 1 1) 1) = .besteht ∧
    vorrang121 einleitung113 (posten113 (.wiederkehrend .ja .ja .ja 5) (kt 2027 1 1) 1) (posten113 (.wiederkehrend .ja .ja .ja 3) (kt 2027 1 1) 1) = .ausgeschlossen ∧
    vorrang121 einleitung113 (posten113 (.wiederkehrend .ja .ja .ja 3) (kt 2027 1 1) 1) (posten113 (.wiederkehrend .ja .ja .ja 3) (kt 2027 1 1) 1) = .nichtGeregelt ∧
    vorrang121 einleitung113 (posten113 (.wiederkehrend .ja .ja .ja 3) (kt 2027 1 1) 1) (posten113 (.abgabe .steuerLiegenschaft) (kt 2027 1 1) 1) = .nichtGeregelt := by
  decide

/-- Ausgewiesen: Eine Steuer oder Abgabe nach `steuer121` gehört nie zur Erhaltung (`erhaltung121` ist `nein`). -/
theorem steuer121_nicht_erhaltung (s : Sicht5b) (ein : Einleitung97) (p : Posten120) (h : steuer121 s ein p = true) :
    erhaltung121 s ein p = .nein := by
  unfold steuer121 at h
  split at h <;> simp_all

/-- **§ 121 (für alle Sichten, Einleitungen und Posten):** Ist eine Auslage vor der anderen zu berichtigen, ist die andere nie vor ihr zu berichtigen (`ausgeschlossen`). -/
theorem vorrangNach121_gegenseitig (s : Sicht5b) (ein : Einleitung97) (a b : Posten120)
    (h : vorrangNach121 s ein a b = .besteht) : vorrangNach121 s ein b a = .ausgeschlossen := by
  have ka := steuer121_nicht_erhaltung s ein a
  have kb := steuer121_nicht_erhaltung s ein b
  unfold vorrangNach121 at h ⊢
  cases ha : rangZ5_121 a <;> cases hb : rangZ5_121 b <;> simp only [ha, hb] at h ⊢
  rotate_left 3
  · simp only [GBG.Rangordnung.geht_vor] at h ⊢
    rename_i ra rb
    by_cases h1 : ra < rb <;> by_cases h2 : rb < ra <;> simp_all <;> omega
  all_goals
    cases hsa : steuer121 s ein a <;> cases hsb : steuer121 s ein b <;>
      cases hea : erhaltung121 s ein a <;> cases heb : erhaltung121 s ein b <;> simp_all

/-- **§ 119 Abs 1 mit §§ 120 und 121 (für alle Erträgnisse und Listen):** Die Zahlungen an die Auslagen und der Überschuss ergeben zusammen genau die Erträgnisse; keine Auslage erhält mehr als ihren Betrag. -/
theorem ueberschuss121_summe (e : Nat) (l : List Nat) :
    (zahlungen121 e l).sum + ueberschuss121 e l = e ∧ (zahlungen121 e l).length = l.length := by
  induction l generalizing e with
  | nil => simp [zahlungen121, ueberschuss121]
  | cons b r ih =>
    have := (ih (e - min e b)).1
    have hl := (ih (e - min e b)).2
    simp only [ueberschuss121] at this
    simp only [zahlungen121, ueberschuss121, List.sum_cons, List.length_cons, hl, and_true]
    omega

/-- **§§ 119 bis 121 (Beispiel):** Bewilligt am 8. Dezember 2026, Erträgnisse 10 000 Euro; zu berichtigen Versicherung 2 000 Euro, Lohn des Hausbesorgers 3 000 Euro, Grundsteuer 6 000 Euro, in dieser Reihenfolge (mit § 121 vereinbar; die Steuer zuerst ist es nicht): die Steuer erhält nur 5 000 Euro, kein Überschuss. Bei 12 000 Euro bleiben 1 000 Euro Überschuss. -/
theorem berichtigung121_beispiel :
    geordnet121 einleitung113 [posten113 (.versicherung .ja) (kt 2027 1 1) 200000, posten113 (.lohn .grundstueckOderWohnhaus) (kt 2027 1 1) 300000,
      posten113 (.abgabe .steuerLiegenschaft) (kt 2027 1 1) 600000] = .ja ∧
    geordnet121 einleitung113 [posten113 (.abgabe .steuerLiegenschaft) (kt 2027 1 1) 600000, posten113 (.versicherung .ja) (kt 2027 1 1) 200000] = .nein ∧
    geordnet121 einleitung113 [posten113 (.abgabe .steuerLiegenschaft) (kt 2027 1 1) 600000, posten113 .kosten (kt 2027 1 1) 200000] = .offen ∧
    zahlungen121 1000000 [200000, 300000, 600000] = [200000, 300000, 500000] ∧ ueberschuss121 1000000 [200000, 300000, 600000] = 0 ∧
    zahlungen121 1200000 [200000, 300000, 600000] = [200000, 300000, 600000] ∧ ueberschuss121 1200000 [200000, 300000, 600000] = 100000 := by
  decide

/-- **§ 113 Abs 2 (Rundung des Mindestbetrags):** Nichts eingezogen: in jeder Rundung genau 500 Euro (50 000 Cent), nicht 0. -/
theorem regelCent113_mindest :
    regelCent113 .ab 0 = 50000 ∧ regelCent113 .auf 0 = 50000 ∧ regelCent113 .kaufmaennisch 0 = 50000 := by
  decide

/-- **§ 114 Abs 1 und 2 (Richtung jedes Umstands):** Die Umstände des Abs 1 sprechen für die Erhöhung, die des Abs 2 für die Verminderung. Ein Umstand der anderen Richtung nach einem nicht gebotenen der eigenen macht die Erhöhung nicht geboten. -/
theorem erhoehend114_richtung :
    erhoehend114 .groesseSchwierigkeit = true ∧ erhoehend114 .aufwandRechtsverhaeltnisse = true ∧
    erhoehend114 .aufwandPruefung = true ∧ erhoehend114 .besondererErfolg = true ∧
    erhoehend114 .andererErhoehend = true ∧ erhoehend114 .einfachheitKuerze = false ∧
    erhoehend114 .keineArbeitnehmer = false ∧ erhoehend114 .bestehendeStrukturen = false ∧
    erhoehend114 .erfolgNichtVerwalter = false ∧ erhoehend114 .andererMindernd = false ∧
    geboten114 true [(.groesseSchwierigkeit, .nein), (.einfachheitKuerze, .ja)] = .nein := by
  decide

/-- **§ 113 Abs 1 Satz 3 (Grenze ohne Vermietung):** Genau 500 Euro ohne Vermietung: das Gericht bemisst (`offen`); 499,99 Euro ohne gebotene Verminderung: ‚nicht geregelt‘. -/
theorem zuspruch113_abs1_grenze :
    zuspruchNach113 .mindestBleibt .ab .nein 0 50000 [] = .offen ∧
    zuspruchNach113 .unterschreitbar .ab .nein 0 49999 [] = .nichtGeregelt := by
  decide

/-- **§ 119 Abs 2 und 3 (weitere Grenzen, Anmerkung im Zeitpunkt 100):** Vor der Anmerkung gezahlte Einkünfte fallen unter keine Ziffer (`nein`); im Zeitpunkt der Anmerkung gezahlte und dem Verpflichteten nicht gebührende: ‚nicht geregelt‘, gebührende `offen`. Noch nicht angemerkt: der ganze Ertrag. -/
theorem zugehoerig119_grenzen :
    ziffer119 100 (ertrag113 (.einkunft true) 90 .keiner) = .nein ∧
    ziffer119 100 (ertrag113 (.einkunft true) 100 .keiner) = .offen ∧
    zugehoerig119 einleitung113 none { ertrag113 (.einkunft true) 100 .keiner with gebuehrt := .nein } = .nichtGeregelt ∧
    zugehoerig119 einleitung113 none (ertrag113 (.einkunft true) 100 .keiner) = .offen ∧
    nurRest119 { einleitung113 with anmerkung := none } none none (ertrag113 (.einkunft false) 110 (.gepfaendet 90 30000)) = .nein := by
  decide

/-- **§ 120 Abs 2 (Zeiträume je Ziffer, Bewilligung am 8. Dezember 2026):** Steuer fällig am 1. Juni 2023 (mehr als drei Jahre): nicht geregelt; 1. Juni 2024: Steuer der Liegenschaft `besteht`, Steuer des Unternehmens nach dem Wortlaut offen, nach der Rechtsprechung `besteht`. Lohn fällig am 1. Juni 2025 (mehr als ein Jahr): nicht geregelt; 1. Juni 2026: `besteht`. Abschlagszahlung (vor der Bewilligung vereinbart, Raten höchstens ein Jahr) am 1. Juni 2026: unanfechtbar `besteht`, anfechtbar nicht geregelt; am 1. Juni 2025: anfechtbar nicht geregelt, offen `offen`. Fällig vier Jahre nach der Bewilligung, vor ihrem Ende: im Zeitraum. Eine andere Auslage: für § 121 `offen`. -/
theorem unmittelbar120_zeitraeume :
    unmittelbar120 einleitung113 none (posten113 (.abgabe .steuerLiegenschaft) (kt 2023 6 1) 1) = some .nichtGeregelt ∧
    unmittelbar120 einleitung113 none (posten113 (.abgabe .steuerUnternehmen) (kt 2023 6 1) 1) = some .nichtGeregelt ∧
    unmittelbarNach120 .wortlaut einleitung113 none (posten113 (.abgabe .steuerUnternehmen) (kt 2024 6 1) 1) = some .offen ∧
    unmittelbarNach120 .rechtsprechung einleitung113 none (posten113 (.abgabe .steuerUnternehmen) (kt 2024 6 1) 1) = some .besteht ∧
    unmittelbar120 einleitung113 none (posten113 (.lohn .grundstueckOderWohnhaus) (kt 2025 6 1) 1) = some .nichtGeregelt ∧
    unmittelbar120 einleitung113 none (posten113 (.lohn (.verbundenesUnternehmen true)) (kt 2025 6 1) 1) = some .nichtGeregelt ∧
    unmittelbar120 einleitung113 none (posten113 (.lohn (.verbundenesUnternehmen true)) (kt 2026 6 1) 1) = some .besteht ∧
    unmittelbar120 einleitung113 none (posten113 (.abschlag true .ja true .ja 5) (kt 2026 6 1) 1) = some .besteht ∧
    unmittelbar120 einleitung113 none (posten113 (.abschlag true .nein true .ja 5) (kt 2026 6 1) 1) = some .nichtGeregelt ∧
    unmittelbar120 einleitung113 none (posten113 (.abschlag true .nein true .ja 5) (kt 2025 6 1) 1) = some .nichtGeregelt ∧
    unmittelbar120 einleitung113 none (posten113 (.abschlag true .offen true .ja 5) (kt 2025 6 1) 1) = some .offen ∧
    zeitraum120 einleitung113 (some (kt 2031 1 1)) 3 (kt 2030 12 9) = .ja ∧
    erhaltung121 .wortlaut einleitung113 (posten113 (.sonstige .ja .ja) (kt 2027 1 1) 1) = .offen := by
  decide

/-- **§ 121 Abs 2 (Beträge der Posten):** Die Beträge der geordneten Posten (Versicherung 2 000, Lohn 3 000, Steuer 6 000 Euro) aus Erträgnissen von 10 000 Euro: die Steuer erhält 5 000 Euro. -/
theorem berichtigung121_posten :
    zahlungen121 1000000 ([posten113 (.versicherung .ja) (kt 2027 1 1) 200000, posten113 (.lohn .grundstueckOderWohnhaus) (kt 2027 1 1) 300000,
      posten113 (.abgabe .steuerLiegenschaft) (kt 2027 1 1) 600000].map Posten120.betrag) = [200000, 300000, 500000] := by
  decide

end AustrianLawLean.EO.Ertraege113
