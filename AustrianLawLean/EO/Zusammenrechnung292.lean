import AustrianLawLean.EO.Forderungen289
import AustrianLawLean.ZPO.Beweisregeln266
import AustrianLawLean.ZPO.UebergangRegel

/-!
# Zusammenrechnung, Sachleistungen, Erhöhung, Herabsetzung, Änderung, Lohnschiebung und Lohnverschleierung (§§ 292 bis 292e EO)

Wann mehrere Bezüge zusammenzurechnen sind und wer die Grundbeträge gewährt (§ 292 Abs 1 bis 3a), wie Sachleistungen den Freibetrag mindern und wer ihren Wert festlegt (§ 292 Abs 4 und 5), wann das Gericht den Freibetrag erhöht (§ 292a), herabsetzt (§ 292b) oder Beschlüsse ändert (§ 292c), wann das Pfandrecht den Anspruch eines Dritten erfasst (§ 292d) und wann ein angemessenes Entgelt als geschuldet gilt (§ 292e). Das Modul legt die gemeinsamen Typen der Anträge nach §§ 292 bis 292c an (`Antragsteller292`, `Gegenstand292`, `Antrag292`, `Ergebnis292`); wer antragsberechtigt ist und wie verfahren wird (§ 292g), regelt Teil B. Freibeträge rechnet es über `Existenzminimum.freibetrag`, `Existenzminimum.grundbetrag` und `Unterhaltsexekution.freibetrag291b`, den Mindestbetrag über `Forderungen289.mindestbetrag290c`, die pfändbaren Beträge über `Forderungen289.grenze290a`, den Umfang der Pfändung über `Forderungen289.umfang290a`, die freie Überzeugung über `ZPO.Beweisregeln266.betragFreiFestsetzbar`, die Sichten über `Zustaendigkeit5b.beide5b`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 292 (`NOR40187912`), § 292a (`NOR40233793`), § 292b (`NOR40233794`), § 292c (`NOR40234156`), § 292d (`NOR40234157`), § 292e (`NOR40233795`).

Zitierte Normen außerhalb der Fassung: EO § 290a Abs 1 und 2 (`NOR40234147`, in `Forderungen289`, über `grenze290a` und `umfang290a`), § 290c Abs 1 (`NOR40234149`, in `Forderungen289`, über `mindestbetrag290c`), § 291a (`NOR40233792`, in `Existenzminimum`), § 291b (`NOR40234151`, in `Unterhaltsexekution`), § 292g (`NOR40233798`, Teil B, nur im Text); ZPO § 273 (`NOR40030242`, in `ZPO.Beweisregeln266`, über `betragFreiFestsetzbar`); § 1042 ABGB, § 3 UVG, § 189b und § 205 IO, § 293 ASVG und § 10 Abs 2 LPfG nur in Rechtssätzen (Tatsache).

Frühere Fassungen (Geltung nach RIS): § 292 gilt in der geltenden Fassung seit 2. 1. 2017, §§ 292a und 292b seit 1. 7. 2021; § 292a lautete am 15. 5. 1996 (`NOR12021227`) wie heute in alter Schreibung, ohne den Schlussteil Satz 2. Die Rechtssätze zu § 292k und § 292j beziehen sich auf frühere Fassungen; ihr Inhalt steht heute in § 292g und § 292f (Teil B).

Zitate:
* **§ 292 EO:**
  * § 292 Abs 1: „Hat der Verpflichtete gegen einen Drittschuldner mehrere beschränkt pfändbare Geldforderungen oder beschränkt pfändbare Geldforderungen und Ansprüche auf Sachleistungen, so hat sie der Drittschuldner zusammenzurechnen.“
  * § 292 Abs 2: „Hat der Verpflichtete gegen verschiedene Drittschuldner beschränkt pfändbare Geldforderungen oder beschränkt pfändbare Geldforderungen und Ansprüche auf Sachleistungen, so hat das Gericht auf Antrag die Zusammenrechnung anzuordnen.“
  * § 292 Abs 3 Satz 1: „Bei der Zusammenrechnung mehrerer beschränkt pfändbarer Geldforderungen gegen verschiedene Drittschuldner sind die unpfändbaren Grundbeträge in erster Linie für die Forderung zu gewähren, die die wesentliche Grundlage der Lebenshaltung des Verpflichteten bildet.“
  * § 292 Abs 3 Satz 2: „Das Gericht hat den Drittschuldner zu bezeichnen, der die unpfändbaren Grundbeträge zu gewähren hat.“
  * § 292 Abs 3a Satz 1: „Übersteigt keine der beschränkt pfändbaren Geldforderungen die unpfändbaren Grundbeträge, so hat das Gericht die unpfändbaren Grundbeträge aufzuteilen und die Höhe des von den Drittschuldnern zu gewährenden Teils festzulegen.“
  * § 292 Abs 3a Satz 2: „Ist ein Unterschreiten des zu gewährenden Teils der unpfändbaren Grundbeträge zu erwarten, so hat das Gericht dem Drittschuldner aufzutragen, ein solches Unterschreiten bekanntzugeben.“
  * § 292 Abs 3a Satz 3: „Das Gericht hat sodann die unpfändbaren Grundbeträge von Amts wegen neu aufzuteilen.“
  * § 292 Abs 3a Satz 4: „Beantragt der Verpflichtete bei seiner Einvernahme eine Erhöhung des unpfändbaren Betrages wegen zu erwartender Steuermehrbelastungen, so ist darüber zugleich mit dem Zusammenrechnungsbeschluss zu entscheiden.“
  * § 292 Abs 4 Satz 1: „Bei der Zusammenrechnung von beschränkt pfändbaren Geldforderungen mit Ansprüchen auf Sachleistungen vermindert sich der unpfändbare Freibetrag der Gesamtforderung um den Wert der dem Verpflichteten verbleibenden Sachleistungen.“
  * § 292 Abs 4 Satz 2: „Dem Verpflichteten hat jedoch von den Geldforderungen mindestens der halbe allgemeine Grundbetrag nach § 291a Abs. 1 oder § 291b Abs. 2 in Verbindung mit § 291a Abs. 1 zu verbleiben.“
  * § 292 Abs 5 Satz 1: „Das Exekutionsgericht hat den Wert der Sachleistungen bei einer Zusammenrechnung“
  * § 292 Abs 5 Z 1: „nach Abs. 1 auf Antrag,“
  * § 292 Abs 5 Z 2: „nach Abs. 2 von Amts wegen zugleich mit der Anordnung der Zusammenrechnung“
  * § 292 Abs 5 Schlussteil: „nach freier Überzeugung im Sinn des § 273 ZPO festzulegen, wobei der gesetzliche Naturalunterhalt so zu bewerten ist, als ob der Unterhalt in Geld zu leisten wäre.“
* **§ 292a EO:**
  * § 292a Satz 1: „Das Exekutionsgericht hat auf Antrag den unpfändbaren Freibetrag angemessen zu erhöhen, wenn dies mit Rücksicht auf“
  * § 292a Z 1: „wesentliche Mehrauslagen des Verpflichteten, insbesondere wegen Hilflosigkeit, Gebrechlichkeit oder Krankheit des Verpflichteten oder seiner unterhaltsberechtigten Familienangehörigen, oder“
  * § 292a Z 2: „unvermeidbare Wohnungskosten, die im Verhältnis zu dem Betrag, der dem Verpflichteten zur Lebensführung verbleibt, unangemessen hoch sind, oder“
  * § 292a Z 3: „besondere Aufwendungen des Verpflichteten, die in sachlichem Zusammenhang mit seiner Berufsausübung stehen, oder“
  * § 292a Z 4: „einen Notstand des Verpflichteten infolge eines Unglücks- oder eines Todesfalls oder“
  * § 292a Z 5: „besonders umfangreiche gesetzliche Unterhaltspflichten des Verpflichteten“
  * § 292a Schlussteil Satz 1: „dringend geboten ist und nicht die Gefahr besteht, dass der betreibende Gläubiger dadurch schwer geschädigt werden könnte.“
  * § 292a Schlussteil Satz 2: „Der Beschluss über die Erhöhung ist vor Ablauf der Rekursfrist in Vollzug zu setzen.“
* **§ 292b EO:**
  * § 292b Satz 1: „Das Exekutionsgericht hat auf Antrag“
  * § 292b Z 1: „den für Forderungen nach § 291b Abs. 1 geltenden unpfändbaren Freibetrag angemessen herabzusetzen, wenn laufende gesetzliche Unterhaltsforderungen durch die Exekution nicht zur Gänze hereingebracht werden können;“
  * § 292b Z 2: „auszusprechen, dass eine Unterhaltspflicht nicht zu berücksichtigen ist, soweit deren Höhe den hiefür gewährten unpfändbaren Grund- und Steigerungsbetrag nicht erreicht;“
  * § 292b Z 3: „den unpfändbaren Freibetrag herabzusetzen, wenn der Verpflichtete im Rahmen des Arbeitsverhältnisses Leistungen von Dritten erhält, die nicht von § 290a Abs. 2 erfasst werden.“
  * § 292b Schlussteil: „Der Beschluss über die Herabsetzung ist vor Ablauf der Rekursfrist in Vollzug zu setzen.“
* **§ 292c EO:**
  * § 292c Satz 1: „Das Exekutionsgericht hat auf Antrag die Beschlüsse, die den unpfändbaren Freibetrag festlegen, entsprechend zu ändern, wenn“
  * § 292c Z 1: „sich die für die Berechnung des unpfändbaren Freibetrags maßgebenden Verhältnisse geändert haben oder“
  * § 292c Z 2: „diese Verhältnisse dem Gericht bei der Beschlussfassung nicht vollständig bekannt waren.“
* **§ 292d EO:**
  * § 292d Satz 1: „Wenn“
  * § 292d Z 1: „der Verpflichtete für den Drittschuldner Arbeitsleistungen erbringt,“
  * § 292d Z 2: „sich der Drittschuldner dafür verpflichtet hat, als Entgelt an einen Dritten wiederkehrende Leistungen zu erbringen, und“
  * § 292d Z 3: „auf Grund eines Exekutionstitels gegen den Verpflichteten die Pfändung des Entgeltsanspruchs des Verpflichteten bewilligt wurde,“
  * § 292d Schlussteil Satz 1: „erstrecken sich die Wirkungen des Pfandrechts auch auf den Anspruch des Dritten, der ihm gegen den Drittschuldner zusteht.“
  * § 292d Schlussteil Satz 2: „Der Anspruch des Dritten wird insoweit erfasst, als ob er dem Verpflichteten zustehen würde.“
  * § 292d Schlussteil Satz 3: „Die Exekutionsbewilligung ist mit dem Verfügungsverbot dem Drittberechtigten ebenso wie dem Verpflichteten zuzustellen.“
* **§ 292e EO:**
  * § 292e Abs 1: „Erbringt der Verpflichtete dem Drittschuldner in einem ständigen Verhältnis Arbeitsleistungen, die nach Art und Umfang üblicherweise vergütet werden, ohne oder gegen eine unverhältnismäßig geringe Gegenleistung, so gilt im Verhältnis des betreibenden Gläubigers zum Drittschuldner ein angemessenes Entgelt als geschuldet.“
  * § 292e Abs 2 Satz 1: „Bei der Bemessung des Entgelts ist insbesondere auf“
  * § 292e Abs 2 Z 1: „die Art der Arbeitsleistung,“
  * § 292e Abs 2 Z 2: „die verwandtschaftlichen oder sonstigen Beziehungen zwischen dem Drittschuldner und dem Verpflichteten und“
  * § 292e Abs 2 Z 3: „die wirtschaftliche Leistungsfähigkeit des Drittschuldners“
  * § 292e Abs 2 Schlussteil Satz 1: „Rücksicht zu nehmen.“
  * § 292e Abs 2 Schlussteil Satz 2: „Die wirtschaftliche Existenz des Drittschuldners darf nicht beeinträchtigt werden.“
  * § 292e Abs 2 Schlussteil Satz 3: „Bei einem Betriebsübergang gilt das Entgelt ab dem Zeitpunkt des Übergangs als vereinbart.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 292 (20 Treffer), § 292a (3 Treffer), § 292b (13 Treffer), § 292c (0 Treffer), § 292d (0 Treffer), § 292e (7 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 292, OGH **RS0004201** (`ECLI:AT:OGH0002:1954:RS0004201`, 3Ob125/54; 8Ob260/64; 3Ob44/65; 3Ob120/67; 1Ob81/67; 3Ob84/70; 3Ob148/78; 3Ob91/80; 3Ob111/81; 3Ob58/82; 3Ob17/84; 3Ob23/84; 4Ob502/85; 7Ob679/85; 3Ob36/88; 3Ob6/88; 8Ob515/89; 10Ob1587/95; 3Ob2362/96s; 4Ob366/97w; 3Ob235/02h; 3Ob318/02i; 3Ob22/06s; 3Ob136/13s; 3Ob196/18x; 2018-10-24): »Dem Drittschuldner steht Rekurslegitimation gegen die Exekutionsbewilligung zu, wenn ihn diese gesetzwidrig belastet, oder ihm ungerechtfertigte Aufträge erteilt werden oder die Bewilligung dem Gesetz nicht entspricht.« Einordnung: Rekurslegitimation des Drittschuldners (allgemeines Verfahrensrecht); nicht modelliert.
* § 292, OGH **RS0125791** (`ECLI:AT:OGH0002:2010:RS0125791`, 3Ob199/09z; 10ObS48/17g; 2017-07-18): »Eine Zusammenrechnung mehrerer beschränkt pfändbarer Geldforderungen gegen verschiedene Drittschuldner ist auch dann anzuordnen, wenn die Bezüge insgesamt den pfändungsfreien Betrag derzeit nicht übersteigen, sich aber annähernd in diesem Bereich bewegen.« Einordnung: Quelle: Die Zusammenrechnung setzt keinen Betrag voraus; `voraussetzungNach292` kennt keine Schwelle (`zusammenrechnung292_beispiele`).
* § 292, OGH **RS0118249** (`ECLI:AT:OGH0002:2003:RS0118249`, 3Ob3/03t; 3Ob10/10g; 3Ob79/15m; 2015-08-19): »Der Zusammenrechnung nach §292 Abs2 EO steht zwar nicht entgegen, dass sich eine der heranzuziehenden beschränkt pfändbaren Geldforderungen - hier die nicht in Exekution gezogene Rentenforderung- gegen einen ausländischen Drittschuldner richtet. Auf in Ausland bestehende Pfändungsbeschränkungen ist allerdings Bedacht zu nehmen; so darf eine nach fremdem Recht unpfändbare Forderung in eine Zusammenrechnung nicht einbezogen werden.« Einordnung: Schränkt § 292 Abs 2 ein (siehe Spannungen): `einbezogenNach292`. Dass der Drittschuldner im Ausland sitzt, hindert nach dem Rechtssatz nicht; das Modell kennt den Sitz nicht.
* § 292, OGH **RS0130360** (`ECLI:AT:OGH0002:2015:RS0130360`, 3Ob79/15m; 2015-08-19): »Für die Beurteilung, ob beschränkt pfändbare Geldforderungen gegen ausländische Drittschuldner iSd § 292 Abs 2 EO vorliegen kommt es nur darauf an, ob diese Forderungen, bestünden sie gegen einen inländischen Drittschuldner, nach den Vorschriften der EO beschränkt pfändbar wären.« Einordnung: Quelle für die Wertung, ob eine Geldforderung beschränkt pfändbar ist (Merkmal von `Bezug292`): beurteilt nach der EO, als bestünde sie gegen einen inländischen Drittschuldner.
* § 292, OGH **RS0130361** (`ECLI:AT:OGH0002:2015:RS0130361`, 3Ob79/15m; 2015-08-19): »Die Verpflichtung des Exekutionsgerichts, auf die Gewährung des dem Verpflichteten zustehenden inländischen Existenzminimums zu achten, ist durch eine darauf Bedacht nehmende Anordnung iSd § 292 Abs 3 EO zu erfüllen.« Einordnung: Quelle: Das inländische Existenzminimum wird über die Anordnung nach Abs 3 gesichert (`grundbetraege292`, `nebenFreibetrag292`).
* § 292, OGH **RS0128693** (`ECLI:AT:OGH0002:2013:RS0128693`, 8Ob97/12s (8Ob98/12p); 2013-03-04): »§ 292 EO ist sinngemäß auch im Schuldenregulierungsverfahren anzuwenden.« Einordnung: Sinngemäße Anwendung im Schuldenregulierungsverfahren (IO); nicht modelliert.
* § 292, OGH **RS0128694** (`ECLI:AT:OGH0002:2013:RS0128694`, 8Ob97/12s (8Ob98/12p); 2013-03-04): »Eine Entscheidung nach § 292 Abs 2 EO (§ 205 IO) ist nicht von Amts wegen zu fassen, sondern nur auf Antrag eines dazu Berechtigten.« Einordnung: Quelle für die Kodierung von ‚auf Antrag‘ als notwendige Bedingung (`aufAntrag292`); wer berechtigt ist, regelt § 292g Abs 3 (Teil B).
* § 292, LG für ZRS Graz **RGZ0000083** (`ECLI:AT:LG00638:2013:RGZ0000083`, 4R185/12y; 2013-01-18): »In einem Zusammenrechnungsbeschluss nach § 292 Abs 2 und 3 EO (gegebenenfalls in Verbindung mit § 205 IO) ist nicht auszusprechen, ob/dass den Schuldner Unterhaltspflichten (und gegebenenfalls wie viele) treffen.« Einordnung: Rechtssatz eines Gerichts zweiter Instanz (LG für ZRS Graz): Der Beschluss spricht über Unterhaltspflichten nicht ab. Im Modell sind sie Eingabe der Freibetragsrechnung, nicht Inhalt von `grundbetraege292`; nicht weiter modelliert.
* § 292, LG Feldkirch **RFE0100014** (`ECLI:AT:LG00929:2012:RFE0100014`, 2R168/12i; 2012-07-12): »Eine Zusammenrechnung beschränkt pfändbarer Forderungen nach § 292 EO mit liechtensteinischen Rentenbezügen nach dem Liechtensteinischen AHVG ist im Gegensatz zur Zusammenrechnung mit Schweizer Rentenbezügen nicht zulässig.« Einordnung: Rechtssatz eines Gerichts zweiter Instanz (LG Feldkirch): Anwendung von RS0118249 auf liechtensteinische Renten; ob eine Forderung nach fremdem Recht unpfändbar ist, ist Tatsache (Merkmal von `Bezug292`).
* § 292, OGH **RS0115869** (`ECLI:AT:OGH0002:2001:RS0115869`, 9ObA220/01w; 9ObA159/07h; 8ObA86/07s; 2008-01-16): »Nach den Materialien zu § 292j EO ist der Wille des Gesetzgebers dahin erkennbar, dem Drittschuldner dort entgegenzukommen, wo er auf Grund seiner üblicherweise voraussetzbaren Kenntnisse nicht in der Lage ist, in jedem Fall eine gesetzmäßige Aufteilung vorzunehmen. Diese Bestimmung hat somit das Rechtsverhältnis des Drittschuldners zum betreibenden Gläubiger, nicht jedoch sein Verhältnis zum Verpflichteten im Auge.« Einordnung: Zu § 292j in einer früheren Fassung (Schutz des Drittschuldners bei der Berechnung, heute § 292f); nicht einschlägig für §§ 292 bis 292e, Teil B.
* § 292a, OGH **RS0135477** (`ECLI:AT:OGH0002:2025:RS0135477`, 8Ob26/25v; 2025-03-28): »Während im Exekutionsverfahren die Erhöhung des Existenzminimums nach § 292a EO nur für die Zukunft wirkt, gilt dies im Insolvenzverfahren nicht. Eine vom Schuldner bereits mit den verfahrenseinleitenden Anträgen begehrte Erhöhung des Existenzminimums gemäß § 189b IO in Verbindung mit § 292a EO gilt für das gesamte Insolvenzverfahren ab dessen Eröffnung.« Einordnung: Wirkung der Erhöhung nur für die Zukunft (heute § 292g Abs 4 Schlussteil, Teil B); Insolvenzverfahren (§ 189b IO) nicht modelliert.
* § 292a, OGH **RS0102759** (`ECLI:AT:OGH0002:1996:RS0102759`, 3Ob2047/96t; 1996-05-15): »Der Entscheidung über einen Antrag auf Erhöhung des unpfändbaren Betrags nach § 292a EO hat nach § 292k Abs 4 Satz 1 EO eine Einvernahme der Parteien (§ 55 Abs 1 EO) voranzugehen; eine mündliche Verhandlung ist nicht vorgesehen.« Einordnung: Zu § 292k Abs 4 in einer früheren Fassung (heute § 292g Abs 4, Teil B): Einvernahme ohne mündliche Verhandlung; hier nicht modelliert.
* § 292a, OGH **RS0102757** (`ECLI:AT:OGH0002:1996:RS0102757`, 3Ob2047/96t; 1996-05-15): »In der Regel werden besonders umfangreiche gesetzliche Unterhaltspflichten in dem Fall, daß den Verpflichteten Unterhaltspflichten für bis zu fünf Personen treffen, nicht vorliegen. In einem solchen Fall könnten nur besondere außergewöhnliche Umstände die Erhöhung des unpfändbaren Betrags gemäß § 292a Z 5 EO über das "Existenzminimum" des § 291a EO hinaus rechtfertigen.« Einordnung: Schränkt § 292a Z 5 ein (siehe Spannungen): `grundNach292a`.
* § 292b, OGH **RS0047455** (`ECLI:AT:OGH0002:1993:RS0047455`, 10Ob505/93; 4Ob556/94; 3Ob528/95; 3Ob1574/95; 7Ob2337/96v; 3Ob250/97d; 1Ob115/98p; 2Ob258/98z; 2Ob122/99a; 6Ob233/00h; 3Ob4/03i; 6Ob284/02m; 5Ob48/04a; 5Ob134/05z; 3Ob257/05y; 6Ob52/06z; 6Ob184/06m; 2Ob187/05x; 1Ob42/07v; 6Ob35/09d; 3Ob10/09f; 7Ob163/09k; 1Ob160/09z; 2Ob82/12s; 9Ob72/15a; 9Ob61/15h; 4Ob4/17t; 8Ob75/17p; 8Ob30/16v; 10Ob26/18y; 9Ob41/18x; 10Ob105/18s; 8Ob16/19i; 3Ob123/21s; 6Ob32/22g; 10Ob63/22w; 1Ob84/23v; 5Ob187/23w; 4Ob79/26k; 2026-09-15): »Die Bestimmungen der Exekutionsordnung können als Orientierungshilfe bei der Ermittlung der Belastungsgrenze im Rahmen der Unterhaltsbemessung dienen. Die Grenze des § 291b EO kann jedoch in Hinblick auf § 292b EO nicht als Untergrenze der Belastung des Unterhaltsschuldners bei der Unterhaltsbemessung herangezogen werden. Die Unterhaltsbemessung kann vielmehr darüber hinausgehen, doch ist zu berücksichtigen, dass der Unterhaltspflichtige nicht so weit belastet wird, dass er in seiner wirtschaftlichen Existenz gefährdet wäre.« Einordnung: Unterhaltsbemessung, nicht Exekution; nicht einschlägig.
* § 292b, OGH **RS0125931** (`ECLI:AT:OGH0002:2010:RS0125931`, 1Ob160/09z; 9Ob47/09s; 6Ob81/10w; 9Ob61/15h; 4Ob4/17t; 8Ob75/17p; 9Ob41/18x; 3Ob123/21s; 1Ob84/23v; 5Ob187/23w; 1Ob106/26h; 4Ob79/26k; 2026-09-15): »Bei der Unterhaltsbemessung ist in allen Insolvenzfällen regelmäßig von der im Einzelfall ermittelten Unterhaltsbemessungsgrundlage auszugehen. Auf die Deckung in der Differenz zwischen dem Existenzminimum gemäß § 291a EO und dem Unterhaltsexistenzminimum gemäß § 291b EO kommt es nicht an. Die Belastbarkeit des Unterhaltspflichtigen richtet sich nach dem Unterhaltsexistenzminimum gemäß § 291b EO, das ausnahmsweise in den Grenzen des § 292b EO unterschritten werden kann.« Einordnung: Unterhaltsbemessung in der Insolvenz; nicht einschlägig. Dass das Unterhaltsexistenzminimum nur in den Grenzen des § 292b unterschritten werden kann, entspricht `herabsetzung292b`.
* § 292b, OGH **RS0079861** (`ECLI:AT:OGH0002:1995:RS0079861`, 1Ob590/95; 1Ob115/98p; 6Ob233/00h; 1Ob133/01t; 6Ob184/06m; 4Ob79/26k; 2026-09-15): »Die Gerichte haben einen Ermessensspielraum bei der Festlegung des unpfändbaren Freibetrages. Der Gesetzgeber hat durch § 292b EO zum Ausdruck gebracht, daß Unterhaltsforderungen Priorität genießen.« Einordnung: Quelle für das Ermessen bei der Höhe: Wertung ‚angemessen‘ in `hoeheNach292b`.
* § 292b, OGH **RS0008667** (`ECLI:AT:OGH0002:1993:RS0008667`, 3Ob46/93; 3Ob5/94; 2Ob569/94; 3Ob528/95; 1Ob590/95; 1Ob1645/95; 4Ob2234/96z; 6Ob99/97w; 10Ob31/97z; 3Ob250/97d; 1Ob115/98p; 8Ob142/98k; 2Ob258/98z; 2Ob122/99a; 10Ob83/00d; 6Ob97/00h; 6Ob233/00h; 3Ob4/03i; 5Ob48/04a; 5Ob134/05z; 6Ob52/06z; 6Ob184/06m; 4Ob155/06g; 2Ob187/05x; 6Ob35/09d; 7Ob163/09k; 1Ob160/09z; 9Ob72/15a; 9Ob61/15h; 4Ob4/17t; 8Ob75/17p; 9Ob41/18x; 8Ob16/19i; 3Ob123/21s; 10Ob63/22w; 5Ob187/23w; 4Ob79/26k; 2026-09-15): »Dem Verpflichteten hat ein Betrag zu verbleiben, der zur Erhaltung seiner Körperkräfte und seiner geistigen Persönlichkeit notwendig ist.« Einordnung: Ergänzt § 292b Z 1 (siehe Spannungen): `hoeheNach292b` in der Sicht der Rechtsprechung.
* § 292b, OGH **RS0121124** (`ECLI:AT:OGH0002:2006:RS0121124`, 6Ob184/06m; 10Ob105/18s; 3Ob123/21s; 4Ob79/26k; 2026-09-15): »Im Rahmen der vom Gericht zu treffenden Ermessensentscheidung ist auch zu berücksichtigen, ob der Verpflichtete allein lebt oder nicht, mindert doch, wenn sein Ehepartner oder Lebensgefährte sich an den regelmäßigen Fixkosten beteiligt, dies die eigene finanzielle Belastung des Unterhaltspflichtigen doch deutlich. Die Differenzierung zwischen allein und im gemeinsamen Haushalt mit einem Ehepartner oder Lebensgefährten wohnenden Unterhaltsschuldnern ist auch im Gesetz selbst angelegt (§ 293 Abs 1 lit a ASVG).« Einordnung: Gesichtspunkt des Ermessens (allein lebend oder nicht); in der Wertung ‚angemessen‘ enthalten, nicht eigens modelliert; ASVG § 293 Abs 1 lit a nur im Rechtssatz (Tatsache).
* § 292b, OGH **RS0016497** (`ECLI:AT:OGH0002:1994:RS0016497`, 3Ob5/94; 3Ob63/19i; 2019-06-26): »Vertraglich geregelte gesetzliche Unterhaltsansprüche sind im Sinn des § 292 b EO nur dann gesetzliche Unterhaltsansprüche, soweit sie auch der Höhe nach mit dem aktuellen gesetzlichen Unterhaltsanspruch deckungsgleich sind.« Einordnung: Quelle: Als laufende gesetzliche Unterhaltsforderung zählt nur, was dem gesetzlichen Anspruch entspricht (Eingabe des laufenden Unterhalts in `herabsetzungPflicht292b`).
* § 292b, OGH **RS0108462** (`ECLI:AT:OGH0002:1997:RS0108462`, 10Ob254/97v; 4Ob353/97h; 2Ob64/03f; 10Ob14/10x; 2010-06-01): »Ein Exekutionsmisserfolg im Sinne des § 3 Z 2 UVG liegt nur dann vor, wenn der Minderjährige alle zur Erreichung des Exekutionszieles notwendigen Aktivitäten entfaltet hat. Dazu gehört bei Erfolglosigkeit der Exekution infolge eines unter dem Existenzminimum liegenden Erwerbseinkommens ein entsprechender gesetzlich eingeräumter Antrag nach § 292 b EO auf Herabsetzung des unpfändbaren Betrages als eine der gesetzlichen Besonderheiten bei Exekutionen wegen Unterhaltsansprüchen. Erst nach einem Misserfolg auch einer unter dieser Voraussetzung beantragten Exekution sind die Voraussetzungen des § 3 Z 2 UVG gegeben.« Einordnung: Exekutionsmisserfolg nach § 3 Z 2 UVG; nicht einschlägig.
* § 292b, OGH **RS0017946** (`ECLI:AT:OGH0002:1994:RS0017946`, 2Ob569/94; 2Ob576/94; 9Ob507/95; 3Ob528/95; 1Ob590/95; 1Ob1645/95; 4Ob2234/96z; 1Ob2383/96i; 10Ob31/97z; 6Ob285/97y; 4Ob53/06g; 2006-09-28): »Für die Belastbarkeitsgrenze des Unterhaltsschuldners ist der Freibetrag im Sinne des § 292 b EO maßgeblich.« Einordnung: Belastbarkeitsgrenze bei der Unterhaltsbemessung; nicht einschlägig.
* § 292b, OGH **RS0116568** (`ECLI:AT:OGH0002:2002:RS0116568`, 15Os32/02; 12Os53/06w; 2006-06-22): »Mehrere Unterhaltsansprüche sind im Rahmen der Leistungsfähigkeit des Unterhaltspflichtigen anteilsmäßig zu befriedigen. Nach Lage der Umstände kann der Unterhaltspflichtige infolge der Gleichrangigkeit aller Unterhaltsverpflichtungen gehalten sein, weitere Sorgepflichten dem Exekutionsgericht zur Bestimmung der Freibeträge unter Berücksichtigung solcher für Kinder, hinsichtlich derer noch keine Exekution zur Hereinbringung des Unterhalts geführt wird, bekannt zu geben.« Einordnung: Strafsache (Verletzung der Unterhaltspflicht): Bekanntgabe weiterer Sorgepflichten; nicht modelliert.
* § 292b, LG Eisenstadt **RES0000069** (`ECLI:AT:LG00309:2005:RES0000069`, 13R17/05f; 2005-03-03): »1. Im Hinblick auf den offenen Wortlaut des § 520 Abs. 1 ZPO kann ein Rekurs auch beim Wohnsitzgericht wirksam zu Protokoll erklärt werden, gleichgültig, ob die rekurswerbende Partei Verfahrenshilfe genießt oder nicht. Das Gleiche gilt auch dann, wenn der schriftlich und ohne Anwaltsunterfertigung eingebrachte Rekurs zur Verbesserung zurückgestellt wurde. 2. Ob ein Unterhaltsschuldner nach seiner wirtschaftlichen Leistungsfähigkeit in der Lage ist, einen bestimmten Unterhaltsonderbedarf des Kindes mitzufinanzieren, muss im Einzelfall beurteilt werden. Im Zuge der Herabsetzung nach § 292b Z 1 EO ist dem Verpflichteten jedenfalls so viel zu belassen, als er für seinen eigenen notwendigen Unterhalt braucht. Nach allgemeiner Meinung umfasst der notwendige Unterhalt Nahrung, Wohnung mit Licht und Heizung, Kleidung, Hausrat und auch ein Taschengeld in einem bescheideneren Umfang.« Einordnung: Rechtssatz eines Gerichts zweiter Instanz (LG Eisenstadt): Punkt 2 ist Quelle für die Untergrenze des notwendigen Unterhalts in `hoeheNach292b` (mit RS0008667); Punkt 1 (Rekurs zu Protokoll) nicht einschlägig.
* § 292e, OGH **RS0066677** (`ECLI:AT:OGH0002:1960:RS0066677`, 3Ob516/59; 3Ob378/61; 3Ob96/67; 8Ob97/12s (8Ob98/12p); 2013-03-04): »1.) § 10 Abs 2 LPfG ist eine materiellrechtliche Bestimmung. Das im Verhältnis des Empfängers der Leistungen zum betreibenden Gläubiger geschuldete Entgelt ist erst im Drittschuldnerprozeß, nicht aber im Exekutionsverfahren zu bemessen. 2.) SZ 23/369 kann nicht aufrechterhalten werden. 3.) JBl 1936,411 betrifft nur den Fall des § 10 a EO.« Einordnung: Zu § 10 Abs 2 LPfG (frühere Rechtslage), zuletzt 2013 bestätigt: Das geschuldete Entgelt wird erst im Drittschuldnerprozess bemessen. `entgelt292e` und `bemessung292e` geben die materielle Regel; wo bemessen wird, ist nicht modelliert.
* § 292e, OGH **RS0095168** (`ECLI:AT:OGH0002:1996:RS0095168`, 9ObA202/95; 8ObA208/02z; 9ObA120/03t; 8Ob97/12s (8Ob98/12p); 2013-03-04): »Bestand und Höhe des geschuldeten Entgelts ist allenfalls erst im Drittschuldnerprozeß festzulegen.« Einordnung: Wie RS0066677; nicht modelliert.
* § 292e, OGH **RS0112029** (`ECLI:AT:OGH0002:1999:RS0112029`, 9ObA109/99s; 9ObA11/08w; 2008-02-07): »Mit der EO-Novelle 1991 wurde im Zusammenhang mit der Einführung des § 292e EO die bis dahin in § 291 EO normierte Unpfändbarkeit des Anspruchs nach § 98 ABGB beseitigt. Im Gegensatz zu § 10 Abs 2 LPfG ist daher § 292e EO auch anwendbar, wenn der Drittschuldner Ehegatte des Verpflichteten war und der Verpflichtete seine Leistungen im Rahmen der Mitwirkung im Erwerb des Gatten erbringt.« Einordnung: Quelle: § 292e gilt auch, wenn der Drittschuldner Ehegatte ist; das Modell kennt keine Ausnahme.
* § 292e, OGH **RS0112030** (`ECLI:AT:OGH0002:1999:RS0112030`, 9ObA109/99s; 9ObA11/08w; 2008-02-07): »Leistungen, die sich im Rahmen der ehelichen Beistandspflicht halten (wie etwa gelegentliche stundenweise Mithilfe) begründen auch nach § 292e EO keinen Entgeltanspruch. Ersetzt aber der Verpflichtete im Betrieb des Ehegatten einen Arbeitnehmer, gilt § 292e EO.« Einordnung: Quelle für die Wertung ‚üblicherweise vergütet‘ in `entgelt292e` (gelegentliche Mithilfe im Rahmen der Beistandspflicht nicht).
* § 292e, OGH **RS0066645** (`ECLI:AT:OGH0002:1987:RS0066645`, 9ObA145/87; 8ObA208/02z; 3Ob286/02h; 9ObA129/07x; 2007-09-28): »Mit dem Antrag auf Pfändung von Arbeitseinkommen wird die Entgeltforderung des Verpflichteten gegen den Drittschuldner gepfändet, der Exekutionsantrag muß weder Angaben über ein fingiertes Einkommen noch einen Hinweis auf § 10 Abs 2 LPfG enthalten; wenn der Drittschuldner nach Überweisung und Einbringung der Klage im Prozeß einwendet, er habe kein oder ein dem geleisteten Dienst nicht entsprechendes Entgelt vereinbart, kann sich der Kläger in jedem Falle auf § 10 Abs 2 LPfG berufen.« Einordnung: Zu § 10 Abs 2 LPfG (frühere Rechtslage): Der Exekutionsantrag braucht keine Angaben über ein fingiertes Einkommen; nicht modelliert.
* § 292e, OGH **RS0117567** (`ECLI:AT:OGH0002:2003:RS0117567`, 3Ob286/02h; 2003-04-24): »Für den Regelfall der Pfändung des gesamten Entgeltsanspruchs aus einem laufenden Arbeitsverhältnis ist an der bisherigen Rechtsprechung (zu § 10 Abs 2 LPfG) festzuhalten, wonach die Exekution auf die Bezüge aus dem Arbeits-oder Dienstverhältnis auch den fingierten Arbeitslohn erfasst, ohne dass es eines Hinweises auf eine Entgeltverschleierung bedürfte.« Einordnung: Die Pfändung des Entgeltsanspruchs erfasst den fingierten Lohn ohne Hinweis; Umfang der Pfändung, nicht modelliert.
* § 292e, OGH **RS0066657** (`ECLI:AT:OGH0002:1990:RS0066657`, 9ObA367/89 (9ObA368/89); 8ObA69/99a; 1999-04-29): »Bemessung eines fiktiven Einkommens aus der Tätigkeit als GmbH-Geschäftsführer.« Einordnung: Bemessung eines fiktiven Einkommens als Geschäftsführer; Bemessung ist Eingabe, nicht modelliert.

## Spannungen

### Nach fremdem Recht unpfändbare Forderung
**Art:** Einschränkung

**Wortlaut:** § 292 Abs 2 EO (`NOR40187912`): „Hat der Verpflichtete gegen verschiedene Drittschuldner beschränkt pfändbare Geldforderungen oder beschränkt pfändbare Geldforderungen und Ansprüche auf Sachleistungen, so hat das Gericht auf Antrag die Zusammenrechnung anzuordnen.“

**Rechtsprechung:** OGH RS0118249, 3Ob3/03t; 3Ob79/15m, 2015-08-19: »Auf in Ausland bestehende Pfändungsbeschränkungen ist allerdings Bedacht zu nehmen; so darf eine nach fremdem Recht unpfändbare Forderung in eine Zusammenrechnung nicht einbezogen werden.«

**Modell:** `einbezogenNach292` bezieht eine beschränkt pfändbare Geldforderung nach dem Wortlaut ein, nach der Rechtsprechung nur, wenn sie nicht nach fremdem Recht unpfändbar ist; `anordnung292` und `zusammenrechnungAbs1_292` geben dann offen (`zusammenrechnung292_beispiele`); die Rechtsprechung bezieht nie mehr ein als der Wortlaut (`einbezogen292_enger`).

### Besonders umfangreiche Unterhaltspflichten für bis zu fünf Personen
**Art:** Einschränkung

**Wortlaut:** § 292a Z 5 EO (`NOR40233793`): „besonders umfangreiche gesetzliche Unterhaltspflichten des Verpflichteten“

**Rechtsprechung:** OGH RS0102757, 3Ob2047/96t, 1996-05-15: »In einem solchen Fall könnten nur besondere außergewöhnliche Umstände die Erhöhung des unpfändbaren Betrags gemäß § 292a Z 5 EO über das "Existenzminimum" des § 291a EO hinaus rechtfertigen.«

**Modell:** `grundNach292a` verlangt in der Sicht der Rechtsprechung bei bis zu fünf Unterhaltsberechtigten zusätzlich außergewöhnliche Umstände (Wertung); `erhoehung292a` gibt ohne sie offen (`erhoehung292a_beispiele`). § 292a lautete am 15. 5. 1996 (`NOR12021227`) wie heute, ohne den Schlussteil Satz 2.

### Notwendiger Unterhalt bei der Herabsetzung
**Art:** Ergänzung

**Wortlaut:** § 292b Z 1 EO (`NOR40233794`): „den für Forderungen nach § 291b Abs. 1 geltenden unpfändbaren Freibetrag angemessen herabzusetzen, wenn laufende gesetzliche Unterhaltsforderungen durch die Exekution nicht zur Gänze hereingebracht werden können;“

**Rechtsprechung:** OGH RS0008667, 3Ob46/93; 4Ob79/26k, 2026-09-15: »Dem Verpflichteten hat ein Betrag zu verbleiben, der zur Erhaltung seiner Körperkräfte und seiner geistigen Persönlichkeit notwendig ist.«

**Modell:** `hoeheNach292b` lässt nach dem Wortlaut jede angemessene Herabsetzung zu, nach der Rechtsprechung keine unter den notwendigen Unterhalt (Eingabe); `herabsetzung292b` gibt dann offen (`herabsetzung292b_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚nach freier Überzeugung im Sinn des § 273 ZPO‘ (§ 292 Abs 5 Schlussteil):** nur die Art der Festsetzung oder auch die Voraussetzungen des § 273 Abs 1 ZPO: Lesart `Lesart292` (`sachwert292_beispiele`). Derselbe Ausdruck steht in § 292g Abs 1 Satz 1 (Teil B).
* **‚der hiefür gewährten unpfändbaren Grund- und Steigerungsbetrag‘ (§ 292b Z 2):** gerechnet als Unterhaltsgrundbetrag einer Person und 10 Prozent des Mehrbetrags (`beitrag292b`); liegt die Berechnungsgrundlage nicht über dem Grundbetrag, nur der Teil über den übrigen Grundbeträgen (Annahme). Bei mehr als fünf Personen ist offen, welcher Person nichts gewährt wird: Rahmen (`nichtBeruecksichtigt292b_rahmen`).
* **Bezüge bei einem und bei verschiedenen Drittschuldnern zugleich (§ 292 Abs 1 und 2):** Abs 1 gilt je Drittschuldner für dessen Bezüge, ohne Antrag (`zusammenrechnungAbs1_292`); Abs 2 betrifft nur die Zusammenrechnung über Drittschuldner hinweg und verlangt einen Antrag (`anordnung292`). Hat der Verpflichtete zwei Forderungen gegen einen Drittschuldner und eine gegen einen anderen, rechnet der erste seine beiden Forderungen auch ohne Antrag zusammen (`zusammenrechnung292_beispiele`, `zusammenrechnungAbs1_292_amtswegig`).

## Befunde

Das Modul `Zusammenrechnung292` bildet §§ 292 bis 292e EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 292 Abs 1 (`zusammenrechnungAbs1_292_amtswegig`):** Für alle Bezüge und Drittschuldner ist die Zusammenrechnung durch den Drittschuldner nie ausgeschlossen, auch ohne Antrag und neben Bezügen gegen andere Drittschuldner; zwei sicher einbezogene Geldforderungen gegen ihn sind stets zusammenzurechnen.
* **§ 292 Abs 2 (`anordnung292_ohne_antrag`):** Für alle Bezüge ist die Anordnung der Zusammenrechnung über Drittschuldner hinweg ohne Antrag ausgeschlossen (OGH RS0128694).
* **§ 292 Abs 1 und 2, Sichten (`einbezogen292_enger`):** Für alle Bezüge bezieht die Rechtsprechung nie mehr ein als der Wortlaut.
* **§ 292 Abs 3 mit § 291a (`nebenFreibetrag292_wie_gesamt`):** Für alle Eingaben ergeben der Freibetrag der Forderung mit den Grundbeträgen und der Steigerungsbetrag der anderen Forderung (OGH RS0117508) zusammen den Freibetrag der zusammengerechneten Berechnungsgrundlage, bis auf höchstens einen Cent zu Lasten des Verpflichteten.
* **§ 292 Abs 4 (`sachleistung292_grenzen`, `sachleistung292_ohne_sachwert`):** Für alle Eingaben bleibt von den Geldforderungen höchstens alles und mindestens das Kleinere aus Geld und Mindestbetrag nach § 290c; ohne Sachleistung ist es der Freibetrag von `Existenzminimum.freibetrag`, sobald dieser den Mindestbetrag erreicht.
* **§ 292a (`erhoehung292a_grenzen`):** Für alle Eingaben ist die Erhöhung ohne Antrag ausgeschlossen und bei Gefahr schwerer Schädigung des Gläubigers nie Pflicht.
* **§ 292b Z 1 (`herabsetzung292b_gedeckt`):** Für alle Eingaben besteht keine Pflicht zur Herabsetzung, solange der pfändbare Betrag nach `Unterhaltsexekution.pfaendbar291b` den laufenden Unterhalt deckt.
* **§ 292b Z 2 (`nichtBeruecksichtigt292b_rahmen`):** Für alle Eingaben übersteigt der für eine Person gewährte Betrag nie den Freibetrag, und die Kürzung nie diesen Betrag.
* **§ 292c (`aenderung292c_freibetrag`):** Für alle Eingaben ist ein Beschluss auf Antrag zu ändern, wenn die alten und die neuen Verhältnisse verschiedene Freibeträge ergeben.
* **§ 292d mit § 290a (`erfasst292d_wie_eigener`):** Für alle Eingaben ist vom Anspruch des Dritten genau erfasst, was bei einem eigenen Anspruch des Verpflichteten nach `Forderungen289.grenze290a` pfändbar wäre.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = ‚besteht‘; ‚auf Antrag‘ = notwendige Bedingung (ohne Antrag ‚ausgeschlossen‘), weil § 292 Abs 5 ‚auf Antrag‘ und ‚von Amts wegen‘ gegenüberstellt und OGH RS0128694 ‚nur auf Antrag‘ sagt; ‚ist abzuweisen‘, ‚darf nicht‘ = ‚ausgeschlossen‘; Schweigen = ‚nicht geregelt‘. Pflicht und Höhe getrennt (`Ergebnis292`).
* Beträge in Cent; Richtsatz, Zeitraum, Sonderzahlungen und Unterhaltsberechtigte wie in `Existenzminimum`. Die Rundung der Grundbeträge (Unterhaltsgrundbetrag je Person, 30. Teil auf Cent) ist wie in `Existenzminimum` (Abschnitt ‚Annahmen (Rundung …)‘) fest gewählt; `Freibetrag291a` führt sie als Lesarten und zeigt, dass sie bis 4 Euro (Monat) auseinanderliegen können (`Freibetrag291a.grundbetrag291a_rundung`). An Cent-Grenzen (etwa in `sachleistung292`, `nebenFreibetrag292`, `beitrag292b`, `herabsetzungPflicht292b`) kann das Ergebnis von dieser Wahl abhängen. Wesentliche Grundlage der Lebenshaltung, Unterschreiten, Dringlichkeit, Gefahr, Angemessenheit, Gründe nach § 292a, Vollständigkeit der Kenntnis, Üblichkeit und Unverhältnismäßigkeit sind Wertungen; Antrag, Antragsteller, Drittschuldner, Art, Werte, Leistungen Dritter, Betriebsübergang und Bewilligung sind Tatsachen.
* Unmögliche Eingaben ergeben `none`: mehr führende als Unterhaltsberechtigte (`grundbetraegeHoehe292`, `sachleistung292`, `herabsetzung292b`, `erfasst292d`), keine Unterhaltsberechtigten bei § 292b Z 2.

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Zusammenrechnung292`. Erster Lauf: 239 Mutanten, 207 gültig, 171 getötet, 36 überlebt, 32 ungültig (Fehler in einer Definition). 19 Überlebende waren echt: die Sachleistung in `einbezogenNach292` und in `voraussetzungNach292` (eine Sachleistung allein), `voraussetzung292` (ohne eigenes Beispiel), die Grenzen in `aufteilungPflicht292` (Forderung genau in Höhe der Grundbeträge; offene Zusammenrechnung), in `grundNach292a` (fünf Berechtigte), in `herabsetzungPflicht292b` (alle Berechtigten führen), in `hoeheNach292b` (genau der notwendige Unterhalt) und in `nichtBeruecksichtigt292b` (Lücke von einem Cent und null bei sechs Berechtigten), verneinte Sonderzahlungen in `sachleistung292` (Unterhaltsexekution) und `herabsetzung292b` sowie dort vertauschte Berechnungsgrundlage und Unterhalt, und ein offener Grund in `keinGrund292a`. Seither prüfen die Beispielsätze diese Fälle. Zweiter Lauf: 239 Mutanten, 207 gültig, 190 getötet, 17 überlebt, 32 ungültig. Die 17 Überlebenden sind gleichwertig: vertauschte Argumente von `beide5b` in der damaligen Gesamtfunktion für § 292 Abs 1 und 2, von `Wertung.und` in `grundNach292a` und `entgelt292e` und umgestellte `Wertung.oder` in `grundNach292a` (alle symmetrisch); geänderte Beispieldaten (Beträge von Lohn, Pension, fremder Rente und Wohnung um einen Cent, Drittschuldner der fremden Rente, Beschränkung und fremdes Recht bei der Sachleistung, die stets einbezogen ist) und der Antragsteller in `antragZ292` und `antragE292`. Diese beiden sind nicht gleichwertig im eigentlichen Sinn, sondern zeigen, dass `aufAntrag292` den Antragsteller nicht liest und die Antragsberechtigung nicht prüft (Review, Befund 2); die Berechtigung nach § 292g Abs 3 prüft das Modul Drittschuldner292f, das die Pflicht nach `aufAntrag292` mit ihr verbindet.

Ohne brechenden Mutanten ist nur der private Hilfssatz `beitrag_le292`.

Review-Fix (§ 292 Abs 1 und 2 getrennt: `zusammenrechnungAbs1Nach292`, `zusammenrechnungAbs1_292`, `voraussetzungAbs2Nach292`, `anordnungNach292`, `anordnung292`; Abs 3, 3a und 5 darauf umgestellt: `grundbetraege292`, `aufteilungPflicht292`, `sachwertZ1_292`, `sachwertZ2_292`), Werkzeug mit `-j 1` nur auf diese Definitionen, `aufAntrag292` und die Beispieldaten, Verzeichnis `~/scratch/mut/eo/fix16/Zusammenrechnung292`. Erster Lauf: 83 Mutanten, 63 gültig, 46 getötet, 17 überlebt, 20 ungültig. Zwei Überlebende waren echt: in `sachwertZ1_292` ‚oder‘ statt ‚und‘ und Geld statt Sachleistung (ein Drittschuldner ohne Sachleistung, ohne Antrag); seither prüft sie `sachwert292_beispiele`. Zweiter Lauf: 83 Mutanten, 63 gültig, 48 getötet, 15 überlebt, 20 ungültig. Die 15 Überlebenden sind gleichwertig: vertauschte Argumente von `beide5b` in `zusammenrechnungAbs1_292` und `anordnung292` (symmetrisch), Beträge der Beispielbezüge um einen Cent und Beschränkung und fremdes Recht bei der Sachleistung (stets einbezogen), sowie der Antragsteller in `antragZ292` (siehe oben, Befund 2). `zusammenrechnungAbs1_292` und `anordnung292` haben darum keinen Killer des Werkzeugs, `zusammenrechnungAbs1Nach292` keinen gültigen Mutanten. Handmutanten (Kopien unter `~/scratch/eo/tmp-A16fix/`): `zusammenrechnungAbs1Nach292` mit allen Bezügen statt denen des Drittschuldners bricht `zusammenrechnung292_beispiele`, `zusammenrechnungAbs1_292_amtswegig` und `sachwert292_beispiele`; mit notwendiger Bedingung statt Folge dieselben; `zusammenrechnungAbs1_292` nur in der Sicht des Wortlauts bricht `zusammenrechnung292_beispiele` und `zusammenrechnungAbs1_292_amtswegig`; `anordnung292` nur in der Sicht des Wortlauts bricht `zusammenrechnung292_beispiele`, `grundbetraege292_beispiele` und `aufteilung292_beispiele`.

## Nicht modelliert

* @nicht-modelliert p292e/abs2/satz1: Die Gesichtspunkte der Bemessung sind Ermessen; das angemessene Entgelt ist Eingabe (`bemessung292e` prüft nur die Grenze des Satzes 2).
* @nicht-modelliert p292e/abs2/z1: Gesichtspunkt der Bemessung (Art der Arbeitsleistung), in der Eingabe des Entgelts enthalten.
* @nicht-modelliert p292e/abs2/z2: Gesichtspunkt der Bemessung (Beziehungen zwischen Drittschuldner und Verpflichtetem), in der Eingabe des Entgelts enthalten.
* @nicht-modelliert p292e/abs2/z3: Gesichtspunkt der Bemessung (Leistungsfähigkeit des Drittschuldners), in der Eingabe enthalten; die Grenze der Existenz rechnet `bemessung292e`.
* @nicht-modelliert p292e/abs2/s1/satz1: ‚Rücksicht zu nehmen‘ ist Ermessen ohne Rechenregel.
* Antragsberechtigung, Einvernahme, Kosten und Wirkung der Beschlüsse (§ 292g, Teil B); die Bemessung im Drittschuldnerprozess (OGH RS0066677); das Insolvenz- und Schuldenregulierungsverfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 292, 292a, 292b, 292c, 292d, 292e EO, OGH RS0118249, RS0102757, RS0008667, RS0128694, RS0117508 | `zusammenrechnungAbs1_292_amtswegig`, `anordnung292_ohne_antrag`, `nebenFreibetrag292_wie_gesamt`, `sachleistung292_grenzen`, `erhoehung292a_grenzen`, `herabsetzung292b_gedeckt`, `aenderung292c_freibetrag`, `erfasst292d_wie_eigener`

namespace AustrianLawLean.EO.Zusammenrechnung292

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Existenzminimum (Zeitraum berechnungsgrundlage freibetrag grundbetrag steigerungssatz
  hoechstgrundlage freibetrag_le)
open AustrianLawLean.EO.Unterhaltsexekution (freibetrag291b pfaendbar291b)
open AustrianLawLean.EO.Forderungen289 (Exekution290a Grundbetrag290c Cent290c Leistung290a mindestbetrag290c
  umfang290a grenze290a)

/-! ## Gemeinsame Typen der §§ 292 bis 292c -/

/-- Wer einen Antrag nach §§ 292 bis 292c stellt. Wer dazu berechtigt ist, regelt § 292g Abs 3 (nicht in diesem Modul). -/
inductive Antragsteller292 where
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Ein betreibender Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Der Drittschuldner. -/
  | drittschuldner
  /-- Ein Dritter, der gegen den Verpflichteten einen gesetzlichen Unterhaltsanspruch hat. -/
  | unterhaltsberechtigter
  /-- Ein nachfolgender Gläubiger einer sonstigen Forderung. -/
  | nachfolgenderGlaeubiger
  /-- Ein anderer. -/
  | andere
  deriving DecidableEq, Repr

/-- Worüber das Exekutionsgericht nach §§ 292 bis 292c auf Antrag entscheidet. -/
inductive Gegenstand292 where
  /-- Die Anordnung der Zusammenrechnung bei verschiedenen Drittschuldnern (§ 292 Abs 2). -/
  | zusammenrechnung
  /-- Die Festlegung des Werts der Sachleistungen bei einem Drittschuldner (§ 292 Abs 5 Z 1). -/
  | sachwert
  /-- Die Erhöhung des unpfändbaren Freibetrags (§ 292a, § 292 Abs 3a Satz 4). -/
  | erhoehung
  /-- Die Herabsetzung des unpfändbaren Freibetrags oder der Ausspruch nach § 292b Z 2. -/
  | herabsetzung
  /-- Die Änderung eines Beschlusses, der den Freibetrag festlegt (§ 292c). -/
  | aenderung
  deriving DecidableEq, Repr

/-- Ein Antrag nach §§ 292 bis 292c: worauf er gerichtet ist und wer ihn stellt. -/
structure Antrag292 where
  gegenstand : Gegenstand292
  antragsteller : Antragsteller292
  deriving DecidableEq, Repr

/-- Das Ergebnis einer Entscheidung über Erhöhung, Herabsetzung oder Änderung: ob das Gericht so zu entscheiden hat (Pflicht) und, getrennt davon, ob der festgesetzte Betrag zulässig ist (Höhe). -/
structure Ergebnis292 where
  pflicht : Ausgang
  hoehe : Ausgang
  deriving DecidableEq, Repr

/-- ‚hat auf Antrag‘ (§ 292 Abs 2, Abs 5 Z 1, §§ 292a bis 292c): Liegt ein Antrag auf den Gegenstand vor, besteht die Pflicht, wenn die Voraussetzung vorliegt (`folgeWenn`); ohne Antrag ist die Entscheidung `ausgeschlossen`. Begründung: § 292 Abs 5 stellt ‚auf Antrag‘ (Z 1) und ‚von Amts wegen‘ (Z 2) einander gegenüber; OGH RS0128694 (‚nur auf Antrag‘). Geprüft wird nur, ob ein Antrag auf den Gegenstand vorliegt, nicht wer ihn gestellt hat: Den Antragsteller liest diese Funktion nicht, sie prüft die Antragsberechtigung also nicht. Ob der Antragsteller nach § 292g Abs 3 berechtigt ist, wird im Modul Drittschuldner292f (Teil B) geprüft; dort verbindet eine Brücke die Pflicht nach dieser Funktion mit der Berechtigung.
    * Keine eigene Stelle; Baustein für die Stellen mit ‚auf Antrag‘. -/
def aufAntrag292 (g : Gegenstand292) (antraege : List Antrag292) (voraussetzung : Wertung) : Ausgang :=
  if antraege.any (fun a => decide (a.gegenstand = g)) then folgeWenn voraussetzung else .ausgeschlossen

/-! ## Zusammenrechnung (§ 292 Abs 1 und 2) -/

/-- Ob ein Bezug eine Geldforderung oder ein Anspruch auf eine Sachleistung ist. -/
inductive Art292 where
  | geld
  | sach
  deriving DecidableEq, Repr

/-- Ein Bezug des Verpflichteten: die Nummer des Drittschuldners, die Art, ob eine Geldforderung nach der EO beschränkt pfändbar ist (Wertung; bei einem ausländischen Drittschuldner so beurteilt, als bestünde sie gegen einen inländischen, OGH RS0130360), ob sie nach fremdem Recht unpfändbar ist (Tatsache), und der Betrag (Cent; bei einer Sachleistung ihr Wert). -/
structure Bezug292 where
  drittschuldner : Nat
  art : Art292
  beschraenkt : Wertung
  fremdUnpfaendbar : Bool
  betrag : Nat
  deriving DecidableEq, Repr

/-- **§ 292 Abs 1 und 2 (je Sicht):** Wird der Bezug in die Zusammenrechnung einbezogen? Ein Anspruch auf eine Sachleistung: ja. Eine Geldforderung nach dem Wortlaut, wenn sie beschränkt pfändbar ist; nach der Rechtsprechung zusätzlich nur, wenn sie nicht nach fremdem Recht unpfändbar ist (OGH RS0118249).
    * @key p292/abs1
    * @key p292/abs2 -/
def einbezogenNach292 (s : Sicht5b) (b : Bezug292) : Wertung :=
  match b.art, s with
  | .sach, _ => .ja
  | .geld, .wortlaut => b.beschraenkt
  | .geld, .rechtsprechung => Wertung.und b.beschraenkt (Wertung.ofBool (!b.fremdUnpfaendbar))

/-- **§ 292 Abs 1 und 2 (Voraussetzung, je Sicht):** mehrere (mindestens zwei) einbezogene Geldforderungen oder mindestens eine einbezogene Geldforderung und ein Anspruch auf eine Sachleistung. `ja`, wenn das mit den sicher einbezogenen Geldforderungen erfüllt ist; `offen`, wenn erst mit den offenen; sonst `nein`.
    * @key p292/abs1
    * @key p292/abs2 -/
def voraussetzungNach292 (s : Sicht5b) (bs : List Bezug292) : Wertung :=
  let geld := bs.filter (fun b => b.art = .geld)
  let sicher := (geld.filter (fun b => einbezogenNach292 s b = .ja)).length
  let moeglich := (geld.filter (fun b => einbezogenNach292 s b ≠ .nein)).length
  let sach := (bs.filter (fun b => b.art = .sach)).length
  let erfuellt (k : Nat) : Bool := 2 ≤ k || (1 ≤ k && 1 ≤ sach)
  if erfuellt sicher then .ja else if erfuellt moeglich then .offen else .nein

/-- **§ 292 Abs 1 und 2 (Voraussetzung, beide Sichten):** gleich, dann dieser Wert; sonst `offen`. Gebraucht für § 291d Abs 1 Satz 4 (‚wenn die Voraussetzungen für eine Zusammenrechnung nicht vorliegen‘): erfasst die Voraussetzung nach Abs 1 wie nach Abs 2, gleich ob die Bezüge gegen einen oder verschiedene Drittschuldner bestehen.
    * @key p292/abs1
    * @key p292/abs2 -/
def voraussetzung292 (bs : List Bezug292) : Wertung :=
  let a := voraussetzungNach292 .wortlaut bs
  let b := voraussetzungNach292 .rechtsprechung bs
  if a = b then a else .offen

/-- **§ 292 Abs 1 (je Sicht, je Drittschuldner):** Hat der Drittschuldner (Nummer) die Bezüge des Verpflichteten gegen ihn zusammenzurechnen? Ja, wenn die Voraussetzung (`voraussetzungNach292`) schon mit den Bezügen gegen ihn allein erfüllt ist (`folgeWenn`). Abs 1 verpflichtet den Drittschuldner ohne Antrag; das gilt auch, wenn der Verpflichtete daneben Bezüge gegen andere Drittschuldner hat (die Zusammenrechnung über Drittschuldner hinweg regelt Abs 2, `anordnungNach292`). Ohne die Voraussetzung sagt Abs 1 nichts.
    * @key p292/abs1 -/
def zusammenrechnungAbs1Nach292 (s : Sicht5b) (d : Nat) (bs : List Bezug292) : Ausgang :=
  folgeWenn (voraussetzungNach292 s (bs.filter (fun b => b.drittschuldner = d)))

/-- **§ 292 Abs 1 (beide Sichten, je Drittschuldner):** gleich, dann dieser Ausgang; sonst `offen`. Nie ausgeschlossen, gleich welche Anträge vorliegen (`zusammenrechnungAbs1_292_amtswegig`).
    * @key p292/abs1 -/
def zusammenrechnungAbs1_292 (d : Nat) (bs : List Bezug292) : Ausgang :=
  beide5b (zusammenrechnungAbs1Nach292 .wortlaut d bs) (zusammenrechnungAbs1Nach292 .rechtsprechung d bs)

/-- **§ 292 Abs 2 (Voraussetzung, je Sicht):** Hat der Verpflichtete gegen verschiedene Drittschuldner Bezüge, mit denen die Voraussetzung (`voraussetzungNach292`) erfüllt ist? Die einbezogenen Bezüge müssen die Voraussetzung erfüllen und gegen mindestens zwei verschiedene Drittschuldner bestehen. `ja`, wenn das mit den sicher einbezogenen Bezügen gilt; `offen`, wenn erst mit den möglicherweise einbezogenen; sonst `nein` (etwa wenn alle einbezogenen Bezüge gegen einen Drittschuldner bestehen: dann gilt nur Abs 1).
    * @key p292/abs2 -/
def voraussetzungAbs2Nach292 (s : Sicht5b) (bs : List Bezug292) : Wertung :=
  let sicher := bs.filter (fun b => einbezogenNach292 s b = .ja)
  let moeglich := bs.filter (fun b => einbezogenNach292 s b ≠ .nein)
  let verschieden (xs : List Bezug292) : Bool := xs.any (fun b => xs.any (fun c => b.drittschuldner ≠ c.drittschuldner))
  if voraussetzungNach292 s sicher = .ja && verschieden sicher then .ja
  else if voraussetzungNach292 s moeglich ≠ .nein && verschieden moeglich then .offen
  else .nein

/-- **§ 292 Abs 2 (Pflicht, je Sicht):** Hat das Gericht die Zusammenrechnung über Drittschuldner hinweg anzuordnen? Auf Antrag (`aufAntrag292`), wenn die Voraussetzung des Abs 2 vorliegt (`voraussetzungAbs2Nach292`); ohne Antrag ausgeschlossen. Die Pflicht jedes Drittschuldners nach Abs 1 berührt das nicht (`zusammenrechnungAbs1Nach292`).
    * @key p292/abs2 -/
def anordnungNach292 (s : Sicht5b) (bs : List Bezug292) (antraege : List Antrag292) : Ausgang :=
  aufAntrag292 .zusammenrechnung antraege (voraussetzungAbs2Nach292 s bs)

/-- **§ 292 Abs 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p292/abs2 -/
def anordnung292 (bs : List Bezug292) (antraege : List Antrag292) : Ausgang :=
  beide5b (anordnungNach292 .wortlaut bs antraege) (anordnungNach292 .rechtsprechung bs antraege)

/-! ## Grundbeträge bei verschiedenen Drittschuldnern (§ 292 Abs 3 und 3a) -/

/-- Was das Gericht nach § 292 Abs 3 zu einem Drittschuldner auszusprechen hat: ob es einen Drittschuldner zu bezeichnen hat (Satz 2) und ob die Grundbeträge für die Forderung gegen diesen zu gewähren sind (Satz 1). -/
structure Grundbetraege292 where
  bezeichnung : Ausgang
  fuerForderung : Ausgang
  deriving DecidableEq, Repr

/-- **§ 292 Abs 3:** Bei einer Zusammenrechnung gegen verschiedene Drittschuldner hat das Gericht den Drittschuldner zu bezeichnen, der die Grundbeträge zu gewähren hat; ‚in erster Linie‘ für die Forderung, die die wesentliche Grundlage der Lebenshaltung bildet (Wertung, `folgeWenn`: sonst nicht ausgeschlossen). Ist die Anordnung nach Abs 2 (`anordnung292`) offen, ist beides offen (bei einer Forderung, die nicht die wesentliche Grundlage ist, sagt Satz 1 nichts); ohne Anordnung nach Abs 2 (etwa nur Bezüge gegen einen Drittschuldner) sagt Abs 3 nichts.
    * @key p292/abs3/satz1
    * @key p292/abs3/satz2 -/
def grundbetraege292 (bs : List Bezug292) (antraege : List Antrag292) (wesentlich : Wertung) : Grundbetraege292 :=
  match anordnung292 bs antraege with
  | .besteht => ⟨.besteht, folgeWenn wesentlich⟩
  | .offen => ⟨.offen, if wesentlich = .nein then .nichtGeregelt else .offen⟩
  | _ => ⟨.nichtGeregelt, .nichtGeregelt⟩

/-- **§ 292 Abs 3 mit § 291a Abs 3 (OGH RS0117508):** Der Freibetrag (Cent), den ein Drittschuldner, der nicht die Grundbeträge zu gewähren hat, von seiner Forderung zu belassen hat: der Steigerungsbetrag nach § 291a Abs 3 für den Teil der gesamten Berechnungsgrundlage, der auf seine Forderung entfällt, bis zur Höchstberechnungsgrundlage. Die Berechnungsgrundlagen der Forderung mit den Grundbeträgen und der anderen Forderung sind Eingaben (Cent). Rundung fest wie in `Existenzminimum` (Annahmen im Kopf).
    * @key p292/abs3/satz1 -/
def nebenFreibetrag292 (z : Zeitraum) (r n hauptBg nebenBg : Nat) : Nat :=
  let h := hoechstgrundlage z.schritt (z.basis r)
  (min (hauptBg + nebenBg) h - min hauptBg h) * steigerungssatz n / 100

/-- **§ 292 Abs 3 und 3a (Höhe der Grundbeträge):** Die unpfändbaren Grundbeträge (Cent) für den Auszahlungszeitraum: bei gewöhnlicher Exekution der Grundbetrag nach § 291a Abs 1 und 2 (`Existenzminimum.grundbetrag`), bei einer Exekution wegen Unterhalt 75 Prozent davon mit den Unterhaltsberechtigten, die nicht selbst Exekution führen (§ 291b Abs 2, wie `Unterhaltsexekution.freibetrag291b`). Mehr führende als Berechtigte: `none`.
    * @key p292/abs3a/satz1 -/
def grundbetraegeHoehe292 (e : Exekution290a) (z : Zeitraum) (r : Nat) (s : Bool) (n : Nat) : Option Nat :=
  match e with
  | .gewoehnlich => some (grundbetrag (z.basis r) s n)
  | .unterhalt k => if k ≤ n then some (grundbetrag (z.basis r) s (n - k) * 75 / 100) else none

/-- **§ 292 Abs 3a Satz 1 (Pflicht):** Hat das Gericht die Grundbeträge aufzuteilen und die Teile festzulegen? Ja, wenn das Gericht die Zusammenrechnung gegen verschiedene Drittschuldner anzuordnen hat (`anordnung292`) und keine der Geldforderungen (Beträge der Bezüge der Art Geld) die Grundbeträge übersteigt; ist die Zusammenrechnung offen, offen; sonst sagt Satz 1 nichts. `none` wie `grundbetraegeHoehe292`.
    * @key p292/abs3a/satz1 -/
def aufteilungPflicht292 (bs : List Bezug292) (antraege : List Antrag292) (e : Exekution290a) (z : Zeitraum) (r : Nat)
    (s : Bool) (n : Nat) : Option Ausgang :=
  match grundbetraegeHoehe292 e z r s n with
  | none => none
  | some g =>
    let keine := (bs.filter (fun b => b.art = .geld)).all (fun b => b.betrag ≤ g)
    some (match anordnung292 bs antraege with
      | .besteht => if keine then .besteht else .nichtGeregelt
      | .offen => if keine then .offen else .nichtGeregelt
      | _ => .nichtGeregelt)

/-- **§ 292 Abs 3a Satz 1 (Zulässigkeit):** Ist eine Aufteilung (Teile in Cent je Drittschuldner) zulässig? Nur wenn die Teile zusammen die Grundbeträge ergeben (notwendige Bedingung: ‚aufzuteilen‘); welche Teile das Gericht wählt, sagt das Gesetz nicht. `none` wie `grundbetraegeHoehe292`.
    * @key p292/abs3a/satz1 -/
def aufteilung292 (e : Exekution290a) (z : Zeitraum) (r : Nat) (s : Bool) (n : Nat) (teile : List Nat) : Option Ausgang :=
  (grundbetraegeHoehe292 e z r s n).map (fun g => notwendigeBedingung (Wertung.ofBool (teile.sum = g)))

/-- Was das Gericht nach § 292 Abs 3a Satz 2 und 3 zu tun hat: dem Drittschuldner das Bekanntgeben aufzutragen und neu aufzuteilen. -/
structure Unterschreiten292 where
  auftrag : Ausgang
  neuAufteilung : Ausgang
  deriving DecidableEq, Repr

/-- **§ 292 Abs 3a Satz 2 und 3:** Hat das Gericht die Grundbeträge aufgeteilt (Tatsache) und ist ein Unterschreiten des zu gewährenden Teils zu erwarten (Wertung), hat es dem Drittschuldner aufzutragen, das Unterschreiten bekanntzugeben (`folgeWenn`). Ist ein Unterschreiten bekanntgegeben (Tatsache), hat es ‚sodann‘ von Amts wegen neu aufzuteilen. Ohne Aufteilung sagt Abs 3a nichts.
    * @key p292/abs3a/satz2
    * @key p292/abs3a/satz3 -/
def unterschreiten292 (aufgeteilt : Bool) (erwartet : Wertung) (bekanntgegeben : Bool) : Unterschreiten292 :=
  if aufgeteilt then ⟨folgeWenn erwartet, if bekanntgegeben then .besteht else .nichtGeregelt⟩
  else ⟨.nichtGeregelt, .nichtGeregelt⟩

/-- **§ 292 Abs 3a Satz 4:** Ist über die Erhöhung zugleich mit dem Zusammenrechnungsbeschluss zu entscheiden? Ja, wenn der Verpflichtete eine Erhöhung bei seiner Einvernahme (Tatsache) beantragt und sie wegen zu erwartender Steuermehrbelastungen begehrt (Wertung); sonst sagt Satz 4 nichts.
    * @key p292/abs3a/satz4 -/
def zugleich292 (antraege : List Antrag292) (beiEinvernahme : Bool) (wegenSteuer : Wertung) : Ausgang :=
  if beiEinvernahme && antraege.contains ⟨.erhoehung, .verpflichteter⟩ then folgeWenn wegenSteuer else .nichtGeregelt

/-! ## Sachleistungen (§ 292 Abs 4 und 5) -/

/-- **§ 292 Abs 4:** Der unpfändbare Betrag (Cent), der dem Verpflichteten von den Geldforderungen bleibt, wenn sie mit Sachleistungen zusammengerechnet werden. Der Freibetrag der Gesamtforderung (Berechnungsgrundlage aus Geld und Wert der Sachleistungen abzüglich der Abzüge, über `Existenzminimum.freibetrag` oder `Unterhaltsexekution.freibetrag291b`) vermindert sich um den Wert der Sachleistungen (Satz 1); mindestens bleibt der halbe allgemeine Grundbetrag nach `Forderungen289.mindestbetrag290c` (Satz 2, mit dessen Lesarten); nie mehr als die Geldforderungen. Mehr führende als Berechtigte: `none`. Rundung fest wie in `Existenzminimum` (Annahmen im Kopf).
    * @key p292/abs4/satz1
    * @key p292/abs4/satz2 -/
def sachleistung292 (lg : Grundbetrag290c) (lc : Cent290c) (e : Exekution290a) (z : Zeitraum) (r : Nat) (s : Bool)
    (n geld sachwert abzuege : Nat) : Option Nat :=
  let bg := berechnungsgrundlage z (geld + sachwert) abzuege
  let fertig (f : Nat) (unterhalt : Bool) : Nat :=
    min geld (max (f - sachwert) (mindestbetrag290c lg lc z r s unterhalt))
  match e with
  | .gewoehnlich => some (fertig (freibetrag z r s n bg) false)
  | .unterhalt k => if k ≤ n then some (fertig (freibetrag291b z r s n k bg) true) else none

/-- **§ 292 Abs 5 Satz 1 und Z 1 (Pflicht, je Drittschuldner):** Hat das Exekutionsgericht den Wert der Sachleistungen bei einer Zusammenrechnung nach Abs 1 durch den Drittschuldner (Nummer) festzulegen? Nur wenn gegen ihn eine Sachleistung besteht. ‚auf Antrag‘ (Antrag auf Festlegung des Werts): mit Antrag so weit, wie er nach Abs 1 zusammenzurechnen hat (`zusammenrechnungAbs1_292`); ohne Antrag ausgeschlossen. Ohne Sachleistung gegen ihn sagt Z 1 nichts.
    * @key p292/abs5/satz1
    * @key p292/abs5/z1 -/
def sachwertZ1_292 (d : Nat) (bs : List Bezug292) (antraege : List Antrag292) : Ausgang :=
  if bs.any (fun b => b.drittschuldner = d && b.art = .sach) then
    if antraege.any (fun a => decide (a.gegenstand = .sachwert)) then zusammenrechnungAbs1_292 d bs else .ausgeschlossen
  else .nichtGeregelt

/-- **§ 292 Abs 5 Satz 1 und Z 2 (Pflicht):** Hat das Exekutionsgericht den Wert der Sachleistungen bei einer Zusammenrechnung nach Abs 2 festzulegen? Nur wenn eine Sachleistung besteht; dann von Amts wegen zugleich mit der Anordnung, also so weit, wie die Zusammenrechnung nach Abs 2 anzuordnen ist (`anordnung292`). Ohne Sachleistung sagt Z 2 nichts.
    * @key p292/abs5/satz1
    * @key p292/abs5/z2 -/
def sachwertZ2_292 (bs : List Bezug292) (antraege : List Antrag292) : Ausgang :=
  if bs.any (fun b => b.art = .sach) then anordnung292 bs antraege else .nichtGeregelt

/-- Wie ‚nach freier Überzeugung im Sinn des § 273 ZPO‘ (§ 292 Abs 5 Schlussteil) zu lesen ist (Wortlautfrage, keine Voreinstellung). -/
inductive Lesart292 where
  /-- Verweis nur auf die Art der Festsetzung: das Gericht legt den Wert stets nach freier Überzeugung fest. -/
  | nurArt
  /-- Verweis auch auf die Voraussetzungen des § 273 Abs 1 ZPO (Beweis nicht oder nur mit unverhältnismäßigen Schwierigkeiten zu erbringen). -/
  | mitVoraussetzungen
  deriving DecidableEq, Repr

/-- **§ 292 Abs 5 Schlussteil:** Darf das Gericht den Wert nach freier Überzeugung festlegen? In der Lesart `nurArt` ja; in der Lesart `mitVoraussetzungen` wie `ZPO.Beweisregeln266.betragFreiFestsetzbar` (dem Grunde nach steht die Sachleistung fest) mit der Wertung, ob der Beweis unzumutbar ist. Der gesetzliche Naturalunterhalt ist mit dem Betrag anzusetzen, der in Geld zu leisten wäre (Eingabe des Werts in `Bezug292`).
    * @key p292/abs5/s1 -/
def festlegungFrei292 (l : Lesart292) (beweisUnzumutbar : Wertung) : Ausgang :=
  match l with
  | .nurArt => .besteht
  | .mitVoraussetzungen => AustrianLawLean.ZPO.Beweisregeln266.betragFreiFestsetzbar true beweisUnzumutbar

/-! ## Erhöhung (§ 292a) -/

/-- Die Gründe des § 292a Z 1 bis 5, je eine Wertung: wesentliche Mehrauslagen, unangemessen hohe unvermeidbare Wohnungskosten, besondere berufsbezogene Aufwendungen, Notstand infolge eines Unglücks- oder Todesfalls, besonders umfangreiche gesetzliche Unterhaltspflichten. -/
structure Gruende292a where
  mehrauslagen : Wertung
  wohnungskosten : Wertung
  beruf : Wertung
  notstand : Wertung
  unterhaltspflichten : Wertung
  deriving DecidableEq, Repr

/-- **§ 292a Z 1 bis 5 (je Sicht):** Liegt einer der Gründe vor? Nach dem Wortlaut jede Ziffer wie eingegeben. Nach der Rechtsprechung trägt Z 5 bei Unterhaltspflichten für bis zu fünf Personen nur, wenn besondere außergewöhnliche Umstände vorliegen (Wertung; OGH RS0102757).
    * @key p292a/z1
    * @key p292a/z2
    * @key p292a/z3
    * @key p292a/z4
    * @key p292a/z5 -/
def grundNach292a (s : Sicht5b) (g : Gruende292a) (berechtigte : Nat) (aussergewoehnlich : Wertung) : Wertung :=
  let z5 := match s with
    | .wortlaut => g.unterhaltspflichten
    | .rechtsprechung =>
      if berechtigte ≤ 5 then Wertung.und g.unterhaltspflichten aussergewoehnlich else g.unterhaltspflichten
  Wertung.oder g.mehrauslagen (Wertung.oder g.wohnungskosten (Wertung.oder g.beruf (Wertung.oder g.notstand z5)))

/-- **§ 292a Satz 1 und Schlussteil Satz 1 (Pflicht, je Sicht):** Hat das Gericht den Freibetrag zu erhöhen? Auf Antrag (`aufAntrag292`), wenn es mit Rücksicht auf einen Grund dringend geboten ist (Wertung) und keine Gefahr besteht, dass der betreibende Gläubiger schwer geschädigt werden könnte (Wertung). Besteht die Gefahr, sagt § 292a nichts (kein Umkehrschluss).
    * @key p292a/t1/satz1
    * @key p292a/s1/satz1 -/
def erhoehungNach292a (s : Sicht5b) (antraege : List Antrag292) (g : Gruende292a) (berechtigte : Nat)
    (aussergewoehnlich dringend gefahr : Wertung) : Ausgang :=
  aufAntrag292 .erhoehung antraege
    (Wertung.und (grundNach292a s g berechtigte aussergewoehnlich) (Wertung.und dringend (Wertung.nicht gefahr)))

/-- **§ 292a (beide Sichten, mit Höhe):** Pflicht über beide Sichten (`beide5b`); die Höhe des neuen Freibetrags (Cent) gegenüber dem bisherigen (Cent): nicht höher ist keine Erhöhung (`ausgeschlossen`); sonst ‚angemessen‘ (Wertung, `befugnis`).
    * @key p292a/t1/satz1
    * @key p292a/s1/satz1 -/
def erhoehung292a (antraege : List Antrag292) (g : Gruende292a) (berechtigte : Nat)
    (aussergewoehnlich dringend gefahr : Wertung) (bisher neu : Nat) (angemessen : Wertung) : Ergebnis292 :=
  { pflicht := beide5b (erhoehungNach292a .wortlaut antraege g berechtigte aussergewoehnlich dringend gefahr)
      (erhoehungNach292a .rechtsprechung antraege g berechtigte aussergewoehnlich dringend gefahr)
    hoehe := if neu ≤ bisher then .ausgeschlossen else befugnis angemessen }

/-- **§ 292a Schlussteil Satz 2 und § 292b Schlussteil:** Ist der Beschluss vor Ablauf der Rekursfrist in Vollzug zu setzen? Bei einem stattgebenden Beschluss über eine Erhöhung oder Herabsetzung ja; sonst sagen die Stellen nichts.
    * @key p292a/s1/satz2
    * @key p292b/s1 -/
def vollzugSofort292 (g : Gegenstand292) (stattgebend : Bool) : Ausgang :=
  match g with
  | .erhoehung | .herabsetzung => if stattgebend then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-! ## Herabsetzung (§ 292b) -/

/-- **§ 292b Satz 1 und Z 1 (Pflicht):** Hat das Gericht den Freibetrag für Unterhaltsforderungen herabzusetzen? Auf Antrag, wenn die laufenden gesetzlichen Unterhaltsforderungen (Summe je Zeitraum, Cent) durch die Exekution nicht zur Gänze hereingebracht werden können: der pfändbare Betrag nach `Unterhaltsexekution.pfaendbar291b` liegt darunter. Mehr führende als Berechtigte: `none`. Rundung fest wie in `Existenzminimum` (Annahmen im Kopf).
    * @key p292b/t1/satz1
    * @key p292b/z1 -/
def herabsetzungPflicht292b (antraege : List Antrag292) (z : Zeitraum) (r : Nat) (s : Bool) (n k bg laufend : Nat) :
    Option Ausgang :=
  if k ≤ n then
    some (aufAntrag292 .herabsetzung antraege (Wertung.ofBool (pfaendbar291b z r s n k bg < laufend)))
  else none

/-- **§ 292b Z 1 (Höhe, je Sicht):** Ist der herabgesetzte Freibetrag (Cent) zulässig? Nicht niedriger als der bisherige ist keine Herabsetzung (`ausgeschlossen`); sonst ‚angemessen‘ (Wertung, `befugnis`). Nach der Rechtsprechung muss dem Verpflichteten zudem der notwendige Unterhalt (Cent, Eingabe) bleiben (OGH RS0008667; LG Eisenstadt RES0000069).
    * @key p292b/z1 -/
def hoeheNach292b (s : Sicht5b) (bisher neu notwendig : Nat) (angemessen : Wertung) : Ausgang :=
  if bisher ≤ neu then .ausgeschlossen
  else match s with
    | .wortlaut => befugnis angemessen
    | .rechtsprechung => if neu < notwendig then .ausgeschlossen else befugnis angemessen

/-- **§ 292b Z 1 (Pflicht und Höhe):** Pflicht nach `herabsetzungPflicht292b`, Höhe über beide Sichten (`beide5b`). `none` wie dort.
    * @key p292b/t1/satz1
    * @key p292b/z1 -/
def herabsetzung292b (antraege : List Antrag292) (z : Zeitraum) (r : Nat) (s : Bool) (n k bg laufend : Nat)
    (neu notwendig : Nat) (angemessen : Wertung) : Option Ergebnis292 :=
  (herabsetzungPflicht292b antraege z r s n k bg laufend).map fun p =>
    let bisher := freibetrag291b z r s n k bg
    ⟨p, beide5b (hoeheNach292b .wortlaut bisher neu notwendig angemessen)
      (hoeheNach292b .rechtsprechung bisher neu notwendig angemessen)⟩

/-- **§ 292b Z 2 (Betrag):** Der für eine Unterhaltspflicht gewährte unpfändbare Grund- und Steigerungsbetrag (Cent) bei der Zahl der Unterhaltsberechtigten und der Berechnungsgrundlage (Cent): der Unterhaltsgrundbetrag einer Person (20 Prozent des Richtsatzes des Zeitraums, auf volle Euro abgerundet wie in `Existenzminimum.unterhaltsgrundbetrag`) und 10 Prozent des Mehrbetrags über dem Grundbetrag (§ 291a Abs 3), bis zur Höchstberechnungsgrundlage. Liegt die Berechnungsgrundlage nicht über dem Grundbetrag, ist der Person nur gewährt, was über den übrigen Grundbeträgen liegt (Annahme). Rundung fest wie in `Existenzminimum` (Annahmen im Kopf).
    * @key p292b/z2 -/
def beitrag292b (z : Zeitraum) (r : Nat) (s : Bool) (n bg : Nat) : Nat :=
  let b := z.basis r
  let ugb := Existenzminimum.abrunden 100 (b / 5)
  let g := grundbetrag b s n
  let e := min bg (hoechstgrundlage z.schritt b)
  if e ≤ g then e - (g - ugb) else ugb + (e - g) * 10 / 100

/-- Der Ausspruch nach § 292b Z 2: die Pflicht und der Betrag (Cent), um den der Freibetrag gekürzt wird, als Rahmen (bestimmt, wenn beide Grenzen gleich sind). -/
structure Kuerzung292b where
  pflicht : Ausgang
  mindestens : Nat
  hoechstens : Nat
  deriving DecidableEq, Repr

/-- **§ 292b Satz 1 und Z 2:** Ist auszusprechen, dass eine Unterhaltspflicht nicht zu berücksichtigen ist, und um wie viel? Erreicht die Unterhaltspflicht (Cent) den dafür gewährten Betrag (`beitrag292b`) nicht, auf Antrag ja, ‚soweit‘: gekürzt um den Unterschied. Bei mehr als fünf Berechtigten (§ 291a Abs 2 Z 2 zählt höchstens fünf) ist nicht bestimmt, ob der Person Beträge gewährt werden: Voraussetzung offen, Rahmen von null bis zum Unterschied. Ohne Unterhaltsberechtigte ist die Eingabe unmöglich: `none`.
    * @key p292b/t1/satz1
    * @key p292b/z2 -/
def nichtBeruecksichtigt292b (antraege : List Antrag292) (z : Zeitraum) (r : Nat) (s : Bool) (n bg unterhalt : Nat) :
    Option Kuerzung292b :=
  if n = 0 then none
  else
    let luecke := beitrag292b z r s n bg - unterhalt
    if n ≤ 5 then
      some ⟨aufAntrag292 .herabsetzung antraege (Wertung.ofBool (0 < luecke)), luecke, luecke⟩
    else
      some ⟨aufAntrag292 .herabsetzung antraege (if 0 < luecke then .offen else .nein), 0, luecke⟩

/-- **§ 292b Satz 1 und Z 3:** Hat das Gericht den Freibetrag herabzusetzen, weil der Verpflichtete im Rahmen des Arbeitsverhältnisses Leistungen von Dritten erhält (Tatsache), die nicht von § 290a Abs 2 erfasst werden? Erfasst ist, was `Forderungen289.umfang290a` mit `besteht` gibt (Leistung, im Rahmen des Rechtsverhältnisses geleistet, Vorteil aus der Tätigkeit). Auf Antrag (`aufAntrag292`).
    * @key p292b/t1/satz1
    * @key p292b/z3 -/
def herabsetzungDritte292b (antraege : List Antrag292) (leistungDritter : Bool) (l : Leistung290a)
    (imRahmen vorteilAusTaetigkeit : Bool) : Ausgang :=
  aufAntrag292 .herabsetzung antraege
    (Wertung.ofBool (leistungDritter && decide (umfang290a l imRahmen vorteilAusTaetigkeit ≠ .besteht)))

/-! ## Änderung (§ 292c) -/

/-- Die für die Berechnung des Freibetrags maßgebenden Verhältnisse: Auszahlungszeitraum, Richtsatz (Cent), ob Sonderzahlungen bezogen werden, Zahl der Unterhaltsberechtigten. -/
structure Verhaeltnisse292 where
  zeitraum : Zeitraum
  richtsatz : Nat
  sonderzahlungen : Bool
  unterhaltspflichten : Nat
  deriving DecidableEq, Repr

/-- **§ 292c (Freibetrag):** Der Freibetrag (Cent) bei diesen Verhältnissen und der Berechnungsgrundlage (Cent), über `Existenzminimum.freibetrag`. Rundung fest wie in `Existenzminimum` (Annahmen im Kopf). -/
def freibetrag292c (v : Verhaeltnisse292) (bg : Nat) : Nat :=
  freibetrag v.zeitraum v.richtsatz v.sonderzahlungen v.unterhaltspflichten bg

/-- **§ 292c (Pflicht):** Hat das Gericht den Beschluss, der den Freibetrag festlegt, zu ändern? Auf Antrag (`aufAntrag292`), wenn sich die Verhältnisse seit der Beschlussfassung geändert haben (Z 1: die bei der Beschlussfassung zugrunde gelegten Verhältnisse und die jetzigen sind verschieden) oder sie dem Gericht bei der Beschlussfassung nicht vollständig bekannt waren (Z 2, Wertung).
    * @key p292c/t1/satz1
    * @key p292c/z1
    * @key p292c/z2 -/
def aenderung292c (antraege : List Antrag292) (beschluss jetzt : Verhaeltnisse292) (vollstaendigBekannt : Wertung) :
    Ausgang :=
  aufAntrag292 .aenderung antraege
    (Wertung.oder (Wertung.ofBool (decide (beschluss ≠ jetzt))) (Wertung.nicht vollstaendigBekannt))

/-! ## Lohnschiebung (§ 292d) -/

/-- Die Voraussetzungen des § 292d Z 1 bis 3, je eine Tatsache. -/
structure Lohnschiebung292d where
  arbeitsleistungen : Bool
  entgeltAnDritten : Bool
  pfaendungBewilligt : Bool
  deriving DecidableEq, Repr

/-- **§ 292d Satz 1, Z 1 bis 3 und Schlussteil Satz 1 und 3:** Erstrecken sich die Wirkungen des Pfandrechts auf den Anspruch des Dritten, und ist die Exekutionsbewilligung mit dem Verfügungsverbot auch dem Drittberechtigten zuzustellen? Ja, wenn Z 1 bis 3 vorliegen; sonst sagt § 292d nichts.
    * @key p292d/t1/satz1
    * @key p292d/z1
    * @key p292d/z2
    * @key p292d/z3
    * @key p292d/s1/satz1
    * @key p292d/s1/satz3 -/
def erstreckung292d (l : Lohnschiebung292d) : Ausgang :=
  if l.arbeitsleistungen && l.entgeltAnDritten && l.pfaendungBewilligt then .besteht else .nichtGeregelt

/-- **§ 292d Schlussteil Satz 2:** Wie viel (Cent) vom Anspruch des Dritten erfasst ist: so, als ob er dem Verpflichteten zustünde, also der pfändbare Betrag nach `Forderungen289.grenze290a` mit den Verhältnissen des Verpflichteten und der Berechnungsgrundlage aus dem Anspruch (Cent) und den Abzügen (Cent). Ohne Erstreckung nichts. `none` wie `grenze290a`.
    * @key p292d/s1/satz2 -/
def erfasst292d (l : Lohnschiebung292d) (e : Exekution290a) (z : Zeitraum) (r : Nat) (s : Bool)
    (n anspruch abzuege : Nat) : Option Nat :=
  if erstreckung292d l = .besteht then grenze290a e z r s n (berechnungsgrundlage z anspruch abzuege) else some 0

/-! ## Lohnverschleierung (§ 292e) -/

/-- **§ 292e Abs 1:** Gilt im Verhältnis des betreibenden Gläubigers zum Drittschuldner ein angemessenes Entgelt als geschuldet? Ja, wenn der Verpflichtete in einem ständigen Verhältnis (Tatsache) Arbeitsleistungen erbringt, die nach Art und Umfang üblicherweise vergütet werden (Wertung; gelegentliche Mithilfe im Rahmen der ehelichen Beistandspflicht nicht, OGH RS0112030), ohne oder gegen eine unverhältnismäßig geringe Gegenleistung (Wertung); sonst sagt Abs 1 nichts.
    * @key p292e/abs1 -/
def entgelt292e (staendig : Bool) (ueblich gering : Wertung) : Ausgang :=
  folgeWenn (Wertung.und (Wertung.ofBool staendig) (Wertung.und ueblich gering))

/-- **§ 292e Abs 2 Schlussteil Satz 2:** Ist ein bemessenes Entgelt (Cent) zulässig? Übersteigt es den Betrag, den der Drittschuldner ohne Beeinträchtigung seiner wirtschaftlichen Existenz tragen kann (Cent, Eingabe), nicht (`ausgeschlossen`); sonst sagt Satz 2 nichts.
    * @key p292e/abs2/s1/satz2 -/
def bemessung292e (entgelt tragbar : Nat) : Ausgang :=
  if tragbar < entgelt then .ausgeschlossen else .nichtGeregelt

/-- **§ 292e Abs 2 Schlussteil Satz 3:** Gilt das Entgelt an einem Tag als vereinbart? Bei einem Betriebsübergang ab dessen Zeitpunkt (Kalendertag); davor sagt Satz 3 nichts.
    * @key p292e/abs2/s1/satz3 -/
def vereinbart292e (uebergang tag : KalenderTag) : Ausgang :=
  if uebergang.val.toTag ≤ tag.val.toTag then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- Bezüge für die Beispiele: Lohn und Dienstwohnung beim Drittschuldner 1, ein zweiter Lohn beim Drittschuldner 1, eine Pension und eine nach fremdem Recht unpfändbare Rente beim Drittschuldner 2; ein Antrag auf Zusammenrechnung eines betreibenden Gläubigers. -/
private def lohn292 : Bezug292 := ⟨1, .geld, .ja, false, 150000⟩
private def zweitlohn292 : Bezug292 := ⟨1, .geld, .ja, false, 40000⟩
private def pension292 : Bezug292 := ⟨2, .geld, .ja, false, 90000⟩
private def auslandsrente292 : Bezug292 := ⟨2, .geld, .ja, true, 90000⟩
private def wohnung292 : Bezug292 := ⟨1, .sach, .ja, false, 30000⟩
private def antragZ292 : List Antrag292 := [⟨.zusammenrechnung, .betreibenderGlaeubiger⟩]

/-- **§ 292 Abs 1 und 2 (Beispiele):** Lohn und Dienstwohnung beim selben Drittschuldner: er hat zusammenzurechnen, ohne Antrag (Abs 1); eine Anordnung nach Abs 2 gibt es dafür nicht. Lohn und Pension bei verschiedenen Drittschuldnern: mit Antrag anzuordnen, ohne Antrag ausgeschlossen (OGH RS0128694); keiner der beiden hat nach Abs 1 etwas zusammenzurechnen. Gemischte Bezüge (zwei Löhne beim Drittschuldner 1, eine Pension beim Drittschuldner 2): Drittschuldner 1 hat seine beiden Löhne nach Abs 1 auch ohne Antrag zusammenzurechnen; die Anordnung über beide Drittschuldner hinweg ist ohne Antrag ausgeschlossen, mit Antrag anzuordnen; Drittschuldner 2 allein: nichts. Eine Geldforderung beim einen und eine Sachleistung beim anderen Drittschuldner: auf Antrag anzuordnen. Eine nach fremdem Recht unpfändbare Rente: nach dem Wortlaut einbezogen, nach der Rechtsprechung nicht (OGH RS0118249), zusammen offen. Eine Geldforderung oder eine Sachleistung allein: § 292 sagt nichts; eine offene Beschränkung: offen, bei Abs 1 wie bei Abs 2 (auch wenn erst sie einen zweiten Drittschuldner bringt). Eine Sachleistung ist stets einbezogen. Die Voraussetzung über beide Sichten (`voraussetzung292`): bei Lohn und Pension ja, mit der fremden Rente offen, beim Lohn allein nein. -/
theorem zusammenrechnung292_beispiele :
    zusammenrechnungAbs1_292 1 [lohn292, wohnung292] = .besteht ∧
    anordnung292 [lohn292, wohnung292] antragZ292 = .nichtGeregelt ∧
    anordnung292 [lohn292, pension292] antragZ292 = .besteht ∧
    anordnung292 [lohn292, pension292] [] = .ausgeschlossen ∧
    zusammenrechnungAbs1_292 1 [lohn292, pension292] = .nichtGeregelt ∧
    zusammenrechnungAbs1_292 1 [lohn292, zweitlohn292, pension292] = .besteht ∧
    anordnung292 [lohn292, zweitlohn292, pension292] [] = .ausgeschlossen ∧
    anordnung292 [lohn292, zweitlohn292, pension292] antragZ292 = .besteht ∧
    zusammenrechnungAbs1_292 2 [lohn292, zweitlohn292, pension292] = .nichtGeregelt ∧
    anordnung292 [lohn292, { wohnung292 with drittschuldner := 2 }] antragZ292 = .besteht ∧
    anordnung292 [lohn292, auslandsrente292] antragZ292 = .offen ∧
    anordnungNach292 .wortlaut [lohn292, auslandsrente292] antragZ292 = .besteht ∧
    anordnungNach292 .rechtsprechung [lohn292, auslandsrente292] antragZ292 = .nichtGeregelt ∧
    zusammenrechnungAbs1_292 2 [auslandsrente292, { auslandsrente292 with betrag := 1 }] = .offen ∧
    anordnung292 [lohn292] antragZ292 = .nichtGeregelt ∧
    zusammenrechnungAbs1_292 1 [lohn292] = .nichtGeregelt ∧
    anordnung292 [lohn292, { pension292 with beschraenkt := .offen }] antragZ292 = .offen ∧
    anordnung292 [lohn292, zweitlohn292, { pension292 with beschraenkt := .offen }] antragZ292 = .offen ∧
    zusammenrechnungAbs1_292 1 [lohn292, { zweitlohn292 with beschraenkt := .offen }] = .offen ∧
    anordnung292 [lohn292, { pension292 with beschraenkt := .nein }] antragZ292 = .nichtGeregelt ∧
    zusammenrechnungAbs1_292 1 [wohnung292] = .nichtGeregelt ∧
    anordnung292 [wohnung292, { wohnung292 with drittschuldner := 2 }] antragZ292 = .nichtGeregelt ∧
    einbezogenNach292 .wortlaut wohnung292 = .ja ∧
    einbezogenNach292 .rechtsprechung { wohnung292 with beschraenkt := .nein, fremdUnpfaendbar := true } = .ja ∧
    voraussetzung292 [lohn292, pension292] = .ja ∧ voraussetzung292 [lohn292, auslandsrente292] = .offen ∧
    voraussetzung292 [lohn292] = .nein := by
  decide

/-- **§ 292 Abs 2 (für alle Bezüge):** Ohne Antrag auf Zusammenrechnung ist die Anordnung über Drittschuldner hinweg stets ausgeschlossen. -/
theorem anordnung292_ohne_antrag (bs : List Bezug292) (antraege : List Antrag292)
    (ha : antraege.all (fun a => decide (a.gegenstand ≠ .zusammenrechnung)) = true) :
    anordnung292 bs antraege = .ausgeschlossen := by
  have h : antraege.any (fun a => decide (a.gegenstand = .zusammenrechnung)) = false := by
    rw [List.all_eq_true] at ha
    rw [Bool.eq_false_iff]
    intro hc
    rw [List.any_eq_true] at hc
    obtain ⟨a, ha1, ha2⟩ := hc
    have := ha a ha1
    simp_all
  simp [anordnung292, anordnungNach292, aufAntrag292, h, beide5b]

/-- **§ 292 Abs 1 und 2 (Sichten, für alle Bezüge):** Die Rechtsprechung bezieht nie mehr ein als der Wortlaut: Ist ein Bezug nach dem Wortlaut nicht einbezogen, dann auch nach der Rechtsprechung nicht; ist er nach der Rechtsprechung einbezogen, dann auch nach dem Wortlaut. -/
theorem einbezogen292_enger (b : Bezug292) :
    (einbezogenNach292 .wortlaut b = .nein → einbezogenNach292 .rechtsprechung b = .nein) ∧
    (einbezogenNach292 .rechtsprechung b = .ja → einbezogenNach292 .wortlaut b = .ja) := by
  rcases b with ⟨d, a, w, f, x⟩
  cases a <;> cases w <;> cases f <;> simp [einbezogenNach292, Wertung.und, Wertung.ofBool]

/-- **§ 292 Abs 1 (für alle Bezüge und Drittschuldner):** Die Zusammenrechnung durch den Drittschuldner ist nie ausgeschlossen; die Funktion fragt nach keinem Antrag, gleich ob der Verpflichtete daneben Bezüge gegen andere Drittschuldner hat. Hat der Verpflichtete gegen den Drittschuldner zwei Geldforderungen, die schon nach der Rechtsprechung sicher einbezogen sind, hat der Drittschuldner sie zusammenzurechnen. -/
theorem zusammenrechnungAbs1_292_amtswegig (d : Nat) (bs : List Bezug292) :
    zusammenrechnungAbs1_292 d bs ≠ .ausgeschlossen ∧
    (2 ≤ (bs.filter (fun b => b.drittschuldner = d && b.art = .geld &&
        einbezogenNach292 .rechtsprechung b = .ja)).length →
      zusammenrechnungAbs1_292 d bs = .besteht) := by
  constructor
  · simp only [zusammenrechnungAbs1_292, zusammenrechnungAbs1Nach292]
    generalize voraussetzungNach292 .wortlaut _ = a
    generalize voraussetzungNach292 .rechtsprechung _ = b
    cases a <;> cases b <;> decide
  · intro h
    have hs : ∀ s : Sicht5b, voraussetzungNach292 s (bs.filter (fun b => b.drittschuldner = d)) = .ja := by
      intro s
      have hsub : (bs.filter (fun b => b.drittschuldner = d && b.art = .geld &&
          einbezogenNach292 .rechtsprechung b = .ja)).Sublist
          (((bs.filter (fun b => b.drittschuldner = d)).filter (fun b => b.art = .geld)).filter
            (fun b => einbezogenNach292 s b = .ja)) := by
        rw [List.filter_filter, List.filter_filter]
        have e : bs.filter (fun b => b.drittschuldner = d && b.art = .geld &&
            einbezogenNach292 .rechtsprechung b = .ja) =
            (bs.filter (fun b => einbezogenNach292 s b = .ja && b.art = .geld && b.drittschuldner = d)).filter
              (fun b => b.drittschuldner = d && b.art = .geld && einbezogenNach292 .rechtsprechung b = .ja) := by
          rw [List.filter_filter]
          apply List.filter_congr
          intro b _
          have key : einbezogenNach292 .rechtsprechung b = .ja → einbezogenNach292 s b = .ja := by
            cases s
            · exact (einbezogen292_enger b).2
            · exact id
          by_cases h1 : b.drittschuldner = d <;> by_cases h2 : b.art = .geld <;>
            by_cases h3 : einbezogenNach292 .rechtsprechung b = .ja <;> by_cases h4 : einbezogenNach292 s b = .ja <;>
            simp_all
        rw [e]
        exact List.filter_sublist
      have hl := hsub.length_le
      have h2 : (2 ≤ (((bs.filter (fun b => b.drittschuldner = d)).filter (fun b => b.art = .geld)).filter
          (fun b => einbezogenNach292 s b = .ja)).length) := by omega
      simp only [voraussetzungNach292]
      split
      · rfl
      · rename_i hc
        exfalso; apply hc
        simp only [Bool.or_eq_true, decide_eq_true_eq]
        exact Or.inl h2
    simp [zusammenrechnungAbs1_292, zusammenrechnungAbs1Nach292, hs, folgeWenn, beide5b]

/-- **§ 292 Abs 3 (Beispiele):** Lohn und Pension, angeordnet: der Drittschuldner ist zu bezeichnen, die Grundbeträge sind für die wesentliche Grundlage der Lebenshaltung zu gewähren; für eine andere Forderung sagt Satz 1 nichts. Ohne Antrag oder bei einem Drittschuldner sagt Abs 3 nichts; ist die Zusammenrechnung offen, ist beides offen. -/
theorem grundbetraege292_beispiele :
    grundbetraege292 [lohn292, pension292] antragZ292 .ja = ⟨.besteht, .besteht⟩ ∧
    grundbetraege292 [lohn292, pension292] antragZ292 .nein = ⟨.besteht, .nichtGeregelt⟩ ∧
    grundbetraege292 [lohn292, pension292] [] .ja = ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    grundbetraege292 [lohn292, wohnung292] [] .ja = ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    grundbetraege292 [lohn292, auslandsrente292] antragZ292 .ja = ⟨.offen, .offen⟩ ∧
    grundbetraege292 [lohn292, auslandsrente292] antragZ292 .nein = ⟨.offen, .nichtGeregelt⟩ := by
  decide

/-- **§ 292 Abs 3 mit § 291a Abs 3 (für alle Eingaben):** Gewährt die erste Forderung mindestens die Grundbeträge, ergeben ihr Freibetrag und der Freibetrag der zweiten Forderung nach `nebenFreibetrag292` zusammen den Freibetrag der zusammengerechneten Berechnungsgrundlage, bis auf höchstens einen Cent Rundung zu Lasten des Verpflichteten. -/
theorem nebenFreibetrag292_wie_gesamt (z : Zeitraum) (r : Nat) (s : Bool) (n h x : Nat)
    (hg : grundbetrag (z.basis r) s n ≤ h) :
    freibetrag z r s n h + nebenFreibetrag292 z r n h x ≤ freibetrag z r s n (h + x) ∧
    freibetrag z r s n (h + x) ≤ freibetrag z r s n h + nebenFreibetrag292 z r n h x + 1 := by
  simp only [freibetrag, Existenzminimum.freibetragAus, nebenFreibetrag292]
  generalize grundbetrag (z.basis r) s n = g at *
  generalize hoechstgrundlage z.schritt (z.basis r) = H
  generalize steigerungssatz n = k
  by_cases c1 : min h H ≤ g <;> by_cases c2 : min (h + x) H ≤ g <;> simp only [c1, c2, ↓reduceIte]
  · have hd : min (h + x) H - min h H = 0 := by omega
    rw [hd]; simp; omega
  · have he : min h H = g := by omega
    rw [he]; omega
  · omega
  · have hs : (min (h + x) H - g) * k = (min h H - g) * k + (min (h + x) H - min h H) * k := by
      rw [← Nat.add_mul]; congr 1; omega
    rw [hs]
    generalize (min h H - g) * k = a
    generalize (min (h + x) H - min h H) * k = b
    omega

/-- **§ 292 Abs 3 (Beispiel, Richtsatz 2026, Monat, ohne Unterhaltspflichten, mit Sonderzahlungen):** Lohn 1 500 Euro (Freibetrag 1 365,60 Euro), Pension 900 Euro bei einem anderen Drittschuldner: dort bleiben 30 Prozent, 270 Euro; zusammen 1 635,60 Euro wie der Freibetrag von 2 400 Euro. -/
theorem nebenFreibetrag292_beispiel :
    freibetrag .monat Existenzminimum.richtsatz2026 true 0 150000 = 136560 ∧
    nebenFreibetrag292 .monat Existenzminimum.richtsatz2026 0 150000 90000 = 27000 ∧
    freibetrag .monat Existenzminimum.richtsatz2026 true 0 240000 = 163560 := by
  decide

/-- **§ 292 Abs 3a (Beispiele, Richtsatz 2026, Monat, mit Sonderzahlungen, ohne Unterhaltspflichten: Grundbeträge 1 308 Euro):** Zwei Pensionen von 900 und 800 Euro bei verschiedenen Drittschuldnern, angeordnet: aufzuteilen; übersteigt eine die Grundbeträge (Lohn 1 500 Euro), sagt Satz 1 nichts. Eine Pension von genau 1 308 Euro übersteigt sie nicht. Ist die Zusammenrechnung offen (fremde Rente), ist die Aufteilung offen, außer eine Forderung übersteigt die Grundbeträge. Teile von 700 und 608 Euro: zulässig (nicht geregelt), 700 und 600 Euro: ausgeschlossen. Bei Unterhaltsexekution 75 Prozent (981 Euro); mehr führende als Berechtigte: `none`. -/
theorem aufteilung292_beispiele :
    grundbetraegeHoehe292 .gewoehnlich .monat Existenzminimum.richtsatz2026 true 0 = some 130800 ∧
    grundbetraegeHoehe292 (.unterhalt 1) .monat Existenzminimum.richtsatz2026 true 1 = some 98100 ∧
    grundbetraegeHoehe292 (.unterhalt 2) .monat Existenzminimum.richtsatz2026 true 1 = none ∧
    aufteilungPflicht292 [pension292, { pension292 with drittschuldner := 3, betrag := 80000 }] antragZ292 .gewoehnlich
      .monat Existenzminimum.richtsatz2026 true 0 = some .besteht ∧
    aufteilungPflicht292 [lohn292, pension292] antragZ292 .gewoehnlich .monat Existenzminimum.richtsatz2026 true 0 =
      some .nichtGeregelt ∧
    aufteilungPflicht292 [pension292, { pension292 with drittschuldner := 3, betrag := 80000 }] [] .gewoehnlich
      .monat Existenzminimum.richtsatz2026 true 0 = some .nichtGeregelt ∧
    aufteilung292 .gewoehnlich .monat Existenzminimum.richtsatz2026 true 0 [70000, 60800] = some .nichtGeregelt ∧
    aufteilung292 .gewoehnlich .monat Existenzminimum.richtsatz2026 true 0 [70000, 60000] = some .ausgeschlossen ∧
    aufteilungPflicht292 [pension292, { pension292 with drittschuldner := 3, betrag := 130800 }] antragZ292 .gewoehnlich
      .monat Existenzminimum.richtsatz2026 true 0 = some .besteht ∧
    aufteilungPflicht292 [pension292, { auslandsrente292 with drittschuldner := 3 }] antragZ292 .gewoehnlich
      .monat Existenzminimum.richtsatz2026 true 0 = some .offen ∧
    aufteilungPflicht292 [lohn292, auslandsrente292] antragZ292 .gewoehnlich
      .monat Existenzminimum.richtsatz2026 true 0 = some .nichtGeregelt := by
  decide

/-- **§ 292 Abs 3a Satz 2 bis 4 (Beispiele):** Nach der Aufteilung bei erwartetem Unterschreiten: Auftrag; nach Bekanntgabe: neu aufteilen; ohne Aufteilung nichts. Antrag des Verpflichteten bei der Einvernahme wegen Steuer: zugleich zu entscheiden; Antrag eines Gläubigers oder außerhalb der Einvernahme: nicht geregelt. -/
theorem unterschreiten292_beispiele :
    unterschreiten292 true .ja false = ⟨.besteht, .nichtGeregelt⟩ ∧
    unterschreiten292 true .offen true = ⟨.offen, .besteht⟩ ∧
    unterschreiten292 false .ja true = ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    zugleich292 [⟨.erhoehung, .verpflichteter⟩] true .ja = .besteht ∧
    zugleich292 [⟨.erhoehung, .verpflichteter⟩] true .offen = .offen ∧
    zugleich292 [⟨.erhoehung, .betreibenderGlaeubiger⟩] true .ja = .nichtGeregelt ∧
    zugleich292 [⟨.erhoehung, .verpflichteter⟩] false .ja = .nichtGeregelt := by
  decide

/-- **§ 292 Abs 4 (für alle Eingaben):** Der unpfändbare Betrag übersteigt nie die Geldforderungen und ist nie kleiner als das Kleinere aus Geldforderungen und Mindestbetrag. -/
theorem sachleistung292_grenzen (lg : Grundbetrag290c) (lc : Cent290c) (e : Exekution290a) (z : Zeitraum) (r : Nat)
    (s : Bool) (n geld sachwert abzuege x : Nat) (h : sachleistung292 lg lc e z r s n geld sachwert abzuege = some x) :
    x ≤ geld ∧ min geld (mindestbetrag290c lg lc z r s (decide (e ≠ .gewoehnlich))) ≤ x := by
  cases e with
  | gewoehnlich =>
    simp only [sachleistung292, Option.some.injEq] at h
    subst h
    simp only [ne_eq, not_true_eq_false, decide_false]
    omega
  | unterhalt k =>
    simp only [sachleistung292] at h
    split at h
    · simp only [Option.some.injEq] at h
      subst h
      simp only [ne_eq, reduceCtorEq, not_false_eq_true, decide_true]
      omega
    · exact absurd h (by simp)

/-- **§ 292 Abs 4 mit `Existenzminimum` (für alle Eingaben):** Ohne Sachleistung (Wert null) ergibt die Rechnung bei gewöhnlicher Exekution den Freibetrag nach `Existenzminimum.freibetrag`, sobald dieser den Mindestbetrag erreicht. -/
theorem sachleistung292_ohne_sachwert (lg : Grundbetrag290c) (lc : Cent290c) (z : Zeitraum) (r : Nat) (s : Bool)
    (n geld abzuege : Nat)
    (hm : mindestbetrag290c lg lc z r s false ≤ freibetrag z r s n (berechnungsgrundlage z geld abzuege)) :
    sachleistung292 lg lc .gewoehnlich z r s n geld 0 abzuege =
      some (freibetrag z r s n (berechnungsgrundlage z geld abzuege)) := by
  have h1 := freibetrag_le z r s n (berechnungsgrundlage z geld abzuege)
  have h2 : berechnungsgrundlage z geld abzuege ≤ geld := by
    unfold berechnungsgrundlage Existenzminimum.abrunden
    have := Nat.div_mul_le_self (geld - abzuege) z.schritt
    omega
  simp only [sachleistung292, Nat.add_zero, Nat.sub_zero, Option.some.injEq]
  omega

/-- **§ 292 Abs 4 (Beispiele, Richtsatz 2026, Monat, mit Sonderzahlungen, ohne Unterhaltspflichten):** Lohn 1 500 Euro und Dienstwohnung im Wert von 300 Euro: Freibetrag aus 1 800 Euro 1 455,60 Euro, abzüglich 300 Euro bleiben 1 155,60 Euro. Lohn 900 Euro und Kost und Wohnung von 800 Euro: Freibetrag 1 425,60 Euro, abzüglich 800 Euro wären 625,60 Euro, mindestens bleibt der halbe allgemeine Grundbetrag, 654 Euro. Bei Unterhaltsexekution (ein Berechtigter, der führt): 75 Prozent, 1 069,20 Euro, abzüglich 800 Euro, mindestens 490,50 Euro; Lohn 1 500 Euro und Wohnung 300 Euro: 791,70 Euro. -/
theorem sachleistung292_beispiele :
    sachleistung292 .abs1 .abwaerts .gewoehnlich .monat Existenzminimum.richtsatz2026 true 0 150000 30000 0 =
      some 115560 ∧
    sachleistung292 .abs1 .abwaerts .gewoehnlich .monat Existenzminimum.richtsatz2026 true 0 90000 80000 0 =
      some 65400 ∧
    sachleistung292 .abs1 .abwaerts (.unterhalt 1) .monat Existenzminimum.richtsatz2026 true 1 90000 80000 0 =
      some 49050 ∧
    sachleistung292 .abs1 .abwaerts (.unterhalt 2) .monat Existenzminimum.richtsatz2026 true 1 90000 80000 0 = none ∧
    sachleistung292 .abs1 .abwaerts .gewoehnlich .monat Existenzminimum.richtsatz2026 true 0 50000 80000 0 =
      some 50000 ∧
    sachleistung292 .abs1 .abwaerts (.unterhalt 1) .monat Existenzminimum.richtsatz2026 true 1 150000 30000 0 =
      some 79170 := by
  decide

/-- **§ 292 Abs 5 (Beispiele):** Lohn und Dienstwohnung beim selben Drittschuldner: auf Antrag festzulegen (Z 1), ohne Antrag ausgeschlossen; für einen Drittschuldner ohne Sachleistung sagt Z 1 nichts, auch ohne Antrag. Lohn und Sachleistung bei verschiedenen Drittschuldnern: mit dem Antrag auf Zusammenrechnung von Amts wegen (Z 2), ohne ihn ausgeschlossen. Ohne Sachleistung sagt Z 2 nichts. Freie Überzeugung je Lesart. -/
theorem sachwert292_beispiele :
    sachwertZ1_292 1 [lohn292, wohnung292] [⟨.sachwert, .drittschuldner⟩] = .besteht ∧
    sachwertZ1_292 1 [lohn292, wohnung292] [] = .ausgeschlossen ∧
    sachwertZ1_292 2 [lohn292, wohnung292] [⟨.sachwert, .drittschuldner⟩] = .nichtGeregelt ∧
    sachwertZ1_292 1 [lohn292, { wohnung292 with drittschuldner := 2 }] [] = .nichtGeregelt ∧
    sachwertZ1_292 1 [lohn292, { wohnung292 with drittschuldner := 2 }] [⟨.sachwert, .drittschuldner⟩] =
      .nichtGeregelt ∧
    sachwertZ1_292 2 [lohn292, { wohnung292 with drittschuldner := 2 }] [⟨.sachwert, .drittschuldner⟩] =
      .nichtGeregelt ∧
    sachwertZ2_292 [lohn292, { wohnung292 with drittschuldner := 2 }] antragZ292 = .besteht ∧
    sachwertZ2_292 [lohn292, { wohnung292 with drittschuldner := 2 }] [] = .ausgeschlossen ∧
    sachwertZ2_292 [lohn292, wohnung292] antragZ292 = .nichtGeregelt ∧
    sachwertZ2_292 [lohn292, pension292] antragZ292 = .nichtGeregelt ∧
    festlegungFrei292 .nurArt .nein = .besteht ∧
    festlegungFrei292 .mitVoraussetzungen .nein = .ausgeschlossen ∧
    festlegungFrei292 .mitVoraussetzungen .ja = .besteht ∧
    festlegungFrei292 .mitVoraussetzungen .offen = .offen := by
  decide

private def keinGrund292a : Gruende292a := ⟨.nein, .nein, .nein, .nein, .nein⟩
private def antragE292 : List Antrag292 := [⟨.erhoehung, .verpflichteter⟩]

/-- **§ 292a (Beispiele):** Krankheit, dringend, keine Gefahr: auf Antrag zu erhöhen; ohne Antrag ausgeschlossen; bei Gefahr sagt § 292a nichts. Ohne Grund: nichts. Unterhalt für vier oder fünf Personen ohne außergewöhnliche Umstände: nach dem Wortlaut zu erhöhen, nach der Rechtsprechung nicht (OGH RS0102757), zusammen offen; für sechs Personen beide ja. Höhe: nicht höher ausgeschlossen, angemessen zulässig. Vollzug vor Ablauf der Rekursfrist bei stattgebender Erhöhung und Herabsetzung. -/
theorem erhoehung292a_beispiele :
    erhoehung292a antragE292 { keinGrund292a with mehrauslagen := .ja } 0 .nein .ja .nein 130800 150000 .ja =
      ⟨.besteht, .besteht⟩ ∧
    erhoehung292a [] { keinGrund292a with mehrauslagen := .ja } 0 .nein .ja .nein 130800 150000 .ja =
      ⟨.ausgeschlossen, .besteht⟩ ∧
    (erhoehung292a antragE292 { keinGrund292a with mehrauslagen := .ja } 0 .nein .ja .ja 130800 150000 .ja).pflicht =
      .nichtGeregelt ∧
    (erhoehung292a antragE292 { keinGrund292a with unterhaltspflichten := .ja } 4 .nein .ja .nein 0 1 .ja).pflicht =
      .offen ∧
    erhoehungNach292a .wortlaut antragE292 { keinGrund292a with unterhaltspflichten := .ja } 4 .nein .ja .nein =
      .besteht ∧
    erhoehungNach292a .rechtsprechung antragE292 { keinGrund292a with unterhaltspflichten := .ja } 4 .nein .ja .nein =
      .nichtGeregelt ∧
    (erhoehung292a antragE292 { keinGrund292a with unterhaltspflichten := .ja } 6 .nein .ja .nein 0 1 .ja).pflicht =
      .besteht ∧
    (erhoehung292a antragE292 { keinGrund292a with unterhaltspflichten := .ja } 4 .ja .ja .nein 0 1 .ja).pflicht =
      .besteht ∧
    (erhoehung292a antragE292 keinGrund292a 0 .nein .ja .nein 150000 150000 .ja).hoehe = .ausgeschlossen ∧
    (erhoehung292a antragE292 keinGrund292a 0 .nein .ja .nein 130800 150000 .nein).hoehe = .ausgeschlossen ∧
    vollzugSofort292 .erhoehung true = .besteht ∧ vollzugSofort292 .herabsetzung true = .besteht ∧
    vollzugSofort292 .erhoehung false = .nichtGeregelt ∧ vollzugSofort292 .aenderung true = .nichtGeregelt ∧
    (erhoehung292a antragE292 { keinGrund292a with unterhaltspflichten := .ja } 5 .nein .ja .nein 0 1 .ja).pflicht =
      .offen ∧
    (erhoehung292a antragE292 keinGrund292a 0 .ja .ja .nein 0 1 .ja).pflicht = .nichtGeregelt := by
  decide

/-- **§ 292a (für alle Eingaben):** Ohne Antrag auf Erhöhung ist sie stets ausgeschlossen; besteht die Gefahr einer schweren Schädigung des Gläubigers, besteht nie eine Pflicht zur Erhöhung. -/
theorem erhoehung292a_grenzen (antraege : List Antrag292) (g : Gruende292a) (b : Nat) (a d : Wertung)
    (bisher neu : Nat) (w : Wertung) :
    (erhoehung292a [] g b a d .ja bisher neu w).pflicht = .ausgeschlossen ∧
    (erhoehung292a antraege g b a d .ja bisher neu w).pflicht ≠ .besteht := by
  constructor
  · simp [erhoehung292a, erhoehungNach292a, aufAntrag292, beide5b]
  · simp only [erhoehung292a, erhoehungNach292a, aufAntrag292]
    have hu : ∀ x : Wertung, Wertung.und x (Wertung.und d (Wertung.nicht .ja)) = .nein := by
      intro x; cases x <;> cases d <;> rfl
    simp only [hu]
    split <;> decide

/-- **§ 292b Z 1 (Beispiele, Richtsatz 2026, Monat, 2 400 Euro, mit Sonderzahlungen, zwei Unterhaltsberechtigte, einer führt):** pfändbar 973,95 Euro. Laufender Unterhalt 1 000 Euro: auf Antrag herabzusetzen; 900 Euro: nichts. Neuer Freibetrag 1 300 Euro, notwendiger Unterhalt 1 200 Euro, angemessen: zulässig; 1 100 Euro: nach der Rechtsprechung unter dem notwendigen Unterhalt, zusammen offen; genau der notwendige Unterhalt: zulässig; nicht niedriger als bisher (1 426,05 Euro): ausgeschlossen. Ein Berechtigter, der selbst führt: pfändbar 1 173,30 Euro, bei 1 200 Euro herabzusetzen. -/
theorem herabsetzung292b_beispiele :
    pfaendbar291b .monat Existenzminimum.richtsatz2026 true 2 1 240000 = 97395 ∧
    herabsetzungPflicht292b [⟨.herabsetzung, .unterhaltsberechtigter⟩] .monat Existenzminimum.richtsatz2026 true 2 1
      240000 100000 = some .besteht ∧
    herabsetzungPflicht292b [⟨.herabsetzung, .unterhaltsberechtigter⟩] .monat Existenzminimum.richtsatz2026 true 2 1
      240000 90000 = some .nichtGeregelt ∧
    herabsetzungPflicht292b [] .monat Existenzminimum.richtsatz2026 true 2 1 240000 100000 = some .ausgeschlossen ∧
    herabsetzungPflicht292b [] .monat Existenzminimum.richtsatz2026 true 1 2 240000 100000 = none ∧
    herabsetzung292b [⟨.herabsetzung, .betreibenderGlaeubiger⟩] .monat Existenzminimum.richtsatz2026 true 2 1 240000
      100000 130000 120000 .ja = some ⟨.besteht, .besteht⟩ ∧
    herabsetzung292b [⟨.herabsetzung, .betreibenderGlaeubiger⟩] .monat Existenzminimum.richtsatz2026 true 2 1 240000
      100000 110000 120000 .ja = some ⟨.besteht, .offen⟩ ∧
    hoeheNach292b .rechtsprechung 142605 110000 120000 .ja = .ausgeschlossen ∧
    hoeheNach292b .wortlaut 142605 110000 120000 .ja = .besteht ∧
    hoeheNach292b .wortlaut 142605 142605 0 .ja = .ausgeschlossen ∧
    hoeheNach292b .rechtsprechung 142605 120000 120000 .ja = .besteht ∧
    herabsetzungPflicht292b [⟨.herabsetzung, .unterhaltsberechtigter⟩] .monat Existenzminimum.richtsatz2026 true 1 1
      240000 120000 = some .besteht ∧
    herabsetzung292b [⟨.herabsetzung, .betreibenderGlaeubiger⟩] .monat Existenzminimum.richtsatz2026 true 2 1 240000
      90000 145000 120000 .ja = some ⟨.nichtGeregelt, .ausgeschlossen⟩ := by
  decide +kernel

/-- **§ 292b Z 1 (für alle Eingaben):** Wird der laufende Unterhalt durch den pfändbaren Betrag gedeckt, besteht nie eine Pflicht zur Herabsetzung. -/
theorem herabsetzung292b_gedeckt (antraege : List Antrag292) (z : Zeitraum) (r : Nat) (s : Bool) (n k bg laufend : Nat)
    (h : laufend ≤ pfaendbar291b z r s n k bg) :
    herabsetzungPflicht292b antraege z r s n k bg laufend ≠ some .besteht := by
  have hl : decide (pfaendbar291b z r s n k bg < laufend) = false := by
    simp only [decide_eq_false_iff_not]; omega
  simp only [herabsetzungPflicht292b, aufAntrag292, hl]
  split
  · split <;> simp [Wertung.ofBool, folgeWenn]
  · simp

/-- **§ 292b Z 2 (Beispiele, Richtsatz 2026, Monat, 2 400 Euro, mit Sonderzahlungen, zwei Berechtigte):** Für eine Person gewährt sind 318 Euro (Unterhaltsgrundbetrag 261 Euro und 10 Prozent des Mehrbetrags von 570 Euro); eine Unterhaltspflicht von 200 Euro ist auf Antrag im Ausmaß von 118 Euro nicht zu berücksichtigen, eine von 400 Euro ganz. Bei 1 500 Euro (unter dem Grundbetrag von 1 830 Euro) sind der Person nur 0 Euro gewährt, bei 1 800 Euro 231 Euro. Ein Cent Lücke genügt. Bei sechs Berechtigten offen, Rahmen bis zur Lücke; ohne Lücke nichts. Ohne Berechtigte `none`. -/
theorem nichtBeruecksichtigt292b_beispiele :
    beitrag292b .monat Existenzminimum.richtsatz2026 true 2 240000 = 31800 ∧
    beitrag292b .monat Existenzminimum.richtsatz2026 true 2 150000 = 0 ∧
    beitrag292b .monat Existenzminimum.richtsatz2026 true 2 180000 = 23100 ∧
    nichtBeruecksichtigt292b [⟨.herabsetzung, .betreibenderGlaeubiger⟩] .monat Existenzminimum.richtsatz2026 true 2
      240000 20000 = some ⟨.besteht, 11800, 11800⟩ ∧
    nichtBeruecksichtigt292b [⟨.herabsetzung, .betreibenderGlaeubiger⟩] .monat Existenzminimum.richtsatz2026 true 2
      240000 40000 = some ⟨.nichtGeregelt, 0, 0⟩ ∧
    nichtBeruecksichtigt292b [] .monat Existenzminimum.richtsatz2026 true 2 240000 20000 =
      some ⟨.ausgeschlossen, 11800, 11800⟩ ∧
    nichtBeruecksichtigt292b [⟨.herabsetzung, .betreibenderGlaeubiger⟩] .monat Existenzminimum.richtsatz2026 true 6
      400000 0 = some ⟨.offen, 0, 39970⟩ ∧
    nichtBeruecksichtigt292b [] .monat Existenzminimum.richtsatz2026 true 0 240000 0 = none ∧
    nichtBeruecksichtigt292b [⟨.herabsetzung, .betreibenderGlaeubiger⟩] .monat Existenzminimum.richtsatz2026 true 2
      240000 31799 = some ⟨.besteht, 1, 1⟩ ∧
    nichtBeruecksichtigt292b [⟨.herabsetzung, .betreibenderGlaeubiger⟩] .monat Existenzminimum.richtsatz2026 true 6
      400000 39969 = some ⟨.offen, 0, 1⟩ ∧
    nichtBeruecksichtigt292b [⟨.herabsetzung, .betreibenderGlaeubiger⟩] .monat Existenzminimum.richtsatz2026 true 6
      400000 39970 = some ⟨.nichtGeregelt, 0, 0⟩ := by
  decide +kernel

/-- Hilfssatz: Der Anteil einer Person (Grundbetrag und 10 Prozent) liegt nie über dem Freibetrag nach § 291a Abs 3, wenn mindestens eine Person zählt. -/
private theorem beitrag_le292 (u a e m : Nat) (hm : 1 ≤ m) :
    (if e ≤ a + m * u then e - (a + m * u - u) else u + (e - (a + m * u)) * 10 / 100) ≤
      (if e ≤ a + m * u then e else a + m * u + (e - (a + m * u)) * (30 + 10 * m) / 100) := by
  have hu : u ≤ m * u := Nat.le_mul_of_pos_left u hm
  have hk : (e - (a + m * u)) * 10 / 100 ≤ (e - (a + m * u)) * (30 + 10 * m) / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))
  split <;> omega

/-- **§ 292b Z 2 (für alle Eingaben):** Der für eine Person gewährte Betrag übersteigt bei mindestens einem Berechtigten nie den Freibetrag nach `Existenzminimum.freibetrag`; der Rahmen der Kürzung ist nie leer, übersteigt nie diesen Betrag und ist bis zu fünf Berechtigten bestimmt. -/
theorem nichtBeruecksichtigt292b_rahmen (antraege : List Antrag292) (z : Zeitraum) (r : Nat) (s : Bool)
    (n bg unterhalt : Nat) (k : Kuerzung292b)
    (h : nichtBeruecksichtigt292b antraege z r s n bg unterhalt = some k) :
    beitrag292b z r s n bg ≤ freibetrag z r s n bg ∧
    k.mindestens ≤ k.hoechstens ∧ k.hoechstens ≤ beitrag292b z r s n bg ∧
    (n ≤ 5 → k.mindestens = k.hoechstens) := by
  have hn : n ≠ 0 := by
    intro h0; simp [nichtBeruecksichtigt292b, h0] at h
  refine ⟨?_, ?_⟩
  · simp only [beitrag292b, freibetrag, Existenzminimum.freibetragAus, grundbetrag, Existenzminimum.unterhaltsgrundbetrag,
      steigerungssatz, Existenzminimum.personen]
    exact beitrag_le292 _ _ _ _ (by omega)
  · unfold nichtBeruecksichtigt292b at h
    simp only [hn, ↓reduceIte] at h
    split at h
    · simp only [Option.some.injEq] at h; subst h
      exact ⟨Nat.le_refl _, Nat.sub_le _ _, fun _ => rfl⟩
    · simp only [Option.some.injEq] at h; subst h
      exact ⟨Nat.zero_le _, Nat.sub_le _ _, fun h5 => absurd h5 ‹¬n ≤ 5›⟩

/-- **§ 292b Z 3 (Beispiele):** Trinkgeld von Dritten, das nicht im Rahmen des Rechtsverhältnisses geleistet wird: auf Antrag herabzusetzen; im Rahmen geleistet (von § 290a Abs 2 erfasst): nichts; ohne Antrag ausgeschlossen. -/
theorem herabsetzungDritte292b_beispiele :
    herabsetzungDritte292b [⟨.herabsetzung, .betreibenderGlaeubiger⟩] true .z1 false false = .besteht ∧
    herabsetzungDritte292b [⟨.herabsetzung, .betreibenderGlaeubiger⟩] true .z1 true false = .nichtGeregelt ∧
    herabsetzungDritte292b [⟨.herabsetzung, .betreibenderGlaeubiger⟩] true .z1 false true = .nichtGeregelt ∧
    herabsetzungDritte292b [⟨.herabsetzung, .betreibenderGlaeubiger⟩] true .z4 false true = .besteht ∧
    herabsetzungDritte292b [⟨.herabsetzung, .betreibenderGlaeubiger⟩] false .z1 false false = .nichtGeregelt ∧
    herabsetzungDritte292b [⟨.erhoehung, .betreibenderGlaeubiger⟩] true .z1 false false = .ausgeschlossen := by
  decide

/-- **§ 292c (für alle Eingaben):** Ergeben die Verhältnisse bei der Beschlussfassung und die jetzigen für eine Berechnungsgrundlage verschiedene Freibeträge, ist der Beschluss auf Antrag stets zu ändern. -/
theorem aenderung292c_freibetrag (antraege : List Antrag292) (alt neu : Verhaeltnisse292) (w : Wertung) (bg : Nat)
    (ha : antraege.any (fun a => decide (a.gegenstand = .aenderung)) = true)
    (hf : freibetrag292c alt bg ≠ freibetrag292c neu bg) :
    aenderung292c antraege alt neu w = .besteht := by
  have hne : alt ≠ neu := fun he => hf (by rw [he])
  simp only [aenderung292c, aufAntrag292, ha, ↓reduceIte, hne, ne_eq, not_false_eq_true, decide_true]
  cases w <;> rfl

/-- **§ 292c (Beispiele):** Ein weiteres Kind seit dem Beschluss: auf Antrag zu ändern (der Freibetrag bei 2 400 Euro steigt von 1 635,60 auf 1 901,40 Euro); unverändert und bekannt: nichts; unverändert, aber unvollständig bekannt: zu ändern; offen bekannt: offen; ohne Antrag ausgeschlossen. -/
theorem aenderung292c_beispiele :
    freibetrag292c ⟨.monat, Existenzminimum.richtsatz2026, true, 0⟩ 240000 = 163560 ∧
    freibetrag292c ⟨.monat, Existenzminimum.richtsatz2026, true, 1⟩ 240000 = 190140 ∧
    aenderung292c [⟨.aenderung, .verpflichteter⟩] ⟨.monat, Existenzminimum.richtsatz2026, true, 0⟩
      ⟨.monat, Existenzminimum.richtsatz2026, true, 1⟩ .ja = .besteht ∧
    aenderung292c [⟨.aenderung, .verpflichteter⟩] ⟨.monat, Existenzminimum.richtsatz2026, true, 0⟩
      ⟨.monat, Existenzminimum.richtsatz2026, true, 0⟩ .ja = .nichtGeregelt ∧
    aenderung292c [⟨.aenderung, .verpflichteter⟩] ⟨.monat, Existenzminimum.richtsatz2026, true, 0⟩
      ⟨.monat, Existenzminimum.richtsatz2026, true, 0⟩ .nein = .besteht ∧
    aenderung292c [⟨.aenderung, .verpflichteter⟩] ⟨.monat, Existenzminimum.richtsatz2026, true, 0⟩
      ⟨.monat, Existenzminimum.richtsatz2026, true, 0⟩ .offen = .offen ∧
    aenderung292c [] ⟨.monat, Existenzminimum.richtsatz2026, true, 0⟩
      ⟨.monat, Existenzminimum.richtsatz2026, true, 1⟩ .ja = .ausgeschlossen := by
  decide

/-- **§ 292d mit § 290a (für alle Eingaben):** Liegen Z 1 bis 3 vor, ist vom Anspruch des Dritten genau so viel erfasst, wie bei einem eigenen Anspruch des Verpflichteten nach `Forderungen289.grenze290a` pfändbar wäre; sonst nichts. -/
theorem erfasst292d_wie_eigener (l : Lohnschiebung292d) (e : Exekution290a) (z : Zeitraum) (r : Nat) (s : Bool)
    (n anspruch abzuege : Nat) :
    erfasst292d l e z r s n anspruch abzuege =
      if l.arbeitsleistungen && l.entgeltAnDritten && l.pfaendungBewilligt then
        grenze290a e z r s n (berechnungsgrundlage z anspruch abzuege)
      else some 0 := by
  unfold erfasst292d erstreckung292d
  split <;> simp_all

/-- **§ 292d (Beispiele, Richtsatz 2026, Monat, mit Sonderzahlungen, ohne Unterhaltspflichten):** Lohn von 2 000 Euro an die Ehefrau statt an den Verpflichteten: erstreckt, 484,40 Euro erfasst; fehlt die Bewilligung der Pfändung: nichts. -/
theorem erfasst292d_beispiele :
    erstreckung292d ⟨true, true, true⟩ = .besteht ∧ erstreckung292d ⟨true, true, false⟩ = .nichtGeregelt ∧
    erstreckung292d ⟨false, true, true⟩ = .nichtGeregelt ∧ erstreckung292d ⟨true, false, true⟩ = .nichtGeregelt ∧
    erfasst292d ⟨true, true, true⟩ .gewoehnlich .monat Existenzminimum.richtsatz2026 true 0 200000 0 = some 48440 ∧
    erfasst292d ⟨true, true, false⟩ .gewoehnlich .monat Existenzminimum.richtsatz2026 true 0 200000 0 = some 0 := by
  decide

/-- **§ 292e (Beispiele):** Ständige, üblicherweise vergütete Mitarbeit ohne Entgelt: angemessenes Entgelt gilt als geschuldet; gelegentliche Mithilfe (nicht üblicherweise vergütet): nichts; offen bleibt offen. Ein Entgelt über dem Tragbaren: ausgeschlossen. Betriebsübergang am 1. März 2026: ab dann vereinbart, davor nicht geregelt. -/
theorem lohnverschleierung292e_beispiele :
    entgelt292e true .ja .ja = .besteht ∧ entgelt292e true .nein .ja = .nichtGeregelt ∧
    entgelt292e false .ja .ja = .nichtGeregelt ∧ entgelt292e true .offen .ja = .offen ∧
    entgelt292e true .ja .nein = .nichtGeregelt ∧
    bemessung292e 200000 150000 = .ausgeschlossen ∧ bemessung292e 150000 150000 = .nichtGeregelt ∧
    vereinbart292e (kt 2026 3 1) (kt 2026 3 1) = .besteht ∧
    vereinbart292e (kt 2026 3 1) (kt 2026 2 28) = .nichtGeregelt := by
  decide

end AustrianLawLean.EO.Zusammenrechnung292
