import AustrianLawLean.Grundlagen.Stufenbau

/-!
# Abgabenarten: Art, Erhebung und Ertragshoheit; Abgabenhoheit nach F-VG 1948 und FAG 2024

Fassung: RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. Art 13 B-VG (`NOR40094597`); Finanz-Verfassungsgesetz
1948 (F-VG 1948, Bundesverfassungsgesetz, BGBl. Nr. 45/1948) § 3 (`NOR40139644`), § 5 (`NOR40045888`), § 6 (`NOR40000004`),
§ 7 (`NOR40094201`), § 8 (`NOR40139645`); Finanzausgleichsgesetz 2024 (FAG 2024, BGBl. I Nr. 168/2023) § 9
(`NOR40258537`), § 10 (`NOR40279937`; ab 1. Jänner 2028 `NOR40279943`, nur der Abgeltungsbetrag nach § 39 Abs 2 lit b FLAG
und seine Bezeichnung ändern sich, für dieses Modul ohne Belang), § 15 (`NOR40258543`), § 16 (`NOR40261443`), § 17
(`NOR40258545`); Bundesabgabenordnung (BAO) § 1 (`NOR40217471`), § 3 (`NOR40246277`); ORF-Beitrags-Gesetz 2024 § 10
(`NOR40271881`).

## Zitate

* **Art 13 Abs 1 B-VG:** „Die Zuständigkeiten des Bundes und der Länder auf dem Gebiet des Abgabenwesens werden durch
  ein eigenes Bundesverfassungsgesetz […] geregelt.“
* **§ 5 F-VG 1948:** „Öffentliche Abgaben können vorbehaltlich der Bestimmungen der §§ 7 Abs. 5 und 8 Abs. 5 nur auf
  Grund von Gesetzen erhoben werden.“
* **§ 6 Abs 1 F-VG 1948** (Auszug): „Die Abgaben gliedern sich nach dem Recht der Gebietskörperschaften zur Verfügung
  über den Ertrag im eigenen Haushalt in folgende Haupt- und Unterformen: 1. Ausschließliche Bundesabgaben, deren
  Ertrag ganz dem Bund zufließt. 2. Zwischen Bund und Ländern (Gemeinden) geteilte Abgaben, an deren Ertrag Bund und
  Länder (Gemeinden) beteiligt sind, mit folgenden Unterformen: a) Gemeinschaftliche Bundesabgaben, die durch den Bund
  erhoben werden und aus denen dem Bund und den Ländern (Gemeinden) Ertragsanteile zufließen, b) Zuschlagsabgaben, die
  aus einer Stammabgabe des Bundes und Zuschlägen der Länder (Gemeinden) bestehen, c) Abgaben von demselben
  Besteuerungsgegenstand: Bund und Länder (Gemeinden) erheben gleichartige Abgaben von demselben Besteuerungsgegenstand.
  3. Ausschließliche Landesabgaben, deren Ertrag ganz den Ländern zufließt. 4. […] 5. Ausschließliche Gemeindeabgaben,
  deren Ertrag ganz den Gemeinden zufließt.“
* **§ 7 Abs 1 und 5 F-VG 1948:** „Die Bundesgesetzgebung regelt die Bundesabgaben, das sind die ausschließlichen
  Bundesabgaben, die gemeinschaftlichen Bundesabgaben und bei Zuschlagsabgaben und Abgaben von demselben
  Besteuerungsgegenstand die für den Bund erhobene Abgabe.“ „Die Bundesgesetzgebung kann Gemeinden ermächtigen,
  bestimmte Abgaben auf Grund eines Beschlusses der Gemeindevertretung auszuschreiben.“
* **§ 8 Abs 1, 3 und 5 F-VG 1948:** „Die ausschließlichen Landes(Gemeinde)abgaben, die Zuschläge der Länder
  (Gemeinden) zu Bundesabgaben und die Abgaben von demselben Besteuerungsgegenstand wie eine Bundesabgabe werden
  vorbehaltlich der Bestimmungen des § 7 Abs. 3 bis 5 durch die Landesgesetzgebung geregelt.“ „Neben Bundesabgaben
  dürfen Zuschläge der Länder (Gemeinden) oder gleichartige Abgaben der Länder (Gemeinden) von demselben
  Besteuerungsgegenstand nur mit bundesgesetzlicher Ermächtigung erhoben werden.“ „Die Landesgesetzgebung kann Gemeinden
  ermächtigen, bestimmte Abgaben auf Grund eines Beschlusses der Gemeindevertretung zu erheben. Solche Landesgesetze
  müssen die wesentlichen Merkmale dieser Abgaben, insbesondere auch ihr zulässiges Höchstausmaß bestimmen.“
* **§ 8 Abs 4 Satz 1 F-VG 1948:** „Abgaben der Länder (Gemeinden), die die Einheit des Währungs-, Wirtschafts- und
  Zollgebietes verletzen oder in ihrer Wirkung Zwischenzöllen oder sonstigen Verkehrsbeschränkungen gleichkommen, dürfen
  nicht erhoben werden […]“
* **§ 9 FAG 2024** (Auszug): „Ausschließliche Bundesabgaben sind 1. die Abgabe von Zuwendungen, die Bepreisung von
  Treibhausgasemissionen gemäß dem Nationalen Emissionszertifikatehandelsgesetz 2022, BGBl. I Nr. 10/2022, die
  Digitalsteuer, der Beitrag von land- und forstwirtschaftlichen Betrieben und der Dienstgeberbeitrag zum
  Ausgleichsfonds für Familienbeihilfen […] 3. die EU-Quellensteuer, die Ein- und Ausfuhrzölle samt den zollgesetzlich
  vorgesehenen Ersatzforderungen und den im Zollverfahren auflaufenden Kosten.“
* **§ 10 Abs 1 FAG 2024** (Auszug): „Gemeinschaftliche Bundesabgaben sind die Einkommensteuer, die Körperschaftsteuer,
  die Umsatzsteuer, die Mindeststeuer, […] die Mineralölsteuer, die Paketsteuer, […] die Normverbrauchsabgabe, die
  motorbezogene Versicherungssteuer, die Werbeabgabe, die Konzessionsabgabe, die Spielbankabgabe und der
  Kunstförderungsbeitrag.“ **§ 10 Abs 2 Satz 2:** „Nebenansprüche im Sinne der Bundesabgabenordnung unterliegen nicht
  der Teilung.“
* **§ 15 Abs 1 und 2 FAG 2024:** „Zuschlagsabgaben sind die Bundesautomaten- und VLT-Abgabe und die Zuschläge zu diesen
  Abgaben.“ „Das Ausmaß der Zuschläge darf 150 % zur Bundesautomaten- und VLT-Abgabe nicht übersteigen und ist durch
  den Landesgesetzgeber sowohl hinsichtlich der Höhe als auch allfälliger Anteile der Gemeinden für alle
  Steuertatbestände eines Landes einheitlich festzulegen.“
* **§ 16 Abs 1 und 2 FAG 2024** (Auszug): „Ausschließliche Landes(Gemeinde)abgaben sind insbesondere: 1. die
  Grundsteuer; 2. die Kommunalsteuer; 3. der Wohnbauförderungsbeitrag; 4. Zweitwohnsitzabgaben; 4a. Abgaben auf
  Wohnungsleerstände; 5. die Feuerschutzsteuer; 6. Fremdenverkehrsabgaben; […] 9. Lustbarkeitsabgaben
  (Vergnügungssteuern) ohne Zweckwidmung des Ertrages; […] 12. Abgaben für das Halten von Tieren; 13. Abgaben von
  freiwilligen Feilbietungen; 14. Abgaben für den Gebrauch von öffentlichem Grund in den Gemeinden und des darüber
  befindlichen Luftraumes; 15. Interessentenbeiträge von Grundstückseigentümern und Anrainern; 16. Gebühren für die
  Benützung von Gemeindeeinrichtungen und -anlagen; 17. die Landes- und Gemeindeverwaltungsabgaben; […] 19. Abgaben für
  das Abstellen mehrspuriger Kraftfahrzeuge in Kurzparkzonen […]“ „Die im Abs. 1 unter Z 1, 2, 4, 9, 12, 13, 14, 16 und
  19 angeführten Abgaben sowie die unter Abs. 1 Z 17 angeführten Gemeindeverwaltungsabgaben sind ausschließliche
  Gemeindeabgaben.“
* **§ 17 Abs 1 und 3 FAG 2024** (Auszug): „Die Gemeinden werden ermächtigt, durch Beschluss der Gemeindevertretung die
  Hebesätze der Grundsteuer bis zum Ausmaß von 500 % festzusetzen.“ „Die Gemeinden werden ferner ermächtigt, durch
  Beschluss der Gemeindevertretung folgende Abgaben vorbehaltlich weitergehender Ermächtigung durch die
  Landesgesetzgebung auszuschreiben: 1. Lustbarkeitsabgaben (Vergnügungssteuern) gemäß § 16 Abs. 1 Z 9, die in
  Hundertteilen des Eintrittsgeldes erhoben werden, allgemein bis zum Ausmaß von 25 %, bei Filmvorführungen bis zum
  Ausmaß von 10 % des Eintrittsgeldes mit Ausschluss der Abgabe. […] 2. ohne Rücksicht auf ihre Höhe Abgaben für das
  Halten von Hunden, […] und für das Halten von anderen Tieren, die nicht in Ausübung eines Berufes oder Erwerbes
  gehalten werden; 3. Abgaben von freiwilligen Feilbietungen gemäß § 16 Abs. 1 Z 13; 4. Gebühren für die Benützung von
  Gemeindeeinrichtungen und -anlagen, die für Zwecke der öffentlichen Verwaltung betrieben werden, mit Ausnahme von
  Weg- und Brückenmauten, bis zu einem Ausmaß, bei dem der mutmaßliche Jahresertrag der Gebühren das doppelte
  Jahreserfordernis für die Erhaltung und den Betrieb der Einrichtung oder Anlage sowie für die Verzinsung und Tilgung
  der Errichtungskosten unter Berücksichtigung einer der Art der Einrichtung oder Anlage entsprechenden Lebensdauer
  nicht übersteigt. 5. Abgaben für das Abstellen mehrspuriger Kraftfahrzeuge in Kurzparkzonen gemäß § 25 StVO 1960.“
* **§ 1 Abs 1 und 2 BAO** (Auszug): „Die Bestimmungen dieses Bundesgesetzes gelten in Angelegenheiten der öffentlichen
  Abgaben (mit Ausnahme der Verwaltungsabgaben des Bundes, der Länder und der Gemeinden) […]“ „Die Bestimmungen dieses
  Bundesgesetzes gelten überdies in Angelegenheiten der Beiträge an öffentliche Fonds oder an Körperschaften des
  öffentlichen Rechts, die nicht Gebietskörperschaften sind, soweit diese Beiträge durch Abgabenbehörden des Bundes zu
  erheben sind.“
* **§ 3 Abs 1 und 2 BAO:** „Abgaben im Sinn dieses Bundesgesetzes sind, wenn nicht anderes bestimmt ist, neben den im
  § 1 bezeichneten öffentlichen Abgaben und Beiträgen auch die im § 2 lit. a, c und d angeführten Ansprüche sowie die
  in Angelegenheiten, auf die dieses Bundesgesetz anzuwenden ist, anfallenden sonstigen Ansprüche auf Geldleistungen
  einschließlich der Nebenansprüche aller Art.“ „Zu den Nebenansprüchen gehören insbesondere a) die
  Abgabenerhöhungen, b) der Verspätungszuschlag, die Anspruchszinsen, die Beschwerdezinsen und die Umsatzsteuerzinsen,
  c) die im Abgabenverfahren auflaufenden Kosten und die in diesem Verfahren festgesetzten Zwangs-, Ordnungs- und
  Mutwillensstrafen, Verwaltungskostenbeiträge sowie die Kosten der Ersatzvornahme, d) die Nebengebühren der Abgaben,
  wie die Stundungszinsen, die Aussetzungszinsen, die Säumniszuschläge und die Kosten (Gebühren und Auslagenersätze)
  des Vollstreckungs- und Sicherungsverfahrens.“
* **§ 10 Abs 1 ORF-Beitrags-Gesetz 2024:** „Die Erhebung des ORF-Beitrags sowie sonstiger damit verbundener Abgaben, die
  Ermittlung aller Beitragsschuldner sowie die Entscheidung über die Befreiung von der Beitragspflicht obliegt der
  „ORF-Beitrags Service GmbH“ […] als mit behördlichen Aufgaben beliehenes Unternehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "F-VG 1948 §8" --gericht Vfgh` (86 Treffer, drei jüngste gelesen) und
`ris.py judikatur "F-VG 1948 §6" --gericht Vfgh` (29 Treffer, Liste); Volltextsuche (OGD-Schnittstelle, Judikatur,
Rechtssätze des VfGH) nach ‚Abgabenbegriff‘ (28 Treffer), ‚Steuererfindungsrecht‘ (2), „Äquivalenzprinzip“ (41),
„Studienbeitrag“ (6), „Kammerumlage“ (28), „Gebührenbegriff“ (1); gelesen sind die hier zitierten Rechtssätze im
Original (Wortlaut, mit Dokumentnummer `JFR_…` im RIS). Gefunden und **nicht** gefunden:

* **Abgabenbegriff (Ertragshoheit):** VfGH G 26/62 (25. März 1963, `ECLI:AT:VFGH:1963:G26.1963`): „Abgaben i. S. der
  Finanzverfassung sind Geldleistungsverpflichtungen, deren Ertrag Gebietskörperschaften zufließt.“ VfGH B 1408/01
  (28. Februar 2002, `ECLI:AT:VFGH:2002:B1408.2001`): »für die Qualifizierung einer Geldleistung als Abgabe im
  finanzverfassungsrechtlichen Sinn in erster Linie darauf ankommt, ob die Ertragshoheit, dh die primäre
  Verfügungsberechtigung über den Ertrag der Geldleistung, bei einer Gebietskörperschaft liegt. Die primäre
  Verfügungsberechtigung kann auch in Form einer (vom Träger der Ertragshoheit vorgenommenen) generellen
  Vorausverfügung, insbesondere einer gesetzlichen Zweckbindung, zum Ausdruck kommen.« VfGH B 514/04 (14. Dezember 2004,
  `ECLI:AT:VFGH:2004:B514.2004`) (`JFR_09958786_04B00514_01`): »Die gesetzliche Zweckwidmung ist für die rechtliche Qualität einer Geldleistung ohne
  Bedeutung« (zur Dienstgeberabgabe, einer ausschließlichen Bundesabgabe). VfGH G 219/01 (7. März 2002,
  `ECLI:AT:VFGH:2002:G219.2001`) (`JFR_09979693_01G00219_01`): »Die den Dienstgebern von geringfügig Beschäftigten auferlegten Beiträge fließen
  nämlich nicht einer Gebietskörperschaft - wie es für eine "öffentliche Abgabe" iS des F-VG 1948 begriffswesentlich ist
  -, sondern den Sozialversicherungsträgern zu.«
* **ORF-Beitrag und Maut:** VfGH E 4624/2024 (24. Juni 2025, `ECLI:AT:VFGH:2025:E4624.2024`): »Der VfGH hegt keinen
  Zweifel, dass es sich beim ORF-Beitrag, der in den Gesetzesmaterialien als Geldleistungsverpflichtung bezeichnet wird,
  um keine Abgabe im finanzverfassungsrechtlichen Sinn handelt, da mit dem ORF-Beitrag dem ORF als mit eigener
  Rechtspersönlichkeit ausgestatteter Stiftung öffentlichen Rechts die Finanzierung seines Aufwandes aus dem
  öffentlich-rechtlichen Auftrag eröffnet wird, womit die Ertragssphäre einer Gebietskörperschaft von vornherein nicht
  berührt wird.« VfGH G 26/05, V 18/05 (Beschluss vom 13. Oktober 2005, `ECLI:AT:VFGH:2005:G26.2005`, zur fahrleistungsabhängigen Maut und der MauttarifV): »Bei der Maut handelt es sich nicht um eine Abgabe im Sinne des F-VG
  1948, sondern um ein privatrechtliches Entgelt für die Benützung bestimmter Straßen.« Zum **Studienbeitrag** und zu
  den **Kammerumlagen** gibt es unter den gefundenen Rechtssätzen keinen zum Abgabenbegriff im Sinn des F-VG; der
  Rechtssatz zur Kammerumlage (VfGH V 8/12, 11. Dezember 2012) nennt sie eine Leistung „der Finanzierung einer
  gesetzlichen beruflichen Vertretung durch deren Angehörige“.
* **Steuererfindungsrecht der Länder:** VfGH G 26/62 (zum FAG 1948): „Der Kreis der ausschließlichen Landesabgaben
  (Gemeindeabgaben) ist beliebig erweiterungsfähig ("Steuererfindungsrecht")“; VfGH E 103/2025 (17. Juni 2026,
  `ECLI:AT:VFGH:2026:E103.2025`, Tiroler Leerstandsabgabe): »Nach diesem aus §8 Abs3 F-VG abzuleitenden Recht sind die
  Länder der Rsp des VfGH zufolge auch ohne bundesgesetzliche Ermächtigung berechtigt, Abgaben einzuführen, sofern keine
  Gleichartigkeit zu einer Bundesabgabe besteht.« VfGH E 3469/2025 (25. September 2026,
  `ECLI:AT:VFGH:2026:E3469.2025`, Salzburger Infrastruktur-Bereitstellungsbeitrag): »Die Bemessungsgrundlagen dieser
  Abgaben sind somit völlig verschieden, weshalb sie nicht als gleichartig iSd §8 Abs3 F-VG 1948 zu qualifizieren
  sind.« (Gleichartigkeit mit der Bodenwertabgabe).
* **Ermächtigung der Gemeinden (§ 8 Abs 5 F-VG):** VfGH V 5/2026 (2. Oktober 2026, `ECLI:AT:VFGH:2026:V5.2026`, Vorarlberger Zweitwohnungsabgabe): »Gemäß §8 Abs5 F-VG müssen solche Gesetze die wesentlichen Merkmale einer Abgabe
  bestimmen. Dazu zählen der Besteuerungsgegenstand, die Bemessungsgrundlage, die Regelung der Steuerschuldnerschaft
  sowie – schon auf Grund der ausdrücklichen Anordnung in §8 Abs5 F-VG – das zulässige Höchstausmaß der Abgabe.« VfGH
  V 77/05 (14. Dezember 2005, `ECLI:AT:VFGH:2005:V77.2005`, zum FAG 2001) (`JFR_09948786_05V00077_01`): »Solche Interessentenbeiträge sind
  ausschließliche Landes(Gemeinde)abgaben, die, sollen sie auf Grund eines Beschlusses der Gemeindevertretung erhoben
  werden, gemäß §8 Abs5 F-VG 1948 eines Landesgesetzes bedürfen, das die Gemeinden zur Erhebung solcher Abgaben
  ermächtigt; eine bundesgesetzliche Ermächtigung, wie sie für (bestimmte) Benützungsgebühren erteilt ist (vgl §16 Abs3
  Z4 FAG 2001), ist für Interessentenbeiträge nämlich nicht gegeben.« (Die Entsprechung im FAG 2024 sind § 16 Abs 1
  Z 15 und § 17 Abs 3 Z 4; die Übertragung auf das FAG 2024 ist **Anwendung**, der Text ist wortgleich in der Sache.)
* **Gebühr und Äquivalenzprinzip:** VfGH E 248/2019 (26. Juni 2020, `ECLI:AT:VFGH:2020:E248.2019`, pauschalierte Jahresgebühr nach der TabakgebührenV) (`JFR_20200626_19E00248_01`): »In diesem Sinne hat der VfGH in seiner Judikatur nicht nur den Standpunkt
  eingenommen, das Äquivalenzprinzip gebiete, dass die gesamten Erträge der Einnahmen nicht höher sein dürfen als die
  gesamten der Einrichtung für die Erbringung der Leistungen erwachsenden Aufwendungen, sondern auch, dass die Leistungen
  zu angemessenen Gebühren zur Verfügung gestellt werden müssen.« VfGH V 31/2019 (27. Februar 2020,
  `ECLI:AT:VFGH:2020:V31.2019`, Abfallsammelstelle, zum FAG 2017): »vermag die Aufstellung der jährlichen Aufwendungen
  aber nicht zu zeigen, dass der mutmaßliche Jahresertrag der Gebühren das doppelte Jahreserfordernis iSd §17 Abs3 Z4
  FAG 2017 übersteigen würde« (die Grenze des Gesetzes, nicht die engere des Äquivalenzprinzips, wurde geprüft). VfGH
  V 435/2020 (30. September 2021, `ECLI:AT:VFGH:2021:V435.2020`): »in der Einrichtung erst dann ein Überschuss entsteht, wenn der mutmaßliche Jahresertrag der Gebühren das Jahreserfordernis für die Erhaltung und den Betrieb der Einrichtung sowie für die Verzinsung und Tilgung der Errichtungskosten unter Berücksichtigung einer der Art der Einrichtung oder Anlage entsprechenden Lebensdauer übersteigt«. Dieselbe Entscheidung prüft, ob die Gemeinde »Überschüsse in einer Höhe erzielt hätte, die allfälligen Kostenüberdeckungen den Charakter einer Steuer verleihen
  würden« (verneint). Sie misst die Überdeckung also am einfachen Jahreserfordernis, nicht am doppelten, sagt aber nicht,
  wie sich das zur Grenze des § 17 Abs 3 Z 4 FAG verhält. Das sagt VfGH B260/01 (nächster Punkt).
* **Obergrenze und Äquivalenzprinzip:** VfGH B260/01 (10. Oktober 2001, `ECLI:AT:VFGH:2001:B260.2001`, Entscheidungstext am
  23. Dezember 2026 gelesen, zu § 15 Abs 3 Z 5 FAG 1997, dieselbe Grenze wie heute) hat keine Bedenken gegen die Ermächtigung bis zum
  doppelten Jahreserfordernis (das Äquivalenzprinzip ist verfassungsrechtlich nicht geboten), liest sie aber so: »Die Ermächtigung muß so verstanden werden, daß ihre Ausschöpfung nur aus Gründen in Betracht kommt, die mit der betreffenden Einrichtung in einem inneren Zusammenhang stehen.« Ebenso VfGH 7. 12. 2023, V76/2023 ua (zu § 17 Abs 3 Z 4 FAG 2017); Näheres und die Rechnung mit Wertung: `GemeindeAbg.Kanal.fagHoehe`.
* **BAO § 3:** `ris.py judikatur "BAO §3" --gericht Vwgh` (47 Treffer, die zehn jüngsten angesehen, nur die Normzeilen): Rechtssätze zu
  Einzelfragen (etwa § 3 Abs 2 lit a BAO und § 29 Abs 6 FinStrG, VwGH Ro 2022/16/0020; § 236 BAO, Ra 2024/16/0038); keiner
  davon betrifft den Abgabenbegriff, sie sind nicht verwertet.
* **Nicht gefunden (offen):** ein Rechtssatz, der Steuer, Gebühr und Beitrag allgemein gegeneinander abgrenzt (die
  Suche nach „Abgabenbegriff“ mit „Gegenleistung“, „Beitrag“ und „Gebühr“ brachte nur die oben genannten Entscheidungen);
  Rechtsprechung zum Verhältnis der Zuschlagsgrenze des § 15 Abs 2 FAG 2024
  (das Gesetz ist neu). Das Modell macht hier nur, was Wortlaut und die zitierten Rechtssätze tragen.

## Was modelliert ist

* **Typ der Abgabe** (`Typ`): Art (`Art`: Steuer, Gebühr, Beitrag, Zoll, Umlage), Erhebung (`Erhebung`: Bund, Land,
  Gemeinde, Sozialversicherung, Kammer, sonstige Stelle) und Ertragshoheit nach § 6 Abs 1 F-VG (`Ertragshoheit`). Dazu
  zwei Ausgänge, die das F-VG nicht kennt: `ausserhalbFVG` (der Ertrag steht keiner Gebietskörperschaft zu, also keine
  Abgabe im Sinn des F-VG; Sozialversicherung, Kammern, ORF) und `ungeklaert` (die Einordnung ist offen).
* **Die Gruppen der Steuernseite** (`Gruppe`, zehn Gruppen mit den Namen aus `STEUER_GRUPPEN` in `site/build.py`) und
  die Obergrenze der Typen, die jede Gruppe zulässt (`Gruppe.erlaubt`); die Prüfung der Zeilen von `site/steuern.json`
  steht im Bericht des Pakets (`paket/AP114.json`).
* **Abgabenhoheit:** wer die Abgabe regelt (`Ertragshoheit.gesetzgeber`, § 7 Abs 1, § 8 Abs 1 F-VG), das
  Steuererfindungsrecht der Länder mit seinen Schranken (`Landesabgabe.zulaessig`, § 8 Abs 3 und 4 F-VG), die
  Ermächtigung der Gemeinden zum Beschluss einer Abgabe (`Ermaechtigung`, `gemeindeKannErheben`; § 7 Abs 5, § 8 Abs 5 F-VG,
  § 17 FAG), die Gruppen des § 16 FAG und ihre Ermächtigung nach § 17 (`Fag16`, `Fag16.grenze`).
* **Grenzen:** Zuschlag der Länder bis 150 % (`zuschlagZulaessig`, § 15 Abs 2 FAG), Hebesatz der Grundsteuer bis 500 %
  (`hebesatzZulaessig`, § 17 Abs 1), Lustbarkeitsabgabe bis 25 % und 10 % (`lustbarkeitGrenze`), Gebühr für Gemeindeeinrichtungen
  bis zum doppelten Jahreserfordernis (`gebuehrInFagGrenze`, nur die Zahlengrenze) und das Äquivalenzprinzip der Rechtsprechung (`aequivalent`).
* **BAO:** Nebenansprüche (`Nebenanspruch`, § 3 Abs 2 BAO), ihre Ausnahme von der Teilung (§ 10 Abs 2 FAG) und der
  Anwendungsbereich der BAO (`unterliegtBAO`, § 1 BAO).

## Befunde

* **Die Kette »FAG, Landesgesetz, Gemeinderatsbeschluss« ist eine Alternative, keine Stufenfolge
  (`ermaechtigung_alternativ`, `kette_ohne_vorrang`):** Eine Gemeinde kann eine Abgabe durch Beschluss erheben, wenn ein
  Bundesgesetz sie ermächtigt (§ 7 Abs 5 F-VG, etwa § 17 FAG) **oder** wenn ein Landesgesetz sie ermächtigt und dabei die
  wesentlichen Merkmale samt Höchstausmaß bestimmt (§ 8 Abs 5). Beide Ermächtigungen zusammen verlangt das Gesetz nicht;
  Bundesgesetz und Landesgesetz sind im Stufenbau unvergleichbar (`Stufenbau.bundes_und_landesgesetz_unvergleichbar`).
  Beim Interessentenbeitrag gibt es keine Bundesermächtigung, dort braucht es das Landesgesetz
  (`interessentenbeitrag_braucht_landesgesetz`); bei Benützungsgebühren der Gemeinde genügt die Ermächtigung des § 17
  FAG (`benuetzungsgebuehr_hat_bundesermaechtigung`).
* **Zuschläge sind nur bis zur Obergrenze zulässig (`zuschlag_zulaessig_iff`, `zuschlag_hoechstens_gesamt`):** Ein
  Landeszuschlag zur Bundesautomaten- und VLT-Abgabe ist genau bis 150 % zulässig; mit 150 % beträgt die Gesamtbelastung
  höchstens das Zweieinhalbfache der Stammabgabe. Ohne Bundesermächtigung ist jeder Zuschlag unzulässig
  (`zuschlag_nur_mit_ermaechtigung`).
* **Steuererfindungsrecht (`steuererfindung`, `gleichartig_ohne_ermaechtigung_unzulaessig`):** Eine Landesabgabe, die
  weder Zuschlag noch gleichartig zu einer Bundesabgabe ist und die Wirtschaftseinheit nicht verletzt, braucht keine
  Ermächtigung des Bundes (VfGH E 103/2025). Ob eine Abgabe gleichartig ist, ist Parameter (Rechtsfrage); belegt sind die
  Fälle Bodenwertabgabe gegen Infrastruktur-Bereitstellungsbeitrag (nicht gleichartig, E 3469/2025) und Fremdenverkehrsbeitrag
  gegen Einkommensteuer (G 26/62, gleichartig, ohne Ermächtigung unzulässig).
* **Der Abgabenbegriff folgt in erster Linie der Ertragshoheit, nicht dem Zweck (`zweckwidmung_aendert_nichts`,
  `beispiele_einordnung`):** Eine Geldleistung ist eine Abgabe im Sinn des F-VG, wenn ihr Ertrag einer Gebietskörperschaft
  zusteht; die gesetzliche Zweckbindung ändert daran nichts (B 1408/01, B 514/04). Damit sind der ORF-Beitrag (E 4624/2024)
  und die pauschalierten Dienstgeberbeiträge für geringfügig Beschäftigte nach § 53a ASVG (G 219/01: „jedenfalls in ihrer
  derzeitigen Ausgestaltung“) keine Abgaben im Sinn des F-VG, der Dienstgeberbeitrag zum Ausgleichsfonds für Familienbeihilfen
  (ausschließliche Bundesabgabe, FAG § 9) aber schon, obwohl er „Beitrag“ heißt. Die Maut ist laut VfGH ein
  privatrechtliches Entgelt (G 26/05). Beim Studienbeitrag ist die Frage offen. Das Modell macht die Ertragshoheit zum
  einzigen Merkmal (neben dem privatrechtlichen Entgelt); der VfGH sagt „in erster Linie“ und zieht daneben auch die Absicht
  des Gesetzgebers heran („Der Gesetzgeber wollte mit der Dienstgeberabgabe eine Abgabe schaffen“, B 514/04; ebenso
  B 1408/01 zum Kabelrundfunkbeitrag). Diese Zusatzkriterien sind nicht modelliert.
* **BAO-Abgabe und F-VG-Abgabe sind verschiedene Begriffe (`bao_weiter_als_fvg`, `nebenanspruch_nicht_geteilt`):** Die BAO
  gilt auch für Beiträge an Körperschaften des öffentlichen Rechts, wenn Abgabenbehörden des Bundes sie erheben (§ 1 Abs 2),
  und für Nebenansprüche (§ 3). § 3 Abs 1 BAO unterscheidet beide von den „öffentlichen Abgaben“ des § 1; ob sie
  Abgaben im Sinn des F-VG sind, entscheidet das Modul nicht (für Beiträge an Kammern und Fonds nimmt es mangels Ertrag bei
  einer Gebietskörperschaft `ausserhalbFVG` an, in Analogie zu G 219/01). Nebenansprüche unterliegen nicht der Teilung
  (§ 10 Abs 2 FAG). Verwaltungsabgaben nimmt § 1 Abs 1 BAO aus.
* **Zwei Maßstäbe für Gebühren (`aequivalenz_genuegt_fag`, `fag_grenze_nicht_aequivalent`):** Das FAG lässt für
  Gemeindeeinrichtungen einen Jahresertrag bis zum Doppelten des Jahreserfordernisses zu; das Äquivalenzprinzip verlangt nach
  dem VfGH, dass die Erträge nicht höher sind als die Aufwendungen. Wer das Äquivalenzprinzip einhält, hält die Grenze des
  FAG ein; umgekehrt nicht. Der VfGH (B260/01, V76/2023 ua) sagt, wie beide zusammengehen: Das Äquivalenzprinzip ist kein
  Verfassungsgebot, über die vollen Kosten hinaus darf die Ermächtigung aber nur aus Gründen ausgeschöpft werden, die mit der
  Einrichtung in einem inneren Zusammenhang stehen. `gebuehrInFagGrenze` prüft nur die Zahlengrenze, die Wertung zum
  Zusammenhang führt `GemeindeAbg.Kanal.fagHoehe`.

**Annahmen:** Der Gemeinderatsbeschluss wird im Stufenbau als Verordnung einer Landesbehörde geführt (`Glied.stufe`);
`Stufenbau` kennt keine eigene Stufe für Gemeindeverordnungen (die zitierten Verfahren V 77/05, V 31/2019, V 435/2020,
V 5/2026 sind Verordnungsprüfungen nach Art 139 B-VG). Folge: In diesem Stufenbau steht das Landesgesetz über dem
Gemeindebeschluss, das FAG aber nicht (`hoeherB` ist für Bundesgesetz und Landesverordnung falsch), obwohl der Beschluss auf
§ 17 FAG allein beruhen kann; für die Aussage „Alternative, keine Kette“ ist das ohne Belang, die Rangfolge der Glieder ist
aber keine Aussage über den Rang des FAG gegenüber dem Beschluss. Das F-VG ist nach der RIS-Angabe (`Typ BVG`) ein
Bundesverfassungsgesetz, das FAG 2024 ein Bundesgesetz (`Typ BG`). Beträge sind Cent als `Nat`. Das Jahreserfordernis ist
im Modell die Summe aus Erhaltung und Betrieb sowie Verzinsung und Tilgung (`jahreserfordernis`); wie es zu berechnen ist
(Zuschüsse, Anschlussgebühren, Lebensdauer), regelt V 435/2020 und ist nicht modelliert.

## Nicht modelliert

* Die Befristung des FAG 2024: § 33 Abs 1 Z 1 FAG 2024 (`NOR40258562`): „Es treten außer Kraft: 1. dieses Bundesgesetz mit Ausnahme des Abs. 2 dieses Paragrafen und des § 32 Abs. 2 mit Ablauf des 31. Dezember 2028;“. Die zitierten §§ 9, 10, 15, 16 und 17 gelten
  bis dahin (RIS: Fassung bis 31. Dezember 2028); danach hängt die Ertragshoheit am Nachfolgegesetz (Abs 2: bis zu einer gesetzlichen Neuregelung werden die zuletzt geltenden Bestimmungen vorläufig weiter angewandt). Das Modell hat dafür keinen Stichtag.
* Die Unterformen Z 2 lit c, Z 4 lit a bis c des § 6 Abs 1 F-VG (Abgaben von demselben Besteuerungsgegenstand,
  gemeinschaftliche Landesabgaben, Zuschläge der Gemeinden zu Landesabgaben); § 7 Abs 3 und 4 F-VG (Bundesvorbehalt,
  Vorbehalt der Regelung zur Verhinderung von Doppelbesteuerung), § 8 Abs 2 (Land behält, teilt oder überlässt) und
  Abs 6 (Verpflichtung der Gemeinden), § 8 Abs 4 Satz 1 zweiter Halbsatz (Verbrauchsabgaben; die Ausnahme des Satzes 2 für
  Abgaben auf entgeltliche Lieferungen mit Bundesermächtigung ist nur als Kennzeichen `lieferungMitErmaechtigung` modelliert);
  § 3 Abs 2 F-VG (Landesumlage; deshalb `ungeklaert`); § 6 Abs 2 F-VG (Erhebung mehrerer gleichartiger Abgaben nebeneinander).
* Die Verteilung der Ertragsanteile (§§ 11 bis 14 FAG), der Abgeltungsbetrag und die Abzüge vor der Teilung (§ 10 Abs 2),
  § 16 Abs 3 FAG (Umsatzsteuer gehört nicht zur Bemessungsgrundlage), § 17 Abs 2 und 4 FAG, die Ausnahmen des § 17 Abs 3
  Z 1 und Z 5 (Theater, Glücksspiel, Einsatzfahrzeuge und weitere), die Einschränkungen der Z 2 (Wachhunde, Assistenzhunde,
  Tiere in Ausübung eines Berufes oder Erwerbes sind ausgenommen) und der Z 4 (nur Einrichtungen, die für Zwecke der
  öffentlichen Verwaltung betrieben werden, ohne Weg- und Brückenmauten).
* Der Vorbehalt des § 17 Abs 3 („vorbehaltlich weitergehender Ermächtigung durch die Landesgesetzgebung“): Die Grenzen der
  Z 1 bis 5 (`Fag16.grenze`, `lustbarkeitGrenze`, `gebuehrInFagGrenze`) sind die Grenzen der Bundesermächtigung; ein Landesgesetz
  kann darüber hinaus ermächtigen (so die Steuernseite zum Tiroler VergnügungssteuerG 2017). Das Hebesatz-Höchstmaß des Abs 1
  (500 %) hat diesen Vorbehalt nicht.
* Das Verhältnis von Zuschlägen mehrerer Länder und Gemeinden zueinander und die einheitliche Festlegung „für alle
  Steuertatbestände eines Landes“ (§ 15 Abs 2).
* Die Abgrenzung von Steuer, Gebühr und Beitrag im Einzelfall: `Art` ist eine Angabe des Aufrufers, die das Modell nicht
  aus dem Ertrag ableitet (die Rechtsprechung dazu ist nicht belegt).
* Verfahren: Kundmachung der Gemeindeverordnung, Prüfung durch den VfGH (Art 139 B-VG), Landesabgabenordnungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 13 B-VG, §§ 3, 5 bis 8 F-VG 1948, §§ 9, 10, 15, 16, 17 FAG 2024, §§ 1, 3 BAO, § 10 ORF-BG 2024, VfGH G 26/62, B 1408/01, B 514/04, G 219/01, G 26/05, E 4624/2024, E 103/2025, E 3469/2025, V 5/2026, V 77/05, E 248/2019, V 31/2019, V 435/2020 | `zweckwidmung_aendert_nichts`, `ertrag_bei_gebietskoerperschaft_ist_abgabe`, `steuererfindung`, `zuschlag_zulaessig_iff`, `ermaechtigung_alternativ`, `interessentenbeitrag_braucht_landesgesetz`, `aequivalenz_genuegt_fag`, `kette_ohne_vorrang`, `zoll_nur_in_zoelle`, `bao_weiter_als_fvg`

namespace AustrianLawLean.Grundlagen.Abgabenarten

open AustrianLawLean.Grundlagen.Stufenbau (Stufe hoeherB)

/-! ## Art, Erhebung, Ertragshoheit -/

/-- Die Art der Abgabe im finanzrechtlichen Sprachgebrauch: Steuer, Gebühr, Beitrag, Zoll, Umlage. Die Art ist eine
    Angabe des Aufrufers; die Abgrenzung im Einzelnen ist nicht Gegenstand des Moduls (siehe „Nicht modelliert“). Ein eigener
    Ausgang für privatrechtliche Entgelte fehlt: Die Maut (laut G 26/05 ein privatrechtliches Entgelt) wird hier als Gebühr
    angegeben, ihre Einordnung außerhalb des F-VG steht in der Ertragshoheit (`ausserhalbFVG`). -/
inductive Art where
  /-- Steuer (auch Abgaben mit besonderem Namen, etwa „Abgabe“ oder „Beitrag“, wenn der Ertrag allgemein verwendet wird). -/
  | steuer
  /-- Gebühr (Entgelt für eine Leistung der Verwaltung oder die Benützung einer Einrichtung). -/
  | gebuehr
  /-- Beitrag (etwa Interessentenbeitrag, Sozialversicherungsbeitrag). -/
  | beitrag
  /-- Zoll (Ein- und Ausfuhrzölle, § 9 Z 3 FAG 2024). -/
  | zoll
  /-- Umlage (Kammerumlage, Landesumlage, Bezirksumlage). -/
  | umlage
  deriving DecidableEq, Repr

/-- Wer die Abgabe erhebt. `sonstige` sind beliehene Unternehmen und andere Stellen (ORF-Beitrags Service GmbH nach § 10
    Abs 1 ORF-Beitrags-Gesetz 2024, Universitäten, Tourismusverbände); `kammer` steht auch für Körperschaften wie die
    Hochschülerschaft. -/
inductive Erhebung where
  | bund
  | land
  | gemeinde
  | sozialversicherung
  | kammer
  | sonstige
  deriving DecidableEq, Repr

/-- Die Haupt- und Unterformen der Abgaben nach dem Recht, über den Ertrag im eigenen Haushalt zu verfügen
    (§ 6 Abs 1 F-VG 1948, Ziffern 1, 2 lit a und lit b, 3 und 5), dazu die zwei Ausgänge außerhalb des F-VG. -/
inductive Ertragshoheit where
  /-- Z 1: ausschließliche Bundesabgabe, Ertrag ganz dem Bund (§ 9 FAG 2024). -/
  | ausschliesslichBund
  /-- Z 2 lit a: gemeinschaftliche Bundesabgabe, Ertragsanteile für Bund, Länder und Gemeinden (§ 10 FAG 2024). -/
  | gemeinschaftlichBund
  /-- Z 2 lit b: Zuschlagsabgabe, Stammabgabe des Bundes und Zuschläge der Länder (Gemeinden) (§ 15 FAG 2024). -/
  | zuschlagBund
  /-- Z 3: ausschließliche Landesabgabe, Ertrag ganz den Ländern (§ 16 FAG 2024, soweit nicht Gemeindeabgabe). -/
  | ausschliesslichLand
  /-- Z 5: ausschließliche Gemeindeabgabe, Ertrag ganz den Gemeinden (§ 16 Abs 2 FAG 2024). -/
  | ausschliesslichGemeinde
  /-- Der Ertrag steht keiner Gebietskörperschaft zu: keine Abgabe im Sinn des F-VG (Sozialversicherung, Kammer, ORF). -/
  | ausserhalbFVG
  /-- Die Einordnung ist offen (etwa die Landesumlage nach § 3 Abs 2 F-VG, die § 6 nicht einordnet). -/
  | ungeklaert
  deriving DecidableEq, Repr

/-- Der Typ einer Abgabe: Art, Erhebung und Ertragshoheit. -/
structure Typ where
  art : Art
  erhebung : Erhebung
  ertrag : Ertragshoheit
  deriving DecidableEq, Repr

/-- Bund ist am Ertrag beteiligt (Z 1, Z 2 lit a und b). -/
def Ertragshoheit.bundBeteiligt : Ertragshoheit → Bool
  | .ausschliesslichBund => true
  | .gemeinschaftlichBund => true
  | .zuschlagBund => true
  | _ => false

/-- Länder oder Gemeinden sind am Ertrag beteiligt (Z 2 lit a und b, Z 3, Z 5). -/
def Ertragshoheit.laenderGemeindenBeteiligt : Ertragshoheit → Bool
  | .gemeinschaftlichBund => true
  | .zuschlagBund => true
  | .ausschliesslichLand => true
  | .ausschliesslichGemeinde => true
  | _ => false

/-- „Zwischen Bund und Ländern (Gemeinden) geteilte Abgaben“ (§ 6 Abs 1 Z 2): Bund und Länder oder Gemeinden sind
    am Ertrag beteiligt. Die Unterform lit c (Abgaben von demselben Besteuerungsgegenstand) kennt `Ertragshoheit` nicht
    (siehe „Nicht modelliert“); `geteilt` meint daher nur lit a und lit b. -/
def Ertragshoheit.geteilt (h : Ertragshoheit) : Bool := h.bundBeteiligt && h.laenderGemeindenBeteiligt

/-- Die geteilten Abgaben sind im Modell genau die gemeinschaftlichen Bundesabgaben und die Zuschlagsabgaben (Unterformen
    lit a und lit b des § 6 Abs 1 Z 2 F-VG; lit c ist nicht modelliert). -/
theorem geteilt_iff (h : Ertragshoheit) :
    h.geteilt = true ↔ (h = .gemeinschaftlichBund ∨ h = .zuschlagBund) := by
  cases h <;> decide

/-- Ausschließliche Bundesabgaben und ausschließliche Landes- oder Gemeindeabgaben werden nicht geteilt. -/
theorem ausschliessliche_nicht_geteilt :
    Ertragshoheit.ausschliesslichBund.geteilt = false ∧ Ertragshoheit.ausschliesslichLand.geteilt = false ∧
    Ertragshoheit.ausschliesslichGemeinde.geteilt = false := by
  decide

/-! ## Der Abgabenbegriff nach dem F-VG -/

/-- Wem der Ertrag einer Geldleistung zusteht. -/
inductive Ertragsempfaenger where
  /-- Bund, Land oder Gemeinde. -/
  | gebietskoerperschaft
  /-- Ein anderer Rechtsträger (Sozialversicherungsträger, Kammer, ORF). -/
  | andererRechtstraeger
  /-- Nicht bekannt oder nicht geprüft. -/
  | unbekannt
  deriving DecidableEq, Repr

/-- Der Ertragsempfänger einer Ertragshoheit: eine der Formen des § 6 F-VG heißt, dass der Ertrag bei einer
    Gebietskörperschaft liegt. -/
def Ertragshoheit.empfaenger : Ertragshoheit → Ertragsempfaenger
  | .ausserhalbFVG => .andererRechtstraeger
  | .ungeklaert => .unbekannt
  | _ => .gebietskoerperschaft

/-- Das Ergebnis der Einordnung. -/
inductive Einordnung where
  /-- Abgabe im Sinn des F-VG. -/
  | abgabe
  /-- Keine Abgabe im Sinn des F-VG. -/
  | keineAbgabe
  /-- Nicht entschieden (nie als „Abgabe“ oder „keine Abgabe“ auszugeben). -/
  | offen
  deriving DecidableEq, Repr

/-- Eine Geldleistung, die der Staat oder eine Stelle verlangt. -/
structure Geldleistung where
  /-- Wem der Ertrag zusteht (Ertragshoheit, »primäre Verfügungsberechtigung«). -/
  empfaenger : Ertragsempfaenger
  /-- Der Ertrag ist gesetzlich zweckgewidmet. -/
  zweckgewidmet : Bool := false
  /-- Die Leistung ist nach dem VfGH ein privatrechtliches Entgelt (bei der Maut belegt, G 26/05; sonst Analogie). -/
  privatrechtlichesEntgelt : Bool := false
  deriving DecidableEq, Repr

/-- Abgabe im Sinn des F-VG: Der VfGH stellt „in erster Linie“ darauf ab, ob der Ertrag bei einer Gebietskörperschaft
    liegt (B 1408/01, G 26/62, G 219/01); ein privatrechtliches Entgelt ist keine Abgabe (G 26/05, nur an der Maut
    belegt); ist der Empfänger nicht bekannt, ist die Frage offen. Die Zweckbindung bleibt außer Betracht
    (B 1408/01, B 514/04). -/
def Geldleistung.einordnung (g : Geldleistung) : Einordnung :=
  if g.privatrechtlichesEntgelt then .keineAbgabe
  else match g.empfaenger with
    | .gebietskoerperschaft => .abgabe
    | .andererRechtstraeger => .keineAbgabe
    | .unbekannt => .offen

/-- Die Einordnung eines Typs über seine Ertragshoheit. -/
def Typ.einordnung (t : Typ) : Einordnung := ({ empfaenger := t.ertrag.empfaenger } : Geldleistung).einordnung

/-- Die gesetzliche Zweckwidmung ändert die Einordnung nicht (B 1408/01: „primäre Verfügungsberechtigung … in Form
    … einer gesetzlichen Zweckbindung“; B 514/04: „Die gesetzliche Zweckwidmung ist für die rechtliche Qualität einer
    Geldleistung ohne Bedeutung“). -/
theorem zweckwidmung_aendert_nichts (g : Geldleistung) (b : Bool) :
    ({ g with zweckgewidmet := b } : Geldleistung).einordnung = g.einordnung := rfl

/-- Liegt der Ertrag bei einer Gebietskörperschaft und ist die Leistung kein privatrechtliches Entgelt, ist sie im Modell
    eine Abgabe im Sinn des F-VG, gleichgültig wofür der Ertrag verwendet wird. Der VfGH stellt „in erster Linie“ auf die
    Ertragshoheit ab und zieht auch die Absicht des Gesetzgebers heran (B 514/04, B 1408/01); das ist nicht modelliert. -/
theorem ertrag_bei_gebietskoerperschaft_ist_abgabe (g : Geldleistung) (h : g.empfaenger = .gebietskoerperschaft)
    (hp : g.privatrechtlichesEntgelt = false) : g.einordnung = .abgabe := by
  simp [Geldleistung.einordnung, h, hp]

/-- Fließt der Ertrag einem anderen Rechtsträger zu, ist die Leistung keine Abgabe im Sinn des F-VG (G 219/01,
    E 4624/2024). -/
theorem ertrag_bei_anderem_ist_keine_abgabe (g : Geldleistung) (h : g.empfaenger = .andererRechtstraeger) :
    g.einordnung = .keineAbgabe := by
  unfold Geldleistung.einordnung
  cases hp : g.privatrechtlichesEntgelt <;> simp [h]

/-- Ein Typ ist genau dann eine Abgabe, wenn seine Ertragshoheit eine der Formen des § 6 F-VG ist. -/
theorem typ_abgabe_iff (t : Typ) :
    t.einordnung = .abgabe ↔ (t.ertrag ≠ .ausserhalbFVG ∧ t.ertrag ≠ .ungeklaert) := by
  unfold Typ.einordnung Geldleistung.einordnung
  cases t.ertrag <;> simp [Ertragshoheit.empfaenger]

/-- Beispiele für alle drei Ausgänge: Die Dienstgeberabgabe und der Kabelrundfunkbeitrag (Ertrag beim Bund, zweckgewidmet,
    B 514/04, B 1408/01) sind Abgaben; der Dienstgeberbeitrag der Sozialversicherung (G 219/01), der ORF-Beitrag
    (E 4624/2024) und die Maut (G 26/05) sind es nicht; der Studienbeitrag ist offen (keine Entscheidung gefunden). -/
theorem beispiele_einordnung :
    ({ empfaenger := .gebietskoerperschaft, zweckgewidmet := true } : Geldleistung).einordnung = .abgabe ∧
    ({ empfaenger := .andererRechtstraeger } : Geldleistung).einordnung = .keineAbgabe ∧
    ({ empfaenger := .andererRechtstraeger, zweckgewidmet := true } : Geldleistung).einordnung = .keineAbgabe ∧
    ({ empfaenger := .unbekannt, privatrechtlichesEntgelt := true } : Geldleistung).einordnung = .keineAbgabe ∧
    ({ empfaenger := .unbekannt } : Geldleistung).einordnung = .offen := by
  decide

/-! ## Wer die Abgabe regelt -/

/-- Wer die Abgabe regelt. -/
inductive Gesetzgeber where
  /-- Die Bundesgesetzgebung (§ 7 Abs 1 F-VG). -/
  | bund
  /-- Bei Zuschlagsabgaben: die Stammabgabe der Bund, die Zuschläge das Land (§ 7 Abs 1, § 8 Abs 1). -/
  | bundUndLand
  /-- Die Landesgesetzgebung, vorbehaltlich der Bestimmungen des § 7 Abs 3 bis 5 (§ 8 Abs 1 F-VG). -/
  | landVorbehaltlichBund
  deriving DecidableEq, Repr

/-- § 7 Abs 1 und § 8 Abs 1 F-VG: Die Bundesgesetzgebung regelt die ausschließlichen und die gemeinschaftlichen
    Bundesabgaben, bei Zuschlagsabgaben die Stammabgabe, die Landesgesetzgebung die ausschließlichen Landes(Gemeinde)abgaben
    und die Zuschläge. Außerhalb des F-VG und bei offener Einordnung regelt es nichts (`none`). Der Bund hat
    Grundsteuer und Kommunalsteuer nach § 7 Abs 3 selbst geregelt (Bundesgesetze); das ist ein Ausnahmefall des
    Vorbehalts und nicht Teil dieser Zuordnung. -/
def Ertragshoheit.gesetzgeber : Ertragshoheit → Option Gesetzgeber
  | .ausschliesslichBund => some .bund
  | .gemeinschaftlichBund => some .bund
  | .zuschlagBund => some .bundUndLand
  | .ausschliesslichLand => some .landVorbehaltlichBund
  | .ausschliesslichGemeinde => some .landVorbehaltlichBund
  | .ausserhalbFVG => none
  | .ungeklaert => none

/-- Die Bundesabgaben (Z 1 und Z 2 lit a) regelt der Bund, und zwar allein. -/
theorem bundesabgaben_regelt_bund (h : Ertragshoheit) (hb : h = .ausschliesslichBund ∨ h = .gemeinschaftlichBund) :
    h.gesetzgeber = some .bund := by
  rcases hb with rfl | rfl <;> rfl

/-- Was keine Abgabe im Sinn des F-VG ist, regeln §§ 7 und 8 F-VG nicht. -/
theorem keine_abgabe_kein_abgabengesetzgeber (h : Ertragshoheit) (hk : h.empfaenger ≠ .gebietskoerperschaft) :
    h.gesetzgeber = none := by
  cases h <;> simp_all [Ertragshoheit.empfaenger, Ertragshoheit.gesetzgeber]

/-! ## Landesabgaben: das Steuererfindungsrecht und seine Schranken -/

/-- Eine Landesabgabe für die Zulässigkeitsprüfung nach § 8 Abs 3 und 4 F-VG. -/
structure Landesabgabe where
  /-- Gleichartig zu einer Bundesabgabe von demselben Besteuerungsgegenstand (Rechtsfrage, Parameter). -/
  gleichartig : Bool
  /-- Zuschlag zu einer Bundesabgabe. -/
  zuschlag : Bool
  /-- Eine bundesgesetzliche Ermächtigung liegt vor. -/
  bundesErmaechtigung : Bool
  /-- Die Abgabe verletzt die Einheit des Währungs-, Wirtschafts- und Zollgebietes oder wirkt wie ein Zwischenzoll
      (§ 8 Abs 4 Satz 1). -/
  verletztWirtschaftseinheit : Bool
  /-- Es ist eine Abgabe auf entgeltliche Lieferungen, für die eine bundesgesetzliche Ermächtigung besteht: Für sie sind die
      Verbote des Satzes 1 „nicht anzuwenden“ (§ 8 Abs 4 Satz 2). -/
  lieferungMitErmaechtigung : Bool := false
  deriving DecidableEq, Repr

/-- § 8 Abs 3 und 4 F-VG: zulässig ist die Landesabgabe, wenn sie die Wirtschaftseinheit nicht verletzt (außer es ist eine
    Abgabe auf entgeltliche Lieferungen mit bundesgesetzlicher Ermächtigung, Satz 2) und entweder weder Zuschlag noch
    gleichartige Abgabe ist (Steuererfindungsrecht, VfGH E 103/2025, G 26/62) oder eine bundesgesetzliche Ermächtigung hat.
    Das Verbot der Verbrauchsabgaben (Satz 1 zweiter Halbsatz) ist nicht modelliert. -/
def Landesabgabe.zulaessig (a : Landesabgabe) : Bool :=
  (!a.verletztWirtschaftseinheit || a.lieferungMitErmaechtigung) && (!(a.gleichartig || a.zuschlag) || a.bundesErmaechtigung)

/-- Steuererfindungsrecht: Eine neue Landesabgabe, die weder gleichartig noch Zuschlag ist und die Wirtschaftseinheit
    nicht verletzt, ist ohne Bundesermächtigung zulässig (E 103/2025: „auch ohne bundesgesetzliche Ermächtigung
    berechtigt, Abgaben einzuführen, sofern keine Gleichartigkeit zu einer Bundesabgabe besteht“). -/
theorem steuererfindung (a : Landesabgabe) (hg : a.gleichartig = false) (hz : a.zuschlag = false)
    (hw : a.verletztWirtschaftseinheit = false) : a.zulaessig = true := by
  simp [Landesabgabe.zulaessig, hg, hz, hw]

/-- Eine gleichartige Abgabe ohne Ermächtigung des Bundes ist unzulässig (§ 8 Abs 3; G 26/62). -/
theorem gleichartig_ohne_ermaechtigung_unzulaessig (a : Landesabgabe) (hg : a.gleichartig = true)
    (he : a.bundesErmaechtigung = false) : a.zulaessig = false := by
  simp [Landesabgabe.zulaessig, hg, he]

/-- Ein Zuschlag ohne Ermächtigung des Bundes ist unzulässig (§ 8 Abs 3). -/
theorem zuschlag_nur_mit_ermaechtigung (a : Landesabgabe) (hz : a.zuschlag = true) (h : a.zulaessig = true) :
    a.bundesErmaechtigung = true := by
  revert h
  cases hv : a.verletztWirtschaftseinheit <;> cases hl : a.lieferungMitErmaechtigung <;> cases hg : a.gleichartig <;>
    cases he : a.bundesErmaechtigung <;> simp [Landesabgabe.zulaessig, hz, hv, hl, hg, he]

/-- Was die Wirtschaftseinheit verletzt, ist nicht zulässig, auch mit Ermächtigung (§ 8 Abs 4 Satz 1), außer bei einer Abgabe
    auf entgeltliche Lieferungen, für die eine bundesgesetzliche Ermächtigung besteht (Satz 2). -/
theorem wirtschaftseinheit_geht_vor (a : Landesabgabe) (h : a.verletztWirtschaftseinheit = true)
    (hl : a.lieferungMitErmaechtigung = false) : a.zulaessig = false := by
  simp [Landesabgabe.zulaessig, h, hl]

/-- Die Ausnahme des Satzes 2 ist erreichbar: Eine Abgabe auf entgeltliche Lieferungen mit bundesgesetzlicher Ermächtigung ist
    trotz Verletzung der Wirtschaftseinheit zulässig. -/
theorem lieferung_ausnahme :
    ({ gleichartig := false, zuschlag := false, bundesErmaechtigung := true, verletztWirtschaftseinheit := true,
       lieferungMitErmaechtigung := true } : Landesabgabe).zulaessig = true := by
  decide

/-! ## Zuschläge der Länder zur Bundesautomaten- und VLT-Abgabe (§ 15 FAG 2024) -/

/-- § 15 Abs 2 FAG 2024: Das Ausmaß der Zuschläge (in Prozent der Bundesautomaten- und VLT-Abgabe) darf 150 % nicht
    übersteigen. -/
def zuschlagZulaessig (prozent : Nat) : Bool := decide (prozent ≤ 150)

/-- Der Zuschlag in Cent (Prozent der Stammabgabe, abgerundet; Rundung nicht im Gesetz, Annahme). -/
def zuschlagCent (abgabeCent prozent : Nat) : Nat := abgabeCent * prozent / 100

/-- Die Stammabgabe des Bundes, zu der ein Landeszuschlag erhoben wird. Nur für die Bundesautomaten- und VLT-Abgabe gibt
    § 15 FAG 2024 eine Ermächtigung (Abs 1: „Zuschlagsabgaben sind die Bundesautomaten- und VLT-Abgabe und die Zuschläge zu
    diesen Abgaben“). -/
inductive Stammabgabe where
  /-- Die Bundesautomaten- und VLT-Abgabe (§ 15 Abs 1 FAG 2024). -/
  | bundesautomatenVlt
  /-- Jede andere Bundesabgabe: § 15 FAG ermächtigt dafür nicht. -/
  | andere
  deriving DecidableEq, Repr

/-- Der Landeszuschlag mit `prozent` zur Stammabgabe `s` als Landesabgabe: ein Zuschlag, der nur die Ermächtigung des § 15
    FAG hat (Bundesautomaten- und VLT-Abgabe, bis 150 %); zu jeder anderen Bundesabgabe hat er keine Ermächtigung. -/
def landeszuschlag (s : Stammabgabe) (prozent : Nat) : Landesabgabe :=
  { gleichartig := false, zuschlag := true,
    bundesErmaechtigung := decide (s = .bundesautomatenVlt) && zuschlagZulaessig prozent,
    verletztWirtschaftseinheit := false }

/-- Ein Landeszuschlag zur Bundesautomaten- und VLT-Abgabe ist genau bis 150 % zulässig. -/
theorem zuschlag_zulaessig_iff (p : Nat) : (landeszuschlag .bundesautomatenVlt p).zulaessig = true ↔ p ≤ 150 := by
  simp [landeszuschlag, Landesabgabe.zulaessig, zuschlagZulaessig]

/-- Ein Landeszuschlag zu einer anderen Bundesabgabe ist nie zulässig, gleich wie hoch er ist (§ 8 Abs 3 F-VG; § 15 FAG
    ermächtigt nur für die Bundesautomaten- und VLT-Abgabe). -/
theorem zuschlag_andere_stammabgabe_unzulaessig (p : Nat) : (landeszuschlag .andere p).zulaessig = false := by
  simp [landeszuschlag, Landesabgabe.zulaessig]

/-- Mit höchstens 150 % Zuschlag beträgt die Gesamtbelastung (Stammabgabe plus Zuschlag) höchstens das Zweieinhalbfache der
    Stammabgabe, auch nach Abrunden: `2 * (a + z) ≤ 5 * a`. -/
theorem zuschlag_hoechstens_gesamt (a p : Nat) (h : zuschlagZulaessig p = true) :
    2 * (a + zuschlagCent a p) ≤ 5 * a := by
  have hp : p ≤ 150 := of_decide_eq_true h
  unfold zuschlagCent
  have h1 : a * p ≤ a * 150 := Nat.mul_le_mul_left a hp
  omega

/-- Der Zuschlag wächst mit dem Satz (Monotonie). -/
theorem zuschlag_monoton (a p q : Nat) (h : p ≤ q) : zuschlagCent a p ≤ zuschlagCent a q := by
  unfold zuschlagCent
  exact Nat.div_le_div_right (Nat.mul_le_mul_left a h)

/-! ## Der Katalog des § 16 FAG und die Ermächtigung der Gemeinden nach § 17 -/

/-- Die Gruppen ausschließlicher Landes(Gemeinde)abgaben nach § 16 Abs 1 FAG 2024 (Ziffer im Namen; Z 17 ist in
    Landes- und Gemeindeverwaltungsabgaben geteilt, weil Abs 2 nur Letztere zu Gemeindeabgaben erklärt). -/
inductive Fag16 where
  /-- Z 1. -/ | grundsteuer
  /-- Z 2. -/ | kommunalsteuer
  /-- Z 3. -/ | wohnbaufoerderung
  /-- Z 4. -/ | zweitwohnsitz
  /-- Z 4a. -/ | leerstand
  /-- Z 5. -/ | feuerschutzsteuer
  /-- Z 6. -/ | fremdenverkehr
  /-- Z 7. -/ | jagdFischerei
  /-- Z 8. -/ | hoehenstrassenMaut
  /-- Z 9: Lustbarkeitsabgaben ohne Zweckwidmung. -/ | lustbarkeit
  /-- Z 10: Lustbarkeitsabgaben mit Zweckwidmung. -/ | lustbarkeitZweck
  /-- Z 11: Abgaben auf Wohnsitze und Betriebsstätten im Sinn des ORF-Beitrags-Gesetzes. -/ | orfAbgaben
  /-- Z 12: Abgaben für das Halten von Tieren (Hundeabgabe). -/ | tiere
  /-- Z 13. -/ | feilbietung
  /-- Z 14: Gebrauch von öffentlichem Grund und Luftraum. -/ | gebrauch
  /-- Z 15. -/ | interessentenbeitrag
  /-- Z 16: Gebühren für die Benützung von Gemeindeeinrichtungen und -anlagen. -/ | benuetzung
  /-- Z 17, Landesverwaltungsabgaben. -/ | landesVerwaltung
  /-- Z 17, Gemeindeverwaltungsabgaben. -/ | gemeindeVerwaltung
  /-- Z 18: Eingabengebühren im Vergabe-Nachprüfungsverfahren. -/ | vergabeEingabe
  /-- Z 19: Kurzparkzonen. -/ | kurzparken
  deriving DecidableEq, Repr

/-- § 16 Abs 2 FAG 2024: ausschließliche Gemeindeabgaben sind Z 1, 2, 4, 9, 12, 13, 14, 16, 19 und die
    Gemeindeverwaltungsabgaben der Z 17. -/
def Fag16.ausschliesslichGemeinde : Fag16 → Bool
  | .grundsteuer | .kommunalsteuer | .zweitwohnsitz | .lustbarkeit | .tiere | .feilbietung | .gebrauch
  | .benuetzung | .kurzparken | .gemeindeVerwaltung => true
  | _ => false

/-- Die Ertragshoheit einer Gruppe des § 16: ausschließliche Gemeindeabgabe nach Abs 2, sonst ausschließliche
    Landes(Gemeinde)abgabe (Land behält, teilt oder überlässt sie nach § 8 Abs 2 F-VG; im Modell Regelfall Land). -/
def Fag16.ertrag (z : Fag16) : Ertragshoheit :=
  if z.ausschliesslichGemeinde then .ausschliesslichGemeinde else .ausschliesslichLand

/-- Die Grenze, bis zu der die Gemeinden nach § 17 FAG 2024 durch Beschluss der Gemeindevertretung eine Abgabe
    festsetzen dürfen. -/
inductive FagGrenze where
  /-- § 17 enthält keine Ermächtigung der Gemeinden zum Beschluss. -/
  | nichtErmaechtigt
  /-- § 17 ermächtigt, nennt aber keine Obergrenze („ohne Rücksicht auf ihre Höhe“ oder keine Angabe). -/
  | ohneGrenze
  /-- Obergrenze in Prozent (Hebesatz 500 %, Hundertteile des Eintrittsgeldes 25 %). -/
  | prozent (n : Nat)
  /-- Obergrenze: der mutmaßliche Jahresertrag darf das doppelte Jahreserfordernis nicht übersteigen. -/
  | kosten
  deriving DecidableEq, Repr

/-- § 17 FAG 2024: Abs 1 Hebesatz der Grundsteuer bis 500 %; Abs 3 Z 1 Lustbarkeitsabgaben bis 25 % (Z 9), Z 2 Tiere
    „ohne Rücksicht auf ihre Höhe“, Z 3 Feilbietungen, Z 4 Benützungsgebühren (Einrichtungen für Zwecke der öffentlichen
    Verwaltung, ohne Weg- und Brückenmauten) bis zum doppelten Jahreserfordernis, Z 5 Kurzparkzonen. Alle anderen Gruppen des
    § 16 sind nicht ermächtigt. Die Grenzen der Abs 3 gelten „vorbehaltlich weitergehender Ermächtigung durch die
    Landesgesetzgebung“: Es sind die Grenzen der Bundesermächtigung, nicht unbedingt die des Landesrechts. -/
def Fag16.grenze : Fag16 → FagGrenze
  | .grundsteuer => .prozent 500
  | .lustbarkeit => .prozent 25
  | .tiere => .ohneGrenze
  | .feilbietung => .ohneGrenze
  | .benuetzung => .kosten
  | .kurzparken => .ohneGrenze
  | _ => .nichtErmaechtigt

/-- § 17 FAG ermächtigt die Gemeinden zum Beschluss der Abgabe. -/
def Fag16.fagErmaechtigt (z : Fag16) : Bool := z.grenze != .nichtErmaechtigt

/-- Nur ausschließliche Gemeindeabgaben haben eine Ermächtigung nach § 17 FAG (§ 17 Abs 1 und 3 nennen nur Gruppen,
    die § 16 Abs 2 zu Gemeindeabgaben erklärt). -/
theorem fag17_nur_gemeindeabgaben (z : Fag16) (h : z.fagErmaechtigt = true) :
    z.ausschliesslichGemeinde = true := by
  cases z <;> simp_all [Fag16.fagErmaechtigt, Fag16.grenze, Fag16.ausschliesslichGemeinde]

/-- Nicht jede Gemeindeabgabe hat eine Ermächtigung im FAG: Kommunalsteuer (Bundesgesetz), Zweitwohnsitzabgabe und
    Gebrauchsabgabe sind ausschließliche Gemeindeabgaben ohne Ermächtigung nach § 17. -/
theorem gemeindeabgabe_ohne_fag_ermaechtigung :
    (Fag16.kommunalsteuer.ausschliesslichGemeinde = true ∧ Fag16.kommunalsteuer.fagErmaechtigt = false) ∧
    (Fag16.zweitwohnsitz.ausschliesslichGemeinde = true ∧ Fag16.zweitwohnsitz.fagErmaechtigt = false) ∧
    (Fag16.gebrauch.ausschliesslichGemeinde = true ∧ Fag16.gebrauch.fagErmaechtigt = false) := by
  decide

/-- § 17 Abs 1: Der Hebesatz der Grundsteuer ist bis 500 % zulässig. -/
def hebesatzZulaessig (prozent : Nat) : Bool := decide (prozent ≤ 500)

/-- § 17 Abs 3 Z 1: Höchstausmaß der Lustbarkeitsabgabe in Hundertteilen des Eintrittsgeldes nach der Bundesermächtigung:
    allgemein 25 %, bei Filmvorführungen 10 % (vorbehaltlich weitergehender Ermächtigung durch das Landesrecht). -/
def lustbarkeitGrenze (film : Bool) : Nat := if film then 10 else 25

/-- Die Grenze der Grundsteuer im Katalog stimmt mit `hebesatzZulaessig` überein. -/
theorem grundsteuer_grenze_500 (p : Nat) :
    Fag16.grundsteuer.grenze = .prozent 500 ∧ (hebesatzZulaessig p = true ↔ p ≤ 500) := by
  simp [Fag16.grenze, hebesatzZulaessig]

/-- Die Lustbarkeitsabgabe für Filmvorführungen ist strenger begrenzt als die allgemeine. -/
theorem film_strenger : lustbarkeitGrenze true < lustbarkeitGrenze false := by decide

/-! ## Gebühren: Jahreserfordernis und Äquivalenzprinzip -/

/-- § 17 Abs 3 Z 4 FAG 2024: das Jahreserfordernis ist der Aufwand für Erhaltung und Betrieb der Einrichtung plus
    Verzinsung und Tilgung der Errichtungskosten (Cent; Berechnung im Einzelnen nach V 435/2020 nicht modelliert). -/
def jahreserfordernis (erhaltungBetrieb verzinsungTilgung : Nat) : Nat := erhaltungBetrieb + verzinsungTilgung

/-- § 17 Abs 3 Z 4 FAG 2024: Der mutmaßliche Jahresertrag der Gebühren darf das doppelte Jahreserfordernis nicht
    übersteigen (Grenze der Bundesermächtigung, vorbehaltlich weitergehender Ermächtigung durch das Landesrecht; nur für
    Einrichtungen, die für Zwecke der öffentlichen Verwaltung betrieben werden, ohne Weg- und Brückenmauten). Nur die Zahlengrenze:
    Über dem einfachen Jahreserfordernis braucht es zusätzlich Gründe mit innerem Zusammenhang (VfGH B260/01), `true` heißt also nicht ‚zulässig‘. -/
def gebuehrInFagGrenze (jahresertrag erfordernis : Nat) : Bool := decide (jahresertrag ≤ 2 * erfordernis)

/-- Äquivalenzprinzip nach VfGH E 248/2019 (dort zu einer Bundesgebühr, der Jahresgebühr nach der TabakgebührenV): Die
    gesamten Erträge dürfen nicht höher sein als die gesamten Aufwendungen der Einrichtung. Der Aufwand wird hier dem
    Jahreserfordernis gleichgesetzt (Annahme). Für Benützungsgebühren der Gemeinde ist das Prinzip kein Verfassungsgebot (B260/01); die Ausschöpfung darüber hinaus braucht Gründe mit innerem Zusammenhang. -/
def aequivalent (ertrag aufwand : Nat) : Bool := decide (ertrag ≤ aufwand)

/-- Wer das Äquivalenzprinzip einhält, hält die Grenze des FAG ein. -/
theorem aequivalenz_genuegt_fag (e a : Nat) (h : aequivalent e a = true) : gebuehrInFagGrenze e a = true := by
  have h1 : e ≤ a := of_decide_eq_true h
  simp only [gebuehrInFagGrenze, decide_eq_true_eq]
  omega

/-- Die Grenze des FAG ist weiter als das Äquivalenzprinzip: Ein Jahresertrag von 150 bei einem Aufwand von 100 ist nach
    der Grenze des FAG nicht zu hoch, liegt aber über dem Aufwand des Äquivalenzprinzips (im Modell, mit der Annahme
    Aufwand gleich Jahreserfordernis). Ob ein solcher Ertrag gedeckt ist, hängt am inneren Zusammenhang (B260/01;
    `GemeindeAbg.Kanal.fagHoehe`). -/
theorem fag_grenze_nicht_aequivalent :
    ∃ e a : Nat, gebuehrInFagGrenze e a = true ∧ aequivalent e a = false := ⟨150, 100, by decide, by decide⟩

/-- Die Gebühr für eine Gemeindeeinrichtung wächst mit dem Erfordernis (Monotonie der Obergrenze). -/
theorem gebuehr_grenze_monoton (e a b : Nat) (h : a ≤ b) (h1 : gebuehrInFagGrenze e a = true) :
    gebuehrInFagGrenze e b = true := by
  have h2 : e ≤ 2 * a := of_decide_eq_true h1
  simp only [gebuehrInFagGrenze, decide_eq_true_eq]
  omega

/-! ## Die Ermächtigung der Gemeinde zum Beschluss einer Abgabe -/

/-- Die Ermächtigungen, auf die sich ein Gemeindebeschluss über eine Abgabe stützt. -/
structure Ermaechtigung where
  /-- Ein Bundesgesetz ermächtigt (§ 7 Abs 5 F-VG, etwa § 17 FAG 2024). -/
  bund : Bool
  /-- Ein Landesgesetz bestimmt die wesentlichen Merkmale (§ 8 Abs 5 Satz 2 F-VG). -/
  landMerkmale : Bool
  /-- Dasselbe Landesgesetz bestimmt das zulässige Höchstausmaß (§ 8 Abs 5 Satz 2 F-VG). -/
  landHoechstausmass : Bool
  deriving DecidableEq, Repr

/-- Die Ermächtigung genügt: Bundesgesetz (§ 7 Abs 5) oder Landesgesetz mit wesentlichen Merkmalen und
    Höchstausmaß (§ 8 Abs 5). -/
def Ermaechtigung.reicht (e : Ermaechtigung) : Bool := e.bund || (e.landMerkmale && e.landHoechstausmass)

/-- Die Ermächtigung für eine Gruppe des § 16: Die Bundesermächtigung gibt § 17 FAG (`fagErmaechtigt`), die des
    Landes ist Parameter. -/
def Ermaechtigung.fuerFag (z : Fag16) (landMerkmale landHoechstausmass : Bool) : Ermaechtigung :=
  { bund := z.fagErmaechtigt, landMerkmale := landMerkmale, landHoechstausmass := landHoechstausmass }

/-- Die Gemeinde kann die Abgabe durch Beschluss erheben (F-VG § 5 mit § 7 Abs 5 und § 8 Abs 5: ohne Gesetz geht es nur
    auf Grund einer solchen Ermächtigung): Beschluss der Gemeindevertretung und genügende Ermächtigung. -/
def gemeindeKannErheben (e : Ermaechtigung) (beschluss : Bool) : Bool := beschluss && e.reicht

/-- Ohne Beschluss und ohne Ermächtigung geht nichts, und die Ermächtigung ist entweder eine des Bundes oder eine des
    Landes, nicht beide verlangt. -/
theorem gemeindeabgabe_braucht_ermaechtigung (e : Ermaechtigung) (b : Bool) (h : gemeindeKannErheben e b = true) :
    b = true ∧ (e.bund = true ∨ (e.landMerkmale = true ∧ e.landHoechstausmass = true)) := by
  cases b <;> cases hb : e.bund <;> cases hm : e.landMerkmale <;> cases hh : e.landHoechstausmass <;>
    simp_all [gemeindeKannErheben, Ermaechtigung.reicht]

/-- Die Ermächtigung ist alternativ: Eine Bundesermächtigung allein genügt (ohne Landesgesetz), und ein Landesgesetz mit
    Merkmalen und Höchstausmaß allein genügt (ohne Bundesermächtigung). Beide Hälften sind Beispiele für `reicht`. -/
theorem ermaechtigung_alternativ :
    ({ bund := true, landMerkmale := false, landHoechstausmass := false } : Ermaechtigung).reicht = true ∧
    ({ bund := false, landMerkmale := true, landHoechstausmass := true } : Ermaechtigung).reicht = true ∧
    ({ bund := false, landMerkmale := false, landHoechstausmass := false } : Ermaechtigung).reicht = false := by
  decide

/-- Ein Landesgesetz ohne Höchstausmaß genügt nicht (§ 8 Abs 5 Satz 2: „insbesondere auch ihr zulässiges Höchstausmaß“;
    V 5/2026). -/
theorem landesgesetz_ohne_hoechstausmass_genuegt_nicht :
    ({ bund := false, landMerkmale := true, landHoechstausmass := false } : Ermaechtigung).reicht = false := by
  decide

/-- Interessentenbeiträge haben keine Ermächtigung nach § 17 FAG; die Gemeinde braucht ein Landesgesetz mit wesentlichen
    Merkmalen und Höchstausmaß (VfGH V 77/05, zum FAG 2001; Anwendung auf das FAG 2024). -/
theorem interessentenbeitrag_braucht_landesgesetz (m h : Bool)
    (hr : (Ermaechtigung.fuerFag .interessentenbeitrag m h).reicht = true) : m = true ∧ h = true := by
  cases m <;> cases h <;> simp_all [Ermaechtigung.fuerFag, Ermaechtigung.reicht, Fag16.fagErmaechtigt, Fag16.grenze]

/-- Benützungsgebühren der Gemeinde für Einrichtungen, die für Zwecke der öffentlichen Verwaltung betrieben werden (ohne Weg-
    und Brückenmauten), haben die Bundesermächtigung des § 17 Abs 3 Z 4 FAG: Auch ohne Landesgesetz genügt sie (V 77/05: „eine
    bundesgesetzliche Ermächtigung, wie sie für (bestimmte) Benützungsgebühren erteilt ist“). Die Einschränkung auf diese
    Einrichtungen ist im Modell nicht geprüft (siehe „Nicht modelliert“). -/
theorem benuetzungsgebuehr_hat_bundesermaechtigung :
    (Ermaechtigung.fuerFag .benuetzung false false).reicht = true := by
  decide

/-- Der Beschluss allein genügt nicht, die Ermächtigung allein auch nicht. -/
theorem beschluss_und_ermaechtigung :
    gemeindeKannErheben (Ermaechtigung.fuerFag .tiere false false) true = true ∧
    gemeindeKannErheben (Ermaechtigung.fuerFag .tiere false false) false = false ∧
    gemeindeKannErheben (Ermaechtigung.fuerFag .gebrauch false false) true = false := by
  decide

/-! ## Die Kette der Rechtsquellen im Stufenbau -/

/-- Die Glieder, die an einer Gemeindeabgabe beteiligt sein können. -/
inductive Glied where
  /-- F-VG 1948, Bundesverfassungsgesetz. -/
  | fvg
  /-- FAG 2024, einfaches Bundesgesetz. -/
  | fag
  /-- Landesabgabengesetz. -/
  | landesgesetz
  /-- Beschluss oder Verordnung der Gemeinde (Annahme: wie eine Verordnung einer Landesbehörde geführt; deshalb steht im
      Modell nur das Landesgesetz über ihr, das FAG nicht, obwohl sie auf § 17 FAG allein beruhen kann). -/
  | gemeindebeschluss
  deriving DecidableEq, Repr

/-- Die Stufe jedes Glieds im Stufenbau. -/
def Glied.stufe : Glied → Stufe
  | .fvg => .bundesverfassung
  | .fag => .bundesgesetz
  | .landesgesetz => .landesgesetz
  | .gemeindebeschluss => .verordnungLand

/-- Das F-VG steht über FAG, Landesgesetz und Gemeindebeschluss, das Landesgesetz über dem Gemeindebeschluss; FAG und
    Landesgesetz stehen **nebeneinander** (Art 15 Abs 1 B-VG, `Stufenbau.bundes_und_landesgesetz_unvergleichbar`):
    Die Ermächtigungen des Bundes (FAG) und des Landes sind darum Alternativen, nicht Stufen einer Kette. -/
theorem kette_ohne_vorrang :
    hoeherB Glied.fvg.stufe Glied.fag.stufe = true ∧ hoeherB Glied.fvg.stufe Glied.landesgesetz.stufe = true ∧
    hoeherB Glied.landesgesetz.stufe Glied.gemeindebeschluss.stufe = true ∧
    hoeherB Glied.fag.stufe Glied.landesgesetz.stufe = false ∧
    hoeherB Glied.landesgesetz.stufe Glied.fag.stufe = false := by
  decide

/-! ## Die Gruppen der Steuernseite -/

/-- Die zehn Gruppen der Seite „Steuern und Abgaben“ (`STEUER_GRUPPEN` in `site/build.py`). -/
inductive Gruppe where
  | einkommenErtrag
  | umsatzVerkehrVermoegen
  | verbrauchUmwelt
  | zoelle
  | gebuehrenBund
  | sozialversicherung
  | kammer
  | landesabgaben
  | gemeindeabgaben
  | abgeschafft
  deriving DecidableEq, Repr

/-- Alle Gruppen, in der Reihenfolge der Seite. -/
def Gruppe.alle : List Gruppe :=
  [.einkommenErtrag, .umsatzVerkehrVermoegen, .verbrauchUmwelt, .zoelle, .gebuehrenBund, .sozialversicherung,
    .kammer, .landesabgaben, .gemeindeabgaben, .abgeschafft]

/-- `Gruppe.alle` enthält jede Gruppe. -/
theorem alle_vollstaendig (g : Gruppe) : g ∈ Gruppe.alle := by
  cases g <;> decide

/-- Der Name der Gruppe auf der Seite, wörtlich wie in `STEUER_GRUPPEN` (`site/build.py`). -/
def Gruppe.name : Gruppe → String
  | .einkommenErtrag => "Steuern vom Einkommen und Ertrag"
  | .umsatzVerkehrVermoegen => "Steuern vom Umsatz, Verkehr und Vermögen"
  | .verbrauchUmwelt => "Verbrauchsteuern und Umweltabgaben"
  | .zoelle => "Zölle"
  | .gebuehrenBund => "Gebühren, Verwaltungsabgaben und Beiträge des Bundes"
  | .sozialversicherung => "Sozialversicherungsbeiträge und Lohnnebenkosten"
  | .kammer => "Kammerumlagen und Pflichtbeiträge"
  | .landesabgaben => "Landesabgaben"
  | .gemeindeabgaben => "Gemeindeabgaben"
  | .abgeschafft => "Abgeschaffte Abgaben"

/-- Die Arten, die eine Gruppe zulässt (Obergrenze). Die Gruppen der Steuern vom Einkommen und vom Umsatz lassen nur Steuern
    zu, die Verbrauchsteuern und Umweltabgaben auch Beiträge (Altlastensanierungsbeitrag), die Zölle nur Zölle, die Gebühren
    des Bundes Gebühren und Beiträge, Sozialversicherung und Lohnnebenkosten Beiträge und Steuern (der Dienstgeberbeitrag zum
    Ausgleichsfonds ist Bundesabgabe, heißt aber „Beitrag“; ob Steuer oder Beitrag, ist nicht belegt). Wo die Abgrenzung
    offen ist, sind mehrere Arten zugelassen. -/
def Gruppe.arten : Gruppe → List Art
  | .einkommenErtrag => [.steuer]
  | .umsatzVerkehrVermoegen => [.steuer]
  | .verbrauchUmwelt => [.steuer, .beitrag]
  | .zoelle => [.zoll]
  | .gebuehrenBund => [.gebuehr, .beitrag]
  | .sozialversicherung => [.beitrag, .steuer]
  | .kammer => [.umlage, .beitrag]
  | .landesabgaben => [.steuer, .gebuehr, .beitrag, .umlage]
  | .gemeindeabgaben => [.steuer, .gebuehr, .beitrag, .umlage]
  | .abgeschafft => [.steuer, .gebuehr, .beitrag, .zoll, .umlage]

/-- Die Erhebungsstellen, die eine Gruppe zulässt (Obergrenze). Die Landesabgaben lassen auch den Bund als Erhebungsstelle
    zu: Die Feuerschutzsteuer ist eine ausschließliche Landes(Gemeinde)abgabe (§ 16 Abs 1 Z 5 FAG 2024), wird aber gegenüber
    dem Finanzamt Österreich erklärt (§ 6 Abs 2 Feuerschutzsteuergesetz 1952; ab 1. Jänner 2027 Anmeldung und Festsetzung dort,
    § 6 Abs 1) und ist ein Bundesgesetz. -/
def Gruppe.erhebungen : Gruppe → List Erhebung
  | .einkommenErtrag => [.bund]
  | .umsatzVerkehrVermoegen => [.bund]
  | .verbrauchUmwelt => [.bund]
  | .zoelle => [.bund]
  | .gebuehrenBund => [.bund, .sonstige]
  | .sozialversicherung => [.sozialversicherung, .bund, .land]
  | .kammer => [.kammer, .sonstige, .bund]
  | .landesabgaben => [.land, .gemeinde, .sonstige, .bund]
  | .gemeindeabgaben => [.gemeinde, .sonstige]
  | .abgeschafft => [.bund, .land, .gemeinde, .sozialversicherung, .kammer, .sonstige]

/-- Die Ertragshoheiten, die eine Gruppe zulässt (Obergrenze). Die Gruppe der Gebühren des Bundes lässt auch
    `ausserhalbFVG` und `ungeklaert` zu (Maut, ORF-Beitrag; Studienbeitrag und Vignette, deren Einordnung offen ist); die
    Gruppen der Länder und Gemeinden lassen `ungeklaert` zu (Landesumlage, Bezirksumlage). Dass Kammerumlagen und
    Sozialversicherungsbeiträge `ausserhalbFVG` stehen, ist für die Kammern eine Annahme (Analogie zu G 219/01; ein Rechtssatz
    zur Kammerumlage im Sinn des F-VG wurde nicht gefunden). -/
def Gruppe.ertraege : Gruppe → List Ertragshoheit
  | .einkommenErtrag => [.gemeinschaftlichBund, .ausschliesslichBund]
  | .umsatzVerkehrVermoegen => [.gemeinschaftlichBund, .ausschliesslichBund, .zuschlagBund]
  | .verbrauchUmwelt => [.gemeinschaftlichBund, .ausschliesslichBund]
  | .zoelle => [.ausschliesslichBund]
  | .gebuehrenBund => [.ausschliesslichBund, .ausserhalbFVG, .ungeklaert]
  | .sozialversicherung => [.ausserhalbFVG, .ausschliesslichBund, .ausschliesslichLand]
  | .kammer => [.ausserhalbFVG]
  | .landesabgaben => [.ausschliesslichLand, .ausschliesslichGemeinde, .zuschlagBund, .ungeklaert]
  | .gemeindeabgaben => [.ausschliesslichGemeinde, .ausschliesslichLand, .ungeklaert]
  | .abgeschafft => [.ausschliesslichBund, .gemeinschaftlichBund, .zuschlagBund, .ausschliesslichLand,
      .ausschliesslichGemeinde, .ausserhalbFVG, .ungeklaert]

/-- Der Typ passt in die Gruppe: Art, Erhebung und Ertragshoheit liegen in den Obergrenzen der Gruppe. Das ist die
    Abbildung von der Gruppe auf die Typen, gegen die die Zeilen der Seite geprüft werden. -/
def Gruppe.erlaubt (g : Gruppe) (t : Typ) : Bool :=
  g.arten.contains t.art && g.erhebungen.contains t.erhebung && g.ertraege.contains t.ertrag

/-- Zölle gibt es nur in der Gruppe der Zölle (und bei den abgeschafften Abgaben). -/
theorem zoll_nur_in_zoelle (g : Gruppe) (e : Erhebung) (h : Ertragshoheit) (hg : g.erlaubt ⟨.zoll, e, h⟩ = true) :
    g = .zoelle ∨ g = .abgeschafft := by
  revert hg
  cases g <;> cases e <;> cases h <;> decide

/-- Was keine Abgabe im Sinn des F-VG ist (`ausserhalbFVG`), steht in keiner der Gruppen der Steuern und Zölle. -/
theorem keine_abgabe_nicht_in_steuergruppen (a : Art) (e : Erhebung) (g : Gruppe)
    (hg : g = .einkommenErtrag ∨ g = .umsatzVerkehrVermoegen ∨ g = .verbrauchUmwelt ∨ g = .zoelle) :
    g.erlaubt ⟨a, e, .ausserhalbFVG⟩ = false := by
  rcases hg with rfl | rfl | rfl | rfl <;> cases a <;> cases e <;> decide

/-- Jede Gruppe lässt mindestens einen Typ zu (Nicht-Leerheit der Abbildung). -/
theorem jede_gruppe_nicht_leer (g : Gruppe) : ∃ t : Typ, g.erlaubt t = true := by
  cases g
  · exact ⟨⟨.steuer, .bund, .gemeinschaftlichBund⟩, by decide⟩
  · exact ⟨⟨.steuer, .bund, .zuschlagBund⟩, by decide⟩
  · exact ⟨⟨.steuer, .bund, .ausschliesslichBund⟩, by decide⟩
  · exact ⟨⟨.zoll, .bund, .ausschliesslichBund⟩, by decide⟩
  · exact ⟨⟨.gebuehr, .bund, .ausschliesslichBund⟩, by decide⟩
  · exact ⟨⟨.beitrag, .sozialversicherung, .ausserhalbFVG⟩, by decide⟩
  · exact ⟨⟨.umlage, .kammer, .ausserhalbFVG⟩, by decide⟩
  · exact ⟨⟨.steuer, .land, .ausschliesslichLand⟩, by decide⟩
  · exact ⟨⟨.steuer, .gemeinde, .ausschliesslichGemeinde⟩, by decide⟩
  · exact ⟨⟨.steuer, .bund, .gemeinschaftlichBund⟩, by decide⟩

/-- Beispiele aus der Seite (je ein Typ, der in die Gruppe passt, und einer, der nicht passt): Einkommensteuer
    (gemeinschaftliche Bundesabgabe, § 10 FAG), Gerichtsgebühr (ausschließliche Bundesabgabe, § 9 Z 2), Dienstgeberbeitrag
    zum Ausgleichsfonds (ausschließliche Bundesabgabe, § 9 Z 1, Gruppe Sozialversicherungsbeiträge und Lohnnebenkosten),
    Pensionsversicherungsbeitrag (Sozialversicherung, außerhalb des F-VG), Kammerumlage, Landesumlage (ungeklärt),
    Hundeabgabe (Gemeinde, § 16 Abs 1 Z 12), Feuerschutzsteuer (Bund erhebt, Ertrag Land), Studienbeitrag (Einordnung offen). -/
theorem beispiele_gruppen :
    Gruppe.einkommenErtrag.erlaubt ⟨.steuer, .bund, .gemeinschaftlichBund⟩ = true ∧
    Gruppe.einkommenErtrag.erlaubt ⟨.steuer, .bund, .ausserhalbFVG⟩ = false ∧
    Gruppe.gebuehrenBund.erlaubt ⟨.gebuehr, .bund, .ausschliesslichBund⟩ = true ∧
    Gruppe.gebuehrenBund.erlaubt ⟨.zoll, .bund, .ausschliesslichBund⟩ = false ∧
    Gruppe.sozialversicherung.erlaubt ⟨.beitrag, .sozialversicherung, .ausserhalbFVG⟩ = true ∧
    Gruppe.sozialversicherung.erlaubt ⟨.steuer, .bund, .ausschliesslichBund⟩ = true ∧
    Gruppe.sozialversicherung.erlaubt ⟨.zoll, .bund, .ausschliesslichBund⟩ = false ∧
    Gruppe.kammer.erlaubt ⟨.umlage, .kammer, .ausserhalbFVG⟩ = true ∧
    Gruppe.kammer.erlaubt ⟨.umlage, .kammer, .gemeinschaftlichBund⟩ = false ∧
    Gruppe.landesabgaben.erlaubt ⟨.umlage, .land, .ungeklaert⟩ = true ∧
    Gruppe.gemeindeabgaben.erlaubt ⟨.steuer, .gemeinde, Fag16.tiere.ertrag⟩ = true ∧
    Gruppe.gemeindeabgaben.erlaubt ⟨.steuer, .bund, .ausschliesslichGemeinde⟩ = false ∧
    Gruppe.landesabgaben.erlaubt ⟨.steuer, .bund, .ausschliesslichLand⟩ = true ∧
    Gruppe.gebuehrenBund.erlaubt ⟨.beitrag, .sonstige, .ungeklaert⟩ = true := by
  decide

/-- Die Namen der zehn Gruppen sind verschieden. -/
theorem gruppennamen_verschieden :
    (Gruppe.alle.map Gruppe.name).eraseDups.length = 10 := by
  decide

/-! ## BAO: Abgaben, Beiträge und Nebenansprüche -/

/-- Die Nebenansprüche nach § 3 Abs 2 BAO, nach den Buchstaben: a) Abgabenerhöhungen, b) Verspätungszuschlag und die
    Zinsen, c) Verfahrenskosten, Strafen und Verwaltungskostenbeiträge, d) Nebengebühren (Säumniszuschläge, Stundungsund Aussetzungszinsen, Vollstreckungskosten). -/
inductive Nebenanspruch where
  | abgabenerhoehung
  | verspaetungszuschlagUndZinsen
  | verfahrenskosten
  | nebengebuehren
  deriving DecidableEq, Repr

/-- Ein Anspruch: eine Hauptabgabe eines bestimmten Typs oder ein Nebenanspruch. -/
inductive Anspruch where
  | hauptabgabe (t : Typ)
  | nebenanspruch (n : Nebenanspruch)
  deriving DecidableEq, Repr

/-- § 10 Abs 2 FAG 2024: Der Teilung unterliegt der Reinertrag der gemeinschaftlichen Bundesabgaben des Abs 1;
    Nebenansprüche unterliegen nicht der Teilung (Satz 2). Zuschlagsabgaben (§ 15) werden nicht nach § 10 geteilt: Die
    Erträge der Zuschläge überweist der Bund (§ 15 Abs 3). -/
def Anspruch.unterliegtTeilung : Anspruch → Bool
  | .hauptabgabe t => t.ertrag == .gemeinschaftlichBund
  | .nebenanspruch _ => false

/-- Nebenansprüche werden nie geteilt, gleichgültig, zu welcher Abgabe sie gehören. -/
theorem nebenanspruch_nicht_geteilt (n : Nebenanspruch) : (Anspruch.nebenanspruch n).unterliegtTeilung = false := rfl

/-- § 1 BAO in den Grundzügen: Die BAO gilt für öffentliche Abgaben (Ertrag bei einer Gebietskörperschaft) mit Ausnahme der
    Verwaltungsabgaben (Abs 1) und für Beiträge an Körperschaften des öffentlichen Rechts, die Abgabenbehörden des Bundes
    erheben (Abs 2: Annahme: Beiträge und Umlagen ohne Unterschied, die Zahlung geht nicht an eine Gebietskörperschaft). -/
def unterliegtBAO (t : Typ) (verwaltungsabgabe vonBundesbehoerde : Bool) : Bool :=
  (t.ertrag.empfaenger == .gebietskoerperschaft && !verwaltungsabgabe) ||
    (vonBundesbehoerde && t.ertrag.empfaenger == .andererRechtstraeger)

/-- Der Anwendungsbereich der BAO ist weiter als der Abgabenbegriff des F-VG: Eine Kammerumlage, die eine
    Bundesabgabenbehörde erhebt (Umlage 1 der Wirtschaftskammern), ist im Modell (Ertrag bei der Kammer, Analogie zu G 219/01,
    kein Rechtssatz zur Kammerumlage) keine Abgabe im Sinn des F-VG und unterliegt doch der BAO; eine Landesverwaltungsabgabe
    ist eine Abgabe im Sinn des F-VG und unterliegt der BAO nicht (Verwaltungsabgaben, § 1 Abs 1 BAO). -/
theorem bao_weiter_als_fvg :
    (⟨.umlage, .kammer, .ausserhalbFVG⟩ : Typ).einordnung = .keineAbgabe ∧
    unterliegtBAO ⟨.umlage, .kammer, .ausserhalbFVG⟩ false true = true ∧
    unterliegtBAO ⟨.umlage, .kammer, .ausserhalbFVG⟩ false false = false ∧
    (⟨.gebuehr, .land, .ausschliesslichLand⟩ : Typ).einordnung = .abgabe ∧
    unterliegtBAO ⟨.gebuehr, .land, .ausschliesslichLand⟩ true false = false ∧
    unterliegtBAO ⟨.steuer, .bund, .gemeinschaftlichBund⟩ false false = true := by
  decide

/-- Der Teilung nach § 10 Abs 2 FAG unterliegen nur die gemeinschaftlichen Bundesabgaben (nicht die ausschließlichen
    Bundesabgaben, nicht die Zuschlagsabgaben, nicht die Nebenansprüche). -/
theorem teilung_nur_gemeinschaftliche :
    (Anspruch.hauptabgabe ⟨.steuer, .bund, .gemeinschaftlichBund⟩).unterliegtTeilung = true ∧
    (Anspruch.hauptabgabe ⟨.steuer, .bund, .zuschlagBund⟩).unterliegtTeilung = false ∧
    (Anspruch.hauptabgabe ⟨.gebuehr, .bund, .ausschliesslichBund⟩).unterliegtTeilung = false ∧
    (Anspruch.nebenanspruch .nebengebuehren).unterliegtTeilung = false := by
  decide

/-! ## Beispiele (alle Ausgänge) -/

/-- Eine Hundeabgabe (Z 12) ist eine ausschließliche Gemeindeabgabe mit Ermächtigung ohne Obergrenze; die Gebrauchsabgabe
    (Z 14) ist es ohne Bundesermächtigung; die Landesumlage ist keine der Gruppen des § 16, sondern `ungeklaert`;
    die Fremdenverkehrsabgabe (Z 6) ist keine Gemeindeabgabe nach Abs 2. -/
example :
    Fag16.tiere.ertrag = .ausschliesslichGemeinde ∧ Fag16.tiere.grenze = .ohneGrenze ∧
    Fag16.gebrauch.grenze = .nichtErmaechtigt ∧ Fag16.fremdenverkehr.ertrag = .ausschliesslichLand ∧
    Fag16.benuetzung.grenze = .kosten ∧ Fag16.lustbarkeit.grenze = .prozent 25 ∧
    Fag16.kurzparken.fagErmaechtigt = true ∧ Fag16.leerstand.fagErmaechtigt = false := by
  decide

/-- Zuschlag: Bei 1 000 Euro Stammabgabe je Gerät sind 150 % Zuschlag 1 500 Euro (zulässig), 151 % unzulässig; zu einer
    anderen Bundesabgabe ist auch ein Zuschlag von 10 % unzulässig. -/
example :
    zuschlagCent 100000 150 = 150000 ∧ zuschlagZulaessig 150 = true ∧ zuschlagZulaessig 151 = false ∧
    (landeszuschlag .bundesautomatenVlt 150).zulaessig = true ∧ (landeszuschlag .bundesautomatenVlt 151).zulaessig = false ∧
    (landeszuschlag .andere 10).zulaessig = false := by
  decide

/-- Steuererfindungsrecht (Beispiele: Infrastruktur-Bereitstellungsbeitrag nicht gleichartig; Fremdenverkehrsbeitrag
    gleichartig zu Einkommensteuer, ohne Ermächtigung unzulässig; mit Ermächtigung zulässig; Verletzung der
    Wirtschaftseinheit nie zulässig). -/
example :
    ({ gleichartig := false, zuschlag := false, bundesErmaechtigung := false,
       verletztWirtschaftseinheit := false } : Landesabgabe).zulaessig = true ∧
    ({ gleichartig := true, zuschlag := false, bundesErmaechtigung := false,
       verletztWirtschaftseinheit := false } : Landesabgabe).zulaessig = false ∧
    ({ gleichartig := true, zuschlag := false, bundesErmaechtigung := true,
       verletztWirtschaftseinheit := false } : Landesabgabe).zulaessig = true ∧
    ({ gleichartig := false, zuschlag := false, bundesErmaechtigung := true,
       verletztWirtschaftseinheit := true } : Landesabgabe).zulaessig = false := by
  decide

/-- Gebühr: Aufwand 100 000 Euro (Cent 10 000 000), Jahresertrag 150 000 Euro: in der Zahlengrenze des FAG, nach dem
    Äquivalenzprinzip nicht; 250 000 Euro liegen auch über der Grenze des FAG. -/
example :
    gebuehrInFagGrenze 15000000 (jahreserfordernis 6000000 4000000) = true ∧
    aequivalent 15000000 (jahreserfordernis 6000000 4000000) = false ∧
    gebuehrInFagGrenze 25000000 (jahreserfordernis 6000000 4000000) = false ∧
    aequivalent 9000000 (jahreserfordernis 6000000 4000000) = true := by
  decide

/-- Grundsteuer und Lustbarkeitsabgabe: Hebesatz 500 % zulässig, 501 % nicht; Film 10 %, sonst 25 %. -/
example :
    hebesatzZulaessig 500 = true ∧ hebesatzZulaessig 501 = false ∧ lustbarkeitGrenze true = 10 ∧
    lustbarkeitGrenze false = 25 := by
  decide

end AustrianLawLean.Grundlagen.Abgabenarten
