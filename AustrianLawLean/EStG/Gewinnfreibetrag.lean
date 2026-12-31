import AustrianLawLean.EStG.Gewinnermittlung
import AustrianLawLean.EStG.AbsetzungAbnutzung

/-!
# Gewinnfreibetrag, Investitionsfreibetrag und stille Reserven (§§ 10, 11, 12 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 10 (`NOR40279887`), § 11 (`NOR40254893`), § 12 (`NOR40225595`).

Das Modul rechnet die Staffel des Gewinnfreibetrags (§ 10), den Investitionsfreibetrag (§ 11) und die Übertragung stiller Reserven (§ 12). Ob ein Wirtschaftsgut dem Bereich Ökologisierung zuzuordnen ist, bleibt eine Wertung.

Zitate:
* **§ 10 EStG 1988:**
  * § 10 Abs 1 Satz 1: „Bei natürlichen Personen kann bei der Gewinnermittlung eines Betriebes ein Gewinnfreibetrag nach Maßgabe der folgenden Bestimmungen gewinnmindernd geltend gemacht werden:“
  * § 10 Abs 1 Z 1 Satz 1: „Bemessungsgrundlage für den Gewinnfreibetrag ist der Gewinn, ausgenommen“
  * § 10 Abs 1 Z 1 Strich 1: „Veräußerungsgewinne (§ 24),“
  * § 10 Abs 1 Z 1 Strich 2: „Einkünfte im Sinne des § 27 Abs. 2 Z 1 und 2, auf die ein besonderer Steuersatz gemäß § 27a Abs. 1 angewendet wird.“
  * § 10 Abs 1 Z 2: „Der Gewinnfreibetrag beträgt: – Für die ersten 33 000 Euro der Bemessungsgrundlage 15 %, – für die nächsten 145 000 Euro der Bemessungsgrundlage 13 %, – für die nächsten 175 000 Euro der Bemessungsgrundlage 7 %, – für die nächsten 230 000 Euro der Bemessungsgrundlage 4,5 %, insgesamt somit höchstens 46 400 Euro im Veranlagungsjahr.“
  * § 10 Abs 1 Z 3: „Bis zu einer Bemessungsgrundlage von 33 000 Euro, höchstens daher mit 4 950 Euro, steht der Gewinnfreibetrag dem Steuerpflichtigen für jedes Veranlagungsjahr einmal ohne Investitionserfordernis zu (Grundfreibetrag).“
  * § 10 Abs 1 Z 4: „Übersteigt die Bemessungsgrundlage 33 000 Euro, steht ein investitionsbedingter Gewinnfreibetrag insoweit zu, als er durch Anschaffungs- oder Herstellungskosten begünstigter Wirtschaftsgüter gemäß Abs. 3 gedeckt ist.“
  * § 10 Abs 1 Z 5 Satz 1: „Der investitionsbedingte Gewinnfreibetrag kann für das Wirtschaftsjahr der Anschaffung oder Herstellung begünstigter Wirtschaftsgüter (Abs. 3) geltend gemacht werden.“
  * § 10 Abs 1 Z 5 Satz 2: „Er ist mit den Anschaffungs- oder Herstellungskosten begrenzt.“
  * § 10 Abs 1 Z 5 Satz 3: „Die Absetzung für Abnutzung wird dadurch nicht berührt.“
  * § 10 Abs 1 Z 6 Satz 1: „Wird der Gewinn nach § 17 oder einer darauf gestützten Pauschalierungsverordnung ermittelt, steht nur der Grundfreibetrag nach Z 3 zu.“
  * § 10 Abs 1 Z 6 Satz 2: „Ein investitionsbedingter Gewinnfreibetrag kann nicht geltend gemacht werden.“
  * § 10 Abs 1 Z 7 Satz 1: „Erzielt der Steuerpflichtige Einkünfte aus mehreren Betrieben und übersteigt die Bemessungsgrundlage in Summe den Betrag von 33 000 Euro, ist wie folgt vorzugehen:“
  * § 10 Abs 1 Z 7 Strich 1: „Es ist auf Basis der Bemessungsgrundlage das höchstmögliche Ausmaß des dem Steuerpflichtigen insgesamt zustehenden Gewinnfreibetrages nach Z 2 zu ermitteln und ein Durchschnittssatz (Gewinnfreibetrag dividiert durch die Bemessungsgrundlage) zu bilden.“
  * § 10 Abs 1 Z 7 Strich 2: „Dieser Gewinnfreibetrag ist unter Anwendung des Durchschnittssatzes auf die einzelnen Betriebe aufzuteilen.“
  * § 10 Abs 1 Z 7 Strich 3: „Danach ist der Grundfreibetrag nach Wahl des Steuerpflichtigen zuzuordnen; wird von diesem Wahlrecht nicht Gebrauch gemacht, ist der Grundfreibetrag im Verhältnis der Gewinne zuzuordnen.“
  * § 10 Abs 1 Z 7 Schlussteil: „Betriebe, deren Gewinn pauschal ermittelt wird, können höchstens mit einem Gewinn von 33 000 Euro bei der Ermittlung der Bemessungsgrundlage berücksichtigt werden.“
  * § 10 Abs 2 Satz 1: „Bei Gesellschaften, bei denen die Gesellschafter als Mitunternehmer anzusehen sind, können nur die Gesellschafter den Gewinnfreibetrag im Sinne des Abs. 1 in Anspruch nehmen.“
  * § 10 Abs 2 Satz 2: „Sowohl der Grundfreibetrag als auch der investitionsbedingte Gewinnfreibetrag, höchstens jedoch 46 400 Euro (Abs. 1), sind bei den Mitunternehmern mit einem der Gewinnbeteiligung entsprechenden Teilbetrag anzusetzen.“
  * § 10 Abs 2 Satz 3: „Hält der Mitunternehmer die Beteiligung im Betriebsvermögen eines Betriebes, kann der Gewinnfreibetrag nur bei Ermittlung des Gewinnes dieses Betriebes berücksichtigt werden.“
  * § 10 Abs 3 Satz 1: „Begünstigte Wirtschaftsgüter im Sinne des Abs. 1 Z 4 sind:“
  * § 10 Abs 3 Z 1 Satz 1: „Nicht unter Abs. 4 fallende abnutzbare körperliche Wirtschaftsgüter des Anlagevermögens mit einer betriebsgewöhnlichen Nutzungsdauer von mindestens vier Jahren, die inländischen Betrieben oder inländischen Betriebsstätten zuzurechnen sind, wenn der Betrieb oder die Betriebsstätte der Erzielung von Einkünften im Sinne des § 2 Abs. 3 Z 1 bis 3 dient.“
  * § 10 Abs 3 Z 1 Satz 2: „Dabei gelten Wirtschaftsgüter, die auf Grund einer entgeltlichen Überlassung überwiegend außerhalb eines Mitgliedstaates der Europäischen Union oder eines Staates des Europäischen Wirtschaftsraumes eingesetzt werden, nicht einem inländischen Betrieb oder einer inländischen Betriebsstätte als zugerechnet.“
  * § 10 Abs 3 Z 2: „für Wirtschaftsjahre, die nach dem 31. Dezember 2029 beginnen: Wertpapiere gemäß § 14 Abs. 7 Z 4, die dem Anlagevermögen eines inländischen Betriebes oder einer inländischen Betriebsstätte ab dem Anschaffungszeitpunkt mindestens vier Jahre gewidmet werden, vorbehaltlich Abs. 5 Z 2 und 3.“
  * § 10 Abs 4 Satz 1: „Für folgende Wirtschaftsgüter kann ein investitionsbedingter Gewinnfreibetrag nicht gewinnmindernd geltend gemacht werden:“
  * § 10 Abs 4 Strich 1: „Personen- und Kombinationskraftfahrzeuge, ausgenommen Fahrschulkraftfahrzeuge sowie Kraftfahrzeuge, die zu mindestens 80 % der gewerblichen Personenbeförderung dienen.“
  * § 10 Abs 4 Strich 2: „Luftfahrzeuge.“
  * § 10 Abs 4 Strich 3: „Geringwertige Wirtschaftgüter, die gemäß § 13 abgesetzt werden.“
  * § 10 Abs 4 Strich 4: „Gebrauchte Wirtschaftsgüter.“
  * § 10 Abs 4 Strich 5: „Wirtschaftsgüter, die von einem Unternehmen erworben werden, das unter beherrschendem Einfluss des Steuerpflichtigen steht.“
  * § 10 Abs 4 Strich 6: „Wirtschaftsgüter, für die eine Forschungsprämie gemäß § 108c in Anspruch genommen wird.“
  * § 10 Abs 5 Satz 1: „Scheiden Wirtschaftsgüter, für die der investitionsbedingte Gewinnfreibetrag geltend gemacht worden ist, vor Ablauf der Frist von vier Jahren aus dem Betriebsvermögen aus oder werden sie ins Ausland - ausgenommen im Falle der entgeltlichen Überlassung in einen Mitgliedstaat der Europäischen Union oder in einen Staat des Europäischen Wirtschaftsraumes - verbracht, gilt Folgendes:“
  * § 10 Abs 5 Z 1 Satz 1: „Der investitionsbedingte Gewinnfreibetrag ist insoweit gewinnerhöhend anzusetzen.“
  * § 10 Abs 5 Z 1 Satz 2: „Der gewinnerhöhende Ansatz hat im Jahr des Ausscheidens oder des Verbringens zu erfolgen.“
  * § 10 Abs 5 Z 2 Satz 1: „Im Fall des Ausscheidens von Wohnbauanleihen unterbleibt insoweit der gewinnerhöhende Ansatz, als im Jahr des Ausscheidens begünstigte Wirtschaftsgüter im Sinne des Abs. 3 Z 1, die die Voraussetzungen für den Freibetrag erfüllen, angeschafft oder hergestellt werden (Ersatzbeschaffung).“
  * § 10 Abs 5 Z 2 Satz 2: „Auf den Fristenlauf des angeschafften oder hergestellten Wirtschaftsgutes wird die Behaltedauer der ausgeschiedenen Wohnbauanleihe angerechnet.“
  * § 10 Abs 5 Z 2 Satz 3: „Die Frist kann jedoch nicht vor jenem Zeitpunkt enden, zu dem die Frist für die ausgeschiedene Wohnbauanleihe geendet hätte.“
  * § 10 Abs 5 Z 2 Satz 4: „Soweit Wirtschaftsgüter der Ersatzbeschaffung dienen, kann ein Freibetrag nicht in Anspruch genommen werden.“
  * § 10 Abs 5 Z 2 Satz 5: „Wirtschaftsgüter, die der Ersatzbeschaffung dienen, sind als solche im Verzeichnis gemäß Abs. 7 Z 2 auszuweisen.“
  * § 10 Abs 5 Z 3 Satz 1: „Werden Wohnbauanleihen, für die ein investitionsbedingter Gewinnfreibetrag in Anspruch genommen wurde, vorzeitig getilgt, können zur Vermeidung einer Nachversteuerung anstelle begünstigter körperlicher Wirtschaftsgüter innerhalb von zwei Monaten nach der vorzeitigen Tilgung auch Wohnbauanleihen angeschafft werden (Wohnbauanleihenersatzbeschaffung).“
  * § 10 Abs 5 Z 3 Satz 2: „In den ersatzbeschafften Wohnbauanleihen setzt sich der Lauf der Frist gemäß Abs. 3 hinsichtlich der vorzeitig getilgten Wohnbauanleihen unverändert fort.“
  * § 10 Abs 5 Z 3 Satz 3: „Soweit Wohnbauanleihen der Ersatzbeschaffung dienen, kann ein investitionsbedingter Gewinnfreibetrag nicht in Anspruch genommen werden.“
  * § 10 Abs 5 Z 3 Satz 4: „Wohnbauanleihen, die der Ersatzbeschaffung dienen, sind im Verzeichnis gemäß Abs. 7 Z 2 als solche auszuweisen.“
  * § 10 Abs 5 Schlussteil: „Im Falle des Ausscheidens eines Wirtschaftsgutes infolge höherer Gewalt oder behördlichen Eingriffs unterbleibt der gewinnerhöhende Ansatz.“
  * § 10 Abs 6: „Im Falle der Übertragung eines Betriebes ist der gewinnerhöhende Ansatz (Abs. 5) beim Rechtsnachfolger dann vorzunehmen, wenn die Wirtschaftsgüter, für die der investitionsbedingte Gewinnfreibetrag geltend gemacht worden ist, vor Ablauf der Frist ausscheiden oder in das Ausland (Abs. 5) verbracht werden.“
  * § 10 Abs 7 Satz 1: „Abnutzbare Wirtschaftsgüter und Wertpapiere, die der Deckung eines investitionsbedingten Gewinnfreibetrages dienen, sind im Anlageverzeichnis (der Anlagekartei) oder einem gesonderten Verzeichnis auszuweisen.“
  * § 10 Abs 7 Satz 2: „Dort ist für jeden Betrieb auszuweisen, in welchem Umfang die Anschaffungs- oder Herstellungskosten zur Deckung des investitionsbedingten Gewinnfreibetrages beitragen.“
  * § 10 Abs 7 Satz 3: „Die Verzeichnisse sind der Abgabenbehörde auf Verlangen vorzulegen.“
* **§ 11 EStG 1988:**
  * § 11 Abs 1 Satz 1: „Bei der Anschaffung oder Herstellung von Wirtschaftsgütern des abnutzbaren Anlagevermögens kann ein Investitionsfreibetrag als Betriebsausgabe geltend gemacht werden:“
  * § 11 Abs 1 Z 1 Satz 1: „Der Investitionsfreibetrag beträgt 10% der Anschaffungs- oder Herstellungskosten.“
  * § 11 Abs 1 Z 1 Satz 2: „Für Wirtschaftsgüter, deren Anschaffung oder Herstellung dem Bereich Ökologisierung zuzuordnen ist, erhöht sich der Investitionsfreibetrag um 5% der Anschaffungs- oder Herstellungskosten.“
  * § 11 Abs 1 Z 1 Satz 3: „Der Bundesminister für Finanzen wird im Einvernehmen mit der Bundesministerin für Klimaschutz, Umwelt, Energie, Mobilität, Innovation und Technologie ermächtigt, die dem Bereich Ökologisierung zuzuordnenden Investitionen im Wege einer Verordnung näher festzulegen.“
  * § 11 Abs 1 Z 1 Satz 4: „Die Verordnung kann vorsehen, dass sich das Finanzamt für die Beurteilung, ob Investitionen dem Bereich Ökologisierung zuzuordnen sind, einer geeigneten Einrichtung bedienen kann.“
  * § 11 Abs 1 Z 2: „Der Investitionsfreibetrag kann insgesamt höchstens von Anschaffungs- oder Herstellungskosten in Höhe von 1 000 000 Euro im Wirtschaftsjahr geltend gemacht werden; umfasst das Wirtschaftsjahr nicht zwölf Monate, ist für jeden Monat ein Zwölftel des Höchstbetrages anzusetzen.“
  * § 11 Abs 1 Z 3: „Die Absetzung für Abnutzung (§§ 7 und 8) wird durch den Investitionsfreibetrag nicht berührt.“
  * § 11 Abs 1 Z 4: „Wird der Gewinn nach § 17 oder einer darauf gestützten Pauschalierungsverordnung ermittelt, steht der Investitionsfreibetrag nicht zu.“
  * § 11 Abs 2 Satz 1: „Der Investitionsfreibetrag kann nur für Wirtschaftsgüter geltend gemacht werden, die“
  * § 11 Abs 2 Strich 1: „eine betriebsgewöhnliche Nutzungsdauer von mindestens vier Jahren haben und“
  * § 11 Abs 2 Strich 2 Satz 1: „inländischen Betrieben oder inländischen Betriebsstätten zuzurechnen sind, wenn der Betrieb oder die Betriebsstätte der Erzielung von Einkünften im Sinne des § 2 Abs. 3 Z 1 bis 3 dient.“
  * § 11 Abs 2 Strich 2 Satz 2: „Dabei gelten Wirtschaftsgüter, die aufgrund einer entgeltlichen Überlassung überwiegend außerhalb eines Mitgliedstaates der Europäischen Union oder eines Staates des Europäischen Wirtschaftsraumes eingesetzt werden, als nicht einem inländischen Betrieb oder einer inländischen Betriebsstätte zugerechnet.“
  * § 11 Abs 3 Satz 1: „Für folgende Wirtschaftsgüter kann der Investitionsfreibetrag nicht geltend gemacht werden:“
  * § 11 Abs 3 Z 1: „Wirtschaftsgüter, die zur Deckung eines investitionsbedingten Gewinnfreibetrages herangezogen werden,“
  * § 11 Abs 3 Z 2: „Wirtschaftsgüter, für die in § 8 ausdrücklich eine Sonderform der Absetzung für Abnutzung vorgesehen ist, ausgenommen Kraftfahrzeuge mit einem […] -Emissionswert von 0 Gramm pro Kilometer, Wärmepumpen, Biomassekessel, Fernwärme- bzw. Kältetauscher, Fernwärmeübergabestationen und Mikronetze zur Wärme- und Kältebereitstellung in Zusammenhang mit Gebäuden,“
  * § 11 Abs 3 Z 3: „geringwertige Wirtschaftsgüter, die gemäß § 13 abgesetzt werden,“
  * § 11 Abs 3 Z 4: „unkörperliche Wirtschaftsgüter, die nicht den Bereichen Digitalisierung, Ökologisierung oder Gesundheit/Life-Science zuzuordnen sind; ausgenommen vom Investitionsfreibetrag bleiben jedoch stets jene unkörperlichen Wirtschaftsgüter, die zur entgeltlichen Überlassung bestimmt sind oder von einem konzernzugehörigen Unternehmen bzw. von einem einen beherrschenden Einfluss ausübenden Gesellschafter erworben werden,“
  * § 11 Abs 3 Z 5: „gebrauchte Wirtschaftsgüter,“
  * § 11 Abs 3 Z 6 Satz 1: „Anlagen, die der Förderung, dem Transport oder der Speicherung fossiler Energieträger dienen, sowie Anlagen, die fossile Energieträger direkt nutzen.“
  * § 11 Abs 3 Z 6 Satz 2: „Der Bundesminister für Finanzen wird im Einvernehmen mit der Bundesministerin für Klimaschutz, Umwelt, Energie, Mobilität, Innovation und Technologie ermächtigt, die für diese Beurteilung maßgebenden Kriterien in einer Verordnung näher festzulegen.“
  * § 11 Abs 4 Satz 1: „Der Investitionsfreibetrag kann nur im Jahr der Anschaffung oder Herstellung geltend gemacht werden.“
  * § 11 Abs 4 Satz 2: „Erstreckt sich die Anschaffung oder Herstellung von Anlagegütern über mehr als ein Wirtschaftsjahr, kann der Investitionsfreibetrag bereits von aktivierten Teilbeträgen der Anschaffungs- oder Herstellungskosten, die auf das einzelne Wirtschaftsjahr entfallen, geltend gemacht werden.“
  * § 11 Abs 5 Satz 1: „Scheiden Wirtschaftsgüter, für die der Investitionsfreibetrag geltend gemacht worden ist, vor Ablauf der Frist von vier Jahren aus dem Betriebsvermögen aus oder werden sie ins Ausland – ausgenommen im Falle der entgeltlichen Überlassung in einen Mitgliedstaat der Europäischen Union oder in einen Staat des Europäischen Wirtschaftsraumes – verbracht, gilt Folgendes:“
  * § 11 Abs 5 Z 1: „Der Investitionsfreibetrag ist im Jahr des Ausscheidens oder des Verbringens insoweit gewinnerhöhend anzusetzen.“
  * § 11 Abs 5 Z 2: „Im Falle der Übertragung eines Betriebes ist der gewinnerhöhende Ansatz beim Rechtsnachfolger vorzunehmen.“
  * § 11 Abs 5 Z 3: „Im Falle des Ausscheidens infolge höherer Gewalt oder behördlichen Eingriffs unterbleibt der gewinnerhöhende Ansatz.“
  * § 11 Abs 6 Satz 1: „Der Investitionsfreibetrag ist im Anlageverzeichnis bzw. in der Anlagekartei bei den jeweiligen Wirtschaftsgütern auszuweisen.“
  * § 11 Abs 6 Satz 2: „Die Verzeichnisse sind der Abgabenbehörde auf Verlangen vorzulegen.“
* **§ 12 EStG 1988:**
  * § 12 Abs 1 Satz 1: „Natürliche Personen können stille Reserven (Abs. 2), die bei der Veräußerung von Anlagevermögen aufgedeckt werden, von den Anschaffungs- oder Herstellungskosten oder den Teilbeträgen der Anschaffungs- oder Herstellungskosten des im Wirtschaftsjahr der Veräußerung angeschafften oder hergestellten Anlagevermögens absetzen.“
  * § 12 Abs 1 Satz 2: „Die Absetzung kann unabhängig von der Behandlung im unternehmensrechtlichen Jahresabschluss erfolgen und ist im Anlageverzeichnis auszuweisen.“
  * § 12 Abs 2: „Stille Reserven sind die Unterschiedsbeträge zwischen den Veräußerungserlösen und den Buchwerten der veräußerten Wirtschaftsgüter.“
  * § 12 Abs 3 Satz 1: „Eine Übertragung ist nur zulässig, wenn“
  * § 12 Abs 3 Z 1: „das veräußerte Wirtschaftsgut im Zeitpunkt der Veräußerung mindestens sieben Jahre zum Anlagevermögen dieses Betriebes gehört hat und“
  * § 12 Abs 3 Z 2 Satz 1: „das Wirtschaftsgut, auf das stille Reserven übertragen werden sollen, in einer inländischen Betriebsstätte verwendet wird.“
  * § 12 Abs 3 Z 2 Satz 2: „Dabei gelten Wirtschaftsgüter, die auf Grund einer entgeltlichen Überlassung überwiegend im Ausland eingesetzt werden, nicht als in einer inländischen Betriebsstätte verwendet.“
  * § 12 Abs 3 Schlussteil: „Die in Z 1 genannte Frist beträgt 15 Jahre für Grundstücke, auf die stille Reserven übertragen worden sind, und für Gebäude, die nach § 8 Abs. 2 beschleunigt abgeschrieben worden sind.“
  * § 12 Abs 4 Satz 1: „Eine Übertragung stiller Reserven ist zulässig auf die Anschaffungs- oder Herstellungskosten (Teilbeträge der Anschaffungs- oder Herstellungskosten) von“
  * § 12 Abs 4 Z 1: „Grund und Boden, wenn auch die stillen Reserven aus der Veräußerung von Grund und Boden stammt,“
  * § 12 Abs 4 Z 2: „Gebäuden, wenn die stillen Reserven aus der Veräußerung von Gebäuden oder Grund und Boden stammen,“
  * § 12 Abs 4 Z 3: „Sonstigen körperlichen Wirtschaftsgütern, wenn auch die stillen Reserven aus der Veräußerung von sonstigen körperlichen Wirtschaftsgütern stammen,“
  * § 12 Abs 4 Z 4: „Unkörperlichen Wirtschaftsgütern, wenn auch die stillen Reserven aus der Veräußerung von unkörperlichen Wirtschaftsgütern stammen.“
  * § 12 Abs 4 Schlussteil: „Nicht zulässig ist die Übertragung stiller Reserven auf die Anschaffungskosten von (Teil-)Betrieben, von Beteiligungen an Personengesellschaften und von Finanzanlagen sowie die Übertragung stiller Reserven, die aus der Veräußerung von (Teil-)Betrieben oder von Beteiligungen an Personengesellschaften stammen.“
  * § 12 Abs 5 Satz 1: „Die Abs. 1 bis 4 gelten auch, wenn Anlagevermögen infolge höherer Gewalt, durch behördlichen Eingriff oder zur Vermeidung eines solchen nachweisbar unmittelbar drohenden Eingriffes aus dem Betriebsvermögen ausscheidet.“
  * § 12 Abs 5 Satz 2: „Die Fristen des Abs. 3 gelten jedoch nicht.“
  * § 12 Abs 6: „Als Anschaffungs- oder Herstellungskosten gelten sodann die um die übertragenen stillen Reserven gekürzten Beträge.“
  * § 12 Abs 7: „70 % der Einkünfte aus Waldnutzungen infolge höherer Gewalt (insbesondere Eis-, Schnee-, Windbruch, Insektenfraß, Hochwasser oder Brand) können gemäß Abs. 1 bis 6 verwendet oder nach Abs. 8 einer Übertragungsrücklage (einem steuerfreien Betrag) zugeführt werden.“
  * § 12 Abs 8 Satz 1: „Stille Reserven können im Jahr der Aufdeckung einer steuerfreien Rücklage (Übertragungsrücklage) zugeführt werden, soweit eine Übertragung im selben Wirtschaftsjahr nicht erfolgt.“
  * § 12 Abs 8 Satz 2: „Dies kann unabhängig von der Behandlung im unternehmensrechtlichen Jahresabschluss erfolgen.“
  * § 12 Abs 8 Satz 3: „Diese Rücklage ist entsprechend zu bezeichnen und für steuerliche Zwecke in Evidenz zu halten.“
  * § 12 Abs 8 Satz 4: „Bei Gewinnermittlung nach § 4 Abs. 3 kann ein Betrag in dieser Höhe steuerfrei belassen werden.“
  * § 12 Abs 8 Satz 5: „Dieser Betrag ist in einem Verzeichnis auszuweisen, aus dem seine Verwendung ersichtlich ist.“
  * § 12 Abs 9 Satz 1: „Die Rücklage (der steuerfreie Betrag) kann“
  * § 12 Abs 9 Strich 1: „im Falle des Abs. 5 und des Abs. 7 innerhalb von 24 Monaten ab dem Ausscheiden des Wirtschaftsgutes,“
  * § 12 Abs 9 Strich 2: „sonst innerhalb von zwölf Monaten ab dem Ausscheiden des Wirtschaftsgutes“
  * § 12 Abs 9 Schlussteil Satz 1: „nach den vorstehenden Bestimmungen auf die Anschaffungs- oder Herstellungskosten (Teilbeträge) von Anlagevermögen übertragen werden.“
  * § 12 Abs 9 Schlussteil Satz 2: „Die Frist verlängert sich auf 24 Monate, wenn Rücklagen (steuerfreie Beträge) auf Herstellungskosten (Teilbeträge) von Gebäuden übertragen werden sollen und mit der tatsächlichen Bauausführung innerhalb der Frist von zwölf Monaten begonnen worden ist.“
  * § 12 Abs 9 Schlussteil Satz 3: „Auf welche Wirtschaftsgüter die Rücklagen (die steuerfreien Beträge) übertragen werden können, richtet sich nach den Abs. 3 und 4.“
  * § 12 Abs 10 Satz 1: „Die Rücklagen (steuerfreien Beträge) sind im betreffenden Wirtschaftsjahr gewinnerhöhend aufzulösen, wenn sie“
  * § 12 Abs 10 Strich 1: „nicht bis zum Ablauf der Verwendungsfrist (Abs. 9) übertragen worden sind,“
  * § 12 Abs 10 Strich 2: „nach einer Umgründung nach dem Umgründungssteuergesetz ganz oder teilweise einer Körperschaft zuzurechnen wären.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt im Rechtsinformationssystem (Justiz) am 15. Dezember 2026, jeweils die ersten zehn Treffer. VwGH und VfGH: nicht abgefragt. Zu §§ 10, 11, 12: Ein Ergebnis von null Treffern heißt nur: Unter dieser Norm ist im RIS (Justiz) nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist damit nicht geprüft.

## Spannungen

Keine belegten Spannungen. Wortlautfragen stehen unter den Befunden.

## Befunde

* **Staffel (`staffel_hoechstbetrag`, `staffel_stufengrenzen`):** Der Höchstbetrag von 46 400 Euro wird bei 583 000 Euro erreicht; die Stufengrenzen sind beidseitig geprüft.
* **Grundfreibetrag (`grundfreibetrag_ist_erste_stufe`):** Er ist die erste Stufe der Staffel und stimmt mit der Rechnung des Moduls zur Gewinnermittlung überein.
* **Halbes Wirtschaftsjahr (`halbes_wirtschaftsjahr`):** Die Bemessungsgrenze des Investitionsfreibetrags wird je Monat mit einem Zwölftel angesetzt.
* **Unabhängigkeit vom Jahresabschluss (`kosten_unabhaengig_vom_jahresabschluss`).**
* **Angebrochene Monate im Rumpfwirtschaftsjahr (Offenes Recht Befund 20):** § 11 Abs 1 Z 2 sagt „für jeden Monat ein Zwölftel“, ohne zu sagen, ob ein angebrochener Monat zählt (`ifbMonate`, `ifb_monate_lesarten_weichen_ab_gdw`). Die Verwaltung zählt angefangene Monate: **EStR 2000 Rz 3809** (Register-Id `bmf-findok/estr-2000/rz-3809`): „Umfasst das Wirtschaftsjahr nicht zwölf Monate, ist für jeden angefangenen Monat ein Zwölftel des Höchstbetrages anzusetzen (§ 11 Abs. 1 Z 2 EStG 1988)“. Für Gerichte bindend ist das nicht. VwGH: Rechtssätze zu § 11 mit dem Suchwort Monat, keine Treffer (28. Dezember 2026). Die Monatszahl ist Eingabe von `investitionsfreibetragCent`.

**Annahmen:** Beträge in Cent; abgerundet, wo das Gesetz zur Rundung schweigt. Das Wahlrecht der Zuordnung auf mehrere Betriebe ist nicht modelliert; gerechnet wird im Verhältnis der Gewinne. Umgründung (Abs 10 Strich 2) ist eine Wertung; offen bleibt offen. Wohnbauanleihen (Abs 5 Z 2 und 3): „insoweit“ als Betragsgrenze gelesen; der Fristenlauf der Ersatzgüter ist nicht modelliert. Der Investitionsfreibetrag ist auf Cent abgerundet (Beispiel 105 Cent). Rundung: Der Wortlaut sagt zur Rundung nichts; durchgehend wird abgerundet (ganzzahlige Division, Cent). Grenzfallsätze unterscheiden Ab- von Aufrundung.

## Mutationstest

Ein Mutant überlebt (letzter Lauf nach den Korrekturen): `let g4 := g3 + 23000001` in `staffelfreibetragCent` (Zeile der Definition von `g4`). Er ist äquivalent: Ein Cent mehr an der obersten Stufengrenze ändert die abgerundeten 4,5 Prozent der obersten Stufe nicht (23 000 001 mal 45 durch 1 000 ergibt wie bei 23 000 000 genau 1 035 000). `grundfreibetragCent` hat keinen gültigen Mutanten (reine Durchreichung an `AustrianLawLean.EStG.Gewinnermittlung.grundfreibetragCent`).

## Nicht modelliert

* @nicht-modelliert p10/abs1/z5/satz3: Die Absetzung für Abnutzung wird durch den Freibetrag nicht berührt: Die Absetzung wird unabhängig vom Freibetrag nach `AustrianLawLean.EStG.AbsetzungAbnutzung.linearJahrCent` gerechnet; der Satz hat keinen eigenen Rechenschritt.
* @nicht-modelliert p10/abs1/z7/strich3: Zuordnung des Grundfreibetrags auf mehrere Betriebe nach Wahl des Steuerpflichtigen, sonst im Verhältnis der Gewinne: Wahlrecht, dessen Ausübung nicht Eingabe ist; die Verhältnisrechnung steht in `AustrianLawLean.EStG.Gewinnfreibetrag.anteilBetriebCent`.
* @nicht-modelliert p10/abs2/satz3: Hält der Mitunternehmer die Beteiligung im Betriebsvermögen eines Betriebes, kann der Freibetrag nur bei diesem Betrieb berücksichtigt werden: Zuordnungsregel ohne Rechenschritt.
* @nicht-modelliert p10/abs5/z2: Fristenlauf der ersatzbeschafften Wirtschaftsgüter: Die Behaltedauer der ausgeschiedenen Wohnbauanleihe wird angerechnet (Satz 2), die Frist endet nicht vor dem Ende der Frist der ausgeschiedenen Anleihe (Satz 3); Ausweis im Verzeichnis (Satz 5). Satz 2 und 3 verschieben nur den Fristbeginn der Ersatzgüter, deren Anschaffungstage das Modell nicht führt; Satz 5 ist Aufzeichnungspflicht. Der Betrag der Ersatzbeschaffung (Satz 1, 4) ist in `gewinnerhoehungWohnbauanleiheCent` und `kostenFuerNeuenFreibetragCent` gerechnet.
* @nicht-modelliert p10/abs5/z3: Fristenlauf in den ersatzbeschafften Wohnbauanleihen (Satz 2) setzt sich unverändert fort und Ausweis im Verzeichnis (Satz 4): Fortsetzung der Frist ohne neuen Zahlenwert, Aufzeichnungspflicht. Die Frist von zwei Monaten (Satz 1) ist in `wohnbauanleiheErsatzRechtzeitig` gerechnet.
* @nicht-modelliert p10/abs7: Ausweis der Wirtschaftsgüter und Wertpapiere im Anlageverzeichnis, Pflichtangaben je Betrieb und Vorlage auf Verlangen: Aufzeichnungspflicht ohne Rechenfolge.
* @nicht-modelliert p11/abs1/z1/satz3: Verordnungsermächtigung ohne Rechenregel im Gesetz; die Verordnung ist nicht Teil dieses Moduls.
* @nicht-modelliert p11/abs1/z1/satz4: Verordnung kann die Beurteilung der Ökologisierung durch eine geeignete Einrichtung vorsehen: Verfahrensregel der Verordnung.
* @nicht-modelliert p11/abs1/z3: Die Absetzung für Abnutzung (§§ 7 und 8) wird durch den Investitionsfreibetrag nicht berührt: Die Absetzung wird unabhängig gerechnet (`AustrianLawLean.EStG.AbsetzungAbnutzung.linearJahrCent`); der Satz hat keinen eigenen Rechenschritt.
* @nicht-modelliert p11/abs3/z6/satz2: Verordnungsermächtigung ohne Rechenregel im Gesetz; die Verordnung ist nicht Teil dieses Moduls.
* @nicht-modelliert p11/abs6: Ausweis des Freibetrags im Anlageverzeichnis und Vorlage auf Verlangen: Aufzeichnungspflicht ohne Rechenfolge.
* @nicht-modelliert p12/abs8/satz2: Die Übertragungsrücklage kann unabhängig von der Behandlung im unternehmensrechtlichen Jahresabschluss gebildet werden: Das Verhältnis zum Handelsrecht hat keine Rechenfolge; die Höhe der Rücklage steht in `AustrianLawLean.EStG.Gewinnfreibetrag.uebertragungsruecklageCent`.
* @nicht-modelliert p12/abs8/satz3: Bezeichnung und Evidenz der Rücklage für steuerliche Zwecke: Aufzeichnungspflicht.
* @nicht-modelliert p12/abs8/satz4: Bei Gewinnermittlung nach § 4 Abs 3 kann ein Betrag in dieser Höhe steuerfrei belassen werden: Der Betrag ist die Rücklagenhöhe (`AustrianLawLean.EStG.Gewinnfreibetrag.uebertragungsruecklageCent`); der Satz hat keine eigene Rechenregel.
* @nicht-modelliert p12/abs8/satz5: Ausweis des steuerfreien Betrags in einem Verzeichnis, aus dem die Verwendung ersichtlich ist: Aufzeichnungspflicht.
* @nicht-modelliert p12/abs9/s1/satz3: Verweis auf die Abs 3 und 4 für die Wirtschaftsgüter, auf die die Rücklage übertragen werden kann: Die Zuordnung steht in `AustrianLawLean.EStG.Gewinnfreibetrag.uebertragungZulaessigNachArt`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 11, 12 EStG 1988 (Gewinnfreibetrag, Investitionsfreibetrag, stille Reserven) | `staffel_hoechstbetrag`, `staffel_hoechstens`, `staffel_monoton`

namespace AustrianLawLean.EStG.Gewinnfreibetrag

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.EStG.AbsetzungAbnutzung

/-- Die Frist von vier Jahren (in Monaten), innerhalb deren das Ausscheiden eines Wirtschaftsguts den Freibetrag
    gewinnerhöhend rückgängig macht (§ 10 Abs 5, § 11 Abs 5). -/
def behaltefristMonate : Nat := 48

/-! ## Gewinnfreibetrag: Bemessungsgrundlage und Staffel (§ 10 Abs 1 Z 1 bis 3) -/

/-- Bemessungsgrundlage des Gewinnfreibetrags in Cent: der Gewinn, ausgenommen Veräußerungsgewinne (§ 24) und Einkünfte
    im Sinne des § 27 Abs 2 Z 1 und 2, auf die ein besonderer Steuersatz nach § 27a Abs 1 angewendet wird. Eine
    negative Bemessungsgrundlage ergibt keinen Freibetrag (null).
    @key p10/abs1/satz1
    @key p10/abs1/z1/satz1
    @key p10/abs1/z1/strich1
    @key p10/abs1/z1/strich2 -/
def bemessungsgrundlageCent (gewinnCent veraeusserungsgewinneCent einkuenfteBesondererSteuersatzCent : Int) : Nat :=
  (gewinnCent - veraeusserungsgewinneCent - einkuenfteBesondererSteuersatzCent).toNat

/-- Der auf eine Stufe der Bemessungsgrundlage entfallende Freibetrag: der Teil der Bemessungsgrundlage zwischen `von` und
    `bis` (Cent) zum Satz `promille` (abgerundet). -/
def stufeCent (bemessungsgrundlageCent von bis promille : Nat) : Nat :=
  (min bemessungsgrundlageCent bis - min bemessungsgrundlageCent von) * promille / 1000

/-- Der Gewinnfreibetrag nach der Staffel (Cent): 15 Prozent für die ersten 33 000 Euro, 13 Prozent für die nächsten
    145 000 Euro, 7 Prozent für die nächsten 175 000 Euro und 4,5 Prozent für die nächsten 230 000 Euro.
    @key p10/abs1/z2 -/
def staffelfreibetragCent (bemessungsgrundlageCent : Nat) : Nat :=
  let g1 := 3300000
  let g2 := g1 + 14500000
  let g3 := g2 + 17500000
  let g4 := g3 + 23000000
  stufeCent bemessungsgrundlageCent 0 g1 150 + stufeCent bemessungsgrundlageCent g1 g2 130 +
    stufeCent bemessungsgrundlageCent g2 g3 70 + stufeCent bemessungsgrundlageCent g3 g4 45

/-- Die Staffel ergibt höchstens 46 400 Euro; dieser Betrag wird bei 58 300 000 Cent (583 000 Euro) erreicht und bleibt
    darüber gleich („insgesamt somit höchstens 46 400 Euro“). -/
theorem staffel_hoechstbetrag :
    staffelfreibetragCent 58300000 = 4640000 ∧ staffelfreibetragCent 58300001 = 4640000 ∧ staffelfreibetragCent 999999999 = 4640000 := by
  decide

/-- Der Freibetrag ist nach der Staffel nie größer als 46 400 Euro. -/
theorem staffel_hoechstens (b : Nat) : staffelfreibetragCent b ≤ 4640000 := by
  unfold staffelfreibetragCent stufeCent; dsimp only; omega

/-- Mehr Bemessungsgrundlage ergibt nie weniger Freibetrag. -/
theorem staffel_monoton {b b' : Nat} (h : b ≤ b') : staffelfreibetragCent b ≤ staffelfreibetragCent b' := by
  unfold staffelfreibetragCent stufeCent; dsimp only; omega

/-- Stufengrenzen: Genau bei 33 000 Euro sind es 4 950 Euro, bei 178 000 Euro 23 800 Euro (4 950 + 18 850), bei 353 000 Euro
    36 050 Euro (23 800 + 12 250). -/
theorem staffel_stufengrenzen :
    staffelfreibetragCent 3300000 = 495000 ∧ staffelfreibetragCent 17800000 = 2380000 ∧
      staffelfreibetragCent 35300000 = 3605000 := by decide

/-- Bis zu einer Bemessungsgrundlage von 33 000 Euro, höchstens daher mit 4 950 Euro, steht der Freibetrag einmal ohne
    Investitionserfordernis zu (Grundfreibetrag). Er stimmt mit `AustrianLawLean.EStG.Gewinnermittlung.grundfreibetragCent`
    überein.
    @key p10/abs1/z3 -/
theorem grundfreibetrag_ist_erste_stufe (b : Nat) (h : b ≤ 3300000) :
    staffelfreibetragCent b = Gewinnermittlung.grundfreibetragCent (b : Int) := by
  unfold staffelfreibetragCent stufeCent Gewinnermittlung.grundfreibetragCent; dsimp only
  split <;> omega

/-- Der Grundfreibetrag ist der Freibetrag aus der ersten Stufe, höchstens 4 950 Euro; Cent. -/
def grundfreibetragCent (bemessungsgrundlageCent : Nat) : Nat :=
  Gewinnermittlung.grundfreibetragCent (bemessungsgrundlageCent : Int)

/-- Der investitionsbedingte Gewinnfreibetrag: Übersteigt die Bemessungsgrundlage 33 000 Euro, steht er insoweit zu, als er
    durch Anschaffungs- oder Herstellungskosten begünstigter Wirtschaftsgüter gedeckt ist (Z 4); er ist mit diesen Kosten
    begrenzt (Z 5 Satz 2). Möglicher Betrag: Staffelfreibetrag abzüglich Grundfreibetrag.
    @key p10/abs1/z4
    @key p10/abs1/z5/satz1
    @key p10/abs1/z5/satz2 -/
def investitionsbedingtCent (bemessungsgrundlageCent gedecktDurchKostenCent : Nat) : Nat :=
  if bemessungsgrundlageCent ≤ 3300000 then 0
  else min (staffelfreibetragCent bemessungsgrundlageCent - grundfreibetragCent bemessungsgrundlageCent) gedecktDurchKostenCent

/-- Gewinnfreibetrag insgesamt (Cent): Grundfreibetrag und investitionsbedingter Teil. Wird der Gewinn nach § 17 oder einer
    darauf gestützten Pauschalierungsverordnung ermittelt, steht nur der Grundfreibetrag zu (Z 6).
    @key p10/abs1/z6/satz1
    @key p10/abs1/z6/satz2 -/
def gewinnfreibetragCent (bemessungsgrundlageCent gedecktDurchKostenCent : Nat) (pauschaliertNachParagraph17 : Bool) : Nat :=
  grundfreibetragCent bemessungsgrundlageCent +
    (if pauschaliertNachParagraph17 then 0 else investitionsbedingtCent bemessungsgrundlageCent gedecktDurchKostenCent)

/-- Der Grundfreibetrag ist nie größer als die Staffel. -/
theorem grundfreibetrag_hoechstens_staffel (b : Nat) : grundfreibetragCent b ≤ staffelfreibetragCent b := by
  unfold grundfreibetragCent Gewinnermittlung.grundfreibetragCent staffelfreibetragCent stufeCent; dsimp only
  split <;> omega

/-- Der Gesamtfreibetrag übersteigt nie die Staffel. -/
theorem gewinnfreibetrag_hoechstens_staffel (b g : Nat) (p : Bool) : gewinnfreibetragCent b g p ≤ staffelfreibetragCent b := by
  have h := grundfreibetrag_hoechstens_staffel b
  by_cases h1 : b ≤ 3300000 <;> cases p <;> simp [gewinnfreibetragCent, investitionsbedingtCent, h1] <;> omega

/-- Bis 33 000 Euro Bemessungsgrundlage ist der Gewinnfreibetrag der Grundfreibetrag, gleichgültig, was investiert wurde. -/
theorem bis_33000_ohne_investition (b g : Nat) (p : Bool) (h : b ≤ 3300000) :
    gewinnfreibetragCent b g p = grundfreibetragCent b := by
  unfold gewinnfreibetragCent investitionsbedingtCent
  simp [h]

/-- Beispiel: Bemessungsgrundlage 100 000 Euro: Staffel 4 950 + 8 710 = 13 660 Euro (Grundfreibetrag 4 950 Euro); ohne
    Investition nur 4 950 Euro, mit Investitionen von 5 000 Euro 9 950 Euro, mit 20 000 Euro Investitionen 13 660 Euro; bei
    Pauschalierung gleichgültig, was investiert wurde, nur 4 950 Euro. -/
theorem gewinnfreibetrag_beispiele :
    staffelfreibetragCent 10000000 = 1366000 ∧ gewinnfreibetragCent 10000000 0 false = 495000 ∧
      gewinnfreibetragCent 10000000 500000 false = 995000 ∧ gewinnfreibetragCent 10000000 2000000 false = 1366000 ∧
      gewinnfreibetragCent 10000000 2000000 true = 495000 := by decide

/-- Grenzfall bei 33 000 Euro: Genau 33 000 Euro Bemessungsgrundlage steht nur der Grundfreibetrag zu, ein Cent mehr ändert den
    Betrag erst bei vollen Cent. -/
theorem gewinnfreibetrag_grenze_33000 :
    gewinnfreibetragCent 3300000 9999999 false = 495000 ∧ gewinnfreibetragCent 3300001 9999999 false = 495000 ∧
      gewinnfreibetragCent 3300100 9999999 false = 495013 := by decide

/-! ## Mehrere Betriebe (§ 10 Abs 1 Z 7) -/

/-- Betriebe, deren Gewinn pauschal ermittelt wird, können höchstens mit einem Gewinn von 33 000 Euro bei der Ermittlung der
    Bemessungsgrundlage berücksichtigt werden (Cent).
    @key p10/abs1/z7/s1 -/
def pauschalierterGewinnBeruecksichtigtCent (gewinnCent : Nat) : Nat := min gewinnCent 3300000

/-- Der Durchschnittssatz (Freibetrag je Bemessungsgrundlage) wird auf die einzelnen Betriebe angewendet: Der Anteil eines
    Betriebs am höchstmöglichen Gesamtfreibetrag ist sein Gewinn mal Gesamtfreibetrag durch Bemessungsgrundlage (Cent,
    abgerundet). Annahme: Der Wortlaut sagt nichts zur Rundung. Die Zuordnung des Grundfreibetrags nach Wahl (dritter
    Strich) ist nicht Teil dieser Funktion.
    @key p10/abs1/z7/satz1
    @key p10/abs1/z7/strich1
    @key p10/abs1/z7/strich2 -/
def anteilBetriebCent (gewinnBetriebCent bemessungsgrundlageGesamtCent : Nat) : Nat :=
  if bemessungsgrundlageGesamtCent = 0 then 0
  else gewinnBetriebCent * staffelfreibetragCent bemessungsgrundlageGesamtCent / bemessungsgrundlageGesamtCent

/-- Ein Betrieb mit dem gesamten Gewinn bekommt den ganzen Staffelfreibetrag (bei positiver Bemessungsgrundlage ohne
    Rundungsverlust). -/
theorem ein_betrieb_alles (b : Nat) (h : 0 < b) : anteilBetriebCent b b = staffelfreibetragCent b := by
  unfold anteilBetriebCent
  have : b ≠ 0 := by omega
  simp [this, Nat.mul_div_cancel_left _ h]

/-- Beispiel: Zwei Betriebe mit je 100 000 Euro Gewinn (Bemessungsgrundlage 200 000 Euro): Jeder bekommt die Hälfte des
    Staffelfreibetrags. -/
theorem zwei_betriebe_beispiel :
    staffelfreibetragCent 20000000 = 2534000 ∧
      anteilBetriebCent 10000000 20000000 + anteilBetriebCent 10000000 20000000 = staffelfreibetragCent 20000000 := by decide

/-! ## Mitunternehmer (§ 10 Abs 2) -/

/-- Bei Mitunternehmerschaften nehmen nur die Gesellschafter den Freibetrag in Anspruch (Satz 1); Grundfreibetrag und
    investitionsbedingter Freibetrag, höchstens 46 400 Euro, sind mit einem der Gewinnbeteiligung entsprechenden
    Teilbetrag anzusetzen (Satz 2; Beteiligung in Promille, Cent abgerundet).
    @key p10/abs2/satz1
    @key p10/abs2/satz2 -/
def teilbetragMitunternehmerCent (freibetragGesellschaftCent beteiligungPromille : Nat) : Nat :=
  min freibetragGesellschaftCent 4640000 * beteiligungPromille / 1000

/-- Der Teilbetrag eines Gesellschafters übersteigt nie 46 400 Euro (bei Beteiligung bis 100 Prozent). -/
theorem teilbetrag_hoechstens (f p : Nat) (h : p ≤ 1000) : teilbetragMitunternehmerCent f p ≤ 4640000 := by
  unfold teilbetragMitunternehmerCent
  have h1 : min f 4640000 ≤ 4640000 := Nat.min_le_right _ _
  have h2 : min f 4640000 * p ≤ 4640000 * 1000 := Nat.mul_le_mul h1 h
  omega

/-! ## Begünstigte Wirtschaftsgüter (§ 10 Abs 3 und 4) -/

/-- Eigenschaften eines Wirtschaftsguts für den investitionsbedingten Gewinnfreibetrag. -/
structure Anlagegut where
  /-- Abnutzbares körperliches Wirtschaftsgut des Anlagevermögens. -/
  abnutzbarKoerperlich : Bool
  /-- Betriebsgewöhnliche Nutzungsdauer in Jahren. -/
  nutzungsdauerJahre : Nat
  /-- Dem inländischen Betrieb oder der inländischen Betriebsstätte zuzurechnen (nach Abs 3 Z 1 Satz 2). -/
  inlaendischZugerechnet : Bool
  /-- Der Betrieb dient der Erzielung von Einkünften im Sinne des § 2 Abs 3 Z 1 bis 3. -/
  betriebDientEinkuenften123 : Bool

/-- Abs 3 Z 1 Satz 2: Wirtschaftsgüter, die auf Grund einer entgeltlichen Überlassung überwiegend außerhalb der Europäischen
    Union oder des Europäischen Wirtschaftsraumes eingesetzt werden, gelten nicht als einem inländischen Betrieb
    zugerechnet. -/
def inlaendischNachUeberlassung (zugerechnetImInland ueberlassenUeberwiegendAusserhalbEuEwr : Bool) : Bool :=
  zugerechnetImInland && !ueberlassenUeberwiegendAusserhalbEuEwr

/-- Begünstigt nach Abs 3 Z 1: abnutzbar, körperlich, Nutzungsdauer mindestens vier Jahre, inländisch, Betrieb für die
    Einkünfte nach § 2 Abs 3 Z 1 bis 3.
    @key p10/abs3/satz1
    @key p10/abs3/z1/satz1
    @key p10/abs3/z1/satz2 -/
def beguenstigtNachZ1 (g : Anlagegut) : Bool :=
  g.abnutzbarKoerperlich && decide (4 ≤ g.nutzungsdauerJahre) && g.inlaendischZugerechnet && g.betriebDientEinkuenften123

/-- Grenzfall der Nutzungsdauer: vier Jahre genügen, drei nicht. -/
theorem nutzungsdauer_grenze :
    beguenstigtNachZ1 ⟨true, 4, true, true⟩ = true ∧ beguenstigtNachZ1 ⟨true, 3, true, true⟩ = false ∧
      beguenstigtNachZ1 ⟨false, 10, true, true⟩ = false ∧ beguenstigtNachZ1 ⟨true, 10, false, true⟩ = false := by decide

/-- Wertpapiere nach § 14 Abs 7 Z 4 sind für Wirtschaftsjahre, die nach dem 31. Dezember 2029 beginnen, begünstigt, wenn sie
    dem Anlagevermögen eines inländischen Betriebes ab dem Anschaffungszeitpunkt mindestens vier Jahre gewidmet werden
    (Beginn des Wirtschaftsjahres als Datum; Widmungsdauer in Monaten).
    @key p10/abs3/z2 -/
def beguenstigtWertpapier (wirtschaftsjahrBeginn : Datum) (gewidmetMonate : Nat) (inlaendischerBetrieb : Bool) : Bool :=
  Datum.lt ⟨2029, 12, 31⟩ wirtschaftsjahrBeginn && decide (behaltefristMonate ≤ gewidmetMonate) && inlaendischerBetrieb

/-- Grenzfälle: Ein Wirtschaftsjahr ab 1. Jänner 2030 ist erfasst, eines ab 31. Dezember 2029 nicht; 48 Monate Widmung genügen,
    47 nicht. -/
theorem wertpapier_grenzfaelle :
    beguenstigtWertpapier ⟨2030, 1, 1⟩ 48 true = true ∧ beguenstigtWertpapier ⟨2029, 12, 31⟩ 48 true = false ∧
      beguenstigtWertpapier ⟨2030, 1, 1⟩ 47 true = false := by decide

/-- Merkmale für die Ausschlüsse des Abs 4. -/
structure Ausschluss10 where
  personenOderKombiKfz : Bool
  fahrschulKfz : Bool
  gewerblichePersonenbefoerderungProzent : Nat
  luftfahrzeug : Bool
  geringwertigNachParagraph13 : Bool
  gebraucht : Bool
  vonBeherrschtemUnternehmen : Bool
  forschungspraemieNachParagraph108c : Bool

/-- Ob der investitionsbedingte Gewinnfreibetrag für das Wirtschaftsgut nicht geltend gemacht werden kann (Abs 4): Personen-
    und Kombinationskraftfahrzeuge (außer Fahrschulfahrzeuge und Fahrzeuge mit mindestens 80 Prozent gewerblicher
    Personenbeförderung), Luftfahrzeuge, geringwertige Wirtschaftsgüter, gebrauchte, von einem beherrschten Unternehmen
    erworbene und solche, für die eine Forschungsprämie in Anspruch genommen wird.
    @key p10/abs4/satz1
    @key p10/abs4/strich1
    @key p10/abs4/strich2
    @key p10/abs4/strich3
    @key p10/abs4/strich4
    @key p10/abs4/strich5
    @key p10/abs4/strich6 -/
def ausgeschlossenNachAbs4 (a : Ausschluss10) : Bool :=
  (a.personenOderKombiKfz && !a.fahrschulKfz && decide (a.gewerblichePersonenbefoerderungProzent < 80)) || a.luftfahrzeug ||
    a.geringwertigNachParagraph13 || a.gebraucht || a.vonBeherrschtemUnternehmen || a.forschungspraemieNachParagraph108c

/-- Beispielgut ohne Ausschluss. -/
def musterOhneAusschluss : Ausschluss10 := ⟨false, false, 0, false, false, false, false, false⟩

/-- Beispiele: Ein Pkw mit 80 Prozent Personenbeförderung ist nicht ausgeschlossen, mit 79 Prozent schon; ein gebrauchtes
    Gut, ein Gut mit Forschungsprämie ebenso. -/
theorem ausschluss_beispiele :
    ausgeschlossenNachAbs4 musterOhneAusschluss = false ∧
      ausgeschlossenNachAbs4 { musterOhneAusschluss with personenOderKombiKfz := true, gewerblichePersonenbefoerderungProzent := 80 } = false ∧
      ausgeschlossenNachAbs4 { musterOhneAusschluss with personenOderKombiKfz := true, gewerblichePersonenbefoerderungProzent := 79 } = true ∧
      ausgeschlossenNachAbs4 { musterOhneAusschluss with gebraucht := true } = true ∧
      ausgeschlossenNachAbs4 { musterOhneAusschluss with forschungspraemieNachParagraph108c := true } = true := by decide

/-! ## Ausscheiden vor Ablauf der Frist (§ 10 Abs 5 und 6, § 11 Abs 5) -/

/-- Scheidet ein Wirtschaftsgut, für das der Freibetrag geltend gemacht worden ist, vor Ablauf der Frist von vier Jahren
    aus dem Betriebsvermögen aus oder wird es ins Ausland verbracht (ausgenommen entgeltliche Überlassung in einen
    Mitgliedstaat der EU oder des EWR), ist der Freibetrag insoweit gewinnerhöhend anzusetzen, im Jahr des Ausscheidens oder
    Verbringens. Bei höherer Gewalt oder behördlichem Eingriff unterbleibt der gewinnerhöhende Ansatz. Cent. Diese Funktion
    gilt ohne Wohnbauanleihen; für sie siehe `gewinnerhoehungWohnbauanleiheCent`.
    @key p10/abs5/satz1
    @key p10/abs5/z1/satz1
    @key p10/abs5/z1/satz2
    @key p10/abs5/s1 -/
def gewinnerhoehungCent (freibetragFuerDasGutCent ausgeschiedenNachMonaten : Nat) (hoehereGewaltOderBehoerdlich : Bool) : Nat :=
  if hoehereGewaltOderBehoerdlich then 0
  else if ausgeschiedenNachMonaten < behaltefristMonate then freibetragFuerDasGutCent else 0

/-- Grenzfälle beidseitig: Nach 47 Monaten ist der Freibetrag rückgängig zu machen, nach 48 Monaten nicht mehr; bei höherer
    Gewalt nie. -/
theorem gewinnerhoehung_grenze :
    gewinnerhoehungCent 100000 47 false = 100000 ∧ gewinnerhoehungCent 100000 48 false = 0 ∧
      gewinnerhoehungCent 100000 1 true = 0 ∧ gewinnerhoehungCent 100000 0 false = 100000 := by decide

/-- Bei Übertragung eines Betriebes ist der gewinnerhöhende Ansatz beim Rechtsnachfolger vorzunehmen, wenn die
    Wirtschaftsgüter vor Ablauf der Frist ausscheiden oder ins Ausland verbracht werden; gerechnet wird mit der
    Gesamtdauer seit der Anschaffung, nicht seit der Übertragung.
    @key p10/abs6 -/
def gewinnerhoehungBeimRechtsnachfolgerCent (freibetragFuerDasGutCent monateSeitAnschaffung : Nat) (hoehereGewalt : Bool) : Nat :=
  if !hoehereGewalt && monateSeitAnschaffung < behaltefristMonate then freibetragFuerDasGutCent else 0

/-! ## Investitionsfreibetrag (§ 11) -/

/-- Höchstbetrag der Anschaffungs- oder Herstellungskosten, von denen der Investitionsfreibetrag im Wirtschaftsjahr geltend
    gemacht werden kann: 1 000 000 Euro; umfasst das Wirtschaftsjahr nicht zwölf Monate, ist für jeden Monat ein Zwölftel
    anzusetzen (Cent).
    @key p11/abs1/z2 -/
def hoechstbemessungCent (wirtschaftsjahrMonate : Nat) : Nat :=
  100000000 * wirtschaftsjahrMonate / 12

/-- Der Investitionsfreibetrag in Cent: 10 Prozent der Anschaffungs- oder Herstellungskosten, für Wirtschaftsgüter aus dem
    Bereich Ökologisierung 15 Prozent (10 plus 5), insgesamt höchstens von 1 000 000 Euro im Wirtschaftsjahr. Ob die
    Anschaffung dem Bereich Ökologisierung zuzuordnen ist, ist eine Wertung (`none`, wenn offen). Wird der Gewinn nach § 17
    oder einer Pauschalierungsverordnung ermittelt, steht der Freibetrag nicht zu (null).
    @key p11/abs1/satz1
    @key p11/abs1/z1/satz1
    @key p11/abs1/z1/satz2
    @key p11/abs1/z4 -/
def investitionsfreibetragCent (kostenCent wirtschaftsjahrMonate : Nat) (oekologisierung : Wertung) (pauschaliert : Bool) :
    Option Nat :=
  if pauschaliert then some 0
  else
    let basis := min kostenCent (hoechstbemessungCent wirtschaftsjahrMonate)
    match oekologisierung with
    | .ja => some (basis * 15 / 100)
    | .nein => some (basis * 10 / 100)
    | .offen => none

/-- Grenzfälle: Genau 1 000 000 Euro Kosten werden voll berücksichtigt, ein Euro mehr bringt nichts (zwölf Monate);
    Ökologisierung 15 Prozent; Pauschalierte bekommen nichts; offene Zuordnung ist offen. -/
theorem investitionsfreibetrag_beispiele :
    investitionsfreibetragCent 100000000 12 .nein false = some 10000000 ∧
      investitionsfreibetragCent 100000100 12 .nein false = some 10000000 ∧
      investitionsfreibetragCent 100000000 12 .ja false = some 15000000 ∧
      investitionsfreibetragCent 100000000 12 .ja true = some 0 ∧ investitionsfreibetragCent 5000000 12 .offen false = none := by
  decide

/-- Bei sechs Monaten Wirtschaftsjahr ist die Bemessung auf die Hälfte (500 000 Euro) begrenzt. -/
theorem halbes_wirtschaftsjahr : hoechstbemessungCent 6 = 50000000 := by decide

/-- Voraussetzungen des Abs 2: Nutzungsdauer mindestens vier Jahre, Zurechnung zu einem inländischen Betrieb, der Betrieb
    dient der Erzielung von Einkünften im Sinne des § 2 Abs 3 Z 1 bis 3; überwiegend außerhalb der EU und des EWR
    überlassene Wirtschaftsgüter gelten als nicht inländisch.
    @key p11/abs2/satz1
    @key p11/abs2/strich1
    @key p11/abs2/strich2/satz1
    @key p11/abs2/strich2/satz2 -/
def ifbVoraussetzungenAbs2 (nutzungsdauerJahre : Nat) (inlaendischZugerechnet betriebDientEinkuenften123 : Bool) : Bool :=
  decide (4 ≤ nutzungsdauerJahre) && inlaendischZugerechnet && betriebDientEinkuenften123

/-- Die Ausschlüsse nach Abs 3 für unkörperliche Wirtschaftsgüter, gebrauchte und fossile Anlagen sind dieselben wie bei der
    degressiven Absetzung (siehe `AustrianLawLean.EStG.AbsetzungAbnutzung.degressivMoeglich`); beim Investitionsfreibetrag
    sind außerdem Wärmepumpen, Biomassekessel, Fernwärme- und Kältetauscher, Fernwärmeübergabestationen und Mikronetze von
    der Ausnahme für Wirtschaftsgüter mit Sonderform der Absetzung nach § 8 ausgenommen (sie sind nicht ausgeschlossen).
    Ergebnis: ob der Freibetrag zusteht (ja), nicht zusteht (nein) oder offen ist. Die Deckung eines investitionsbedingten
    Gewinnfreibetrags (Z 1) und geringwertige Wirtschaftsgüter nach § 13 (Z 3) schließen ihn ebenfalls aus.
    @key p11/abs3/satz1
    @key p11/abs3/z1
    @key p11/abs3/z2
    @key p11/abs3/z3
    @key p11/abs3/z4
    @key p11/abs3/z5
    @key p11/abs3/z6/satz1 -/
def ifbNichtAusgeschlossen (w : Wirtschaftsgut) (dientDeckungInvestitionsbedingtenGfb geringwertigNachParagraph13 waermeanlage : Bool) :
    Wertung :=
  let ausschluesse : List Wertung :=
    [Wertung.ofBool dientDeckungInvestitionsbedingtenGfb, Wertung.ofBool (ausgenommenSonderform w && !waermeanlage),
      Wertung.ofBool geringwertigNachParagraph13, ausgenommenUnkoerperlich w, Wertung.ofBool w.gebraucht,
      Wertung.ofBool w.fossileAnlage]
  if ausschluesse.any (fun a => a = .ja) then .nein
  else if ausschluesse.any (fun a => a = .offen) then .offen
  else .ja

/-- Beispiele: ein Wärmepumpen-Gut mit Sonderform nach § 8 ist nicht ausgeschlossen, eine sonstige Sonderform schon; ein
    Gut, das ein investitionsbedingter Gewinnfreibetrag deckt, ebenfalls. -/
theorem ifb_ausschluss_beispiele :
    ifbNichtAusgeschlossen musterNeuesGut false false false = .ja ∧
      ifbNichtAusgeschlossen { musterNeuesGut with sonderformParagraph8 := true } false false true = .ja ∧
      ifbNichtAusgeschlossen { musterNeuesGut with sonderformParagraph8 := true } false false false = .nein ∧
      ifbNichtAusgeschlossen musterNeuesGut true false false = .nein ∧
      ifbNichtAusgeschlossen musterNeuesGut false true false = .nein ∧
      ifbNichtAusgeschlossen { musterNeuesGut with unkoerperlich := true } false false false = .offen := by decide

/-- Der Freibetrag kann nur im Jahr der Anschaffung oder Herstellung geltend gemacht werden; erstreckt sich die Anschaffung
    oder Herstellung über mehr als ein Wirtschaftsjahr, bereits von den aktivierten Teilbeträgen, die auf das einzelne
    Wirtschaftsjahr entfallen. Eingabe: Beginn und Ende der Anschaffung oder Herstellung (Jahre), das geprüfte Jahr und der
    in diesem Jahr aktivierte Teilbetrag in Cent.
    @key p11/abs4/satz1
    @key p11/abs4/satz2 -/
def ifbImJahrGeltendMachbar (beginnJahr endeJahr jahr teilbetragAktiviertCent : Nat) : Bool :=
  decide (beginnJahr ≤ jahr ∧ jahr ≤ endeJahr) && (decide (jahr = endeJahr) || decide (0 < teilbetragAktiviertCent))

/-- Grenzfälle: Bei einer Herstellung von 2026 bis 2028 ist der Freibetrag von den Teilbeträgen 2026 und 2027 und im Jahr der
    Fertigstellung 2028 möglich, nicht schon 2025 und nicht mehr 2029; ohne aktivierten Teilbetrag nicht vor der
    Fertigstellung. -/
theorem ifb_jahre :
    ifbImJahrGeltendMachbar 2026 2028 2026 100 = true ∧ ifbImJahrGeltendMachbar 2026 2028 2027 100 = true ∧
      ifbImJahrGeltendMachbar 2026 2028 2028 0 = true ∧ ifbImJahrGeltendMachbar 2026 2028 2025 100 = false ∧
      ifbImJahrGeltendMachbar 2026 2028 2029 100 = false ∧ ifbImJahrGeltendMachbar 2026 2028 2027 0 = false := by decide

/-- Beim Ausscheiden vor Ablauf von vier Jahren ist der Investitionsfreibetrag im Jahr des Ausscheidens gewinnerhöhend
    anzusetzen; im Falle höherer Gewalt oder behördlichen Eingriffs unterbleibt es; bei Betriebsübertragung trifft es den
    Rechtsnachfolger. Rechenweise wie beim Gewinnfreibetrag.
    @key p11/abs5/satz1
    @key p11/abs5/z1
    @key p11/abs5/z2
    @key p11/abs5/z3 -/
def ifbGewinnerhoehungCent (freibetragCent ausgeschiedenNachMonaten : Nat) (hoehereGewaltOderBehoerdlich : Bool) : Nat :=
  if hoehereGewaltOderBehoerdlich then 0 else if ausgeschiedenNachMonaten < behaltefristMonate then freibetragCent else 0

/-! ## Übertragung stiller Reserven (§ 12) -/

/-- Stille Reserven sind die Unterschiedsbeträge zwischen den Veräußerungserlösen und den Buchwerten der veräußerten
    Wirtschaftsgüter (Cent; negativ bei einem Verlust).
    @key p12/abs2 -/
def stilleReserveCent (veraeusserungserloesCent buchwertCent : Int) : Int := veraeusserungserloesCent - buchwertCent

/-- Die natürliche Person kann stille Reserven von den Anschaffungs- oder Herstellungskosten des im Wirtschaftsjahr der
    Veräußerung angeschafften oder hergestellten Anlagevermögens absetzen; übertragbar ist höchstens die Reserve und
    höchstens der Betrag der Kosten (Cent). Eine negative Reserve ist nichts, das übertragen werden könnte (null).
    @key p12/abs1/satz1 -/
def uebertragbarCent (stilleReserve : Int) (anschaffungsOderHerstellungskostenCent : Nat) : Nat :=
  min stilleReserve.toNat anschaffungsOderHerstellungskostenCent

/-- Als Anschaffungs- oder Herstellungskosten gelten nach der Übertragung die um die übertragenen stillen Reserven gekürzten
    Beträge (Abs 6).
    @key p12/abs6 -/
def gekuerzteKostenCent (kostenCent uebertragenCent : Nat) : Nat := kostenCent - uebertragenCent

/-- Die Absetzung kann unabhängig von der Behandlung im unternehmensrechtlichen Jahresabschluss erfolgen: Der Parameter
    für die unternehmensrechtliche Übertragung ist gewollt ohne Wirkung (`kosten_unabhaengig_vom_jahresabschluss`).
    @key p12/abs1/satz2 -/
def gekuerzteKostenMitJahresabschlussCent (kostenCent uebertragenCent : Nat) (_unternehmensrechtlichUebertragen : Bool) : Nat :=
  gekuerzteKostenCent kostenCent uebertragenCent

/-- Die unternehmensrechtliche Behandlung ändert die steuerliche Kürzung nicht. -/
theorem kosten_unabhaengig_vom_jahresabschluss (k u : Nat) :
    gekuerzteKostenMitJahresabschlussCent k u true = gekuerzteKostenMitJahresabschlussCent k u false ∧
      gekuerzteKostenMitJahresabschlussCent 100 30 true = 70 ∧ gekuerzteKostenMitJahresabschlussCent 30 100 false = 0 :=
  ⟨rfl, by decide, by decide⟩

/-- Beispiel: Veräußerungserlös 50 000 Euro, Buchwert 20 000 Euro: stille Reserve 30 000 Euro; bei neuen Anschaffungskosten
    von 100 000 Euro sind 30 000 Euro übertragbar und die Kosten gekürzt 70 000 Euro; bei neuen Kosten von 10 000 Euro nur
    10 000 Euro; ein Verlust überträgt nichts. -/
theorem uebertragung_beispiele :
    stilleReserveCent 5000000 2000000 = 3000000 ∧ uebertragbarCent 3000000 10000000 = 3000000 ∧
      gekuerzteKostenCent 10000000 3000000 = 7000000 ∧ uebertragbarCent 3000000 1000000 = 1000000 ∧
      uebertragbarCent (stilleReserveCent 1000000 2000000) 5000000 = 0 := by decide

/-- Arten von Wirtschaftsgütern für die Zuordnung der Übertragung (Abs 4). -/
inductive Gutart where
  | grundUndBoden
  | gebaeude
  | sonstigeKoerperlich
  | unkoerperlich
  | betriebOderTeilbetrieb
  | beteiligungPersonengesellschaft
  | finanzanlage
  deriving DecidableEq, Repr

/-- Eine Übertragung ist zulässig auf Grund und Boden, wenn auch die stillen Reserven aus Grund und Boden stammen; auf
    Gebäude, wenn sie aus Gebäuden oder Grund und Boden stammen; auf sonstige körperliche und auf unkörperliche
    Wirtschaftsgüter, wenn sie aus Wirtschaftsgütern derselben Art stammen. Nicht zulässig ist die Übertragung auf (Teil-)
    Betriebe, Beteiligungen an Personengesellschaften und Finanzanlagen sowie von stillen Reserven aus der Veräußerung von
    (Teil-)Betrieben oder Beteiligungen an Personengesellschaften.
    @key p12/abs4/satz1
    @key p12/abs4/z1
    @key p12/abs4/z2
    @key p12/abs4/z3
    @key p12/abs4/z4
    @key p12/abs4/s1 -/
def uebertragungZulaessigNachArt (quelle ziel : Gutart) : Bool :=
  match quelle, ziel with
  | .grundUndBoden, .grundUndBoden => true
  | .grundUndBoden, .gebaeude => true
  | .gebaeude, .gebaeude => true
  | .sonstigeKoerperlich, .sonstigeKoerperlich => true
  | .unkoerperlich, .unkoerperlich => true
  | _, _ => false

/-- Die Zuordnung ist nicht symmetrisch: Von Gebäuden auf Grund und Boden ist die Übertragung nicht zulässig, von Grund und
    Boden auf Gebäude schon. -/
theorem zuordnung_nicht_symmetrisch :
    uebertragungZulaessigNachArt .grundUndBoden .gebaeude = true ∧ uebertragungZulaessigNachArt .gebaeude .grundUndBoden = false ∧
      uebertragungZulaessigNachArt .gebaeude .gebaeude = true ∧ uebertragungZulaessigNachArt .sonstigeKoerperlich .gebaeude = false ∧
      uebertragungZulaessigNachArt .unkoerperlich .unkoerperlich = true ∧
      uebertragungZulaessigNachArt .betriebOderTeilbetrieb .sonstigeKoerperlich = false ∧
      uebertragungZulaessigNachArt .grundUndBoden .finanzanlage = false := by decide

/-- Frist des Abs 3 Z 1: Das veräußerte Wirtschaftsgut hat im Zeitpunkt der Veräußerung mindestens sieben Jahre zum
    Anlagevermögen des Betriebes gehört; die Frist beträgt 15 Jahre für Grundstücke, auf die stille Reserven übertragen
    worden sind, und für Gebäude, die nach § 8 Abs 2 beschleunigt abgeschrieben worden sind.
    @key p12/abs3/satz1
    @key p12/abs3/z1
    @key p12/abs3/s1 -/
def behaltefristJahre (grundstueckMitUebertragung oderBeschleunigtAbgeschriebenesGebaeude : Bool) : Nat :=
  if grundstueckMitUebertragung || oderBeschleunigtAbgeschriebenesGebaeude then 15 else 7

/-- Die Übertragung ist hinsichtlich der Frist zulässig, wenn die Zugehörigkeit zum Anlagevermögen die Frist erreicht (in
    vollen Jahren). -/
def fristErfuellt (zugehoerigJahre : Nat) (grundstueckMitUebertragung beschleunigtAbgeschrieben : Bool) : Bool :=
  decide ((if grundstueckMitUebertragung || beschleunigtAbgeschrieben then 15 else 7) ≤ zugehoerigJahre)

/-- Grenzfälle: Sieben Jahre genügen, sechs nicht; für Grundstücke mit Übertragung 15 Jahre, 14 nicht. -/
theorem frist_grenzfaelle :
    fristErfuellt 7 false false = true ∧ fristErfuellt 6 false false = false ∧ fristErfuellt 15 true false = true ∧
      fristErfuellt 14 true false = false ∧ fristErfuellt 14 false true = false ∧ fristErfuellt 15 false true = true := by
  decide

/-- Das Wirtschaftsgut, auf das übertragen wird, muss in einer inländischen Betriebsstätte verwendet werden; Wirtschaftsgüter,
    die auf Grund einer entgeltlichen Überlassung überwiegend im Ausland eingesetzt werden, gelten nicht als im Inland
    verwendet.
    @key p12/abs3/z2/satz1
    @key p12/abs3/z2/satz2 -/
def inInlaendischerBetriebsstaetteVerwendet (verwendetImInland ueberlassenUeberwiegendImAusland : Bool) : Bool :=
  verwendetImInland && !ueberlassenUeberwiegendImAusland

/-- Bei höherer Gewalt, behördlichem Eingriff oder Eingriffsdrohung gelten die Abs 1 bis 4, die Fristen des Abs 3 aber nicht
    (Abs 5): Die Frist ist dann ohne Bedeutung.
    @key p12/abs5/satz1
    @key p12/abs5/satz2 -/
def fristErfuelltBeiAusscheiden (hoehereGewaltOderEingriff : Bool) (zugehoerigJahre : Nat) (grundstueck beschleunigt : Bool) : Bool :=
  hoehereGewaltOderEingriff || decide ((if grundstueck || beschleunigt then 15 else 7) ≤ zugehoerigJahre)

/-- Beispiel: Ein Gut, das erst zwei Jahre zum Anlagevermögen gehört, erfüllt die Frist nicht; bei höherer Gewalt gilt sie
    nicht. -/
theorem hoehere_gewalt_keine_frist :
    fristErfuelltBeiAusscheiden false 2 false false = false ∧ fristErfuelltBeiAusscheiden true 2 false false = true := by decide

/-- 70 Prozent der Einkünfte aus Waldnutzungen infolge höherer Gewalt können wie stille Reserven verwendet oder einer
    Übertragungsrücklage zugeführt werden (Cent, abgerundet).
    @key p12/abs7 -/
def waldnutzungUebertragbarCent (einkuenfteCent : Nat) : Nat := einkuenfteCent * 70 / 100

/-- Die Rücklage: stille Reserven, die im Jahr der Aufdeckung nicht übertragen werden, können einer steuerfreien Rücklage
    zugeführt werden (Cent).
    @key p12/abs8/satz1 -/
def uebertragungsruecklageCent (stilleReserveCent uebertragenImSelbenJahrCent : Nat) : Nat :=
  stilleReserveCent - uebertragenImSelbenJahrCent

/-- Frist für die Übertragung der Rücklage in Monaten ab dem Ausscheiden: 24 Monate im Falle des Abs 5 und des Abs 7 sowie
    wenn auf Herstellungskosten von Gebäuden übertragen werden soll und mit der Bauausführung innerhalb von zwölf Monaten
    begonnen worden ist; sonst zwölf Monate.
    @key p12/abs9/satz1
    @key p12/abs9/strich1
    @key p12/abs9/strich2
    @key p12/abs9/s1/satz1
    @key p12/abs9/s1/satz2 -/
def ruecklageFristMonate (hoehereGewaltOderWald gebaeudeHerstellungMitBauBeginnInZwoelfMonaten : Bool) : Nat :=
  if hoehereGewaltOderWald || gebaeudeHerstellungMitBauBeginnInZwoelfMonaten then 24 else 12

/-- Letzter Tag der Frist: das Datum nach der Fristlänge in Monaten (Klemmregel von `Datum.plusMonate`). Die Rücklage ist im
    betreffenden Wirtschaftsjahr gewinnerhöhend aufzulösen, wenn sie nicht bis zum Ablauf der Verwendungsfrist übertragen
    worden ist (Strich 1) oder wenn sie nach einer Umgründung ganz oder teilweise einer Körperschaft zuzurechnen wäre
    (Strich 2; Wertung, ob es so ist). Ein feststehendes „ja“ in einem der beiden Fälle gibt „ja“, sonst bleibt „offen“, solange
    die Umgründung nicht beurteilt ist; nur wenn beide Fälle feststehend nicht vorliegen, ist die Antwort „nein“.
    @key p12/abs10/satz1
    @key p12/abs10/strich1
    @key p12/abs10/strich2 -/
def ruecklageAufzuloesen (ausscheiden uebertragungstag : Datum) (fristMonate : Nat) (uebertragen : Bool)
    (koerperschaftNachUmgruendung : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool (!uebertragen && Datum.lt (Datum.plusMonate ausscheiden fristMonate) uebertragungstag))
    koerperschaftNachUmgruendung

/-- Grenzfälle beidseitig: Am letzten Tag der Frist (Ausscheiden 15. 3. 2026, zwölf Monate: 15. 3. 2027) ist nichts
    aufzulösen, einen Tag später schon; übertragene Rücklagen werden nicht aufgelöst; 24 Monate nur bei höherer Gewalt. -/
theorem ruecklage_fristen :
    ruecklageAufzuloesen ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ 12 false .nein = .nein ∧
      ruecklageAufzuloesen ⟨2026, 3, 15⟩ ⟨2027, 3, 16⟩ 12 false .nein = .ja ∧
      ruecklageAufzuloesen ⟨2026, 3, 15⟩ ⟨2027, 3, 16⟩ 12 true .nein = .nein ∧
      ruecklageAufzuloesen ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ 12 true .ja = .ja ∧
      ruecklageAufzuloesen ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ 12 true .offen = .offen ∧
      ruecklageAufzuloesen ⟨2026, 3, 15⟩ ⟨2027, 3, 16⟩ 12 false .offen = .ja ∧
      ruecklageFristMonate true false = 24 ∧ ruecklageFristMonate false true = 24 ∧ ruecklageFristMonate false false = 12 := by decide

/-- Die Bemessungsgrundlage: Gewinn abzüglich Veräußerungsgewinne und Einkünfte mit besonderem Steuersatz; nie negativ. -/
theorem bemessungsgrundlage_beispiele :
    bemessungsgrundlageCent 1000 200 100 = 700 ∧ bemessungsgrundlageCent 1000 0 0 = 1000 ∧ bemessungsgrundlageCent 100 200 0 = 0 ∧
      bemessungsgrundlageCent (-5) 0 0 = 0 := by decide

/-- Die Staffel an den Stufengrenzen und knapp darüber (Rundung abgerundet). -/
theorem staffel_knapp_ueber_den_grenzen :
    staffelfreibetragCent 3300007 = 495000 ∧ staffelfreibetragCent 3300008 = 495001 ∧ staffelfreibetragCent 17800015 = 2380001 ∧
      staffelfreibetragCent 35300023 = 3605001 ∧ staffelfreibetragCent 58299999 = 4639999 := by decide

/-- Pauschalierte Gewinne zählen höchstens mit 33 000 Euro. -/
theorem pauschalierter_gewinn_grenze :
    pauschalierterGewinnBeruecksichtigtCent 3300000 = 3300000 ∧ pauschalierterGewinnBeruecksichtigtCent 3299999 = 3299999 ∧
      pauschalierterGewinnBeruecksichtigtCent 3300001 = 3300000 ∧ pauschalierterGewinnBeruecksichtigtCent 100 = 100 := by decide

/-- Ohne Bemessungsgrundlage gibt es keinen Anteil. -/
theorem anteil_ohne_bemessungsgrundlage : anteilBetriebCent 100 0 = 0 ∧ anteilBetriebCent 0 0 = 0 := by decide

/-- Der Teilbetrag des Mitunternehmers: nach Promille der Beteiligung, höchstens 46 400 Euro. -/
theorem teilbetrag_beispiele :
    teilbetragMitunternehmerCent 4640000 1000 = 4640000 ∧ teilbetragMitunternehmerCent 4640000 500 = 2320000 ∧
      teilbetragMitunternehmerCent 9999999 1000 = 4640000 ∧ teilbetragMitunternehmerCent 1000 1 = 1 := by decide

/-- Inländische Zurechnung bei Überlassung: nur wenn im Inland zugerechnet und nicht überwiegend außerhalb der EU und des EWR
    überlassen. -/
theorem inlaendisch_ueberlassung_faelle :
    inlaendischNachUeberlassung true false = true ∧ inlaendischNachUeberlassung true true = false ∧
      inlaendischNachUeberlassung false false = false ∧ inlaendischNachUeberlassung false true = false := by decide

/-- Jeder einzelne Ausschluss des Abs 4 genügt. -/
theorem ausschluss_einzeln :
    ausgeschlossenNachAbs4 { musterOhneAusschluss with luftfahrzeug := true } = true ∧
      ausgeschlossenNachAbs4 { musterOhneAusschluss with geringwertigNachParagraph13 := true } = true ∧
      ausgeschlossenNachAbs4 { musterOhneAusschluss with vonBeherrschtemUnternehmen := true } = true ∧
      ausgeschlossenNachAbs4 { musterOhneAusschluss with personenOderKombiKfz := true, fahrschulKfz := true } = false ∧
      ausgeschlossenNachAbs4 { musterOhneAusschluss with fahrschulKfz := true } = false := by decide

/-- Beim Rechtsnachfolger gilt dieselbe Rechnung wie beim Ausscheiden: Zählung ab der Anschaffung, höhere Gewalt hebt auf. -/
theorem rechtsnachfolger_wie_ausscheiden (f m : Nat) (h : Bool) :
    gewinnerhoehungBeimRechtsnachfolgerCent f m h = gewinnerhoehungCent f m h ∧ ifbGewinnerhoehungCent f m h = gewinnerhoehungCent f m h := by
  unfold gewinnerhoehungBeimRechtsnachfolgerCent ifbGewinnerhoehungCent gewinnerhoehungCent
  cases h <;> simp

/-- Beispiele der gewinnerhöhenden Ansätze. -/
theorem gewinnerhoehung_weitere_beispiele :
    gewinnerhoehungBeimRechtsnachfolgerCent 1000 47 false = 1000 ∧ gewinnerhoehungBeimRechtsnachfolgerCent 1000 47 true = 0 ∧
      gewinnerhoehungBeimRechtsnachfolgerCent 1000 48 false = 0 ∧ ifbGewinnerhoehungCent 1000 47 false = 1000 ∧
      ifbGewinnerhoehungCent 1000 47 true = 0 ∧ ifbGewinnerhoehungCent 1000 48 false = 0 := by decide

/-- Der Höchstbetrag des Investitionsfreibetrags bei zwölf Monaten: 1 000 000 Euro. -/
theorem hoechstbemessung_zwoelf_monate : hoechstbemessungCent 12 = 100000000 ∧ hoechstbemessungCent 1 = 8333333 := by decide

/-- Voraussetzungen des Abs 2, jede einzeln. -/
theorem ifb_voraussetzungen_einzeln :
    ifbVoraussetzungenAbs2 4 true true = true ∧ ifbVoraussetzungenAbs2 5 true true = true ∧ ifbVoraussetzungenAbs2 3 true true = false ∧
      ifbVoraussetzungenAbs2 4 false true = false ∧ ifbVoraussetzungenAbs2 4 true false = false := by decide

/-- Ausschlüsse beim Investitionsfreibetrag: Ein feststehender Ausschluss schlägt ein offenes Merkmal. -/
theorem ifb_ausschluss_weitere :
    ifbNichtAusgeschlossen { musterNeuesGut with gebraucht := true } false false false = .nein ∧
      ifbNichtAusgeschlossen { musterNeuesGut with fossileAnlage := true } false false false = .nein ∧
      ifbNichtAusgeschlossen { musterNeuesGut with unkoerperlich := true, gebraucht := true } false false false = .nein ∧
      ifbNichtAusgeschlossen { musterNeuesGut with unkoerperlich := true } false true false = .nein := by decide

/-- Der Freibetrag im Jahr der Fertigstellung ist auch ohne aktivierten Teilbetrag möglich; ein Teilbetrag von einem Cent genügt
    davor; nach der Fertigstellung nie. -/
theorem ifb_jahre_weitere :
    ifbImJahrGeltendMachbar 2026 2028 2027 1 = true ∧ ifbImJahrGeltendMachbar 2026 2028 2026 0 = false ∧
      ifbImJahrGeltendMachbar 2026 2028 2029 0 = false ∧ ifbImJahrGeltendMachbar 2026 2026 2026 0 = true := by decide

/-- Die Zuordnung der Übertragung zwischen gleichen Arten. -/
theorem uebertragung_gleiche_arten :
    uebertragungZulaessigNachArt .grundUndBoden .grundUndBoden = true ∧
      uebertragungZulaessigNachArt .sonstigeKoerperlich .sonstigeKoerperlich = true ∧
      uebertragungZulaessigNachArt .unkoerperlich .gebaeude = false := by decide

/-- Die Frist der Rechnung stimmt mit `behaltefristJahre` überein. -/
theorem frist_stimmt_mit_behaltefrist (z : Nat) (g b : Bool) : fristErfuellt z g b = decide (behaltefristJahre g b ≤ z) := by
  unfold fristErfuellt behaltefristJahre; rfl

/-- Verwendung im Inland: nur wenn im Inland verwendet und nicht überwiegend im Ausland überlassen. -/
theorem inland_verwendung_faelle :
    inInlaendischerBetriebsstaetteVerwendet true false = true ∧ inInlaendischerBetriebsstaetteVerwendet true true = false ∧
      inInlaendischerBetriebsstaetteVerwendet false false = false ∧ inInlaendischerBetriebsstaetteVerwendet false true = false := by
  decide

/-- Frist beim Ausscheiden: sieben und 15 Jahre; höhere Gewalt hebt die Frist auf. -/
theorem frist_ausscheiden_weitere :
    fristErfuelltBeiAusscheiden false 7 false false = true ∧ fristErfuelltBeiAusscheiden false 14 true false = false ∧
      fristErfuelltBeiAusscheiden false 15 true false = true ∧ fristErfuelltBeiAusscheiden false 15 false true = true ∧
      fristErfuelltBeiAusscheiden false 14 false true = false ∧ fristErfuelltBeiAusscheiden false 6 false false = false := by decide

/-- Waldnutzung: 70 Prozent, abgerundet. -/
theorem waldnutzung_beispiele :
    waldnutzungUebertragbarCent 100 = 70 ∧ waldnutzungUebertragbarCent 1000 = 700 ∧ waldnutzungUebertragbarCent 3 = 2 := by decide

/-- Die Rücklage ist die nicht übertragene stille Reserve. -/
theorem ruecklage_beispiele :
    uebertragungsruecklageCent 1000 300 = 700 ∧ uebertragungsruecklageCent 300 1000 = 0 ∧ uebertragungsruecklageCent 500 0 = 500 := by
  decide

/-- Ausscheiden von Wohnbauanleihen (Abs 5 Z 2 Satz 1 und 4): Der gewinnerhöhende Ansatz unterbleibt insoweit, als im Jahr des
    Ausscheidens begünstigte Wirtschaftsgüter angeschafft oder hergestellt werden (Ersatzbeschaffung). Eingabe: der Betrag
    des Freibetrags, der auf die ersatzbeschafften Wirtschaftsgüter entfällt (Cent). Annahme: „insoweit“ heißt betragsmäßig,
    höchstens bis zur Gewinnerhöhung.
    @key p10/abs5/z2/satz1 -/
def gewinnerhoehungWohnbauanleiheCent (freibetragFuerDieAnleiheCent ausgeschiedenNachMonaten ersatzbeschafftCent : Nat)
    (hoehereGewaltOderBehoerdlich : Bool) : Nat :=
  (if hoehereGewaltOderBehoerdlich then 0
    else if ausgeschiedenNachMonaten < behaltefristMonate then freibetragFuerDieAnleiheCent else 0) - ersatzbeschafftCent

/-- Soweit Wirtschaftsgüter oder Wohnbauanleihen der Ersatzbeschaffung dienen, kann dafür kein Freibetrag in Anspruch
    genommen werden: Die Bemessung des neuen Freibetrags ist um die ersatzbeschafften Kosten zu kürzen (Cent).
    @key p10/abs5/z2/satz4
    @key p10/abs5/z3/satz3 -/
def kostenFuerNeuenFreibetragCent (kostenCent ersatzbeschafftCent : Nat) : Nat := kostenCent - ersatzbeschafftCent

/-- Wohnbauanleihenersatzbeschaffung: Nach vorzeitiger Tilgung können innerhalb von zwei Monaten Wohnbauanleihen angeschafft
    werden. Eingabe: Tilgungstag und Anschaffungstag; der Tag zwei Monate nach der Tilgung ist noch rechtzeitig.
    @key p10/abs5/z3/satz1 -/
def wohnbauanleiheErsatzRechtzeitig (tilgung anschaffung : Datum) : Bool :=
  !Datum.lt anschaffung tilgung && !Datum.lt (Datum.plusMonate tilgung 2) anschaffung

/-- Grenzfälle der Ersatzbeschaffung bei Wohnbauanleihen. -/
theorem wohnbauanleihe_ersatz :
    gewinnerhoehungWohnbauanleiheCent 100000 10 40000 false = 60000 ∧ gewinnerhoehungWohnbauanleiheCent 100000 10 100000 false = 0 ∧
      gewinnerhoehungWohnbauanleiheCent 100000 10 150000 false = 0 ∧ gewinnerhoehungWohnbauanleiheCent 100000 10 0 false = 100000 ∧
      gewinnerhoehungWohnbauanleiheCent 100000 48 0 false = 0 ∧ gewinnerhoehungWohnbauanleiheCent 100000 10 0 true = 0 ∧
      kostenFuerNeuenFreibetragCent 100000 40000 = 60000 ∧ kostenFuerNeuenFreibetragCent 40000 100000 = 0 ∧
      wohnbauanleiheErsatzRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 5, 15⟩ = true ∧ wohnbauanleiheErsatzRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 5, 16⟩ = false ∧
      wohnbauanleiheErsatzRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 3, 14⟩ = false ∧ wohnbauanleiheErsatzRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 3, 15⟩ = true := by decide

/-- Rundung: Der Investitionsfreibetrag ist auf Cent abgerundet; bei 105 Cent Kosten sind es 10 Cent (zehn Prozent) bzw. 15 Cent
    (15,75 abgerundet) bei Ökologisierung. -/
theorem investitionsfreibetrag_abgerundet :
    investitionsfreibetragCent 105 12 .nein false = some 10 ∧ investitionsfreibetragCent 105 12 .ja false = some 15 := by decide

/-! ## § 11 Abs 1 Z 2: Monate eines Rumpfwirtschaftsjahres -/

/-- Die Monatszahl eines Wirtschaftsjahres aus `volleMonate` vollen Monaten und `restTage` weiteren Tagen. Ob ein
    angebrochener Monat als Monat zählt (`angefangeneZaehlen`), sagt § 11 Abs 1 Z 2 nicht. -/
def ifbMonate (angefangeneZaehlen : Bool) (volleMonate restTage : Nat) : Nat :=
  volleMonate + (if angefangeneZaehlen && decide (0 < restTage) then 1 else 0)

/-- Die Lesarten weichen genau dann ab, wenn das Wirtschaftsjahr einen angebrochenen Monat hat. -/
theorem ifb_monate_lesarten_weichen_ab_gdw (volleMonate restTage : Nat) :
    ifbMonate true volleMonate restTage ≠ ifbMonate false volleMonate restTage ↔ 0 < restTage := by
  unfold ifbMonate
  by_cases h : 0 < restTage <;> simp [h]

/-- Rumpfwirtschaftsjahr 1. Jänner bis 15. Juli (sechs volle Monate und 15 Tage), 1 000 000 Euro Kosten ohne
    Ökologisierung: mit angefangenen Monaten 58 333,33 Euro, nur volle Monate 50 000 Euro. -/
theorem ifb_monate_fall :
    investitionsfreibetragCent 100000000 (ifbMonate true 6 15) .nein false = some 5833333 ∧
    investitionsfreibetragCent 100000000 (ifbMonate false 6 15) .nein false = some 5000000 := by
  decide

end AustrianLawLean.EStG.Gewinnfreibetrag
