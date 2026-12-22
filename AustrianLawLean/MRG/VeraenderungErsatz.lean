import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.MRG.Mietzins

/-!
# Veränderung, Ersatz, Untervermietung, Unternehmensübergang, Wohnungstausch, Mietzins (§§ 9, 10, 11, 12a, 13, 15 MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): § 9 (`NOR40026132`), § 10 (`NOR40080532`), § 11 (`NOR12032561`), § 12a (`NOR40080535`), § 13 (`NOR12032503`), § 15 (`NOR40148630`).

Zitate:
* **§ 9 MRG:**
  * § 9 Abs 1 Satz 1: „Der Hauptmieter hat eine von ihm beabsichtigte wesentliche Veränderung (Verbesserung) des Mietgegenstandes dem Vermieter anzuzeigen.“
  * § 9 Abs 1 Satz 2: „Lehnt der Vermieter nicht innerhalb von zwei Monaten nach Zugang der Anzeige die beabsichtigte Veränderung ab, so gilt seine Zustimmung als erteilt.“
  * § 9 Abs 1 Satz 3: „Der Vermieter kann seine Zustimmung und eine erforderliche Antragstellung bei der Baubehörde nicht verweigern wenn,“
  * § 9 Abs 1 Z 1: „die Veränderung dem jeweiligen Stand der Technik entspricht,“
  * § 9 Abs 1 Z 2: „die Veränderung der Übung des Verkehrs entspricht und einem wichtigen Interesse des Hauptmieters dient,“
  * § 9 Abs 1 Z 3: „die einwandfreie Ausführung der Veränderung gewährleistet ist,“
  * § 9 Abs 1 Z 4: „der Hauptmieter die Kosten trägt,“
  * § 9 Abs 1 Z 5: „durch die Veränderung keine Beeinträchtigung schutzwürdiger Interessen des Vermieters oder eines anderen Mieters zu besorgen ist,“
  * § 9 Abs 1 Z 6: „durch die Veränderung keine Schädigung des Hauses, im besonderen keine Beeinträchtigung der äußeren Erscheinung des Hauses, erfolgt,“
  * § 9 Abs 1 Z 7: „die Veränderung keine Gefahr für die Sicherheit von Personen und Sachen bewirkt.“
  * § 9 Abs 2 Satz 1: „Die Voraussetzung des Abs. 1 Z 2 ist jedenfalls gegeben, wenn es sich handelt um“
  * § 9 Abs 2 Z 1: „die Errichtung oder die den Erfordernissen der Haushaltsführung dienende Umgestaltung von Wasserleitungs-, Lichtleitungs-, Gasleitungs-, Beheizungs- (einschließlich der Einrichtung von zentralen Wärmeversorgungsanlagen) oder sanitären Anlagen,“
  * § 9 Abs 2 Z 2: „die der Senkung des Energieverbrauchs dienende Ausgestaltung eines Mietgegenstandes,“
  * § 9 Abs 2 Z 3: „die Verbesserungen, die von einer Gebietskörperschaft aus öffentlichen Mitteln gefördert werden,“
  * § 9 Abs 2 Z 4: „die Einleitung eines Fernsprechanschlusses oder“
  * § 9 Abs 2 Z 5: „die Anbringung der nach dem Stand der Technik notwendigen Antennen und sonstigen Einrichtungen für den Hörfunk- und Fernsehempfang sowie für Multimediadienste, sofern der Anschluß an eine bestehende Einrichtung nicht möglich oder nicht zumutbar ist.“
  * § 9 Abs 3: „Handelt es sich um eine wesentliche Veränderung (Verbesserung), die nicht im Abs. 2 angeführt ist, so kann der Vermieter seine Zustimmung von der Verpflichtung des Hauptmieters zur Wiederherstellung des früheren Zustandes bei der Zurückstellung des Mietgegenstandes abhängig machen.“
* **§ 10 MRG:**
  * § 10 Abs 1 Satz 1: „Der Hauptmieter einer Wohnung, der in den letzten zwanzig Jahren vor der Beendigung des Mietverhältnisses in der gemieteten Wohnung Aufwendungen zur wesentlichen Verbesserung (§ 9) gemacht hat, die über seine Mietdauer hinaus wirksam und von Nutzen sind, oder der solche Aufwendungen dem Vormieter oder dem Vermieter abgegolten hat (Abs. 6 erster und zweiter Satz), hat bei der Beendigung des Mietverhältnisses Anspruch auf Ersatz dieser Aufwendungen vermindert um eine jährliche Abschreibung.“
  * § 10 Abs 1 Satz 2: „Das Ausmaß dieser Abschreibung beträgt für jedes vollendete Jahr“
  * § 10 Abs 1 Z 1: „bei den in Abs. 3 Z 1 und 3 genannten Aufwendungen ein Zehntel,“
  * § 10 Abs 1 Z 2: „bei den von einer Gebietskörperschaft aus öffentlichen Mitteln geförderten Aufwendungen jenen Bruchteil, der sich aus der Laufzeit der Förderung errechnet,“
  * § 10 Abs 1 Z 3: „sonst ein Zwanzigstel.“
  * § 10 Abs 2: „Der Abs. 1 gilt nicht, wenn der Vermieter berechtigterweise seine Zustimmung verweigert oder an die Verpflichtung zur Wiederherstellung des früheren Zustandes gebunden hat oder wenn er deswegen, weil ihm der Hauptmieter die beabsichtigte wesentliche Veränderung nicht angezeigt hat, verhindert war, das eine oder das andere zu tun.“
  * § 10 Abs 3 Satz 1: „Die im Abs. 1 genannten Aufwendungen sind:“
  * § 10 Abs 3 Z 1: „die Errichtung oder die den Erfordernissen der Haushaltsführung dienende Umgestaltung von Wasserleitungs-, Lichtleitungs-, Gasleitungs-, Beheizungs- (einschließlich der Errichtung von zentralen Wärmeversorgungsanlagen) oder sanitären Anlagen in normaler und dem jeweiligen Stand der Technik entsprechender Ausstattung sowie die Erneuerung einer bei Beginn des Mietverhältnisses vorhandenen, aber schadhaft gewordenen Heiztherme oder eines solchen Warmwasserboilers,“
  * § 10 Abs 3 Z 2: „die Vereinigung und die Umgestaltung der Wohnung mit der zur Zumietung angebotenen Nachbarwohnung (§ 5 Abs. 2) in normaler Ausstattung,“
  * § 10 Abs 3 Z 3: „die gänzliche Erneuerung eines schadhaft gewordenen Fußbodens in einer dem sonstigen Ausstattungszustand der Wohnung entsprechenden Ausführung und“
  * § 10 Abs 3 Z 4: „andere gleich wesentliche Verbesserungen, insbesondere solche, die von einer Gebietskörperschaft aus öffentlichen Mitteln gefördert worden sind.“
  * § 10 Abs 4 Satz 1: „Der Anspruch auf Ersatz ist bei sonstigem Verlust des Anspruches dem Vermieter vom Hauptmieter unter Vorlage von Rechnungen schriftlich anzuzeigen;“
  * § 10 Abs 4 Z 1: „bei einvernehmlicher Auflösung des Mietverhältnisses spätestens 14 Tage nach Abschluss der Auflösungsvereinbarung,“
  * § 10 Abs 4 Z 2: „bei Aufkündigung des Mietverhältnisses durch den Hauptmieter spätestens 14 Tage nach Zustellung der Aufkündigung an den Vermieter,“
  * § 10 Abs 4 Z 3: „in allen übrigen Fällen binnen einer Frist von zwei Monaten ab Eintritt der Rechtskraft des Räumungstitels, bei früherer Zurückstellung des Mietgegenstandes jedoch spätestens mit der Zurückstellung.“
  * § 10 Abs 4a Satz 1: „Entspricht eine rechtzeitig erstattete Anzeige des Ersatzanspruchs in Form oder Inhalt nicht der Regelung des Abs. 4, so hat der Vermieter den Mieter zur Verbesserung des Mangels binnen einer Frist von mindestens 14 Tagen aufzufordern.“
  * § 10 Abs 4a Satz 2: „Der Verlust des Ersatzanspruchs tritt nur ein, wenn der Mieter einer solchen Aufforderung nicht fristgerecht nachkommt.“
  * § 10 Abs 5 Satz 1: „Der Hauptmieter einer Wohnung kann den Ersatzanspruch nach Abs. 1 überdies nur gerichtlich geltend machen,“
  * § 10 Abs 5 Z 1: „wenn er innerhalb von sechs Monaten nach der Zurückstellung des Mietgegenstandes dem Vermieter einen Mieter namhaft macht, der zur Befriedigung des Ersatzanspruches nach Abs. 1 bereit ist, oder“
  * § 10 Abs 5 Z 2: „sobald der Vermieter den Mietgegenstand sonst vermietet oder verwertet.“
  * § 10 Abs 6 Satz 1: „Befriedigt der neue Mieter den berechtigten Ersatzanspruch des früheren Mieters, so ist die dadurch abgegoltene Aufwendung bei der Bestimmung der Höhe des zulässigen Hauptmietzinses als nicht getätigt zu behandeln.“
  * § 10 Abs 6 Satz 2: „Dies gilt auch dann, wenn der Vermieter die Ansprüche des früheren Mieters befriedigt hat und den Ersatz des von ihm geleisteten Betrags nun vom neuen Mieter begehrt.“
  * § 10 Abs 6 Satz 3: „Verlangt der Vermieter vom neuen Mieter keinen Ersatz, so sind die Bestimmungen über den höchstzulässigen Hauptmietzins (§ 16) uneingeschränkt anzuwenden; der Vermieter kann diesfalls den von ihm an den früheren Mieter geleisteten Betrag insoweit als Ausgabe in der Hauptmietzinsabrechnung ausweisen (§ 20 Abs. 1 Z 2), als dieser Betrag unter Annahme einer zehnjährigen gleichmäßigen Mietzinszahlung den Unterschiedsbetrag zwischen dem ohne die abgegoltene Aufwendung zulässigen Hauptmietzins und dem auf Grund dieser Aufwendung zulässigen Hauptmietzins nicht übersteigt.“
  * § 10 Abs 7: „Auf den Ersatzanspruch kann der Hauptmieter im voraus nicht rechtswirksam verzichten.“
  * § 10 Abs 8: „Weitergehende Ansprüche nach den §§ 1097, 1036, 1037 des allgemeinen bürgerlichen Gesetzbuchs bleiben hiedurch unberührt.“
* **§ 11 MRG:**
  * § 11 Abs 1 Satz 1: „Auf ein vertragliches Verbot der Untervermietung kann sich der Vermieter nur berufen, wenn ein wichtiger Grund gegen die Untervermietung vorliegt.“
  * § 11 Abs 1 Satz 2: „Ein wichtiger Grund gegen die Untervermietung liegt insbesondere vor, wenn“
  * § 11 Abs 1 Z 1: „der Mietgegenstand zur Gänze untervermietet werden soll,“
  * § 11 Abs 1 Z 2: „der in Aussicht genommene Untermietzins eine im Vergleich zu dem vom Untervermieter zu entrichtenden Mietzins und etwaigen sonstigen Leistungen des Untervermieters unverhältnismäßig hohe Gegenleistung darstellt,“
  * § 11 Abs 1 Z 3: „die Anzahl der Bewohner einer gemieteten Wohnung die Anzahl der Wohnräume übersteigt oder nach der Aufnahme des Untermieters übersteigen würde, oder“
  * § 11 Abs 1 Z 4: „wenn mit Grund zu besorgen ist, daß der Untermieter den Frieden der Hausgemeinschaft stören wird.“
  * § 11 Abs 2: „Abs. 1 gilt nicht für eine von einer gemeinnützigen Bauvereinigung, die auf Grund ihrer Satzung oder zufolge ihres tatsächlichen Geschäftsbetriebes ihre Tätigkeit auf einen bestimmten Personenkreis im Sinn des § 8 Abs. 2 Z 1 oder 2 des Wohnungsgemeinnützigkeitsgesetzes eingeschränkt hat, gemietete Wohnung.“
* **§ 12a MRG:**
  * § 12a Abs 1 Satz 1: „Veräußert der Hauptmieter einer Geschäftsräumlichkeit das von ihm im Mietgegenstand betriebene Unternehmen zur Fortführung in diesen Räumen, so tritt der Erwerber des Unternehmens anstelle des bisherigen Hauptmieters in das Hauptmietverhältnis ein.“
  * § 12a Abs 1 Satz 2: „Sowohl der Veräußerer als auch der Erwerber sind verpflichtet, die Unternehmensveräußerung dem Vermieter unverzüglich anzuzeigen.“
  * § 12a Abs 1 Satz 3: „Der Vermieter kann die Rechtsfolgen des durch die Unternehmensveräußerung herbeigeführten Eintritts des Erwerbers in das Hauptmietverhältnis ab dem der Unternehmensveräußerung folgenden Zinstermin geltend machen.“
  * § 12a Abs 2 Satz 1: „Ist der bisherige Hauptmietzins niedriger als der angemessene Hauptmietzins nach § 16 Abs. 1, so darf der Vermieter bis spätestens sechs Monate nach Anzeige der Unternehmensveräußerung die Anhebung des Hauptmietzinses bis zu dem nach § 16 Abs. 1 zulässigen Betrag, jedoch unter Berücksichtigung der Art der im Mietgegenstand ausgeübten Geschäftstätigkeit, verlangen.“
  * § 12a Abs 2 Satz 2: „Ändert der neue Hauptmieter in der Folge die Art dieser Geschäftstätigkeit, so darf der Vermieter ab diesem Zeitpunkt den nach § 16 Abs. 1 zulässigen Hauptmietzins ohne Berücksichtigung der Art der Geschäftstätigkeit verlangen.“
  * § 12a Abs 2 Satz 3: „Eine sich aus der Anhebung ergebende Unwirksamkeit des Hauptmietzinses ist innerhalb der in § 16 Abs. 8 genannten Fristen ab dem Anhebungsbegehren gerichtlich (bei der Gemeinde, § 39) geltend zu machen.“
  * § 12a Abs 3 Satz 1: „Ist eine juristische Person oder eine unternehmerisch tätige eingetragene Personengesellschaft Hauptmieter einer Geschäftsräumlichkeit und ändern sich in ihr die rechtlichen und wirtschaftlichen Einflußmöglichkeiten entscheidend, wie etwa durch Veräußerung der Mehrheit der Anteile an einer Gesellschaft, so ist Abs. 2 anzuwenden, auch wenn die entscheidende Änderung nicht auf einmal geschieht.“
  * § 12a Abs 3 Satz 2: „Die vertretungsbefugten Organe der juristischen Person oder unternehmerisch tätigen eingetragenen Personengesellschaft sind verpflichtet, solche Änderungen der rechtlichen und wirtschaftlichen Einflußmöglichkeiten dem Vermieter unverzüglich anzuzeigen.“
  * § 12a Abs 3 Satz 3: „Besteht bei Überlegung aller Umstände kein vernünftiger Grund, daran zu zweifeln, daß ein Rechtsgeschäft zur Umgehung des dem Vermieter zustehenden Rechtes auf Anhebung des Hauptmietzinses geschlossen wurde, so obliegt es dem Hauptmieter, das Fehlen der Umgehungsabsicht zu beweisen.“
  * § 12a Abs 4: „Die Anhebung ist entsprechend der Anhebungsregel des § 46a Abs. 2 vorzunehmen, wenn der neue Hauptmieter im Zeitpunkt des Eintritts gesetzlicher Erbe des bisherigen Hauptmieters wäre oder ist.“
  * § 12a Abs 5 Satz 1: „Der Hauptmieter einer Geschäftsräumlichkeit darf das von ihm im Mietgegenstand betriebene Unternehmen ohne Rücksicht auf entgegenstehende Vereinbarungen verpachten.“
  * § 12a Abs 5 Satz 2: „Sowohl der Hauptmieter als auch der Pächter sind verpflichtet, die Verpachtung unter Angabe der dafür vorgesehenen Dauer dem Vermieter unverzüglich anzuzeigen.“
  * § 12a Abs 5 Satz 3: „Der Vermieter kann die Rechtsfolgen der Verpachtung ab dem der Verpachtung folgenden Zinstermin geltend machen.“
  * § 12a Abs 5 Satz 4: „Ist der bisherige Hauptmietzins niedriger als der angemessene Hauptmietzins nach § 16 Abs. 1, so darf der Vermieter für die Dauer der Verpachtung die Anhebung des Hauptmietzinses bis zu dem nach § 16 Abs. 1 zulässigen Betrag, jedoch unter Berücksichtigung der Art der im Mietgegenstand ausgeübten Geschäftstätigkeit, verlangen.“
  * § 12a Abs 5 Satz 5: „Ändert der Pächter in der Folge die Art dieser Geschäftstätigkeit, so darf der Vermieter ab diesem Zeitpunkt den nach § 16 Abs. 1 zulässigen Hauptmietzins ohne Berücksichtigung der Art der Geschäftstätigkeit verlangen.“
  * § 12a Abs 6: „Wird das im Mietgegenstand betriebene Unternehmen vom Hauptmieter aus wichtigen, in seiner Person gelegenen Gründen, wie insbesondere Krankheit, für einen Zeitraum von insgesamt höchstens fünf Jahren verpachtet, so findet eine Anhebung des Hauptmietzinses nach Abs. 5 für diesen Zeitraum nicht statt.“
  * § 12a Abs 7 Satz 1: „Bei Ermittlung des nach § 16 Abs. 1 zulässigen Hauptmietzinses sind im Fall des Abs. 2 die Verhältnisse zum Zeitpunkt der Unternehmensveräußerung, im Fall des Abs. 3 jene zum Zeitpunkt der entscheidenden Änderung und im Fall des Abs. 5 jene bei Beginn des Pachtverhältnisses zugrunde zu legen.“
  * § 12a Abs 7 Satz 2: „Zuvor vom Hauptmieter getätigte Aufwendungen zur Verbesserung des Mietgegenstandes sind aber angemessen zu berücksichtigen, soweit sie über den maßgeblichen Zeitpunkt hinaus von objektivem Nutzen sind.“
  * § 12a Abs 8 Satz 1: „Auf Antrag des Hauptmieters einer Geschäftsräumlichkeit, der beabsichtigt, das im Mietgegenstand betriebene Unternehmen zu veräußern oder zu verpachten, hat das Gericht (die Gemeinde, § 39) die Höhe des nach § 16 Abs. 1 und § 12a Abs. 2 und 5 zulässigen Hauptmietzinses zu bestimmen.“
  * § 12a Abs 8 Satz 2: „Diese Entscheidung ist auch für den Erwerber oder den Pächter des Unternehmens bindend; sie ist gegenüber dem Vermieter aber nur dann rechtswirksam, wenn das Unternehmen innerhalb eines Jahres ab dem Zeitpunkt des Eintritts der Rechtskraft der Entscheidung veräußert oder verpachtet wird.“
* **§ 13 MRG:**
  * § 13 Abs 1: „Stimmt der Vermieter dem von seinem Hauptmieter, der die Wohnung vor mehr als fünf Jahren gemietet hat, aus wichtigen, besonders sozialen, gesundheitlichen oder beruflichen Gründen mit einem Dritten geschlossenen Vertrag über den Tausch ihrer im selben Gemeindegebiet befindlichen Mietwohnungen zur angemessenen Befriedigung des beiderseitigen Wohnbedürfnisses nicht zu, obwohl ihm der Eintritt des Dritten in den Mietvertrag nach Lage der Verhältnisse zugemutet werden kann, so hat das Gericht (die Gemeinde, § 39) auf Antrag des Hauptmieters die zum Eintritt des Dritten in den Mietvertrag erforderliche Zustimmung des Vermieters zu ersetzen, sofern im Zeitpunkt der Antragstellung gegen den Hauptmieter weder eine gerichtliche Kündigung noch eine Klage auf Räumung der Wohnung anhängig ist.“
  * § 13 Abs 2 Satz 1: „Gibt das Gericht dem Antrag Folge, so gilt der Eintritt des neuen Mieters in den Mietvertrag in dem Zeitpunkt als vollzogen, in dem er dem Vermieter den Bezug der Wohnung anzeigt.“
  * § 13 Abs 2 Satz 2: „Die Entscheidung verliert ihre Rechtswirksamkeit, wenn“
  * § 13 Abs 2 Z 1: „der Mieter vor dem Eintritt des Dritten in den Mietvertrag rechtskräftig zur Räumung der Wohnung verurteilt wird,“
  * § 13 Abs 2 Z 2: „der Dritte die Einwilligung seines Vermieters zum Wohnungstausch nicht unverzüglich einholt oder“
  * § 13 Abs 2 Z 3: „der von ihm gestellte Antrag rechtskräftig abgewiesen wird.“
  * § 13 Abs 3 Satz 1: „Wird der Eintritt des Dritten in den Mietvertrag vollzogen, so haften für die Verbindlichkeiten, die während der Mietzeit des bisherigen Mieters entstanden sind, der bisherige Mieter und der neue Mieter zur ungeteilten Hand.“
  * § 13 Abs 3 Satz 2: „Ist der Hauptmietzins, den der tauschende Hauptmieter bisher für die Wohnung entrichtet hat, niedriger als der Betrag, der sich für die Wohnung bei Zugrundelegung des § 16 Abs. 2 und der Ausstattungskategorie im Zeitpunkt des Wohnungstausches errechnet, so darf der Vermieter ab dem auf den Eintritt des Tauschpartners folgenden Zinstermin eine Erhöhung des Hauptmietzinses auf den so berechneten Betrag begehren.“
  * § 13 Abs 3 Satz 3: „Aus Anlaß des Wohnungstausches kann gegen den Vermieter ein Ersatz von Aufwendungen auf die Wohnung nach § 10 nicht geltend gemacht werden.“
  * § 13 Abs 4 Satz 1: „Die vorstehenden Absätze gelten nicht für eine Wohnung, die von einer gemeinnützigen Bauvereinigung oder einer Gemeinde zum Zweck der Wohnraumversorgung von Flüchtlingen oder Heimatvertriebenen errichtet und an einen Flüchtling oder Heimatvertriebenen vermietet oder zur Nutzung überlassen worden ist.“
  * § 13 Abs 4 Satz 2: „Sie gelten für eine von einer gemeinnützigen Bauvereinigung, die auf Grund ihrer Satzung oder zufolge ihres tatsächlichen Geschäftsbetriebes ihre Tätigkeit auf einen bestimmten Personenkreis im Sinn des § 8 Abs. 2 Z 1 oder 2 des Wohnungsgemeinnützigkeitsgesetzes eingeschränkt hat, gemietete Wohnung mit der Einschränkung, daß auch der Tauschpartner diesem Personenkreis angehören muß.“
* **§ 15 MRG:**
  * § 15 Abs 1 Satz 1: „Der vom Mieter für die Überlassung eines Mietgegenstandes in Hauptmiete zu entrichtende Mietzins besteht aus“
  * § 15 Abs 1 Z 1: „dem Hauptmietzins,“
  * § 15 Abs 1 Z 2: „dem auf den Mietgegenstand entfallenden Anteil an den Betriebskosten und den von der Liegenschaft zu entrichtenden laufenden öffentlichen Abgaben,“
  * § 15 Abs 1 Z 3: „dem auf den Mietgegenstand entfallenden Anteil für allfällige besondere Aufwendungen,“
  * § 15 Abs 1 Z 4: „dem angemessenen Entgelt für mitvermietete Einrichtungsgegenstände oder sonstige Leistungen, die der Vermieter über die Überlassung des Mietgegenstandes hinaus erbringt.“
  * § 15 Abs 2 Satz 1: „Der Vermieter ist ferner berechtigt, vom Mieter die Umsatzsteuer zu begehren, die vom Mietzins zu entrichten ist.“
  * § 15 Abs 2 Satz 2: „Begehrt der Vermieter die Zahlung der Umsatzsteuer, so muß er aber seinerseits alle Aufwendungen, die er dem Mieter auf- oder verrechnet, um die darauf entfallenden Vorsteuerbeträge entlasten.“
  * § 15 Abs 3 Satz 1: „Der Mieter hat den Mietzins, sofern kein späterer Zahlungstermin vereinbart ist, am Fünften eines jeden Kalendermonats im Vorhinein zu entrichten.“
  * § 15 Abs 3 Satz 2: „Der Vermieter hat ihm dafür ein verkehrsübliches Bankkonto bekanntzugeben.“
  * § 15 Abs 4 Satz 1: „Auf Antrag des Vermieters oder des Hauptmieters hat das Gericht (die Gemeinde, § 39) mit Beschluß auszusprechen, daß anstelle eines pauschal vereinbarten Mietzinses ab dem auf den Antragstag folgenden Zinstermin ein nach Abs. 1 aufgegliederter Mietzins zu entrichten ist.“
  * § 15 Abs 4 Satz 2: „Dabei sind zur Errechnung des auf den Hauptmietzins entfallenden Betrags die Betriebskosten des Jahres zugrunde zu legen, in dem der Mietzins vereinbart wurde.“
  * § 15 Abs 4 Satz 3: „Soweit die zugrunde zu legenden Beträge nicht oder nur mit unverhältnismäßigen Schwierigkeiten ermittelt werden können, ist die Aufgliederung des Mietzinses nach freier Überzeugung (§ 273 ZPO) vorzunehmen.“
  * § 15 Abs 4 Satz 4: „Der so ermittelte Hauptmietzins valorisiert sich entsprechend der Regelung des § 16 Abs. 6, sofern ursprünglich eine Wertsicherung vereinbart war; § 16 Abs. 8 und 9 sind anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 9 (79 Treffer), § 10 (103 Treffer), § 11 (4 Treffer), § 12a (150 Treffer), § 13 (8 Treffer), § 15 (42 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 9, OGH **RS0083341** (`ECLI:AT:OGH0002:1993:RS0083341`, 5Ob116/92; 5Ob2334/96p; 5Ob269/98i; 5Ob5/01y; 5Ob63/08p; 5Ob24/08b; 5Ob180/08v; 5Ob279/08b; 5Ob97/09i; 5Ob185/09f; 5Ob73/10m; 5Ob70/11x; 5Ob98/11i; 5Ob21/12t; 5Ob200/12s; 5Ob183/12s; 5Ob154/13b; 5Ob13/14v; 5Ob150/14s; 5Ob86/14d; 5Ob160/14m; 5Ob39/15v; 5Ob113/15a; 5Ob157/15x; 5Ob212/15k; 5Ob232/16b; 5Ob13/17y; 5Ob49/18v; 5Ob235/17w; 5Ob139/18d; 5Ob169/18s; 5Ob95/19k; 5Ob173/19f; 5Ob216/19d; 5Ob218/19y; 5Ob44/20m; 5Ob26/20i; 5Ob68/21t; 5Ob36/22p; 5Ob2/23i; 5Ob204/24x; 5Ob100/24b; 5Ob42/25z; 5Ob74/25f; 2025-11-20): »"Wichtiges Interesse" ist nicht jeder bloße - wenn auch verständliche oder sogar von achtenswerten Motiven getragene - Wunsch.«
* § 9, OGH **RS0069725** (`ECLI:AT:OGH0002:1987:RS0069725`, 5Ob20/87; 5Ob85/87; 5Ob33/93; 5Ob88/97w; 5Ob2020/96m; 5Ob307/01k; 5Ob46/02d; 5Ob167/10k; 5Ob204/10a; 5Ob115/11i; 5Ob75/11g; 5Ob69/13b; 5Ob218/15t; 5Ob100/18v; 5Ob74/25f; 2025-11-20): »Die Behauptungslast und materielle Beweislast für die negative Voraussetzung des § 9 Abs 1 Z 5 MRG (Beeinträchtigung schutzwürdiger Interessen des Vermieters) trifft diesen.«
* § 9, OGH **RS0069551** (`ECLI:AT:OGH0002:1990:RS0069551`, 5Ob38/90; 5Ob33/93; 5Ob179/00k; 5Ob273/00h; 5Ob167/10k; 5Ob69/13b; 5Ob218/15t; 5Ob232/16b; 7Ob99/17k; 5Ob100/18v; 5Ob202/18v; 5Ob10/21p; 5Ob59/21v; 5Ob149/22f; 5Ob137/24v; 5Ob109/25b; 5Ob74/25f; 2025-11-20): »Das Fehlen auch nur einer einzigen Voraussetzung dieser die widerstreitenden Interessen des Hauptmieters einerseits und des Vermieters sowie der übrigen Mieter des Hauses anderseits ausgewogen berücksichtigenden Voraussetzungen führt dazu, dass der Vermieter nicht gezwungen werden kann, der beabsichtigten Veränderung zuzustimmen; eine Abwägung der Voraussetzungen und der Interessen hat dabei nicht stattzufinden.«
* § 9, OGH **RS0069662** (`ECLI:AT:OGH0002:1986:RS0069662`, 5Ob7/86; 5Ob85/87; 5Ob167/10k; 5Ob69/13b; 5Ob218/15t; 5Ob232/16b; 7Ob99/17k; 5Ob100/18v; 5Ob95/19k; 5Ob109/25b; 5Ob74/25f; 2025-11-20): »Für eine erfolgreiche Antragstellung nach § 9 Abs 1 MRG ist erforderlich, dass sämtlich im § 9 Abs 1 Z 1 bis 7 MRG bezeichneten Voraussetzungen vorliegen.«
* § 10, OGH **RS0126485** (`ECLI:AT:OGH0002:2010:RS0126485`, 5Ob181/10v; 5Ob192/18y; 2019-02-20): »Wenn der Mieter bei der Anzeige seines Ersatzanspruchs nach § 10 Abs 4 MRG die Formvorschrift der Schriftlichkeit verletzt oder den Anspruch nicht explizit beziffert, führt dies seit der WRN 2006 noch nicht zum Verlust des Anspruchs an sich. Diese Mängel sind vielmehr „verbesserungswürdig“ im Sinn der dadurch ausgelösten Verpflichtung des Vermieters nach § 10 Abs 4a MRG. Dabei genügt eine dem Vermieter zukommende Erklärung, dass Geldersatz für auf die Wohnung getätigte Aufwendungen innerhalb der gesetzlichen Fristen verlangt wird. Es ist dann Sache des Vermieters, den Mieter unter Setzung einer mindestens vierzehntägigen Frist zur Verbesserung aufzufordern, wobei die Mängel ausdrücklich anzuführen sind. Kommt der Vermieter dieser Verpflichtung nicht nach, bleibt der Ersatzanspruch des Mieters bis zur Nachholung aufrecht.«
* § 10, OGH **RS0069866** (`ECLI:AT:OGH0002:1993:RS0069866`, 2Ob580/92; 6Ob628/95; 5Ob37/15z; 2015-08-25): »Wurde ein Mietgegenstand für Wohnzwecke und Geschäftszwecke vermietet, setzt ein Anspruch nach § 10 MRG voraus, daß die Verwendung zu Wohnzwecken bedeutend überwiegt.«
* § 11, OGH **RS0070127** (`ECLI:AT:OGH0002:1985:RS0070127`, 3Ob571/85; 6Ob193/06b; 2006-11-14): »Verlangt der Vermieter für die Gestattung der Untervermietung ein Entgelt, ohne daß ein wichtiger Grund im Sinne des § 11 Abs 1 MRG vorliegt, dann bietet er dem Mieter keine gleichwertige Gegenleistung für den begehrten Betrag. Der Vermieter gibt in diesem Fall keines der Rechte auf, die ihm ohne Abschluß einer solchen Vereinbarung zustehen würden.«
* § 12a, OGH **RS0113457** (`ECLI:AT:OGH0002:2000:RS0113457`, 5Ob86/00h; 5Ob190/99y; 5Ob109/00s; 5Ob59/01i; 5Ob51/01p; 5Ob79/02g; 1Ob252/02v; 5Ob188/04i; 5Ob101/07z; 5Ob202/09f; 8Ob4/11p; 6Ob131/15f; 5Ob3/19f; 5Ob100/19w; 5Ob72/23h; 5Ob78/24t; 5Ob39/26k; 2026-04-14): »Die in § 12a Abs 2 MRG normierte sechsmonatige Frist für die Geltendmachung des Anhebungsbegehrens beginnt nur durch die Anzeige der Unternehmensveräußerung zu laufen und ist nicht mehr - wie bei anderem Gesetzeswortlaut zu § 12 Abs 3 aF MRG judiziert wurde - ab verlässlicher Kenntnis des Vermieters von der Unternehmensveräußerung zu berechnen (so schon 5 Ob 316/99b).«
* § 12a, OGH **RS0069560** (`ECLI:AT:OGH0002:1994:RS0069560`, 1Ob591/93; 5Ob2041/96z; 5Ob12/96; 5Ob2267/96k; 7Ob2255/96k; 4Ob2357/96p; 7Ob169/97x; 1Ob2388/96z; 5Ob7/98k; 1Ob226/98m; 5Ob320/98i; 8Ob228/98g; 5Ob267/98w; 6Ob273/99m; 5Ob271/01s; 5Ob161/04v; 7Ob248/04b; 6Ob88/06v; 6Ob15/07k; 3Ob78/07b; 1Ob180/07p; 5Ob127/08z; 5Ob198/09t; 1Ob73/10g; 7Ob155/13i; 10Ob79/15p; 5Ob155/18g; 5Ob173/20g; 5Ob156/25i; 2025-10-30): »Die Adjektiva "rechtlich" und "wirtschaftlich" bilden ein unzertrennliches Begriffspaar; die entscheidende Änderung muss also kumulativ die rechtlichen und die wirtschaftlichen Einflussmöglichkeiten betreffen. Eine bloße rechtliche Änderung, mit der eine wirtschaftliche nicht einhergeht, führt nicht zur Mietzinsanhebung. Dies hat auch für die Einzelrechtsnachfolge zu gelten.«
* § 12a, OGH **RS0069558** (`ECLI:AT:OGH0002:1994:RS0069558`, 1Ob591/93; 5Ob2041/96z; 5Ob12/96; 5Ob2267/96k; 7Ob2255/96k; 4Ob2357/96p; 7Ob169/97x; 5Ob7/98k; 1Ob226/98m; 5Ob288/98h; 5Ob323/98f; 5Ob320/98i; 5Ob141/99t; 5Ob239/99d; 3Ob114/00m; 5Ob35/02m; 5Ob271/01s; 5Ob76/02s; 5Ob262/02v; 5Ob21/04f; 5Ob161/04v; 6Ob15/07k; 3Ob78/07b; 1Ob180/07p; 1Ob235/07a; 5Ob127/08z; 5Ob198/09t; 9Ob53/11a; 5Ob155/18g; 5Ob173/20g; 5Ob156/25i; 2025-10-30): »Eine entscheidende Änderung tritt noch nicht bei einem bloßen Organwechsel - etwa der Bestellung eines neuen Geschäftsführers - jedenfalls aber bei Veräußerung der Anteilsmehrheit ein. Abgestellt wird auf den "Machtwechsel" in der Gesellschaft oder juristischen Person.«
* § 12a, OGH **RS0125715** (`ECLI:AT:OGH0002:2010:RS0125715`, 5Ob198/09t; 9Ob53/11a; 5Ob91/12m; 5Ob196/13d; 10Ob79/15p; 5Ob127/17p; 5Ob164/18f; 5Ob173/18d; 5Ob173/20g; 5Ob156/25i; 2025-10-30): »In der jüngeren als gefestigt anzusehenden Rechtsprechung des Obersten Gerichtshofs wird nunmehr übereinstimmend die Ansicht vertreten, dass ein Kippen der Mehrheitsverhältnisse den Machtwechsel zwar indiziert, die konkreten Auswirkungen aber jeweils im Einzelfall zu prüfen sind. Ergibt eine solche Prüfung, dass trotz Änderung der rechtlichen Verhältnisse keine wirtschaftliche Änderung eintritt, weil am Ende eines Vorgangs unveränderte Machtverhältnisse stehen, ist kein Anhebungsrecht bewirkt.«
* § 12a, OGH **5 Ob 79/02g** (11. 6. 2002, `JJT_20020611_OGH0002_0050OB00079_02G0000_000`): »Demnach kommt es zu einer Unterbrechung der Präklusivfrist des § 12a Abs 2 MRG, wenn derjenige, welcher sich auf dieselbe berufen will, vor dem Ablauf dieser Frist entweder ausdrücklich oder stillschweigend das Recht des anderen anerkannt hat (§ 1497 ABGB).« Für § 16 Abs 8 MRG gilt dasselbe: Die Entscheidung zieht dort »die für Verjährungsbestimmungen geltenden Vorschriften analog« heran.
* § 16 Abs 8 (über § 12a Abs 2 Satz 3), OGH **5 Ob 147/98y** (9. 6. 1998, `JJT_19980609_OGH0002_0050OB00147_98Y0000_000`): Die Entscheidung wendet das EuFrÜb (Art 3 und 4) auf die Dreijahresfrist an. Zu einem freien Endtag (Art 5) entscheidet sie nichts.
* § 13, OGH **RS0069633** (`ECLI:AT:OGH0002:1988:RS0069633`, 5Ob60/88; 1988-09-27): »§ 13 Abs 1 MRG erfordert das Vorhandensein eines Wohnungsbedarfs bei beiden Tauschpartnern.«
* § 15, OGH **RS0069848** (`ECLI:AT:OGH0002:1985:RS0069848`, 2Ob568/85; 4Ob542/87; 4Ob549/90; 5Ob285/98t; 2Ob63/08s; 5Ob121/11x; 7Ob75/12y; 10Ob14/13a; 5Ob218/14s; 5Ob216/23k; 3Ob15/26s; 2026-03-25): »Bei einer echten Pauschalmietzinsvereinbarung, bei der unabhängig von der tatsächlichen Höhe der Betriebskosten und öffentlichen Abgaben ein Globalbetrag zu entrichten ist, lässt die Vereinbarung eine gesonderte Einhebung der Betriebskosten aber nicht zu.«
* § 15, OGH **RS0117160** (`ECLI:AT:OGH0002:2002:RS0117160`, 5Ob175/02z; 5Ob220/02t; 5Ob205/05s; 5Ob70/10w; 5Ob153/18p; 2018-12-13): »Bei Pauschalmietzinsvereinbarungen beginnt die Präklusivfrist des § 16 Abs 8 MRG erst mit rechtskräftiger Aufspaltung des Pauschalmietzinses.«

Auswahl: Je Paragraph wurden die ersten zehn Rechtssätze abgefragt (§ 9: 79 Treffer, § 10: 103, § 11: 4, § 12a: 150,
§ 13: 8, § 15: 42; mehr als zehn Treffer gibt es also bei § 9, § 10, § 12a und § 15). Die oben stehenden sind gelesen und
eingeordnet; die übrigen wurden nur im Anfang gelesen und gestrichen, weil sie Einzelfragen (Verfahren, Einzelfall,
Altfassungen, Zurechnung zu anderen Normen) betreffen, die das Modell nicht abbildet.

## Spannungen

**Wortlautfragen (keine belegte Abweichung der Rechtsprechung):**
* § 10 Abs 1 Satz 1 sagt „in den letzten zwanzig Jahren vor der Beendigung“; ob eine Aufwendung genau zwanzig Jahre vorher
  noch zählt, sagt der Wortlaut nicht. Das Modell zählt sie mit (`zwanzig_jahre_grenzfall`).
* § 10 Abs 6 Satz 3 nennt eine „zehnjährigen gleichmäßigen Mietzinszahlung“, aber keine Einheit des „Unterschiedsbetrags“; das
  Modell nimmt ihn je Monat an (`ausgabe_grenzfall`).
* § 12a Abs 6 regelt die Verpachtung aus wichtigen Gründen „für einen Zeitraum von insgesamt höchstens fünf Jahren“; was ab
  60 Monaten gilt, sagt der Wortlaut nicht (`verpachtung_grenzfaelle`: `offen`).
* § 15 Abs 3 Satz 1 nennt nur einen späteren Zahlungstermin; ob ein früherer vereinbart werden kann, bleibt offen
  (`zahlungstag_grenzfaelle`: `none`).

## Befunde

* **Zustimmungsfiktion (§ 9 Abs 1 Satz 2):** Die Ablehnung am letzten Tag der zwei Monate wirkt, einen Tag später nicht mehr
  (`ablehnung_grenzfall`); ohne Ablehnung gilt die Zustimmung erst nach dem letzten Tag (`schweigen_grenzfall`). Ist der letzte
  Tag frei, zählt der nächste Werktag (`zustimmung_freie_tage`; ebenso `anzeigefrist_freie_tage`, `namhaftmachung_freie_tage`,
  `begehren_freie_tage`).
* **Das Fehlen einer einzigen Voraussetzung genügt (§ 9 Abs 1 Satz 3, RS0069551):** `ohne_kostentragung_verweigerbar`,
  `gefahr_schlaegt_offen`; die Fälle des Abs 2 machen Z 2 jedenfalls zu `ja` (`abs2_macht_z2_ja`).
* **Ersatz nach § 10:** Abschreibung ein Zehntel (Anlagen, Fußboden), Förderlaufzeit oder ein Zwanzigstel je vollendetes Jahr
  (`ersatz_grenzfaelle`, `ersatz_nie_ueber_aufwand`); Fristen der Anzeige mit beidseitigen Grenzfällen
  (`anzeigefrist_grenzfaelle`, `namhaftmachung_grenzfall`); ein Mangel der Anzeige führt ohne Aufforderung mit mindestens
  14 Tagen Frist nicht zum Verlust (`mangel_ohne_aufforderung_kein_verlust`, `mangel_unverbessert_verlust`; RS0126485).
* **Untermietverbot (§ 11):** Ein wichtiger Grund liegt etwa vor, wenn mehr Bewohner als Wohnräume vorhanden wären, gleich
  viele aber nicht (`z3_grenzfall`); ohne wichtigen Grund kann sich der Vermieter nicht auf das Verbot berufen
  (`ohne_wichtigen_grund_nicht_berufbar`).
* **Unternehmensübergang (§ 12a):** Das Begehren ist sechs Monate ab Anzeige möglich (`begehren_grenzfall`); eine bloß
  rechtliche Änderung genügt nicht (`nur_rechtlich_genuegt_nicht`, RS0069560); der angehobene Betrag liegt nie unter dem
  bisherigen und nicht über dem angemessenen (`anhebung_nie_niedriger`, `anhebung_nie_ueber_angemessen`).
* **Wohnungstausch (§ 13):** mehr als fünf Jahre bedeutet fünf Jahre und einen Tag (`fuenf_jahre_grenzfall`,
  `fuenf_jahre_und_ein_tag`); eine anhängige Kündigung oder Räumungsklage schließt die Ersetzung aus
  (`anhaengige_kuendigung_schliesst_aus`).
* **Mietzins (§ 15):** Die Aufgliederung eines Pauschalmietzinses stellt die Summe wieder her (`aufgliederung_summe`,
  `aufgliederung_grenzfall`); der Zahlungstag ist der Fünfte (`zahlungstag_grenzfaelle`).

**Annahmen:**

* Zählweise der Fristen mit `Datum.plusTage`, `Datum.plusMonate` und `Datum.plusJahre` (Klemmregel am Monatsende);
  eine Frist „binnen“ endet am letzten Tag der Zählung, an dem eine Handlung noch rechtzeitig ist.
* Fällt das Ende einer Frist für eine Erklärung oder einen Antrag (§ 9 Abs 1, § 10 Abs 4 und 5, § 12a Abs 2) auf einen Samstag,
  Sonntag oder Feiertag, genügt der nächste Werktag (§ 903 Satz 3 ABGB, Art 5 EuFrÜb, `Grundlagen.MaterielleFrist`); am
  Karfreitag ist das `offen`. Für alle diese Fristen ist das eine Folgerung aus der Regel für materielle Fristen (1 Ob 55/13i, 7 Ob
  157/07z, `Grundlagen.Fristende`): Eine Entscheidung zu einem freien Endtag fand sich nicht (Suche 22. 12. 2026, Justiz, Volltext), auch
  5 Ob 147/98y zu den drei Jahren des § 16 Abs 8 betrifft nur Art 3 und 4 EuFrÜb.
* Rundung der Abschreibung und der Umsatzsteuer auf den Cent abwärts, der Wortlaut sagt dazu nichts.
* Wertungen (wichtiges Interesse, Zumutbarkeit, wichtige Gründe, Wohnbedürfnis) sind Eingaben mit Voreinstellung `offen`.
* Der Steuersatz der Umsatzsteuer ist ein Parameter und kommt nicht aus dem MRG.

## Nicht modelliert

* § 12a Abs 2 Satz 3: Ob das Verfahren nach einem rechtzeitigen Antrag gehörig fortgesetzt wurde (§ 1497 ABGB, analog); `ja` setzt es voraus.
* @nicht-modelliert p10/abs8: Vorbehalt weitergehender Ansprüche nach §§ 1097, 1036, 1037 ABGB: Verweis auf das ABGB, keine eigene Voraussetzung
* @nicht-modelliert p12a/abs1/satz2: Anzeigepflicht „unverzüglich“ für Veräußerer und Erwerber ohne Frist in Tagen und ohne Sanktion im Text
* @nicht-modelliert p12a/abs3/satz2: Anzeigepflicht der vertretungsbefugten Organe „unverzüglich“ ohne Frist in Tagen und ohne Sanktion im Text
* @nicht-modelliert p12a/abs5/satz1: Erlaubnis zur Verpachtung des Unternehmens ohne Rücksicht auf entgegenstehende Vereinbarungen: unbedingte Erlaubnis ohne Zahl, Frist oder Ausnahme außer dem Merkmal Geschäftsräumlichkeit
* @nicht-modelliert p12a/abs5/satz2: Anzeigepflicht von Hauptmieter und Pächter „unverzüglich“ mit Angabe der Dauer: keine Frist in Tagen, keine Sanktion im Text
* @nicht-modelliert p12a/abs7/satz2: angemessene Berücksichtigung früherer Verbesserungsaufwendungen des Hauptmieters, soweit von objektivem Nutzen: Angemessenheit ist eine Wertung ohne Zahl
* @nicht-modelliert p12a/abs8/satz1: Antrag auf Bestimmung der Höhe des zulässigen Hauptmietzinses: Verfahrensregel, die Zuständigkeit steht in `MRG.Verfahren` (§ 37 Abs 1 Z 8)
* @nicht-modelliert p13/abs3/satz1: Haftung des bisherigen und des neuen Mieters zur ungeteilten Hand für Verbindlichkeiten aus der Mietzeit des bisherigen Mieters: Rechtsfolge ohne Voraussetzung, Betrag oder Frist
* @nicht-modelliert p15/abs3/satz2: Pflicht des Vermieters, ein verkehrsübliches Bankkonto bekanntzugeben: Pflicht ohne Frist, Betrag oder Sanktion im Text
* @nicht-modelliert p15/abs4/satz4: Valorisierung des aufgegliederten Hauptmietzinses nach § 16 Abs 6, Anwendung von § 16 Abs 8 und 9: Verweis auf die Wertsicherungs- und Fristregeln in `MRG.Wertsicherung` und `MRG.Mietzins`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 10, 11, 12a, 13, 15 MRG (Veränderung, Ersatzanspruch, Untervermietung, Anhebung, Wohnungstausch, Zinsbestandteile), OGH RS0069551, RS0069848, RS0070127 | `alle_nein_wenn_eine_nein`, `ersatz_nie_ueber_aufwand`, `zwanzig_jahre_grenzfall`, `anzeigefrist_grenzfaelle`, `anhebung_nie_ueber_angemessen`, `tausch_abs4_faelle`, `aufgliederung_summe`

namespace AustrianLawLean.MRG.VeraenderungErsatz

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.MRG.Mietzins (Mietende geltendmachungRechtzeitig)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist inFristMitHemmung inFristVerschiebungOffen neinWirdOffen)

/-- Alle Wertungen einer Liste zugleich („und“ nach Kleene, leere Liste `ja`). -/
def alle (l : List Wertung) : Wertung := l.foldr Wertung.und .ja

/-- **Satz:** Steht eine Wertung der Liste als `nein` fest, ist das Ergebnis `nein`, auch wenn andere offen
    sind (feststehend schlägt offen). -/
theorem alle_nein_wenn_eine_nein (l : List Wertung) (h : Wertung.nein ∈ l) : alle l = .nein := by
  induction l with
  | nil => simp at h
  | cons a t ih =>
    simp only [alle, List.foldr_cons] at *
    rcases List.mem_cons.mp h with h | h
    · subst h; rfl
    · have := ih h
      rw [this]; cases a <;> rfl

/-- **Satz:** Sind alle `ja`, ist das Ergebnis `ja`. -/
theorem alle_ja (l : List Wertung) (h : ∀ x ∈ l, x = Wertung.ja) : alle l = .ja := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    simp only [alle, List.foldr_cons] at *
    rw [ih (fun x hx => h x (List.mem_cons_of_mem _ hx)), h a (List.mem_cons_self ..)]; rfl

/-! ## § 9: Veränderung (Verbesserung) des Mietgegenstandes -/

/-- Zustimmung des Vermieters zu einer angezeigten wesentlichen Veränderung (§ 9 Abs 1 Satz 2 MRG): Sie gilt
    als erteilt, wenn der Vermieter nicht innerhalb von zwei Monaten nach Zugang der Anzeige ablehnt.
    `ablehnung` ist der Zugang der Ablehnung beim Hauptmieter, `stichtag` der Tag der Prüfung. `ja`: die
    Zustimmung gilt als erteilt; `nein`: der Vermieter hat rechtzeitig abgelehnt; `offen`: die Frist läuft
    noch und der Vermieter hat nicht abgelehnt, oder das Ende ist nicht geklärt (Karfreitag). Fällt das Ende auf
    einen Samstag, Sonntag oder Feiertag, genügt die Ablehnung am nächsten Werktag. Eine Hemmung ist nicht vorgesehen.
    @key p9/abs1/satz1-2 -/
def zustimmungFingiert (k : Fristkalender) (anzeige : Datum) (ablehnung : Option Datum) (stichtag : Datum) : Wertung :=
  match ablehnung with
  | some a => (inFrist k (Datum.plusMonate anzeige 2) a).nicht
  | none =>
    match inFrist k (Datum.plusMonate anzeige 2) stichtag with
    | .nein => .ja
    | _ => .offen

/-- **Satz (Grenzfall):** Die Ablehnung am letzten Tag der Zweimonatsfrist ist rechtzeitig, einen Tag später
    nicht mehr. -/
theorem ablehnung_grenzfall :
    zustimmungFingiert (argKalender .offen) ⟨2026, 3, 15⟩ (some ⟨2026, 5, 15⟩) ⟨2026, 6, 1⟩ = .nein ∧
    zustimmungFingiert (argKalender .offen) ⟨2026, 3, 15⟩ (some ⟨2026, 5, 16⟩) ⟨2026, 6, 1⟩ = .ja := by decide +kernel

/-- **Satz:** Ohne Ablehnung gilt die Zustimmung erst nach Ablauf der Frist; am letzten Tag ist es noch offen. -/
theorem schweigen_grenzfall :
    zustimmungFingiert (argKalender .offen) ⟨2026, 3, 15⟩ none ⟨2026, 5, 15⟩ = .offen ∧
    zustimmungFingiert (argKalender .offen) ⟨2026, 3, 15⟩ none ⟨2026, 5, 16⟩ = .ja := by decide +kernel

/-- **Satz (freier Endtag):** Anzeige am 9. März 2027, Ende am Sonntag, 9. Mai: Die Ablehnung am Montag ist rechtzeitig, am
    Dienstag nicht; ohne Ablehnung gilt die Zustimmung erst am Dienstag. Anzeige am 26. Jänner 2027, Ende am Karfreitag, 26. März:
    Am Dienstag nach Ostern ist es mit und ohne Ablehnung offen, am Mittwoch gilt die Zustimmung. -/
theorem zustimmung_freie_tage :
    zustimmungFingiert (argKalender .offen) ⟨2027, 3, 9⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 6, 1⟩ = .nein ∧
    zustimmungFingiert (argKalender .offen) ⟨2027, 3, 9⟩ (some ⟨2027, 5, 11⟩) ⟨2027, 6, 1⟩ = .ja ∧
    zustimmungFingiert (argKalender .offen) ⟨2027, 3, 9⟩ none ⟨2027, 5, 10⟩ = .offen ∧
    zustimmungFingiert (argKalender .offen) ⟨2027, 3, 9⟩ none ⟨2027, 5, 11⟩ = .ja ∧
    zustimmungFingiert (argKalender .offen) ⟨2027, 1, 26⟩ (some ⟨2027, 3, 30⟩) ⟨2027, 6, 1⟩ = .offen ∧
    zustimmungFingiert (argKalender .offen) ⟨2027, 1, 26⟩ none ⟨2027, 3, 30⟩ = .offen ∧
    zustimmungFingiert (argKalender .offen) ⟨2027, 1, 26⟩ none ⟨2027, 3, 31⟩ = .ja := by decide +kernel

/-- Die Voraussetzungen, bei deren Vorliegen der Vermieter Zustimmung und Antragstellung bei der Baubehörde
    nicht verweigern kann (§ 9 Abs 1 Satz 3 Z 1 bis 7 MRG). -/
structure Veraenderung where
  /-- Z 1: Stand der Technik. -/
  standDerTechnik : Wertung := .offen
  /-- Z 2: entspricht der Übung des Verkehrs und dient einem wichtigen Interesse des Hauptmieters. -/
  uebungUndWichtigesInteresse : Wertung := .offen
  /-- Abs 2: Es handelt sich um einen der in Abs 2 Z 1 bis 5 genannten Fälle (Tatsache). -/
  fallDesAbs2 : Bool
  /-- Z 3: einwandfreie Ausführung gewährleistet. -/
  einwandfreieAusfuehrung : Wertung := .offen
  /-- Z 4: der Hauptmieter trägt die Kosten. -/
  hauptmieterTraegtKosten : Bool
  /-- Z 5: keine Beeinträchtigung schutzwürdiger Interessen des Vermieters oder eines anderen Mieters zu
      besorgen. -/
  keineBeeintraechtigung : Wertung := .offen
  /-- Z 6: keine Schädigung des Hauses, keine Beeinträchtigung der äußeren Erscheinung. -/
  keineSchaedigung : Wertung := .offen
  /-- Z 7: keine Gefahr für die Sicherheit von Personen und Sachen. -/
  keineGefahr : Wertung := .offen

/-- Abs 2: „Die Voraussetzung des Abs. 1 Z 2 ist jedenfalls gegeben“, wenn einer der Fälle Z 1 bis 5 vorliegt;
    sonst gilt die Wertung. -/
def z2Erfuellt (v : Veraenderung) : Wertung :=
  if v.fallDesAbs2 then .ja else v.uebungUndWichtigesInteresse

/-- Kann der Vermieter die Zustimmung nicht verweigern? Alle sieben Voraussetzungen müssen erfüllt sein
    (OGH RS0069662, RS0069551).
    @key p9/abs1/satz3 p9/abs1/z1-7 p9/abs2 -/
def zustimmungNichtVerweigerbar (v : Veraenderung) : Wertung :=
  alle [v.standDerTechnik, z2Erfuellt v, v.einwandfreieAusfuehrung, Wertung.ofBool v.hauptmieterTraegtKosten,
        v.keineBeeintraechtigung, v.keineSchaedigung, v.keineGefahr]

/-- **Satz:** Trägt der Hauptmieter die Kosten nicht, kann der Vermieter verweigern, gleich wie die übrigen
    Wertungen stehen (das Fehlen einer einzigen Voraussetzung genügt). -/
theorem ohne_kostentragung_verweigerbar (v : Veraenderung) (h : v.hauptmieterTraegtKosten = false) :
    zustimmungNichtVerweigerbar v = .nein := by
  apply alle_nein_wenn_eine_nein
  simp [h, Wertung.ofBool]

/-- **Satz:** Ein festgestelltes Sicherheitsrisiko (Z 7) schlägt alle offenen Wertungen. -/
theorem gefahr_schlaegt_offen (v : Veraenderung) (h : v.keineGefahr = .nein) :
    zustimmungNichtVerweigerbar v = .nein := by
  apply alle_nein_wenn_eine_nein
  simp [h]

/-- **Satz:** Ein Fall des Abs 2 macht Z 2 zu `ja`, auch wenn die Wertung offen ist. -/
theorem abs2_macht_z2_ja (v : Veraenderung) (h : v.fallDesAbs2 = true) : z2Erfuellt v = .ja := by
  simp [z2Erfuellt, h]

/-- **Satz:** Sind alle Voraussetzungen erfüllt, kann der Vermieter nicht verweigern. -/
theorem alle_voraussetzungen_ja :
    zustimmungNichtVerweigerbar
      { standDerTechnik := .ja, uebungUndWichtigesInteresse := .ja, fallDesAbs2 := false,
        einwandfreieAusfuehrung := .ja, hauptmieterTraegtKosten := true, keineBeeintraechtigung := .ja,
        keineSchaedigung := .ja, keineGefahr := .ja } = .ja := by decide

/-- Wiederherstellungsvorbehalt (Abs 3): Handelt es sich um eine wesentliche Veränderung, die nicht in Abs 2
    angeführt ist, kann der Vermieter seine Zustimmung von der Pflicht zur Wiederherstellung abhängig
    machen. Für die Fälle des Abs 2 sagt der Wortlaut dazu nichts: `none`.
    @key p9/abs3 -/
def wiederherstellungVerlangbar (fallDesAbs2 : Bool) : Option Bool :=
  if fallDesAbs2 then none else some true

/-- **Satz:** Außerhalb des Abs 2 darf der Vermieter die Wiederherstellung verlangen; im Fall des Abs 2
    liefert das Modell keine Antwort (nicht `false`). -/
theorem wiederherstellung_nur_ausserhalb_abs2 :
    wiederherstellungVerlangbar false = some true ∧ wiederherstellungVerlangbar true = none := by decide

/-! ## § 10: Ersatz von Aufwendungen auf eine Wohnung -/

/-- Die Art der Aufwendung bestimmt die jährliche Abschreibung (§ 10 Abs 1 Satz 2 MRG). Die Aufwendungen
    nennt Abs 3: Z 1 (Anlagen) und Z 3 (Fußboden) mit einem Zehntel, Z 2 (Vereinigung mit der Nachbarwohnung)
    und Z 4 (gleich wesentliche Verbesserungen, insbesondere geförderte) fallen unter `sonstige` oder
    `gefoerdert`.
    @key p10/abs3 -/
inductive Aufwandsart
  /-- Abs 3 Z 1 oder Z 3: Anlagen oder Fußboden, ein Zehntel je Jahr. -/
  | anlagenOderFussboden
  /-- Aus öffentlichen Mitteln geförderte Aufwendungen: der Bruchteil errechnet sich aus der Laufzeit der
      Förderung (in Jahren). -/
  | gefoerdert (laufzeitJahre : Nat)
  /-- Alle übrigen: ein Zwanzigstel je Jahr. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Nenner des jährlichen Abschreibungsbruchteils: 10, die Laufzeit der Förderung oder 20; bei
    Förderlaufzeit 0 gibt es keinen Bruchteil (`none`).
    @key p10/abs1/satz2 p10/abs1/z1 p10/abs1/z2 p10/abs1/z3 -/
def abschreibungsNenner : Aufwandsart → Option Nat
  | .anlagenOderFussboden => some 10
  | .gefoerdert n => if n = 0 then none else some n
  | .sonstige => some 20

/-- Zahl der vollendeten Jahre von `von` bis `bis` (0, wenn `bis` vor `von` liegt). -/
def vollendeteJahre (von bis : Datum) : Nat :=
  ((List.range 200).filter (fun n => Datum.le (Datum.plusJahre von n) bis)).length - 1

/-- Ersatzanspruch in Cent: die Aufwendung vermindert um die Abschreibung (`jahre / nenner` je vollendetem
    Jahr), nie unter null. Gerundet wird auf den Cent abwärts (der Wortlaut sagt dazu nichts).
    @key p10/abs1/satz1 -/
def ersatzBetrag (aufwand : Nat) (art : Aufwandsart) (jahre : Nat) : Option Nat :=
  (abschreibungsNenner art).map fun n => aufwand * (n - min jahre n) / n

/-- Der Anspruch besteht nur für Aufwendungen „in den letzten zwanzig Jahren vor der Beendigung“ (Abs 1
    Satz 1); genau zwanzig Jahre vorher gilt das Modell noch als innerhalb (der Wortlaut sagt es nicht). -/
def innerhalbZwanzigJahre (aufwandstag beendigung : Datum) : Bool :=
  Datum.le beendigung (Datum.plusJahre aufwandstag 20)

/-- **Satz (Grenzfälle):** Nach zehn vollendeten Jahren ist bei einer Anlage nichts mehr zu ersetzen, nach neun
    noch ein Zehntel; bei sonstigen Aufwendungen noch die Hälfte nach zehn Jahren. -/
theorem ersatz_grenzfaelle :
    ersatzBetrag 100000 .anlagenOderFussboden 9 = some 10000 ∧
    ersatzBetrag 100000 .anlagenOderFussboden 10 = some 0 ∧
    ersatzBetrag 100000 .anlagenOderFussboden 11 = some 0 ∧
    ersatzBetrag 100000 .sonstige 10 = some 50000 ∧
    ersatzBetrag 100000 .sonstige 20 = some 0 ∧
    ersatzBetrag 100000 (.gefoerdert 0) 3 = none := by decide

/-- **Satz:** Der Ersatz übersteigt nie die Aufwendung und wird mit jedem vollendeten Jahr nicht größer. -/
theorem ersatz_nie_ueber_aufwand (aufwand : Nat) (art : Aufwandsart) (j : Nat) (b : Nat)
    (h : ersatzBetrag aufwand art j = some b) : b ≤ aufwand := by
  unfold ersatzBetrag at h
  cases hn : abschreibungsNenner art with
  | none => simp [hn] at h
  | some n =>
    simp [hn] at h
    subst h
    have hpos : 0 < n := by
      cases art <;> simp [abschreibungsNenner] at hn <;> omega
    calc aufwand * (n - min j n) / n ≤ aufwand * n / n :=
          Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.sub_le _ _))
      _ = aufwand := Nat.mul_div_cancel _ hpos

/-- **Satz (Zwanzig-Jahres-Grenze):** Aufwand genau zwanzig Jahre vor der Beendigung zählt, einen Tag früher
    nicht mehr. -/
theorem zwanzig_jahre_grenzfall :
    innerhalbZwanzigJahre ⟨2006, 6, 1⟩ ⟨2026, 6, 1⟩ = true ∧
    innerhalbZwanzigJahre ⟨2006, 6, 1⟩ ⟨2026, 6, 2⟩ = false := by decide +kernel

/-- **Satz:** Zehn Jahre und ein Tag sind zehn vollendete Jahre, einen Tag vorher erst neun. -/
theorem vollendete_jahre_grenzfall :
    vollendeteJahre ⟨2016, 6, 1⟩ ⟨2026, 6, 1⟩ = 10 ∧ vollendeteJahre ⟨2016, 6, 1⟩ ⟨2026, 5, 31⟩ = 9 := by
  decide +kernel

/-- Ausschluss des Ersatzanspruchs (Abs 2): Der Vermieter hat berechtigterweise die Zustimmung verweigert oder
    an die Wiederherstellung gebunden, oder er war wegen unterlassener Anzeige verhindert, das eine oder
    das andere zu tun.
    @key p10/abs2 -/
def ersatzAusgeschlossen (berechtigteVerweigerung wiederherstellungGebunden verhindertDurchFehlendeAnzeige : Bool) :
    Bool :=
  berechtigteVerweigerung || wiederherstellungGebunden || verhindertDurchFehlendeAnzeige

/-- Wie das Mietverhältnis beendet wird (Fristen der Anzeige nach Abs 4). -/
inductive Beendigung
  /-- Z 1: einvernehmliche Auflösung, Tag des Abschlusses der Auflösungsvereinbarung. -/
  | einvernehmlich (abschluss : Datum)
  /-- Z 2: Aufkündigung durch den Hauptmieter, Tag der Zustellung an den Vermieter. -/
  | kuendigungDurchHauptmieter (zustellung : Datum)
  /-- Z 3: alle übrigen Fälle: Eintritt der Rechtskraft des Räumungstitels und gegebenenfalls frühere
      Zurückstellung. -/
  | uebrige (rechtskraft : Datum) (zurueckstellung : Option Datum)
  deriving DecidableEq, Repr

/-- Rechnerisch letzter Tag der Anzeige des Ersatzanspruchs: 14 Tage (Z 1 und Z 2) bzw. zwei Monate ab Rechtskraft des
    Räumungstitels, bei früherer Zurückstellung spätestens mit der Zurückstellung (Z 3).
    @key p10/abs4/satz1 p10/abs4/z1 p10/abs4/z2 p10/abs4/z3 -/
def anzeigefristEnde : Beendigung → Datum
  | .einvernehmlich d => Datum.plusTage d 14
  | .kuendigungDurchHauptmieter d => Datum.plusTage d 14
  | .uebrige r none => Datum.plusMonate r 2
  | .uebrige r (some z) => if Datum.le z (Datum.plusMonate r 2) then z else Datum.plusMonate r 2

/-- Ist die Anzeige rechtzeitig (am letzten Tag der Frist noch)? Fällt das Ende auf einen Samstag, Sonntag oder Feiertag, genügt
    der nächste Werktag, am Karfreitag ist das `offen`. Bei Z 3 rückt so nur das Ende der zwei Monate; die Zurückstellung ist keine
    Frist, sie bleibt an ihrem Tag die Grenze. `hemmungBehauptet`: Ist eine Hemmung oder Unterbrechung behauptet, ist nach der Frist
    `offen`, was sonst `nein` wäre, auch nach der Zurückstellung (sie ist bei Z 3 der Endpunkt derselben Ausschlussfrist); ob sie hier gilt, ist nicht entschieden (keine Entscheidung gefunden). -/
def anzeigeRechtzeitig (k : Fristkalender) (b : Beendigung) (anzeige : Datum) (hemmungBehauptet : Bool) : Wertung :=
  neinWirdOffen
    (match b with
      | .uebrige r (some z) => (inFrist k (Datum.plusMonate r 2) anzeige).und (.ofBool (Datum.le anzeige z))
      | b => inFrist k (anzeigefristEnde b) anzeige)
    hemmungBehauptet

/-- **Satz (Grenzfälle):** 14 Tage nach der Auflösungsvereinbarung vom 3. März 2026 (Dienstag, 17. März) ist die Anzeige noch
    rechtzeitig, am 15. Tag nicht, mit behaupteter Hemmung offen; bei Zurückstellung vor Ablauf der zwei Monate endet die Frist mit
    der Zurückstellung, bei behaupteter Hemmung ist auch das offen. -/
theorem anzeigefrist_grenzfaelle :
    anzeigeRechtzeitig (argKalender .offen) (.einvernehmlich ⟨2026, 3, 3⟩) ⟨2026, 3, 17⟩ false = .ja ∧
    anzeigeRechtzeitig (argKalender .offen) (.einvernehmlich ⟨2026, 3, 3⟩) ⟨2026, 3, 18⟩ false = .nein ∧
    anzeigeRechtzeitig (argKalender .offen) (.kuendigungDurchHauptmieter ⟨2026, 3, 3⟩) ⟨2026, 3, 18⟩ true = .offen ∧
    anzeigeRechtzeitig (argKalender .offen) (.uebrige ⟨2026, 3, 1⟩ (some ⟨2026, 4, 10⟩)) ⟨2026, 4, 10⟩ false = .ja ∧
    anzeigeRechtzeitig (argKalender .offen) (.uebrige ⟨2026, 3, 1⟩ (some ⟨2026, 4, 10⟩)) ⟨2026, 4, 11⟩ false = .nein ∧
    anzeigeRechtzeitig (argKalender .offen) (.uebrige ⟨2026, 3, 1⟩ (some ⟨2026, 4, 10⟩)) ⟨2026, 4, 11⟩ true = .offen := by decide +kernel

/-- **Satz (freier Endtag):** 14 Tage nach dem 1. März 2026 ist Sonntag, der 15. März: am Montag rechtzeitig, am Dienstag nicht. Zwei
    Monate nach dem 1. März 2026 ist der 1. Mai (Freitag, Feiertag): am Montag, 4. Mai, rechtzeitig, am Dienstag nicht; wurde am
    Sonntag, 3. Mai, zurückgestellt, ist die Anzeige am Montag zu spät. Eine Zurückstellung erst am
    1. Juni verlängert die zwei Monate nicht. 14 Tage nach dem 12. März 2027 ist der Karfreitag: am
    Dienstag nach Ostern offen. -/
theorem anzeigefrist_freie_tage :
    anzeigeRechtzeitig (argKalender .offen) (.einvernehmlich ⟨2026, 3, 1⟩) ⟨2026, 3, 16⟩ false = .ja ∧
    anzeigeRechtzeitig (argKalender .offen) (.einvernehmlich ⟨2026, 3, 1⟩) ⟨2026, 3, 17⟩ false = .nein ∧
    anzeigeRechtzeitig (argKalender .offen) (.uebrige ⟨2026, 3, 1⟩ none) ⟨2026, 5, 4⟩ false = .ja ∧
    anzeigeRechtzeitig (argKalender .offen) (.uebrige ⟨2026, 3, 1⟩ none) ⟨2026, 5, 5⟩ false = .nein ∧
    anzeigeRechtzeitig (argKalender .offen) (.uebrige ⟨2026, 3, 1⟩ (some ⟨2026, 5, 3⟩)) ⟨2026, 5, 3⟩ false = .ja ∧
    anzeigeRechtzeitig (argKalender .offen) (.uebrige ⟨2026, 3, 1⟩ (some ⟨2026, 5, 3⟩)) ⟨2026, 5, 4⟩ false = .nein ∧
    anzeigeRechtzeitig (argKalender .offen) (.uebrige ⟨2026, 3, 1⟩ (some ⟨2026, 6, 1⟩)) ⟨2026, 5, 5⟩ false = .nein ∧
    anzeigeRechtzeitig (argKalender .offen) (.uebrige ⟨2026, 3, 1⟩ (some ⟨2026, 6, 1⟩)) ⟨2026, 5, 5⟩ true = .offen ∧
    anzeigeRechtzeitig (argKalender .offen) (.kuendigungDurchHauptmieter ⟨2027, 3, 12⟩) ⟨2027, 3, 30⟩ false = .offen := by decide +kernel

/-- **Satz:** Bei Zurückstellung endet die Frist rechnerisch am Tag der Zurückstellung oder nach den zwei Monaten, einen
    anderen Endtag gibt es nicht. -/
theorem frist_nie_nach_zurueckstellung (r z : Datum) :
    anzeigefristEnde (.uebrige r (some z)) = z ∨ anzeigefristEnde (.uebrige r (some z)) = Datum.plusMonate r 2 := by
  by_cases h : Datum.le z (Datum.plusMonate r 2) = true <;> simp [anzeigefristEnde, h]

/-- Verlust des Ersatzanspruchs wegen der Anzeige: bei sonstigem Verlust ist rechtzeitig schriftlich
    anzuzeigen (Abs 4 Satz 1); ist eine rechtzeitige Anzeige formell oder inhaltlich mangelhaft, tritt der
    Verlust nur ein, wenn der Hauptmieter eine Aufforderung des Vermieters zur Verbesserung mit einer Frist
    von mindestens 14 Tagen nicht fristgerecht befolgt (Abs 4a).
    @key p10/abs4a -/
def anspruchVerloren (rechtzeitigAngezeigt mangelhaft aufgefordert : Bool) (fristTage : Nat)
    (fristgerechtVerbessert : Bool) : Bool :=
  !rechtzeitigAngezeigt || (mangelhaft && aufgefordert && 14 ≤ fristTage && !fristgerechtVerbessert)

/-- **Satz:** Ein Mangel der rechtzeitigen Anzeige führt ohne Aufforderung nie zum Verlust, ebenso wenig bei
    einer Frist unter 14 Tagen. -/
theorem mangel_ohne_aufforderung_kein_verlust (frist : Nat) (v : Bool) :
    anspruchVerloren true true false frist v = false ∧
    (frist < 14 → anspruchVerloren true true true frist false = false) := by
  constructor
  · simp [anspruchVerloren]
  · intro h; simp [anspruchVerloren]; omega

/-- **Satz (Grenzfall):** Bei einer Aufforderung mit 14 Tagen Frist, die ungenutzt bleibt, geht der Anspruch
    unter. -/
theorem mangel_unverbessert_verlust :
    anspruchVerloren true true true 14 false = true ∧ anspruchVerloren false false false 0 true = true := by decide

/-- Gerichtliche Geltendmachung (Abs 5): nur wenn der Hauptmieter innerhalb von sechs Monaten nach der
    Zurückstellung einen zur Befriedigung bereiten Mieter namhaft macht (Z 1) oder sobald der Vermieter den
    Mietgegenstand sonst vermietet oder verwertet (Z 2). Fällt das Ende der sechs Monate auf einen Samstag, Sonntag
    oder Feiertag, genügt der nächste Werktag, am Karfreitag ist das `offen` (Folgerung). `hemmungBehauptet`: Ist eine Hemmung
    oder Unterbrechung behauptet, ist nach der Frist `offen`; ob sie hier gilt, ist nicht entschieden.
    @key p10/abs5/satz1 p10/abs5/z1 p10/abs5/z2 -/
def gerichtlichGeltendMachbar (k : Fristkalender) (zurueckstellung : Datum) (namhaftmachung : Option Datum)
    (vermieterVermietetOderVerwertet hemmungBehauptet : Bool) : Wertung :=
  (match namhaftmachung with
   | some d => inFristMitHemmung k (Datum.plusMonate zurueckstellung 6) d hemmungBehauptet
   | none => .nein).oder (.ofBool vermieterVermietetOderVerwertet)

/-- **Satz (Grenzfälle):** Die Namhaftmachung am letzten Tag der sechs Monate genügt, einen Tag später nur,
    wenn der Vermieter inzwischen vermietet hat. -/
theorem namhaftmachung_grenzfall :
    gerichtlichGeltendMachbar (argKalender .offen) ⟨2026, 1, 31⟩ (some ⟨2026, 7, 31⟩) false false = .ja ∧
    gerichtlichGeltendMachbar (argKalender .offen) ⟨2026, 1, 31⟩ (some ⟨2026, 8, 1⟩) false false = .nein ∧
    gerichtlichGeltendMachbar (argKalender .offen) ⟨2026, 1, 31⟩ (some ⟨2026, 8, 1⟩) false true = .offen ∧
    gerichtlichGeltendMachbar (argKalender .offen) ⟨2026, 1, 31⟩ (some ⟨2026, 8, 1⟩) true false = .ja := by decide +kernel

/-- **Satz (freier Endtag):** Zurückstellung am 9. November 2026, Ende am Sonntag, 9. Mai 2027: Namhaftmachung am Montag genügt, am
    Dienstag nicht. Zurückstellung am 26. September 2026, Ende am Karfreitag, 26. März 2027: am Dienstag nach Ostern offen. -/
theorem namhaftmachung_freie_tage :
    gerichtlichGeltendMachbar (argKalender .offen) ⟨2026, 11, 9⟩ (some ⟨2027, 5, 10⟩) false false = .ja ∧
    gerichtlichGeltendMachbar (argKalender .offen) ⟨2026, 11, 9⟩ (some ⟨2027, 5, 11⟩) false false = .nein ∧
    gerichtlichGeltendMachbar (argKalender .offen) ⟨2026, 9, 26⟩ (some ⟨2027, 3, 30⟩) false false = .offen := by decide +kernel

/-- Ausweis als Ausgabe (Abs 6 Satz 3): Verlangt der Vermieter vom neuen Mieter keinen Ersatz, darf er den an
    den früheren Mieter geleisteten Betrag insoweit als Ausgabe ausweisen, als er unter Annahme einer
    zehnjährigen gleichmäßigen Mietzinszahlung (120 Monate) den monatlichen Unterschiedsbetrag nicht
    übersteigt. Der Unterschied wird hier je Monat angesetzt (Annahme, der Wortlaut nennt keine Einheit).
    @key p10/abs6/satz3 -/
def ausweisbareAusgabe (geleisteterBetrag unterschiedJeMonat : Nat) : Nat :=
  min geleisteterBetrag (120 * unterschiedJeMonat)

/-- **Satz:** Die ausweisbare Ausgabe übersteigt weder den geleisteten Betrag noch zehn Jahre
    Unterschiedsbetrag. -/
theorem ausgabe_beidseitig_begrenzt (b u : Nat) :
    ausweisbareAusgabe b u ≤ b ∧ ausweisbareAusgabe b u ≤ 120 * u := by
  unfold ausweisbareAusgabe; omega

/-- **Satz (Grenzfälle):** Genau 120 Monatsunterschiede sind noch ausweisbar. -/
theorem ausgabe_grenzfall :
    ausweisbareAusgabe 12000 100 = 12000 ∧ ausweisbareAusgabe 12001 100 = 12000 ∧
    ausweisbareAusgabe 11999 100 = 11999 := by decide

/-- Verzicht auf den Ersatzanspruch (Abs 7): „im voraus“ nicht rechtswirksam. Zum nachträglichen Verzicht
    sagt der Wortlaut nichts, das Modell auch nicht (`none`).
    @key p10/abs7 -/
def verzichtWirksam (imVoraus : Bool) : Option Bool :=
  if imVoraus then some false else none

/-- **Satz:** Der Verzicht im voraus ist unwirksam; über den nachträglichen sagt § 10 Abs 7 nichts. -/
theorem verzicht_nur_im_voraus_unwirksam :
    verzichtWirksam true = some false ∧ verzichtWirksam false = none := by decide

/-! ## § 11: Untermietverbote -/

/-- Die Lage einer geplanten Untervermietung bei vertraglichem Verbot (§ 11 Abs 1 Satz 2 MRG). -/
structure Untervermietung where
  /-- Z 1: der Mietgegenstand soll zur Gänze untervermietet werden. -/
  zurGaenze : Bool
  /-- Z 2: der Untermietzins ist im Vergleich zum Mietzins und den Leistungen des Untervermieters eine
      unverhältnismäßig hohe Gegenleistung (Wertung, Voreinstellung `offen`). -/
  untermietzinsUnverhaeltnismaessig : Wertung := .offen
  /-- Z 3: Zahl der Bewohner der gemieteten Wohnung nach Aufnahme des Untermieters. -/
  bewohnerNachAufnahme : Nat
  /-- Z 3: Zahl der Wohnräume. -/
  wohnraeume : Nat
  /-- Z 4: mit Grund zu besorgen, dass der Untermieter den Frieden der Hausgemeinschaft stören wird
      (Wertung, Voreinstellung `offen`). -/
  friedensstoerungZuBesorgen : Wertung := .offen
  /-- Sonstige wichtige Gründe (die Aufzählung ist nicht abschließend: „insbesondere“). -/
  sonstigeWichtigeGruende : Wertung := .offen

/-- Liegt ein wichtiger Grund gegen die Untervermietung vor? Die Aufzählung ist nicht abschließend; ein
    festgestellter Grund (`ja`) genügt, `nein` nur, wenn kein Grund besteht.
    @key p11/abs1/satz2 p11/abs1/z1 p11/abs1/z2 p11/abs1/z3 p11/abs1/z4 -/
def wichtigerGrund (u : Untervermietung) : Wertung :=
  Wertung.oder (Wertung.ofBool u.zurGaenze)
    (Wertung.oder u.untermietzinsUnverhaeltnismaessig
      (Wertung.oder (Wertung.ofBool (u.wohnraeume < u.bewohnerNachAufnahme))
        (Wertung.oder u.friedensstoerungZuBesorgen u.sonstigeWichtigeGruende)))

/-- Kann sich der Vermieter auf das vertragliche Verbot der Untervermietung berufen? Nur wenn ein wichtiger
    Grund vorliegt (Satz 1); für die Wohnung einer gemeinnützigen Bauvereinigung mit beschränktem
    Personenkreis gilt Abs 1 nicht (Abs 2), die Einschränkung entfällt dann.
    @key p11/abs1/satz1 p11/abs2 -/
def vermieterKannSichBerufen (verbotVereinbart ausnahmeAbs2 : Bool) (u : Untervermietung) : Wertung :=
  if !verbotVereinbart then .nein
  else if ausnahmeAbs2 then .ja
  else wichtigerGrund u

/-- **Satz:** Die Zahl der Bewohner über der Zahl der Wohnräume ist ein wichtiger Grund (Z 3), gleich viele
    Bewohner wie Wohnräume sind es nicht. -/
theorem z3_grenzfall :
    wichtigerGrund
      { zurGaenze := false, untermietzinsUnverhaeltnismaessig := .nein, bewohnerNachAufnahme := 4,
        wohnraeume := 3, friedensstoerungZuBesorgen := .nein, sonstigeWichtigeGruende := .nein } = .ja ∧
    wichtigerGrund
      { zurGaenze := false, untermietzinsUnverhaeltnismaessig := .nein, bewohnerNachAufnahme := 3,
        wohnraeume := 3, friedensstoerungZuBesorgen := .nein, sonstigeWichtigeGruende := .nein } = .nein := by decide

/-- **Satz:** Ohne wichtigen Grund (festgestellt) kann sich der Vermieter auf das Verbot nicht berufen, bei
    offenen Gründen bleibt es offen. -/
theorem ohne_wichtigen_grund_nicht_berufbar :
    vermieterKannSichBerufen true false
      { zurGaenze := false, untermietzinsUnverhaeltnismaessig := .nein,
        bewohnerNachAufnahme := 1, wohnraeume := 2, friedensstoerungZuBesorgen := .nein,
        sonstigeWichtigeGruende := .nein } = .nein ∧
    vermieterKannSichBerufen true false
      { zurGaenze := false, bewohnerNachAufnahme := 1, wohnraeume := 2 } = .offen := by
  decide

/-- **Satz:** Die Untervermietung zur Gänze ist für sich ein wichtiger Grund (Z 1); für die Ausnahme des
    Abs 2 kommt es auf den Grund nicht an. -/
theorem zur_gaenze_und_ausnahme (u : Untervermietung) :
    (u.zurGaenze = true → vermieterKannSichBerufen true false u = .ja) ∧
    vermieterKannSichBerufen true true u = .ja := by
  constructor
  · intro h; simp [vermieterKannSichBerufen, wichtigerGrund, h, Wertung.ofBool, Wertung.oder]
  · simp [vermieterKannSichBerufen]

/-! ## Zinstermin (Grundlage für § 12a Abs 1 Satz 3, Abs 5 Satz 3 und § 13 Abs 3) -/

/-- Der erste Zinstermin nach dem Tag `d`, wenn der Mietzins am `zinstag` (1 bis 28) jedes Monats fällig ist
    (§ 15 Abs 3 MRG: am Fünften). -/
def naechsterZinstermin (d : Datum) (zinstag : Nat) : Datum :=
  if d.tag < zinstag then ⟨d.jahr, d.monat, zinstag⟩
  else
    let n := Datum.plusMonate ⟨d.jahr, d.monat, 1⟩ 1
    ⟨n.jahr, n.monat, zinstag⟩

/-- **Satz (Grenzfälle):** Am Zinstermin selbst folgt erst der nächste; davor derselbe Monat. -/
theorem zinstermin_grenzfaelle :
    naechsterZinstermin ⟨2026, 3, 4⟩ 5 = ⟨2026, 3, 5⟩ ∧ naechsterZinstermin ⟨2026, 3, 5⟩ 5 = ⟨2026, 4, 5⟩ ∧
    naechsterZinstermin ⟨2026, 12, 20⟩ 5 = ⟨2027, 1, 5⟩ := by decide +kernel

/-! ## § 12a: Veräußerung und Verpachtung eines Unternehmens -/

/-- Tritt der Erwerber in das Hauptmietverhältnis ein? Der Hauptmieter einer Geschäftsräumlichkeit
    veräußert das in den Räumen betriebene Unternehmen zur Fortführung in diesen Räumen.
    @key p12a/abs1/satz1 -/
def erwerberTrittEin (geschaeftsraeumlichkeit unternehmenVeraeussert fortfuehrungInDenRaeumen : Bool) : Bool :=
  geschaeftsraeumlichkeit && unternehmenVeraeussert && fortfuehrungInDenRaeumen

/-- Ab wann kann der Vermieter die Rechtsfolgen geltend machen: ab dem der Veräußerung (Verpachtung)
    folgenden Zinstermin.
    @key p12a/abs1/satz3 p12a/abs5/satz3 -/
def rechtsfolgenAb (veraeusserung : Datum) (zinstag : Nat) : Datum := naechsterZinstermin veraeusserung zinstag

/-- Höchstzulässiger Hauptmietzins nach Anhebung (Abs 2 Satz 1 und 2, Abs 5 Satz 4 und 5): ist der bisherige
    Hauptmietzins niedriger als der angemessene nach § 16 Abs 1, darf der Vermieter bis zu diesem
    angemessenen Betrag anheben, unter Berücksichtigung der Art der Geschäftstätigkeit; ändert der neue
    Hauptmieter (Pächter) die Art, den Betrag ohne Berücksichtigung der Art. Ein höherer bisheriger
    Hauptmietzins bleibt.
    @key p12a/abs2/satz1-2 p12a/abs5/satz4-5 -/
def anhebungsGrenze (bisher angemessenMitArt angemessenOhneArt : Nat) (artGeaendert : Bool) : Nat :=
  max bisher (if artGeaendert then angemessenOhneArt else angemessenMitArt)

/-- **Satz:** Die Anhebung senkt den Hauptmietzins nie. -/
theorem anhebung_nie_niedriger (b m o : Nat) (a : Bool) : b ≤ anhebungsGrenze b m o a := by
  unfold anhebungsGrenze; omega

/-- **Satz:** Der Betrag geht nie über den angemessenen Betrag hinaus, wenn der bisherige darunter liegt. -/
theorem anhebung_nie_ueber_angemessen (b m o : Nat) (a : Bool) (h : b ≤ (if a then o else m)) :
    anhebungsGrenze b m o a = (if a then o else m) := by
  unfold anhebungsGrenze; omega

/-- **Satz (Grenzfall):** Ein bisher höherer Hauptmietzins bleibt, ein gleich hoher ebenso. -/
theorem anhebung_grenzfaelle :
    anhebungsGrenze 600 500 700 false = 600 ∧ anhebungsGrenze 500 500 700 false = 500 ∧
    anhebungsGrenze 400 500 700 false = 500 ∧ anhebungsGrenze 400 500 700 true = 700 := by decide

/-- Das Anhebungsbegehren ist rechtzeitig, wenn es spätestens sechs Monate nach der Anzeige gestellt wird
    (Abs 2 Satz 1). Die Frist beginnt nur mit der Anzeige: ohne Anzeige läuft sie nicht (OGH RS0113457). Fällt das Ende auf
    einen Samstag, Sonntag oder Feiertag, genügt der nächste Werktag, am Karfreitag ist das `offen` (Folgerung).
    `hemmungBehauptet`: Hemmung oder Unterbrechung gelten für diese Präklusivfrist analog (OGH 5 Ob 79/02g zu § 1497 ABGB); ist
    eine behauptet, ist nach der Frist `offen`, was sonst `nein` wäre.
    @key p12a/abs2/satz1 -/
def anhebungsbegehrenRechtzeitig (k : Fristkalender) (anzeige : Option Datum) (begehren : Datum) (hemmungBehauptet : Bool) : Wertung :=
  match anzeige with
  | none => .ja
  | some a => inFristMitHemmung k (Datum.plusMonate a 6) begehren hemmungBehauptet

/-- **Satz (Grenzfälle):** Das Begehren am letzten Tag der sechs Monate ist rechtzeitig, am Tag danach nicht;
    ohne Anzeige läuft die Frist nicht. -/
theorem begehren_grenzfall :
    anhebungsbegehrenRechtzeitig (argKalender .offen) (some ⟨2026, 1, 31⟩) ⟨2026, 7, 31⟩ false = .ja ∧
    anhebungsbegehrenRechtzeitig (argKalender .offen) (some ⟨2026, 1, 31⟩) ⟨2026, 8, 1⟩ false = .nein ∧
    anhebungsbegehrenRechtzeitig (argKalender .offen) (some ⟨2026, 1, 31⟩) ⟨2026, 8, 1⟩ true = .offen ∧
    anhebungsbegehrenRechtzeitig (argKalender .offen) none ⟨2030, 1, 1⟩ false = .ja := by decide +kernel

/-- **Satz (freier Endtag):** Anzeige am 9. November 2026, Ende am Sonntag, 9. Mai 2027: das Begehren am Montag ist rechtzeitig, am
    Dienstag nicht. Anzeige am 26. September 2026, Ende am Karfreitag, 26. März 2027: am Dienstag nach Ostern offen. -/
theorem begehren_freie_tage :
    anhebungsbegehrenRechtzeitig (argKalender .offen) (some ⟨2026, 11, 9⟩) ⟨2027, 5, 10⟩ false = .ja ∧
    anhebungsbegehrenRechtzeitig (argKalender .offen) (some ⟨2026, 11, 9⟩) ⟨2027, 5, 11⟩ false = .nein ∧
    anhebungsbegehrenRechtzeitig (argKalender .offen) (some ⟨2026, 9, 26⟩) ⟨2027, 3, 30⟩ false = .offen := by decide +kernel

/-- Entscheidende Änderung der Einflussmöglichkeiten bei einer juristischen Person (Abs 3 Satz 1): rechtlich
    und wirtschaftlich zugleich (OGH RS0069560: »unzertrennliches Begriffspaar«).
    @key p12a/abs3/satz1 -/
def entscheidendeAenderung (rechtlich wirtschaftlich : Wertung) : Wertung := Wertung.und rechtlich wirtschaftlich

/-- **Satz:** Eine bloß rechtliche Änderung ohne wirtschaftliche genügt nicht. -/
theorem nur_rechtlich_genuegt_nicht (w : Wertung) :
    entscheidendeAenderung .ja .nein = .nein ∧ entscheidendeAenderung .nein w = .nein := by
  constructor <;> cases w <;> rfl

/-- Der Hauptmietzins wird nach der Anhebungsregel des § 46a Abs 2 angehoben, wenn der neue Hauptmieter im
    Zeitpunkt des Eintritts gesetzlicher Erbe des bisherigen wäre oder ist (Abs 4); sonst nach der
    allgemeinen Regel des § 16 Abs 1.
    @key p12a/abs4 -/
def anhebungNachParagraph46a (gesetzlicherErbe : Bool) : Bool := gesetzlicherErbe

/-- Maßgeblicher Zeitpunkt für die Ermittlung des zulässigen Hauptmietzinses (Abs 7 Satz 1). -/
inductive Anlass
  /-- Fall des Abs 2: Unternehmensveräußerung. -/
  | veraeusserung (zeitpunkt : Datum)
  /-- Fall des Abs 3: entscheidende Änderung der Einflussmöglichkeiten. -/
  | aenderung (zeitpunkt : Datum)
  /-- Fall des Abs 5: Beginn des Pachtverhältnisses. -/
  | pacht (beginn : Datum)

/-- Die Verhältnisse zu diesem Zeitpunkt sind der Ermittlung zugrunde zu legen.
    @key p12a/abs7/satz1 -/
def massgeblicherZeitpunkt : Anlass → Datum
  | .veraeusserung d => d
  | .aenderung d => d
  | .pacht d => d

/-- Abs 6: Wird das Unternehmen vom Hauptmieter aus wichtigen, in seiner Person gelegenen Gründen für höchstens
    fünf Jahre insgesamt (60 Monate) verpachtet, findet für diesen Zeitraum eine Anhebung nach Abs 5 nicht statt.
    Ergebnis: Greift dieser Ausschluss (`ja`), greift er nicht (`nein`: es fehlt der wichtige Grund, Abs 6 sagt dann
    nichts, über die Anhebung entscheidet Abs 5 allein) oder ist es offen? Für Verpachtungen über 60 Monate sagt der
    Wortlaut nichts (`offen`). Die Dauer ist in Monaten angegeben, damit auch fünf Jahre und ein Monat ausdrückbar sind.
    @key p12a/abs6 -/
def ausschlussAnhebungBeiVerpachtung (wichtigerGrundInPerson : Wertung) (pachtMonateInsgesamt : Nat) : Wertung :=
  match wichtigerGrundInPerson with
  | .nein => .nein
  | .ja => if pachtMonateInsgesamt ≤ 60 then .ja else .offen
  | .offen => .offen

/-- Anhebung bei Verpachtung (Abs 5 Satz 4 mit Abs 6): Der Vermieter darf nur anheben, wenn der bisherige Hauptmietzins
    niedriger ist als der angemessene Betrag nach § 16 Abs 1 (sonst `nein`) und der Ausschluss nach Abs 6 nicht
    greift; greift er, ist die Antwort `nein`, ist er offen, ist sie `offen`.
    @key p12a/abs5/satz4 -/
def anhebungBeiVerpachtung (bisher angemessen : Nat) (ausschluss : Wertung) : Wertung :=
  if angemessen ≤ bisher then .nein
  else Wertung.nicht ausschluss

/-- **Satz (Grenzfälle):** Bei wichtigem Grund bleibt es bei 60 Monaten ohne Anhebung, bei 61 sagt das Gesetz nichts;
    ohne wichtigen Grund greift Abs 6 nicht. -/
theorem verpachtung_grenzfaelle :
    ausschlussAnhebungBeiVerpachtung .ja 60 = .ja ∧ ausschlussAnhebungBeiVerpachtung .ja 61 = .offen ∧
    ausschlussAnhebungBeiVerpachtung .nein 72 = .nein ∧ ausschlussAnhebungBeiVerpachtung .offen 3 = .offen := by decide

/-- **Satz:** Die Anhebung braucht einen bisher niedrigeren Hauptmietzins; greift der Ausschluss nicht, ist sie
    erlaubt, greift er, ist sie ausgeschlossen. -/
theorem anhebung_verpachtung_faelle :
    anhebungBeiVerpachtung 500 600 .nein = .ja ∧ anhebungBeiVerpachtung 500 600 .ja = .nein ∧
    anhebungBeiVerpachtung 500 600 .offen = .offen ∧ anhebungBeiVerpachtung 600 600 .nein = .nein ∧
    anhebungBeiVerpachtung 700 600 .nein = .nein := by decide

/-- Abs 2 Satz 3: Eine sich aus der Anhebung ergebende Unwirksamkeit des Hauptmietzinses ist innerhalb der in § 16 Abs 8
    genannten Fristen ab dem Anhebungsbegehren geltend zu machen. Gerechnet wird mit `Mietzins.geltendmachungRechtzeitig`, die
    Frist läuft ab dem Anhebungsbegehren: drei Jahre, bei Befristung (`befristet`; `none`: nicht bekannt) frühestens bis sechs
    Monate nach Auflösung oder Umwandlung (`ende`). Ein freier Endtag rückt auf den nächsten Werktag (Folgerung, siehe dort).
    `hemmungBehauptet`: wie bei `anhebungsbegehrenRechtzeitig` (5 Ob 79/02g, auch zu § 16 Abs 8).
    @key p12a/abs2/satz3 -/
def unwirksamkeitRechtzeitig (k : Fristkalender) (befristet : Option Bool) (anhebungsbegehren : Datum) (ende : Mietende)
    (geltendgemacht : Datum) (hemmungBehauptet : Bool) : Wertung :=
  geltendmachungRechtzeitig k befristet anhebungsbegehren ende geltendgemacht hemmungBehauptet

/-- **Satz (Grenzfälle, unbefristet):** Begehren am 1. März 2026: am Donnerstag, 1. März 2029, rechtzeitig, am 2. nicht, mit behaupteter Hemmung
    offen. Begehren am 9. Mai 2024, Ende am Sonntag, 9. Mai 2027: am Montag rechtzeitig, am Dienstag nicht. Begehren am 26. März
    2024, Ende am Karfreitag, 26. März 2027: am Dienstag nach Ostern offen. -/
theorem unwirksamkeit_grenzfall :
    unwirksamkeitRechtzeitig (argKalender .offen) (some false) ⟨2026, 3, 1⟩ .laeuft ⟨2029, 3, 1⟩ false = .ja ∧
    unwirksamkeitRechtzeitig (argKalender .offen) (some false) ⟨2026, 3, 1⟩ .laeuft ⟨2029, 3, 2⟩ false = .nein ∧
    unwirksamkeitRechtzeitig (argKalender .offen) (some false) ⟨2026, 3, 1⟩ .laeuft ⟨2029, 3, 2⟩ true = .offen ∧
    unwirksamkeitRechtzeitig (argKalender .offen) (some false) ⟨2024, 5, 9⟩ .laeuft ⟨2027, 5, 10⟩ false = .ja ∧
    unwirksamkeitRechtzeitig (argKalender .offen) (some false) ⟨2024, 5, 9⟩ .laeuft ⟨2027, 5, 11⟩ false = .nein ∧
    unwirksamkeitRechtzeitig (argKalender .offen) (some false) ⟨2024, 3, 26⟩ .laeuft ⟨2027, 3, 30⟩ false = .offen := by
  decide +kernel

/-- **Satz (Befristung):** Ist das Hauptmietverhältnis befristet oder die Befristung nicht bekannt und ist das Ende des Mietverhältnisses nicht
    bekannt, ist die Geltendmachung nie `nein`, für jeden Kalender und jeden Tag. -/
theorem unwirksamkeit_befristet_nie_nein (k : Fristkalender) (befristet : Option Bool) (h : befristet ≠ some false)
    (a g : Datum) (m : Bool) : unwirksamkeitRechtzeitig k befristet a .unbekannt g m ≠ .nein :=
  Mietzins.ohne_bekanntes_ende_nie_abgelaufen k befristet a .unbekannt g m h (by intro d; simp)

/-- **Satz (Befristung, Grenzfälle):** Begehren am 1. März 2026. Am 1. März 2029 ist die Geltendmachung rechtzeitig, gleich ob befristet. Am
    2. März 2029 ist sie bei laufendem befristetem Mietverhältnis rechtzeitig, ohne bekanntes Ende oder ohne bekannte Befristung offen. Endet
    das befristete Mietverhältnis am 31. Mai 2029, ist sie bis Freitag, 30. November 2029, rechtzeitig, am 1. Dezember nicht. -/
theorem unwirksamkeit_befristet_grenzfall :
    unwirksamkeitRechtzeitig (argKalender .offen) (some true) ⟨2026, 3, 1⟩ .unbekannt ⟨2029, 3, 1⟩ false = .ja ∧
    unwirksamkeitRechtzeitig (argKalender .offen) none ⟨2026, 3, 1⟩ .unbekannt ⟨2029, 3, 1⟩ false = .ja ∧
    unwirksamkeitRechtzeitig (argKalender .offen) (some true) ⟨2026, 3, 1⟩ .laeuft ⟨2029, 3, 2⟩ false = .ja ∧
    unwirksamkeitRechtzeitig (argKalender .offen) (some true) ⟨2026, 3, 1⟩ .unbekannt ⟨2029, 3, 2⟩ false = .offen ∧
    unwirksamkeitRechtzeitig (argKalender .offen) none ⟨2026, 3, 1⟩ .unbekannt ⟨2029, 3, 2⟩ false = .offen ∧
    unwirksamkeitRechtzeitig (argKalender .offen) (some true) ⟨2026, 3, 1⟩ (.am ⟨2029, 5, 31⟩) ⟨2029, 11, 30⟩ false = .ja ∧
    unwirksamkeitRechtzeitig (argKalender .offen) (some true) ⟨2026, 3, 1⟩ (.am ⟨2029, 5, 31⟩) ⟨2029, 12, 1⟩ false = .nein := by
  decide +kernel

/-- Abs 3 Satz 3: Besteht bei Überlegung aller Umstände kein vernünftiger Grund zu zweifeln, dass ein Rechtsgeschäft
    zur Umgehung des Anhebungsrechts geschlossen wurde (Wertung, Voreinstellung `offen`), obliegt dem Hauptmieter der
    Beweis des Fehlens der Umgehungsabsicht (`ja`). Sonst sagt der Satz nichts (`offen`); die Beweislast richtet sich dann
    nach den allgemeinen Regeln, vgl. `MRG.HauptUntermiete.beweislast`.
    @key p12a/abs3/satz3 -/
def beweisobliegenheitHauptmieter (keinVernuenftigerGrundZuZweifeln : Wertung) : Wertung :=
  match keinVernuenftigerGrundZuZweifeln with
  | .ja => .ja
  | _ => .offen

theorem beweisobliegenheit_faelle :
    beweisobliegenheitHauptmieter .ja = .ja ∧ beweisobliegenheitHauptmieter .nein = .offen ∧
    beweisobliegenheitHauptmieter .offen = .offen := by decide

/-- § 10 Abs 6 Satz 1 und 2: Befriedigt der neue Mieter den berechtigten Ersatzanspruch des früheren Mieters (Satz 1),
    oder hat der Vermieter den früheren Mieter befriedigt und begehrt nun den Ersatz vom neuen Mieter (Satz 2), ist die
    dadurch abgegoltene Aufwendung bei der Bestimmung des zulässigen Hauptmietzinses als nicht getätigt zu behandeln.
    Ergebnis: der bei der Bestimmung zu berücksichtigende Aufwand in Cent (nie unter null). Verlangt der Vermieter
    keinen Ersatz, bleibt der Aufwand voll (Satz 3, `MRG.Mietzins`).
    @key p10/abs6/satz1 p10/abs6/satz2 -/
def beruecksichtigterAufwand (aufwand abgegolten : Nat) (neuerMieterBefriedigt vermieterBefriedigtUndBegehrtErsatz : Bool) :
    Nat :=
  if neuerMieterBefriedigt || vermieterBefriedigtUndBegehrtErsatz then aufwand - abgegolten else aufwand

theorem beruecksichtigter_aufwand_faelle :
    beruecksichtigterAufwand 1000 400 true false = 600 ∧ beruecksichtigterAufwand 1000 400 false true = 600 ∧
    beruecksichtigterAufwand 1000 400 false false = 1000 ∧ beruecksichtigterAufwand 300 400 true false = 0 := by decide

theorem ersatz_rundung_abwaerts :
    ersatzBetrag 100001 .anlagenOderFussboden 1 = some 90000 := by decide

/-- Die Entscheidung über die Höhe des zulässigen Hauptmietzinses auf Antrag des Hauptmieters ist gegenüber
    dem Vermieter nur rechtswirksam, wenn das Unternehmen innerhalb eines Jahres ab Rechtskraft veräußert
    oder verpachtet wird (Abs 8 Satz 2). Das Jahr ist eine Bedingung der Bindung, keine Frist für eine Erklärung oder Klage. Ob es an
    einem freien Endtag bis zum nächsten Werktag reicht, ist nicht entschieden; diese Tage sind `offen`.
    @key p12a/abs8/satz2 -/
def entscheidungGegenVermieterWirksam (k : Fristkalender) (rechtskraft veraeusserungOderVerpachtung : Datum) : Wertung :=
  inFristVerschiebungOffen k (Datum.plusJahre rechtskraft 1) veraeusserungOderVerpachtung

/-- **Satz (Grenzfall):** Genau ein Jahr nach Rechtskraft (Montag, 1. März 2027) ist noch wirksam, einen Tag später nicht. Endet das
    Jahr am Sonntag, 9. Mai 2027, ist der Montag offen, der Dienstag zu spät. -/
theorem entscheidung_jahresfrist_grenzfall :
    entscheidungGegenVermieterWirksam (argKalender .offen) ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    entscheidungGegenVermieterWirksam (argKalender .offen) ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein ∧
    entscheidungGegenVermieterWirksam (argKalender .offen) ⟨2026, 5, 9⟩ ⟨2027, 5, 9⟩ = .ja ∧
    entscheidungGegenVermieterWirksam (argKalender .offen) ⟨2026, 5, 9⟩ ⟨2027, 5, 10⟩ = .offen ∧
    entscheidungGegenVermieterWirksam (argKalender .offen) ⟨2026, 5, 9⟩ ⟨2027, 5, 11⟩ = .nein := by decide +kernel

/-! ## § 13: Wohnungstausch -/

/-- Die Lage eines Antrags auf Ersetzung der Zustimmung zum Wohnungstausch (§ 13 Abs 1 MRG). -/
structure Wohnungstausch where
  /-- Tag des Abschlusses des Mietvertrags des Antragstellers. -/
  mietbeginn : Datum
  /-- Tag der Antragstellung. -/
  antragstag : Datum
  /-- Beide Wohnungen liegen im selben Gemeindegebiet. -/
  selbeGemeinde : Bool
  /-- Wichtige, besonders soziale, gesundheitliche oder berufliche Gründe (Wertung, Voreinstellung `offen`). -/
  wichtigeGruende : Wertung := .offen
  /-- Der Tausch dient zur angemessenen Befriedigung des beiderseitigen Wohnbedürfnisses (Wertung,
      Voreinstellung `offen`; OGH RS0069633: bei beiden Tauschpartnern). -/
  wohnbeduerfnisBeiderseits : Wertung := .offen
  /-- Dem Vermieter ist der Eintritt des Dritten nach Lage der Verhältnisse zumutbar (Wertung, Voreinstellung
      `offen`). -/
  eintrittZumutbar : Wertung := .offen
  /-- Im Zeitpunkt der Antragstellung ist gegen den Hauptmieter eine gerichtliche Kündigung oder Klage auf
      Räumung anhängig. -/
  kuendigungOderRaeumungsklageAnhaengig : Bool

/-- Der Hauptmieter hat die Wohnung vor mehr als fünf Jahren gemietet: genau fünf Jahre genügen nicht. -/
def mehrAlsFuenfJahre (w : Wohnungstausch) : Bool := Datum.lt (Datum.plusJahre w.mietbeginn 5) w.antragstag

/-- Ersetzt das Gericht die Zustimmung des Vermieters? Alle Voraussetzungen des Abs 1.
    @key p13/abs1 -/
def zustimmungErsetzt (w : Wohnungstausch) : Wertung :=
  alle [Wertung.ofBool (mehrAlsFuenfJahre w), Wertung.ofBool w.selbeGemeinde, w.wichtigeGruende,
        w.wohnbeduerfnisBeiderseits, w.eintrittZumutbar, Wertung.ofBool (!w.kuendigungOderRaeumungsklageAnhaengig)]

/-- **Satz (Grenzfall):** Fünf Jahre genau genügen nicht, fünf Jahre und ein Tag schon. -/
theorem fuenf_jahre_grenzfall (w : Wohnungstausch) (h : w.mietbeginn = ⟨2020, 3, 1⟩) (h2 : w.antragstag = ⟨2025, 3, 1⟩) :
    mehrAlsFuenfJahre w = false := by
  simp [mehrAlsFuenfJahre, h, h2]; decide +kernel

/-- **Satz (Grenzfall):** Einen Tag nach den fünf Jahren ist die Voraussetzung erfüllt. -/
theorem fuenf_jahre_und_ein_tag (w : Wohnungstausch) (h : w.mietbeginn = ⟨2020, 3, 1⟩) (h2 : w.antragstag = ⟨2025, 3, 2⟩) :
    mehrAlsFuenfJahre w = true := by
  simp [mehrAlsFuenfJahre, h, h2]; decide +kernel

/-- **Satz:** Eine anhängige Kündigung oder Räumungsklage schließt die Ersetzung aus, auch wenn die Wertungen
    offen sind. -/
theorem anhaengige_kuendigung_schliesst_aus (w : Wohnungstausch) (h : w.kuendigungOderRaeumungsklageAnhaengig = true) :
    zustimmungErsetzt w = .nein := by
  apply alle_nein_wenn_eine_nein
  simp [h, Wertung.ofBool]

/-- **Satz:** Fehlt das Wohnbedürfnis bei einem Tauschpartner (festgestellt `nein`), scheidet die Ersetzung
    aus. -/
theorem ohne_wohnbeduerfnis_keine_ersetzung (w : Wohnungstausch) (h : w.wohnbeduerfnisBeiderseits = .nein) :
    zustimmungErsetzt w = .nein := by
  apply alle_nein_wenn_eine_nein
  simp [h]

/-- Die Entscheidung verliert ihre Rechtswirksamkeit, wenn einer der drei Fälle des Abs 2 Satz 2 vorliegt.
    @key p13/abs2 -/
def entscheidungVerliertWirkung (mieterVorEintrittZurRaeumungVerurteilt dritterHatEinwilligungNichtUnverzueglichEingeholt
    antragDesDrittenRechtskraeftigAbgewiesen : Bool) : Bool :=
  mieterVorEintrittZurRaeumungVerurteilt || dritterHatEinwilligungNichtUnverzueglichEingeholt ||
    antragDesDrittenRechtskraeftigAbgewiesen

/-- Mietzinserhöhung nach dem Wohnungstausch (Abs 3 Satz 2): Ist der bisherige Hauptmietzins niedriger als der
    Betrag, der sich nach § 16 Abs 2 und der Ausstattungskategorie im Zeitpunkt des Tausches ergibt, darf der
    Vermieter ab dem auf den Eintritt folgenden Zinstermin eine Erhöhung auf diesen Betrag begehren.
    @key p13/abs3/satz2 -/
def hauptmietzinsNachTausch (bisher nachParagraph16Abs2 : Nat) : Nat := max bisher nachParagraph16Abs2

/-- **Satz:** Die Erhöhung geht nie unter den bisherigen Hauptmietzins und nie über den Betrag des § 16 Abs 2,
    wenn der bisherige darunter lag. -/
theorem tausch_erhoehung_begrenzt (b n : Nat) :
    b ≤ hauptmietzinsNachTausch b n ∧ (b ≤ n → hauptmietzinsNachTausch b n = n) := by
  unfold hauptmietzinsNachTausch; omega

/-- Aus Anlass des Wohnungstausches kann gegen den Vermieter kein Ersatz nach § 10 geltend gemacht werden
    (Abs 3 Satz 3).
    @key p13/abs3/satz3 -/
def ersatzNachParagraph10Moeglich (ausAnlassWohnungstausch : Bool) : Bool := !ausAnlassWohnungstausch

/-- Die Absätze 1 bis 3 gelten nicht für Wohnungen, die von einer gemeinnützigen Bauvereinigung oder Gemeinde
    für Flüchtlinge oder Heimatvertriebene errichtet und an solche vermietet wurden (Abs 4 Satz 1); für
    Wohnungen einer auf einen bestimmten Personenkreis beschränkten gemeinnützigen Bauvereinigung gelten sie
    mit der Einschränkung, dass der Tauschpartner diesem Personenkreis angehören muss (Satz 2). Ergebnis: ist
    der Tausch zulässig?
    @key p13/abs4 -/
def tauschNachAbs4Zulaessig (fluechtlingswohnung beschraenkterPersonenkreis tauschpartnerGehoertDazu : Bool) :
    Bool :=
  !fluechtlingswohnung && (!beschraenkterPersonenkreis || tauschpartnerGehoertDazu)

/-- **Satz:** Bei der beschränkten Bauvereinigung hängt der Tausch an der Zugehörigkeit des Tauschpartners;
    bei einer Flüchtlingswohnung gibt es ihn nicht. -/
theorem tausch_abs4_faelle :
    tauschNachAbs4Zulaessig false true true = true ∧ tauschNachAbs4Zulaessig false true false = false ∧
    tauschNachAbs4Zulaessig true false true = false ∧ tauschNachAbs4Zulaessig false false false = true := by decide

/-! ## § 15: Mietzins für Hauptmiete -/

/-- Die Bestandteile des Mietzinses (§ 15 Abs 1 MRG), alle in Cent je Monat. -/
structure Mietzins where
  /-- Z 1: Hauptmietzins. -/
  hauptmietzins : Nat
  /-- Z 2: Anteil an den Betriebskosten und den laufenden öffentlichen Abgaben. -/
  betriebskosten : Nat
  /-- Z 3: Anteil für allfällige besondere Aufwendungen. -/
  besondereAufwendungen : Nat
  /-- Z 4: angemessenes Entgelt für mitvermietete Einrichtungsgegenstände oder sonstige Leistungen. -/
  entgeltEinrichtung : Nat
  deriving DecidableEq, Repr

/-- Der Mietzins ohne Umsatzsteuer: Summe der vier Bestandteile.
    @key p15/abs1 -/
def Mietzins.netto (m : Mietzins) : Nat :=
  m.hauptmietzins + m.betriebskosten + m.besondereAufwendungen + m.entgeltEinrichtung

/-- Der Mietzins mit Umsatzsteuer (Abs 2 Satz 1): der Vermieter ist berechtigt, die Umsatzsteuer zu begehren,
    die vom Mietzins zu entrichten ist. Der Steuersatz ist ein Parameter (das MRG nennt ihn nicht); gerundet
    wird auf den Cent abwärts.
    @key p15/abs2/satz1 -/
def Mietzins.brutto (m : Mietzins) (steuersatzProzent : Nat) : Nat :=
  m.netto + m.netto * steuersatzProzent / 100

/-- Begehrt der Vermieter die Umsatzsteuer, muss er die Aufwendungen, die er dem Mieter auf- oder verrechnet,
    um die darauf entfallenden Vorsteuerbeträge entlasten (Satz 2): verrechenbar ist der Betrag ohne
    Vorsteuer, nie ein negativer.
    @key p15/abs2/satz2 -/
def verrechenbarerAufwand (aufwandBrutto vorsteuer : Nat) (umsatzsteuerBegehrt : Bool) : Nat :=
  if umsatzsteuerBegehrt then aufwandBrutto - vorsteuer else aufwandBrutto

/-- Zahlungstag nach Abs 3 Satz 1: der Fünfte jedes Kalendermonats im Vorhinein, sofern kein späterer
    Zahlungstermin vereinbart ist. Ein vereinbarter früherer Tag wird vom Wortlaut nicht erfasst: `none`.
    @key p15/abs3/satz1 -/
def zahlungstag (vereinbarterTag : Option Nat) : Option Nat :=
  match vereinbarterTag with
  | none => some 5
  | some t => if 5 ≤ t then some t else none

/-- Die Zahlung ist rechtzeitig, wenn sie spätestens am Zahlungstag erfolgt. -/
def zahlungRechtzeitig (faelligkeit zahlung : Datum) : Bool := Datum.le zahlung faelligkeit

/-- **Satz (Grenzfälle):** Ohne Vereinbarung am Fünften; ein späterer vereinbarter Tag gilt; ein früherer bleibt
    unbestimmt; am Fünften ist die Zahlung rechtzeitig, am Sechsten nicht. -/
theorem zahlungstag_grenzfaelle :
    zahlungstag none = some 5 ∧ zahlungstag (some 10) = some 10 ∧ zahlungstag (some 5) = some 5 ∧
    zahlungstag (some 3) = none ∧
    zahlungRechtzeitig ⟨2026, 3, 5⟩ ⟨2026, 3, 5⟩ = true ∧ zahlungRechtzeitig ⟨2026, 3, 5⟩ ⟨2026, 3, 6⟩ = false := by
  decide

/-- Aufgliederung eines Pauschalmietzinses (Abs 4 Satz 1 und 2): der Hauptmietzins ist der Pauschalbetrag
    abzüglich der Betriebskosten des Jahres der Vereinbarung (und der übrigen Bestandteile). Übersteigen
    die abzuziehenden Beträge den Pauschalbetrag, ergibt sich kein Hauptmietzins (`none`; nach Satz 3
    entscheidet dann das Gericht nach freier Überzeugung).
    @key p15/abs4/satz1-3 -/
def aufgegliederterHauptmietzins (pauschal betriebskosten besondereAufwendungen entgeltEinrichtung : Nat) :
    Option Nat :=
  if betriebskosten + besondereAufwendungen + entgeltEinrichtung ≤ pauschal then
    some (pauschal - (betriebskosten + besondereAufwendungen + entgeltEinrichtung))
  else none

/-- **Satz:** Die Aufgliederung stellt die Summe wieder her: Hauptmietzins plus Bestandteile ergibt den
    Pauschalbetrag. -/
theorem aufgliederung_summe (p b a e h : Nat) (hh : aufgegliederterHauptmietzins p b a e = some h) :
    h + b + a + e = p := by
  unfold aufgegliederterHauptmietzins at hh
  split at hh
  · cases hh; omega
  · cases hh

/-- **Satz (Grenzfälle):** Gleich hohe Bestandteile lassen den Hauptmietzins null, einen Cent mehr lässt ihn
    entfallen. -/
theorem aufgliederung_grenzfall :
    aufgegliederterHauptmietzins 1000 400 300 300 = some 0 ∧
    aufgegliederterHauptmietzins 1000 400 300 301 = none := by decide


theorem abschreibungsnenner_faelle :
    abschreibungsNenner .anlagenOderFussboden = some 10 ∧ abschreibungsNenner (.gefoerdert 15) = some 15 ∧
    abschreibungsNenner (.gefoerdert 0) = none ∧ abschreibungsNenner .sonstige = some 20 := by decide

theorem vollendete_jahre_obergrenze :
    vollendeteJahre ⟨2000, 1, 1⟩ ⟨2199, 1, 1⟩ = 199 ∧ vollendeteJahre ⟨2000, 1, 1⟩ ⟨2200, 1, 1⟩ = 199 ∧
    vollendeteJahre ⟨2000, 1, 1⟩ ⟨2010, 1, 1⟩ = 10 := by decide +kernel

theorem ersatz_ausgeschlossen_wahrheitstafel :
    ersatzAusgeschlossen true false false = true ∧ ersatzAusgeschlossen false true false = true ∧
    ersatzAusgeschlossen false false true = true ∧ ersatzAusgeschlossen false false false = false ∧
    ersatzAusgeschlossen true true true = true := by decide

theorem anzeigefrist_vierzehn_tage :
    anzeigefristEnde (.kuendigungDurchHauptmieter ⟨2026, 3, 1⟩) = ⟨2026, 3, 15⟩ ∧
    anzeigefristEnde (.einvernehmlich ⟨2026, 3, 1⟩) = ⟨2026, 3, 15⟩ := by decide +kernel

theorem geltend_machbar_ohne_namhaftmachung :
    gerichtlichGeltendMachbar (argKalender .offen) ⟨2026, 3, 1⟩ none false false = .nein ∧ gerichtlichGeltendMachbar (argKalender .offen) ⟨2026, 3, 1⟩ none true false = .ja := by
  decide +kernel

theorem wichtiger_grund_alternativen :
    wichtigerGrund { zurGaenze := false, untermietzinsUnverhaeltnismaessig := .nein, bewohnerNachAufnahme := 2,
                     wohnraeume := 3, friedensstoerungZuBesorgen := .ja, sonstigeWichtigeGruende := .nein } = .ja ∧
    wichtigerGrund { zurGaenze := false, untermietzinsUnverhaeltnismaessig := .nein, bewohnerNachAufnahme := 2,
                     wohnraeume := 3, friedensstoerungZuBesorgen := .nein, sonstigeWichtigeGruende := .ja } = .ja ∧
    wichtigerGrund { zurGaenze := false, untermietzinsUnverhaeltnismaessig := .nein, bewohnerNachAufnahme := 2,
                     wohnraeume := 3, friedensstoerungZuBesorgen := .nein, sonstigeWichtigeGruende := .nein } = .nein := by
  decide

theorem berufen_ohne_verbot_nein (a : Bool) (u : Untervermietung) : vermieterKannSichBerufen false a u = .nein := by
  simp [vermieterKannSichBerufen]

theorem erwerber_wahrheitstafel :
    erwerberTrittEin true true true = true ∧ erwerberTrittEin false true true = false ∧
    erwerberTrittEin true false true = false ∧ erwerberTrittEin true true false = false := by decide

theorem anhebung_46a_faelle : anhebungNachParagraph46a true = true ∧ anhebungNachParagraph46a false = false := by decide

theorem verliert_wirkung_wahrheitstafel :
    entscheidungVerliertWirkung true false false = true ∧ entscheidungVerliertWirkung false true false = true ∧
    entscheidungVerliertWirkung false false true = true ∧ entscheidungVerliertWirkung false false false = false := by
  decide

theorem ersatz_10_faelle :
    ersatzNachParagraph10Moeglich true = false ∧ ersatzNachParagraph10Moeglich false = true := by decide

theorem mietzins_summe_und_steuer :
    Mietzins.netto ⟨1000, 200, 30, 4⟩ = 1234 ∧ Mietzins.brutto ⟨1000, 200, 30, 4⟩ 10 = 1234 + 123 ∧
    Mietzins.brutto ⟨1000, 200, 30, 4⟩ 0 = 1234 := by decide

theorem verrechenbar_faelle :
    verrechenbarerAufwand 1200 200 true = 1000 ∧ verrechenbarerAufwand 1200 200 false = 1200 ∧
    verrechenbarerAufwand 100 200 true = 0 := by decide

theorem zahlungstag_faelle :
    zahlungstag none = some 5 ∧ zahlungstag (some 6) = some 6 ∧ zahlungstag (some 5) = some 5 ∧
    zahlungstag (some 4) = none := by decide

end AustrianLawLean.MRG.VeraenderungErsatz
