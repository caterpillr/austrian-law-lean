import AustrianLawLean.NO.Disziplinar
import AustrianLawLean.NO.FreiwilligeFeilbietung
import AustrianLawLean.NO.Amtsunfaehigkeit
import AustrianLawLean.NO.Strafbestimmungen

/-!
# Notare: Wann gilt welche Bestimmung? Inkrafttreten und Übergangsrecht (§ 189 NO und die Artikel)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, NO (Gesetzesnummer `10001677`): § 189 (`NOR40280325`), Art. 6 (`NOR40045876`), Art. 16 (`NOR40094880`), Art. 1 (`NOR40196785`), Art. 6 (`NOR40216580`), Art. 8 (`NOR40221803`), Art. 9 (`NOR40190368`), Art. 25 (`NOR40182062`), Art. 115 (`NOR40203021`), Art. 11 § 12 (`NOR40154388`), Art. 17 § 6 (`NOR40156022`), Art. 5 (`NOR40015981`), Art. 7 § 1 (`NOR40066099`), Art. 10 (`NOR40030074`), Art. 10 § 2 (`NOR40079140`), Art. 10 § 4 (`NOR40079141`), Art. 11 § 5 (`NOR40114752`), Art. 11 § 5 (`NOR40154385`), Art. 11 § 6 (`NOR40114753`), Art. 11 § 6 (`NOR40154386`), Art. 11 § 7 (`NOR40114754`), Art. 11 § 7 (`NOR40154387`), Art. 11 § 8 (`NOR40114755`), Art. 11 § 9 (`NOR40114756`), Art. 11 § 10 (`NOR40114757`), Art. 11 § 11 (`NOR40114758`), Art. 11 § 15 (`NOR40115414`), Art. 12 § 1 (`NOR40097931`), Art. 13 § 4 (`NOR40072237`), Art. 13 § 5 (`NOR40072238`), Art. 13 § 6 (`NOR40072239`), Art. 13 § 7 (`NOR40072240`), Art. 13 § 8 (`NOR40072241`), Art. 13 § 9 (`NOR40072242`), Art. 13 § 10 (`NOR40072243`), Art. 13 § 11 (`NOR40072244`), Art. 13 § 15 (`NOR40073979`), Art. 13 § 18 (`NOR40079138`), Art. 13 § 19 (`NOR40079139`), Art. 17 § 3 (`NOR40156020`), Art. 17 § 4 (`NOR40156021`), Art. 17 § 6 (`NOR40114709`), Art. 17 § 7 (`NOR40094882`), Art. 17 § 8 (`NOR40094883`), Art. 17 § 9 (`NOR40094884`), Art. 17 § 11 (`NOR40094885`), Art. 17 § 12 (`NOR40094887`), Art. 18 § 1 (`NOR40109639`), Art. 18 § 4 (`NOR40109640`), Art. 31 (`NOR40046867`), Art. 32 § 2 (`NOR40047005`), Art. 96 (`NOR40021908`).

Die Tabelle enthält nur Sätze, die einen Anwendungsstichtag nennen (‚auf … anzuwenden, die nach dem …‘, ‚bis spätestens …‘, ‚mit Ablauf des …
anhängig‘). Je Zeile stehen die Bestimmungen, der Stichtag, die Regelart (neues Recht für Ereignisse danach; altes Recht für Ereignisse bis
dahin; anhängige Verfahren gehen über; Sonderregel für alte Fälle; Nachweisfrist), die Anknüpfung, der Satzschlüssel und wenn nötig eine
Bedingung. Mit Bedingung antwortet die Tabelle nicht mit neuem oder altem Recht, sondern nennt die Bedingung. Reine Inkrafttretensregeln sind
nicht modelliert; die Fassungen und ihre Geltungstage stehen im Stand des Gesetzes (stand/).

Zitate:
* **§ 189 NO und die Artikel:**
  * § 189 Abs 1 Satz 1: „§§ 70, 71, 72, 96 und 148 in der Fassung des Erbrechts-Änderungsgesetzes 2015, BGBl. I Nr. 87/2015, treten mit 1. Jänner 2017 in Kraft.“
  * § 189 Abs 1 Satz 2: „§ 70 ist auf letztwillige Verfügungen anzuwenden, die nach dem 31. Dezember 2016 errichtet wurden.“
  * § 189 Abs 2 Satz 1: „§ 117a Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 39/2016 tritt mit 1. Jänner 2017 in Kraft.“
  * § 189 Abs 2 Satz 2: „Auf Personen, die bis spätestens 31. Dezember 2016 einen Antrag auf Zulassung zur Gerichtspraxis gestellt und zum Zeitpunkt der Antragstellung alle Zulassungsvoraussetzungen nach § 1 Abs. 1 und § 2 des Rechtspraktikantengesetzes, BGBl. Nr. 644/1987, erfüllt haben, ist § 117a Abs. 2 erster und letzter Satz – auch im Falle späterer Unterbrechungen der Gerichtspraxis – jeweils in der bis zum 31. Dezember 2016 geltenden Fassung weiter anzuwenden.“
  * § 189 Abs 3: „§ 1a, § 13 Abs. 1, 2 und 5, § 41, § 68 Abs. 1 lit. g, § 79 Abs. 3, § 119 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 50/2016 treten mit 1. Juli 2016 in Kraft.“
  * § 189 Abs 4 Satz 1: „§ 6 Abs. 3 und 3a, § 36a Abs. 1, § 36b Abs. 3, 6 erster bis dritter Satz und Abs. 9 bis 11, § 36c Abs. 1, 1a, 2 und 5, § 37a, § 49 Abs. 3 erster und zweiter Satz, § 62 Abs. 1, § 63 Abs. 2, § 78 Abs. 1, § 117 Abs. 1, 4 und 5, § 141b Abs. 1 und 2 sowie § 162 Abs. 1 in der Fassung des Berufsrechts-Änderungsgesetzes 2016, BGBl. I Nr. 10/2017, treten mit 1. Jänner 2017 in Kraft.“
  * § 189 Abs 4 Satz 2: „§ 36a Abs. 2 bis 4, § 36b Abs. 4, 6 letzter Satz und Abs. 8, § 36d, § 36e, § 36f, § 49 Abs. 3 dritter bis fünfter Satz, § 154 Abs. 1, § 158 Abs. 1 sowie § 159 Abs. 3 in der Fassung des Berufsrechts-Änderungsgesetzes 2016 treten mit 26. Juni 2017 in Kraft.“
  * § 189 Abs 5 Satz 1: „Hat ein Notariatskandidat auf der Grundlage der bis zum 31. Dezember 2016 maßgeblichen Rechtslage beschäftigungslose Zeiten im Sinn des § 6 Abs. 3 Z 4 in der Fassung vor dem Berufsrechts-Änderungsgesetz 2016 verbracht, so ist auf Antrag des Notars oder Notariatskandidaten auf diese Zeiten bereits § 6 Abs. 3 Z 4 in der Fassung des Berufsrechts-Änderungsgesetzes 2016 anzuwenden.“
  * § 189 Abs 5 Satz 2: „Zeiten, die der Notariatskandidat auf der Grundlage einer gemäß § 117 Abs. 5 Z 6 getroffenen Vereinbarung verbracht hat, sind im Rahmen des § 6 Abs. 3 Z 4 und Abs. 3a unter der Voraussetzung zu berücksichtigen, dass diese Zeiten nach dem 31. Dezember 2016 zurückgelegt worden sind.“
  * § 189 Abs 6 Satz 1: „§§ 134 und 134a in der Fassung des 2. Erwachsenenschutz-Gesetzes, BGBl. I Nr. 59/2017 (2. ErwSchG), treten mit 1. Jänner 2018, §§ 6 Abs. 1, 140h, 154 Abs. 1a und 180 in der Fassung des 2. Erwachsenenschutz-Gesetzes, BGBl. I Nr. 59/2017 (2. ErwSchG), treten mit 1. Juli 2018 in Kraft.“
  * § 189 Abs 6 Satz 2: „Ein Notar kann sich nach dem 31. Dezember 2017 in die Liste nach § 134 Abs. 2 Z 16 eintragen lassen.“
  * § 189 Abs 6 Satz 3: „Die Notariatskammer hat nach dem 30. Juni 2018 die Prüfung im Sinn des § 154 Abs. 1a in der Fassung des 2. ErwSchG vorzunehmen.“
  * § 189 Abs 6 Satz 4: „§ 140h in der Fassung des 2. ErwSchG ist auf Eintragungen im Österreichischen Zentralen Vertretungsverzeichnis nach dem 30. Juni 2018 anzuwenden.“
  * § 189 Abs 7: „§ 36b Abs. 6 dritter Satz und § 36f Abs. 2 Z 7 in der Fassung des Bundesgesetzes BGBl. I Nr. 136/2017 treten mit dem der Kundmachung dieses Bundesgesetzes folgenden Tag in Kraft.“
  * § 189 Abs 8: „§ 37 Abs. 3a, § 55 Abs. 4, § 82 Abs. 1, § 113 lit. f und g, § 134 Abs. 4, § 140a Abs. 2 Z 11 und Abs. 3, § 140b Abs. 1 Z 5, 6 und 7 sowie Abs. 7, § 140i, § 140j, § 140k und § 168 in der Fassung des Materien-Datenschutz-Anpassungsgesetzes 2018, BGBl. I Nr. 32/2018, treten mit 25. Mai 2018 in Kraft.“
  * § 189 Abs 9: „§§ 19 Abs 1 lit. g und 140h Abs. 2 Z 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2018, treten mit 1. August 2018 in Kraft.“
  * § 189 Abs 10 Satz 1: „§ 36a Abs. 3, § 36b Abs. 7, 8 und 9 sowie § 36c Abs. 5 in der Fassung des Elektronische Notariatsform-Gründungsgesetzes, BGBl. I Nr. 71/2018, treten mit dem der Kundmachung dieses Bundesgesetzes folgenden Tag in Kraft.“
  * § 189 Abs 10 Satz 2: „§ 69b, § 79 Abs. 1, 2, 2a, 5, 6 und 9 sowie § 140a Abs. 2 Z 8 in der Fassung dieses Bundesgesetzes treten mit 1. Jänner 2019 in Kraft.“
  * § 189 Abs 11: „§ 36a Abs. 2, § 36b Abs. 12, § 36c Abs. 1a und 4 Z 2, § 37 Abs. 3a bis 9, § 140a Abs. 2 Z 12 und 13, § 154 Abs. 1 und 2 sowie § 161 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 61/2019 treten mit 1. August 2019 in Kraft.“
  * § 189 Abs 12 Satz 1: „§ 6 Abs. 2, § 7 Abs. 1, § 19 Abs. 1, § 79 Abs. 2, 2a und 5, § 119 Abs. 1, § 125a Abs. 2 Z 3 und 6 sowie § 140a Abs. 2 Z 5, 8, 13 und 14 in der Fassung des Berufsrechts-Änderungsgesetzes 2020, BGBl. I Nr. 19/2020, treten mit 1. April 2020 in Kraft.“
  * § 189 Abs 12 Satz 2: „§ 36b Abs. 2 bis 8, 10 und 11, § 36d, § 37 Abs. 5 bis 7, § 49 Abs. 3, § 55 Abs. 1 Z 1 und 2, § 69b Abs. 2 Z 1 und § 154 Abs. 3 bis 8 in der Fassung des Berufsrechts-Änderungsgesetzes 2020 treten mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt in Kraft.“
  * § 189 Abs 13 Satz 1: „§§ 90a, 125b und 135 Abs. 5 treten mit Ablauf des Tages der Kundmachung des Bundesgesetzes BGBl. I Nr. 24/2020 in Kraft.“
  * § 189 Abs 13 Satz 2: „§ 90a tritt mit Ablauf des 31. Dezember 2020 außer Kraft.“
  * § 189 Abs 14: „§§ 69b Abs. 1, 79 Abs. 9 und 90a in der Fassung des Bundesgesetzes BGBl. I Nr. 157/2020 treten mit 1. Jänner 2021 in Kraft.“
  * § 189 Abs 15: „§ 87c Abs. 3 in der Fassung des Bundesgesetzes Gesamtreform des Exekutionsrechts – GREx, BGBl. I Nr. 86/2021, tritt mit 1. Juli 2021 in Kraft.“
  * § 189 Abs 16 Satz 1: „§ 6 Abs. 2, § 6a Abs. 1, § 11 Abs. 3, § 33 Abs. 1, 3 und 4, § 62 Abs. 1, § 63 Abs. 2, § 68 Abs. 1, § 69b Abs. 4a, § 78 Abs. 1, § 79 Abs. 9 und 10, § 82 Abs. 3 und 4, § 119 Abs. 3, § 125a Abs. 3, § 125b Abs. 1, § 131 Abs. 2, § 131a, § 135 Abs. 4a, § 141d Abs. 3a, § 141f Abs. 2a sowie § 154 Abs. 1 in der Fassung des Berufsrechts-Änderungsgesetzes 2022, BGBl. I Nr. 71/2022, treten mit 1. Juli 2022 in Kraft.“
  * § 189 Abs 16 Satz 2: „§ 140h Abs. 2 in der Fassung des Berufsrechts-Änderungsgesetzes 2022 tritt mit 1. März 2023 in Kraft.“
  * § 189 Abs 17: „§ 140h Abs. 8 in der Fassung des Bundesgesetzes BGBl. I Nr. 147/2022 tritt mit 1. Juli 2023 in Kraft.“
  * § 189 Abs 18 Satz 1: „In der Fassung des Berufsrechts-Änderungsgesetzes 2024, BGBl. I Nr. 93/2024, treten in Kraft:“
  * § 189 Abs 18 Z 1: „§ 7 Abs. 1 Z 3, § 56 Abs. 1, § 59 Abs. 1 und 3, § 60, § 61 Abs. 1 und 2, § 72, § 79 Abs. 10 und § 189 Abs. 16 und 17 mit Ablauf des Tages der Kundmachung,“
  * § 189 Abs 18 Z 2: „§ 11 Abs. 3 Z 4, § 23 Abs. 1 Z 2 und 3a, § 24 Abs. 2, § 25 Z 1 lit. a, § 52, § 55 Abs. 1 Z 1a, § 63 Abs. 1a, § 68 Abs. 1 lit. f, § 117a Abs. 3, § 121 Abs. 2 und § 140a Abs. 2 Z 8 mit 1. August 2024,“
  * § 189 Abs 18 Z 3: „§ 36a Abs. 5 und 6, § 37 Abs. 5 und 8, § 69b Abs. 5, § 82 Abs. 1 und 2, § 109a Abs. 7, § 112 Abs. 5, § 113, § 140a Abs. 2 Z 13, § 140d Abs. 1, § 154 Abs. 1, 3, 4 und 6, § 158 Abs. 1 Z 2 und § 161 Abs. 5 mit 1. Jänner 2025 und“
  * § 189 Abs 18 Z 4: „§ 140i Abs. 1 und 3 in der Fassung dieses Bundesgesetzes mit 15. Jänner 2025.“
  * § 189 Abs 19 Satz 1: „§ 117a Abs. 2 in der Fassung des Budgetbegleitgesetzes 2025, BGBl. I Nr. 25/2025, tritt mit 1. Juli 2025 in Kraft.“
  * § 189 Abs 19 Satz 2: „§ 117a Abs. 2 in der Fassung vor dem genannten Bundesgesetz ist auf Personen, die bis spätestens 30. Juni 2025 einen Antrag auf Zulassung zur Gerichtspraxis gestellt und zum Zeitpunkt der Antragstellung alle Zulassungsvoraussetzungen nach § 1 Abs. 1 und § 2 des Rechtspraktikantengesetzes erfüllt haben, weiter anzuwenden; dies gilt auch im Fall späterer Unterbrechungen der Gerichtspraxis.“
  * § 189 Abs 20: „§ 154 Abs. 3 und § 161 Abs. 5 in der Fassung des Informationsfreiheits-Anpassungsgesetzes, BGBl. I Nr. 50/2025, treten mit 1. September 2025 in Kraft.“
  * § 189 Abs 21: „§ 117a Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 23/2026 tritt mit Ablauf des Tages der Kundmachung dieses Bundesgesetzes in Kraft.“
  * § 189 Abs 22 Satz 1: „§ 67 Abs. 1, § 70, § 75 Abs. 1 und 2, § 96 Abs. 1, § 111 Abs. 1 in der Fassung des Budgetbegleitgesetzes 2027-2028, BGBl. I Nr. 62/2026, treten mit 1. August 2026 in Kraft; § 73 Abs. 3 und § 74 sowie § 111 Abs. 2 treten mit Ablauf des 31. Juli 2026 außer Kraft.“
  * § 189 Abs 22 Satz 2: „Die Gültigkeit der vor dem 1. August 2026 nach diesen Bestimmungen errichteten und bei einem Notar hinterlegten letztwilligen Anordnungen bleiben von den Änderungen unberührt.“
  * § 189 Abs 23 Satz 1: „In der Fassung des Bundesgesetzes BGBl. I Nr. 63/2026 treten“
  * § 189 Abs 23 Z 1: „§ 79 Abs. 2b und § 140a Abs. 2 Z 8 mit 1. August 2026 und“
  * § 189 Abs 23 Z 2: „§ 140h Abs. 4 Z 4a mit 1. Dezember 2026“
  * § 189 Abs 23 Schlussteil Satz 1: „in Kraft.“
  * § 189 Abs 23 Schlussteil Satz 2: „§ 79 Abs. 2b ist auf Beurkundungen anzuwenden, die nach dem 31. Juli 2026 vorgenommen werden.“
  * Art 5 Z 2 Satz 1: „Art. I Z 6 (§ 30 NO) ist auf Notare anzuwenden, die nach dem 31. Mai 1999 ernannt werden.“
  * Art 5 Z 2 Satz 2: „Notare, die im Zeitpunkt des Inkrafttretens bereits ernannt sind, haben bis zum 31. Dezember 1999 den Abschluß einer dem § 30 NO entsprechenden Haftpflichtversicherung nachzuweisen.“
  * Art 5 Z 2 Satz 3: „(Anm.: Z 3 Inkrafttretensbestimmungen) (Anm.: Z 4 betrifft Notariatsprüfungsgesetz)“
  * Art 7 § 1 Satz 1: „(Anm.: Abs. 1 In-Kraft-Treten)“
  * Art 7 § 1 Abs 2: „§ 3b NO in der Fassung des Art. IV dieses Bundesgesetzes ist anzuwenden, wenn der Notariatsakt nach dem 20. Jänner 2005 aufgenommen wurde.“
  * Art 10 § 4 Satz 1: „(Anm.: Abs. 1 und 2 betreffen andere Rechtsvorschrifent)“
  * Art 10 § 4 Abs 3: „Artikel VI ist auf alle Erklärungen anzuwenden, die nach dem 30. Juni 2007 beim Notar oder Rechtsanwalt bzw. bei der Österreichischen Notariatskammer einlangen.“
  * Art 11 § 5: „§ 14 Abs. 1 und 2 NO (Art. 2) ist anzuwenden, wenn die Ernennung zum Notar nach dem 31. Dezember 2009 erfolgt.“
  * Art 11 § 5: „§ 121 Abs. 1 NO (Art. 2) ist auf Bestellungen anzuwenden, die nach dem 31. August 2013 erfolgen.“
  * Art 11 § 6: „§ 62a NO (Art. 2) ist auf Notariatsakte und notarielle Protokolle anzuwenden, die nach dem 31. Dezember 2009 errichtet werden.“
  * Art 11 § 6: „§ 127 Abs. 2, § 160 Abs. 1 Z 1 und 3 und § 160 Abs. 5 NO (Art. 2) sind auf pflichtwidrige Verhaltensweisen anzuwenden, die nach dem 31. August 2013 gesetzt werden.“
  * Art 11 § 7: „§ 69 Abs. 3 NO (Art. 2) ist auf Notariatsakte anzuwenden, die nach dem 31. Dezember 2009 errichtet werden.“
  * Art 11 § 7: „§ 171 Abs. 2 erster Satz NO (Art. 2) ist anzuwenden, wenn die darin vorgesehenen Wahlen nach dem 31. August 2013 durchgeführt werden; die Amtsdauer der vor dem Inkrafttreten dieses Bundesgesetzes gewählten Organe bleibt unberührt.“
  * Art 11 § 8: „§§ 138 Abs. 1, 141f Abs. 1 bis 3, 167 Abs. 1 und 168 NO (Art. 2) sind auf Verfahren anzuwenden, in denen die angefochtenen Bescheide (Entscheidungen und Verfügungen) nach dem 31. Dezember 2009 ergangen sind.“
  * Art 11 § 9: „§ 158 NO (Art. 2) ist auf Disziplinarvergehen und Ordnungswidrigkeiten anzuwenden, die nach dem 31. Dezember 2009 begangen werden.“
  * Art 11 § 10: „§§ 164 Abs. 1 bis 3 und 169 Abs. 1 NO (Art. 2) sind anzuwenden, wenn das erstinstanzliche Verfahren oder das Berufungsverfahren nach dem 31. Dezember 2009 eingeleitet werden.“
  * Art 11 § 11: „§ 183 Abs. 1 und 1a NO (Art. 2) ist auf Verfahren zur Prüfung der bleibenden Unfähigkeit zur Amtsführung anzuwenden, die nach dem 31. Dezember 2009 eingeleitet werden.“
  * Art 12 § 1 Abs 1: „Soweit im Folgenden nichts anderes angeordnet ist, tritt dieses Bundesgesetz mit 1. Juli 2008 in Kraft.“
  * Art 12 § 1 Abs 2 Satz 1: „§§ 87a bis 87e Notariatsordnung (Art. I), sowie die Artikel II (Notariatsaktsgesetz), III (Gerichtskommissärsgesetz), IV (Außerstreitgesetz), VI (Notariatstarifgesetz) und VII (Gerichtskommissionstarifgesetz) treten mit 1. Jänner 2009 in Kraft und sind auf Aufträge anzuwenden, die dem Notar nach dem 31. Dezember 2008 erteilt werden.“
  * Art 12 § 1 Abs 2 Satz 2: „Auf Anträge auf Durchführung einer freiwilligen Feilbietung, die vor dem 1. Jänner 2009 bei Gericht eingelangt sind, bleiben die am 31. Dezember 2008 in Kraft stehenden Bestimmungen auch weiterhin anzuwenden.“
  * Art 12 § 1 Abs 3: „Die §§ 143 bis 152a, 154 Abs. 3 Notariatsordnung (Art. I) in der bisher geltenden Fassung sind von den Präsidentinnen und Präsidenten der Landesgerichte, die nach § 152 Notariatsordnung die Geschäfte der Archivsbeamten führen, für die Akten, Register, Behelfe und Verzeichnisse jener Notarstellen weiterhin anzuwenden, die vor dem 1. Juli 2008 verwaist sind.“
  * Art 12 § 1 Abs 4 Satz 1: „Die §§ 146 bis 148 Notariatsordnung (Art. I) sind auf Fälle des Verwaisens der Notarstelle anzuwenden, die sich nach dem Inkrafttreten dieses Bundesgesetzes verwirklicht haben.“
  * Art 12 § 1 Abs 4 Satz 2: „(Anm.: Abs. 5 betrifft das EuRAG)“
  * Art 13 § 4: „§§ 3 lit. d und 54 Abs. 1 NO (Art. I) sind auf Erklärungen anzuwenden, die der Verpflichtete nach dem 31. Dezember 2005 abgibt.“
  * Art 13 § 5: „Zeiten nach § 6 Abs. 3 Z 2 NO in der Fassung des Art. I Z 4 dieses Bundesgesetzes sind auf Antrag des Notariatskandidaten auch dann anzurechnen, wenn sie vor dem In-Kraft-Treten dieser Bestimmung verbracht worden sind.“
  * Art 13 § 6: „§ 19 Abs. 1 lit. a NO (Art. I) ist auf Resignationsanzeigen anzuwenden, die der Notar nach dem 31. Dezember 2005 abgibt.“
  * Art 13 § 7: „§ 19 Abs. 1 lit. d und g NO (Art. I) ist in Ansehung von rechtskräftigen Entscheidungen anzuwenden, deren Entscheidungsdatum nach dem 31. Dezember 2005 liegt.“
  * Art 13 § 8 Satz 1: „§ 19 Abs. 2 NO (Art. I) ist in Ansehung jener Erlöschensgründe anzuwenden, die sich nach § 19 Abs. 1 lit. a und d NO in der Fassung dieses Bundesgesetzes bestimmen.“
  * Art 13 § 8 Satz 2: „Gleiches gilt, wenn der Notar das 70. Lebensjahr nach dem 31. Dezember 2005 vollendet.“
  * Art 13 § 9: „Für Notar-Partnerschaften und Gesellschaften zur Ausübung der Rechtsanwaltschaft sind in Ansehung von §§ 22, 23 und 25 NO (Art. I) und §§ 1a, 1b und 21c RAO (Art. II) die Übergangsvorschriften des § 907 UGB sinngemäß anzuwenden.“
  * Art 13 § 10: „§ 44 Abs. 2 und 3 NO (Art. I) ist auf Notariatsurkunden anzuwenden, die nach dem 31. Dezember 2005 errichtet werden.“
  * Art 13 § 11: „§ 65 Abs. 3 NO (Art. I) ist auf Notariatsakte anzuwenden, die nach dem 31. Dezember 2005 errichtet werden.“
  * Art 13 § 15: „Auf alle Urkunden, die am 31. Dezember 2006 bereits im Urkundenarchiv des österreichischen Notariats (§ 140e NO) gespeichert sind, sind die bisher geltenden Bestimmungen weiter anzuwenden, es sei denn, sie werden den Anforderungen des § 91c GOG entsprechend in das dort vorgesehene Archiv eingestellt.“
  * Art 13 § 18 Satz 1: „Ein Notar, der vor dem 1. Juli 2007 Urkunden, die einer Eintragung im Grundbuch oder Firmenbuch dienen sollen und die dem Notar in Papierform in Urschrift vorliegen, in das Urkundenarchiv des österreichischen Notariats zum Zweck der Vorlage im elektronischen Rechtsverkehr einspeichert, ist hiebei als Gerichtskommissär tätig und bestätigt mit seiner elektronischen Signatur die Vollständigkeit und Richtigkeit der Übertragung der Urschrift der Papierurkunde in die elektronische Form.“
  * Art 13 § 18 Satz 2: „Zur Vorlage der Originalurkunde im Grundbuchs- oder Firmenbuchverfahren ist es diesfalls ausreichend, dem Gericht einen Link auf die gespeicherte Urkunde zu übermitteln, der im Wege des elektronischen Rechtsverkehrs einen Zugriff auf die gespeicherte Urkunde ermöglicht.“
  * Art 13 § 19: „Liegt kein Grund für die Neuanschaffung oder Änderung des Amtssiegels vor, so können die bis zum 30. Juni 2007 in Verwendung stehenden Amtssiegel nach der Notariatsordnung auch nach dem 30. Juni 2007 weiterverwendet werden.“
  * Art 17 § 3: „Die Zuständigkeit zur Weiterführung der mit Ablauf des 31. Dezember 2013 beim Ständigen Ausschuss der Österreichischen Notariatskammer in Angelegenheiten nach §§ 117a Abs. 4 und 118a Abs. 3 NO anhängigen Verfahren geht auf das Oberlandesgericht als Dienstgericht für Notare über.“
  * Art 17 § 4: „Die Zuständigkeit zur Weiterführung der mit Ablauf des 31. Dezember 2013 beim Berufungssenat in Ordnungsstrafsachen gemäß § 168 Abs. 1 NO anhängigen Verfahren geht auf das Oberlandesgericht als Disziplinargericht für Notare über.“
  * Art 17 § 6: „§§ 1 Abs. 2, 2 Abs. 4, 3, 5 Abs. 1a, 15 Abs. 2 und 30 Abs. 1, 1a und 3 RAO (Art. I), §§ 6 Abs. 1, 6a, 11 und 117a NO (Art. II), § 7 Notariatsprüfungsgesetz (Art. X) sowie § 2 Abs. 1 und § 7 Rechtsanwaltsprüfungsgesetz (Art. XI) sind erst auf rechtswissenschaftliche Studien anzuwenden, die nach dem 31. August 2009 begonnen werden, wobei die Fortsetzung des Studiums an einer anderen Universität keinen Einfluss auf den schon begonnen Fristenlauf hat; liegen dem zur Ausübung der Rechtsanwaltschaft oder für die Ernennung zum Notar erforderlichen Studium des österreichischen Rechts (§§ 3 RAO, 6a NO) mehrere Studien zu Grunde (§ 54 ff. Universitätsgesetz 2002), so ist die ab dem 1. September 2009 geltende Rechtslage auch bereits dann anzuwenden, wenn lediglich das abschließende rechtswissenschaftliche Studium, durch dessen Absolvierung die Voraussetzungen des § 3 RAO bzw. § 6a NO insgesamt erfüllt werden, nach dem 31. August 2009 begonnen wird.“
  * Art 17 § 7: „§ 3 Abs. 4 RAO (Art. I), § 6a Abs. 4 NO (Art. II) und Art. III Z 4 (erster Abschnitt des ABAG) sind auf Studienabschlüsse, die zur Berufsausübung dienen sollen, anzuwenden, wenn der Antrag des Berufswerbers nach dem 31. August 2009 bei der jeweils zuständigen Kammer beziehungsweise bei der Ausbildungsprüfungskommission eingebracht wird.“
  * Art 17 § 8: „§ 2 Abs. 3 Z 1 RAO (Art. I) und § 6 Abs. 3 Z 3 NO (Art. II) sind erst auf universitäre Ausbildungen, mit denen ein weiterer rechtswissenschaftlicher akademischer Grad erlangt wurde, anzuwenden, wenn diese nach dem 31. August 2009 begonnen wurden.“
  * Art 17 § 9: „§ 2 Abs. 1 RAO (Art. I) sowie § 6 Abs. 3 Z 4 und Abs. 3a NO (Art. II) sind erst auf Ausbildungszeiten anzuwenden, die nach dem 31. Dezember 2007 liegen.“
  * Art 17 § 11: „§ 57 Abs. 1 und 2 RAO (Art. I) und § 186 NO (Art. II) sind auf Verhaltensweisen anzuwenden, die nach dem 31. Dezember 2007 gesetzt werden.“
  * Art 18 § 4: „Auf vor dem Inkrafttreten dieses Bundesgesetzes geschlossene Ehepakte sind die bisher geltenden Bestimmungen weiter anzuwenden.“
  * Art 32 § 2 Abs 1: „§ 5 NO in der Fassung dieses Bundesgesetzes ist anzuwenden, wenn das Verfahren nach dem 31. Dezember 2004 anhängig gemacht wurde oder das Datum der angefochtenen Entscheidung nach dem 31. Dezember 2004 liegt.“
  * Art 32 § 2 Abs 2: „§ 111 NO in der Fassung dieses Bundesgesetzes ist auf Verlassenschaftsverfahren anzuwenden, die nach dem 31. Dezember 2004 erstmals bei Gericht oder beim Gerichtskommissär anhängig gemacht wurden, sofern sie nicht früher hätten eingeleitet werden können.“
  * Art 96 Z 1 Satz 1: „Die Bestimmungen dieses Abschnitts treten – soweit im Folgenden nichts anderes bestimmt ist – mit 1. Jänner 2002 in Kraft.“
  * Art 96 Z 1 Satz 2: „(Anm.: Z 2 und 3 betreffen andere Rechtsvorschriften)“
  * Art 96 Z 4 Satz 1: „Die Art. 36 Z 2 (§ 258 Abs. 1 AktG), 39 (Ausbeutungsverordnung), 47 (Eisenbahnbuchanlegungsgesetz), 50 (Firmenbuchgesetz), 51 (Fortpflanzungsmedizingesetz), 55 (GmbH-Gesetz), 58 (HGB), 61 Z 4 und 5 (§§ 137 Abs. 1, 142 Kartellgesetz), 69 Z 7 (§ 186 Notariatsordnung), 74 Z 3 und 4 (§§ 20, 21 Produktsicherheitsgesetz 1994), 75 Z 9 (§ 57 Rechtsanwaltsordnung), 80 Z 2 (§ 41 Rohrleitungsgesetz), 81 (Scheckgesetz), 83 Z 2 (§ 11 Abs. 2 Tiroler Grundbuchsanlegungsreichsgesetz), 83 Z 2 (§ 11 Abs. 2 Vorarlberger Grundbuchsanlegungsreichsgesetz) sowie 94 Z 4 bis 6 und 10 (§§ 199 Abs. 1, 200 Abs. 1, 220 Abs. 1, 448a Abs. 1 ZPO) sind auf Handlungen anzuwenden, die nach dem 31. Dezember 2001 gesetzt worden sind.“
  * Art 96 Z 4 Satz 2: „(Anm.: Z 5 bis 24 betreffen andere Rechtsvorschriften)“
  * Art 96 Z 25 Satz 1: „Der Art. 69 Z 2 bis 5 (§§ 127 Abs. 2, 156 Abs. 1 Z 3 und Z 4 sowie 158 Abs. 1 Z 2 und Abs. 5 Z 3 Notariatsordnung) ist auf Standespflichtverletzungen anzuwenden, die nach dem 31. Dezember 2001 begangen worden sind.“
  * Art 96 Z 25 Satz 2: „(Anm.: Z 26 bis 30 betreffen andere Rechtsvorschriften)“
* **Ohne eigene Rechtsfolge (nicht modelliert):**
  * Art 6: „Durch Art. I (§§ 8a, 8b, 8c, 9 Abs. 4 und 5, 9a, 12 Abs. 3 und 4 sowie 21b Abs. 2 RAO) dieses Bundesgesetzes im Verein mit dem geltenden § 23 RAO und dem Bundesgesetz vom 28. Juni 1990, BGBl. Nr. 474, über das Disziplinarrecht der Rechtsanwälte und Rechtsanwaltsanwärter (Disziplinarstatut für Rechtsanwälte und Rechtsanwaltsanwärter) sowie durch Art. V (§§ 36a, 36b, 36c, 37 Abs. 4 und 5, 37a, 49 Abs. 3 und 4 sowie 117 Abs. 1 NO) dieses Bundesgesetzes im Verein mit den geltenden Bestimmungen des X. Hauptstücks der NO wird die Richtlinie 91/308/EWG des Rates, ABl. Nr. L 166 vom 28. Juni 1991, in der Fassung der Richtlinie 2001/97/EG des Europäischen Parlaments und des Rates vom 4. Dezember 2001 zur Verhinderung der Nutzung des Finanzsystems zum Zwecke der Geldwäsche, ABl. Nr. L 344 vom 28. Dezember 2001, für den Bereich der Notare und Rechtsanwälte umgesetzt.“
  * Art 16 Satz 1: „Durch dieses Bundesgesetz werden“
  * Art 16 Z 1: „die Richtlinie 2005/60/EG des Europäischen Parlaments und des Rates vom 26. Oktober 2005 zur Verhinderung der Nutzung des Finanzsystems zum Zwecke der Geldwäsche und der Terrorismusfinanzierung (ABl. Nr. L 309 vom 25.11.2005, S. 15) und die Richtlinie 2006/70/EG der Kommission vom 1. August 2006 mit Durchführungsbestimmungen für die Richtlinie 2005/60/EG des Europäischen Parlaments und des Rates hinsichtlich der Begriffsbestimmung von „politisch exponierten Personen“ und der Festlegung der technischen Kriterien für vereinfachte Sorgfaltspflichten sowie für die Befreiung in Fällen, in denen nur gelegentlich oder in sehr eingeschränktem Umfang Finanzgeschäfte getätigt werden (ABl. Nr. L 214 vom 4.8.2006, S. 29), in Art. I (§§ 8a bis 8f, 9, 9a und 12 RAO im Verein mit den geltenden §§ 21b Abs. 2 und 23 RAO sowie dem Bundesgesetz vom 28. Juni 1990, BGBl. Nr. 474, über das Disziplinarrecht der Rechtsanwälte und Rechtsanwaltsanwärter – Disziplinarstatut für Rechtsanwälte und Rechtsanwaltsanwärter) und Art. II (§§ 36a bis 36f, 37, 37a, 49 und 154 NO im Verein mit dem geltenden § 117 sowie den Bestimmungen des X. Hauptstücks der NO) sowie Art. XX (§ 20 RAPG und § 20 NPG) umgesetzt,“
  * Art 16 Z 2 Satz 1: „die Richtlinie 2005/36/EG des Europäischen Parlaments und des Rates vom 7. September 2005 über die Anerkennung von Berufsqualifikationen (ABl. Nr. L 255 vom 30.9.2005, S. 22) in Art. III (ABAG) und Art. V (§§ 24, 31, 32 und 37 EIRAG im Verein mit den geltenden Bestimmungen des 3. und 4.“
  * Art 16 Z 2 Satz 2: „Hauptstücks des EIRAG) umgesetzt.“
  * Art 1 Satz 1: „Durch dieses Bundesgesetz werden“
  * Art 1 Z 1: „Art. 30 und 31 der Richtlinie (EU) 2015/849 zur Verhinderung der Nutzung des Finanzsystems zum Zwecke der Geldwäsche und der Terrorismusfinanzierung, zur Änderung der Verordnung (EU) Nr. 648/2012 des Europäischen Parlaments und des Rates und zur Aufhebung der Richtlinie 2005/60/EG des Europäischen Parlaments und des Rates und der Richtlinie 2006/70/EG der Kommission, ABl. Nr. L 141 vom 05.06.2015 S. 73, und“
  * Art 1 Z 2: „Art. 1 der Richtlinie (EU) 2016/2258 zur Änderung der Richtlinie 2011/16/EU bezüglich des Zugangs von Steuerbehörden zu Informationen zur Bekämpfung der Geldwäsche, ABl. Nr. L 342 vom 16.12.2016 S. 1 im Hinblick auf den Zugang der Abgabenbehörden zu den Mechanismen, Verfahren, Dokumenten und Informationen gemäß Art. 30 und 31 der Richtlinie (EU) 2015/849“
  * Art 1 Schlussteil: „umgesetzt.“
  * Art 6: „Mit Art. 1 bis 3 dieses Bundesgesetzes wird die Richtlinie (EU) 2015/849 zur Verhinderung der Nutzung des Finanzsystems zum Zwecke der Geldwäsche und der Terrorismusfinanzierung, zur Änderung der Verordnung (EU) Nr. 648/2012 und zur Aufhebung der Richtlinie 2005/60/EG und der Richtlinie 2006/70/EG, ABl. Nr. L 141 vom 5.6.2015 S. 73, umgesetzt.“
  * Art 8 Satz 1: „Mit“
  * Art 8 Z 1: „Art. 1 bis 3 dieses Bundesgesetzes wird die Richtlinie (EU) 2018/843 zur Änderung der Richtlinie (EU) 2015/849 zur Verhinderung der Nutzung des Finanzsystems zum Zwecke der Geldwäsche und der Terrorismusfinanzierung und zur Änderung der Richtlinien 2009/138/EG und 2013/36/EU, ABl. Nr. L 156 vom 19.6.2018, S. 43, und“
  * Art 8 Z 2: „Art. 1 und 3 dieses Bundesgesetzes wird die Richtlinie (EU) 2018/958 über eine Verhältnismäßigkeitsprüfung vor Erlass neuer Berufsreglementierungen, ABl. Nr. L 173 vom 9.7.2018, S. 25,“
  * Art 8 Schlussteil: „umgesetzt.“
  * Art 9: „Mit Art. 1, 2 und 4 dieses Bundesgesetzes wird die Richtlinie (EU) 2015/849 zur Verhinderung der Nutzung des Finanzsystems zum Zwecke der Geldwäsche und der Terrorismusfinanzierung, zur Änderung der Verordnung (EU) Nr. 648/2012 und zur Aufhebung der Richtlinie 2005/60/EG und der Richtlinie 2006/70/EG, ABl. Nr. L 141 vom 5.6.2015 S. 73 umgesetzt.“
  * Art 25: „Dieses Gesetz wurde unter Einhaltung der Bestimmungen der Richtlinie (EU) 2015/1535 über ein Informationsverfahren auf dem Gebiet der technischen Vorschriften und der Vorschriften für die Dienste der Informationsgesellschaft (kodifizierter Text), ABl. Nr. L 241 vom 17.09.2015 S. 1, notifiziert (Notifikationsnummer: 2016/142/A).“
  * Art 115 Abs 1 Satz 1: „Art. 103, 104, 105, 106, 107, 108, 109, 112 und 114 dieses Bundesgesetzes dienen der Durchführung der Verordnung (EU) 2016/679 zum Schutz natürlicher Personen bei der Verarbeitung personenbezogener Daten, zum freien Datenverkehr und zur Aufhebung der Richtlinie 95/46/EG (Datenschutz-Grundverordnung), ABl. Nr. L 119 vom 4.5.2016 S. 1.“
  * Art 115 Abs 1 Satz 2: „(Anm.: Abs. 2 betrifft andere Rechtsvorschriften)“
  * Art 11 § 12: „Die in diesem Bundesgesetz verwendeten personenbezogenen Ausdrücke betreffen, soweit dies inhaltlich in Betracht kommt, Frauen und Männer gleichermaßen.“
  * Art 17 § 6: „Die in diesem Bundesgesetz verwendeten personenbezogenen Ausdrücke betreffen, soweit dies inhaltlich in Betracht kommt, Frauen und Männer gleichermaßen.“
  * Art 5 Satz 1: „(Anm.: Z 1 Inkrafttretensbestimmungen)“
  * Art 5 Z 5 Satz 1: „Maßnahmen zur Vollziehung dieses Bundesgesetzes können bereits von dem der Kundmachung dieses Bundesgesetzes folgenden Tag an getroffen werden.“
  * Art 5 Z 5 Satz 2: „Sie dürfen frühestens mit dem Inkrafttreten dieses Bundesgesetzes in Wirksamkeit gesetzt werden.“
  * Art 5 Z 6 Satz 1: „Verweisungen in diesem Bundesgesetz auf andere Rechtsvorschriften des Bundes sind als Verweisungen auf die jeweils geltende Fassung zu verstehen.“
  * Art 5 Z 6 Satz 2: „Wird in anderen Bundesgesetzen auf Bestimmungen verwiesen, an deren Stelle mit dem Inkrafttreten dieses Bundesgesetzes neue Bestimmungen wirksam werden, so sind diese Verweisungen auf die entsprechenden neuen Bestimmungen zu beziehen.“
  * Art 10 Satz 1: „Mit Rücksicht auf dieses Bundesgesetz dürfen bereits von dem seiner Kundmachung folgenden Tag an Verordnungen erlassen sowie sonstige organisatorische und personelle Maßnahmen getroffen werden.“
  * Art 10 Satz 2: „Die Verordnungen dürfen frühestens mit 1. Jänner 2003 in Wirksamkeit gesetzt werden.“
  * Art 10 § 2: „Bei allen personenbezogenen Bezeichnungen gilt die gewählte Form für beide Geschlechter.“
  * Art 11 § 15: „Die in diesem Bundesgesetz verwendeten personenbezogenen Ausdrücke betreffen, soweit dies inhaltlich in Betracht kommt, Frauen und Männer gleichermaßen.“
  * Art 12 § 1 Abs 2 Satz 3: „Von der Neuregelung unberührt bleiben Versteigerungen durch Gerichte oder Gebietskörperschaften sowie in Sondergesetzen vorgesehene Versteigerungen.“
  * Art 17 § 12: „§ 5 Abs. 1 NO (Art. II) berührt nicht die Befugnisse jener Personen, die in die Verteidigerliste eingetragen sind.“
  * Art 18 § 1: „Bei allen personenbezogenen Bezeichnungen gilt die gewählte Form für beide Geschlechter.“
  * Art 31 Satz 1: „Mit Rücksicht auf dieses Bundesgesetz dürfen bereits von dem seiner Kundmachung folgenden Tag an Verordnungen erlassen sowie sonstige organisatorische und personelle Maßnahmen getroffen werden.“
  * Art 31 Satz 2: „Die Verordnungen dürfen frühestens mit dem 1. Jänner 2005 in Wirksamkeit gesetzt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: Justiz, Rechtssätze `NO §189`: 0 Treffer; VwGH: 0 Treffer.

## Spannungen

**Wortlautfragen:**
* Art. 32 § 2 Abs 1 knüpft an zwei Ereignisse (Anhängigmachen oder Datum der angefochtenen Entscheidung).
* Art. 17 § 6 erweitert den Kreis der Studien: Bei mehreren Studien genügt, dass das abschließende nach dem 31. August 2009 begonnen wird.
* Art. 18 § 4 nennt den Tag des Inkrafttretens nicht; als Tag ist der 1. Jänner 2010 angenommen.

## Befunde

* Die Übergangsbestimmungen knüpfen an Ereignisse an, nicht an den Tag der Betrachtung; wer eine Regel anwendet, braucht den Ereignistag (etwa
  die Begehung einer Pflichtverletzung nach Art. 11 § 9, `no_uebergang_158_nach_2009`).
* Zwei Übergangsartikel (Art. 17 §§ 3 und 4) lassen anhängige Verfahren auf das Oberlandesgericht übergehen; das ist keine Fortgeltung alten Rechts
  (`no_uebergang_verfahren_gehen_ueber`).

**Annahmen:**
* ‚Nach dem 31. Dezember‘ heißt: ab dem 1. Jänner; ‚bis zum‘ und ‚bis spätestens‘ schließen den genannten Tag ein.
* Die Bestimmungen sind so bezeichnet, wie die Übergangsregel sie nennt. ‚§§ 143 bis 152a‘ ist als § 143 bis § 152a ausgeschrieben.
* Die Daten dieser Tabelle und die Tagesgrenzen der Module zu §§ 87a, 158, 160, 183 und 186 stimmen überein (`no_uebergang_wie_fachmodule`).
  § 180 hat keine Übergangsregel mit Anwendungsstichtag.

## Nicht modelliert

* @nicht-modelliert art6@NOR40045876/t1: Umsetzungshinweis zur Richtlinie 91/308/EWG ohne Rechtsfolge für Einzelfälle.
* @nicht-modelliert art16/t1/satz1: Umsetzungshinweis (Richtlinien 2005/60/EG, 2006/70/EG, 2005/36/EG).
* @nicht-modelliert art16/z1: Umsetzungshinweis.
* @nicht-modelliert art16/z2/satz1: Umsetzungshinweis.
* @nicht-modelliert art16/z2/satz2: Umsetzungshinweis.
* @nicht-modelliert art1@NOR40196785/t1/satz1: Umsetzungshinweis.
* @nicht-modelliert art1@NOR40196785/z1: Umsetzungshinweis.
* @nicht-modelliert art1@NOR40196785/z2: Umsetzungshinweis.
* @nicht-modelliert art1@NOR40196785/s1: Umsetzungshinweis.
* @nicht-modelliert art6@NOR40216580/t1: Umsetzungshinweis (Richtlinie (EU) 2015/849).
* @nicht-modelliert art8@NOR40221803/t1/satz1: Umsetzungshinweis.
* @nicht-modelliert art8@NOR40221803/z1: Umsetzungshinweis.
* @nicht-modelliert art8@NOR40221803/z2: Umsetzungshinweis.
* @nicht-modelliert art8@NOR40221803/s1: Umsetzungshinweis.
* @nicht-modelliert art9@NOR40190368/t1: Umsetzungshinweis.
* @nicht-modelliert art25/t1: Notifikationshinweis ohne Rechtsfolge.
* @nicht-modelliert art115/abs1/satz1: Hinweis zur Durchführung der DSGVO.
* @nicht-modelliert art115/abs1/satz2: Anmerkung des RIS zu anderen Rechtsvorschriften.
* @nicht-modelliert art11p12/t1: Gleichbehandlungsklausel zur Sprache.
* @nicht-modelliert art17p6@NOR40156022/t1: Gleichbehandlungsklausel zur Sprache.
* @nicht-modelliert art11p15/t1: Gleichbehandlungsklausel zur Sprache.
* @nicht-modelliert art10p2/t1: Gleichbehandlungsklausel zur Sprache.
* @nicht-modelliert art18p1/t1: Gleichbehandlungsklausel zur Sprache.
* @nicht-modelliert art10/t1/satz1: Verordnungs- und Organisationsermächtigung vor Inkrafttreten.
* @nicht-modelliert art10/t1/satz2: Verordnungsermächtigung.
* @nicht-modelliert art31/t1/satz1: Verordnungsermächtigung.
* @nicht-modelliert art31/t1/satz2: Verordnungsermächtigung.
* @nicht-modelliert art5@NOR40015981/t1/satz1: Anmerkung des RIS zu Inkrafttretensbestimmungen.
* @nicht-modelliert art5@NOR40015981/z5/satz1: Vorbereitende Vollziehungsmaßnahmen.
* @nicht-modelliert art5@NOR40015981/z5/satz2: Vorbereitende Vollziehungsmaßnahmen.
* @nicht-modelliert art5@NOR40015981/z6/satz1: Verweisungsregel (dynamische Verweisung) ohne eigene Rechtsfolge in einer Funktion.
* @nicht-modelliert art5@NOR40015981/z6/satz2: Verweisungsregel ohne eigene Rechtsfolge in einer Funktion.
* @nicht-modelliert art12p1/abs2/satz3: Abgrenzung zu gerichtlichen und gesetzlichen Versteigerungen; die freiwillige Feilbietung durch den Notar ist in NO.FreiwilligeFeilbietung modelliert.
* @nicht-modelliert art17p12/t1: Befugnisse der Personen in der Verteidigerliste bleiben unberührt; die Verteidigerliste ist nicht Teil dieses Moduls.
* @nicht-modelliert p189/abs1/satz1: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs2/satz1: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs3: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs4/satz1: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs4/satz2: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs6/satz1: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs7: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs8: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs9: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs10/satz1: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs10/satz2: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs11: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs12/satz1: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs12/satz2: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs13/satz1: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs13/satz2: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs14: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs15: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs16/satz1: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs16/satz2: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs17: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs18/satz1: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs18/z1: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs18/z2: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs18/z3: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs18/z4: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs19/satz1: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs20: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs21: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs22/satz1: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs23/satz1: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs23/z1: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs23/s1/satz1: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert p189/abs23/z2: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert art12p1/abs1: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert art96/z1/satz1: Reine Inkrafttretensregel ohne Anwendungsstichtag; die Fassungen und ihre Geltungstage stehen in stand/.
* @nicht-modelliert art5@NOR40015981/z2/satz3: Anmerkung des RIS zu Inkrafttretensbestimmungen.
* @nicht-modelliert art7p1/t1/satz1: Anmerkung des RIS zum Inkrafttreten.
* @nicht-modelliert art10p4/t1/satz1: Anmerkung des RIS zu anderen Rechtsvorschriften.
* @nicht-modelliert art12p1/abs4/satz2: Anmerkung des RIS zum EuRAG.
* @nicht-modelliert art96/z1/satz2: Anmerkung des RIS zu anderen Rechtsvorschriften.
* @nicht-modelliert art96/z4/satz2: Anmerkung des RIS zu anderen Rechtsvorschriften.
* @nicht-modelliert art96/z25/satz2: Anmerkung des RIS zu anderen Rechtsvorschriften.
* @nicht-modelliert art13p5/t1: Zeiten vor dem Inkrafttreten auf Antrag; der Satz nennt keinen Anwendungsstichtag.
* @nicht-modelliert art13p8/t1/satz1: Erlöschensgründe nach § 19 Abs 1 lit a und d; der Satz nennt keinen Anwendungsstichtag (den nennt nur Satz 2).
* @nicht-modelliert art13p9/t1: Verweist sinngemäß auf § 907 UGB, ohne eigenen Stichtag.
* @nicht-modelliert art13p18/t1/satz2: Rechtsfolge zu Satz 1 (ein Link auf die gespeicherte Urkunde genügt); die Tabelle rechnet nur, ob Satz 1 gilt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 189 NO und die Übergangsartikel mit Anwendungsstichtag (neues Recht, altes Recht, Übergang anhängiger Verfahren, Sonderregeln, Nachweisfrist) | `no_uebergang_70_ab_2017`, `no_uebergang_158_nach_2009`, `no_uebergang_verfahren_gehen_ueber`, `no_uebergang_wie_fachmodule`

namespace AustrianLawLean.NO.Uebergangsrecht

open AustrianLawLean.Grundlagen

/-- Was die Übergangsregel mit dem Stichtag tut. -/
inductive Regelart where
  /-- Neues Recht für Ereignisse nach dem Stichtag. -/
  | neuesRechtAb
  /-- Altes Recht gilt weiter für Ereignisse bis zum Stichtag. -/
  | altesRechtBis
  /-- Am Stichtag anhängige Verfahren gehen auf eine andere Stelle über. -/
  | verfahrenGehenUeber
  /-- Sonderregel für Fälle bis zum Stichtag. -/
  | sonderregelAltfaelle
  /-- Nachweis bis zum Stichtag. -/
  | nachweisfrist
  deriving DecidableEq, Repr

/-- Woran eine Übergangsregel anknüpft. -/
inductive Anknuepfung where
  /-- Errichtung einer Urkunde oder eines Rechtsakts. -/
  | errichtung
  /-- Antrag auf Zulassung zur Gerichtspraxis. -/
  | antragGerichtspraxis
  /-- Zeiten nach der bis dahin maßgeblichen Rechtslage. -/
  | beschaeftigungsloseZeit
  /-- Zurücklegen einer Ausbildungs- oder Praxiszeit. -/
  | zurueckgelegteZeit
  /-- Eintragung in eine Liste oder ein Verzeichnis. -/
  | eintragung
  /-- Prüfung durch die Kammer. -/
  | pruefung
  /-- Errichtung und Hinterlegung einer letztwilligen Anordnung. -/
  | errichtungUndHinterlegung
  /-- Vornahme einer Beurkundung. -/
  | beurkundung
  /-- Ernennung zum Notar. -/
  | ernennung
  /-- Nachweis der Versicherung. -/
  | nachweis
  /-- Abgabe oder Einlangen einer Erklärung. -/
  | erklaerung
  /-- Bestellung. -/
  | bestellung
  /-- Begehung der Pflichtverletzung oder Tat. -/
  | verhalten
  /-- Durchführung der Wahl. -/
  | wahl
  /-- Erlassung des angefochtenen Bescheids oder der Entscheidung. -/
  | bescheid
  /-- Einleitung des Verfahrens. -/
  | verfahren
  /-- Erteilung des Auftrags an den Notar. -/
  | auftrag
  /-- Einlangen eines Antrags auf freiwillige Feilbietung bei Gericht. -/
  | antragFeilbietung
  /-- Verwaisen der Notarstelle. -/
  | verwaisung
  /-- Vollendung des 70. Lebensjahres. -/
  | lebensjahr70
  /-- Speicherung einer Urkunde im Urkundenarchiv. -/
  | urkundenarchivGespeichert
  /-- Einspeichern von Papierurkunden. -/
  | einspeicherung
  /-- Verwendung eines Amtssiegels. -/
  | amtssiegelInVerwendung
  /-- Anhängigkeit eines Verfahrens. -/
  | verfahrenAnhaengig
  /-- Beginn eines rechtswissenschaftlichen Studiums. -/
  | studium
  /-- Antrag auf Anerkennung eines Studienabschlusses. -/
  | antragStudienabschluss
  /-- Anhängigmachen des Verfahrens oder Datum der angefochtenen Entscheidung. -/
  | verfahrenOderEntscheidung
  deriving DecidableEq, Repr

/-- Eine Bedingung neben dem Stichtag. -/
structure Bedingung where
  /-- Was der Satz zusätzlich verlangt oder ausnimmt. -/
  text : String
  /-- Kann die Bedingung Fälle außerhalb des Stichtags erfassen? -/
  auchAusserhalb : Bool
  deriving DecidableEq, Repr

/-- Eine Zeile der Übergangstabelle. -/
structure Regel where
  /-- Die Bestimmungen, die der Satz nennt. -/
  bestimmungen : List String
  /-- Der Anwendungsstichtag. -/
  stichtag : Datum
  art : Regelart
  anknuepfung : Anknuepfung
  /-- Die Sätze, aus denen die Zeile stammt. -/
  schluessel : List String
  bedingung : Option Bedingung
  deriving Repr

/-- Die Sätze des § 189 mit Anwendungsstichtag.
    @key 10001677/p189/abs1/satz2
    @key 10001677/p189/abs2/satz2
    @key 10001677/p189/abs5/satz1
    @key 10001677/p189/abs5/satz2
    @key 10001677/p189/abs6/satz2
    @key 10001677/p189/abs6/satz3
    @key 10001677/p189/abs6/satz4
    @key 10001677/p189/abs19/satz2
    @key 10001677/p189/abs22/satz2
    @key 10001677/p189/abs23/s1/satz2 -/
def regeln189 : List Regel := [
  ⟨["§ 70"], ⟨2016, 12, 31⟩, .neuesRechtAb, .errichtung, ["p189/abs1/satz2"], none⟩,
  ⟨["§ 117a Abs 2"], ⟨2016, 12, 31⟩, .altesRechtBis, .antragGerichtspraxis, ["p189/abs2/satz2"],
    some ⟨"Antrag auf Zulassung zur Gerichtspraxis mit allen Zulassungsvoraussetzungen bei Antragstellung; nur erster und letzter Satz", false⟩⟩,
  ⟨["§ 6 Abs 3 Z 4"], ⟨2016, 12, 31⟩, .sonderregelAltfaelle, .beschaeftigungsloseZeit, ["p189/abs5/satz1"],
    some ⟨"auf Antrag des Notars oder Notariatskandidaten", false⟩⟩,
  ⟨["§ 6 Abs 3 Z 4", "§ 6 Abs 3a"], ⟨2016, 12, 31⟩, .neuesRechtAb, .zurueckgelegteZeit, ["p189/abs5/satz2"],
    some ⟨"nur Zeiten aufgrund einer Vereinbarung nach § 117 Abs 5 Z 6", false⟩⟩,
  ⟨["§ 134 Abs 2 Z 16"], ⟨2017, 12, 31⟩, .neuesRechtAb, .eintragung, ["p189/abs6/satz2"], none⟩,
  ⟨["§ 154 Abs 1a"], ⟨2018, 6, 30⟩, .neuesRechtAb, .pruefung, ["p189/abs6/satz3"], none⟩,
  ⟨["§ 140h"], ⟨2018, 6, 30⟩, .neuesRechtAb, .eintragung, ["p189/abs6/satz4"], none⟩,
  ⟨["§ 117a Abs 2"], ⟨2025, 6, 30⟩, .altesRechtBis, .antragGerichtspraxis, ["p189/abs19/satz2"],
    some ⟨"Antrag auf Zulassung zur Gerichtspraxis mit allen Zulassungsvoraussetzungen bei Antragstellung", false⟩⟩,
  ⟨["§ 67 Abs 1", "§ 70", "§ 73 Abs 3", "§ 74", "§ 75 Abs 1", "§ 75 Abs 2", "§ 96 Abs 1", "§ 111 Abs 1", "§ 111 Abs 2"], ⟨2026, 7, 31⟩,
    .altesRechtBis, .errichtungUndHinterlegung, ["p189/abs22/satz2"],
    some ⟨"nur die Gültigkeit errichteter und bei einem Notar hinterlegter letztwilliger Anordnungen", false⟩⟩,
  ⟨["§ 79 Abs 2b"], ⟨2026, 7, 31⟩, .neuesRechtAb, .beurkundung, ["p189/abs23/s1/satz2"], none⟩]

/-- Die Sätze der Übergangsartikel mit Anwendungsstichtag.
    @key 10001677/art5@NOR40015981/z2/satz1
    @key 10001677/art5@NOR40015981/z2/satz2
    @key 10001677/art7p1/abs2
    @key 10001677/art10p4/abs3
    @key 10001677/art11p5@NOR40114752/t1
    @key 10001677/art11p5@NOR40154385/t1
    @key 10001677/art11p6@NOR40114753/t1
    @key 10001677/art11p6@NOR40154386/t1
    @key 10001677/art11p7@NOR40114754/t1
    @key 10001677/art11p7@NOR40154387/t1
    @key 10001677/art11p8/t1
    @key 10001677/art11p9/t1
    @key 10001677/art11p10/t1
    @key 10001677/art11p11/t1
    @key 10001677/art12p1/abs2/satz1
    @key 10001677/art12p1/abs2/satz2
    @key 10001677/art12p1/abs3
    @key 10001677/art12p1/abs4/satz1
    @key 10001677/art13p4/t1
    @key 10001677/art13p6/t1
    @key 10001677/art13p7/t1
    @key 10001677/art13p8/t1/satz2
    @key 10001677/art13p10/t1
    @key 10001677/art13p11/t1
    @key 10001677/art13p15/t1
    @key 10001677/art13p18/t1/satz1
    @key 10001677/art13p19/t1
    @key 10001677/art17p3/t1
    @key 10001677/art17p4/t1
    @key 10001677/art17p6@NOR40114709/t1
    @key 10001677/art17p7/t1
    @key 10001677/art17p8/t1
    @key 10001677/art17p9/t1
    @key 10001677/art17p11/t1
    @key 10001677/art18p4/t1
    @key 10001677/art32p2/abs1
    @key 10001677/art32p2/abs2
    @key 10001677/art96/z4/satz1
    @key 10001677/art96/z25/satz1 -/
def regelnArtikel : List Regel := [
  ⟨["§ 30"], ⟨1999, 5, 31⟩, .neuesRechtAb, .ernennung, ["art5@NOR40015981/z2/satz1"], none⟩,
  ⟨["§ 30"], ⟨1999, 12, 31⟩, .nachweisfrist, .nachweis, ["art5@NOR40015981/z2/satz2"],
    some ⟨"für Notare, die beim Inkrafttreten bereits ernannt waren", false⟩⟩,
  ⟨["§ 3b"], ⟨2005, 1, 20⟩, .neuesRechtAb, .errichtung, ["art7p1/abs2"], none⟩,
  ⟨["Art VI BGBl I 92/2006"], ⟨2007, 6, 30⟩, .neuesRechtAb, .erklaerung, ["art10p4/abs3"], none⟩,
  ⟨["§ 14 Abs 1", "§ 14 Abs 2"], ⟨2009, 12, 31⟩, .neuesRechtAb, .ernennung, ["art11p5@NOR40114752/t1"], none⟩,
  ⟨["§ 121 Abs 1"], ⟨2013, 8, 31⟩, .neuesRechtAb, .bestellung, ["art11p5@NOR40154385/t1"], none⟩,
  ⟨["§ 62a"], ⟨2009, 12, 31⟩, .neuesRechtAb, .errichtung, ["art11p6@NOR40114753/t1"], none⟩,
  ⟨["§ 127 Abs 2", "§ 160 Abs 1 Z 1", "§ 160 Abs 1 Z 3", "§ 160 Abs 5"], ⟨2013, 8, 31⟩, .neuesRechtAb, .verhalten,
    ["art11p6@NOR40154386/t1"], none⟩,
  ⟨["§ 69 Abs 3"], ⟨2009, 12, 31⟩, .neuesRechtAb, .errichtung, ["art11p7@NOR40114754/t1"], none⟩,
  ⟨["§ 171 Abs 2"], ⟨2013, 8, 31⟩, .neuesRechtAb, .wahl, ["art11p7@NOR40154387/t1"], none⟩,
  ⟨["§ 138 Abs 1", "§ 141f Abs 1", "§ 141f Abs 2", "§ 141f Abs 3", "§ 167 Abs 1", "§ 168"], ⟨2009, 12, 31⟩, .neuesRechtAb, .bescheid,
    ["art11p8/t1"], none⟩,
  ⟨["§ 158"], ⟨2009, 12, 31⟩, .neuesRechtAb, .verhalten, ["art11p9/t1"], none⟩,
  ⟨["§ 164 Abs 1", "§ 164 Abs 2", "§ 164 Abs 3", "§ 169 Abs 1"], ⟨2009, 12, 31⟩, .neuesRechtAb, .verfahren, ["art11p10/t1"], none⟩,
  ⟨["§ 183 Abs 1", "§ 183 Abs 1a"], ⟨2009, 12, 31⟩, .neuesRechtAb, .verfahren, ["art11p11/t1"], none⟩,
  ⟨["§ 87a", "§ 87b", "§ 87c", "§ 87d", "§ 87e"], ⟨2008, 12, 31⟩, .neuesRechtAb, .auftrag, ["art12p1/abs2/satz1"], none⟩,
  ⟨["§ 87a", "§ 87b", "§ 87c", "§ 87d", "§ 87e"], ⟨2008, 12, 31⟩, .altesRechtBis, .antragFeilbietung, ["art12p1/abs2/satz2"], none⟩,
  ⟨["§ 143", "§ 144", "§ 145", "§ 146", "§ 147", "§ 148", "§ 149", "§ 150", "§ 151", "§ 152", "§ 152a", "§ 154 Abs 3"], ⟨2008, 6, 30⟩,
    .altesRechtBis, .verwaisung, ["art12p1/abs3"],
    some ⟨"nur für die Präsidenten der Landesgerichte, die nach § 152 die Geschäfte der Archivsbeamten führen", false⟩⟩,
  ⟨["§ 146", "§ 147", "§ 148"], ⟨2008, 6, 30⟩, .neuesRechtAb, .verwaisung, ["art12p1/abs4/satz1"], none⟩,
  ⟨["§ 3 lit d", "§ 54 Abs 1"], ⟨2005, 12, 31⟩, .neuesRechtAb, .erklaerung, ["art13p4/t1"], none⟩,
  ⟨["§ 19 Abs 1 lit a"], ⟨2005, 12, 31⟩, .neuesRechtAb, .erklaerung, ["art13p6/t1"], none⟩,
  ⟨["§ 19 Abs 1 lit d", "§ 19 Abs 1 lit g"], ⟨2005, 12, 31⟩, .neuesRechtAb, .bescheid, ["art13p7/t1"], none⟩,
  ⟨["§ 19 Abs 2"], ⟨2005, 12, 31⟩, .neuesRechtAb, .lebensjahr70, ["art13p8/t1/satz2"], none⟩,
  ⟨["§ 44 Abs 2", "§ 44 Abs 3"], ⟨2005, 12, 31⟩, .neuesRechtAb, .errichtung, ["art13p10/t1"], none⟩,
  ⟨["§ 65 Abs 3"], ⟨2005, 12, 31⟩, .neuesRechtAb, .errichtung, ["art13p11/t1"], none⟩,
  ⟨["§ 140e"], ⟨2006, 12, 31⟩, .altesRechtBis, .urkundenarchivGespeichert, ["art13p15/t1"],
    some ⟨"außer die Urkunde wurde in das Archiv des § 91c GOG eingestellt", false⟩⟩,
  ⟨["Art 13 § 18 BGBl I 164/2005"], ⟨2007, 6, 30⟩, .sonderregelAltfaelle, .einspeicherung, ["art13p18/t1/satz1"], none⟩,
  ⟨["Amtssiegel"], ⟨2007, 6, 30⟩, .sonderregelAltfaelle, .amtssiegelInVerwendung, ["art13p19/t1"],
    some ⟨"nur wenn kein Grund für Neuanschaffung oder Änderung vorliegt", false⟩⟩,
  ⟨["§ 117a Abs 4", "§ 118a Abs 3"], ⟨2013, 12, 31⟩, .verfahrenGehenUeber, .verfahrenAnhaengig, ["art17p3/t1"], none⟩,
  ⟨["§ 168 Abs 1"], ⟨2013, 12, 31⟩, .verfahrenGehenUeber, .verfahrenAnhaengig, ["art17p4/t1"], none⟩,
  ⟨["§ 6 Abs 1", "§ 6a", "§ 11", "§ 117a"], ⟨2009, 8, 31⟩, .neuesRechtAb, .studium, ["art17p6@NOR40114709/t1"],
    some ⟨"bei mehreren Studien genügt, dass das abschließende nach dem 31. August 2009 begonnen wird", true⟩⟩,
  ⟨["§ 6a Abs 4"], ⟨2009, 8, 31⟩, .neuesRechtAb, .antragStudienabschluss, ["art17p7/t1"], none⟩,
  ⟨["§ 6 Abs 3 Z 3"], ⟨2009, 8, 31⟩, .neuesRechtAb, .studium, ["art17p8/t1"], none⟩,
  ⟨["§ 6 Abs 3 Z 4", "§ 6 Abs 3a"], ⟨2007, 12, 31⟩, .neuesRechtAb, .zurueckgelegteZeit, ["art17p9/t1"], none⟩,
  ⟨["§ 186"], ⟨2007, 12, 31⟩, .neuesRechtAb, .verhalten, ["art17p11/t1"], none⟩,
  ⟨["Ehepakte (BGBl I 75/2009)"], ⟨2009, 12, 31⟩, .altesRechtBis, .errichtung, ["art18p4/t1"], none⟩,
  ⟨["§ 5"], ⟨2004, 12, 31⟩, .neuesRechtAb, .verfahrenOderEntscheidung, ["art32p2/abs1"], none⟩,
  ⟨["§ 111"], ⟨2004, 12, 31⟩, .neuesRechtAb, .verfahren, ["art32p2/abs2"],
    some ⟨"nur wenn das Verfahren nicht früher hätte eingeleitet werden können", false⟩⟩,
  ⟨["§ 186"], ⟨2001, 12, 31⟩, .neuesRechtAb, .verhalten, ["art96/z4/satz1"], none⟩,
  ⟨["§ 127 Abs 2", "§ 156 Abs 1 Z 3", "§ 156 Abs 1 Z 4", "§ 158 Abs 1 Z 2", "§ 158 Abs 5 Z 3"], ⟨2001, 12, 31⟩, .neuesRechtAb, .verhalten,
    ["art96/z25/satz1"], none⟩]

/-- Die ganze Tabelle. -/
def regeln : List Regel := regeln189 ++ regelnArtikel

/-- Die Zeilen der Tabelle zu einer Bestimmung (genaue Bezeichnung wie in der Tabelle). -/
def regelnZu (bestimmung : String) : List Regel := regeln.filter (fun r => r.bestimmungen.contains bestimmung)

/-- Liegt der Tag des Ereignisses im Zeitraum, für den die Regel etwas sagt? -/
def erfasst (r : Regel) (tag : Datum) : Bool :=
  match r.art with
  | .neuesRechtAb => Datum.lt r.stichtag tag
  | _ => Datum.le tag r.stichtag

/-- Was die Tabelle für ein Ereignis an einem Tag sagt. -/
inductive Anwendung where
  | neuesRecht
  | altesRecht
  | zustaendigkeitGehtUeber
  | sonderregelFuerAltfall
  | nachweisBisZumStichtag
  /-- Der Satz verlangt oder nimmt etwas aus, das die Tabelle nicht rechnet. -/
  | nurUnterBedingung (bedingung : String)
  /-- Dieser Satz sagt über das Ereignis nichts. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Die Anwendung der Zeile auf ein Ereignis am Tag `tag`. -/
def anwendung (r : Regel) (tag : Datum) : Anwendung :=
  match r.bedingung with
  | some b => if erfasst r tag || b.auchAusserhalb then .nurUnterBedingung b.text else .nichtErfasst
  | none =>
    if erfasst r tag then
      match r.art with
      | .neuesRechtAb => .neuesRecht
      | .altesRechtBis => .altesRecht
      | .verfahrenGehenUeber => .zustaendigkeitGehtUeber
      | .sonderregelAltfaelle => .sonderregelFuerAltfall
      | .nachweisfrist => .nachweisBisZumStichtag
    else .nichtErfasst

/-- § 70 gilt für letztwillige Verfügungen, die nach 2016 errichtet werden (Abs 1 Satz 2). -/
theorem no_uebergang_70_ab_2017 :
    (regelnZu "§ 70").map (fun r => anwendung r ⟨2016, 12, 31⟩) = [.nichtErfasst,
      .nurUnterBedingung "nur die Gültigkeit errichteter und bei einem Notar hinterlegter letztwilliger Anordnungen"] ∧
    (regelnZu "§ 70").map (fun r => anwendung r ⟨2017, 1, 1⟩) = [.neuesRecht,
      .nurUnterBedingung "nur die Gültigkeit errichteter und bei einem Notar hinterlegter letztwilliger Anordnungen"] := by
  decide

/-- Die Zeile zu § 158 (Art. 11 § 9) trifft nur Vergehen nach 2009. -/
theorem no_uebergang_158_nach_2009 :
    (regelnZu "§ 158").map (fun r => anwendung r ⟨2009, 12, 31⟩) = [.nichtErfasst] ∧
    (regelnZu "§ 158").map (fun r => anwendung r ⟨2010, 1, 1⟩) = [.neuesRecht] := by
  decide

/-- Anhängige Verfahren gehen mit Ablauf des 31. Dezember 2013 über; das ist keine Fortgeltung alten Rechts. -/
theorem no_uebergang_verfahren_gehen_ueber :
    (regelnZu "§ 117a Abs 4").map (fun r => anwendung r ⟨2013, 12, 31⟩) = [.zustaendigkeitGehtUeber] ∧
    (regelnZu "§ 168 Abs 1").map (fun r => anwendung r ⟨2014, 1, 1⟩) = [.nichtErfasst] := by
  decide

/-- Die Stichtage der Tabelle stimmen an den Grenztagen mit den Fachmodulen überein (§§ 87a, 158, 160, 183, 186). -/
theorem no_uebergang_wie_fachmodule :
    (regelnZu "§ 158").map (fun r => anwendung r ⟨2009, 12, 31⟩) = [.nichtErfasst] ∧
    NO.Disziplinar.geldbusseHoechstCent158 ⟨2009, 12, 31⟩ .keiner = some 3600000 ∧
    (regelnZu "§ 158").map (fun r => anwendung r ⟨2010, 1, 1⟩) = [.neuesRecht] ∧
    NO.Disziplinar.geldbusseHoechstCent158 ⟨2010, 1, 1⟩ .keiner = some 5000000 ∧
    (regelnZu "§ 160 Abs 1 Z 1").map (fun r => anwendung r ⟨2013, 8, 31⟩) = [.nichtErfasst] ∧ NO.Disziplinar.neuesVerhalten160 ⟨2013, 8, 31⟩ = false ∧
    (regelnZu "§ 160 Abs 1 Z 1").map (fun r => anwendung r ⟨2013, 9, 1⟩) = [.neuesRecht] ∧ NO.Disziplinar.neuesVerhalten160 ⟨2013, 9, 1⟩ = true ∧
    (regelnZu "§ 183 Abs 1").map (fun r => anwendung r ⟨2009, 12, 31⟩) = [.nichtErfasst] ∧ NO.Amtsunfaehigkeit.neuesVerfahren ⟨2009, 12, 31⟩ = false ∧
    (regelnZu "§ 183 Abs 1").map (fun r => anwendung r ⟨2010, 1, 1⟩) = [.neuesRecht] ∧ NO.Amtsunfaehigkeit.neuesVerfahren ⟨2010, 1, 1⟩ = true ∧
    (regelnZu "§ 87a").map (fun r => anwendung r ⟨2008, 12, 31⟩) = [.nichtErfasst, .altesRecht] ∧
    NO.FreiwilligeFeilbietung.rangordnungGenuegt87a ⟨2026, 4, 1⟩ ⟨2026, 2, 1⟩ none ⟨2008, 12, 31⟩ true true = none ∧
    (regelnZu "§ 87a").map (fun r => anwendung r ⟨2009, 1, 1⟩) = [.neuesRecht, .nichtErfasst] ∧
    NO.FreiwilligeFeilbietung.rangordnungGenuegt87a ⟨2026, 4, 1⟩ ⟨2026, 2, 1⟩ none ⟨2009, 1, 1⟩ true true ≠ none ∧
    (regelnZu "§ 186").map (fun r => anwendung r ⟨2007, 12, 31⟩) = [.nichtErfasst, .neuesRecht] ∧
    NO.Strafbestimmungen.hoechststrafeEuro186 ⟨2007, 12, 31⟩ = some 2180 ∧
    (regelnZu "§ 186").map (fun r => anwendung r ⟨2008, 1, 1⟩) = [.neuesRecht, .neuesRecht] ∧
    NO.Strafbestimmungen.hoechststrafeEuro186 ⟨2008, 1, 1⟩ = some 10000 ∧
    (regelnZu "§ 186").map (fun r => anwendung r ⟨2001, 12, 31⟩) = [.nichtErfasst, .nichtErfasst] ∧
    NO.Strafbestimmungen.hoechststrafeEuro186 ⟨2001, 12, 31⟩ = none := by
  decide

/- Jede Zeile am letzten Tag vor und am ersten Tag nach ihrem Stichtag; bei neuem Recht ist der erste Tag der spätere, sonst der frühere. -/
set_option maxRecDepth 20000 in
example : (regeln.zip [
    (⟨2016, 12, 31⟩, ⟨2017, 1, 1⟩),
    (⟨2016, 12, 31⟩, ⟨2017, 1, 1⟩),
    (⟨2016, 12, 31⟩, ⟨2017, 1, 1⟩),
    (⟨2016, 12, 31⟩, ⟨2017, 1, 1⟩),
    (⟨2017, 12, 31⟩, ⟨2018, 1, 1⟩),
    (⟨2018, 6, 30⟩, ⟨2018, 7, 1⟩),
    (⟨2018, 6, 30⟩, ⟨2018, 7, 1⟩),
    (⟨2025, 6, 30⟩, ⟨2025, 7, 1⟩),
    (⟨2026, 7, 31⟩, ⟨2026, 8, 1⟩),
    (⟨2026, 7, 31⟩, ⟨2026, 8, 1⟩),
    (⟨1999, 5, 31⟩, ⟨1999, 6, 1⟩),
    (⟨1999, 12, 31⟩, ⟨2000, 1, 1⟩),
    (⟨2005, 1, 20⟩, ⟨2005, 1, 21⟩),
    (⟨2007, 6, 30⟩, ⟨2007, 7, 1⟩),
    (⟨2009, 12, 31⟩, ⟨2010, 1, 1⟩),
    (⟨2013, 8, 31⟩, ⟨2013, 9, 1⟩),
    (⟨2009, 12, 31⟩, ⟨2010, 1, 1⟩),
    (⟨2013, 8, 31⟩, ⟨2013, 9, 1⟩),
    (⟨2009, 12, 31⟩, ⟨2010, 1, 1⟩),
    (⟨2013, 8, 31⟩, ⟨2013, 9, 1⟩),
    (⟨2009, 12, 31⟩, ⟨2010, 1, 1⟩),
    (⟨2009, 12, 31⟩, ⟨2010, 1, 1⟩),
    (⟨2009, 12, 31⟩, ⟨2010, 1, 1⟩),
    (⟨2009, 12, 31⟩, ⟨2010, 1, 1⟩),
    (⟨2008, 12, 31⟩, ⟨2009, 1, 1⟩),
    (⟨2008, 12, 31⟩, ⟨2009, 1, 1⟩),
    (⟨2008, 6, 30⟩, ⟨2008, 7, 1⟩),
    (⟨2008, 6, 30⟩, ⟨2008, 7, 1⟩),
    (⟨2005, 12, 31⟩, ⟨2006, 1, 1⟩),
    (⟨2005, 12, 31⟩, ⟨2006, 1, 1⟩),
    (⟨2005, 12, 31⟩, ⟨2006, 1, 1⟩),
    (⟨2005, 12, 31⟩, ⟨2006, 1, 1⟩),
    (⟨2005, 12, 31⟩, ⟨2006, 1, 1⟩),
    (⟨2005, 12, 31⟩, ⟨2006, 1, 1⟩),
    (⟨2006, 12, 31⟩, ⟨2007, 1, 1⟩),
    (⟨2007, 6, 30⟩, ⟨2007, 7, 1⟩),
    (⟨2007, 6, 30⟩, ⟨2007, 7, 1⟩),
    (⟨2013, 12, 31⟩, ⟨2014, 1, 1⟩),
    (⟨2013, 12, 31⟩, ⟨2014, 1, 1⟩),
    (⟨2009, 8, 31⟩, ⟨2009, 9, 1⟩),
    (⟨2009, 8, 31⟩, ⟨2009, 9, 1⟩),
    (⟨2009, 8, 31⟩, ⟨2009, 9, 1⟩),
    (⟨2007, 12, 31⟩, ⟨2008, 1, 1⟩),
    (⟨2007, 12, 31⟩, ⟨2008, 1, 1⟩),
    (⟨2009, 12, 31⟩, ⟨2010, 1, 1⟩),
    (⟨2004, 12, 31⟩, ⟨2005, 1, 1⟩),
    (⟨2004, 12, 31⟩, ⟨2005, 1, 1⟩),
    (⟨2001, 12, 31⟩, ⟨2002, 1, 1⟩),
    (⟨2001, 12, 31⟩, ⟨2002, 1, 1⟩)]).map (fun p => (anwendung p.1 p.2.1, anwendung p.1 p.2.2)) =
    [
    (.nichtErfasst, .neuesRecht),
    (.nurUnterBedingung "Antrag auf Zulassung zur Gerichtspraxis mit allen Zulassungsvoraussetzungen bei Antragstellung; nur erster und letzter Satz", .nichtErfasst),
    (.nurUnterBedingung "auf Antrag des Notars oder Notariatskandidaten", .nichtErfasst),
    (.nichtErfasst, .nurUnterBedingung "nur Zeiten aufgrund einer Vereinbarung nach § 117 Abs 5 Z 6"),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nurUnterBedingung "Antrag auf Zulassung zur Gerichtspraxis mit allen Zulassungsvoraussetzungen bei Antragstellung", .nichtErfasst),
    (.nurUnterBedingung "nur die Gültigkeit errichteter und bei einem Notar hinterlegter letztwilliger Anordnungen", .nichtErfasst),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nurUnterBedingung "für Notare, die beim Inkrafttreten bereits ernannt waren", .nichtErfasst),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.altesRecht, .nichtErfasst),
    (.nurUnterBedingung "nur für die Präsidenten der Landesgerichte, die nach § 152 die Geschäfte der Archivsbeamten führen", .nichtErfasst),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nurUnterBedingung "außer die Urkunde wurde in das Archiv des § 91c GOG eingestellt", .nichtErfasst),
    (.sonderregelFuerAltfall, .nichtErfasst),
    (.nurUnterBedingung "nur wenn kein Grund für Neuanschaffung oder Änderung vorliegt", .nichtErfasst),
    (.zustaendigkeitGehtUeber, .nichtErfasst),
    (.zustaendigkeitGehtUeber, .nichtErfasst),
    (.nurUnterBedingung "bei mehreren Studien genügt, dass das abschließende nach dem 31. August 2009 begonnen wird", .nurUnterBedingung "bei mehreren Studien genügt, dass das abschließende nach dem 31. August 2009 begonnen wird"),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht),
    (.altesRecht, .nichtErfasst),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .nurUnterBedingung "nur wenn das Verfahren nicht früher hätte eingeleitet werden können"),
    (.nichtErfasst, .neuesRecht),
    (.nichtErfasst, .neuesRecht)] := by decide +kernel

/- Bestimmungen, Regelart, Anknüpfung und Satzschlüssel jeder Zeile. -/
set_option maxRecDepth 20000 in
example : regeln.map (fun r => (r.bestimmungen, r.art, r.anknuepfung, r.schluessel)) =
    [
    (["§ 70"], .neuesRechtAb, .errichtung, ["p189/abs1/satz2"]),
    (["§ 117a Abs 2"], .altesRechtBis, .antragGerichtspraxis, ["p189/abs2/satz2"]),
    (["§ 6 Abs 3 Z 4"], .sonderregelAltfaelle, .beschaeftigungsloseZeit, ["p189/abs5/satz1"]),
    (["§ 6 Abs 3 Z 4", "§ 6 Abs 3a"], .neuesRechtAb, .zurueckgelegteZeit, ["p189/abs5/satz2"]),
    (["§ 134 Abs 2 Z 16"], .neuesRechtAb, .eintragung, ["p189/abs6/satz2"]),
    (["§ 154 Abs 1a"], .neuesRechtAb, .pruefung, ["p189/abs6/satz3"]),
    (["§ 140h"], .neuesRechtAb, .eintragung, ["p189/abs6/satz4"]),
    (["§ 117a Abs 2"], .altesRechtBis, .antragGerichtspraxis, ["p189/abs19/satz2"]),
    (["§ 67 Abs 1", "§ 70", "§ 73 Abs 3", "§ 74", "§ 75 Abs 1", "§ 75 Abs 2", "§ 96 Abs 1", "§ 111 Abs 1", "§ 111 Abs 2"], .altesRechtBis, .errichtungUndHinterlegung, ["p189/abs22/satz2"]),
    (["§ 79 Abs 2b"], .neuesRechtAb, .beurkundung, ["p189/abs23/s1/satz2"]),
    (["§ 30"], .neuesRechtAb, .ernennung, ["art5@NOR40015981/z2/satz1"]),
    (["§ 30"], .nachweisfrist, .nachweis, ["art5@NOR40015981/z2/satz2"]),
    (["§ 3b"], .neuesRechtAb, .errichtung, ["art7p1/abs2"]),
    (["Art VI BGBl I 92/2006"], .neuesRechtAb, .erklaerung, ["art10p4/abs3"]),
    (["§ 14 Abs 1", "§ 14 Abs 2"], .neuesRechtAb, .ernennung, ["art11p5@NOR40114752/t1"]),
    (["§ 121 Abs 1"], .neuesRechtAb, .bestellung, ["art11p5@NOR40154385/t1"]),
    (["§ 62a"], .neuesRechtAb, .errichtung, ["art11p6@NOR40114753/t1"]),
    (["§ 127 Abs 2", "§ 160 Abs 1 Z 1", "§ 160 Abs 1 Z 3", "§ 160 Abs 5"], .neuesRechtAb, .verhalten, ["art11p6@NOR40154386/t1"]),
    (["§ 69 Abs 3"], .neuesRechtAb, .errichtung, ["art11p7@NOR40114754/t1"]),
    (["§ 171 Abs 2"], .neuesRechtAb, .wahl, ["art11p7@NOR40154387/t1"]),
    (["§ 138 Abs 1", "§ 141f Abs 1", "§ 141f Abs 2", "§ 141f Abs 3", "§ 167 Abs 1", "§ 168"], .neuesRechtAb, .bescheid, ["art11p8/t1"]),
    (["§ 158"], .neuesRechtAb, .verhalten, ["art11p9/t1"]),
    (["§ 164 Abs 1", "§ 164 Abs 2", "§ 164 Abs 3", "§ 169 Abs 1"], .neuesRechtAb, .verfahren, ["art11p10/t1"]),
    (["§ 183 Abs 1", "§ 183 Abs 1a"], .neuesRechtAb, .verfahren, ["art11p11/t1"]),
    (["§ 87a", "§ 87b", "§ 87c", "§ 87d", "§ 87e"], .neuesRechtAb, .auftrag, ["art12p1/abs2/satz1"]),
    (["§ 87a", "§ 87b", "§ 87c", "§ 87d", "§ 87e"], .altesRechtBis, .antragFeilbietung, ["art12p1/abs2/satz2"]),
    (["§ 143", "§ 144", "§ 145", "§ 146", "§ 147", "§ 148", "§ 149", "§ 150", "§ 151", "§ 152", "§ 152a", "§ 154 Abs 3"], .altesRechtBis, .verwaisung, ["art12p1/abs3"]),
    (["§ 146", "§ 147", "§ 148"], .neuesRechtAb, .verwaisung, ["art12p1/abs4/satz1"]),
    (["§ 3 lit d", "§ 54 Abs 1"], .neuesRechtAb, .erklaerung, ["art13p4/t1"]),
    (["§ 19 Abs 1 lit a"], .neuesRechtAb, .erklaerung, ["art13p6/t1"]),
    (["§ 19 Abs 1 lit d", "§ 19 Abs 1 lit g"], .neuesRechtAb, .bescheid, ["art13p7/t1"]),
    (["§ 19 Abs 2"], .neuesRechtAb, .lebensjahr70, ["art13p8/t1/satz2"]),
    (["§ 44 Abs 2", "§ 44 Abs 3"], .neuesRechtAb, .errichtung, ["art13p10/t1"]),
    (["§ 65 Abs 3"], .neuesRechtAb, .errichtung, ["art13p11/t1"]),
    (["§ 140e"], .altesRechtBis, .urkundenarchivGespeichert, ["art13p15/t1"]),
    (["Art 13 § 18 BGBl I 164/2005"], .sonderregelAltfaelle, .einspeicherung, ["art13p18/t1/satz1"]),
    (["Amtssiegel"], .sonderregelAltfaelle, .amtssiegelInVerwendung, ["art13p19/t1"]),
    (["§ 117a Abs 4", "§ 118a Abs 3"], .verfahrenGehenUeber, .verfahrenAnhaengig, ["art17p3/t1"]),
    (["§ 168 Abs 1"], .verfahrenGehenUeber, .verfahrenAnhaengig, ["art17p4/t1"]),
    (["§ 6 Abs 1", "§ 6a", "§ 11", "§ 117a"], .neuesRechtAb, .studium, ["art17p6@NOR40114709/t1"]),
    (["§ 6a Abs 4"], .neuesRechtAb, .antragStudienabschluss, ["art17p7/t1"]),
    (["§ 6 Abs 3 Z 3"], .neuesRechtAb, .studium, ["art17p8/t1"]),
    (["§ 6 Abs 3 Z 4", "§ 6 Abs 3a"], .neuesRechtAb, .zurueckgelegteZeit, ["art17p9/t1"]),
    (["§ 186"], .neuesRechtAb, .verhalten, ["art17p11/t1"]),
    (["Ehepakte (BGBl I 75/2009)"], .altesRechtBis, .errichtung, ["art18p4/t1"]),
    (["§ 5"], .neuesRechtAb, .verfahrenOderEntscheidung, ["art32p2/abs1"]),
    (["§ 111"], .neuesRechtAb, .verfahren, ["art32p2/abs2"]),
    (["§ 186"], .neuesRechtAb, .verhalten, ["art96/z4/satz1"]),
    (["§ 127 Abs 2", "§ 156 Abs 1 Z 3", "§ 156 Abs 1 Z 4", "§ 158 Abs 1 Z 2", "§ 158 Abs 5 Z 3"], .neuesRechtAb, .verhalten, ["art96/z25/satz1"])] := by decide +kernel

/- Art. 17 § 6 gilt wegen der Ausnahme für mehrere Studien auf beiden Seiten nur unter Bedingung; seine Grenze prüft `erfasst`. Eine Nachweisfrist
   ohne Bedingung sagt ‚bis zum Stichtag nachweisen‘. -/
example : (regelnZu "§ 6a").map (fun r => (erfasst r ⟨2009, 8, 31⟩, erfasst r ⟨2009, 9, 1⟩)) = [(false, true)] ∧
    anwendung ⟨["§ 30"], ⟨1999, 12, 31⟩, .nachweisfrist, .nachweis, [], none⟩ ⟨1999, 12, 31⟩ = .nachweisBisZumStichtag := by
  decide +kernel

example : (regelnZu "§ 36b Abs 3").length = 0 ∧ (regelnZu "§ 144").length = 1 ∧ (regelnZu "§ 79 Abs 2b").length = 1 := by decide

end AustrianLawLean.NO.Uebergangsrecht
