import AustrianLawLean.StPO.ErkundigungenVernehmungen
import AustrianLawLean.StPO.SchutzBerufsgeheimnisse
import AustrianLawLean.StPO.OpferSchutzInformation
import AustrianLawLean.StGB.Koerperverletzung

/-!
# Zeugen: Begriff, Aussagepflicht, Verbot der Vernehmung, Aussagebefreiung, Verweigerung und Information (§§ 154, 155, 156, 158, 159 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 154 (`NOR40050613`), § 155 (`NOR40270830`), § 156 (`NOR40187509`), § 158 (`NOR40050617`), § 159 (`NOR40050618`).

Das Modul rechnet, **wer Zeuge ist und was Gegenstand einer Zeugenaussage sein kann** (§ 154), **wer als Zeuge nicht vernommen werden darf** (§ 155), **wer von der Pflicht zur Aussage befreit ist** (§ 156), **wer einzelne Fragen verweigern kann und wann trotzdem auszusagen ist** (§ 158) sowie **wann der Zeuge zu informieren ist, wann Aussagen nichtig sind und was zu vernichten ist** (§ 159). Der Paragraph 157 (Recht zur Aussageverweigerung der Berufsgeheimnisträger) steht in `RAO.Verschwiegenheit` und ist nicht Teil des Pakets; die Verbote der Umgehung (§ 144) stehen in `StPO.SchutzBerufsgeheimnisse`, die dazu passende Brücke zu § 155 Abs 1 Z 1 in `zeugenverbot_geistlicher_und_umgehung`. Die Erkundigungen und Vernehmungen (§§ 151 bis 153) stehen in `StPO.ErkundigungenVernehmungen`.

Zitate:
* **§ 154 StPO:**
  * § 154 Abs 1: „Im Sinne dieses Gesetzes ist Zeuge eine vom Beschuldigten verschiedene Person, die zur Aufklärung der Straftat wesentliche oder sonst den Gegenstand des Verfahrens betreffende Tatsachen mittelbar oder unmittelbar wahrgenommen haben könnte und darüber im Verfahren aussagen soll.“
  * § 154 Abs 2: „Zeugen sind verpflichtet, richtig und vollständig auszusagen.“
* **§ 155 StPO:**
  * § 155 Abs 1 Satz 1: „Als Zeugen dürfen bei sonstiger Nichtigkeit nicht vernommen werden:“
  * § 155 Abs 1 Z 1: „Geistliche über das, was ihnen in der Beichte oder sonst unter dem Siegel geistlicher Amtsverschwiegenheit anvertraut wurde,“
  * § 155 Abs 1 Z 2: „Beamte (§ 74 Abs. 1 Z 4 bis 4c StGB) über Umstände, hinsichtlich derer sie einer gesetzlichen Verpflichtung zur Geheimhaltung unterliegen, soweit sie nicht davon entbunden wurden,“
  * § 155 Abs 1 Z 3: „Personen, denen Zugang zu klassifizierten Informationen des Nationalrates oder des Bundesrates gewährt wurde, soweit sie gemäß § 18 Abs. 1 des Bundesgesetzes über die Informationsordnung des Nationalrates und des Bundesrates, BGBl. I Nr. 102/2014, zur Verschwiegenheit verpflichtet sind,“
  * § 155 Abs 1 Z 4: „Personen, die wegen einer psychischen Krankheit, wegen einer vergleichbaren Beeinträchtigung ihrer Entscheidungsfähigkeit oder aus einem anderen Grund unfähig sind, die Wahrheit anzugeben.“
  * § 155 Abs 2: „Eine Verpflichtung zur Geheimhaltung nach Abs. 1 Z 2 besteht jedenfalls nicht, soweit der Zeuge im Dienste der Strafrechtspflege Wahrnehmungen zum Gegenstand des Verfahrens gemacht hat oder Anzeigepflicht (§ 78) besteht.“
* **§ 156 StPO:**
  * § 156 Abs 1 Satz 1: „Von der Pflicht zur Aussage sind befreit:“
  * § 156 Abs 1 Z 1: „Personen, die im Verfahren gegen einen Angehörigen (§ 72 StGB) aussagen sollen;“
  * § 156 Abs 1 Z 2: „Besonders schutzbedürftige Opfer (§ 66a), wenn die Parteien Gelegenheit hatten, sich an einer vorausgegangenen kontradiktorischen Vernehmung zu beteiligen (§§ 165, 247).“
  * § 156 Abs 2: „Nach Abs. 1 Z 1 ist eine erwachsene Person, die als Privatbeteiligte am Verfahren mitwirkt (§ 67), von der Aussage nicht befreit.“
  * § 156 Abs 3 Satz 1: „Besteht die Befreiung von der Aussage im Verfahren gegen mehrere Beschuldigte nur gegenüber einem von ihnen, so ist der Zeuge hinsichtlich der anderen nur dann befreit, wenn eine Trennung der Aussagen nicht möglich ist.“
  * § 156 Abs 3 Satz 2: „Gleiches gilt, wenn sich der Befreiungsgrund nur auf einen von mehreren Sachverhalten bezieht.“
* **§ 158 StPO:**
  * § 158 Abs 1 Satz 1: „Die Beantwortung einzelner Fragen können verweigern:“
  * § 158 Abs 1 Z 1: „Personen, soweit sie ansonsten sich oder einen Angehörigen (§ 156 Abs. 1 Z 1) der Schande oder der Gefahr eines unmittelbaren und bedeutenden vermögensrechtlichen Nachteils aussetzen würden,“
  * § 158 Abs 1 Z 2: „Personen, die durch die dem Beschuldigten zur Last gelegte Straftat in ihrer Geschlechtssphäre verletzt wurden oder verletzt worden sein könnten, soweit sie Einzelheiten der Tat zu offenbaren hätten, deren Schilderung sie für unzumutbar halten,“
  * § 158 Abs 1 Z 3: „Personen, soweit sie Umstände aus ihrem höchstpersönlichen Lebensbereich oder dem höchstpersönlichen Lebensbereich einer anderen Person zu offenbaren hätten.“
  * § 158 Abs 2: „Die in Abs. 1 angeführten Personen können jedoch trotz Weigerung zur Aussage verpflichtet werden, wenn dies wegen der besonderen Bedeutung ihrer Aussage für den Gegenstand des Verfahrens unerlässlich ist.“
* **§ 159 StPO:**
  * § 159 Abs 1 Satz 1: „Über ihre Befreiung von der Aussagepflicht oder ihr Recht auf Verweigerung der gesamten oder eines Teiles der Aussage sind Zeugen vor Beginn ihrer Vernehmung zu informieren.“
  * § 159 Abs 1 Satz 2: „Werden Anhaltspunkte für ein solches Recht erst während der Vernehmung bekannt, so ist die Information zu diesem Zeitpunkt vorzunehmen.“
  * § 159 Abs 2 Satz 1: „Ein Zeuge, der einen Befreiungs- oder Verweigerungsgrund in Anspruch nehmen will, hat diesen, soweit er nicht offenkundig ist, glaubhaft zu machen.“
  * § 159 Abs 2 Satz 2: „Darüber abgegebene Erklärungen sind zu protokollieren.“
  * § 159 Abs 3 Satz 1: „Hat ein Zeuge auf seine Befreiung von der Aussagepflicht nach § 156 Abs. 1 Z 1 nicht ausdrücklich verzichtet, so ist seine gesamte Aussage nichtig.“
  * § 159 Abs 3 Satz 2: „Wurde ein Zeuge, der ein Recht auf Verweigerung der Aussage nach § 157 Abs. 1 Z 2 bis 5 hat, darüber nicht rechtzeitig informiert, so ist jener Teil seiner Aussage nichtig, auf den sich das Verweigerungsrecht bezieht.“
  * § 159 Abs 3 Satz 3: „Das aufgenommene Protokoll ist insoweit zu vernichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 154: 1 Treffer, § 155: 6 Treffer, § 156: 8 Treffer, § 158: 1 Treffer, § 159: 9 Treffer). Nicht abgefragt: VwGH und VfGH. Dazu kommen die Rechtssätze, die bei §§ 150 bis 153 abgefragt wurden und nach der heutigen Zählung hierher gehören (frühere Paragraphen 150, 151, 152 und 153 der Zeugenvorschriften); sie sind einzeln als gerechnet oder als gelesen und nicht übernommen geführt. Rechtssätze mit älterer Zählung nennen ‚§ 152 Abs 1 Z 1‘ und ähnliche Stellen der StPO vor dem Strafprozessreformgesetz; sie werden als Rechtssätze zur sinngemäß entsprechenden heutigen Bestimmung gerechnet, wenn das ausdrücklich so vermerkt ist.

**Gerechnet:**
* § 154, OGH **RS0097675** (`ECLI:AT:OGH0002:1983:RS0097675`, 11Os181/83 (11Os196/83); 2025-09-24): »Eine zeugenschaftliche Vernehmung einer Person in einer auch gegen sie als Angeklagten (Beschuldigten) durchgeführten Hauptverhandlung ist unzulässig, mag auch die Vernehmung zu einer Tat vorgenommen werden, deretwegen sie nicht unter Anklage steht.« Eine zeugenschaftliche Vernehmung einer Person in einer auch gegen sie als Angeklagten geführten Hauptverhandlung ist unzulässig, auch zu einer Tat, deretwegen sie nicht angeklagt ist (`istZeuge`: der Beschuldigte des Verfahrens ist nicht Zeuge). Der Rechtssatz stammt aus der Zeit vor der Reform (11Os181/83), wurde aber zuletzt 2025 bestätigt.
* § 154, OGH **RS0129965** (`ECLI:AT:OGH0002:2015:RS0129965`, 15Os158/14w; 2023-08-29): »Ungeachtet der Aufzählung in § 73 StPO steht es auch Zeugen zu, sich im Strafverfahren zur Ausübung prozessualer Rechte ‑ wie hier der Abgabe einer Erklärung nach § 159 Abs 2 StPO, aber auch beispielsweise der Einbringung einer Beschwerde nach § 243 Abs 1 StPO ‑ eines Vertreters (in Form eines Rechtsanwalts oder einer sonstigen geeigneten Person) zu bedienen. Dass die Pflicht des Zeugen zur Aussage (§ 154 Abs 2 StPO) hingegen höchstpersönlicher Natur und unvertretbar ist, steht dazu nicht in Widerspruch.« Zeugen können sich zur Ausübung prozessualer Rechte eines Vertreters bedienen, die Pflicht zur Aussage ist höchstpersönlich und unvertretbar (`vertretungMoeglich`).
* § 154, OGH **RS0097545** (`ECLI:AT:OGH0002:1981:RS0097545`, 12Os139/81; 2026-07-15): »Gegenstand einer Zeugenaussage sind nur sinnliche Wahrnehmungen des Zeugen über Tatsachen; die Wiedergabe des subjektiven Eindrucks eines Zeugen fällt nicht in den Rahmen seines gerichtlichen Zeugnisses.« Gegenstand einer Zeugenaussage sind nur sinnliche Wahrnehmungen über Tatsachen (`gegenstandDerAussage`; der Rechtssatz nennt den früheren § 150, sinngemäß heute § 154 Abs 1: ‚wahrgenommen haben könnte‘).
* § 154, OGH **RS0097540** (`ECLI:AT:OGH0002:1992:RS0097540`, 13Os25/92 (13Os26/92); 2026-07-01): »Das Zeugnis ist ein Bericht über sinnliche Wahrnehmungen von Tatsachen, die der Vergangenheit angehören. Nur Tatsachenbekundungen stellen eine Aussage dar. Subjektive Meinungen, Ansichten, Wertungen, Schlussfolgerungen, rechtliche Beurteilungen und ähnliche intellektuelle Vorgänge können daher grundsätzlich nicht Gegenstand einer Zeugenaussage sein, sondern nur die ihnen zugrunde liegenden tatsächlichen Prämissen.« Nur Tatsachenbekundungen sind Aussage; Meinungen, Wertungen, Schlussfolgerungen und rechtliche Beurteilungen sind ‚grundsätzlich‘ nicht Gegenstand, sondern nur die tatsächlichen Prämissen (`gegenstandDerAussage`, die Ausnahme vom Grundsatz ist Eingabe).
* § 154, OGH **RS0097632** (`ECLI:AT:OGH0002:1976:RS0097632`, 9Os32/76; 1976-04-21): »Die Aufgabe des Zeugen besteht darin, über von ihm gemachte Beobachtungen zu berichten, nicht aber darüber auszusagen, welche Schlüsse er aus diesen Beobachtungen gezogen hat.« Die Aufgabe des Zeugen besteht darin, über von ihm gemachte Beobachtungen zu berichten, nicht aber darüber auszusagen, welche Schlüsse er aus diesen Beobachtungen gezogen hat (zum früheren § 167; `gegenstandDerAussage`: Schlussfolgerungen sind nicht Gegenstand).
* § 154, OGH **RS0097573** (`ECLI:AT:OGH0002:1985:RS0097573`, 11Os176/84; 2026-05-19): »Zeugen sind im Allgemeinen nicht über ihre Werturteile, Mutmaßungen und Meinungen, sondern allein über ihre (sinnlichen) Wahrnehmungen von Tatsachen zu befragen.« Zeugen sind im Allgemeinen nicht über Werturteile, Mutmaßungen und Meinungen, sondern allein über sinnliche Wahrnehmungen zu befragen (`gegenstandDerAussage`).
* § 155, OGH **RS0097903** (`ECLI:AT:OGH0002:1956:RS0097903`, 5Os947/56; 2026-06-24): »In dieser Gesetzesstelle ist an Personen gedacht, bei denen die Unfähigkeit, die Wahrheit anzugeben, erwiesenermaßen vorliegt.« Die Unfähigkeit, die Wahrheit anzugeben, muss erwiesenermaßen vorliegen (`zeugenverbotUnfaehigkeit`, Eingabe: erwiesen).
* § 155, OGH **RS0123443** (`ECLI:AT:OGH0002:2008:RS0123443`, 13Os5/08x; 2008-04-24): »Die § 151 Abs 1 Z 3 StPO aF ersetzende Vorschrift des § 155 Abs 1 Z 4 StPO stellt keine gerade dem Schutz des Zeugen verpflichtete Anordnung dar (WK-StPO § 151 Rz 28 ff). Mit Blick auf das Grundrecht nach Art 6 Abs 1 und Abs 3 lit d MRK wäre eine Abstandnahme von der Befragung des Zeugen nur aufgrund einer vom erkennenden Gericht selbst unter Gelegenheit der Parteien - allenfalls auf schonende Weise (§ 250 Abs 3 StPO) - teilzunehmen ermittelten Aussageunfähigkeit oder der Erklärung des Zeugen zulässig, auf das ihm nach § 156 Abs 1 Z 1 StPO zustehende Recht, nicht aussagen zu müssen, nicht zu verzichten.« § 155 Abs 1 Z 4 ist keine dem Schutz des Zeugen dienende Anordnung; die Abstandnahme von der Befragung ist nur aufgrund einer vom Gericht unter Gelegenheit der Parteien ermittelten Aussageunfähigkeit zulässig (`zeugenverbotUnfaehigkeit`, Eingabe: vom Gericht ermittelt).
* § 155, OGH **RS0054660** (`ECLI:AT:OGH0002:1970:RS0054660`, 9Os31/68; 2022-07-05): »Betrifft der Gegenstand der Vernehmung nur solche dienstlichen Angelegenheiten, von denen der Beamte pflichtgemäß ohnehin bereits Mitteilung gemacht hat, so wäre es nicht folgerichtig, für die spätere Zeugenaussage die Aufhebung der Verschwiegenheitspflicht zu verlangen; deshalb gilt § 151 Z 2 StPO im allgemeinen nicht für die zeugenschaftliche Einvernahme von Angehörigen der Sicherheitsdienststellen (Gendarmeriebeamte und Polizeibeamte) über deren Wahrnehmungen im Dienst der Strafrechtspflege.« Hat der Beamte dienstliche Angelegenheiten pflichtgemäß bereits mitgeteilt, ist die Aufhebung der Verschwiegenheit für die Zeugenaussage nicht zu verlangen; § 151 Z 2 alt (heute § 155 Abs 1 Z 2) gilt im Allgemeinen nicht für Polizeibeamte über Wahrnehmungen im Dienst der Strafrechtspflege (`zeugenverbotBeamter`, deckt sich mit § 155 Abs 2).
* § 155, OGH **RS0097877** (`ECLI:AT:OGH0002:1985:RS0097877`, 12Os154/84; 2020-10-15): »Der amtlichen Verschwiegenheit gegenüber dem Strafgericht kann nicht unterliegen, was vermöge der alle öffentlichen Behörden und Ämter bindenden Vorschrift des § 84 StPO von deren Beamten als gerichtlich strafbare Handlung anzuzeigen ist oder anzuzeigen gewesen wäre. Eine Behörde ist nur dann nicht verpflichtet, den Namen einer Vertrauensperson preiszugeben, auf deren Angaben sie bei ihren Erhebungen gegriffen und der sie die Geheimhaltung des Namens zugesichert hat, wenn sie nicht zugleich in Ansehung einer von dieser Vertrauensperson begangenen strafbaren Handlung der Anzeigepflicht gemäß § 84 StPO zu entsprechen hat. Identität und Angaben eines Informanten, gegen welchen sich der konkrete Verdacht einer Verleumdung richtet, unterliegen daher nicht der Amtsverschwiegenheit gegenüber dem Gericht.« Der Amtsverschwiegenheit unterliegt nicht, was als strafbare Handlung anzuzeigen ist (§ 84 StPO alt, heute § 78); das deckt sich mit § 155 Abs 2 (`zeugenverbotBeamter`, Anzeigepflicht).
* § 155, OGH **RS0053564** (`ECLI:AT:OGH0002:1970:RS0053564`, 12Os177/69; 2025-06-04): »Der Unmittelbarkeitsgrundsatz gilt im österreichischen Strafverfahrensrecht nur mit Einschränkungen. Er ist aber nicht nur formal, sondern auch materiell zu verstehen, dh, daß nach Möglichkeit das tatnächste Beweismittel heranzuziehen, und ihm der Vorzug vor tatfernen zu geben ist. Jedoch kennt das österreichische Strafverfahrensrecht kein absolutes Verbot der Vernehmung von Zeugen, die nur vom Hörensagen von einer Tatsache wissen. Eine nur teilweise Entbindung vom Amtsgeheimnis ist nur in Ansehung verschiedener Fakten zulässig, nicht jedoch in Ansehung verschiedener Phasen ein und desselben Vorganges. Eine diesen Grundsätzen widersprechende beschränkte Entbindung vom Amtsgeheimnis schließt die Vernehmung des betreffenden Zeugen insoweit überhaupt aus. Wann und inwieweit ein Verstoß gegen diese Grundsätze Nichtigkeit des Urteils nach der Z 3 des § 281 StPO zur Folge hat, ist eine quantitative Frage, die nach den Umständen des einzelnen Falles zu beantworten ist (zahlreiche Literaturzitate und Judikaturzitate - Euler).« Eine nur teilweise Entbindung vom Amtsgeheimnis ist nur in Ansehung verschiedener Fakten zulässig, nicht in Ansehung verschiedener Phasen desselben Vorgangs; die beschränkte Entbindung schließt die Vernehmung insoweit aus (`entbindungWirksam`).
* § 156, OGH **RS0097509** (`ECLI:AT:OGH0002:1993:RS0097509`, 15Os73/93; 2025-10-07): »Die Befreiung von der Verpflichtung zur Zeugenaussage nach § 152 Abs 1 Z 1 StPO wegen einer außerehelichen Lebensgemeinschaft (§ 72 Abs 2 StGB) eines Zeugen mit dem Beschuldigten (Angeklagten) greift nur dann ein, wenn das Verhältnis im Zeitpunkt der Vernehmung besteht; aus einer früheren, nicht mehr existierenden Gemeinschaft kann der Entschlagungsgrund nicht abgeleitet werden. Für den aufrechten Bestand einer außerehelichen Lebensgemeinschaft bedarf es der inneren Einstellung beider Partner, in einer Beziehung zusammenzuleben, die jener miteinander verheirateter Personen gleichkommt. Die Aufgabe dieser Willenshaltung durch einen der beiden Partner löst die Lebensgemeinschaft auf, soferne es sich dabei um eine endgültige und ernstliche Entscheidung handelt. Die Inhaftnahme eines Partners für sich allein löst die Lebensgemeinschaft nicht auf. Ob eine Lebensgemeinschaft durch eine - wenn auch einseitige - Willensänderung eines der Partner aufgelöst wird, ist eine Tatfrage, die das erkennende Gericht zu lösen hat; der OGH hat gegebenenfalls zu prüfen, ob die dabei gefundene Beurteilung eines Bestehens oder Nichtbestehens einer Lebensgemeinschaft mit den dafür herangezogenen tatsachenmäßigen Prämissen übereinstimmt.« Die Befreiung wegen einer Lebensgemeinschaft (§ 72 Abs 2 StGB) besteht nur, wenn das Verhältnis zur Zeit der Vernehmung besteht (`aussagebefreiungAngehoeriger`). Der Rechtssatz nennt § 152 Abs 1 Z 1 alt, heute § 156 Abs 1 Z 1.
* § 156, OGH **RS0097611** (`ECLI:AT:OGH0002:1989:RS0097611`, 11Os3/89; 2008-07-08): »Das Entschlagungsrecht ist an kein Alter gebunden (EvBl 1970/52).« Das Entschlagungsrecht ist an kein Alter gebunden (`aussagebefreiungAngehoeriger`, `befreiung_ohne_altersgrenze`; heute: nur der erwachsene Privatbeteiligte ist nach Abs 2 nicht befreit).
* § 156, OGH **RS0132443** (`ECLI:AT:OGH0002:2019:RS0132443`, 12Os3/19m (12Os4/19h); 2019-01-24): »Der in § 156 Abs 2 StPO angeordnete Entfall der Aussagebefreiung für den (erwachsenen) Privatbeteiligten ist analog auf (erwachsene) Personen anzuwenden, die gegen den beschuldigten Angehörigen (iSd § 72 StGB) die Ermächtigung zur Strafverfolgung erteilt haben.« Der Entfall der Aussagebefreiung für den erwachsenen Privatbeteiligten (§ 156 Abs 2) gilt analog für erwachsene Personen, die die Ermächtigung zur Strafverfolgung gegen den beschuldigten Angehörigen erteilt haben (Lesart `rechtssatzAnalog` in `aussagebefreiungAngehoeriger`; Spannung zum Wortlaut).
* § 156, OGH **RS0128501** (`ECLI:AT:OGH0002:2012:RS0128501`, 15Os123/12w; 2024-11-26): »Eine wirksame Ausübung der Verteidigungsrechte im Rahmen einer kontradiktorischen Vernehmung setzt voraus, dass dem Beschuldigten nicht nur Ort und Zeit der Beweistagsatzung, sondern auch der Gegenstand der Befragung bekannt gegeben wurden. Eine Zeugenvernehmung ist im Umfang eines einzelnen Tatvorwurfs nicht als kontradiktorisch iSd § 165 StPO anzusehen, wenn der Beschuldigte keine Information hatte, die ihm ermöglicht hätte, sein Recht zur Zeugenbefragung zu diesem Vorwurf wahrzunehmen. Im letztgenannten Umfang resultiert aus der Vernehmung keine Aussagebefreiung nach § 156 Abs 1 Z 2 StPO und besteht keine Verlesungsermächtigung nach § 252 Abs 1 Z 2a StPO.« Eine Zeugenvernehmung ist im Umfang eines einzelnen Tatvorwurfs nicht kontradiktorisch, wenn der Beschuldigte keine Information hatte, die ihm die Wahrnehmung des Fragerechts ermöglichte (Gegenstand der Befragung nicht bekanntgegeben); daraus folgt keine Aussagebefreiung nach § 156 Abs 1 Z 2 (`aussagebefreiungOpfer`).
* § 156, OGH **RS0118084** (`ECLI:AT:OGH0002:2003:RS0118084`, 14Os94/03; 2024-11-26): »Einen Entfall des Entschlagungsrechts bei Hervorkommen neuer Beweisergebnisse (nach Durchführung einer kontradiktorischen Vernehmung im Sinn des § 162a StPO) sieht das Gesetz nicht vor.« Einen Entfall des Entschlagungsrechts bei neuen Beweisergebnissen nach einer kontradiktorischen Vernehmung sieht das Gesetz nicht vor (`entfallDerBefreiungDurchNeueErgebnisse`; nennt § 162a alt, heute § 165).
* § 156, OGH **RS0131839** (`ECLI:AT:OGH0002:2017:RS0131839`, 13Os120/17x; 2024-04-17): »Einen Entfall des Zeugnisverweigerungsrechts bei Hervorkommen neuer Verfahrensergebnisse (nach Durchführung einer kontradiktorischen Vernehmung im Sinn des § 165 StPO) sieht das Gesetz nicht vor. Auch der allfällige Umstand, dass die neuen Verfahrensergebnisse eine Kontrollbeweisführung indizieren, vermag das Fortbestehen des Zeugnisverweigerungsrechts nicht zu tangieren.« Einen Entfall des Zeugnisverweigerungsrechts bei neuen Verfahrensergebnissen nach einer kontradiktorischen Vernehmung nach § 165 sieht das Gesetz nicht vor, auch nicht, wenn sie eine Kontrollbeweisführung indizieren (`entfallDerBefreiungDurchNeueErgebnisse`).
* § 156, OGH **RS0097865** (`ECLI:AT:OGH0002:1994:RS0097865`, 14Os82/94; 2023-11-28): »Partielle Zeugnisbefreiung ist möglich, wenn der Grund für die Zeugnisentschlagung sich nur auf einen von mehreren Sachverhalten bezieht und eine Sonderungsmöglichkeit der Aussagekomplexe besteht.« Eine partielle Zeugnisbefreiung ist möglich, wenn sich der Grund nur auf einen von mehreren Sachverhalten bezieht und eine Sonderungsmöglichkeit der Aussagekomplexe besteht (`befreiungHinsichtlichAndererSachverhalte`; § 156 Abs 3 Satz 2).
* § 158, OGH **RS0134020** (`ECLI:AT:OGH0002:2022:RS0134020`, 12Os12/22i; 2022-06-02): »Nach dem eindeutigen Gesetzeswortlaut des § 158 Abs 2 StPO kommt es bei der Anwendung dieser Bestimmung auf die zwingende Erforderlichkeit der Aussage zur Wahrheitsfindung an.« Bei § 158 Abs 2 kommt es auf die zwingende Erforderlichkeit der Aussage zur Wahrheitsfindung an (`aussagepflichtTrotzWeigerung`, Eingabe).
* § 159, OGH **RS0113610** (`ECLI:AT:OGH0002:2000:RS0113610`, 13Os20/00; 2026-02-10): »Erst dann, wenn im Verfahren die Sachverhaltsgrundlage für ein Entschlagungsrecht offenbar wird, ist der Untersuchungsrichter verpflichtet, den Zeugen auf dieses Recht hinzuweisen. Bis zu diesem Zeitpunkt kommt ein Verfahrensmangel von vornherein nicht in Betracht.« Erst wenn die Sachverhaltsgrundlage für ein Entschlagungsrecht offenbar wird, besteht die Pflicht zum Hinweis; bis dahin kommt ein Verfahrensmangel nicht in Betracht (`informationspflicht`; nennt § 152 Abs 5 alt, heute § 159 Abs 1).
* § 159, OGH **RS0113818** (`ECLI:AT:OGH0002:2000:RS0113818`, 13Os38/00; 2026-02-10): »Ein Entschlagungsrecht nach § 152 StPO entsteht, wenn im Verfahren eine für die (rechtliche) Annahme des jeweiligen Entschlagungsgrundes hinreichende Sachverhaltsgrundlage offenbar wird.« Ein Entschlagungsrecht entsteht, wenn im Verfahren eine für die rechtliche Annahme des Grundes hinreichende Sachverhaltsgrundlage offenbar wird (`informationspflicht`).
* § 159, OGH **RS0121050** (`ECLI:AT:OGH0002:2006:RS0121050`, 13Os68/06h; 2024-10-22): »Im Vorverfahren hat der Untersuchungsrichter das Vorliegen eines Entschlagungsrechtes nach § 152 Abs 1 und 2 StPO anhand der ihm vorliegenden Beweismittel zu prüfen. Ergibt sich daraus kein Hinweis auf ein Entschlagungsrecht, scheidet Nichtigkeit nach § 152 Abs 5 StPO aus. Bei Verlesung des Protokolls über die kontradiktorische Vernehmung in der Hauptverhandlung, beziehungsweise Vorführung deren Bild- und Tonaufnahme (§ 252 Abs 1 Z 2a StPO) kann eine Verletzung des § 152 Abs 5 StPO, gestützt auf § 281 Abs 1 Z 3 StPO, nicht erfolgreich gerügt werden, weil Z 3 ihrem Wortlaut nach nur auf Vorgänge in der Hauptverhandlung abstellt, der Zeuge aber in derselben nicht ausgesagt hat. Wenn sich der Beschwerdeführer gegen die Vorführung der Bild- und Tonaufnahme in der Hauptverhandlung nicht verwahrt und der Verlesung des Vernehmungsprotokolls sogar ausdrücklich zugestimmt hat, scheidet ein Erfolg der Verfahrensrüge unter dem Aspekt des § 281 Abs 1 Z 2 StPO von vornherein aus. Ebenso scheitert eine Urteilsanfechtung aus § 281 Abs 1 Z 3 StPO unter dem Gesichtspunkt fehlender Verlesungsermächtigung am ausdrücklichen Einverständnis des Beschwerdeführers mit dem Ersatz der unmittelbaren Abhörung des Zeugen durch dessen vor der Hauptverhandlung abgelegte Aussage.« Im Vorverfahren hat das Gericht das Vorliegen eines Entschlagungsrechts anhand der vorliegenden Beweismittel zu prüfen; ergibt sich daraus kein Hinweis, scheidet Nichtigkeit aus (`informationspflicht`, Eingabe Sachverhaltsgrundlage).
* § 159, OGH **RS0098017** (`ECLI:AT:OGH0002:1990:RS0098017`, 14Os27/90 (14Os28/90); 2003-08-05): »Im allgemeinen reicht zwar die einem Zeugen einmal (rechtsrichtig und vollständig) erteilte Belehrung über das Zeugnisentschlagungsrecht auch für fortgesetzte Vernehmungen (im selben Verfahren) aus und muß nicht bei jeder weiteren (ergänzenden) Befragung des Zeugen ausdrücklich wiederholt werden. Ergeben sich jedoch zwischen der ersten und einer weiteren Vernehmung des Zeugen (zusätzliche) Umstände, die augenfällig die Möglichkeit einer Zeugnisverweigerung nahelegen, wozu insbesondere die förmliche Einleitung eines Strafverfahrens gegen den Zeugen im Zusammenhang mit dem Gegenstand seiner (weiteren) Vernehmung zählt, dann ist die neuerliche Belehrung des Zeugen über das Recht zur Zeugnisentschlagung nach § 153 Abs 1 (und Abs 2) StPO bei der fortgesetzten Vernehmung jedenfalls gemäß § 153 Abs 3 StPO erforderlich. Ein Zeuge, bei dem ein Entschlagungsgrund nach § 153 Abs 1 (und Abs 2) StPO vorliegt, darf nicht zur Ablegung einer Zeugenaussage verhalten werden. Die Verhängung einer Beugehaft trotz Vorliegens eines Entschlagungsgrundes verletzt das Gesetz in der Bestimmung des § 160 StPO.« Die einmal richtig und vollständig erteilte Belehrung genügt für fortgesetzte Vernehmungen; ergeben sich zusätzliche Umstände, die augenfällig die Möglichkeit einer Verweigerung nahelegen, ist sie zu wiederholen (`informationNachtraeglich`; nennt § 153 alt).
* § 159, OGH **RS0124907** (`ECLI:AT:OGH0002:2009:RS0124907`, 12Os10/09a; 2025-01-21): »Ein Verstoß gegen § 157 Abs 1 Z 1 StPO durch unvollständige Belehrung einer Zeugin über ein ihr wegen Selbstbezichtigungsgefahr zukommendes Zeugnisverweigerungsrecht in der Hauptverhandlung ist im Gegensatz zu § 152 Abs 1 Z 1 StPO aF nicht mehr mit Nichtigkeit bewehrt (§ 159 Abs 3 zweiter Satz StPO).« Ein Verstoß gegen die Information über das Verweigerungsrecht aus Selbstbezichtigungsgefahr (§ 157 Abs 1 Z 1) ist anders als nach früherem Recht nicht mehr mit Nichtigkeit bewehrt (`nichtigkeitDesAussageteils`, Z 1: nicht geregelt).
* § 159, OGH **RS0128603** (`ECLI:AT:OGH0002:2013:RS0128603`, 14Os10/13x; 2013-03-05): »Ein Aussageverweigerungsrecht kommt dem Sachwalter nicht in dieser Funktion, sondern nur als Angehörigem eines der in § 157 Abs 1 StPO genannten Personenkreise unter den dortigen Voraussetzungen zu.« Ein Aussageverweigerungsrecht kommt dem Sachwalter nicht in dieser Funktion, sondern nur als Angehörigem eines der in § 157 Abs 1 genannten Personenkreise zu (`verweigerungsrechtDesSachwalters`).

**Gelesen und nicht übernommen:**
* RS0097871 (Amtsgeheimnis nach § 151 Z 2 alt erfasst nur Umstände, die dem Beamten im Dienstwege bekannt wurden und deren Veröffentlichung Dienstinteressen gefährden würde): Die Rechtsfolge ist die Wertung, ob eine gesetzliche Geheimhaltungspflicht besteht; das Modell nimmt sie als Eingabe (`gesetzlicheGeheimhaltungspflichtBetroffen`).
* RS0097797 (die Dienstbehörde entscheidet, ob die Aussage die Amtsverschwiegenheit verletzen würde, das Gericht prüft, ob die Voraussetzungen in Frage kommen): Wer die Voraussetzung prüft, ist keine Rechenregel; das Ergebnis der Prüfung ist Eingabe.
* RS0097791 (ein Bundesminister hat keinen Vorgesetzten und kann sich nicht entbinden lassen, er entscheidet selbst über die Berufung auf das Amtsgeheimnis): Sonderfall der Entbindung; die Entbindung ist Eingabe (`entbindung`).
* RS0112986, RS0133951 und RS0112987 (Anforderungen der Verfahrensrüge nach § 281 Abs 1 Z 3 und Behandlung der in der Hauptverhandlung vorgekommenen Aussagen als Verfahrensmangel): Rechtsmittelrecht (Nichtigkeitsbeschwerde), nicht Gegenstand dieses Moduls.
* RS0098015, RS0107370 und RS0097584 (psychiatrische oder psychologische Untersuchung von Zeugen nur mit Zustimmung und bei objektiven Bedenken gegen die Wahrnehmungsfähigkeit): gerechnet in `untersuchungDesZeugen`; die Rechtssätze nennen §§ 150, 151 Z 3 und 132 f alt (heute sinngemäß § 155 Abs 1 Z 4).
* RS0097491 (ein sachverständiger Zeuge kann ein Sachverständigengutachten nicht ersetzen; § 150 alt): kein Baustein für die Rechnung der Zeugenvorschriften; die Abgrenzung von Zeuge und Sachverständigem ist keine Rechenregel (Eingabe `istZeuge`).
* RS0097663 (Aussage vor dem Untersuchungsrichter unter ausdrücklichem Verzicht, in der Hauptverhandlung Entschlagung: Aussage darf nicht benützt werden, kann aber Anlass zur Verfolgung sein; §§ 197, 199a StG alt): Verwertung und Strafverfolgung, nicht Gegenstand dieses Moduls.
* RS0038794 (Erscheinens- und Aussagepflicht der Zeugen als Schutzgesetz nach § 1311 ABGB): Zivilrecht (Schadenersatz), nicht Gegenstand dieses Moduls.
* RS0117928 und RS0111315 und RS0117927 (der Entschlagungsberechtigte hat kein Recht, nicht zu erscheinen; die Entschlagungserklärung kann vor der Hauptverhandlung abgegeben werden und gilt unabhängig von der richterlichen Belehrung): Die Pflicht, die Ladung zu befolgen, ist von den Befreiungsgründen unabhängig (`ErkundigungenVernehmungen.ladungBefolgenPflicht`); ein eigener Baustein hätte nur wirkungslose Parameter.
* RS0097400, RS0096345 und RS0117955 (Verlesung früherer Beschuldigtenangaben bei Entschlagung, Beweiswürdigung der Entschlagung, Anfechtung bei Grundrechtsverletzung): Beweisverwertung und Rechtsmittel, nicht Gegenstand dieses Moduls.
* RS0097908 (ein Verstoß gegen § 153 alt, die Belehrung über das Recht, einzelne Fragen zu verweigern, ist nicht mit Nichtigkeit bedroht): Die heutige Fassung nennt in § 159 Abs 3 Satz 2 nur § 157 Abs 1 Z 2 bis 5; für Verweigerungsrechte nach § 158 sagt § 159 Abs 3 nichts (`nichtigkeitDesAussageteils`, nicht geregelt).
* RS0097678 (Zweck der Befreiung ist der Schutz der Angehörigen, der Beschuldigte hat keinen Anspruch auf Ausübung): Das Modell gibt dem Beschuldigten kein Recht; ein Baustein wäre nur eine Konstante.
* RS0097927 (das Recht zur Verweigerung besteht auch, wenn der Zeuge über Umstände aussagen soll, derentwegen er rechtskräftig abgeurteilt ist): Die Rechtskraft ist im Modell keine Eingabe; das Recht hängt nach § 158 Abs 1 Z 1 an der Wertung ‚Schande oder Gefahr‘.
* RS0097615 (ein Strafunmündiger kann sich durch Aussage nicht der Gefahr der Verfolgung aussetzen, hat aber möglicherweise das Recht nach § 153 alt): Das Verweigerungsrecht wegen Selbstbezichtigungsgefahr ist § 157 Abs 1 Z 1 und nicht Teil des Pakets.
* RS0124162 (Analogieverbot und Umkehrschluss aus § 159 Abs 3 letzter Satz: Verwendungsverbote nur in Ausnahmefällen): Argument zur Beweisverwertung der Vorführung, kein Satz zu den Voraussetzungen der Nichtigkeit.
* RS0105899 (Zeugnispflicht vor dem Untersuchungskommissär des Disziplinarrates, §§ 159, 160 alt): Disziplinarrecht der Rechtsanwälte und frühere Zählung, nicht Gegenstand dieses Moduls.
* RS0097524 (Androhung oder Verhängung einer Ordnungsstrafe zur Erzwingung des Erscheinens eines Beschuldigten ist gesetzwidrig; Entscheidung von 1968): Das Erscheinen des Beschuldigten und die Vorführung regelt § 153 Abs 2 und 3 (`ErkundigungenVernehmungen.vorfuehrungWegenAusbleibens`); Zwangsmittel stehen in `StPO.ZwangsgewaltBeugemittelOrdnungsstrafen`.
* RW0000690 (Eigentumsvorbehalt und Veruntreuung, § 133 StGB): nicht einschlägig, die Entscheidung nennt § 159 nur in anderem Zusammenhang.
* RS0132694 (Recht auf schriftliche Übersetzung des Urteils, § 56): nicht einschlägig zu § 156 und in `StPO.Uebersetzungshilfe` gerechnet.
* RG0000121 und RL0000067 (kontradiktorische Vernehmung nach § 165, Opfer und § 485 Abs 1 Z 2): gerechnet in `StPO.KontradiktorischeVernehmung`.
Zu § 154 und § 158 und § 159 sind alle Rechtssätze abgefragt; zu § 155 und § 156 ebenfalls.

## Spannungen

**Spannung zwischen Wortlaut und Rechtssatz (RS0132443, § 156 Abs 2):** Der Text nimmt nur ‚eine erwachsene Person, die als Privatbeteiligte am Verfahren mitwirkt (§ 67)‘ von der Befreiung nach Abs 1 Z 1 aus. Der Rechtssatz RS0132443 wendet das analog auf erwachsene Personen an, die die Ermächtigung zur Strafverfolgung gegen den beschuldigten Angehörigen erteilt haben. Das Modell führt beide Sichten: Nach dem Wortlaut bleibt die Befreiung der Ermächtigenden (Eingabe ‚Rechtssatz analog‘ `nein`), nach dem Rechtssatz entfällt sie (`ja`); ohne Entscheidung der Lesart bleibt das Ergebnis `offen`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Wahrgenommen haben könnte … darüber im Verfahren aussagen soll‘ (§ 154 Abs 1):** Beide Teile sind hier Voraussetzung der Begriffsbildung (alle Merkmale ‚und‘); ob jemand wahrgenommen haben ‚könnte‘, ist eine Eingabe (Tatsache); fehlt ein Merkmal, sagt die Definition nichts.
* **‚Soweit sie nicht davon entbunden wurden‘ (§ 155 Abs 1 Z 2) und ‚jedenfalls nicht‘ (Abs 2):** Die Entbindung ist Eingabe (Umfang nach RS0053564); Abs 2 nimmt die Wahrnehmungen im Dienst der Strafrechtspflege und die Fälle der Anzeigepflicht (§ 78) von der Verpflichtung aus, so dass das Verbot dort nicht gilt (`nichtGeregelt`).
* **‚Soweit‘ und ‚unfähig‘ (§ 155 Abs 1 Z 3 und 4):** Teilweise Verbote werden nicht je Frage gerechnet; die Unfähigkeit ist Wertung der Erwiesenheit (RS0097903) und der gerichtlichen Ermittlung (RS0123443).
* **‚Erwachsene Person‘ (§ 156 Abs 2):** Das Modell setzt das Alter von 18 Jahren an (Volljährigkeit).
* **‚Besteht … nur gegenüber einem von ihnen‘ und ‚nur dann befreit, wenn eine Trennung … nicht möglich ist‘ (§ 156 Abs 3 Satz 1):** ‚Nur dann‘ macht die Unmöglichkeit der Trennung zur notwendigen Bedingung der Befreiung hinsichtlich der anderen Beschuldigten (`ja` ergibt ausgeschlossen); ist sie unmöglich, besteht die Befreiung (`nein`).
* **‚Die Beantwortung einzelner Fragen können verweigern‘ und ‚unerlässlich‘ (§ 158):** Die Gründe sind hinreichend; fehlt eine Voraussetzung, sagt der Absatz nichts. Die Weigerung kann nach Abs 2 trotzdem überwunden werden, wenn die Aussage wegen ihrer besonderen Bedeutung unerlässlich ist (RS0134020: zwingende Erforderlichkeit zur Wahrheitsfindung als Eingabe).
* **‚Vor Beginn … zu informieren‘ und ‚Werden Anhaltspunkte … erst während der Vernehmung bekannt‘ (§ 159 Abs 1):** Das Modell unterscheidet die Pflicht nach dem Zeitpunkt, zu dem die Anhaltspunkte bekannt werden (RS0113610: erst bei offenbarer Sachverhaltsgrundlage).
* **‚Hat … nicht ausdrücklich verzichtet‘ (§ 159 Abs 3 Satz 1) und ‚nicht rechtzeitig informiert‘ (Satz 2):** Die Nichtigkeit ist hinreichend begründet (`besteht`); sonst sagt der Satz nichts. Satz 2 betrifft nur das Recht nach § 157 Abs 1 Z 2 bis 5, nicht Z 1 (RS0124907) und nicht § 158.
* **‚Jener Teil seiner Aussage‘ (§ 159 Abs 3 Satz 2):** Das Modell rechnet die Nichtigkeit des Teils, auf den sich das Verweigerungsrecht bezieht (Eingabe), und die Pflicht zur Vernichtung des Protokolls insoweit (Satz 3).

## Befunde

* **Zeuge (`zeuge_beispiele_154`, `gegenstand_der_aussage_beispiele`, `vertretung_beispiele_154`):** Der Beschuldigte des Verfahrens ist nicht Zeuge (RS0097675), die Aussagepflicht besteht, sie ist höchstpersönlich; Gegenstand sind Tatsachenwahrnehmungen und tatsächliche Prämissen.
* **Verbote (`zeugenverbot_beispiele`, `entbindung_beispiele_154`, `untersuchung_beispiele_154`, `zeugenverbot_geistlicher_und_umgehung`):** Geistliche über Anvertrautes, Beamte über Geheimnisse (ohne Entbindung, nicht im Dienst der Strafrechtspflege oder bei Anzeigepflicht), Personen mit Zugang zu klassifizierten Informationen, Unfähige (erwiesen, gerichtlich ermittelt); die Vernehmung ist bei sonstiger Nichtigkeit unzulässig (Brücke zu § 144).
* **Befreiung (`befreiung_beispiele_154`, `befreiung_ohne_altersgrenze`, `befreiung_opfer_beispiele`, `befreiung_teil_beispiele`, `befreiung_bleibt_beispiele`):** Angehörige nach § 72 StGB (Lebensgefährte nur bei Bestehen, erwachsene Privatbeteiligte ausgenommen, Lesart für Ermächtigende), besonders schutzbedürftige Opfer, wenn eine kontradiktorische Vernehmung vorausgegangen ist und die Parteien Gelegenheit zur Teilnahme hatten (Bekanntgabe von Ort, Zeit und Gegenstand nur als Voraussetzung der Gelegenheit); Teilbefreiungen nach § 156 Abs 3 nur bei fehlender Trennungsmöglichkeit (notwendige Bedingung, keine hinreichende); kein Entfall bei neuen Ergebnissen.
* **Verweigerung (`verweigerung_beispiele_154`):** Die drei Gründe nach § 158 Abs 1 als je eine Wertung; Aussagepflicht trotz Weigerung nur, wenn die Aussage zwingend erforderlich ist.
* **Information und Nichtigkeit (`information_beispiele_154`, `nichtigkeit_beispiele_154`, `sachwalter_beispiele`):** Pflicht zur Information vor Beginn oder sobald die Anhaltspunkte bekannt werden; Glaubhaftmachung; Nichtigkeit der gesamten Aussage bei fehlendem ausdrücklichem Verzicht nach § 156 Abs 1 Z 1, des Teils bei verspäteter Information (nicht für Z 1 des § 157 und nicht für § 158); Protokoll zu vernichten.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. ‚Beamte‘ nach § 74 Abs 1 Z 4 bis 4c StGB, Angehörige nach § 72 StGB (hier die Beziehung `StGB.Koerperverletzung.Beziehung`) und die Verschwiegenheit nach § 18 Abs 1 des Informationsordnungsgesetzes liegen außerhalb des Moduls.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-06.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 85 Mutanten, 73 gültig, 70 getötet, 3 überlebt, 12 ungültig. Die 3 Überlebenden vertauschen nur die Operanden oder die Klammerung von `Wertung.und` oder `Wertung.oder` (gleichwertig). Sätze ohne brechenden Mutanten (die geprüften Definitionen haben keinen gültigen Mutanten oder der Satz ist eine Brücke zu einem Baustein außerhalb des Moduls): `gegenstand_der_aussage_beispiele`, `vertretung_beispiele_154`, `befreiung_teil_beispiele`.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht abgebildet sind innerhalb der Stellen der Begriff der ‚Schande‘ und des ‚unmittelbaren und bedeutenden vermögensrechtlichen Nachteils‘, der ‚höchstpersönliche Lebensbereich‘ (Wertungen als Eingaben), die Zuständigkeit der Dienstbehörde für die Entbindung und die genaue Reichweite von ‚soweit‘ bei Teilverboten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 154, 155, 156, 158, 159 StPO, OGH RS0097675, RS0129965, RS0097545, RS0097540, RS0097632, RS0097573, RS0097903, RS0123443, RS0054660, RS0097877, RS0053564, RS0097509, RS0097611, RS0132443, RS0128501, RS0118084, RS0131839, RS0097865, RS0134020, RS0113610, RS0113818, RS0121050, RS0098017, RS0124907, RS0128603 | `zeuge_beispiele_154`, `gegenstand_der_aussage_beispiele`, `vertretung_beispiele_154`, `zeugenverbot_beispiele`, `entbindung_beispiele_154`, `untersuchung_beispiele_154`, `zeugenverbot_geistlicher_und_umgehung`, `befreiung_beispiele_154`, `befreiung_ohne_altersgrenze`, `befreiung_opfer_beispiele`, `befreiung_teil_beispiele`, `befreiung_bleibt_beispiele`, `verweigerung_beispiele_154`, `information_beispiele_154`, `nichtigkeit_beispiele_154`, `sachwalter_beispiele`

namespace AustrianLawLean.StPO.ZeugenAussagepflichtBefreiung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Koerperverletzung (Beziehung istAngehoeriger72)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 154: Zeuge und Wahrheitspflicht -/

/-- § 154 Abs 1: Zeuge ist eine vom Beschuldigten verschiedene Person, die zur Aufklärung der Straftat wesentliche oder sonst den Gegenstand des Verfahrens betreffende Tatsachen mittelbar oder unmittelbar wahrgenommen haben könnte und darüber im Verfahren aussagen soll (`besteht`, wenn alle drei Merkmale vorliegen; der Beschuldigte des Verfahrens ist nicht Zeuge, `ausgeschlossen`: auch nicht für eine Tat, deretwegen er nicht angeklagt ist, RS0097675; sonst `nichtGeregelt`).
    * @key p154/abs1 -/
def istZeuge (beschuldigterDiesesVerfahrens wahrgenommenHabenKoennte aussagenSoll : Bool) : Ausgang :=
  if beschuldigterDiesesVerfahrens then .ausgeschlossen
  else if wahrgenommenHabenKoennte && aussagenSoll then .besteht else .nichtGeregelt

/-- § 154 Abs 2: Zeugen sind verpflichtet, richtig und vollständig auszusagen (`besteht` für den Zeugen nach Abs 1); für andere Personen sagt der Absatz nichts (`nichtGeregelt`). Befreiungen und Verweigerungsrechte (§§ 156, 158) nehmen der Pflicht nicht ihre Geltung im Übrigen; sie stehen in eigenen Bausteinen.
    * @key p154/abs2 -/
def aussagepflicht (zeuge : Ausgang) : Ausgang :=
  match zeuge with
  | .besteht => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-- Was ein Zeuge aussagen könnte (RS0097545, RS0097540, RS0097573, RS0097632): eine wahrgenommene Tatsache, eine tatsächliche Prämisse einer Meinung, ein subjektiver Eindruck, eine Meinung oder Wertung, eine Schlussfolgerung oder rechtliche Beurteilung. -/
inductive Aussageinhalt where
  | wahrgenommeneTatsache
  | tatsaechlichePraemisse
  | subjektiverEindruck
  | meinungOderWertung
  | schlussfolgerungOderRechtlicheBeurteilung
  deriving DecidableEq, Repr

/-- Gegenstand einer Zeugenaussage nach RS0097545, RS0097540, RS0097573 und RS0097632 (sinngemäß zu § 154 Abs 1: ‚Tatsachen … wahrgenommen‘): Wahrgenommene Tatsachen und tatsächliche Prämissen sind Gegenstand (`besteht`); Eindrücke, Meinungen, Wertungen, Schlussfolgerungen und rechtliche Beurteilungen ‚grundsätzlich‘ nicht (`ausgeschlossen`), es sei denn, eine Ausnahme vom Grundsatz liegt vor (`nichtGeregelt`; offen bleibt `offen`).
    * Rechtsprechung zu § 154 Abs 1 (RS0097545, RS0097540, RS0097573, RS0097632). -/
def gegenstandDerAussage (a : Aussageinhalt) (ausnahmeVomGrundsatz : Wertung) : Ausgang :=
  match a with
  | .wahrgenommeneTatsache | .tatsaechlichePraemisse => .besteht
  | _ => match ausnahmeVomGrundsatz with | .nein => .ausgeschlossen | .ja => .nichtGeregelt | .offen => .offen

/-- Was ein Zeuge durch einen Vertreter tun kann (RS0129965): prozessuale Rechte (Erklärung, Beschwerde) oder die Aussage selbst. -/
inductive Zeugenhandlung where
  | prozessualesRecht
  | aussage
  deriving DecidableEq, Repr

/-- RS0129965 (zu § 154 Abs 2): Zeugen können sich zur Ausübung prozessualer Rechte eines Vertreters bedienen (`besteht`); die Pflicht zur Aussage ist höchstpersönlich und unvertretbar (`ausgeschlossen`).
    * Rechtsprechung zu § 154 Abs 2 (RS0129965). -/
def vertretungMoeglich : Zeugenhandlung → Ausgang
  | .prozessualesRecht => .besteht
  | .aussage => .ausgeschlossen

/-! ## § 155: Verbot der Vernehmung als Zeuge -/

/-- § 155 Abs 1 Satz 1 und Z 1: Geistliche dürfen als Zeugen bei sonstiger Nichtigkeit nicht über das vernommen werden, was ihnen in der Beichte oder sonst unter dem Siegel geistlicher Amtsverschwiegenheit anvertraut wurde (`ausgeschlossen`); sonst sagt die Bestimmung nichts (`nichtGeregelt`).
    * @key p155/abs1/z1 -/
def zeugenverbotGeistlicher (geistlicher anvertrautInDerBeichteOderUnterDemSiegel : Bool) : Ausgang :=
  if geistlicher && anvertrautInDerBeichteOderUnterDemSiegel then .ausgeschlossen else .nichtGeregelt

/-- Der Umfang einer Entbindung von der Verschwiegenheit. -/
inductive Entbindung where
  | keine
  | vollstaendig
  | nachFaktenBeschraenkt
  | nachPhasenBeschraenkt
  deriving DecidableEq, Repr

/-- Ist die Entbindung wirksam, soweit der Gegenstand der Vernehmung erfasst ist? Eine vollständige ja; eine nach Fakten beschränkte nur, soweit der Gegenstand von den entbundenen Fakten erfasst ist; eine nach Phasen desselben Vorgangs beschränkte nicht (RS0053564: die beschränkte Entbindung schließt die Vernehmung insoweit aus); keine nein.
    * Rechtsprechung zu § 155 Abs 1 Z 2 (RS0053564). -/
def entbindungWirksam (e : Entbindung) (gegenstandVonEntbundenenFaktenErfasst : Bool) : Bool :=
  match e with
  | .vollstaendig => true
  | .nachFaktenBeschraenkt => gegenstandVonEntbundenenFaktenErfasst
  | .nachPhasenBeschraenkt | .keine => false

/-- § 155 Abs 1 Satz 1 und Z 2, Abs 2: Beamte (§ 74 Abs 1 Z 4 bis 4c StGB) dürfen bei sonstiger Nichtigkeit nicht als Zeugen vernommen werden über Umstände, hinsichtlich derer sie einer gesetzlichen Verpflichtung zur Geheimhaltung unterliegen, soweit sie nicht davon entbunden wurden (`ausgeschlossen`, wenn die Geheimhaltungspflicht besteht und nicht wirksam entbunden ist). Eine Verpflichtung zur Geheimhaltung besteht jedenfalls nicht, soweit der Zeuge im Dienst der Strafrechtspflege Wahrnehmungen zum Gegenstand des Verfahrens gemacht hat oder Anzeigepflicht (§ 78) besteht (Abs 2; das deckt sich mit RS0054660 und RS0097877): Dann sagt die Bestimmung nichts (`nichtGeregelt`). Sonst, ohne die Voraussetzungen, `nichtGeregelt`; ist die Geheimhaltungspflicht offen, bleibt das Ergebnis `offen`.
    * @key p155/abs1/z2
    * @key p155/abs2 -/
def zeugenverbotBeamter (beamter : Bool) (gesetzlicheGeheimhaltungspflichtBetroffen : Wertung) (entbindungWirksamFuerGegenstand imDienstDerStrafrechtspflegeWahrgenommen anzeigepflicht : Bool) : Ausgang :=
  if !beamter || entbindungWirksamFuerGegenstand || imDienstDerStrafrechtspflegeWahrgenommen || anzeigepflicht then .nichtGeregelt
  else AustrianLawLean.StPO.AntragEinstellung.vonWertungVerbot gesetzlicheGeheimhaltungspflichtBetroffen

/-- § 155 Abs 1 Satz 1 und Z 3: Personen, denen Zugang zu klassifizierten Informationen des Nationalrates oder des Bundesrates gewährt wurde, dürfen bei sonstiger Nichtigkeit nicht als Zeugen vernommen werden, soweit sie nach § 18 Abs 1 des Informationsordnungsgesetzes zur Verschwiegenheit verpflichtet sind (`ausgeschlossen`); eine Entbindung nennt Z 3 nicht. Sonst `nichtGeregelt`.
    * @key p155/abs1/z3 -/
def zeugenverbotKlassifizierteInformationen (zugangGewaehrt zurVerschwiegenheitVerpflichtet : Bool) : Ausgang :=
  if zugangGewaehrt && zurVerschwiegenheitVerpflichtet then .ausgeschlossen else .nichtGeregelt

/-- § 155 Abs 1 Satz 1 und Z 4: Personen, die wegen einer psychischen Krankheit, einer vergleichbaren Beeinträchtigung ihrer Entscheidungsfähigkeit oder aus einem anderen Grund unfähig sind, die Wahrheit anzugeben, dürfen bei sonstiger Nichtigkeit nicht als Zeugen vernommen werden. Die Unfähigkeit muss erwiesenermaßen vorliegen (RS0097903) und eine Abstandnahme von der Befragung ist nur aufgrund der vom erkennenden Gericht unter Gelegenheit der Parteien ermittelten Aussageunfähigkeit zulässig (RS0123443): `unfaehigErwiesenUndVomGerichtErmittelt` (`ja`: `ausgeschlossen`, `nein`: `nichtGeregelt`, `offen`: `offen`).
    * @key p155/abs1/z4 -/
def zeugenverbotUnfaehigkeit (unfaehigErwiesenUndVomGerichtErmittelt : Wertung) : Ausgang :=
  AustrianLawLean.StPO.AntragEinstellung.vonWertungVerbot unfaehigErwiesenUndVomGerichtErmittelt

/-- § 155 Abs 1 Satz 1 (‚bei sonstiger Nichtigkeit‘): Wird eine Person trotz eines Verbots nach Z 1 bis 4 als Zeuge vernommen, ist die Vernehmung nichtig (`besteht`); sonst `nichtGeregelt`.
    * @key p155/abs1/satz1 -/
def nichtigkeitDerVernehmung (verbotNachZ1Bis4 : Ausgang) (trotzdemVernommen : Bool) : Ausgang :=
  if verbotNachZ1Bis4 = .ausgeschlossen && trotzdemVernommen then .besteht
  else if verbotNachZ1Bis4 = .offen && trotzdemVernommen then .offen else .nichtGeregelt

/-- Rechtssatz-Lesart zur Untersuchung eines Zeugen (RS0098015, RS0107370, RS0097584 zu den früheren §§ 150, 151 Z 3 und 132 f): Die psychiatrische oder psychologische Untersuchung des Geisteszustands eines Zeugen ist an seine Zustimmung gebunden und setzt objektive Momente voraus, die seine Wahrnehmungs- und Wiedergabefähigkeit in Frage stellen (beides notwendige Bedingungen: fehlt eine, ist die Untersuchung `ausgeschlossen`; sonst `nichtGeregelt`).
    * Rechtsprechung zu § 155 Abs 1 Z 4 (RS0098015, RS0107370, RS0097584). -/
def untersuchungDesZeugen (zustimmungDesZeugen objektiveMomenteStellenFaehigkeitInFrage : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.und zustimmungDesZeugen objektiveMomenteStellenFaehigkeitInFrage)

/-! ## § 156: Aussagebefreiung -/

/-- § 156 Abs 1 Satz 1, Z 1 und Abs 2: Von der Pflicht zur Aussage sind Personen befreit, die im Verfahren gegen einen Angehörigen (§ 72 StGB) aussagen sollen (`besteht`). Ein Lebensgefährte (§ 72 Abs 2 StGB) ist nur befreit, wenn die Lebensgemeinschaft zur Zeit der Vernehmung besteht (RS0097509). Nach Abs 1 Z 1 ist eine erwachsene (mindestens 18 Jahre alte) Person, die als Privatbeteiligte am Verfahren mitwirkt (§ 67), nicht befreit (`ausgeschlossen`); das gilt nach RS0132443 analog für erwachsene Personen, die die Ermächtigung zur Strafverfolgung erteilt haben, wenn die Lesart `rechtssatzAnalog` `ja` ist (`nein`: Wortlaut, Befreiung bleibt; `offen`: bleibt `offen`). Das Alter nimmt der Befreiung sonst nichts (RS0097611). Kein Angehöriger: `nichtGeregelt`.
    * @key p156/abs1/satz1
    * @key p156/abs1/z1
    * @key p156/abs2 -/
def aussagebefreiungAngehoeriger (b : Beziehung) (lebensgemeinschaftBestehtZurVernehmung : Bool) (alterJahre : Nat)
    (alsPrivatbeteiligterBeteiligt hatErmaechtigungZurStrafverfolgungErteilt : Bool) (rechtssatzAnalog : Wertung) : Ausgang :=
  let angehoeriger :=
    match b with
    | .fremd => false
    | .lebensgefaehrte => lebensgemeinschaftBestehtZurVernehmung
    | _ => true
  if !angehoeriger then .nichtGeregelt
  else if alsPrivatbeteiligterBeteiligt && decide (18 ≤ alterJahre) then .ausgeschlossen
  else if hatErmaechtigungZurStrafverfolgungErteilt && decide (18 ≤ alterJahre) then
    (match rechtssatzAnalog with | .ja => .ausgeschlossen | .nein => .besteht | .offen => .offen)
  else .besteht

/-- Die Wertung ‚besonders schutzbedürftiges Opfer‘ aus dem Ergebnis von `OpferSchutzInformation.besondersSchutzbeduerftig`: `besteht` ist `ja`, `offen` ist `offen`, sonst `nein`. -/
def schutzbeduerftigAlsWertung : Ausgang → Wertung
  | .besteht => .ja
  | .offen => .offen
  | _ => .nein

/-- § 156 Abs 1 Z 2: Von der Pflicht zur Aussage sind besonders schutzbedürftige Opfer (§ 66a) befreit, wenn die Parteien Gelegenheit hatten, sich an einer vorausgegangenen kontradiktorischen Vernehmung zu beteiligen (§§ 165, 247) (`besteht`; hinreichende Bedingung, sonst `nichtGeregelt`). Eingaben: die Schutzbedürftigkeit (Wertung), dass eine kontradiktorische Vernehmung vorausgegangen ist (Tatsache), und ob die Parteien Gelegenheit zur Teilnahme hatten (Wertung). Die Gelegenheit setzt voraus, dass dem Beschuldigten nicht nur Ort und Zeit, sondern auch der Gegenstand der Befragung bekanntgegeben wurden (RS0128501): Fehlt eine Bekanntgabe, ist die Gelegenheit `nein`, die Befreiung also nicht begründet. Die Bekanntgaben sind nur Voraussetzung der Gelegenheit, ersetzen sie nicht.
    * @key p156/abs1/z2 -/
def aussagebefreiungOpfer (besondersSchutzbeduerftig : Wertung) (kontradiktorischeVernehmungVorausgegangen : Bool)
    (parteienHattenGelegenheitZurTeilnahme : Wertung) (ortUndZeitBekanntgegeben gegenstandDerBefragungBekanntgegeben : Bool) : Ausgang :=
  let gelegenheit := Wertung.und parteienHattenGelegenheitZurTeilnahme (Wertung.ofBool (ortUndZeitBekanntgegeben && gegenstandDerBefragungBekanntgegeben))
  vonWertungHinreichend (Wertung.und besondersSchutzbeduerftig (Wertung.und (Wertung.ofBool kontradiktorischeVernehmungVorausgegangen) gelegenheit))

/-- RS0118084 und RS0131839 (zu § 156 Abs 1): Das Gesetz sieht keinen Entfall der Aussagebefreiung bei Hervorkommen neuer Ergebnisse nach einer kontradiktorischen Vernehmung vor, auch nicht, wenn sie eine Kontrollbeweisführung indizieren: Der Entfall der Befreiung aus diesem Grund ist `ausgeschlossen`, wenn solche neuen Ergebnisse hervorgekommen sind; sonst stellt sich die Frage nicht (`nichtGeregelt`). Die Rechtssätze sagen nichts darüber, ob die Befreiung aus anderen Gründen entfällt.
    * Rechtsprechung zu § 156 Abs 1 (RS0118084, RS0131839). -/
def entfallDerBefreiungDurchNeueErgebnisse (neueErgebnisseNachKontradiktorischerVernehmung : Bool) : Ausgang :=
  if neueErgebnisseNachKontradiktorischerVernehmung then .ausgeschlossen else .nichtGeregelt

/-- § 156 Abs 3 Satz 1: Besteht die Befreiung im Verfahren gegen mehrere Beschuldigte nur gegenüber einem von ihnen, ist der Zeuge hinsichtlich der anderen „nur dann“ befreit, wenn eine Trennung der Aussagen nicht möglich ist: notwendige Bedingung. Ist die Trennung möglich, besteht die Befreiung hinsichtlich der anderen nicht (`ausgeschlossen`); ist sie nicht möglich, folgt daraus allein keine Befreiung (`nichtGeregelt`, die Befreiung hängt dann von den übrigen Voraussetzungen ab); offen bleibt `offen`.
    * @key p156/abs3/satz1 -/
def befreiungHinsichtlichAndererBeschuldigter (trennungDerAussagenMoeglich : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.nicht trennungDerAussagenMoeglich)

/-- § 156 Abs 3 Satz 2: Gleiches gilt, wenn sich der Befreiungsgrund nur auf einen von mehreren Sachverhalten bezieht (partielle Zeugnisbefreiung nur bei fehlender Sonderungsmöglichkeit der Aussagekomplexe, RS0097865): notwendige Bedingung, wie in Satz 1.
    * @key p156/abs3/satz2 -/
def befreiungHinsichtlichAndererSachverhalte (sonderungDerAussagekomplexeMoeglich : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.nicht sonderungDerAussagekomplexeMoeglich)

/-! ## § 158: Verweigerung einzelner Fragen -/

/-- § 158 Abs 1 Satz 1 und Z 1 bis 3: Die Beantwortung einzelner Fragen können verweigern Personen, soweit sie ansonsten sich oder einen Angehörigen der Schande oder der Gefahr eines unmittelbaren und bedeutenden vermögensrechtlichen Nachteils aussetzen würden (Z 1), Personen, die in ihrer Geschlechtssphäre verletzt wurden oder werden konnten, soweit sie Einzelheiten zu offenbaren hätten, deren Schilderung sie für unzumutbar halten (Z 2), und Personen, soweit sie Umstände aus ihrem höchstpersönlichen Lebensbereich oder dem eines anderen zu offenbaren hätten (Z 3). Jede Ziffer ist eine eigene Wertung als Eingabe; jede ist hinreichend (`besteht`, wenn eine zutrifft; sonst `nichtGeregelt`; offen bleibt `offen`, solange keine zutrifft und eine offen ist).
    * @key p158/abs1/satz1
    * @key p158/abs1/z1
    * @key p158/abs1/z2
    * @key p158/abs1/z3 -/
def verweigerungEinzelnerFragen (z1SchandeOderVermoegensnachteil z2Geschlechtssphaere z3HoechstpersoenlicherLebensbereich : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder z1SchandeOderVermoegensnachteil (Wertung.oder z2Geschlechtssphaere z3HoechstpersoenlicherLebensbereich))

/-- § 158 Abs 2: Die in Abs 1 angeführten Personen können trotz Weigerung zur Aussage verpflichtet werden, wenn dies wegen der besonderen Bedeutung ihrer Aussage für den Gegenstand des Verfahrens unerlässlich ist: Es kommt auf die zwingende Erforderlichkeit der Aussage zur Wahrheitsfindung an (RS0134020; hinreichende Bedingung der Befugnis, `besteht`; sonst `nichtGeregelt`).
    * @key p158/abs2 -/
def aussagepflichtTrotzWeigerung (zwingendErforderlichZurWahrheitsfindung : Wertung) : Ausgang :=
  vonWertungHinreichend zwingendErforderlichZurWahrheitsfindung

/-! ## § 159: Information und Nichtigkeit -/

/-- § 159 Abs 1 Satz 1: Über ihre Befreiung von der Aussagepflicht oder ihr Recht auf Verweigerung der gesamten oder eines Teiles der Aussage sind Zeugen vor Beginn ihrer Vernehmung zu informieren (`besteht`, wenn die Anhaltspunkte für ein solches Recht schon vor Beginn vorliegen; erst bei offenbar gewordener Sachverhaltsgrundlage, RS0113610, RS0113818, RS0121050). Sonst `nichtGeregelt`; offene Anhaltspunkte bleiben `offen`.
    * @key p159/abs1/satz1 -/
def informationspflicht (anhaltspunkteSchonVorBeginnDerVernehmung : Wertung) : Ausgang :=
  vonWertungHinreichend anhaltspunkteSchonVorBeginnDerVernehmung

/-- § 159 Abs 1 Satz 2: Werden Anhaltspunkte für ein solches Recht erst während der Vernehmung bekannt, ist die Information zu diesem Zeitpunkt vorzunehmen (`besteht`). Eine einmal richtig und vollständig erteilte Information genügt für fortgesetzte Vernehmungen, außer es ergeben sich zusätzliche Umstände, die augenfällig die Möglichkeit einer Verweigerung nahelegen (RS0098017; dann `besteht` wieder). Sonst `nichtGeregelt`.
    * @key p159/abs1/satz2 -/
def informationNachtraeglich (anhaltspunkteErstWaehrendDerVernehmungBekannt bereitsRichtigUndVollstaendigInformiert zusaetzlicheUmstaendeNahelegenVerweigerung : Bool) : Ausgang :=
  if anhaltspunkteErstWaehrendDerVernehmungBekannt && (!bereitsRichtigUndVollstaendigInformiert || zusaetzlicheUmstaendeNahelegenVerweigerung) then .besteht else .nichtGeregelt

/-- § 159 Abs 2 Satz 1: Ein Zeuge, der einen Befreiungs- oder Verweigerungsgrund in Anspruch nehmen will, hat diesen, soweit er nicht offenkundig ist, glaubhaft zu machen (hinreichende Bedingung der Pflicht, `besteht`; ist der Grund offenkundig, sagt der Satz nichts, `nichtGeregelt`; offen bleibt `offen`).
    * @key p159/abs2/satz1 -/
def glaubhaftmachung (grundOffenkundig : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.nicht grundOffenkundig)

/-- § 159 Abs 2 Satz 2: Darüber abgegebene Erklärungen sind zu protokollieren (`besteht`), wenn eine Erklärung abgegeben wurde; sonst `nichtGeregelt`.
    * @key p159/abs2/satz2 -/
def erklaerungenZuProtokollieren (erklaerungAbgegeben : Bool) : Ausgang :=
  if erklaerungAbgegeben then .besteht else .nichtGeregelt

/-- § 159 Abs 3 Satz 1: Hat ein Zeuge auf seine Befreiung von der Aussagepflicht nach § 156 Abs 1 Z 1 nicht ausdrücklich verzichtet, ist seine gesamte Aussage nichtig (`besteht`, wenn die Befreiung bestand und kein ausdrücklicher Verzicht vorliegt; sonst `nichtGeregelt`; offene Befreiung bleibt `offen`).
    * @key p159/abs3/satz1 -/
def nichtigkeitDerGesamtenAussage (befreiungNachParagraph156Abs1Z1 : Wertung) (ausdruecklichVerzichtet : Bool) : Ausgang :=
  if ausdruecklichVerzichtet then .nichtGeregelt else vonWertungHinreichend befreiungNachParagraph156Abs1Z1

/-- Das Verweigerungsrecht, das § 159 Abs 3 Satz 2 betrifft: nach § 157 Abs 1 Z 1 (Selbstbezichtigung), Z 2 bis 5, nach § 158 oder keines. -/
inductive Verweigerungsrecht where
  | paragraph157Abs1Z1
  | paragraph157Abs1Z2
  | paragraph157Abs1Z3
  | paragraph157Abs1Z4
  | paragraph157Abs1Z5
  | paragraph158
  | keines
  deriving DecidableEq, Repr

/-- § 159 Abs 3 Satz 2: Wurde ein Zeuge, der ein Recht auf Verweigerung der Aussage nach § 157 Abs 1 Z 2 bis 5 hat, darüber nicht rechtzeitig informiert, ist jener Teil seiner Aussage nichtig, auf den sich das Verweigerungsrecht bezieht (`besteht`). Für Z 1 (RS0124907) und für Rechte nach § 158 sagt die Bestimmung nichts (`nichtGeregelt`).
    * @key p159/abs3/satz2 -/
def nichtigkeitDesAussageteils (r : Verweigerungsrecht) (rechtzeitigInformiert : Bool) : Ausgang :=
  match r with
  | .paragraph157Abs1Z2 | .paragraph157Abs1Z3 | .paragraph157Abs1Z4 | .paragraph157Abs1Z5 => if rechtzeitigInformiert then .nichtGeregelt else .besteht
  | .paragraph157Abs1Z1 | .paragraph158 | .keines => .nichtGeregelt

/-- § 159 Abs 3 Satz 3: Das aufgenommene Protokoll ist insoweit zu vernichten (`besteht`), wenn ein Teil der Aussage nichtig ist; sonst `nichtGeregelt`.
    * @key p159/abs3/satz3 -/
def protokollZuVernichten (aussageteilNichtig : Ausgang) : Ausgang :=
  match aussageteilNichtig with
  | .besteht => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-- RS0128603 (zu § 159 Abs 3 Satz 2, § 157 Abs 1): Ein Aussageverweigerungsrecht kommt dem Sachwalter nicht in dieser Funktion zu, sondern nur als Angehörigem eines der in § 157 Abs 1 genannten Personenkreise: Gehört er keinem an, ist es `ausgeschlossen`; gehört er einem an, sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 159 Abs 3 Satz 2 (RS0128603). -/
def verweigerungsrechtDesSachwalters (gehoertEinemDerPersonenkreiseDesParagraph157Abs1An : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool gehoertEinemDerPersonenkreiseDesParagraph157Abs1An)

/-! ## Sätze -/

/-- Beispiele zu § 154: Der Beschuldigte des Verfahrens ist nicht Zeuge; die Merkmale; die Aussagepflicht. -/
theorem zeuge_beispiele_154 :
    istZeuge false true true = .besteht ∧ istZeuge true true true = .ausgeschlossen ∧ istZeuge false false true = .nichtGeregelt ∧ istZeuge false true false = .nichtGeregelt ∧
    aussagepflicht (istZeuge false true true) = .besteht ∧ aussagepflicht (istZeuge true true true) = .nichtGeregelt ∧ aussagepflicht .offen = .offen := by
  decide

theorem gegenstand_der_aussage_beispiele :
    gegenstandDerAussage .wahrgenommeneTatsache .nein = .besteht ∧ gegenstandDerAussage .tatsaechlichePraemisse .nein = .besteht ∧
    gegenstandDerAussage .meinungOderWertung .nein = .ausgeschlossen ∧ gegenstandDerAussage .subjektiverEindruck .nein = .ausgeschlossen ∧
    gegenstandDerAussage .schlussfolgerungOderRechtlicheBeurteilung .nein = .ausgeschlossen ∧ gegenstandDerAussage .meinungOderWertung .ja = .nichtGeregelt ∧
    gegenstandDerAussage .meinungOderWertung .offen = .offen := by
  decide

theorem vertretung_beispiele_154 : vertretungMoeglich .prozessualesRecht = .besteht ∧ vertretungMoeglich .aussage = .ausgeschlossen := by decide

/-- Beispiele zu § 155: Geistliche über Anvertrautes, Beamte (Geheimhaltungspflicht, Entbindung, Dienst der Strafrechtspflege, Anzeigepflicht), klassifizierte Informationen, Unfähigkeit; Nichtigkeit. -/
theorem zeugenverbot_beispiele :
    zeugenverbotGeistlicher true true = .ausgeschlossen ∧ zeugenverbotGeistlicher true false = .nichtGeregelt ∧ zeugenverbotGeistlicher false true = .nichtGeregelt ∧
    zeugenverbotBeamter true .ja false false false = .ausgeschlossen ∧ zeugenverbotBeamter true .nein false false false = .nichtGeregelt ∧
    zeugenverbotBeamter true .offen false false false = .offen ∧ zeugenverbotBeamter true .ja true false false = .nichtGeregelt ∧
    zeugenverbotBeamter true .ja false true false = .nichtGeregelt ∧ zeugenverbotBeamter true .ja false false true = .nichtGeregelt ∧
    zeugenverbotBeamter false .ja false false false = .nichtGeregelt ∧
    zeugenverbotKlassifizierteInformationen true true = .ausgeschlossen ∧ zeugenverbotKlassifizierteInformationen true false = .nichtGeregelt ∧
    zeugenverbotKlassifizierteInformationen false true = .nichtGeregelt ∧
    zeugenverbotUnfaehigkeit .ja = .ausgeschlossen ∧ zeugenverbotUnfaehigkeit .nein = .nichtGeregelt ∧ zeugenverbotUnfaehigkeit .offen = .offen ∧
    nichtigkeitDerVernehmung (zeugenverbotUnfaehigkeit .ja) true = .besteht ∧ nichtigkeitDerVernehmung (zeugenverbotUnfaehigkeit .ja) false = .nichtGeregelt ∧
    nichtigkeitDerVernehmung (zeugenverbotUnfaehigkeit .nein) true = .nichtGeregelt ∧ nichtigkeitDerVernehmung (zeugenverbotUnfaehigkeit .offen) true = .offen := by
  decide

/-- Beispiele zur Entbindung (RS0053564): Vollständig wirksam; nach Fakten beschränkt nur soweit erfasst; nach Phasen beschränkt unwirksam; keine unwirksam. Die Entbindung nimmt das Verbot nach Abs 1 Z 2 (Beamter). -/
theorem entbindung_beispiele_154 :
    entbindungWirksam .vollstaendig false = true ∧ entbindungWirksam .nachFaktenBeschraenkt true = true ∧ entbindungWirksam .nachFaktenBeschraenkt false = false ∧
    entbindungWirksam .nachPhasenBeschraenkt true = false ∧ entbindungWirksam .keine true = false ∧
    zeugenverbotBeamter true .ja (entbindungWirksam .nachPhasenBeschraenkt true) false false = .ausgeschlossen ∧
    zeugenverbotBeamter true .ja (entbindungWirksam .nachFaktenBeschraenkt true) false false = .nichtGeregelt := by
  decide

/-- Beispiele zur Untersuchung eines Zeugen (RS0098015, RS0107370, RS0097584): Zustimmung und objektive Momente sind beide notwendig. -/
theorem untersuchung_beispiele_154 :
    untersuchungDesZeugen .ja .ja = .nichtGeregelt ∧ untersuchungDesZeugen .nein .ja = .ausgeschlossen ∧ untersuchungDesZeugen .ja .nein = .ausgeschlossen ∧
    untersuchungDesZeugen .offen .ja = .offen := by
  decide

/-- Brücke zu § 144 Abs 1 (`SchutzBerufsgeheimnisse.umgehungsverbot`) und § 157 Abs 2: Das Verbot der Vernehmung von Geistlichen über Anvertrautes (§ 155 Abs 1 Z 1) und das Verbot, es durch eine Maßnahme zu umgehen (§ 144 Abs 1), stimmen im Ergebnis überein: beides ist `ausgeschlossen`; das Verbot der Vernehmung ist nicht dem dringenden Tatverdacht des Geistlichen (§ 144 Abs 3) unterworfen, das Umgehungsverbot ist es. -/
theorem zeugenverbot_geistlicher_und_umgehung :
    zeugenverbotGeistlicher true true = .ausgeschlossen ∧
    AustrianLawLean.StPO.SchutzBerufsgeheimnisse.umgehungsverbot .zeugnisverbotParagraph155Abs1Z1 .ja .ja .nein = .ausgeschlossen ∧
    AustrianLawLean.StPO.SchutzBerufsgeheimnisse.umgehungsverbot .zeugnisverbotParagraph155Abs1Z1 .ja .ja .ja = .nichtGeregelt := by
  decide

/-- Beispiele zu § 156 Abs 1 Z 1 und Abs 2: Angehörige sind befreit, der Lebensgefährte nur bei Bestehen der Lebensgemeinschaft, der erwachsene Privatbeteiligte nicht; für Ermächtigende gilt der Wortlaut (befreit) oder der Rechtssatz (nicht befreit). -/
theorem befreiung_beispiele_154 :
    aussagebefreiungAngehoeriger .ehegatte false 40 false false .nein = .besteht ∧ aussagebefreiungAngehoeriger .geradeLinie false 40 false false .nein = .besteht ∧
    aussagebefreiungAngehoeriger .sonstigerAngehoeriger false 40 false false .nein = .besteht ∧ aussagebefreiungAngehoeriger .fremd false 40 false false .nein = .nichtGeregelt ∧
    aussagebefreiungAngehoeriger .lebensgefaehrte true 40 false false .nein = .besteht ∧ aussagebefreiungAngehoeriger .lebensgefaehrte false 40 false false .nein = .nichtGeregelt ∧
    aussagebefreiungAngehoeriger .ehegatte false 40 true false .nein = .ausgeschlossen ∧ aussagebefreiungAngehoeriger .ehegatte false 17 true false .nein = .besteht ∧
    aussagebefreiungAngehoeriger .ehegatte false 18 true false .nein = .ausgeschlossen ∧
    aussagebefreiungAngehoeriger .ehegatte false 40 false true .nein = .besteht ∧ aussagebefreiungAngehoeriger .ehegatte false 40 false true .ja = .ausgeschlossen ∧
    aussagebefreiungAngehoeriger .ehegatte false 40 false true .offen = .offen ∧ aussagebefreiungAngehoeriger .ehegatte false 16 false true .ja = .besteht ∧
    aussagebefreiungAngehoeriger .ehegatte false 17 false true .ja = .besteht ∧ aussagebefreiungAngehoeriger .ehegatte false 18 false true .ja = .ausgeschlossen ∧
    aussagebefreiungAngehoeriger .ehegatte false 18 false true .nein = .besteht := by
  decide

/-- RS0097611: Das Entschlagungsrecht ist an kein Alter gebunden: Ein Kind und ein Erwachsener, der nicht Privatbeteiligter ist, sind gleichermaßen befreit. -/
theorem befreiung_ohne_altersgrenze :
    aussagebefreiungAngehoeriger .geradeLinie false 5 false false .nein = .besteht ∧ aussagebefreiungAngehoeriger .geradeLinie false 90 false false .nein = .besteht := by
  decide

/-- Beispiele zu § 156 Abs 1 Z 2 und RS0128501: Besonders schutzbedürftiges Opfer, vorausgegangene kontradiktorische Vernehmung, Gelegenheit der Parteien, nur bei Bekanntgabe von Ort, Zeit und Gegenstand der Befragung. Die Bekanntgaben allein genügen nicht (ohne Gelegenheit oder ohne vorausgegangene Vernehmung bleibt es `nichtGeregelt`). Brücke zu `OpferSchutzInformation.besondersSchutzbeduerftig`: Ein minderjähriges Opfer ist besonders schutzbedürftig. -/
theorem befreiung_opfer_beispiele :
    aussagebefreiungOpfer .ja true .ja true true = .besteht ∧ aussagebefreiungOpfer .ja true .ja true false = .nichtGeregelt ∧ aussagebefreiungOpfer .ja true .ja false true = .nichtGeregelt ∧
    aussagebefreiungOpfer .ja true .nein true true = .nichtGeregelt ∧ aussagebefreiungOpfer .ja false .ja true true = .nichtGeregelt ∧
    aussagebefreiungOpfer .ja true .offen true true = .offen ∧
    aussagebefreiungOpfer .nein true .ja true true = .nichtGeregelt ∧ aussagebefreiungOpfer .offen true .ja true true = .offen ∧
    aussagebefreiungOpfer (schutzbeduerftigAlsWertung (AustrianLawLean.StPO.OpferSchutzInformation.besondersSchutzbeduerftig .nein .nein 15)) true .ja true true = .besteht ∧
    aussagebefreiungOpfer (schutzbeduerftigAlsWertung (AustrianLawLean.StPO.OpferSchutzInformation.besondersSchutzbeduerftig .nein .nein 40)) true .ja true true = .nichtGeregelt ∧
    schutzbeduerftigAlsWertung .offen = .offen ∧ schutzbeduerftigAlsWertung .besteht = .ja ∧ schutzbeduerftigAlsWertung .nichtGeregelt = .nein ∧
    aussagebefreiungOpfer (schutzbeduerftigAlsWertung (AustrianLawLean.StPO.OpferSchutzInformation.besondersSchutzbeduerftig .offen .nein 40)) true .ja true true = .offen := by
  decide

/-- Beispiele zu § 156 Abs 3 („nur dann“, notwendige Bedingung): Ist die Trennung möglich, besteht die Befreiung hinsichtlich der anderen Beschuldigten und Sachverhalte nicht (`ausgeschlossen`); ist sie nicht möglich, folgt daraus allein keine Befreiung (`nichtGeregelt`). -/
theorem befreiung_teil_beispiele :
    befreiungHinsichtlichAndererBeschuldigter .ja = .ausgeschlossen ∧ befreiungHinsichtlichAndererBeschuldigter .nein = .nichtGeregelt ∧ befreiungHinsichtlichAndererBeschuldigter .offen = .offen ∧
    befreiungHinsichtlichAndererSachverhalte .ja = .ausgeschlossen ∧ befreiungHinsichtlichAndererSachverhalte .nein = .nichtGeregelt ∧ befreiungHinsichtlichAndererSachverhalte .offen = .offen := by
  decide

/-- RS0118084 und RS0131839: Die Befreiung entfällt nicht durch neue Ergebnisse nach der kontradiktorischen Vernehmung; ohne solche Ergebnisse stellt sich die Frage nicht. -/
theorem befreiung_bleibt_beispiele :
    entfallDerBefreiungDurchNeueErgebnisse true = .ausgeschlossen ∧ entfallDerBefreiungDurchNeueErgebnisse false = .nichtGeregelt := by decide

/-- Beispiele zu § 158: Jede der drei Ziffern begründet für sich die Weigerung; trifft keine zu, sagt § 158 Abs 1 nichts; die zwingend erforderliche Aussage nach Abs 2. -/
theorem verweigerung_beispiele_154 :
    verweigerungEinzelnerFragen .ja .nein .nein = .besteht ∧ verweigerungEinzelnerFragen .nein .ja .nein = .besteht ∧
    verweigerungEinzelnerFragen .nein .nein .ja = .besteht ∧ verweigerungEinzelnerFragen .nein .nein .nein = .nichtGeregelt ∧
    verweigerungEinzelnerFragen .nein .nein .offen = .offen ∧ verweigerungEinzelnerFragen .offen .ja .nein = .besteht ∧
    aussagepflichtTrotzWeigerung .ja = .besteht ∧ aussagepflichtTrotzWeigerung .nein = .nichtGeregelt ∧ aussagepflichtTrotzWeigerung .offen = .offen := by
  decide

/-- Beispiele zu § 159 Abs 1 und 2: Information vor Beginn, nachträglich (erst bei Bekanntwerden, bei fortgesetzten Vernehmungen nur bei neuen Umständen), Glaubhaftmachung, Protokollierung. -/
theorem information_beispiele_154 :
    informationspflicht .ja = .besteht ∧ informationspflicht .nein = .nichtGeregelt ∧ informationspflicht .offen = .offen ∧
    informationNachtraeglich true false false = .besteht ∧ informationNachtraeglich true true false = .nichtGeregelt ∧ informationNachtraeglich true true true = .besteht ∧
    informationNachtraeglich false false false = .nichtGeregelt ∧
    glaubhaftmachung .nein = .besteht ∧ glaubhaftmachung .ja = .nichtGeregelt ∧ glaubhaftmachung .offen = .offen ∧
    erklaerungenZuProtokollieren true = .besteht ∧ erklaerungenZuProtokollieren false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 159 Abs 3: Nichtigkeit der gesamten Aussage bei fehlendem Verzicht, des Teils bei verspäteter Information (nicht für Z 1 und § 158), Vernichtung des Protokolls. -/
theorem nichtigkeit_beispiele_154 :
    nichtigkeitDerGesamtenAussage .ja false = .besteht ∧ nichtigkeitDerGesamtenAussage .ja true = .nichtGeregelt ∧ nichtigkeitDerGesamtenAussage .nein false = .nichtGeregelt ∧
    nichtigkeitDerGesamtenAussage .offen false = .offen ∧
    nichtigkeitDesAussageteils .paragraph157Abs1Z2 false = .besteht ∧ nichtigkeitDesAussageteils .paragraph157Abs1Z5 false = .besteht ∧
    nichtigkeitDesAussageteils .paragraph157Abs1Z4 true = .nichtGeregelt ∧ nichtigkeitDesAussageteils .paragraph157Abs1Z1 false = .nichtGeregelt ∧
    nichtigkeitDesAussageteils .paragraph158 false = .nichtGeregelt ∧ nichtigkeitDesAussageteils .keines false = .nichtGeregelt ∧
    protokollZuVernichten (nichtigkeitDesAussageteils .paragraph157Abs1Z3 false) = .besteht ∧
    protokollZuVernichten (nichtigkeitDesAussageteils .paragraph157Abs1Z1 false) = .nichtGeregelt ∧ protokollZuVernichten .offen = .offen := by
  decide

/-- RS0128603: Der Sachwalter hat das Recht nur, wenn er einem Personenkreis des § 157 Abs 1 angehört. -/
theorem sachwalter_beispiele :
    verweigerungsrechtDesSachwalters false = .ausgeschlossen ∧ verweigerungsrechtDesSachwalters true = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.ZeugenAussagepflichtBefreiung
