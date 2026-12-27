import AustrianLawLean.EO.Termin177
import AustrianLawLean.EO.Ediktsdatei71
import AustrianLawLean.EO.Rekurs65
import AustrianLawLean.EO.Vollzugsort25b
import AustrianLawLean.EO.Saeumnis55a

/-!
# Anberaumung, Edikt, Zustellung, Kurator, Prüfung und Besichtigung (§§ 167 bis 176 EO)

Das Modul erfasst die Vorbereitung des Versteigerungstermins: die Anberaumung nach Ablauf der Einwendungsfrist, den Rahmen von ein bis zwei Monaten, den Mindestzeitraum von drei Monaten seit der Bewilligung, die Sperre bis zur Rechtskraft und die Rücksicht auf die Anfechtung geänderter Versteigerungsbedingungen (§ 167); den Inhalt des Versteigerungsedikts (§ 168) und die Aufforderungen mit ihren Säumnisfolgen (§ 169); die öffentliche Bekanntmachung, die Abberaumung und die Beilagen in der Ediktsdatei (§ 170); die Zustellung an Verpflichteten, Gläubiger und Berechtigte, an Miteigentümer und an den Grundeigentümer beim Superädifikat (§§ 171 bis 173); den Kurator (§ 174); die Prüfung der Zustellungen vierzehn Tage vor dem Termin (§ 175); die Besichtigung der Liegenschaft (§ 176).

Den Termin liest das Modul als `Termin177.Termin177` (Bewilligung und Tag des Termins). Was nur die Liegenschaft nennt, gilt für Anteil, Superädifikat und Baurecht über `Versteigerung133.liegenschaft238`. Gleich lautende Bestimmungen anderer Module vergleicht es mit Sätzen: die Einwendungsfrist mit § 145 (`anberaumung167_wie_145`), die Verzichtsfrist mit § 146 Abs 2 (`verzicht168_wie_146`), die Beilagen mit § 141 Abs 4 (`beilage170_wie_141`), die Löschung der Kuratorbestellung mit § 71a Abs 2 (`loeschung174_wie_71a`), das Öffnen der Türen mit § 141 Abs 3a Satz 1 (`oeffnen176_wie_141`); Zeugen und Kostenvorschuss nach § 176 Abs 3 Satz 2 rechnet es mit den Funktionen zu § 141 Abs 3a Satz 2 (`Schaetzung140.zeugen141`, `Schaetzung140.vorschuss141`), weil beide Sätze gleich lauten. Fristen rechnet es mit `Saeumnis55a.fristEnde56`, `Rekurs65.rekursfristEnde65` und `Grundlagen.Fristende.Fristfunktion.rueckwaerts`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 167 (`NOR40233719`), § 168 (`NOR40233720`), § 169 (`NOR40233721`), § 170 (`NOR40233722`), § 171 (`NOR40009539`), § 172 (`NOR40009540`), § 173 (`NOR40233723`), § 174 (`NOR40009544`), § 175 (`NOR40234073`), § 176 (`NOR40237088`).

Zitierte Normen außerhalb dieser Paragraphen (nur zitiert, nicht vollständig abgebildet): § 26 EO (gleiche Gesetzesnummer, `NOR40233541`, abgebildet in `EO.Vollzugsort25b`), § 26a EO (gleiche Gesetzesnummer, `NOR40096247`, abgebildet in `EO.Vollzugsort25b`), § 65 EO (gleiche Gesetzesnummer, `NOR40234042`, abgebildet in `EO.Rekurs65`), § 71 EO (gleiche Gesetzesnummer, `NOR40233589`, abgebildet in `EO.Ediktsdatei71`), § 71a EO (gleiche Gesetzesnummer, `NOR40233590`, abgebildet in `EO.Ediktsdatei71`), § 141 EO (gleiche Gesetzesnummer, `NOR40234065`, abgebildet in `EO.Schaetzung140`), § 144 EO (gleiche Gesetzesnummer, `NOR40096451`, abgebildet in `EO.Schaetzung140`), § 238 EO (gleiche Gesetzesnummer, `NOR40233749`); frühere Fassungen vom 31. Dezember 1999 (gleiche Gesetzesnummer, nur zur Einordnung der Rechtssätze, gelesen): § 167 (`NOR12021090`), § 169 (`NOR12021092`), § 170 (`NOR12021093`), § 171 (`NOR12021094`), § 172 (`NOR12021095`), § 173 (`NOR12021096`), § 174 (`NOR12021097`).

Zitate:
* **§ 167 EO:**
  * § 167 Abs 1: „Nach Ablauf der Einwendungsfrist gegen den Schätzwert bestimmt das Gericht den Versteigerungstermin.“
  * § 167 Abs 2 Satz 1: „Dieser ist nach Ermessen des Gerichtes auf ein bis zwei Monate hinaus anzuberaumen.“
  * § 167 Abs 2 Satz 2: „Zwischen der Bewilligung der Versteigerung und dem Versteigerungstermin muss ein Zeitraum von mindestens drei Monaten liegen; auf Wiederversteigerungen und auf neuerliche Versteigerungen infolge Versagung des Zuschlages (§ 188) findet letztere Bestimmung keine Anwendung.“
  * § 167 Abs 3: „Vor Eintritt der Rechtskraft der Versteigerungsbewilligung und vor rechtskräftiger Entscheidung nach § 146 Abs. 1 darf die Versteigerung nicht vorgenommen werden.“
  * § 167 Abs 4: „Ist zur Zeit der Anberaumung des Versteigerungstermins die Frist zur Anfechtung des die Versteigerungsbedingungen ändernden Beschlusses noch nicht verstrichen oder ein gegen diesen Beschluss angebrachter Rekurs noch anhängig, so hat das Exekutionsgericht bei der Terminsanberaumung darauf entsprechend Rücksicht zu nehmen.“
* **§ 168 EO:**
  * § 168 Satz 1: „Das Versteigerungsedikt muss enthalten:“
  * § 168 Z 1: „die deutliche Bezeichnung der zur Versteigerung gelangenden Liegenschaft unter Angabe der genauen Adresse, der Einlagezahl und der Katastralgemeinde,“
  * § 168 Z 2: „eine kurze Bezeichnung des mitzuversteigernden Zubehörs,“
  * § 168 Z 3: „die Angabe des Wertes der Liegenschaft und des Zubehörs,“
  * § 168 Z 4: „die Grundstücksgröße und bei der Versteigerung von Liegenschaftsanteilen auch die Angabe der Größe des Anteils und, wenn damit Wohnungseigentum verbunden ist, einen Hinweis darauf und auf die Größe der Wohnung und der sonstigen Räumlichkeiten, die ausschließlich genutzt werden können (§ 2 Abs. 1 und 2 WEG 2002),“
  * § 168 Z 5: „zusätzlich können die Benützungsart und sonstige nach Auffassung des Verkehrs wesentliche Umstände aufgenommen werden,“
  * § 168 Z 6: „Zeit und Ort der Versteigerung, die Höhe des Vadiums und des geringsten Gebots,“
  * § 168 Z 7: „die Mitteilung, dass die sich auf die Liegenschaft beziehenden Urkunden, Schätzungsprotokolle usw. bei dem zu benennenden Exekutionsgericht eingesehen werden können, dass Ablichtungen des gesamten Schätzungsgutachtens gegen Kostenersatz erhältlich sind und ob dieses oder ausnahmsweise nur seine Kurzfassung aus der Ediktsdatei zu ersehen ist,“
  * § 168 Z 8: „die Bezeichnung der Dienstbarkeiten, Ausgedinge und anderen nicht zu den Hypotheken gehörenden Lasten, welche der Ersteher ohne Anrechnung auf das Meistbot übernehmen muss,“
  * § 168 Z 8a: „Erklärungen nach § 144 Abs. 2,“
  * § 168 Z 9: „Festlegungen nach § 146 Abs. 1,“
  * § 168 Z 10: „eine Aussage darüber, ob der Verpflichtete bis spätestens vierzehn Tage nach Bekanntgabe des Schätzwertes (§ 144) dem Exekutionsgericht mitgeteilt hat, dass er auf die Steuerbefreiung gemäß § 6 Abs. 1 Z 9 lit. a UStG 1994 verzichtet.“
* **§ 169 EO:**
  * § 169 Satz 1: „In das Versteigerungsedikt sind weiters aufzunehmen:“
  * § 169 Z 1: „die Aufforderung, Rechte an der Liegenschaft, welche die Versteigerung unzulässig machen würden, spätestens im Versteigerungstermin vor Beginn der Versteigerung bei Gericht anzumelden, widrigens sie zum Nachteil eines gutgläubigen Erstehers in Ansehung der Liegenschaft selbst nicht mehr geltend gemacht werden könnten,“
  * § 169 Z 2: „die Aufforderung an Gläubiger, für welche auf der Liegenschaft pfandrechtlich sichergestellte Forderungen haften, mit Ausnahme der Gläubiger mit bedingten Forderungen, bekannt zu geben, ob sie mit der Übernahme der Schuld durch den Ersteher unter gleichzeitiger Befreiung des bisherigen Schuldners einverstanden sind,“
  * § 169 Z 3: „die Aufforderung an die öffentlichen Organe, die zur Vorschreibung und Eintreibung der von der Liegenschaft zu entrichtenden Steuern, Zuschläge und sonstigen öffentlichen Abgaben berufen sind, in Ansehung der bereits pfandrechtlich sichergestellten Steuern, Zuschläge, Gebühren und sonstigen öffentlichen Abgaben sich nach Z 2 über die Art der Berichtigung dieser Ansprüche zu erklären und überdies spätestens im Versteigerungstermin vor Beginn der Versteigerung die bis dahin rückständigen, von der Liegenschaft zu entrichtenden, durch bücherliche Eintragung oder pfandweise Beschreibung noch nicht sichergestellten Steuern, Zuschläge, Gebühren und sonstigen öffentlichen Abgaben samt Zinsen und anderen Nebengebühren anzumelden, widrigens diese letzteren Ansprüche, ohne Rücksicht auf das ihnen sonst zustehende Vorrecht, erst nach voller Befriedigung des betreibenden Gläubigers aus der Verteilungsmasse berichtigt werden würden,“
  * § 169 Z 4: „bei Superädifikaten, die Aufforderung an alle Personen, die dingliche Rechte an dem zu versteigernden Superädifikat in Anspruch nehmen, ihre Rechte und Ansprüche innerhalb einer bestimmten Frist bei Gericht anzumelden, widrigens auf dieselben im Versteigerungsverfahren nur insoweit Rücksicht genommen würde, als sie sich aus den Exekutionsakten ergeben.“
* **§ 170 EO:**
  * § 170 Abs 1: „Das Versteigerungsedikt ist öffentlich bekannt zu machen.“
  * § 170 Abs 2: „Nach öffentlicher Bekanntmachung des Versteigerungstermins ist dessen Abberaumung oder Verlegung wie dieser öffentlich bekannt zu machen.“
  * § 170 Abs 3: „Bei der Bekanntmachung in der Ediktsdatei ist dem Versteigerungsedikt das vom Sachverständigen übermittelte Schätzungsgutachten, wenn es nicht von außergewöhnlichem Umfang ist, sowie dessen Kurzfassung samt Lageplan und bei Gebäuden auch ein Grundriss sowie zumindest ein Bild anzuschließen.“
* **§ 171 EO:**
  * § 171 Satz 1: „Ausfertigungen des Versteigerungsedikts sind dem Verpflichteten, dem betreibenden Gläubiger und allen Personen zuzustellen, für die nach den dem Gericht darüber vorliegenden Urkunden auf der Liegenschaft oder an den auf dieser Liegenschaft haftenden Rechten dingliche Rechte und Lasten bestehen oder Vorkaufsrechte einverleibt sind.“
  * § 171 Satz 2: „Wird ein Miteigentumsanteil, mit dem nicht Wohnungseigentum verbunden ist, versteigert, so ist auch jedem Miteigentümer eine Ausfertigung des Edikts an die im Grundbuch angeführte Adresse zu übersenden.“
* **§ 172 EO:**
  * § 172: „Personen, zugunsten deren vor Aufnahme des Versteigerungsediktes in die Ediktsdatei um Einverleibung dinglicher Rechte und Lasten oder eines Vorkaufsrechtes im Grundbuch angesucht wurde, ist, falls sie von der Versteigerung noch nicht verständigt sind, eine Ausfertigung des Versteigerungsediktes zuzustellen.“
* **§ 173 EO:**
  * § 173: „Bei einem Superädifikat ist eine Ausfertigung des Versteigerungsedikts auch dem Eigentümer der Liegenschaft, auf der sich das Superädifikat befindet, zu übersenden.“
* **§ 174 EO:**
  * § 174 Abs 1 Satz 1: „Für Personen, an die die Zustellung der Ediktsausfertigung voraussichtlich nicht rechtzeitig bewirkt werden kann oder an die die Zustellung fruchtlos versucht wurde, hat das Gericht einen Kurator zu bestellen, dem die Ausfertigung zuzustellen ist.“
  * § 174 Abs 1 Satz 2: „Die Bestellung ist öffentlich bekannt zu machen.“
  * § 174 Abs 2 Satz 1: „Soweit ein Widerstreit der Interessen nicht zu besorgen ist, kann dieselbe Person für mehrere Beteiligte zum Kurator bestellt werden.“
  * § 174 Abs 2 Satz 2: „Das Exekutionsgericht hat den Kurator zu entheben, wenn die Person, für welche er bestellt ist, selbst erscheint oder dem Gericht einen anderen Vertreter namhaft macht oder ihre Interessen eine weitere Vertretung nicht mehr erfordern.“
  * § 174 Abs 3: „Die Daten über die Bestellung eines Kurators nach Abs. 1 sind in der Ediktsdatei zu löschen, sobald der Kurator rechtskräftig seines Amtes enthoben wurde, der Meistbotsverteilungsbeschluss in Rechtskraft erwachsen ist, oder die Kuratel sonst erloschen ist.“
* **§ 175 EO:**
  * § 175 Satz 1: „Das Gericht hat sich spätestens vierzehn Tage vor dem Versteigerungstermin durch Prüfung der Urkunden, welche zum Beweise der Kundmachung und der Zustellung zu dienen haben, die Gewissheit zu verschaffen, dass die in Beziehung auf die Bekanntmachung und Zustellung des Versteigerungsedictes erteilten Anordnungen befolgt wurden.“
  * § 175 Satz 2: „Bei wahrgenommenen Mängeln sind die erforderlichen Berichtigungen, Ergänzungen und Kuratorbestellungen in der Art zu verfügen, dass die Versteigerung in dem für sie bestimmten Termine ungehindert vorgenommen werden kann.“
* **§ 176 EO:**
  * § 176 Abs 1 Satz 1: „Der Verpflichtete hat in der Zeit zwischen der Bekanntmachung und der Vornahme der Versteigerung Bietinteressenten die Besichtigung der Liegenschaft und ihres Zubehörs zu gestatten.“
  * § 176 Abs 1 Satz 2: „Auch Dritte haben die Besichtigung zu dulden.“
  * § 176 Abs 2 Satz 1: „Für die Besichtigung sind vom Gericht auf Antrag des betreibenden Gläubigers oder eines Bietinteressenten unter tunlichster Berücksichtigung der Verhältnisse des Verpflichteten und der Anforderungen des ungestörten Wirtschaftsbetriebes bestimmte Tage und Stunden festzusetzen.“
  * § 176 Abs 2 Satz 2: „Die Besichtigungszeit ist in die Ediktsdatei aufzunehmen.“
  * § 176 Abs 2 Satz 3: „Sie ist dem Verpflichteten und Dritten mitzuteilen; bei Häusern mit mehr als zwei vermieteten Wohnungen kann dies durch Anschlag im Haus geschehen.“
  * § 176 Abs 3 Satz 1: „Verschlossene Haus- und Wohnungstüren dürfen auch dann geöffnet werden, wenn die Liegenschaft von einem Dritten bewohnt wird und die Türen zum Zeitpunkt der Besichtigung, der dem Dritten bekannt gegebenen wurde, verschlossen sind.“
  * § 176 Abs 3 Satz 2: „§ 26 und § 26a Abs. 2 und 3 sind sinngemäß anzuwenden.“
* **Zitierte Normen:**
  * § 26 Abs 1 Satz 3 EO (`NOR40233541`): „Wenn jedoch weder der Verpflichtete noch eine zu seiner Familie gehörende oder von ihm zur Obsorge bestellte volljährige Person anwesend ist, sind den vorerwähnten Exekutionshandlungen zwei vertrauenswürdige, volljährige Personen als Zeugen beizuziehen.“
  * § 26a Abs 2 Satz 1 EO (`NOR40096247`): „Das Vollstreckungsorgan hat den betreibenden Gläubiger zum Erlag eines Kostenvorschusses aufzufordern.“
  * § 71 Abs 1 EO (`NOR40233589`): „Die öffentliche Bekanntmachung erfolgt durch Aufnahme in die Ediktsdatei.“
  * § 71a Abs 2 EO (`NOR40233590`): „Soweit nichts anderes bestimmt ist, sind die Bestellungen von Kuratoren zu löschen, sobald der Kurator rechtskräftig seines Amtes enthoben wurde oder die Kuratel sonst erloschen ist.“
  * § 141 Abs 3a Satz 1 EO (`NOR40234065`): „Verschlossene Haus- und Wohnungstüren dürfen auch dann geöffnet werden, wenn die Liegenschaft von einem Dritten bewohnt wird und die Türen zum Zeitpunkt der Schätzung, der dem Dritten bekannt gegebenen wurde, verschlossen sind.“
  * § 141 Abs 4 Satz 1 EO (`NOR40234065`): „Der Sachverständige hat in das Gutachten auch einen Lageplan und bei Gebäuden auch einen Grundriss sowie zumindest ein Bild aufzunehmen.“
  * § 144 Abs 1 Satz 2 EO (`NOR40096451`): „Sie sind gleichzeitig aufzufordern, ihre Einwendungen binnen einer festzusetzenden Frist geltend zu machen.“
  * § 238 EO (`NOR40233749`): „Soweit das Gesetz nichts anderes bestimmt, sind die Bestimmungen über die Zwangsversteigerung von Liegenschaften auch auf einzelne Liegenschaftsanteile, Superädifikate und Baurechte anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 167 (1 Treffer, gelesen), § 168 (0 Treffer; das heißt nur, dass unter dieser Abfrage nichts verzeichnet ist), § 169 (3 Treffer, alle gelesen), § 170 (35 Treffer; nur die ersten zehn gelesen, die übrigen 25 nicht gelesen), § 171 (15 Treffer; nur die ersten zehn gelesen, die übrigen fünf nicht gelesen), § 172 (8 Treffer, alle gelesen), § 173 (3 Treffer, alle gelesen), § 174 (1 Treffer, gelesen), § 175 und § 176 (je 0 Treffer; ebenso). VwGH und VfGH: nicht abgefragt. Die Abfrage nach Paragraphen trifft Rechtssätze zu früheren Fassungen mit anderer Gliederung: Die Fassungen vom 31. Dezember 1999 (oben, gelesen) regelten in § 167 die vorläufige Feststellung des Lastenstands, in § 169 den Termin, in § 170 den Inhalt des Edikts, in §§ 171 und 172 Erklärungen, Anmeldungen und Aufforderungen und in § 173 die Zustellung. Die Zuordnung zur geltenden Gliederung beruht auf dem Wortlautvergleich und ist je Rechtssatz genannt. Rechtssätze im Wortlaut:
* § 167, OGH **RS0002925** (`ECLI:AT:OGH0002:1960:RS0002925`, 3Ob378/60; 1960-10-31): »Wenn das Rekursgericht die Entscheidung des Erstgerichtes, durch welche der Antrag auf vorläufige Feststellung des Lastenstandes abgewiesen wurde, dahin abändert, daß es sie bewilligt und dem Erstgericht die Anordnung einer Tagsatzung über den Antrag aufträgt, ist dagegen ein weiteres Rechtmittel nicht zulässig.« Einordnung: Betrifft die vorläufige Feststellung des Lastenstands nach § 167 in der Fassung vom 31. Dezember 1999 (`NOR12021090`, gelesen); der geltende § 167 regelt sie nicht. Nicht einschlägig, nicht modelliert.
* § 169, OGH **RS0002927** (`ECLI:AT:OGH0002:1982:RS0002927`, 6Ob596/82; 1982-09-22): »Der Kauf einer unmittelbar vor der gerichtlichen Versteigerung stehenden Liegenschaft ist nicht sittenwidrig.« Einordnung: Sittenwidrigkeit eines Kaufs vor der Versteigerung; Vertragsrecht, nicht einschlägig, nicht modelliert.
* § 169, OGH **RS0002929** (`ECLI:AT:OGH0002:1936:RS0002929`, 1Ob252/36; 1936-03-24): »Die Verletzung der zwingenden Vorschrift des § 169 Abs 2 EO kann mit Rekurs angefochten werden.« Einordnung: § 169 Abs 2 in der Fassung vom 31. Dezember 1999 (`NOR12021092`, gelesen) ist wortgleich mit dem geltenden § 167 Abs 2 (Wortlautvergleich); danach ist eine Verletzung des § 167 Abs 2 mit Rekurs anfechtbar (**Folgerung**). Das Rechtsmittel ist nicht modelliert; die Vorgaben rechnen `rahmen167` und `dreiMonate167`.
* § 169, OGH **RS0002931** (`ECLI:AT:OGH0002:1928:RS0002931`, 1Ob527/28; 1928-06-06): »Das Edikt muß einen Monat vor dem Versteigerungstermin in der Zeitung eingeschaltet sein.« Einordnung: Entscheidung von 1928 zur damaligen Einschaltung in Zeitungen; heute wird das Edikt durch Aufnahme in die Ediktsdatei bekannt gemacht (§ 170 Abs 1 mit § 71 Abs 1, `bekanntmachung170`). Überholt, nicht als Sicht geführt.
* § 170, OGH **RS0002942** (`ECLI:AT:OGH0002:1979:RS0002942`, 1Ob757/78; 1Ob771/82; 9Ob288/99i; 6Ob158/99z; 7Ob37/08d; 10Ob8/23h; 5Ob52/24v; 2025-04-02): »Der unredliche Ersteher hat nach anerkannten Rechtsgrundsätzen, auch wenn er sich auf den Grundbuchsstand zu berufen vermag, keinen Anspruch auf Schutz. Da aber im Zweifel die Vermutung für die Redlichkeit des Besitzes streitet, enthebt dies den Erwerber des Nachweises seines guten Glaubens und bürdet die Beweislast diesbezüglich demjenigen auf, der aus der Unredlichkeit Rechte für sich ableiten will.« Einordnung: Redlichkeit des Erstehers und Beweislast. § 170 in der Fassung vom 31. Dezember 1999 (`NOR12021093`, gelesen) regelte den Inhalt des Edikts; der gute Glaube ist heute Voraussetzung der Präklusion nach § 169 Z 1 (**Folgerung**). `praeklusionNach169` liest ihn als Wertung; Vermutung und Beweislast sind nicht modelliert.
* § 170, OGH **RS0002863** (`ECLI:AT:OGH0002:1979:RS0002863`, 1Ob757/78; 1Ob771/82; 5Ob683/83; 1Ob679/86; 3Ob131/87 (3Ob132/87, 3Ob133/87); 8Ob2114/96g; 3Ob30/00h; 2Ob72/00b; 8Ob271/00m; 8Ob248/01f; 5Ob303/02y; 3Ob178/03b; 8ObS6/05y; 5Ob230/06v; 3Ob183/07v; 3Ob14/08t; 2Ob142/07g; 3Ob25/09m; 5Ob95/09w; 3Ob50/09p; 3Ob177/11t; 1Ob253/11d; 3Ob188/12m; 1Ob244/14k; 1Ob261/15m; 3Ob89/20i; 4Ob69/21g; 2021-07-27): »Durch den rechtsbegründenden gerichtlichen Akt des Zuschlages wird im Zwangsversteigerungsverfahren das Eigentum der in Exekution gezogenen Liegenschaft an den Ersteher übertragen. Als ursprüngliche Erwerbsart überträgt der Zuschlag Eigentum selbst dann, wenn der Verpflichtete nicht Eigentümer war, sofern der Ersteher nur gutgläubig war.« Einordnung: Eigentumserwerb durch den Zuschlag; betrifft den Zuschlag, nicht den Inhalt des Edikts. Nicht modelliert.
* § 170, OGH **RS0002739** (`ECLI:AT:OGH0002:1987:RS0002739`, 1Ob679/86; 3Ob89/87; 2Ob72/00b; 3Ob183/07v; 3Ob25/09m; 3Ob114/10a; 3Ob177/11t; 9Ob7/12p; 3Ob89/20i; 2020-09-23): »Für den Umfang des Eigentumserwerbes durch Zuschlag ist in erster Linie der Inhalt der Versteigerungsbedingungen und des Versteigerungsediktes maßgebend. Sind die Grenzen nicht beschrieben und weichen außerhalb des Geltungsbereiches des Vermessungsgesetz die natürlichen Grenzen von den Mappengrenzen ab, erwirbt der Ersteher Eigentum in dem Umfang, in dem der Verpflichtete das Grundstück besaß oder zu besitzen berechtigt war.« Einordnung: Umfang des Erwerbs nach Versteigerungsbedingungen und Edikt; mittelbar zur Bezeichnung nach § 168 Z 1 (**Folgerung**). Der Umfang des Erwerbs ist nicht modelliert.
* § 170, OGH **RS0002893** (`ECLI:AT:OGH0002:1984:RS0002893`, 5Ob683/83; 2Ob527/86; 3Ob139/90 (3Ob1104/90); 8Ob547/93; 1Ob221/99b; 7Ob125/00h; 5Ob191/03d; 5Ob209/10m; 5Ob48/19y; 2019-06-13): »Der Umfang der vom Ersteher zu übernehmenden persönlichen Dienstbarkeiten wird ausschließlich durch die Versteigerungsbedingungen bestimmt. Auf die Kenntnis des Erstehers vom Bestehen eines bloß obligatorischen Rechtes kann es dann nicht ankommen, wenn die Versteigerungsbedingungen dazu schweigen und die Last auch im Schätzwert keinen Niederschlag gefunden hat.« Einordnung: Übernahme persönlicher Dienstbarkeiten nach den Versteigerungsbedingungen; mittelbar zu § 168 Z 8 (**Folgerung**). Nicht modelliert.
* § 170, OGH **RS0001082** (`ECLI:AT:OGH0002:1977:RS0001082`, 6Ob718/76; 1Ob757/78; 1Ob771/82; 1Ob261/15m; 2016-06-21): »Die Ansicht, dass eine Entwährungsklage nach Versteigerung der Sache nicht mehr auf die Sache selbst, sondern nur noch auf den Erlös gerichtet werden könne, trifft nur für den Fall zu, dass der Ersteher bei der Versteigerung gutgläubig war. Die Anmeldung beseitigt den guten Glauben des Erstehers nur dann, wenn sie so gefasst und belegt ist, daß daraus das Recht des Anmeldenden genügend dargetan ist. Der schon vor der Versteigerung nicht gutgläubig gewesene Ersteher bleibt trotz Unterlassung der Anmeldung weiterhin bösgläubig und kann sich auf die Unterlassung der Anmeldung nicht berufen. Reichsgericht vom 26.10.1939, VIII 605; DREvBl 1940/32« Einordnung: Wirkung der Anmeldung auf den guten Glauben; zu § 169 Z 1 (**Folgerung**). `praeklusionNach169` liest die Anmeldung als Tatsache; was sie enthalten muss, ist nicht modelliert.
* § 170, OGH **RS0002949** (`ECLI:AT:OGH0002:1977:RS0002949`, 1Ob612/77 (1Ob613/77); 5Ob581/78; 3Ob601/79; 1Ob699/80; 6Ob612/82; 7Ob523/83; 12Os1/85; 3Ob1539/91; 8Ob547/93; 8Ob2170/96t; 1Ob221/99b; 7Ob125/00h; 8Ob16/00m; 3Ob15/04h; 6Ob95/04w; 1Ob253/11d; 2012-03-01): »Beim Erwerb einer Liegenschaft im Wege der Zwangsversteigerung bleiben nicht verbücherte Dienstbarkeiten gegenüber dem Ersteher wirkungslos, wenn sie nicht bis zur Versteigerung gegen den Verpflichteten mit der Klage zur Geltendmachung der Dienstbarkeit durchgesetzt und exekutiv oder durch eine freiwillig ausgestellte Erklärung des Verpflichteten verbüchert wurden. Nur auf diese Weise kann sich der Berechtigte die im § 150 EO vorgesehenen Rechte erhalten. Der Ersteher übernimmt nicht das belastete Eigentum des Verpflichteten, sondern nur die ihm in den Versteigerungsbedingungen auferlegten Lasten.« Einordnung: Nicht verbücherte Dienstbarkeiten gegenüber dem Ersteher (§ 150); betrifft die Versteigerungsbedingungen. Nicht modelliert.
* § 170, OGH **RS0002757** (`ECLI:AT:OGH0002:1955:RS0002757`, 1Ob587/55; 3Ob153/62; 3Ob41/83; 3Ob35/86; 3Ob63/06w; 3Ob177/11t; 2011-10-12): »Die Ausscheidung einer Sache mangels Zubehöreigenschaft ist spätestens bis zur Rechtskraft des Versteigerungsediktes möglich, weil von da an der Schätzwert der Liegenschaft endgültig festgestellt ist und jene Personen, die mit ihren Forderungen auf das Meistbot gewiesen sind, das Recht erlangen, daß der Befriedigungsfonds nicht geschmälert wird.« Einordnung: Ausscheidung von Zubehör bis zur Rechtskraft des Edikts; mittelbar zu § 168 Z 2 und 3 (**Folgerung**). Nicht modelliert.
* § 170, OGH **RS0118675** (`ECLI:AT:OGH0002:2004:RS0118675`, 3Ob208/03i; 3Ob291/05y; 3Ob85/07g; 3Ob102/09k; 3Ob114/10a; 3Ob177/11t; 2011-10-12): »Wenn auch das Versteigerungsedikt an sich als bloß öffentliche Bekanntmachung von Umständen, die sich aus anderen Grundlagen ergeben, nicht anfechtbar ist, sind in ihm aber auch Teile enthalten, in denen das Exekutionsgericht erstmals etwas festlegt und die daher zwar nicht die Form, aber den Inhalt eines Beschlusses haben. Gegen diese als Beschluss zu wertenden Teile des Versteigerungsedikts ist gemäß § 65 Abs 1 EO der Rekurs zulässig.« Einordnung: Rekurs gegen Teile des Edikts, die erstmals etwas festlegen (§ 65 Abs 1); das Rechtsmittel ist nicht modelliert.
* § 170, OGH **RS0002856** (`ECLI:AT:OGH0002:1951:RS0002856`, 2Ob302/51; 1Ob74/64; 6Ob79/70; 4Ob527/73; 3Ob612/78; 5Ob626/78; 3Ob41/83; 6Ob886/82 (6Ob887/82); 3Ob85/83; 7Ob667/84; 5Ob599/84; 6Ob556/86; 1Ob643/87; 3Ob131/87 (3Ob132/87, 3Ob133/87); 7Ob529/89; 8Ob8/93; 1Ob187/98a; 9Ob288/99i; 7Ob37/08d; 3Ob25/09m; 3Ob102/09k; 2009-06-23): »Der gutgläubige Ersteher erwirbt bei der Zwangsversteigerung alles, was im Schätzungsprotokoll, in den Versteigerungsbedingungen und im Versteigerungsedikt als Zubehör angeführt ist, mögen auch einzelne Sachen einem Dritten gehören.« Einordnung: Erwerb des im Edikt angeführten Zubehörs durch den gutgläubigen Ersteher; mittelbar zu § 168 Z 2 (**Folgerung**). Nicht modelliert.
* § 170, OGH **RS0002903** (`ECLI:AT:OGH0002:1956:RS0002903`, 1Ob433/56; 3Ob61/77; 3Ob60/77; 3Ob18/88; 3Ob85/07g; 2007-08-16): »Werden Versteigerungsbedingungen, die eine abweichende Regelung enthalten, ohne Anordnung einer Tagsatzung der Beteiligten gerichtlich genehmigt und erwächst die Genehmigung in Rechtskraft, so sind die Versteigerungsbedingungen (trotz Verstoßes gemäß § 162 EO) für das weitere Verfahren verbindlich und unanfechtbar.« Einordnung: Verbindlichkeit genehmigter Versteigerungsbedingungen (§ 162 in früherer Fassung); nicht einschlägig, nicht modelliert.
* § 171, OGH **RS0102778** (`ECLI:AT:OGH0002:1996:RS0102778`, 3Ob34/94; 5Ob292/98x; 5Ob256/99d; 3Ob54/99h; 8Ob271/00m; 5Ob101/02t; 7Ob6/06t; 3Ob285/05s; 2006-03-08): »Die Begründung von Höchstbetragshypotheken ist über die im § 14 Abs 2 GBG genannten Fälle hinaus für alle künftigen Forderungen zulässig, wenn außer der Person des Berechtigten und des Schuldners auch der genau umrissene Rechtsgrund, aus dem die Forderung entstehen könnte, feststeht. Die Sicherung von Pachtzinsforderungen aus einem bestimmten Pachtverhältnis durch eine Höchstbetragshypothek ist daher zulässig und wirksam. Diese Grundsätze gelten auch für die einschlägigen Bestimmungen der Exekutionsordnung etwa die §§ 171 Abs 3, 211 Abs 1 und 224 EO.« Einordnung: Betrifft § 171 Abs 3 in der Fassung vom 31. Dezember 1999 (`NOR12021094`, gelesen: Anmeldung beim Höchstbetragspfand); der geltende § 171 regelt die Zustellung des Edikts. Nicht einschlägig, nicht modelliert.
* § 171, OGH **RS0002981** (`ECLI:AT:OGH0002:1954:RS0002981`, 3Ob802/53; 5Ob84/63; 1Ob298/03k; 2004-11-23): »Der Gläubiger einer pfandrechtlich sichergestellten effektiven Auslandsschuld, die vom Ersteher der Hypothekarliegenschaft in Anrechnung auf das Meistbot übernommen wurde, ist nicht gehalten, Befriedigung ausschließlich aus der Liegenschaft zu suchen, da der Ersteher Personalschuldner des Gläubigers wurde.« Einordnung: Übernahme einer Auslandsschuld durch den Ersteher; Verteilung, nicht einschlägig, nicht modelliert.
* § 171, OGH **RS0118135** (`ECLI:AT:OGH0002:2003:RS0118135`, 3Ob210/03h; 2003-09-26): »Die Untätigkeit eines Gläubigers, der seine hypothekarisch gesicherte Forderung weder angemeldet noch Barzahlung verlangt habe, kann eine Barzahlung aus der Verteilungsmasse nicht bewirken. Ein Barzahlungsantrag erst im Rekurs und im Revisionsrekurs im Rechtsmittelverfahren über den erstgerichtlichen Meistbotsverteilungsbeschluss schließt die Berücksichtigung einer solchen Forderung jedoch nicht gänzlich aus, ist doch darin als Minus auch das Begehren auf Berichtigung der Forderung durch Übernahme der Kapitalsschuld durch den Ersteher enthalten (so bereits 3Ob79/02t). Diese Regelung bezieht sich nicht nur auf rechtsgeschäftlich, sondern auch auf exekutiv begründete Hypotheken.« Einordnung: Barzahlung aus der Verteilungsmasse; betrifft § 171 Abs 2 in der Fassung vom 31. Dezember 1999 (`NOR12021094`). Nicht einschlägig, nicht modelliert.
* § 171, OGH **RS0008669** (`ECLI:AT:OGH0002:1993:RS0008669`, 3Ob50/93; 1993-03-31): »Ein Zustellungsmangel ist auch dann saniert und damit die Legitimation zur Erhebung eines Rekurses gegen den Zuschlag weggefallen, wenn der nicht verständigte Hypothekargläubiger einen mündlich bevollmächtigten Vertreter zur Versteigerungstagsatzung entsendet, dieser dort auch anwesend ist, sich aber nicht als Vertreter deklariert, wenn seine Zulassung nach § 38 ZPO zu erwarten gewesen wäre.« Einordnung: Heilung eines Zustellungsmangels beim Edikt; zur Zustellung, heute § 171 Satz 1 (**Folgerung** aus dem Inhalt). Die Heilung ist nicht modelliert.
* § 171, OGH **RS0002992** (`ECLI:AT:OGH0002:1988:RS0002992`, 3Ob172/88; 1988-12-14): »Die Anmeldung nach § 171 Abs 3 EO ersetzt die Antragstellung nach § 222 Abs 3 EO nicht.« Einordnung: Betrifft § 171 Abs 3 in der Fassung vom 31. Dezember 1999 (`NOR12021094`); nicht einschlägig, nicht modelliert.
* § 171, OGH **RS0002988** (`ECLI:AT:OGH0002:1987:RS0002988`, 3Ob94/87; 1987-04-29): »Trotz Unterlassung einer Barzahlungserklärung iSd § 171 Abs 2 EO ist die Ladung des Hypothekargläubigers nicht entbehrlich; wenn nur eine Liegenschaftshälfte versteigert wird, das Pfandrecht aber auf der gesamten Liegenschaft einverleibt ist, und deshalb wie ein Simultanpfandrecht zu behandeln ist. Gemäß § 238 EO kann nämlich der Hypothekargläubiger in sinngemäßer Anwendung der Bestimmung des § 222 Abs 3 und 4 EO einen Antrag auf volle Befriedigung aus der Liegenschaftshälfte stellen.« Einordnung: Betrifft die Barzahlungserklärung nach § 171 Abs 2 in der Fassung vom 31. Dezember 1999 (`NOR12021094`); nicht einschlägig, nicht modelliert.
* § 171, OGH **RS0002954** (`ECLI:AT:OGH0002:1987:RS0002954`, 1Ob679/86; 1987-01-14): »Die Präklusionswirkung nach § 170 Z 5 EO tritt nur dann ein, wenn das Edikt ordnungsgemäß kundgemacht wurde.« Einordnung: § 170 Z 5 in der Fassung vom 31. Dezember 1999 (`NOR12021093`, gelesen) ist bis auf die Schreibweise (‚Versteigerungstermine‘, ‚Nachteile‘) wortgleich mit dem geltenden § 169 Z 1 (Wortlautvergleich; die Fortgeltung ist darauf gestützt). Über den Wortlaut hinaus: Präklusion nur bei ordnungsgemäßer Kundmachung (siehe Spannungen, `praeklusionNach169`).
* § 171, OGH **RS0002977** (`ECLI:AT:OGH0002:1985:RS0002977`, 3Ob65/85; 1985-06-12): »Zu den Personen, denen wegen des Eingriffs in ihre Rechte das Versteigerungsedikt zuzustellen ist, zählen neben den Parteien und den Personen, für die Vorkaufsrechte einverleibt sind, nur die bücherlich Berechtigten. Ferner auch noch Personen, für die dingliche Rechte bloß vorgemerkt sind (Heller-Berger-Stix 1312).« Einordnung: Kreis der Empfänger des Edikts nach § 171 Abs 1 Satz 1 in der Fassung vom 31. Dezember 1999 (`NOR12021094`, gelesen), der bis auf ‚Ausweisen‘ statt ‚Urkunden‘ wortgleich mit dem geltenden § 171 Satz 1 ist (Wortlautvergleich; die Fortgeltung ist darauf gestützt). Auch vorgemerkte Berechtigte (siehe Spannungen, `zustellungNach171`); ‚nur die bücherlich Berechtigten‘ bestätigt den Wortlaut.
* § 171, OGH **RS0002212** (`ECLI:AT:OGH0002:1985:RS0002212`, 3Ob65/85; 1985-06-12): »Der Eigentümer von Liegenschaften, auf denen zu Gunsten des jeweiligen Eigentümers der zu versteigernden Liegenschaft Grunddienstbarkeiten einverleibt sind, zählen nicht zum Kreis der nach den §§ 171 bis 173 EO vom Versteigerungstermin durch Zustellung eines Ediktes zu verständigenden Personen und ist daher auch nicht Partei (Beteiligter) des Exekutionsverfahrens.« Einordnung: Der Eigentümer einer zugunsten der versteigerten Liegenschaft dienenden Liegenschaft gehört nicht zu den Empfängern. Der Wortlaut nennt ihn nicht (`Empfaenger171.sonstiger`, ‚nicht geregelt‘); der Rechtssatz bestätigt das, ohne eigene Sicht.
* § 171, OGH **RS0002824** (`ECLI:AT:OGH0002:1975:RS0002824`, 3Ob155/75 (3Ob165/75); 1975-07-08): »Über die Feststellung des Schätzwertes kann es nur eine einheitliche Entscheidung geben.« Einordnung: Einheitliche Entscheidung über den Schätzwert (§ 144); nicht einschlägig, nicht modelliert.
* § 172, OGH **RS0003016** (`ECLI:AT:OGH0002:1986:RS0003016`, 3Ob16/86; 7Ob275/99p; 1999-11-10): »Unter den Oberbegriff der öffentlichen Abgaben fallen Steuern, Beiträge und Gebühren, wobei aber die österreichische Rechtsordnung keine Legaldefinition dieser Begriffe enthält und auch die Terminilogie des Gesetzgebers nicht immer dem Begriffsverständnis der Finazwissenschaft oder der Verwaltungsrechtswissenschaft entspricht. Als Gebühren werden dabei Abgaben verstanden, die Abgabenpflichtige als öffentlich-rechtliches Entgelt für eine besondere vom Bürger unmittelbar in Anspruch genommenen Leistung einer Gebietskörperschaft zu entrichten haben.« Einordnung: Begriff der öffentlichen Abgaben; zu § 169 Z 3 (§ 172 in der Fassung vom 31. Dezember 1999, `NOR12021095`, gelesen; **Folgerung**). Quelle, nicht modelliert.
* § 172, OGH **RS0003010** (`ECLI:AT:OGH0002:1936:RS0003010`, 1Ob342/36; 2Ob173/33; 3Ob90/72; 3Ob81/98b; 1998-10-21): »Der Umstand, daß zum Versteigerungstermin nur der Gesamtbetrag an rückständigen, pfandrechtlich nicht sichergestellten Steuern angemeldet wurde, ohne daß ausgewiesen worden wäre, wieviel von diesem Gesamtbetrage auf die einzelnen Liegenschaften entfalle, berechtigt nicht, die Anmeldung, weil der Vorschrift des § 172 Abs 2 EO widersprechend, als nicht erfolgt anzusehen. Es genügt, daß die Spezifizierung der auf die mehreren versteigerten Liegenschaften entfallenden Rückstände an öffentlichen Abgaben bei der Verteilungstagsatzung vorgenommen wird.« Einordnung: Anmeldung rückständiger Abgaben als Gesamtbetrag genügt; § 172 Abs 2 in der Fassung vom 31. Dezember 1999 (`NOR12021095`) entspricht dem geltenden § 169 Z 3 (Wortlautvergleich). `nachrangNach169` liest die Anmeldung als Tatsache (**Folgerung**: auch als Gesamtbetrag).
* § 172, OGH **RS0003006** (`ECLI:AT:OGH0002:1985:RS0003006`, 3Ob96/85; 1985-11-13): »Aus der Bestimmung des § 14 Abs 8 nöBauO 1976, wonach die Höhe des Aufschließungsbeitrages dem Grundbuchsgericht bekanntzugeben ist, welches diese Beiträge ersichtlich zu machen hat, sowie der Bestimmung des § 119 nöBauO 1976, wonach der Verpflichtung gemäß § 14 dingliche Wirkung zukommt und diese auch vom Rechtsnachfolger im Grundeigentum zu erfüllen ist, ergibt sich, daß es sich bei dieser Abgabe um eine "von der Liegenschaft" zu entrichtende Abgabe iSd §§ 172 Abs 1 Z 1, 216 Abs 1 Z 2 EO handelt.« Einordnung: Abgabe ‚von der Liegenschaft‘ nach Landesrecht; zu § 169 Z 3 (§ 172 Abs 1 Z 1 in der Fassung vom 31. Dezember 1999, `NOR12021095`; **Folgerung**). Nicht modelliert.
* § 172, OGH **RS0002212** (`ECLI:AT:OGH0002:1985:RS0002212`, 3Ob65/85; 1985-06-12): »Der Eigentümer von Liegenschaften, auf denen zu Gunsten des jeweiligen Eigentümers der zu versteigernden Liegenschaft Grunddienstbarkeiten einverleibt sind, zählen nicht zum Kreis der nach den §§ 171 bis 173 EO vom Versteigerungstermin durch Zustellung eines Ediktes zu verständigenden Personen und ist daher auch nicht Partei (Beteiligter) des Exekutionsverfahrens.« Einordnung: Der Eigentümer einer zugunsten der versteigerten Liegenschaft dienenden Liegenschaft gehört nicht zu den Empfängern. Der Wortlaut nennt ihn nicht (`Empfaenger171.sonstiger`, ‚nicht geregelt‘); der Rechtssatz bestätigt das, ohne eigene Sicht.
* § 172, OGH **RS0002999** (`ECLI:AT:OGH0002:1982:RS0002999`, 3Ob17/82; 1982-03-31): »Ist dem Gläubiger die Exekution durch Beitritt bewilligt und meldet er seine Ansprüche zum Versteigerungstermin nicht an, führt dies nicht zum Verlust des behaupteten Vorranges im Sinne des § 172 Abs 2 EO, weil der Beitritt zum Zwangsversteigerungsverfahren die im § 172 Abs 2 EO erwähnte pfandrechtliche Sicherstellung ersetzt, sodaß das Exekutionsgericht gemäß § 214 Abs 1 EO von Amts wegen auf den Inhalt des Beitrittsaktes Bedacht zu nehmen hat ( so schon JBl 1934,282).« Einordnung: § 172 Abs 2 in der Fassung vom 31. Dezember 1999 (`NOR12021095`, gelesen) enthält die ‚durch bücherliche Eintragung oder pfandweise Beschreibung noch nicht sichergestellten‘ Abgaben und die Säumnisfolge wortgleich mit dem geltenden § 169 Z 3 (Wortlautvergleich; die Fortgeltung ist darauf gestützt). Über den Wortlaut hinaus: Der Beitritt ersetzt die Sicherstellung (siehe Spannungen, `nachrangNach169`).
* § 172, OGH **RS0002995** (`ECLI:AT:OGH0002:1931:RS0002995`, 1Ob322/31; 3Ob90/72; 1972-08-31): »Bei der Anmeldung der pfandrechtlich nicht sichergestellten, ein Vorzugspfandrecht genießenden Steuer- und Gebührenforderungen muß das Vorzugspfandrecht nicht ausdrücklich in Anspruch genommen werden.« Einordnung: Anmeldung des Vorzugspfandrechts; zu § 169 Z 3 (frühere Fassung `NOR12021095`, **Folgerung**). `nachrangNach169` liest die Anmeldung als Tatsache; ihr Inhalt ist nicht modelliert.
* § 172, OGH **RS0003003** (`ECLI:AT:OGH0002:1938:RS0003003`, 3Ob37/38; 1938-02-15): »Die in dieser Gesetzesstelle angedrohten Säumnisfolgen treten nur ein, wenn das Versteigerungsedikt mit der Aufforderung den anmeldungspflichtigen Behörden rechtzeitig zugestellt wurde.« Einordnung: ‚Diese Gesetzesstelle‘ ist § 172 Abs 2 in der Fassung vom 31. Dezember 1999 (`NOR12021095`, gelesen). Die Säumnisfolge dort ist wortgleich mit dem geltenden § 169 Z 3, aber die Aufforderung erging nach § 172 Abs 1 Z 1 und Abs 2 dieser Fassung ‚bei Zustellung des Versteigerungsedictes‘ an die Abgabenbehörden; diese Zustellung nennt der geltende Text nicht mehr (§ 171, `NOR40009539`). Der Wortlautvergleich trägt die Fortgeltung daher nicht: keine Sicht, sondern die Lesart `Lesart169z3.nurBeiZustellung` ohne Voreinstellung (siehe Wortlautfragen, `nachrangNach169`).
* § 172, OGH **RS0003008** (`ECLI:AT:OGH0002:1925:RS0003008`, 3Ob978/25; 1925-12-29): »Ein in der Einlaufstelle des Grundbuchsgerichtes, das zugleich Exekutionsgericht ist, am Versteigerungstage vor Beginn der Versteigerung einlangendes Gesuch um Einverleibung des Pfandrechtes für eine ärarische Gebührenforderung ist keine rechtzeitige Anmeldung.« Einordnung: Ein Grundbuchsgesuch ist keine Anmeldung; zu § 169 Z 3 (frühere Fassung `NOR12021095`, **Folgerung**). Bestimmt, was der Aufrufer als Anmeldung eingibt; nicht eigens modelliert.
* § 173, OGH **RS0002212** (`ECLI:AT:OGH0002:1985:RS0002212`, 3Ob65/85; 1985-06-12): »Der Eigentümer von Liegenschaften, auf denen zu Gunsten des jeweiligen Eigentümers der zu versteigernden Liegenschaft Grunddienstbarkeiten einverleibt sind, zählen nicht zum Kreis der nach den §§ 171 bis 173 EO vom Versteigerungstermin durch Zustellung eines Ediktes zu verständigenden Personen und ist daher auch nicht Partei (Beteiligter) des Exekutionsverfahrens.« Einordnung: Der Eigentümer einer zugunsten der versteigerten Liegenschaft dienenden Liegenschaft gehört nicht zu den Empfängern. Der Wortlaut nennt ihn nicht (`Empfaenger171.sonstiger`, ‚nicht geregelt‘); der Rechtssatz bestätigt das, ohne eigene Sicht.
* § 173, OGH **RS0003024** (`ECLI:AT:OGH0002:1962:RS0003024`, 3Ob93/62; 1962-07-03): »Die nach der Erlassung des Versteigerungsediktes beigetretenen Gläubiger sind vom Versteigerungstermin nicht mehr zu verständigen.« Einordnung: Zur Zustellung des Edikts an den ‚betreibenden Gläubiger‘ nach § 171 Abs 1 Satz 1 in der Fassung vom 31. Dezember 1999 (`NOR12021094`, gelesen); dieser ist bis auf ‚Ausweisen‘ statt ‚Urkunden‘ wortgleich mit dem geltenden § 171 Satz 1, die Fortgeltung ist auf diesen Wortlautvergleich gestützt (einzige Entscheidung, 1962). Über den Wortlaut hinaus: nach dem Edikt beigetretene Gläubiger nicht mehr zu verständigen (siehe Spannungen, `zustellungNach171`).
* § 173, OGH **RS0003022** (`ECLI:AT:OGH0002:1928:RS0003022`, 4Ob246/28; 1928-09-20): »Die im § 173 Abs 2 EO erwähnten Personen sind mit Zustellung zu verständigen; auf eine allfällige sonst erlangte Kenntnis vom Versteigerungstermin kommt es nicht an.« Einordnung: § 173 Abs 2 in der Fassung vom 31. Dezember 1999 (`NOR12021096`, gelesen) ist der geltende § 172; ‚falls sie von der Versteigerung noch nicht verständigt sind‘ ist wortgleich, nur der Stichtag ist heute die Aufnahme in die Ediktsdatei statt der Anmerkung im Grundbuch (Wortlautvergleich; die Fortgeltung ist darauf gestützt). ‚Verständigt‘ heißt durch Zustellung (siehe Spannungen, `zustellungNach172`).
* § 174, OGH **RS0003026** (`ECLI:AT:OGH0002:1924:RS0003026`, 2Ob393/24; 1924-05-27): »Die Anmerkung von Rangordnungen für aufzunehmende Darlehen gibt im Zwangsversteigerungsverfahren keinen Grund zur Bestellung eines Kurators für die unbekannten künftigen Gläubiger.« Einordnung: § 174 in der Fassung vom 31. Dezember 1999 (`NOR12021097`, gelesen) ist im Kern gleich (Wortlautvergleich). Ein Kurator nur für Personen, denen das Edikt zuzustellen ist; unbekannte künftige Gläubiger sind keine solchen (**Folgerung**, bestätigt `kurator174`, kein eigener Satz).

## Spannungen

### Die Präklusion nach § 169 Z 1 tritt nur bei ordnungsgemäßer Kundmachung ein
**Art:** Einschränkung

**Wortlaut:** § 169 Z 1 EO: „die Aufforderung, Rechte an der Liegenschaft, welche die Versteigerung unzulässig machen würden, spätestens im Versteigerungstermin vor Beginn der Versteigerung bei Gericht anzumelden, widrigens sie zum Nachteil eines gutgläubigen Erstehers in Ansehung der Liegenschaft selbst nicht mehr geltend gemacht werden könnten,“ (`NOR40233721`)

**Rechtsprechung:** OGH RS0002954, 1 Ob 679/86, 14. 1. 1987 (zu § 170 Z 5 der Fassung vom 31. Dezember 1999, `NOR12021093`, wortgleich): »Die Präklusionswirkung nach § 170 Z 5 EO tritt nur dann ein, wenn das Edikt ordnungsgemäß kundgemacht wurde.«

**Modell:** `praeklusionNach169` rechnet beide Sichten: Nach dem Wortlaut genügt die Aufforderung im Edikt, nach der Rechtsprechung ist ohne ordnungsgemäße Kundmachung die Präklusion `ausgeschlossen`. `praeklusion169_sichten` zeigt den Unterschied (`praeklusion169`: `offen`).

### Der Beitritt ersetzt die pfandrechtliche Sicherstellung nach § 169 Z 3
**Art:** Einschränkung

**Wortlaut:** § 169 Z 3 EO: „die Aufforderung an die öffentlichen Organe, die zur Vorschreibung und Eintreibung der von der Liegenschaft zu entrichtenden Steuern, Zuschläge und sonstigen öffentlichen Abgaben berufen sind, in Ansehung der bereits pfandrechtlich sichergestellten Steuern, Zuschläge, Gebühren und sonstigen öffentlichen Abgaben sich nach Z 2 über die Art der Berichtigung dieser Ansprüche zu erklären und überdies spätestens im Versteigerungstermin vor Beginn der Versteigerung die bis dahin rückständigen, von der Liegenschaft zu entrichtenden, durch bücherliche Eintragung oder pfandweise Beschreibung noch nicht sichergestellten Steuern, Zuschläge, Gebühren und sonstigen öffentlichen Abgaben samt Zinsen und anderen Nebengebühren anzumelden, widrigens diese letzteren Ansprüche, ohne Rücksicht auf das ihnen sonst zustehende Vorrecht, erst nach voller Befriedigung des betreibenden Gläubigers aus der Verteilungsmasse berichtigt werden würden,“ (`NOR40233721`)

**Rechtsprechung:** OGH RS0002999, 3 Ob 17/82, 31. 3. 1982 (zu § 172 Abs 2 der Fassung vom 31. Dezember 1999, `NOR12021095`, dort wortgleich mit dem geltenden § 169 Z 3): »Ist dem Gläubiger die Exekution durch Beitritt bewilligt und meldet er seine Ansprüche zum Versteigerungstermin nicht an, führt dies nicht zum Verlust des behaupteten Vorranges im Sinne des § 172 Abs 2 EO, weil der Beitritt zum Zwangsversteigerungsverfahren die im § 172 Abs 2 EO erwähnte pfandrechtliche Sicherstellung ersetzt, sodaß das Exekutionsgericht gemäß § 214 Abs 1 EO von Amts wegen auf den Inhalt des Beitrittsaktes Bedacht zu nehmen hat ( so schon JBl 1934,282).«

**Modell:** `nachrangNach169` führt den Beitritt als Tatsache: nach dem Wortlaut ohne Wirkung, nach der Rechtsprechung kein Nachrang (`ausgeschlossen`). `nachrang169_sichten` zeigt den Unterschied (`nachrang169`: `offen`).

### Nach dem Edikt beigetretene Gläubiger sind nicht mehr zu verständigen
**Art:** Einschränkung

**Wortlaut:** § 171 Satz 1 EO: „Ausfertigungen des Versteigerungsedikts sind dem Verpflichteten, dem betreibenden Gläubiger und allen Personen zuzustellen, für die nach den dem Gericht darüber vorliegenden Urkunden auf der Liegenschaft oder an den auf dieser Liegenschaft haftenden Rechten dingliche Rechte und Lasten bestehen oder Vorkaufsrechte einverleibt sind.“ (`NOR40009539`)

**Rechtsprechung:** OGH RS0003024, 3 Ob 93/62, 3. 7. 1962 (zu § 171 Abs 1 der Fassung vom 31. Dezember 1999, `NOR12021094`, bis auf ‚Ausweisen‘ wortgleich): »Die nach der Erlassung des Versteigerungsediktes beigetretenen Gläubiger sind vom Versteigerungstermin nicht mehr zu verständigen.«

**Modell:** `zustellungNach171` rechnet beide Sichten: Nach dem Wortlaut ist der beigetretene Gläubiger betreibender Gläubiger (`besteht`), nach der Rechtsprechung nicht mehr zu verständigen (`ausgeschlossen`). `zustellung171_beispiele` zeigt den Unterschied (`zustellung171`: `offen`).

### Auch vorgemerkte Berechtigte erhalten das Edikt
**Art:** Ergänzung

**Wortlaut:** § 171 Satz 1 EO: „Ausfertigungen des Versteigerungsedikts sind dem Verpflichteten, dem betreibenden Gläubiger und allen Personen zuzustellen, für die nach den dem Gericht darüber vorliegenden Urkunden auf der Liegenschaft oder an den auf dieser Liegenschaft haftenden Rechten dingliche Rechte und Lasten bestehen oder Vorkaufsrechte einverleibt sind.“ (`NOR40009539`)

**Rechtsprechung:** OGH RS0002977, 3 Ob 65/85, 12. 6. 1985 (zu § 171 Abs 1 der Fassung vom 31. Dezember 1999, `NOR12021094`, bis auf ‚Ausweisen‘ wortgleich): »Zu den Personen, denen wegen des Eingriffs in ihre Rechte das Versteigerungsedikt zuzustellen ist, zählen neben den Parteien und den Personen, für die Vorkaufsrechte einverleibt sind, nur die bücherlich Berechtigten. Ferner auch noch Personen, für die dingliche Rechte bloß vorgemerkt sind (Heller-Berger-Stix 1312).«

**Modell:** `zustellungNach171` rechnet beide Sichten: Ob ein bloß vorgemerktes Recht ‚besteht‘, sagt der Wortlaut nicht (`offen`); nach der Rechtsprechung ist zuzustellen (`besteht`). `zustellung171_beispiele` zeigt den Unterschied.

### ‚Verständigt‘ heißt durch Zustellung
**Art:** Ergänzung

**Wortlaut:** § 172 EO: „Personen, zugunsten deren vor Aufnahme des Versteigerungsediktes in die Ediktsdatei um Einverleibung dinglicher Rechte und Lasten oder eines Vorkaufsrechtes im Grundbuch angesucht wurde, ist, falls sie von der Versteigerung noch nicht verständigt sind, eine Ausfertigung des Versteigerungsediktes zuzustellen.“ (`NOR40009540`)

**Rechtsprechung:** OGH RS0003022, 4 Ob 246/28, 20. 9. 1928 (zu § 173 Abs 2 der Fassung vom 31. Dezember 1999, `NOR12021096`; ‚noch nicht verständigt‘ wortgleich): »Die im § 173 Abs 2 EO erwähnten Personen sind mit Zustellung zu verständigen; auf eine allfällige sonst erlangte Kenntnis vom Versteigerungstermin kommt es nicht an.«

**Modell:** `zustellungNach172` rechnet beide Sichten: Bei bloßer Kenntnis ohne Zustellung lässt der Wortlaut offen, ob die Person ‚verständigt‘ ist (`offen`); nach der Rechtsprechung ist zuzustellen (`besteht`). `zustellung172_beispiele` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Säumnisfolge ohne Zustellung an die Behörde (§ 169 Z 3):** Ob der Nachrang nur eintritt, wenn das Edikt mit der Aufforderung der Behörde rechtzeitig zugestellt wurde, sagt der geltende Text nicht. OGH RS0003003 (1938) bejahte das zu § 172 Abs 2 der Fassung vom 31. Dezember 1999 (`NOR12021095`), die die Zustellung an die Behörden vorschrieb; der geltende Text schreibt sie nicht mehr vor, darum keine Sicht. `Lesart169z3` führt beide Lesarten ohne Voreinstellung (`nachrang169`, `nachrang169_sichten`).

* **Zählweise der drei Monate (§ 167 Abs 2 Satz 2):** Abstand oder volle Monate dazwischen: `Zaehlung167`, beide gerechnet (`dreiMonate167`, `offen` am Grenztag; `eingehalten167_volle_strenger`).
* **Zählweise der vierzehn Tage (§ 175 Satz 1):** 14 oder 15 Tage vor dem Termin, und ob ein freier Tag das Ende vorverlegt: `Zaehlung175` und `Fristfunktion.rueckwaerts`, alles gerechnet (`pruefung175`).
* **Keine Entscheidung nach § 146 (§ 167 Abs 3):** Gibt es kein Verfahren nach § 146 Abs 1, ist keine Entscheidung abzuwarten (Annahme, `Stand146.keinVerfahren`).
* **‚zwischen der Bekanntmachung und der Vornahme‘ (§ 176 Abs 1):** ob die Grenztage dazugehören: `offen` an beiden (`besichtigung176`).
* **Bild in der Ediktsdatei (§ 170 Abs 3):** ‚bei Gebäuden‘ wie in § 141 Abs 4 Satz 1 auf Grundriss allein oder auch auf das Bild bezogen: `Schaetzung140.Lesart141`, beide gerechnet (`beilage170`).
* **‚Liegenschaft‘ und § 238:** § 168 Z 1, 3 und 4, § 169 Z 1 bis 3 und § 171 Satz 1 nennen die Liegenschaft; für Anteil, Superädifikat und Baurecht über `Versteigerung133.liegenschaft238` (`offen`, wo bei der Liegenschaft eine Folge bestünde). § 168 Z 4, § 169 Z 4, § 171 Satz 2 und § 173 nennen Anteil und Superädifikat selbst.
* **Sinngemäße Anwendung von § 26 und § 26a (§ 176 Abs 3 Satz 2):** gerechnet sind die Zeugen (§ 26 Abs 1 Satz 3, `zeugen176`) und der Kostenvorschuss (§ 26a Abs 2 Satz 1, `vorschuss176`), über die Funktionen zu § 141 Abs 3a Satz 2 in `EO.Schaetzung140` (`Schaetzung140.zeugen141`, `Schaetzung140.vorschuss141`), weil beide Sätze gleich lauten; was sonst ‚sinngemäß‘ passt, lässt der Text offen.

## Befunde

* **Anberaumung wie § 145 (`anberaumung167_wie_145`):** Für alle Eingaben knüpft die Pflicht zur Anberaumung an denselben Ablauf der Einwendungsfrist wie die Ergänzung des Gutachtens nach § 145.
* **Drei Monate (`dreiMonate167_beispiele`, `eingehalten167_volle_strenger`):** Bewilligung am 8. 9. 2026: Termin am 7. 12. unzulässig, am 8. 12. nach der Zählweise offen, ab 9. 12. eingehalten; die volle Zählung ist für alle Eingaben strenger.
* **Verzicht wie § 146 Abs 2 (`verzicht168_wie_146`):** Für alle Eingaben gleiche Frist wie die Anträge nach § 146 Abs 1 Z 2.
* **Beilagen wie § 141 Abs 4 (`beilage170_wie_141`):** Grundriss und Bild für alle Lesarten wie im Gutachten.
* **Löschung (`loeschung174_wie_71a`, `loeschung174_verteilung`):** Ohne Verteilungsbeschluss wie § 71a Abs 2 für alle Eingaben; der rechtskräftige Verteilungsbeschluss ist ein zusätzlicher Grund.
* **Enthebung (`enthebung174_gegen_ZPO`):** § 174 Abs 2 Satz 2 verlangt die Enthebung schon beim Erscheinen; für den Kurator der ZPO verneint die Rechtsprechung sie ohne zweifelsfreie Verfahrensaufnahme.
* **Anschlag (`anschlag176_gdw`):** genau ab drei vermieteten Wohnungen, für alle Zahlen.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`); nach einem Beitritt kommt es auf den Antrag des führenden betreibenden Gläubigers an (§ 502 Abs 5). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung wie `EO.Versteigerung133`: Pflicht, Befugnis oder Rechtsfolge = `besteht`; ausdrücklich verneint (‚darf … nicht‘, ‚mit Ausnahme‘, ‚nur insoweit‘) = `ausgeschlossen`; Norm schweigt = ‚nicht geregelt‘; ‚soweit‘ und ‚kann‘ ohne Umkehrschluss.
* Der Mindestzeitraum von drei Monaten ist ein Zeitablauf; sein Ende rückt an einem freien Tag nicht (`Grundlagen.Fristende.Fristfunktion.zeitablauf`). Der Rahmen von ein bis zwei Monaten schließt beide Grenzen ein.
* Die Frist zur Anfechtung des ändernden Beschlusses (§ 167 Abs 4) ist die Rekursfrist gegen einen Beschluss erster Instanz (§ 65 Abs 1 mit § 521 ZPO, 14 Tage).
* Tage als `KalenderTag`.

## Mutationstest

`tools/mutiere.py`, 21. Dezember 2026, `-j 1`: 210 Mutanten, 184 gültig, 176 getötet, 8 überlebt, 26 ungültig (Fehler in einer Definition); Lauf nach der Lesart `Lesart169z3`. Die Grenzfälle zu `rahmen167`, `pflicht168`, `alle168`, `praeklusionNach169`, `pruefungEnde175`, `pruefung175` und `besichtigung176` binden `edikt167_grenzen`, die Liste des Wohnungseigentums `angaben168z4_beispiele`. Die acht Überlebenden sind gleichwertig: vertauschte Argumente von `beide5b` in `beilage170` und `zustellung171` (`beide5b` ist symmetrisch) und von `Vollzugsort25b.zeugenPflicht26` in der damaligen Fassung von `zeugen176` (‚oder‘); Negationen im Aufruf einer Sicht, die das Argument nicht liest (`praeklusion169`: Kundmachung im Wortlaut, `nachrang169`: Beitritt im Wortlaut, `zustellung172`: Kenntnis in der Rechtsprechung); die beiden Schalter von `Ediktsdatei71.bekanntmachung71` in `bekanntmachung174` (sie wirken nur gemeinsam, je einer allein ändert nichts). Nachlauf 21. Dezember 2026, nachdem `zeugen176` und `vorschuss176` auf `Schaetzung140.zeugen141` und `Schaetzung140.vorschuss141` umgestellt sind (`--def zeugen176 --def vorschuss176`): 6 Mutanten, 6 gültig, 5 getötet, 1 überlebt, 0 ungültig; der Überlebende vertauscht die beiden Anwesenheiten im Aufruf von `Schaetzung140.zeugen141`, die dort nur über ‚oder‘ wirken (gleichwertig).

## Nicht modelliert

Nicht abgebildet sind das Ermessen bei der Wahl des Termins (§ 167 Abs 2 Satz 1), die Art der Rücksicht nach § 167 Abs 4, der Inhalt der Angaben im Edikt, Rechtsmittel gegen das Edikt (RS0002929, RS0118675), die Heilung von Zustellungsmängeln (RS0008669), die Berücksichtigung der Verhältnisse des Verpflichteten bei der Besichtigungszeit (§ 176 Abs 2 Satz 1), die Arbeitskräfte und Kosten beim Öffnen (§ 26a Abs 2 Satz 2 und Abs 3 über § 176 Abs 3 Satz 2) und die übrigen Befugnisse des § 26.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 167, 168, 169, 170, 171, 172, 173, 174, 175, 176 EO, OGH RS0002954, RS0002999, RS0003024, RS0002977, RS0003022 | `dreiMonate167_beispiele`, `anberaumung167_wie_145`, `verzicht168_wie_146`, `praeklusion169_sichten`, `nachrang169_sichten`, `loeschung174_wie_71a`, `pruefung175_feiertag`, `anschlag176_gdw`

namespace AustrianLawLean.EO.Edikt167

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Fristfunktion argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97)
open AustrianLawLean.EO.Versteigerung133 (liegenschaft238)
open AustrianLawLean.EO.Termin177 (Termin177)
open AustrianLawLean.EO.Ediktsdatei71 (Weg71)

/-! ## Anberaumung des Termins (§ 167) -/

/-- **§ 167 Abs 1:** Hat das Gericht am Tag den Versteigerungstermin zu bestimmen? ‚Nach Ablauf der Einwendungsfrist gegen den Schätzwert‘ (§ 144 Abs 1 Satz 2: Zustellung der Aufforderung, festgesetzte Länge in Tagen; Ablauf wie `Saeumnis55a.fristVersaeumt56`): nach dem Ablauf `besteht`; vorher sagt Abs 1 nichts (kein ‚erst‘). Frist von null Tagen: `none`. Rechnet wie die Ergänzung nach § 145 bei nötiger Ergänzung (`anberaumung167_wie_145`).
    * @key p167/abs1 -/
def anberaumung167 (k : Fristkalender) (aufforderung : KalenderTag) (fristTage : Nat) (tag : KalenderTag) : Option Ausgang :=
  (Saeumnis55a.fristVersaeumt56 .verfahren k aufforderung fristTage none tag).map folgeWenn

/-- **§ 167 Abs 2 Satz 1:** Liegt der Termin ‚auf ein bis zwei Monate hinaus‘ ab der Anberaumung? Grenzen mit der Monatsrechnung der Grundlagen (`Datum.plusMonate`, Klemmregel auf das Monatsende), beide Grenzen eingeschlossen; innerhalb entscheidet das Ermessen des Gerichts (nicht abgebildet). Ein Termin vor der Anberaumung: `none`.
    * @key p167/abs2/satz1 -/
def rahmen167 (anberaumung termin : KalenderTag) : Option Bool :=
  if termin.val.toTag < anberaumung.val.toTag then none
  else some (decide ((anberaumung.val.plusMonate 1).toTag ≤ termin.val.toTag ∧ termin.val.toTag ≤ (anberaumung.val.plusMonate 2).toTag))

/-- Wie ‚ein Zeitraum von mindestens drei Monaten‘ zwischen Bewilligung und Termin zu zählen ist (§ 167 Abs 2 Satz 2; Lesart, keine Voreinstellung). -/
inductive Zaehlung167 where
  /-- Abstand: der Termin frühestens an dem Tag, der durch seine Zahl dem Tag der Bewilligung entspricht (drei Monate später). -/
  | abstand
  /-- Volle drei Monate dazwischen: der Termin frühestens am Tag danach. -/
  | volleMonate
  deriving DecidableEq, Repr

/-- **§ 167 Abs 2 Satz 2 (eine Zählweise):** Liegen zwischen dem Tag der Bewilligung und dem Termin mindestens drei Monate? Monatsrechnung der Grundlagen (`Datum.plusMonate`); das Ende rückt an einem freien Tag nicht (Zeitablauf, Annahme).
    * @key p167/abs2/satz2 -/
def eingehaltenNach167 (z : Zaehlung167) (bewilligung termin : KalenderTag) : Bool :=
  let ende := (bewilligung.val.plusMonate 3).toTag
  match z with
  | .abstand => decide (ende ≤ termin.val.toTag)
  | .volleMonate => decide (ende < termin.val.toTag)

/-- Welche Versteigerung angesetzt wird (§ 167 Abs 2 Satz 2). -/
inductive Art167 where
  /-- Eine Versteigerung, die keine der beiden Ausnahmen ist. -/
  | gewoehnlich
  /-- Eine Wiederversteigerung. -/
  | wiederversteigerung
  /-- Eine neuerliche Versteigerung infolge Versagung des Zuschlags (§ 188). -/
  | neuerlich188
  deriving DecidableEq, Repr

/-- **§ 167 Abs 2 Satz 2:** Steht der Mindestzeitraum dem Termin (`Termin177`: Tag der Bewilligung aus der Einleitung, Tag des Termins) entgegen? ‚muss … liegen‘: notwendige Bedingung; beide Zählweisen (`Zaehlung167`) gerechnet: fehlt der Zeitraum nach beiden, `ausgeschlossen`; nach beiden eingehalten ‚nicht geregelt‘; sonst `offen`. Bei Wiederversteigerungen und neuerlichen Versteigerungen nach § 188 ‚findet letztere Bestimmung keine Anwendung‘: ‚nicht geregelt‘.
    * @key p167/abs2/satz2 -/
def dreiMonate167 (a : Art167) (t : Termin177) : Ausgang :=
  match a with
  | .gewoehnlich =>
    let x := eingehaltenNach167 .abstand t.einleitung.bewilligung t.tag
    let y := eingehaltenNach167 .volleMonate t.einleitung.bewilligung t.tag
    notwendigeBedingung (if x = y then Wertung.ofBool x else .offen)
  | .wiederversteigerung | .neuerlich188 => .nichtGeregelt

/-- Wo das Verfahren nach § 146 Abs 1 steht (§ 167 Abs 3). -/
inductive Stand146 where
  /-- Kein Verfahren nach § 146 Abs 1 (kein Antrag, keine Festlegung von Amts wegen). -/
  | keinVerfahren
  /-- Ein Verfahren nach § 146 Abs 1, noch nicht rechtskräftig entschieden. -/
  | anhaengig
  /-- Rechtskräftig entschieden, rechtskräftig ab dem Tag. -/
  | rechtskraeftig (ab : KalenderTag)
  deriving DecidableEq, Repr

/-- **§ 167 Abs 3:** Darf die Versteigerung am Tag vorgenommen werden? ‚Vor Eintritt der Rechtskraft der Versteigerungsbewilligung‘ (Tag der Rechtskraft; noch keine: `none` der Eingabe) ‚und vor rechtskräftiger Entscheidung nach § 146 Abs. 1‘ (`Stand146`) ‚darf … nicht‘: `ausgeschlossen`. Danach sagt Abs 3 nichts (‚nicht geregelt‘). Ohne Verfahren nach § 146 gibt es keine Entscheidung, auf die zu warten wäre (Annahme, siehe Wortlautfragen).
    * @key p167/abs3 -/
def vornahme167 (rechtskraftBewilligung : Option KalenderTag) (s : Stand146) (tag : KalenderTag) : Ausgang :=
  let bewilligt := match rechtskraftBewilligung with
    | some r => decide (r.val.toTag ≤ tag.val.toTag)
    | none => false
  let entschieden := match s with
    | .keinVerfahren => true
    | .anhaengig => false
    | .rechtskraeftig ab => decide (ab.val.toTag ≤ tag.val.toTag)
  if bewilligt && entschieden then .nichtGeregelt else .ausgeschlossen

/-- **§ 167 Abs 4:** Hat das Exekutionsgericht bei der Anberaumung am Tag auf die Anfechtung des die Versteigerungsbedingungen ändernden Beschlusses Rücksicht zu nehmen? Gibt es einen solchen Beschluss (Tatsache) und ist ein Rekurs gegen ihn anhängig oder die Rekursfrist noch nicht verstrichen: `besteht`. Die Frist ist die des § 65 Abs 1 (`Rekurs65.rekursfristEnde65`, Beschluss erster Instanz, 14 Tage nach beiden Sichten); ist der Beschluss noch nicht zugestellt, hat sie nicht begonnen und ist nicht verstrichen. Sonst ‚nicht geregelt‘. Wie Rücksicht zu nehmen ist, ist nicht abgebildet.
    * @key p167/abs4 -/
def ruecksicht167 (k : Fristkalender) (aenderungsbeschluss : Bool) (zustellung : Option KalenderTag) (rekursAnhaengig : Bool)
    (anberaumung : KalenderTag) : Ausgang :=
  if !aenderungsbeschluss then .nichtGeregelt
  else if rekursAnhaengig then .besteht
  else match zustellung with
    | none => .besteht
    | some z => if anberaumung.val.toTag ≤ Rekurs65.rekursfristEnde65 .wortlaut k .anderer z then .besteht else .nichtGeregelt

/-! ## Inhalt des Edikts (§§ 168 und 169) -/

/-- Die Angaben, die § 168 aufzählt. -/
inductive Inhalt168 where
  /-- Z 1: Bezeichnung der Liegenschaft mit Adresse, Einlagezahl und Katastralgemeinde. -/
  | z1
  /-- Z 2: kurze Bezeichnung des mitzuversteigernden Zubehörs. -/
  | z2
  /-- Z 3: Wert der Liegenschaft und des Zubehörs. -/
  | z3
  /-- Z 4: Grundstücksgröße, beim Anteil seine Größe, bei Wohnungseigentum Hinweis und Größe der Wohnung. -/
  | z4
  /-- Z 5: Benützungsart und sonstige wesentliche Umstände (‚können‘). -/
  | z5
  /-- Z 6: Zeit und Ort, Vadium und geringstes Gebot. -/
  | z6
  /-- Z 7: Mitteilung über Einsicht, Ablichtungen und Gutachten in der Ediktsdatei. -/
  | z7
  /-- Z 8: Dienstbarkeiten, Ausgedinge und andere Lasten ohne Anrechnung auf das Meistbot. -/
  | z8
  /-- Z 8a: Erklärungen nach § 144 Abs 2. -/
  | z8a
  /-- Z 9: Festlegungen nach § 146 Abs 1. -/
  | z9
  /-- Z 10: Aussage über den Verzicht auf die Steuerbefreiung. -/
  | z10
  deriving DecidableEq, Repr

/-- Was es im Verfahren gibt, wovon einzelne Ziffern des § 168 abhängen (Tatsachen, Pflichtfelder). -/
structure Anlass168 where
  /-- Gibt es mitzuversteigerndes Zubehör (Z 2)? -/
  zubehoer : Bool
  /-- Gibt es Lasten, die der Ersteher ohne Anrechnung auf das Meistbot übernehmen muss (Z 8)? -/
  lasten : Bool
  /-- Gibt es eine Erklärung nach § 144 Abs 2 (Z 8a)? -/
  erklaerung144 : Bool
  /-- Gibt es eine Festlegung nach § 146 Abs 1 (Z 9)? -/
  festlegung146 : Bool
  deriving DecidableEq, Repr

/-- **§ 168 Satz 1 und Z 1 bis 10:** Muss das Edikt die Angabe enthalten? Was die Liegenschaft nennt (Z 1, Z 3, Z 4 außer beim Anteil), gilt für Anteil, Superädifikat und Baurecht über § 238 (`Versteigerung133.liegenschaft238`); Z 4 nennt den Anteil selbst (`besteht`). Z 2, Z 8, Z 8a und Z 9, wenn es den Gegenstand gibt (`Anlass168`), sonst ‚nicht geregelt‘. Z 6, Z 7 und Z 10 immer. Z 5 ist keine Pflicht (‚können‘, `befugnis168`).
    * @key p168/t1/satz1
    * @key p168/z1
    * @key p168/z2
    * @key p168/z3
    * @key p168/z4
    * @key p168/z6
    * @key p168/z7
    * @key p168/z8
    * @key p168/z8a
    * @key p168/z9
    * @key p168/z10 -/
def pflicht168 (g : Gegenstand97) (a : Anlass168) : Inhalt168 → Ausgang
  | .z1 | .z3 => liegenschaft238 g .besteht
  | .z2 => if a.zubehoer then .besteht else .nichtGeregelt
  | .z4 => match g with
    | .anteil _ => .besteht
    | _ => liegenschaft238 g .besteht
  | .z5 => .nichtGeregelt
  | .z6 | .z7 | .z10 => .besteht
  | .z8 => if a.lasten then .besteht else .nichtGeregelt
  | .z8a => if a.erklaerung144 then .besteht else .nichtGeregelt
  | .z9 => if a.festlegung146 then .besteht else .nichtGeregelt

/-- **§ 168 Z 5:** Darf das Gericht die Angabe zusätzlich aufnehmen? Benützungsart und sonstige nach Auffassung des Verkehrs wesentliche Umstände ‚können‘ aufgenommen werden: `besteht`. Eine Befugnis über die Pflichten (`pflicht168`) hinaus nennt § 168 sonst nicht.
    * @key p168/z5 -/
def befugnis168 : Inhalt168 → Ausgang
  | .z5 => .besteht
  | _ => .nichtGeregelt

/-- Alle Ziffern des § 168. -/
def alle168 : List Inhalt168 := [.z1, .z2, .z3, .z4, .z5, .z6, .z7, .z8, .z8a, .z9, .z10]

/-- **§ 168 Satz 1:** Welche Pflichtangaben (`pflicht168` `besteht`) fehlen im Edikt mit den aufgenommenen Angaben?
    * @key p168/t1/satz1 -/
def fehlend168 (g : Gegenstand97) (a : Anlass168) (enthalten : List Inhalt168) : List Inhalt168 :=
  alle168.filter (fun i => decide (pflicht168 g a i = .besteht) && !enthalten.contains i)

/-- **§ 168 Satz 1:** Enthält das Edikt alles, was es enthalten ‚muss‘? Fehlt eine Pflichtangabe: `nein`; fehlt nur eine Angabe, deren Pflicht `offen` ist (über § 238): `offen`; sonst `ja`.
    * @key p168/t1/satz1 -/
def vollstaendig168 (g : Gegenstand97) (a : Anlass168) (enthalten : List Inhalt168) : Wertung :=
  if !(fehlend168 g a enthalten).isEmpty then .nein
  else if alle168.any (fun i => decide (pflicht168 g a i = .offen) && !enthalten.contains i) then .offen
  else .ja

/-- Die Größenangaben des § 168 Z 4. -/
inductive Angabe168 where
  /-- Die Grundstücksgröße. -/
  | grundstuecksgroesse
  /-- Die Größe des Anteils. -/
  | anteilsgroesse
  /-- Der Hinweis auf das Wohnungseigentum. -/
  | hinweisWohnungseigentum
  /-- Die Größe der Wohnung und der sonstigen ausschließlich nutzbaren Räumlichkeiten. -/
  | wohnungsgroesse
  deriving DecidableEq, Repr

/-- **§ 168 Z 4:** Welche Größenangaben gehören in das Edikt, wenn Z 4 anzuwenden ist (`pflicht168`)? Immer die Grundstücksgröße; beim Anteil auch seine Größe; ist mit ihm Wohnungseigentum verbunden, der Hinweis darauf und die Größe der Wohnung.
    * @key p168/z4 -/
def angaben168z4 (g : Gegenstand97) : List Angabe168 :=
  match g with
  | .anteil true => [.grundstuecksgroesse, .anteilsgroesse, .hinweisWohnungseigentum, .wohnungsgroesse]
  | .anteil false => [.grundstuecksgroesse, .anteilsgroesse]
  | _ => [.grundstuecksgroesse]

/-- **§ 168 Z 10:** Hat der Verpflichtete den Verzicht auf die Steuerbefreiung ‚bis spätestens vierzehn Tage nach Bekanntgabe des Schätzwertes (§ 144)‘ mitgeteilt? Keine Mitteilung: `nein`; sonst, ob sie bis zum Ende der Frist kam (Ende wie `Saeumnis55a.fristEnde56`, an einem freien Tag am nächsten Werktag, Verfahrensfrist); eine Mitteilung vor der Bekanntgabe ist rechtzeitig. Gleiche Frist wie die Anträge nach § 146 Abs 1 Z 2, 4 und 5 (`verzicht168_wie_146`).
    * @key p168/z10 -/
def verzicht168 (k : Fristkalender) (bekanntgabe : KalenderTag) (mitteilung : Option KalenderTag) : Wertung :=
  match mitteilung with
  | none => .nein
  | some m => (Saeumnis55a.fristEnde56 .verfahren k bekanntgabe 14).rechtzeitig m.val.toTag

/-- Die Aufforderungen des § 169. -/
inductive Aufforderung169 where
  /-- Z 1: Rechte anzumelden, die die Versteigerung unzulässig machen würden. -/
  | z1
  /-- Z 2: an die Pfandgläubiger, sich zur Übernahme der Schuld zu erklären. -/
  | z2
  /-- Z 3: an die Abgabenbehörden, sich zu erklären und Rückstände anzumelden. -/
  | z3
  /-- Z 4: beim Superädifikat, dingliche Rechte binnen Frist anzumelden. -/
  | z4
  deriving DecidableEq, Repr

/-- **§ 169 Satz 1 und Z 1 bis 4:** Ist die Aufforderung in das Edikt aufzunehmen? Z 1 und Z 3 nennen die Liegenschaft (über § 238, `Versteigerung133.liegenschaft238`); Z 2, wenn auf der Liegenschaft pfandrechtlich sichergestellte unbedingte Forderungen haften (Tatsache; ebenso über § 238); Z 4 nur ‚bei Superädifikaten‘ (`besteht`), sonst ‚nicht geregelt‘.
    * @key p169/t1/satz1
    * @key p169/z1
    * @key p169/z2
    * @key p169/z3
    * @key p169/z4 -/
def aufforderung169 (g : Gegenstand97) (unbedingtePfandglaeubiger : Bool) : Aufforderung169 → Ausgang
  | .z1 | .z3 => liegenschaft238 g .besteht
  | .z2 => if unbedingtePfandglaeubiger then liegenschaft238 g .besteht else .nichtGeregelt
  | .z4 => if g = .superaedifikat then .besteht else .nichtGeregelt

/-- **§ 169 Z 2 (Adressat):** Richtet sich die Aufforderung an den Gläubiger? Pfandrechtlich sichergestellt: `besteht`, ‚mit Ausnahme der Gläubiger mit bedingten Forderungen‘: `ausgeschlossen`; nicht pfandrechtlich sichergestellt: ‚nicht geregelt‘.
    * @key p169/z2 -/
def adressat169z2 (pfandrechtlich bedingt : Bool) : Ausgang :=
  if !pfandrechtlich then .nichtGeregelt else if bedingt then .ausgeschlossen else .besteht

/-- **§ 169 Z 1 (Folge, je Sicht):** Kann das Recht ‚zum Nachteil eines gutgläubigen Erstehers in Ansehung der Liegenschaft selbst nicht mehr geltend gemacht werden‘? Ein Recht, das die Versteigerung unzulässig machen würde, die Aufforderung im Edikt, keine rechtzeitige Anmeldung (Tatsachen) und ein gutgläubiger Ersteher (Wertung): `besteht` (die Liegenschaft über § 238). Nach der **Rechtsprechung** tritt die Präklusion nur ein, wenn das Edikt ordnungsgemäß kundgemacht wurde (OGH RS0002954): sonst `ausgeschlossen`; der **Wortlaut** nennt die Kundmachung nicht. Fehlt eine der Tatsachen, ‚nicht geregelt‘.
    * @key p169/z1 -/
def praeklusionNach169 (s : Sicht5b) (g : Gegenstand97) (unzulaessigMachend aufgenommen angemeldet kundgemacht : Bool)
    (gutglaeubig : Wertung) : Ausgang :=
  if !unzulaessigMachend || !aufgenommen || angemeldet then .nichtGeregelt
  else if s = .rechtsprechung && !kundgemacht then .ausgeschlossen
  else liegenschaft238 g (folgeWenn gutglaeubig)

/-- **§ 169 Z 1 (Folge, beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p169/z1 -/
def praeklusion169 (g : Gegenstand97) (unzulaessigMachend aufgenommen angemeldet kundgemacht : Bool) (gutglaeubig : Wertung) : Ausgang :=
  beide5b (praeklusionNach169 .wortlaut g unzulaessigMachend aufgenommen angemeldet kundgemacht gutglaeubig)
    (praeklusionNach169 .rechtsprechung g unzulaessigMachend aufgenommen angemeldet kundgemacht gutglaeubig)

/-- Ob der Nachrang nach § 169 Z 3 die rechtzeitige Zustellung des Edikts an die Behörde voraussetzt (Lesart, keine Voreinstellung; siehe Wortlautfragen). -/
inductive Lesart169z3 where
  /-- Die fehlende Anmeldung genügt (Wortlaut des geltenden Textes). -/
  | ohneZustellung
  /-- Nur bei rechtzeitiger Zustellung an die Behörde (wie OGH RS0003003 zur Fassung vom 31. Dezember 1999). -/
  | nurBeiZustellung
  deriving DecidableEq, Repr

/-- **§ 169 Z 3 (Folge, je Sicht und Lesart):** Werden die rückständigen Abgaben ‚ohne Rücksicht auf das ihnen sonst zustehende Vorrecht, erst nach voller Befriedigung des betreibenden Gläubigers‘ berichtigt? Nicht sichergestellt und nicht angemeldet (Tatsachen): `besteht` (die Liegenschaft über § 238); nach `Lesart169z3.nurBeiZustellung` nur bei rechtzeitiger Zustellung an die Behörde (Wertung; fehlt sie, `ausgeschlossen`). Nach der **Rechtsprechung** nicht, wenn der Gläubiger der Exekution beigetreten ist, weil der Beitritt die Sicherstellung ersetzt (OGH RS0002999: `ausgeschlossen`); der **Wortlaut** nennt den Beitritt nicht. Sichergestellt oder angemeldet: ‚nicht geregelt‘.
    * @key p169/z3 -/
def nachrangNach169 (s : Sicht5b) (l : Lesart169z3) (g : Gegenstand97) (sichergestellt angemeldet beitritt : Bool)
    (rechtzeitigZugestellt : Wertung) : Ausgang :=
  if sichergestellt || angemeldet then .nichtGeregelt
  else if s = .rechtsprechung && beitritt then .ausgeschlossen
  else match l with
    | .ohneZustellung => liegenschaft238 g .besteht
    | .nurBeiZustellung => liegenschaft238 g (match rechtzeitigZugestellt with
        | .ja => .besteht
        | .nein => .ausgeschlossen
        | .offen => .offen)

/-- **§ 169 Z 3 (Folge, beide Sichten, eine Lesart):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p169/z3 -/
def nachrang169 (l : Lesart169z3) (g : Gegenstand97) (sichergestellt angemeldet beitritt : Bool) (rechtzeitigZugestellt : Wertung) : Ausgang :=
  beide5b (nachrangNach169 .wortlaut l g sichergestellt angemeldet beitritt rechtzeitigZugestellt)
    (nachrangNach169 .rechtsprechung l g sichergestellt angemeldet beitritt rechtzeitigZugestellt)

/-- **§ 169 Z 4 (Frist):** Wurde das dingliche Recht am Superädifikat ‚innerhalb einer bestimmten Frist‘ angemeldet? Die Frist setzt das Gericht in Tagen ab einem Anfangstag (Eingaben); Ende wie `Saeumnis55a.fristEnde56` (an einem freien Tag am nächsten Werktag, Verfahrensfrist). Keine Anmeldung: `nein`; eine Anmeldung vor dem Beginn ist rechtzeitig. Frist von null Tagen: `none`.
    * @key p169/z4 -/
def anmeldung169z4 (k : Fristkalender) (beginn : KalenderTag) (fristTage : Nat) (anmeldung : Option KalenderTag) : Option Wertung :=
  if fristTage = 0 then none
  else match anmeldung with
    | none => some .nein
    | some a => some ((Saeumnis55a.fristEnde56 .verfahren k beginn fristTage).rechtzeitig a.val.toTag)

/-- **§ 169 Z 4 (Folge):** Wird auf das Recht am Superädifikat im Versteigerungsverfahren Rücksicht genommen? Ergibt es sich aus den Exekutionsakten (Tatsache): `besteht` (‚insoweit … als‘); sonst ist es bei nicht rechtzeitiger Anmeldung (`anmeldung169z4`) ‚nur insoweit‘ zu berücksichtigen: `ausgeschlossen`; rechtzeitig angemeldet: ‚nicht geregelt‘. Bei einem anderen Gegenstand als dem Superädifikat ‚nicht geregelt‘.
    * @key p169/z4 -/
def beruecksichtigung169z4 (g : Gegenstand97) (rechtzeitig : Wertung) (ausAkten : Bool) : Ausgang :=
  if g ≠ .superaedifikat then .nichtGeregelt
  else if ausAkten then .besteht
  else ausschlussWenn (Wertung.nicht rechtzeitig)

/-! ## Bekanntmachung (§ 170) -/

/-- **§ 170 Abs 1:** Ist das Versteigerungsedikt auf diesem Weg bekannt zu machen? ‚öffentlich bekannt zu machen‘: über § 71 (`Ediktsdatei71.bekanntmachung71` mit einem Versteigerungsedikt): in der Ediktsdatei `besteht`, in Zeitungen oder sonst, wenn das Gericht es verfügt hat (`Ediktsdatei71.verfuegung71`).
    * @key p170/abs1 -/
def bekanntmachung170 (w : Weg71) (verfuegt : Bool) : Ausgang :=
  Ediktsdatei71.bekanntmachung71 w true verfuegt

/-- **§ 170 Abs 2:** Ist die Abberaumung oder Verlegung auf diesem Weg bekannt zu machen? ‚Nach öffentlicher Bekanntmachung des Versteigerungstermins‘ (Tatsache) ‚wie dieser‘: auf jedem Weg, auf dem der Termin bekannt gemacht wurde (Liste der Wege), `besteht`; sonst ‚nicht geregelt‘.
    * @key p170/abs2 -/
def abberaumung170 (bekanntgemacht : Bool) (terminWege : List Weg71) (w : Weg71) : Ausgang :=
  if bekanntgemacht && terminWege.contains w then .besteht else .nichtGeregelt

/-- Was dem Edikt in der Ediktsdatei anzuschließen ist (§ 170 Abs 3). -/
inductive Beilage170 where
  /-- Das vom Sachverständigen übermittelte Schätzungsgutachten. -/
  | gutachten
  /-- Seine Kurzfassung. -/
  | kurzfassung
  /-- Der Lageplan. -/
  | lageplan
  /-- Bei Gebäuden ein Grundriss. -/
  | grundriss
  /-- Zumindest ein Bild. -/
  | bild
  deriving DecidableEq, Repr

/-- **§ 170 Abs 3 (je Lesart):** Ist die Beilage bei der Bekanntmachung in der Ediktsdatei anzuschließen? Das Gutachten, ‚wenn es nicht von außergewöhnlichem Umfang ist‘ (Wertung); Kurzfassung und Lageplan immer; Grundriss bei Gebäuden (Tatsache); das Bild nach derselben Frage wie in § 141 Abs 4 Satz 1 (`Schaetzung140.Lesart141`: immer oder nur bei Gebäuden; `beilage170_wie_141`).
    * @key p170/abs3 -/
def beilageNach170 (l : Schaetzung140.Lesart141) (gebaeude : Bool) (aussergewoehnlich : Wertung) : Beilage170 → Ausgang
  | .gutachten => folgeWenn (Wertung.nicht aussergewoehnlich)
  | .kurzfassung | .lageplan => .besteht
  | .grundriss => if gebaeude then .besteht else .nichtGeregelt
  | .bild => if gebaeude || decide (l = .nurGrundriss) then .besteht else .nichtGeregelt

/-- **§ 170 Abs 3 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p170/abs3 -/
def beilage170 (gebaeude : Bool) (aussergewoehnlich : Wertung) (b : Beilage170) : Ausgang :=
  beide5b (beilageNach170 .nurGrundriss gebaeude aussergewoehnlich b) (beilageNach170 .grundrissUndBild gebaeude aussergewoehnlich b)

/-! ## Zustellung des Edikts (§§ 171 bis 173) -/

/-- Wer eine Ausfertigung des Edikts bekommen könnte (§§ 171 bis 173). -/
inductive Empfaenger171 where
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Der betreibende Gläubiger (vor dem Edikt betreibend). -/
  | betreibenderGlaeubiger
  /-- Wer nach den Urkunden dingliche Rechte und Lasten auf der Liegenschaft oder an den auf ihr haftenden Rechten hat. -/
  | dinglichBerechtigter
  /-- Wer ein einverleibtes Vorkaufsrecht hat. -/
  | vorkaufsberechtigter
  /-- Wer ein dingliches Recht nur vorgemerkt hat. -/
  | vorgemerkt
  /-- Ein Miteigentümer, wenn ein Anteil versteigert wird (§ 171 Satz 2). -/
  | miteigentuemer
  /-- Der Eigentümer der Liegenschaft, auf der sich das Superädifikat befindet (§ 173). -/
  | grundeigentuemer
  /-- Ein Gläubiger, der nach der Erlassung des Edikts beigetreten ist. -/
  | beigetretenNachEdikt
  /-- Eine andere Person. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 171 Satz 1 und 2, § 173 (je Sicht):** Ist der Person eine Ausfertigung des Edikts zuzustellen oder zu übersenden? Verpflichteter und betreibender Gläubiger `besteht`; dinglich Berechtigte und einverleibte Vorkaufsberechtigte `besteht` (die Liegenschaft über § 238). Vorgemerkte: ob ihr Recht ‚besteht‘, sagt der **Wortlaut** nicht (`offen`); nach der **Rechtsprechung** zählen sie dazu (OGH RS0002977). Miteigentümer beim Anteil ohne Wohnungseigentum (Satz 2) und der Grundeigentümer beim Superädifikat (§ 173): `besteht`. Ein nach dem Edikt beigetretener Gläubiger ist nach dem **Wortlaut** betreibender Gläubiger (`besteht`); nach der **Rechtsprechung** ist er nicht mehr zu verständigen (OGH RS0003024: `ausgeschlossen`). Sonst ‚nicht geregelt‘.
    * @key p171/t1/satz1
    * @key p171/t1/satz2
    * @key p173/t1 -/
def zustellungNach171 (s : Sicht5b) (g : Gegenstand97) : Empfaenger171 → Ausgang
  | .verpflichteter | .betreibenderGlaeubiger => .besteht
  | .dinglichBerechtigter | .vorkaufsberechtigter => liegenschaft238 g .besteht
  | .vorgemerkt => liegenschaft238 g (if s = .rechtsprechung then .besteht else .offen)
  | .miteigentuemer => if g = .anteil false then .besteht else .nichtGeregelt
  | .grundeigentuemer => if g = .superaedifikat then .besteht else .nichtGeregelt
  | .beigetretenNachEdikt => if s = .rechtsprechung then .ausgeschlossen else .besteht
  | .sonstiger => .nichtGeregelt

/-- **§ 171 Satz 1 und 2, § 173 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p171/t1/satz1 -/
def zustellung171 (g : Gegenstand97) (e : Empfaenger171) : Ausgang :=
  beide5b (zustellungNach171 .wortlaut g e) (zustellungNach171 .rechtsprechung g e)

/-- Wie die Ausfertigung zugeht (§§ 171 und 173). -/
inductive Form171 where
  /-- ‚zuzustellen‘ (§ 171 Satz 1). -/
  | zustellung
  /-- ‚zu übersenden‘ (§ 171 Satz 2: an die im Grundbuch angeführte Adresse; § 173). -/
  | uebersendung
  deriving DecidableEq, Repr

/-- **§ 171 Satz 1 und 2, § 173:** In welcher Form geht die Ausfertigung zu? Dem Miteigentümer und dem Grundeigentümer ist sie zu ‚übersenden‘, allen anderen ‚zuzustellen‘.
    * @key p171/t1/satz2
    * @key p173/t1 -/
def form171 : Empfaenger171 → Form171
  | .miteigentuemer | .grundeigentuemer => .uebersendung
  | _ => .zustellung

/-- **§ 172 (je Sicht):** Ist der Person, für die um Einverleibung eines dinglichen Rechts oder Vorkaufsrechts angesucht wurde, eine Ausfertigung zuzustellen? Angesucht ‚vor Aufnahme des Versteigerungsediktes in die Ediktsdatei‘ (Tag der Aufnahme; noch nicht aufgenommen: vorher) und ‚noch nicht verständigt‘: `besteht`; am Tag der Aufnahme selbst `offen` (die Reihenfolge an einem Tag ist nicht abgebildet); danach ‚nicht geregelt‘. ‚Verständigt‘: nach dem **Wortlaut** offen, ob auch eine sonst erlangte Kenntnis genügt (`offen` bei Kenntnis ohne Zustellung); nach der **Rechtsprechung** nur durch Zustellung, die Kenntnis ist gleichgültig (OGH RS0003022).
    * @key p172/t1 -/
def zustellungNach172 (s : Sicht5b) (ansuchen : KalenderTag) (aufnahme : Option KalenderTag) (zugestellt kenntnis : Bool) : Ausgang :=
  let vorher : Ausgang := match aufnahme with
    | none => .besteht
    | some a =>
      if ansuchen.val.toTag < a.val.toTag then .besteht
      else if ansuchen.val.toTag = a.val.toTag then .offen
      else .nichtGeregelt
  if zugestellt then .nichtGeregelt
  else if kenntnis && s = .wortlaut && vorher ≠ .nichtGeregelt then .offen
  else vorher

/-- **§ 172 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p172/t1 -/
def zustellung172 (ansuchen : KalenderTag) (aufnahme : Option KalenderTag) (zugestellt kenntnis : Bool) : Ausgang :=
  beide5b (zustellungNach172 .wortlaut ansuchen aufnahme zugestellt kenntnis)
    (zustellungNach172 .rechtsprechung ansuchen aufnahme zugestellt kenntnis)

/-! ## Kurator (§ 174) -/

/-- **§ 174 Abs 1 Satz 1:** Hat das Gericht für die Person einen Kurator zu bestellen, dem die Ausfertigung zuzustellen ist? Wurde die Zustellung fruchtlos versucht (Tatsache): `besteht`; sonst, wenn sie ‚voraussichtlich nicht rechtzeitig bewirkt werden kann‘ (Wertung). Gemeint sind Personen, denen das Edikt zuzustellen ist (§§ 171 und 172).
    * @key p174/abs1/satz1 -/
def kurator174 (nichtRechtzeitigVoraussichtlich : Wertung) (fruchtlosVersucht : Bool) : Ausgang :=
  if fruchtlosVersucht then .besteht else folgeWenn nichtRechtzeitigVoraussichtlich

/-- **§ 174 Abs 1 Satz 2:** Ist die Bestellung auf diesem Weg bekannt zu machen? ‚öffentlich bekannt zu machen‘: nach § 71 Abs 1 in der Ediktsdatei (`Ediktsdatei71.bekanntmachung71` mit einem anderen Edikt als dem Versteigerungsedikt): `besteht`; andere Wege ‚nicht geregelt‘. Ohne Bestellung ‚nicht geregelt‘.
    * @key p174/abs1/satz2 -/
def bekanntmachung174 (bestellt : Bool) (w : Weg71) : Ausgang :=
  if bestellt then Ediktsdatei71.bekanntmachung71 w false false else .nichtGeregelt

/-- **§ 174 Abs 2 Satz 1:** Kann dieselbe Person für mehrere Beteiligte Kurator werden? ‚Soweit ein Widerstreit der Interessen nicht zu besorgen ist‘ (Wertung): Befugnis (`besteht`); sonst sagt Satz 1 nichts (kein ‚nur‘).
    * @key p174/abs2/satz1 -/
def einKurator174 (widerstreit : Wertung) : Ausgang :=
  folgeWenn (Wertung.nicht widerstreit)

/-- **§ 174 Abs 2 Satz 2:** Hat das Exekutionsgericht den Kurator zu entheben? Erscheint die Person selbst oder macht sie einen anderen Vertreter namhaft (Tatsachen): `besteht`; sonst, wenn ihre Interessen eine weitere Vertretung nicht mehr erfordern (Wertung).
    * @key p174/abs2/satz2 -/
def enthebung174 (erscheint andererVertreter : Bool) (nichtMehrErforderlich : Wertung) : Ausgang :=
  if erscheint || andererVertreter then .besteht else folgeWenn nichtMehrErforderlich

/-- **§ 174 Abs 3:** Sind die Daten über die Bestellung in der Ediktsdatei zu löschen? Sobald der Kurator rechtskräftig enthoben wurde, der Meistbotsverteilungsbeschluss rechtskräftig ist oder die Kuratel sonst erloschen ist (Tatsachen): `besteht`; sonst ‚nicht geregelt‘. Ohne Verteilungsbeschluss wie § 71a Abs 2 (`loeschung174_wie_71a`).
    * @key p174/abs3 -/
def loeschung174 (enthoben verteilungRechtskraeftig erloschen : Bool) : Ausgang :=
  if enthoben || verteilungRechtskraeftig || erloschen then .besteht else .nichtGeregelt

/-! ## Prüfung durch das Gericht (§ 175) -/

/-- Wie ‚spätestens vierzehn Tage vor dem Versteigerungstermin‘ zu zählen ist (§ 175 Satz 1; Lesart, keine Voreinstellung). -/
inductive Zaehlung175 where
  /-- Abstand: spätestens am 14. Tag vor dem Tag des Termins. -/
  | abstand
  /-- Vierzehn volle Tage dazwischen: spätestens am 15. Tag vor dem Tag des Termins. -/
  | volleTage
  deriving DecidableEq, Repr

/-- **§ 175 Satz 1 (Ende, eine Zählweise):** Bis wann hat sich das Gericht die Gewissheit zu verschaffen? Rückwärtsfrist ab dem Tag des Termins (14 oder 15 Tage, `Zaehlung175`); ob ein freier Tag das Ende auf den vorangehenden Werktag vorverlegt, sagt der Text nicht (`Fristfunktion.rueckwaerts`: `offen` dazwischen). Ein Termin, vor dem seit dem 1. 1. 2000 keine 14 oder 15 Tage liegen: `none` (die freien Tage davor sind nicht belegt).
    * @key p175/t1/satz1 -/
def pruefungEnde175 (z : Zaehlung175) (k : Fristkalender) (termin : KalenderTag) : Option Ende :=
  let tage := match z with
    | .abstand => 14
    | .volleTage => 15
  if termin.val.toTag < Datum.toTag ⟨2000, 1, 1⟩ + tage then none
  else some (Fristfunktion.rueckwaerts.ende k (termin.val.toTag - tage))

/-- **§ 175 Satz 1 (beide Zählweisen):** War die Prüfung an diesem Tag rechtzeitig? Nach beiden Zählweisen gleich, dann diese Wertung; sonst `offen`. `none` wie `pruefungEnde175`.
    * @key p175/t1/satz1 -/
def pruefung175 (k : Fristkalender) (termin pruefung : KalenderTag) : Option Wertung :=
  match pruefungEnde175 .abstand k termin, pruefungEnde175 .volleTage k termin with
  | some a, some b =>
    let x := a.rechtzeitig pruefung.val.toTag
    let y := b.rechtzeitig pruefung.val.toTag
    some (if x = y then x else .offen)
  | _, _ => none

/-- **§ 175 Satz 2:** Hat das Gericht Berichtigungen, Ergänzungen und Kuratorbestellungen zu verfügen? Bei wahrgenommenen Mängeln (Tatsache), soweit sie erforderlich sind (Wertung): `besteht`; ohne wahrgenommenen Mangel ‚nicht geregelt‘. Die Kuratorbestellung selbst richtet sich nach `kurator174`.
    * @key p175/t1/satz2 -/
def berichtigung175 (wahrgenommen : Bool) (erforderlich : Wertung) : Ausgang :=
  if wahrgenommen then folgeWenn erforderlich else .nichtGeregelt

/-! ## Besichtigung (§ 176) -/

/-- **§ 176 Abs 1 Satz 1 und 2:** Haben der Verpflichtete am Tag die Besichtigung zu gestatten und Dritte sie zu dulden? ‚in der Zeit zwischen der Bekanntmachung und der Vornahme der Versteigerung‘: strikt dazwischen `besteht`; am Tag der Bekanntmachung und am Tag des Termins (`Termin177`, vor der Versteigerung) `offen` (ob ‚zwischen‘ die Grenztage einschließt, sagt der Text nicht); sonst ‚nicht geregelt‘. Liegt die Bekanntmachung nach dem Termin, ‚nicht geregelt‘.
    * @key p176/abs1/satz1
    * @key p176/abs1/satz2 -/
def besichtigung176 (bekanntmachung : KalenderTag) (t : Termin177) (tag : KalenderTag) : Ausgang :=
  let b := bekanntmachung.val.toTag
  let v := t.tag.val.toTag
  let d := tag.val.toTag
  if v < b then .nichtGeregelt
  else if b < d ∧ d < v then .besteht
  else if d = b ∨ d = v then .offen
  else .nichtGeregelt

/-- Wer die Festsetzung der Besichtigungszeit beantragt (§ 176 Abs 2 Satz 1). -/
inductive Antragsteller176 where
  /-- Der betreibende Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Ein Bietinteressent. -/
  | bietinteressent
  /-- Ein anderer, etwa der Verpflichtete. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 176 Abs 2 Satz 1:** Hat das Gericht Tage und Stunden der Besichtigung festzusetzen? ‚auf Antrag des betreibenden Gläubigers oder eines Bietinteressenten‘: `besteht`; ohne Antrag oder auf Antrag eines anderen ‚nicht geregelt‘. Die ‚tunlichste Berücksichtigung‘ der Verhältnisse betrifft den Inhalt der Festsetzung (nicht abgebildet).
    * @key p176/abs2/satz1 -/
def festsetzung176 (antrag : Option Antragsteller176) : Ausgang :=
  match antrag with
  | some .betreibenderGlaeubiger | some .bietinteressent => .besteht
  | _ => .nichtGeregelt

/-- **§ 176 Abs 2 Satz 2 und 3 (erster Halbsatz):** Ist die festgesetzte Besichtigungszeit in die Ediktsdatei aufzunehmen und dem Verpflichteten und Dritten mitzuteilen? Wenn sie festgesetzt ist (Tatsache): `besteht`; sonst ‚nicht geregelt‘.
    * @key p176/abs2/satz2
    * @key p176/abs2/satz3 -/
def bekanntgabe176 (festgesetzt : Bool) : Ausgang :=
  if festgesetzt then .besteht else .nichtGeregelt

/-- **§ 176 Abs 2 Satz 3 (zweiter Halbsatz):** Kann die Mitteilung durch Anschlag im Haus geschehen? ‚bei Häusern mit mehr als zwei vermieteten Wohnungen‘: Befugnis (`besteht`); sonst ‚nicht geregelt‘ (kein ‚nur‘).
    * @key p176/abs2/satz3 -/
def anschlag176 (vermieteteWohnungen : Nat) : Ausgang :=
  if 2 < vermieteteWohnungen then .besteht else .nichtGeregelt

/-- **§ 176 Abs 3 Satz 1:** Dürfen verschlossene Haus- und Wohnungstüren geöffnet werden, auch wenn ein Dritter die Liegenschaft bewohnt? Bewohnt ein Dritter, ist ihm der Zeitpunkt der Besichtigung bekannt gegeben worden und sind die Türen zu diesem Zeitpunkt verschlossen (Tatsachen): `besteht`; sonst sagt Satz 1 nichts. Gleich lautend wie § 141 Abs 3a Satz 1 (`oeffnen176_wie_141`).
    * @key p176/abs3/satz1 -/
def oeffnen176 (drittBewohnt bekanntgegeben verschlossen : Bool) : Ausgang :=
  if drittBewohnt && bekanntgegeben && verschlossen then .besteht else .nichtGeregelt

/-- **§ 176 Abs 3 Satz 2 mit § 26 Abs 1 Satz 3 (sinngemäß):** Sind beim Öffnen zwei Zeugen beizuziehen? § 176 Abs 3 Satz 2 lautet gleich wie § 141 Abs 3a Satz 2; gerechnet wird daher mit `Schaetzung140.zeugen141`: Ist das Öffnen erlaubt (Ausgang, etwa `oeffnen176`), wie `Vollzugsort25b.zeugenPflicht26`; ist es `offen`, dann `offen`, außer jemand der Genannten ist anwesend; sonst ‚nicht geregelt‘.
    * @key p176/abs3/satz2 -/
def zeugen176 (oeffnung : Ausgang) (verpflichteterAnwesend angehoerigerAnwesend : Bool) : Ausgang :=
  Schaetzung140.zeugen141 oeffnung verpflichteterAnwesend angehoerigerAnwesend

/-- **§ 176 Abs 3 Satz 2 mit § 26a Abs 2 Satz 1 (sinngemäß):** Ist der betreibende Gläubiger zum Erlag eines Kostenvorschusses für das Öffnen aufzufordern? Gerechnet mit `Schaetzung140.vorschuss141` (gleicher Wortlaut wie § 141 Abs 3a Satz 2), also wie `Vollzugsort25b.vorschuss26a` mit dem Öffnen nach § 141 Abs 3a Satz 1; das Öffnen nach `oeffnen176` rechnet für alle Eingaben gleich (`oeffnen176_wie_141`).
    * @key p176/abs3/satz2 -/
def vorschuss176 (drittBewohnt bekanntgegeben verschlossen : Bool) : Ausgang :=
  Schaetzung140.vorschuss141 drittBewohnt bekanntgegeben verschlossen

/-! ## Sätze -/

/-- **§ 167 Abs 1 wie § 145:** Für alle Eingaben rechnet die Anberaumung wie die Ergänzung des Gutachtens bei nötiger Ergänzung: Beide knüpfen an den Ablauf derselben Einwendungsfrist. -/
theorem anberaumung167_wie_145 (k : Fristkalender) (z t : KalenderTag) (n : Nat) :
    anberaumung167 k z n t = Schaetzung140.ergaenzung145 k z n t .ja := by
  unfold anberaumung167 Schaetzung140.ergaenzung145
  cases Saeumnis55a.fristVersaeumt56 .verfahren k z n none t with
  | none => rfl
  | some w => cases w <;> rfl

/-- **§ 167 Abs 1 (Feiertag):** Aufforderung am 24. 11. 2026, Frist 14 Tage: Ende am 9. 12. (8. 12. Feiertag); am 8. und 9. 12. ‚nicht geregelt‘, am 10. 12. `besteht`; Frist von null Tagen `none`. -/
theorem anberaumung167_feiertag :
    anberaumung167 (argKalender .offen) (kt 2026 11 24) 14 (kt 2026 12 8) = some .nichtGeregelt ∧
    anberaumung167 (argKalender .offen) (kt 2026 11 24) 14 (kt 2026 12 9) = some .nichtGeregelt ∧
    anberaumung167 (argKalender .offen) (kt 2026 11 24) 14 (kt 2026 12 10) = some .besteht ∧
    anberaumung167 (argKalender .offen) (kt 2026 11 24) 0 (kt 2026 12 10) = none := by
  decide +kernel

/-- **§ 167 Abs 2 Satz 1 (Monatsende):** Anberaumung am 31. 12. 2026: ein Monat ist der 31. 1. 2027, zwei Monate der 28. 2. 2027 (Klemmregel). Termin am 30. 1. zu früh, am 31. 1. und 28. 2. im Rahmen, am 1. 3. zu spät; vor der Anberaumung `none`. -/
theorem rahmen167_beispiele :
    rahmen167 (kt 2026 12 31) (kt 2027 1 30) = some false ∧
    rahmen167 (kt 2026 12 31) (kt 2027 1 31) = some true ∧
    rahmen167 (kt 2026 12 31) (kt 2027 2 28) = some true ∧
    rahmen167 (kt 2026 12 31) (kt 2027 3 1) = some false ∧
    rahmen167 (kt 2026 12 31) (kt 2026 12 30) = none := by
  decide +kernel

/-- **§ 167 Abs 2 Satz 2 (Zählweisen):** Für alle Eingaben ist die volle Zählung strenger als die nach dem Abstand. -/
theorem eingehalten167_volle_strenger (b t : KalenderTag) (h : eingehaltenNach167 .volleMonate b t = true) :
    eingehaltenNach167 .abstand b t = true := by
  simp only [eingehaltenNach167, decide_eq_true_eq] at h ⊢
  omega

/-- Ein Termin an dem Tag zur Bewilligung vom 8. 9. 2026 (sonst wie `Versteigerung133.musterEinleitung133`). -/
def musterTermin167 (tag : KalenderTag) : Termin177 :=
  ⟨{ Versteigerung133.musterEinleitung133 with bewilligung := kt 2026 9 8 }, tag⟩

/-- **§ 167 Abs 2 Satz 2:** Bewilligung am 8. 9. 2026: Termin am 7. 12. `ausgeschlossen`; am 8. 12. nach dem Abstand eingehalten, nach vollen Monaten nicht (`offen`); am 9. 12. ‚nicht geregelt‘. Bei Wiederversteigerung und nach § 188 ist der 7. 12. ‚nicht geregelt‘. -/
theorem dreiMonate167_beispiele :
    dreiMonate167 .gewoehnlich (musterTermin167 (kt 2026 12 7)) = .ausgeschlossen ∧
    dreiMonate167 .gewoehnlich (musterTermin167 (kt 2026 12 8)) = .offen ∧
    dreiMonate167 .gewoehnlich (musterTermin167 (kt 2026 12 9)) = .nichtGeregelt ∧
    dreiMonate167 .wiederversteigerung (musterTermin167 (kt 2026 12 7)) = .nichtGeregelt ∧
    dreiMonate167 .neuerlich188 (musterTermin167 (kt 2026 12 7)) = .nichtGeregelt := by
  decide +kernel

/-- **§ 167 Abs 3:** Bewilligung rechtskräftig ab 10. 12. 2026; Versteigerung am 9. 12. `ausgeschlossen`, am 10. 12. ohne Verfahren nach § 146 ‚nicht geregelt‘; bei anhängigem Verfahren `ausgeschlossen`; Entscheidung nach § 146 rechtskräftig ab 15. 12.: am 14. 12. `ausgeschlossen`, am 15. 12. ‚nicht geregelt‘; ohne Rechtskraft der Bewilligung `ausgeschlossen`. -/
theorem vornahme167_beispiele :
    vornahme167 (some (kt 2026 12 10)) .keinVerfahren (kt 2026 12 9) = .ausgeschlossen ∧
    vornahme167 (some (kt 2026 12 10)) .keinVerfahren (kt 2026 12 10) = .nichtGeregelt ∧
    vornahme167 (some (kt 2026 12 10)) .anhaengig (kt 2026 12 20) = .ausgeschlossen ∧
    vornahme167 (some (kt 2026 12 10)) (.rechtskraeftig (kt 2026 12 15)) (kt 2026 12 14) = .ausgeschlossen ∧
    vornahme167 (some (kt 2026 12 10)) (.rechtskraeftig (kt 2026 12 15)) (kt 2026 12 15) = .nichtGeregelt ∧
    vornahme167 none .keinVerfahren (kt 2026 12 20) = .ausgeschlossen := by
  decide +kernel

/-- **§ 167 Abs 4 (Feiertag):** Änderungsbeschluss zugestellt am 24. 11. 2026: Die Rekursfrist endet am 8. 12. (Feiertag), nach § 126 Abs 2 ZPO am 9. 12.; Anberaumung am 9. 12. `besteht`, am 10. 12. ‚nicht geregelt‘, mit anhängigem Rekurs `besteht`; noch nicht zugestellt `besteht`; ohne Änderungsbeschluss ‚nicht geregelt‘. -/
theorem ruecksicht167_feiertag :
    ruecksicht167 (argKalender .offen) true (some (kt 2026 11 24)) false (kt 2026 12 9) = .besteht ∧
    ruecksicht167 (argKalender .offen) true (some (kt 2026 11 24)) false (kt 2026 12 10) = .nichtGeregelt ∧
    ruecksicht167 (argKalender .offen) true (some (kt 2026 11 24)) true (kt 2026 12 10) = .besteht ∧
    ruecksicht167 (argKalender .offen) true none false (kt 2026 12 10) = .besteht ∧
    ruecksicht167 (argKalender .offen) false none true (kt 2026 12 10) = .nichtGeregelt := by
  decide +kernel

/-- Ein Verfahren mit Zubehör, ohne übernommene Lasten, ohne Erklärung nach § 144 Abs 2 und mit einer Festlegung nach § 146. -/
def musterAnlass168 : Anlass168 := ⟨true, false, false, true⟩

/-- **§ 168:** Bei der Liegenschaft fehlt im Edikt mit Z 1 bis 4, 6, 7 und 10 nur die Festlegung (Z 9): unvollständig; mit Z 9 vollständig. Beim Superädifikat sind Z 1, 3 und 4 über § 238 `offen`: ohne sie `offen`. Beim Anteil ist Z 4 Pflicht, Z 1 `offen`. Z 5 ist keine Pflicht, aber erlaubt. -/
theorem pflicht168_beispiele :
    fehlend168 .liegenschaft musterAnlass168 [.z1, .z2, .z3, .z4, .z6, .z7, .z10] = [.z9] ∧
    vollstaendig168 .liegenschaft musterAnlass168 [.z1, .z2, .z3, .z4, .z6, .z7, .z10] = .nein ∧
    vollstaendig168 .liegenschaft musterAnlass168 [.z1, .z2, .z3, .z4, .z6, .z7, .z9, .z10] = .ja ∧
    vollstaendig168 .superaedifikat musterAnlass168 [.z2, .z6, .z7, .z9, .z10] = .offen ∧
    pflicht168 (.anteil false) musterAnlass168 .z4 = .besteht ∧
    pflicht168 (.anteil false) musterAnlass168 .z1 = .offen ∧
    pflicht168 .liegenschaft musterAnlass168 .z8 = .nichtGeregelt ∧
    pflicht168 .liegenschaft musterAnlass168 .z5 = .nichtGeregelt ∧
    befugnis168 .z5 = .besteht ∧ befugnis168 .z1 = .nichtGeregelt := by
  decide

/-- **§ 168 Z 4:** Liegenschaft: nur die Grundstücksgröße; Anteil ohne Wohnungseigentum: auch die Anteilsgröße; mit Wohnungseigentum: dazu Hinweis und Wohnungsgröße. -/
theorem angaben168z4_beispiele :
    angaben168z4 .liegenschaft = [.grundstuecksgroesse] ∧
    angaben168z4 (.anteil false) = [.grundstuecksgroesse, .anteilsgroesse] ∧
    angaben168z4 (.anteil true) = [.grundstuecksgroesse, .anteilsgroesse, .hinweisWohnungseigentum, .wohnungsgroesse] := by
  decide

/-- **§ 168 Z 10 wie § 146 Abs 2:** Für alle Eingaben endet die Frist für die Mitteilung des Verzichts wie die für die Anträge nach § 146 Abs 1 Z 2: 14 Tage ab der Bekanntgabe des Schätzwerts. -/
theorem verzicht168_wie_146 (k : Fristkalender) (v b m : KalenderTag) (n : Nat) :
    Schaetzung140.rechtzeitig146 .z2 k v n b m = some (verzicht168 k b (some m)) := rfl

/-- **§ 168 Z 10 (Feiertag):** Bekanntgabe am 24. 11. 2026: Ende am 9. 12. (8. 12. Feiertag); Mitteilung am 8. und 9. 12. `ja`, am 10. 12. `nein`; ohne Mitteilung `nein`. -/
theorem verzicht168_feiertag :
    verzicht168 (argKalender .offen) (kt 2026 11 24) (some (kt 2026 12 8)) = .ja ∧
    verzicht168 (argKalender .offen) (kt 2026 11 24) (some (kt 2026 12 9)) = .ja ∧
    verzicht168 (argKalender .offen) (kt 2026 11 24) (some (kt 2026 12 10)) = .nein ∧
    verzicht168 (argKalender .offen) (kt 2026 11 24) none = .nein := by
  decide +kernel

/-- **§ 169:** Z 4 nur beim Superädifikat; Z 2 nur mit unbedingten Pfandgläubigern; bedingte Gläubiger sind ausgenommen. -/
theorem aufforderung169_beispiele :
    aufforderung169 .superaedifikat true .z4 = .besteht ∧
    aufforderung169 .liegenschaft true .z4 = .nichtGeregelt ∧
    aufforderung169 .liegenschaft true .z2 = .besteht ∧
    aufforderung169 .liegenschaft false .z2 = .nichtGeregelt ∧
    aufforderung169 .baurecht true .z1 = .offen ∧
    adressat169z2 true true = .ausgeschlossen ∧
    adressat169z2 true false = .besteht ∧
    adressat169z2 false false = .nichtGeregelt := by
  decide

/-- **§ 169 Z 1 (Sichten):** Recht nicht angemeldet, gutgläubiger Ersteher, Edikt nicht ordnungsgemäß kundgemacht: nach dem Wortlaut präkludiert, nach OGH RS0002954 nicht; beide `offen`. Ordnungsgemäß kundgemacht: `besteht`; angemeldet: ‚nicht geregelt‘. -/
theorem praeklusion169_sichten :
    praeklusionNach169 .wortlaut .liegenschaft true true false false .ja = .besteht ∧
    praeklusionNach169 .rechtsprechung .liegenschaft true true false false .ja = .ausgeschlossen ∧
    praeklusion169 .liegenschaft true true false false .ja = .offen ∧
    praeklusion169 .liegenschaft true true false true .ja = .besteht ∧
    praeklusion169 .liegenschaft true true false true .nein = .nichtGeregelt ∧
    praeklusion169 .liegenschaft true true true true .ja = .nichtGeregelt := by
  decide

/-- **§ 169 Z 3 (Sichten und Lesarten):** Rückstand weder sichergestellt noch angemeldet: ohne Beitritt nach der Lesart ohne Zustellung Nachrang, nach der anderen nur bei rechtzeitiger Zustellung; mit Beitritt nach dem Wortlaut Nachrang, nach RS0002999 nicht (`offen`); angemeldet ‚nicht geregelt‘. -/
theorem nachrang169_sichten :
    nachrang169 .ohneZustellung .liegenschaft false false false .nein = .besteht ∧
    nachrang169 .nurBeiZustellung .liegenschaft false false false .nein = .ausgeschlossen ∧
    nachrang169 .nurBeiZustellung .liegenschaft false false false .ja = .besteht ∧
    nachrang169 .nurBeiZustellung .liegenschaft false false false .offen = .offen ∧
    nachrangNach169 .wortlaut .ohneZustellung .liegenschaft false false true .ja = .besteht ∧
    nachrangNach169 .rechtsprechung .ohneZustellung .liegenschaft false false true .ja = .ausgeschlossen ∧
    nachrang169 .ohneZustellung .liegenschaft false false true .ja = .offen ∧
    nachrang169 .ohneZustellung .liegenschaft true false false .nein = .nichtGeregelt ∧
    nachrang169 .nurBeiZustellung .liegenschaft false true false .nein = .nichtGeregelt := by
  decide

/-- **§ 169 Z 4 (Feiertag):** Frist 14 Tage ab 24. 11. 2026: Anmeldung am 8. und 9. 12. `ja`, am 10. 12. `nein`. Nicht rechtzeitig und nicht aus den Akten: Rücksicht `ausgeschlossen`; aus den Akten `besteht`; rechtzeitig ‚nicht geregelt‘; bei der Liegenschaft ‚nicht geregelt‘. -/
theorem superaedifikat169z4_feiertag :
    anmeldung169z4 (argKalender .offen) (kt 2026 11 24) 14 (some (kt 2026 12 8)) = some .ja ∧
    anmeldung169z4 (argKalender .offen) (kt 2026 11 24) 14 (some (kt 2026 12 9)) = some .ja ∧
    anmeldung169z4 (argKalender .offen) (kt 2026 11 24) 14 (some (kt 2026 12 10)) = some .nein ∧
    anmeldung169z4 (argKalender .offen) (kt 2026 11 24) 14 none = some .nein ∧
    anmeldung169z4 (argKalender .offen) (kt 2026 11 24) 0 none = none ∧
    beruecksichtigung169z4 .superaedifikat .nein false = .ausgeschlossen ∧
    beruecksichtigung169z4 .superaedifikat .nein true = .besteht ∧
    beruecksichtigung169z4 .superaedifikat .ja false = .nichtGeregelt ∧
    beruecksichtigung169z4 .superaedifikat .offen false = .offen ∧
    beruecksichtigung169z4 .liegenschaft .nein false = .nichtGeregelt := by
  decide +kernel

/-- **§§ 167 Abs 1, 168 Z 10 und 169 Z 4, Ende am Karfreitag:** Beginn am 20. 3. 2026, 14 Tage: rechnerisches Ende am Karfreitag, 3. 4. 2026, als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. Am 7. 4. ist die Frist noch nicht abgelaufen, Mitteilung und Anmeldung sind rechtzeitig. -/
theorem fristen167_169_karfreitag :
    anberaumung167 (argKalender .offen) (kt 2026 3 20) 14 (kt 2026 4 7) = some .nichtGeregelt ∧
    verzicht168 (argKalender .offen) (kt 2026 3 20) (some (kt 2026 4 7)) = .ja ∧
    anmeldung169z4 (argKalender .offen) (kt 2026 3 20) 14 (some (kt 2026 4 7)) = some .ja := by
  decide +kernel

/-- **§ 170 Abs 1 und 2:** In der Ediktsdatei immer, in der Zeitung nur verfügt; die Abberaumung auf den Wegen des Termins, nach dessen Bekanntmachung. -/
theorem bekanntmachung170_beispiele :
    bekanntmachung170 .ediktsdatei false = .besteht ∧
    bekanntmachung170 .zeitung true = .besteht ∧
    bekanntmachung170 .zeitung false = .nichtGeregelt ∧
    abberaumung170 true [.ediktsdatei, .zeitung] .zeitung = .besteht ∧
    abberaumung170 true [.ediktsdatei] .zeitung = .nichtGeregelt ∧
    abberaumung170 false [.ediktsdatei] .ediktsdatei = .nichtGeregelt := by
  decide

/-- **§ 170 Abs 3 wie § 141 Abs 4 Satz 1:** Für alle Lesarten und Eingaben verlangen Grundriss und Bild dasselbe wie im Gutachten. -/
theorem beilage170_wie_141 (l : Schaetzung140.Lesart141) (g : Bool) (w : Wertung) :
    beilageNach170 l g w .grundriss = Schaetzung140.gutachtenNach141 l g .grundriss ∧
    beilageNach170 l g w .bild = Schaetzung140.gutachtenNach141 l g .bild := by
  cases l <;> cases g <;> exact ⟨rfl, rfl⟩

/-- **§ 170 Abs 3:** Gutachten von außergewöhnlichem Umfang: nicht geregelt, offener Umfang `offen`; das Bild ohne Gebäude `offen` (Lesarten), mit Gebäude `besteht`. -/
theorem beilage170_beispiele :
    beilage170 true .ja .gutachten = .nichtGeregelt ∧
    beilage170 true .nein .gutachten = .besteht ∧
    beilage170 true .offen .gutachten = .offen ∧
    beilage170 false .nein .bild = .offen ∧
    beilage170 true .nein .bild = .besteht ∧
    beilage170 false .nein .grundriss = .nichtGeregelt ∧
    beilage170 false .nein .kurzfassung = .besteht := by
  decide

/-- **§§ 171 bis 173 (Sichten):** Der nach dem Edikt beigetretene Gläubiger: nach dem Wortlaut zuzustellen, nach RS0003024 nicht (`offen`). Vorgemerkte: nach RS0002977 zuzustellen, nach dem Wortlaut offen (`offen`). Miteigentümer nur beim Anteil ohne Wohnungseigentum, Grundeigentümer nur beim Superädifikat, beide durch Übersendung. -/
theorem zustellung171_beispiele :
    zustellungNach171 .wortlaut .liegenschaft .beigetretenNachEdikt = .besteht ∧
    zustellungNach171 .rechtsprechung .liegenschaft .beigetretenNachEdikt = .ausgeschlossen ∧
    zustellung171 .liegenschaft .beigetretenNachEdikt = .offen ∧
    zustellungNach171 .rechtsprechung .liegenschaft .vorgemerkt = .besteht ∧
    zustellung171 .liegenschaft .vorgemerkt = .offen ∧
    zustellung171 (.anteil false) .miteigentuemer = .besteht ∧
    zustellung171 (.anteil true) .miteigentuemer = .nichtGeregelt ∧
    zustellung171 .superaedifikat .grundeigentuemer = .besteht ∧
    zustellung171 .liegenschaft .grundeigentuemer = .nichtGeregelt ∧
    zustellung171 .liegenschaft .dinglichBerechtigter = .besteht ∧
    zustellung171 .liegenschaft .sonstiger = .nichtGeregelt ∧
    form171 .miteigentuemer = .uebersendung ∧ form171 .vorkaufsberechtigter = .zustellung := by
  decide

/-- **§ 172 (Sichten):** Angesucht am 1. 12. 2026, Edikt aufgenommen am 2. 12.: ohne Zustellung `besteht`; mit Zustellung ‚nicht geregelt‘; mit bloßer Kenntnis nach dem Wortlaut `offen`, nach RS0003022 `besteht` (beide `offen`). Am Tag der Aufnahme angesucht `offen`, danach ‚nicht geregelt‘. -/
theorem zustellung172_beispiele :
    zustellung172 (kt 2026 12 1) (some (kt 2026 12 2)) false false = .besteht ∧
    zustellung172 (kt 2026 12 1) (some (kt 2026 12 2)) true false = .nichtGeregelt ∧
    zustellungNach172 .wortlaut (kt 2026 12 1) (some (kt 2026 12 2)) false true = .offen ∧
    zustellungNach172 .rechtsprechung (kt 2026 12 1) (some (kt 2026 12 2)) false true = .besteht ∧
    zustellung172 (kt 2026 12 2) (some (kt 2026 12 2)) false false = .offen ∧
    zustellung172 (kt 2026 12 3) (some (kt 2026 12 2)) false false = .nichtGeregelt ∧
    zustellung172 (kt 2026 12 3) (some (kt 2026 12 2)) false true = .nichtGeregelt ∧
    zustellung172 (kt 2026 12 3) none false false = .besteht := by
  decide +kernel

/-- **§ 174:** Fruchtloser Zustellversuch: Kurator `besteht`; Bekanntmachung in der Ediktsdatei; ein Kurator für mehrere ohne Widerstreit; Enthebung beim Erscheinen. -/
theorem kurator174_beispiele :
    kurator174 .nein true = .besteht ∧
    kurator174 .offen false = .offen ∧
    kurator174 .nein false = .nichtGeregelt ∧
    bekanntmachung174 true .ediktsdatei = .besteht ∧
    bekanntmachung174 true .zeitung = .nichtGeregelt ∧
    bekanntmachung174 false .ediktsdatei = .nichtGeregelt ∧
    einKurator174 .nein = .besteht ∧ einKurator174 .ja = .nichtGeregelt ∧
    enthebung174 true false .nein = .besteht ∧
    enthebung174 false false .offen = .offen ∧
    enthebung174 false false .nein = .nichtGeregelt := by
  decide

/-- **§ 174 Abs 2 Satz 2 gegen den Kurator nach §§ 116 und 117 ZPO:** Erscheint die Person, ist der Kurator nach § 174 zu entheben; für den Kurator der ZPO verneinen OGH RS0036504 und RS0119903 die Enthebung ohne zweifelsfreie Verfahrensaufnahme (`ZPO.ZustellungOeffentlichKurator.enthebungNachRechtsprechung`). -/
theorem enthebung174_gegen_ZPO :
    enthebung174 true false .nein = .besteht ∧
    ZPO.ZustellungOeffentlichKurator.enthebungNachRechtsprechung true .nein = .ausgeschlossen := by
  decide

/-- **§ 174 Abs 3 wie § 71a Abs 2:** Für alle Eingaben ohne rechtskräftigen Verteilungsbeschluss rechnet die Löschung wie `Ediktsdatei71.kurator71a` (nichts anderes bestimmt); der rechtskräftige Verteilungsbeschluss ist ein zusätzlicher Fall. -/
theorem loeschung174_wie_71a (e k : Bool) : loeschung174 e false k = Ediktsdatei71.kurator71a false e k := by
  cases e <;> cases k <;> rfl

/-- **§ 174 Abs 3 (Verteilungsbeschluss):** Der rechtskräftige Verteilungsbeschluss allein führt nach § 174 Abs 3 zur Löschung, nach § 71a Abs 2 nicht. -/
theorem loeschung174_verteilung :
    loeschung174 false true false = .besteht ∧ Ediktsdatei71.kurator71a false false false = .nichtGeregelt := by
  decide

/-- **§ 175 Satz 1 (Feiertag):** Termin am 22. 12. 2026: 14 Tage vorher ist der 8. 12. (Feiertag), rückwärts offen bis 7. 12.; 15 Tage vorher der 7. 12. (Montag). Prüfung am 7. 12. `ja`, am 8. 12. `offen`, am 9. 12. `nein`. -/
theorem pruefung175_feiertag :
    pruefung175 (argKalender .offen) (kt 2026 12 22) (kt 2026 12 7) = some .ja ∧
    pruefung175 (argKalender .offen) (kt 2026 12 22) (kt 2026 12 8) = some .offen ∧
    pruefung175 (argKalender .offen) (kt 2026 12 22) (kt 2026 12 9) = some .nein ∧
    pruefung175 (argKalender .offen) (kt 2000 1 10) (kt 2000 1 1) = none := by
  decide +kernel

/-- **§ 175 Satz 2:** Nur bei wahrgenommenem Mangel, soweit erforderlich. -/
theorem berichtigung175_beispiele :
    berichtigung175 true .ja = .besteht ∧ berichtigung175 true .offen = .offen ∧
    berichtigung175 false .ja = .nichtGeregelt := by
  decide

/-- **§ 176 Abs 1:** Bekanntmachung am 1. 12. 2026, Termin am 22. 12.: am 10. 12. `besteht`, am 1. und am 22. 12. `offen`, am 30. 11. und 23. 12. ‚nicht geregelt‘. -/
theorem besichtigung176_beispiele :
    besichtigung176 (kt 2026 12 1) (musterTermin167 (kt 2026 12 22)) (kt 2026 12 10) = .besteht ∧
    besichtigung176 (kt 2026 12 1) (musterTermin167 (kt 2026 12 22)) (kt 2026 12 1) = .offen ∧
    besichtigung176 (kt 2026 12 1) (musterTermin167 (kt 2026 12 22)) (kt 2026 12 22) = .offen ∧
    besichtigung176 (kt 2026 12 1) (musterTermin167 (kt 2026 12 22)) (kt 2026 11 30) = .nichtGeregelt ∧
    besichtigung176 (kt 2026 12 1) (musterTermin167 (kt 2026 12 22)) (kt 2026 12 23) = .nichtGeregelt ∧
    besichtigung176 (kt 2026 12 23) (musterTermin167 (kt 2026 12 22)) (kt 2026 12 22) = .nichtGeregelt := by
  decide +kernel

/-- **§ 176 Abs 2:** Festsetzung auf Antrag des Gläubigers oder Bietinteressenten; Bekanntgabe der festgesetzten Zeit. -/
theorem festsetzung176_beispiele :
    festsetzung176 (some .bietinteressent) = .besteht ∧
    festsetzung176 (some .betreibenderGlaeubiger) = .besteht ∧
    festsetzung176 (some .anderer) = .nichtGeregelt ∧
    festsetzung176 none = .nichtGeregelt ∧
    bekanntgabe176 true = .besteht ∧ bekanntgabe176 false = .nichtGeregelt := by
  decide

/-- **§ 176 Abs 2 Satz 3 (Grenze):** Für alle Zahlen ist der Anschlag genau bei mehr als zwei vermieteten Wohnungen erlaubt: bei zwei nicht, bei drei schon. -/
theorem anschlag176_gdw (n : Nat) : anschlag176 n = .besteht ↔ 2 < n := by
  unfold anschlag176
  by_cases h : 2 < n <;> simp [h]

/-- **§ 176 Abs 3 Satz 1 wie § 141 Abs 3a Satz 1:** Für alle Eingaben gleich. -/
theorem oeffnen176_wie_141 : ∀ a b c : Bool, oeffnen176 a b c = Schaetzung140.oeffnen141 a b c := by
  decide

/-- **§ 176 Abs 3 Satz 2:** Öffnen erlaubt, niemand anwesend: Zeugen `besteht`; Verpflichteter anwesend: ‚nicht geregelt‘; Öffnen offen: `offen`; Vorschuss bei erlaubtem Öffnen `besteht`, sonst ‚nicht geregelt‘. -/
theorem zeugen176_beispiele :
    zeugen176 (oeffnen176 true true true) false false = .besteht ∧
    zeugen176 (oeffnen176 true true true) true false = .nichtGeregelt ∧
    zeugen176 .offen false false = .offen ∧
    zeugen176 .offen false true = .nichtGeregelt ∧
    zeugen176 (oeffnen176 true false true) false false = .nichtGeregelt ∧
    vorschuss176 true true true = .besteht ∧
    vorschuss176 false true true = .nichtGeregelt := by
  decide

/-- **Grenzfälle (gegen Mutanten):** Termin am Tag der Anberaumung: außerhalb des Rahmens, nicht unmöglich. Ohne Zubehör keine Z 2; mit jedem Anlass fehlen in einem leeren Edikt alle Pflichtangaben. Präklusion ohne unzulässig machendes Recht oder ohne Aufforderung: ‚nicht geregelt‘. Termin am 17. 12. 2026: 14 Tage vorher der 3. 12., 15 Tage vorher der 2. 12. (beides Werktage); Prüfung am 3. 12. `offen`. Ein Termin am 15. Tag der Tageszählung hat ein Prüfungsende. Bekanntmachung am Tag des Termins: an diesem Tag `offen`. -/
theorem edikt167_grenzen :
    rahmen167 (kt 2026 12 31) (kt 2026 12 31) = some false ∧
    pflicht168 .liegenschaft ⟨false, false, false, false⟩ .z2 = .nichtGeregelt ∧
    pflicht168 .liegenschaft ⟨true, false, false, false⟩ .z2 = .besteht ∧
    fehlend168 .liegenschaft ⟨true, true, true, true⟩ [] = [.z1, .z2, .z3, .z4, .z6, .z7, .z8, .z8a, .z9, .z10] ∧
    praeklusion169 .liegenschaft false true false true .ja = .nichtGeregelt ∧
    praeklusion169 .liegenschaft true false false true .ja = .nichtGeregelt ∧
    pruefung175 (argKalender .offen) (kt 2026 12 17) (kt 2026 12 3) = some .offen ∧
    pruefung175 (argKalender .offen) (kt 2026 12 17) (kt 2026 12 2) = some .ja ∧
    (pruefung175 (argKalender .offen) (kt 2000 1 16) (kt 2000 1 1)).isSome = true ∧
    besichtigung176 (kt 2026 12 22) (musterTermin167 (kt 2026 12 22)) (kt 2026 12 22) = .offen := by
  decide +kernel

end AustrianLawLean.EO.Edikt167
