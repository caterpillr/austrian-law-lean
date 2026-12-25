import AustrianLawLean.GmbHG.Aufloesung84
import AustrianLawLean.GmbHG.Minderheitsrechte45
import AustrianLawLean.GmbHG.Nachschuesse72
import AustrianLawLean.GmbHG.Pflichten21
import AustrianLawLean.GmbHG.Haftung25
import AustrianLawLean.GmbHG.Geschaeftsfuehrer15
import AustrianLawLean.GmbHG.Kapitalerhaltung82
import AustrianLawLean.GmbHG.Stammeinlagen61
import AustrianLawLean.UGB.LiquidationGesellschaft
import AustrianLawLean.UGB.UnbeschraenkbarkeitBefugnisse
import AustrianLawLean.UGB.AnmeldungErloeschensEinsichtsrecht

/-!
# Liquidation der GmbH (§§ 89 bis 95 GmbHG)

Das Modul erfasst die Liquidation der aufgelösten GmbH: dass ihr die Liquidation folgt, wer Liquidator ist, die Ernennung und Abberufung durch das Gericht und die Gesellschafter, die Anmeldung und das Verbot des § 24 (§ 89); die anzuwendenden Vorschriften des UGB, die Bindung an Beschlüsse der Gesellschafter, die Einforderung weiterer Einzahlungen und die Veräußerung des Vermögens als Ganzes (§ 90); Rechnungslegung mit der sinngemäßen Anwendung des § 211 AktG, Gläubigeraufruf, Zurückbehaltung, Sperrfrist von drei Monaten, Verteilung und Erlag (§ 91); die sinngemäße Geltung der Vorschriften über Geschäftsführer und die Fortgeltung des Gesetzes (§ 92); Löschung, Aufbewahrung der Bücher, Einsicht und Nachtragsliquidation (§ 93); die Liquidation nach behördlicher oder gerichtlicher Auflösung und die Einstellung der Organe (§ 94); das Unterbleiben der Liquidation bei Übernahme durch eine Gebietskörperschaft (§ 95). Die Auflösungsgründe und § 86 kommen aus `GmbHG.Aufloesung84`, die Minderheit aus `GmbHG.Minderheitsrechte45`, die Mehrheit aus `GmbHG.Generalversammlung34`, die Verweise des § 92 aus `GmbHG.Geschaeftsfuehrer15`, `GmbHG.Pflichten21` und `GmbHG.Haftung25`, die Abgleiche mit der offenen Gesellschaft aus `UGB.LiquidationGesellschaft`, `UGB.UnbeschraenkbarkeitBefugnisse` und `UGB.AnmeldungErloeschensEinsichtsrecht`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 89 (`NOR40078416`), § 90 (`NOR40070218`), § 91 (`NOR12023089`), § 92 (`NOR12023090`), § 93 (`NOR40013464`), § 94 (`NOR12023092`), § 95 (`NOR12023093`); Verweisziel AktG (Gesetzesnummer `10002070`): § 211 (`NOR40167757`).

Zitate:
* **§ 89 GmbHG:**
  * § 89 Abs 1: „Der Auflösung der Gesellschaft hat, wenn das Gesetz nichts anderes bestimmt, die Liquidation zu folgen.“
  * § 89 Abs 2 Satz 1: „Als Liquidatoren treten die Geschaftsführer ein, wenn nicht durch den Gesellschaftsvertrag oder einen Beschluß der Gesellschafter eine oder mehrere andere Personen dazu bestellt werden.“
  * § 89 Abs 2 Satz 2: „Doch kann das Handelsgericht auch außer dem Falle des § 88 Abs. 3 auf Antrag des Aufsichtsrates oder auf Antrag von Gesellschaftern, deren Stammeinlagen den zehnten Teil des Stammkapitals oder den Nennbetrag von 700 000 Euro oder eine im Gesellschaftsvertrag festgelegte geringere Höhe erreichen, aus wichtigen Gründen neben diesen oder an deren Stelle andere Liquidatoren ernennen.“
  * § 89 Abs 3: „Gerichtlich ernannte Liquidatoren können aus wichtigen Gründen durch das Gericht, Liquidatoren, die nicht von dem Gerichte ernannt sind, durch Beschluß der Gesellschafter und unter den Voraussetzungen des Absatzes 2 auch durch das Gericht jederzeit abberufen werden.“
  * § 89 Abs 4 Satz 1: „Die ersten Liquidatoren sowie ihre Vertretungsbefugnis, jeder Wechsel der Liquidatoren und jede Änderung ihrer Vertretungsbefugnis sind durch die Liquidatoren zur Eintragung in das Firmenbuch anzumelden.“
  * § 89 Abs 4 Satz 2: „Der Anmeldung sind die Urkunden über die Bestellung oder Abberufung sowie über die Vertretungsbefugnis in Urschrift oder öffentlich beglaubigter Abschrift für das Gericht des Sitzes der Gesellschaft beizufügen.“
  * § 89 Abs 4 Satz 3: „Die Eintragung der gerichtlichen Ernennung oder Abberufung von Liquidatoren in das Firmenbuch erfolgt von Amts wegen.“
  * § 89 Abs 5: „Das in § 24 für die Geschäftsführer ausgesprochene Verbot findet auf die Liquidatoren keine Anwendung.“
* **§ 90 GmbHG:**
  * § 90 Abs 1: „Bei der Liquidation kommen die Vorschriften der §§ 149, 150 Abs. 1 und 153 UGB zur Anwendung.“
  * § 90 Abs 2: „Die Liquidatoren haben, selbst wenn sie von dem Gerichte ernannt sind, bei der Geschäftsführung den von den Gesellschaftern gefaßten Beschlüssen Folge zu leisten.“
  * § 90 Abs 3 Satz 1: „Die Ausschreibung weiterer Einzahlungen auf nicht voll eingezahlte Stammeinlagen ist nach Auflösung der Gesellschaft nur insoweit zulässig, als es zur Befriedigung der Gläubiger erforderlich erscheint.“
  * § 90 Abs 3 Satz 2: „Die Einzahlungen sind stets nach Verhältnis der bis zur Auflösung geleisteten Einzahlungen zu fordern.“
  * § 90 Abs 4: „Die Verwertung des Gesellschaftsvermögens durch Veräußerung des Vermögens als Ganzes kann nur auf Grund eines mit einer Mehrheit von drei Vierteilen der abgegebenen Stimmen gefaßten Beschlusses der Gesellschafter erfolgen.“
* **§ 91 GmbHG:**
  * § 91 Abs 1 Satz 1: „Die Liquidatoren haben für den Beginn der Liquidation eine Bilanz (Eröffnungsbilanz) und weiterhin für den Schluß jedes Geschäftsjahres einen Jahresabschluß und einen Lagebericht aufzustellen.“
  * § 91 Abs 1 Satz 2: „§ 211 Abs. 1 letzter Halbsatz und Abs. 2 bis 5 des Aktiengesetzes 1965 sind sinngemäß anzuwenden.“
  * § 91 Abs 1 Satz 3: „Die Liquidatoren haben ferner die Auflösung der Gesellschaft in den Bekanntmachungsblättern zu veröffentlichen und dabei die Gläubiger der Gesellschaft aufzufordern, sich bei ihnen zu melden.“
  * § 91 Abs 1 Satz 4: „Bekannte Gläubiger sind hiezu unmittelbar aufzufordern.“
  * § 91 Abs 2 Satz 1: „Die bei Auflösung der Gesellschaft vorhandenen und die während der Liquidation eingehenden Gelder sind zur Befriedigung der Gläubiger zu verwenden.“
  * § 91 Abs 2 Satz 2: „Nicht erhobene Schuldbeträge sowie die Beträge für noch nicht fällige oder streitige Forderungen sind zurückzubehalten.“
  * § 91 Abs 2 Satz 3: „Gleiches gilt von schwebenden Verbindlichkeiten.“
  * § 91 Abs 3 Satz 1: „Das nach Berichtigung und Sicherstellung der Schulden verbleibende Vermögen dürfen die Liquidatoren nicht vor Ablauf von drei Monaten seit dem Tage der Veröffentlichung der durch Absatz 1 vorgeschriebenen Aufforderung an die Gläubiger unter die Gesellschafter verteilen.“
  * § 91 Abs 3 Satz 2: „Die Verteilung hat in Ermangelung besonderer Bestimmungen des Gesellschaftsvertrages nach dem Verhältnisse der eingezahlten Stammeinlagen zu erfolgen.“
  * § 91 Abs 4: „Die von Gläubigern oder Gesellschaftern nicht behobenen Beträge sind vor Beendigung der Liquidation zu Gericht zu erlegen.“
* **§ 92 GmbHG:**
  * § 92 Abs 1: „Insoweit die vorstehenden Paragraphen nicht abweichende Anordnungen enthalten, haben alle in diesem Gesetze hinsichtlich der Geschäftsführer getroffenen Bestimmungen sinngemäß auch in Bezug auf die Liquidatoren Anwendung zu finden.“
  * § 92 Abs 2: „Auch hinsichtlich der Rechtsverhältnisse der Gesellschafter untereinander und gegenüber der Gesellschaft, sowie der Gesellschaft zu dritten Personen, dann der Rechte und Pflichten und der Verantwortlichkeit des Aufsichtsrates kommen die hierüber in diesem Gesetze getroffenen Anordnungen ungeachtet der Auflösung der Gesellschaft bis zur Beendigung der Liquidation zur Anwendung, soweit sich aus den Bestimmungen dieses Abschnittes und dem Zwecke der Liquidation nicht etwas anderes ergibt.“
* **§ 93 GmbHG:**
  * § 93 Abs 1: „Nach Beendigung der Liquidation haben die Liquidatoren unter Nachweisung der durch Beschluß der Gesellschafter erwirkten Entlastung bei dem Handelsgerichte um die Löschung der Liquidationsfirma anzusuchen.“
  * § 93 Abs 3 Satz 1: „Die Bücher und Schriften der aufgelösten Gesellschaft sind einem der Gesellschafter oder einem Dritten auf die Dauer von sieben Jahren nach dem Schluß des Kalenderjahres, in dem die Liquidation beendet wurde, zur Aufbewahrung zu übergeben.“
  * § 93 Abs 3 Satz 2: „Die Person des Verwahrers wird in Ermangelung einer Bestimmung des Gesellschaftsvertrages oder eines Beschlusses der Gesellschafter durch das Handelsgericht bestimmt.“
  * § 93 Abs 4 Satz 1: „Die Gesellschafter und deren Rechtsnachfolger behalten das Recht auf Einsicht und Benützung der Bücher und Schriften.“
  * § 93 Abs 4 Satz 2: „Gläubiger der Gesellschaft können von dem Gerichte zur Einsicht ermächtigt werden.“
  * § 93 Abs 5: „Stellt sich nachträglich noch weiteres, der Verteilung unterliegendes Vermögen heraus, so hat das Handelsgericht der Hauptniederlassung auf Antrag eines Beteiligten die bisherigen Liquidatoren wieder zu berufen oder andere Liquidatoren zu ernennen.“
* **§ 94 GmbHG:**
  * § 94 Abs 1: „Die Bestimmungen über die Liquidation gelangen auch dann zur Anwendung, wenn die Auflösung durch Verfügung der Verwaltungsbehörde oder Beschluß des Handelsgerichtes erfolgt.“
  * § 94 Abs 2 Satz 1: „Wurde jedoch in der Verfügung der Verwaltungsbehörde angeordnet, daß die Gesellschaftsorgane sofort ihre Tätigkeit einzustellen haben, so sind die Liquidatoren ausschließlich von dem Handelsgerichte zu ernennen.“
  * § 94 Abs 2 Satz 2: „Zugleich hat das Gericht, und zwar selbst dann, wenn die Bestellung eines Aufsichtsrates im Gesellschaftsvertrage nicht vorgesehen ist, einen Aufsichtsrat zu ernennen, dem die durch das Gesetz dem Aufsichtsrate und der Beschlußfassung der Gesellschafter zugewiesenen Aufgaben zufallen.“
  * § 94 Abs 3: „Die Einstellung der Tätigkeit der gesellschaftlichen Organe mit der im zweiten Absatze bezeichneten Wirkung kann von der zur Auflösung zuständigen Verwaltungsbehörde auch gegenüber einer aus anderen Gründen aufgelösten Gesellschaft verfügt werden, wenn einer der in § 86 angeführten Fälle eintritt.“
* **§ 95 GmbHG:**
  * § 95 Abs 1: „Die Liquidation unterbleibt, wenn der Bund, ein Land oder eine Gemeinde alle Geschäftsanteile einer Gesellschaft mit beschränkter Haftung zwecks Auflösung der Gesellschaft erworben hat oder das Vermögen einer aufgelösten Gesellschaft als Ganzes einschließlich der Schulden durch Vertrag übernimmt und erklärt, in sämtliche Verpflichtungen der Gesellschaft einzutreten, auf die Durchführung der Liquidation zu verzichten und im Fall der Übernahme durch Vertrag auch die Befriedigung der Gesellschafter zu bewirken.“
  * § 95 Abs 2: „Der Anmeldung der Auflösung ist eine mit allen gesetzmäßigen Erfordernissen ihrer Gültigkeit versehene Erklärung über die im Sinne des ersten Absatzes übernommenen Verpflichtungen, der Anmeldung der vertragsmäßigen Übernahme überdies der Vertrag und der ihn genehmigende Beschluß der Gesellschafter anzuschließen.“
  * § 95 Abs 3 Satz 1: „Zugleich mit der Eintragung ist die Firma zu löschen.“
  * § 95 Abs 3 Satz 2: „Der Übergang des Vermögens der Gesellschaft und er Schulden ist als im Zeitpunkt der Eintragung bewirkt anzusehen.“
* **Verweisziel des § 91 Abs 1 Satz 2 (AktG, Gesetzesnummer `10002070`, `NOR40167757`):**
  * § 211 Abs 1 AktG: „Die Abwickler haben für den Beginn der Abwicklung eine Bilanz (Eröffnungsbilanz) und weiterhin für den Schluß jedes Jahres einen Jahresabschluß und einen Lagebericht sowie gegebenenfalls einen Corporate Governance-Bericht aufzustellen; das bisherige Geschäftsjahr der Gesellschaft kann beibehalten werden.“
  * § 211 Abs 2 Satz 1 AktG: „Die Hauptversammlung beschließt über die Eröffnungsbilanz, den Jahresabschluß und über die Entlastung der Abwickler und des Aufsichtsrats.“
  * § 211 Abs 2 Satz 2 AktG: „Für den Jahresabschluß und den Lagebericht gelten sinngemäß die §§ 96 Abs. 1 und 104 Abs. 1 bis 3 dieses Bundesgesetzes sowie die §§ 222, 236 bis 243b, 277 bis 279 und 281 UGB.“
  * § 211 Abs 3 Satz 1 AktG: „Die §§ 201 bis 211 über die Wertansätze in der Jahresbilanz sowie die §§ 224 bis 230 über die Gliederung und die §§ 269 bis 276 über die Prüfung des Jahresabschlusses des UGB gelten nicht.“
  * § 211 Abs 3 Satz 2 AktG: „Das Gericht hat jedoch auf Antrag von Aktionären, deren Anteile zusammen fünf vom Hundert des Grundkapitals oder den anteiligen Betrag von 350 000 Euro erreichen, aus wichtigem Grund eine Prüfung des Jahresabschlusses anzuordnen; in diesem Fall gelten die §§ 269 bis 276 UGB sinngemäß.“
  * § 211 Abs 4 AktG: „Die Vorschriften des Unternehmensgesetzbuches über die Bücher sind anzuwenden.“
  * § 211 Abs 5 AktG: „Die Vorschriften für den Jahresabschluß gelten sinngemäß für die Eröffnungsbilanz.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 89 (23 Treffer), § 90 (14 Treffer), § 91 (10 Treffer), § 92 (4 Treffer), § 93 (31 Treffer), § 94 (0 Treffer), § 95 (1 Treffer). Zu § 89, § 90 und § 93 sind nur die ersten zehn Treffer gelesen, die übrigen nicht. 0 Treffer zu § 94 heißt nur, dass unter der Norm „GmbHG §94“ nichts verzeichnet ist. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 89 und § 93, OGH **RS0060028** (`ECLI:AT:OGH0002:1985:RS0060028`, 2Ob611/84; 8Ob43/25v; 2025-04-25): »Das Liquidatorenamt endet mit der Löschung der Firma.« Einordnung: `liquidatorImAmt93`.
* § 89, OLG Wien **RW0001042** (Gericht zweiter Instanz; `ECLI:AT:OLG0009:2023:RW0001042`, 6R244/23f; 2023-10-24): »Für die Eintragung der Fortsetzung einer durch Insolvenzeröffnung aufgelösten Kapitalgesellschaft ist bei Aufhebung nach Bestätigung eines Sanierungsplans ein Nachweis, dass kein Insolvenzgrund mehr vorliegt oder die Gesellschaft über hinreichendes Vermögen verfügt, nicht erforderlich. Ob die widerlegbare Vermutung nach § 40 Abs 1 zweiter Fall FBG zum Tragen käme, kann dahinstehen.« Einordnung: Fortsetzung; nicht modelliert.
* § 89, OGH **RS0049011** (`ECLI:AT:OGH0002:1981:RS0049011`, 1Ob715/81; 9ObA92/02y; 6Ob1/18t; 6Ob71/19p; 1Ob242/22b; 2023-01-27): »Ist einer von zwei kollektivvertretungsbefugten Liquidatoren durch Interessenkollision nicht mehr befugt, rechtswirksame Erklärungen für die Gesellschaft abzugeben, führt dies nicht zur aktiven Alleinvertretungsbefugnis des verbliebenen Liquidators. Die gesetzliche Vertretung der Gesellschaft kann in einem solchen Fall durch eine Ermächtigung des verhinderten Liquidators nach § 150 Abs 2 HGB, durch Abberufung und oder Bestellung von Liquidatoren durch das Handelsgericht, durch die Bestellung eines Kollisionskurators nach §§ 269, 271 ABGB oder eines Prozeßkurators nach § 8 ZPO gewährleistet werden. Solange für die gesetzliche Vertretung der Gesellschaft nicht gesorgt ist, tritt durch die Zustellung der Klage an den verbliebenen Liquidator eine Unterbrechung des Verfahrens ein.« Einordnung: Über den Wortlaut hinaus (§ 90 Abs 1 verweist nicht auf § 150 Abs 2 UGB); `vertretung90` mit `Sicht84.rechtsprechung`, siehe Spannungen. Der erste Satz stimmt mit `UGB.LiquidationGesellschaft.verbliebenerAlleinvertretungsbefugt` überein (`vertretung90_kollision`); Kuratoren und die Unterbrechung sind nicht modelliert.
* § 89, OGH **RS0059934** (`ECLI:AT:OGH0002:1933:RS0059934`, 1Ob1172/32; 5Ob161/69; 1Ob2014/96z; 6Ob131/98b; 8Ob277/00v; 6Ob152/02z; 8Ob197/02g; 6Ob87/04v; 6Ob187/04z; 6Ob11/05v; 6Ob216/05s; 6Ob261/09i; 6Ob62/21t; 2021-04-15): »Noch nach Auflösung durch Konkurs kann eine GmbH fortgesetzt werden.« Einordnung: Fortsetzung; nicht modelliert.
* § 89, OGH **RS0060068** (`ECLI:AT:OGH0002:1976:RS0060068`, 6Ob8/76; 6Ob28/20s; 6Ob201/20g; 2021-02-18): »Ist infolge der Uneinigkeit der Liquidatoren eine ordnungsgemäße Beendigung der Abwicklung ohne Nachteil des antragstellenden Gesellschafters nicht gewährleistet, liegt ein wichtiger Grund zur Abberufung der bisherigen Liquidatoren und ihrer Ersetzung durch einen neuen Abwickler vor.« Einordnung: Wertung des wichtigen Grundes über `UGB.LiquidationGesellschaft.wichtigerGrundAbberufung`; `abberufung89_uneinigkeit`.
* § 89, OGH **RS0059984** (`ECLI:AT:OGH0002:1961:RS0059984`, 5Ob64/61; 6Ob19/84; 2Ob611/84; 2Ob610/86; 3Ob40/98y; 6Ob330/98t; 1Ob120/00d; 6Ob19/01i; 9Ob97/04m; 2Ob166/08p; 1Ob254/09y; 6Ob118/20a; 2020-09-15): »Sowohl für den italienischen wie für den deutschen und auch für den österreichischen Rechtsbereich gilt der Grundsatz, dass trotz der Löschung der GmbH im Handelsregister die Gesellschaft solange fortbesteht, als noch ein Gesellschaftsvermögen vorhanden ist. Die Eintragung der Löschung der Gesellschaftsfirma hat nur deklarative Bedeutung.« Einordnung: `fortbestand93`.
* § 89, OGH **RS0132953** (`ECLI:AT:OGH0002:2019:RS0132953`, 6Ob160/19a; 2019-09-24): »Nach § 89 Abs 2 GmbHG kann das Gericht aus wichtigen Gründen neben oder anstelle der geborenen Liquidatoren (ehemalige Geschäftsführer) andere Liquidatoren ernennen. Gegen diese Entscheidung kann zwar Rekurs erhoben werden; die Abberufung der Liquidatoren wirkt allerdings sofort, ohne dass der Ausspruch einer vorläufigen Verbindlichkeit und Vollstreckbarkeit iSd § 44 AußStrG erforderlich wäre.« Einordnung: Der erste Satz entspricht `ernennung89`; die sofortige Wirkung (Verfahrensrecht) ist nicht modelliert.
* § 89, OGH **RS0132583** (`ECLI:AT:OGH0002:2019:RS0132583`, 6Ob26/19w; 2019-02-27): »Im Liquidationsstadium sind wichtige Gründe im Sinn des § 89 GmbHG nicht der Prüfungsmaßstab nach § 15a GmbHG, andernfalls die Beschränkung der Antragslegitimation nach § 89 GmbHG unterlaufen würde.« Einordnung: Über den Wortlaut hinaus; `ernennung89` mit `Sicht84.rechtsprechung`, siehe Spannungen.
* § 89, § 90 und § 91, OGH **RS0103902** (`ECLI:AT:OGH0002:1996:RS0103902`, 1Ob509/96; 2Ob184/97s; 4Ob207/07f; 2007-12-11): »Die gesetzlichen Anordnungen über die Liquidation dienen dem Zweck, die Gesellschaftsgläubiger zu schützen; deshalb ist zunächst dafür zu sorgen, dass das Vermögen der aufgelösten Gesellschaft zur Befriedigung deren Gläubiger herangezogen wird. Es darf somit nichts an die Gesellschafter verteilt werden, was eigentlich deren Gläubigern zusteht.« Einordnung: Bestätigt `verteilung91` (Berichtigung und Sicherstellung als notwendige Bedingung).
* § 89, OGH **RS0035064** (`ECLI:AT:OGH0002:1987:RS0035064`, 2Ob610/86; 3Ob204/01y; 2003-01-29): »Steht der GmbH eine Forderung (hier: Judikatsschuld) zu, ist sie daher im Besitz von Vermögenswerten, ist sie trotz Löschung im Handelsregister noch immer parteifähig.« Einordnung: `fortbestand93`.
* § 90, OGH **RS0049388** (`ECLI:AT:OGH0002:1990:RS0049388`, 8Ob605/90; 6Ob164/02i; 3Ob32/06m; 6Ob15/05g; 5Ob168/08d; 7Ob55/14k (7Ob56/14g); 6Ob92/25k; 2025-07-03): »Es ist ein allgemeiner Grundsatz des Gesellschaftsrechtes und sonstigen Körperschaftsrechtes, dass rechtlich selbständige Organisationen, die nach Auflösung ins Liquidationsstadium treten, damit noch nicht ihre rechtliche Selbständigkeit verlieren, sondern bis zu ihrer Vollbeendigung beibehalten.« Einordnung: `fortbestand93` (vor der Löschung `ja`).
* § 90 und § 91, OGH **RS0060095** (`ECLI:AT:OGH0002:1990:RS0060095`, 7Ob539/90; 6Ob185/11s; 2011-09-14): »Im Liquidationsstadium trifft die Pflicht zur Buchführung und Rechnungslegung die Liquidatoren. Die Liquidatoren treten in keine direkte Rechtsbeziehung zu den Gesellschaftern. Sie haben daher nur der Gesellschaft Rechnung zu legen, der einzelne Gesellschafter hat gegen sie keinen Anspruch auf Rechnungslegung. Er kann lediglich einen allfälligen ohne Rechnungslegung gefassten Beschluss der Generalversammlung anfechten.« Einordnung: Der erste Satz entspricht `aufstellung91`; der Anspruch des einzelnen Gesellschafters ist nicht modelliert.
* § 90, OGH **RS0006934** (`ECLI:AT:OGH0002:1985:RS0006934`, 6Ob19/84; 3Ob95/10g; 3Ob94/10k; 2010-08-04): »Der die Interessen der Gesellschaft vertretende Liquidator ist zur Rechtsmittelerhebung gegen den abweisenden Beschluss über den Antrag auf Anordnung der fortgesetzten Liquidation und Wiedereintragung der Firma einer GmbH befugt.« Einordnung: Verfahrensrecht der Nachtragsliquidation; nicht modelliert.
* § 90, OGH **RS0122887** (`ECLI:AT:OGH0002:2007:RS0122887`, 4Ob207/07f; 2007-12-11): »Eine nach dem Mietvertrag unzulässige Weitergabe des Bestandobjekts durch den Liquidator einer insolventen GmbH, die gegen dessen Abwicklungsverpflichtung nach § 90 GmbHG iVm § 149 HGB (UGB) verstößt, kann der Räumungsklage des Vermieters gegen den Nutzer nicht entgegengehalten werden, wenn der Nutzer die Pflichtverletzung des Liquidators kannte und die damit verbundene Schädigung des Vermieters in Kauf nahm.« Einordnung: Bestandrecht; nicht modelliert.
* § 90, OGH **RS0060081** (`ECLI:AT:OGH0002:1990:RS0060081`, 7Ob539/90; 4Ob207/07f; 2007-12-11): »Aufgabe der Liquidatoren ist es, die laufenden Geschäfte zu beenden, die Forderungen der Gesellschaft einzuziehen, das Sachvermögen der Gesellschaft zu verwerten, die Gesellschaftsgläubiger zu befriedigen oder sicherzustellen und das Restvermögen unter die Gesellschafter zu verteilen.« Einordnung: Bestätigt `befugt90` über § 149 UGB.
* § 90, OGH **RS0119048** (`ECLI:AT:OGH0002:2004:RS0119048`, 5Ob89/03d; 2004-02-24): »Wenn der geborene Liquidator mit notariell beglaubigter Vollmacht einen Dritten zu allen Liquidatoragenden bevollmächtigt und diesen damit beauftragt, diesen sozusagen in die Rechtsposition des Liquidators hebt, bestehen dagegen keine Bedenken, weil es sich nicht um eine Prokuraerteilung handelt, was wegen des größeren Umfangs einer Prokura gegenüber der Liquidatorposition unzulässig wäre.« Einordnung: Vollmacht; nicht modelliert.
* § 90, OGH **RS0119054** (`ECLI:AT:OGH0002:2004:RS0119054`, 5Ob89/03d; 2004-02-24): »Obwohl die Veräußerung des Unternehmens ein typisches Liquidationsgeschäft darstellt, ist zufolge der Bestimmung des § 90 Abs 4 GmbHG die Verwertung des Gesellschaftsvermögens durch Veräußerung des Vermögens als Ganzes von der Vertretungsmacht des Liquidators nicht gedeckt, weil die Genehmigung durch die Gesellschafter mit ¾-Mehrheit der abgegebenen Stimmen die Voraussetzung für die Zulässigkeit und Wirksamkeit der Unternehmensveräußerung durch die Liquidatoren ist.« Einordnung: Bestätigt `veraeusserung90` (notwendige Bedingung, ohne Beschluss `ausgeschlossen`).
* § 90, OGH **RS0036367** (`ECLI:AT:OGH0002:1981:RS0036367`, 1Ob715/81; 9ObA258/99b; 1999-11-17): »Bringt der Liquidator einer GmbH gegen die in Liquidation befindliche Gesellschaft eine Klage ein, entsteht zwangsläufig eine Kollision seiner eigenen Interessen mit denen der Gesellschaft; eine Zustellung der Klage an die beklagte Gesellschaft zu seinen Handen kann daher wirksam nicht erfolgen.« Einordnung: Zustellrecht; nicht modelliert.
* § 90, OGH **RS0060305** (`ECLI:AT:OGH0002:1926:RS0060305`, 1Ob211/26; 2Ob184/97s; 1997-10-09): »Haftung der Liquidatoren einer GmbH gegenüber den Gesellschaftsgläubigern.« Einordnung: Kein Inhalt außer dem Thema; nicht modelliert.
* § 91, OLG Innsbruck **RI0100219** (Gericht zweiter Instanz; `ECLI:AT:OLG0819:2024:RI0100219`, 3R29/24z (3R30/24x); 2024-03-26): »Solange eine in Liquidation befindliche nach § 189 Abs 1 Z 2 lit a UGB rechnungslegungspflichtige sogenannte "verdeckte“ Kapitalgesellschaft keine Liquidationsschlussbilanz beim Firmenbuchgericht eingebracht hat, können gegen diese und die Liquidatoren noch Zwangsstrafen verhängt werden.« Einordnung: Betrifft die verdeckte Kapitalgesellschaft (UGB); nicht modelliert.
* § 91, OGH **RS0060059** (`ECLI:AT:OGH0002:1979:RS0060059`, 5Ob764/78; 1Ob2085/96s; 6Ob143/16x; 6Ob55/18h; 2019-01-24): »Der Grundsatz der Gleichbehandlung der Gesellschafter ist zwar im Gesetz nicht ausdrücklich ausgesprochen, verlangt aber, dasss in gleicher Rechtsposition befindliche Gesellschafter gleich behandelt werden, dh Anspruch auf gleiche Rechte und Pflichten haben, doch ist darin keineswegs das Gebot einer schematischen Gleichbehandlung aller Gesellschafter, sondern das Verbot ihrer willkürlichen Ungleichbehandlung zu sehen, die bei einer redlichen und vernünftigen Beurteilung nicht gerechtfertigt erscheint.« Einordnung: Gleichbehandlung; nicht modelliert.
* § 91, OGH **RS0116955** (`ECLI:AT:OGH0002:2002:RS0116955`, 6Ob152/02z; 6Ob303/03g; 2004-01-29): »Die besonderen Vorschriften des § 91 Abs 1 GmbHG über die Rechnungslegung der in Abwicklung befindlichen Gesellschaft mit beschränkter Haftung lassen die Rechnungslegungspflicht für die der Auflösung vorangegangene Zeit unberührt. Daher ist eine Rechnungslegung für vor der Auflösung voll abgelaufene Geschäftsjahre erforderlich, wenn für diese noch kein Abschluss vorhanden sein sollte. Insoweit gelten die allgemeinen Grundsätze. Zuständig für die Aufstellung eines nicht vorhandenen Jahresabschlusses für ein vor der Auflösung voll abgelaufenes Geschäftsjahr sind während der Liquidation die Liquidatoren (hier: Aufstellung eines Jahresabschlusses für ein vor der Konkurseröffnung voll abgelaufenes Geschäftsjahr nach Aufhebung des Konkurses gemäß §157 KO).« Einordnung: Die Pflicht für frühere Jahre folgt aus den allgemeinen Regeln (§ 22 über § 92 Abs 1); nicht eigens modelliert.
* § 91, OGH **RS0114311** (`ECLI:AT:OGH0002:2000:RS0114311`, 6Ob119/00v; 2000-10-23): »Der Veröffentlichungspflicht im Sinn des § 91 Abs 1 dritter Satz GmbHG wird durch die Einschaltung des Gläubigeraufrufes (nur) in der Wiener Zeitung Genüge getan, wenn keine anderen Veröffentlichungsblätter im Gesellschaftsvertrag vorgesehen sind.« Einordnung: `veroeffentlicht91`.
* § 91, OGH **RS0060100** (`ECLI:AT:OGH0002:1990:RS0060100`, 7Ob539/90; 1990-02-22): »Der ehemalige Geschäftsführer einer wegen Vermögenslosigkeit gelöschten GmbH, der das Vermögen der Gesellschaft de facto liquidierte und der Gesellschaft darüber nicht Rechnung legte, ist dem ehemaligen Gesellschafter zur Rechnungslegung verpflichtet.« Einordnung: Faktische Liquidation; nicht modelliert.
* § 91, OGH **RS0060399** (`ECLI:AT:OGH0002:1976:RS0060399`, 13Os146/76; 9Os1/76; 1976-12-22): »Bei der Berechnung des vom Geschäftsführer einer GmbH veruntreuten Geldbetrages ist der Wert seines Stammanteiles nicht zu berücksichtigen (so schon SSt 15/37).« Einordnung: Strafrecht; nicht modelliert.
* § 91, OGH **RS0060114** (`ECLI:AT:OGH0002:1976:RS0060114`, 1Ob641/76; 1976-06-16): »Hat nach dem Gesellschaftsvertrag bei Aufkündigung durch einen Gesellschafter, falls nicht etwas anderes zwischen den Gesellschaftern vereinbart wird, die Auflösung und Liquidation der Gesellschaft zu erfolgen, hat der kündigende Gesellschafter grundsätzlich Anspruch darauf, von dem nach § 91 Abs 2 GmbHG verbleibendem Vermögen der Gesellschaft einen Anteil zu erhalten, der dem Verhältnis seines Geschäftsanteiles zu den eingezahlten Stammeinlagen entspricht; eine Verkürzung dieses Rechtes kann nur mit seiner Zustimmung beschlossen werden.« Einordnung: Der Anteil entspricht `anteil91`; die Zustimmung zur Verkürzung ist nicht modelliert.
* § 91, OGH **RS0060106** (`ECLI:AT:OGH0002:1955:RS0060106`, 1Ob984/54; 1955-01-12): »Aus § 91 Abs 1 GmbHG kann ein Recht der Gläubiger auf Sicherstellung der noch nicht fällig gewordenen Forderungen nicht abgeleitet werden. Die Bestimmung des § 91 GmbHG ist lediglich eine Anweisung an die Liquidatoren, wie und unter welchen Bedingungen sie bei Vorhandensein noch nicht fälliger oder streitiger Forderungen bzw Schulden die Verteilung der Vermögensmasse durchführen dürfen und verpflichtet bloß die Liquidatoren, die Vermögensmasse erst nach Berichtigung der Schulden oder nach Sicherstellung dieser bzw der strittigen und noch nicht fälligen Forderungen zu verteilen.« Einordnung: Bestätigt `zurueckbehaltung91` und `verteilung91` als Pflichten der Liquidatoren ohne Anspruch der Gläubiger.
* § 92, OGH **RS0118770** (`ECLI:AT:OGH0002:2004:RS0118770`, 6Ob26/04y; 6Ob225/04p; 6Ob164/12d; 6Ob114/13b; 6Ob39/14z (6Ob40/14x); 6Ob243/15a; 6Ob160/16x; 6Ob115/16d; 2016-11-29): »Die Auswahl des zu bestellenden Notgeschäftsführers oder Notliquidators obliegt dem Gericht. Der Antragsteller kann eine bestimmte Person zwar vorschlagen, er hat jedoch kein subjektives Recht auf deren Bestellung. Sein Vorschlag ist vielmehr (nur) eine Anregung, der das Gericht nicht nachkommen muss. Der Antragsteller hat daher kein subjektives Recht, selbst zum Notliquidator bestellt zu werden. An seiner Antrags-(und damit auch Rekurs-)Legitimation in Bezug auf die Beseitigung des Vertretungsnotstandes bestehen aber keine Zweifel.« Einordnung: Bestätigt die Anwendung des § 15a über § 92 Abs 1 (`notliquidator92`); die Auswahl ist nicht modelliert.
* § 92, OGH **RS0119046** (`ECLI:AT:OGH0002:2004:RS0119046`, 5Ob89/03d; 2004-02-24): »Die Bestellung eines Notliquidators nach § 15a GmbHG wird mit der Zustimmung des Notliquidators rechtswirksam.« Einordnung: `bestellungNotliquidator92` über `Geschaeftsfuehrer15.bestellungsbeschlussWirksam15a`.
* § 92, OGH **RS0119047** (`ECLI:AT:OGH0002:2004:RS0119047`, 5Ob89/03d; 2004-02-24): »Einer Überprüfung der Notwendigkeit und der Voraussetzungen der Bestellung eines Notliquidators durch das Prozessgericht bedarf es bei Rechtswirksamkeit und Rechtskraft dieser Bestellung nicht. Das Prozessgericht ist an den rechtskräftigen Bestellungsbeschluss des Firmenbuchgerichtes gebunden.« Einordnung: Bindung des Prozessgerichts; nicht modelliert.
* § 92, OLG Wien **RW0000029** (Gericht zweiter Instanz; `ECLI:AT:OLG0009:1995:RW0000029`, 6R95/95; 1995-09-21): »Zu den Voraussetzungen der Zulässigkeit der Änderung der Firma einer GmbH während der Liquidation.« Einordnung: Kein Inhalt außer dem Thema; nicht modelliert.
* § 93, OGH **RS0060098** (`ECLI:AT:OGH0002:1990:RS0060098`, 6Ob17/90; 6Ob18/91; 6Ob27/95; 6Ob7/96; 6Ob215/97d; 6Ob323/98p; 6Ob210/99x; 6Ob245/99v; 6Ob69/03w; 6Ob112/03v; 6Ob73/05m; 6Ob72/05i; 3Ob138/06z; 6Ob11/08y; 6Ob178/09h; 6Ob175/10v; 6Ob96/13f; 6Ob198/12d; 6Ob128/16s; 6Ob167/19f; 6Ob166/19h; 6Ob11/20s; 6Ob191/20m; 6Ob65/24p; 6Ob163/25a; 2026-10-20): »Dem GmbH-Gesellschafter steht ein nicht näher zu begründender umfassender Informationsanspruch gegen die Gesellschaft zu. Ein ausgeschiedener Gesellschafter hat sein Informationsinteresse schon bei außergerichtlicher Geltendmachung konkret darzulegen. Informationsansprüche sind als selbständiges Individualrecht nicht nur vom Gesellschafter mit aufrechter Mitgliedschaft, sondern auch vom ausgeschiedenen Gesellschafter im Verfahren außer Streitsachen zu verfolgen.« Einordnung: Allgemeiner Informationsanspruch; nicht modelliert.
* § 93, OGH **RS0060134** (`ECLI:AT:OGH0002:1991:RS0060134`, 6Ob12/91; 6Ob19/01i; 6Ob4/08v; 2Ob166/08p; 6Ob265/11f; 6Ob61/14k; 6Ob142/17a; 6Ob118/20a; 6Ob92/25k; 2025-07-03): »Als Vermögen können sowohl Ansprüche gegen frühere Gesellschafter, Geschäftsführer oder Liquidatoren als auch gegen andere Dritte angesehen werden. Dazu gehören aber nach Auffassung des erkennenden Senates auch Gewährleistungsansprüche der Gesellschaft als Bestellerin (Geldanspruch auf Preisminderung für Sachmängel, Ersatz der Verbesserungskosten und andere) und Geldansprüche auf Schadenersatz. Ebenso können noch offene Haftrücklässe und Bankgarantien Vermögen sein.« Einordnung: Inhalt der Wertung `vermoegen` in `nachtragsliquidation93`.
* § 93, OGH **RS0060128** (`ECLI:AT:OGH0002:1991:RS0060128`, 6Ob12/91; 6Ob330/98t; 6Ob131/00h; 6Ob19/01i; 6Ob262/02a; 2Ob166/08p; 5Ob168/08d; 6Ob88/10z; 6Ob246/12p; 6Ob61/14k; 6Ob28/16k; 6Ob142/17a; 6Ob118/20a; 6Ob92/25k; 2025-07-03): »Erfordernis der Nachtragsliquidation ist die Bescheinigung eines als verwertbar anzusehenden Vermögens. Vermögen ist, was bei kaufmännisch - wirtschaftlicher Betrachtungsweise verwertbar, was zur Gläubigerbefriedigung oder gegebenenfalls zur Ausschüttung an die Gesellschafter geeignet ist, somit verteilungsfähige Aktiva.« Einordnung: Inhalt der Wertung `vermoegen` in `nachtragsliquidation93`.
* § 93, OGH **RS0050186** (`ECLI:AT:OGH0002:1990:RS0050186`, 7Ob539/90; 4Ob11/91; 6Ob12/91; 3Ob2417/96d; 6Ob120/97h; 6Ob201/97w; 9ObA412/97x; 9ObA17/98k; 8ObA2344/96f; 6Ob330/98t; 8Ob190/98v; 4Ob308/99v; 8Ob348/99f; 1Ob120/00d; 6Ob208/00g; 7Ob23/01k; 1Ob22/01v; 6Ob19/01i; 1Ob126/01p; 6Ob183/01g; 9ObA212/01v; 3Ob314/01z; 9ObA95/02i; 6Ob262/02a; 4Ob57/03s; 8ObA47/04a; 7Ob116/05t; 6Ob13/06i; 3Ob32/06m; 8ObA46/06g; 6Ob182/06t; 1Ob166/06b; 4Ob213/06m; 3Ob113/07z; 8ObA72/07g; 9Ob29/07s; 6Ob105/08x; 2Ob166/08p; 5Ob168/08d; 1Ob254/09y; 3Ob14/11x; 13Os45/12k; 6Ob246/12p; 7Ob55/14k (7Ob56/14g); 6Ob178/14s; 6Ob136/15s; 3Ob111/19y; 9ObA137/19s; 3Ob47/20p; 6Ob118/20a; 6Ob191/21p; 1Ob242/22b; 6Ob244/22h; 6Ob41/24h; 6Ob92/25k; 2025-07-03): »Nach herrschender Ansicht wirkt die Löschung nur deklarativ; die Gesellschaft besteht solange fort, als noch Aktivvermögen vorhanden ist. Fehlt es an einem Aktivvermögen, endet die Rechtspersönlichkeit der GmbH mit der amtswegigen Löschung.« Einordnung: `fortbestand93`.
* § 93, OGH **RS0110979** (`ECLI:AT:OGH0002:1998:RS0110979`, 8ObA2344/96f; 9Ob378/97x; 7Ob126/98z; 1Ob70/99x; 1Ob22/01v; 9ObA95/02i; 8Ob197/02g; 6Ob287/02b; 1Ob153/02k; 7Ob172/03z; 7Ob242/03v; 4Ob281/04h; 8ObA47/04a; 7Ob167/05t; 8ObA46/06g; 8ObA72/07g; 9Ob53/09y; 3Ob184/11x; 9ObA39/11t; 8Ob34/13b; 7Ob55/14k (7Ob56/14g); 2Ob176/14t; 9ObA137/19s; 6Ob97/20p; 9Ob74/21d; 8ObA19/23m; 6Ob123/23s; 9ObA133/22g; 9Ob12/25t; 6Ob92/25k; 2025-07-03): »Wird die beklagte Kapitalgesellschaft während eines anhängigen Prozesses gelöscht, ist das Verfahren auf Begehren des Klägers fortzusetzen. Strebt der Kläger hingegen nicht die Fortsetzung des Verfahrens gegen die gelöschte Gesellschaft an, ist die Klage zurückzuweisen und das bisherige Verfahren für nichtig zu erklären.« Einordnung: Prozessrecht; nicht modelliert.
* § 93, OGH **RS0118727** (`ECLI:AT:OGH0002:2004:RS0118727`, 6Ob314/03z; 6Ob141/19g; 6Ob229/24f; 2025-01-17): »Grundsätzlich ist das Recht auf Bucheinsicht ein unbeschränktes. Allfällige Hindernisse tatsächlicher oder rechtlicher Natur, die sich aus Schutzgesetzen zugunsten anderer Personen ableiten ließen, sind vom Antragsgegner konkret zu behaupten und zu bescheinigen. Der bloße Hinweis auf rein hypothetische Umstände reicht jedenfalls nicht, dem Gläubiger das ihm zustehende Einsichtsrecht zu verwehren.« Einordnung: Umfang und Beweislast; nicht modelliert (`einsicht93` gibt das Recht ohne Einschränkung).
* § 93, OGH **RS0118726** (`ECLI:AT:OGH0002:2004:RS0118726`, 6Ob314/03z; 6Ob50/04b; 6Ob182/06t; 6Ob229/24f; 2025-01-17): »Das Recht auf Einsicht in die Bücher und Schriften einer aufgelösten Gesellschaft mbH besteht nach Beendigung der Liquidation und Löschung im Firmenbuch nicht gegenüber dem letzten Liquidator, sondern gegenüber dem nach § 93 Abs 3 GmbHG bestellten Verwahrer der Bücher.« Einordnung: Über den Wortlaut hinaus; `einsichtGegen93`, siehe Spannungen. Der Satz zum außerstreitigen Verfahren ist nicht modelliert.
* § 93, OLG Wien **RW0001068** (Gericht zweiter Instanz; `ECLI:AT:OLG0009:2024:RW0001068`, 6R329/23f; 2024-03-12): »Die Löschung einer GmbH im Firmenbuch setzt die Erklärungen sämtlicher Liquidatoren voraus, dass die Liquidation ordnungsgemäß im Sinne der §§ 90 ff GmbHG zum Abschluss gebracht wurde. Die Erklärung, ihnen sei nach Beendigung der Liquidation die Entlastung erteilt worden, genügt nicht.« Einordnung: Über den Wortlaut hinaus; `ansuchen93` mit `Sicht93.olgWien`, siehe Spannungen.
* § 93, OGH **RS0134246** (`ECLI:AT:OGH0002:2023:RS0134246`, 1Ob242/22b; 2023-01-27): »§ 5 AußStrG bietet keine Grundlage dafür, dass das Verfahrensgericht für eine im Firmenbuch gelöschte Gesellschaft, die aufgrund bestehenden Aktivvermögens rechts- und parteifähig ist und zu deren Gunsten – aufgrund eines Prätendentenstreits – eine Hinterlegung nach § 1425 ABGB erfolgen soll, selbst einen Verfahrenskurator bestellt.« Einordnung: Bestätigt `fortbestand93`; der Kurator ist nicht modelliert.
* § 95, OGH **RS0049491** (`ECLI:AT:OGH0002:1986:RS0049491`, 6Ob1/86; 1Ob567/93; 1993-06-22): »Die Regelungen über die Übertragung des Vermögens einer Aktiengesellschaft bzw GmbH auf eine Gebietskörperschaft, den Übergang bestimmter Unternehmen und Betriebe auf Auffanggesellschaften im Sinne des § 1 Abs 3 des 1.VerstaatlichungsG, die Übertragung des Vermögens einer Versicherungsgesellschaft auf einen Versicherungsverein auf Gegenseitigkeit und den umgekehrten Vorgang sowie die verschmelzende und errichtende Umwandlung einer Kapitalgesellschaft nach dem Umwandlungsgesetz sind keine geeigneten Grundlagen für eine analoge Anwendung der Verschmelzungsvorschriften auf Sacheinlagen im Sinne des § 1 Abs 2 StruktVG.« Einordnung: Betrifft das StruktVG, nicht die Voraussetzungen des § 95; nicht modelliert.

## Spannungen

### Antrag auf Ernennung anderer Liquidatoren: Beschränkung der Antragsteller (Folgerung)
**Art:** Ergänzung

**Wortlaut:** § 89 Abs 2 Satz 2 GmbHG: „Doch kann das Handelsgericht auch außer dem Falle des § 88 Abs. 3 auf Antrag des Aufsichtsrates oder auf Antrag von Gesellschaftern, deren Stammeinlagen den zehnten Teil des Stammkapitals oder den Nennbetrag von 700 000 Euro oder eine im Gesellschaftsvertrag festgelegte geringere Höhe erreichen, aus wichtigen Gründen neben diesen oder an deren Stelle andere Liquidatoren ernennen.“ (`NOR40078416`)

**Rechtsprechung:** OGH RS0132583, 6Ob26/19w, 2019-02-27: »Im Liquidationsstadium sind wichtige Gründe im Sinn des § 89 GmbHG nicht der Prüfungsmaßstab nach § 15a GmbHG, andernfalls die Beschränkung der Antragslegitimation nach § 89 GmbHG unterlaufen würde.«

**Modell:** `ernennung89` rechnet beide Sichten: Ein Antrag anderer Personen oder einer Minderheit unter der Schwelle ist nach dem Wortlaut ‚nicht geregelt‘ (der Satz nennt die Antragsteller, ohne andere auszuschließen), in der Sicht der Rechtsprechung `ausgeschlossen` (`ernennung89_sichten`). Das ist eine Folgerung: Der Rechtssatz sagt, die wichtigen Gründe des § 89 seien nicht der Maßstab des § 15a, und setzt dabei eine ‚Beschränkung der Antragslegitimation nach § 89‘ voraus; dass andere Antragsteller ausgeschlossen sind, sagt er nicht ausdrücklich.

### Ermächtigung eines Liquidators nach § 150 Abs 2 UGB
**Art:** Ergänzung

**Wortlaut:** § 90 Abs 1 GmbHG: „Bei der Liquidation kommen die Vorschriften der §§ 149, 150 Abs. 1 und 153 UGB zur Anwendung.“ (`NOR40070218`)

**Rechtsprechung:** OGH RS0049011, 1Ob715/81, 2023-01-27: »Die gesetzliche Vertretung der Gesellschaft kann in einem solchen Fall durch eine Ermächtigung des verhinderten Liquidators nach § 150 Abs 2 HGB, durch Abberufung und oder Bestellung von Liquidatoren durch das Handelsgericht, durch die Bestellung eines Kollisionskurators nach §§ 269, 271 ABGB oder eines Prozeßkurators nach § 8 ZPO gewährleistet werden.«

**Modell:** `vertretung90` rechnet ohne Ermächtigung wie § 150 Abs 1 UGB (`UGB.LiquidationGesellschaft.handelnWirksam`). Mit Ermächtigung ist das Handeln eines Teils der Liquidatoren nach dem Wortlaut `offen` (§ 150 Abs 2 ist nicht genannt), nach der Rechtsprechung wirksam (`vertretung90_ermaechtigung`).

### Löschung: Erklärung über den ordnungsgemäßen Abschluss zusätzlich zur Entlastung (Lesart)
**Art:** Gerichte

**Wortlaut:** § 93 Abs 1 GmbHG: „Nach Beendigung der Liquidation haben die Liquidatoren unter Nachweisung der durch Beschluß der Gesellschafter erwirkten Entlastung bei dem Handelsgerichte um die Löschung der Liquidationsfirma anzusuchen.“ (`NOR40013464`)

**Rechtsprechung:** OLG Wien RW0001068 (Gericht zweiter Instanz), 6R329/23f, 2024-03-12: »Die Löschung einer GmbH im Firmenbuch setzt die Erklärungen sämtlicher Liquidatoren voraus, dass die Liquidation ordnungsgemäß im Sinne der §§ 90 ff GmbHG zum Abschluss gebracht wurde. Die Erklärung, ihnen sei nach Beendigung der Liquidation die Entlastung erteilt worden, genügt nicht.«

**Modell:** `ansuchen93` rechnet beide Sichten (`Sicht93`): nach dem Wortlaut ist das Ansuchen mit dem Nachweis der Entlastung belegt, nach dem OLG Wien braucht es zusätzlich die Erklärung aller Liquidatoren (`ansuchen93_sichten`).

### Einsicht gegenüber dem Verwahrer, nicht gegenüber dem letzten Liquidator
**Art:** Ergänzung

**Wortlaut:** § 93 Abs 4 Satz 1 GmbHG: „Die Gesellschafter und deren Rechtsnachfolger behalten das Recht auf Einsicht und Benützung der Bücher und Schriften.“ (`NOR40013464`)

**Rechtsprechung:** OGH RS0118726, 6Ob314/03z, 2025-01-17: »Das Recht auf Einsicht in die Bücher und Schriften einer aufgelösten Gesellschaft mbH besteht nach Beendigung der Liquidation und Löschung im Firmenbuch nicht gegenüber dem letzten Liquidator, sondern gegenüber dem nach § 93 Abs 3 GmbHG bestellten Verwahrer der Bücher.«

**Modell:** `einsichtGegen93`: gegenüber dem Verwahrer `besteht` das Recht in beiden Sichten; gegenüber dem letzten Liquidator sagt der Text nichts (‚nicht geregelt‘), nach der Rechtsprechung `ausgeschlossen` (`einsicht93_gegenueber`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚wenn das Gesetz nichts anderes bestimmt‘ (§ 89 Abs 1):** Bei der Fusion findet nach § 96 Abs 1 keine Abwicklung statt; beim Konkurs bestimmt die Insolvenzordnung die Verwertung, die das Projekt hier nicht rechnet (`liquidationFolgt89`: `offen`). Ob nach rechtskräftiger Nichteröffnung mangels Vermögens etwas anderes gilt, sagt das GmbHG nicht.
* **Ermächtigung mehrerer Liquidatoren ohne Verweis (§ 90 Abs 1):** siehe die zweite Spannung.
* **Reichweite des § 211 AktG (§ 91 Abs 1 Satz 2):** Der Verweis nennt von Abs 1 den letzten Halbsatz; den Corporate-Governance-Bericht des ersten Teils übernimmt er nicht (`aufstellung91_und_211`). Wer ‚Aktionäre‘ und ‚Grundkapital‘ sinngemäß ist, sagt der Text nicht; das Modell nimmt Gesellschafter mit ihren Stammeinlagen und das Stammkapital.
* **Wiener Zeitung neben vertraglichen Blättern (§ 91 Abs 1 Satz 3):** Ob bei im Vertrag vorgesehenen Blättern auch die Wiener Zeitung nötig ist, sagt weder der Text noch RS0114311 (`veroeffentlicht91`: `offen`).
* **Erklärung bei Erwerb aller Anteile (§ 95 Abs 1):** ‚und erklärt‘ steht hinter der zweiten Alternative. Dass die Erklärung auch beim Erwerb aller Geschäftsanteile nötig ist, schließt das Modell aus ‚im Fall der Übernahme durch Vertrag auch‘.

## Befunde

Das Modul `Liquidation89` bildet §§ 89 bis 95 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Abgleich mit `GmbHG.Minderheitsrechte45` (`ernennung89_wie_48`):** Für alle Stammeinlagen, Stammkapitalien und Vertragsbeträge ist ein Antrag von Gesellschaftern nach § 89 Abs 2 bei feststehendem wichtigen Grund genau dann erfolgreich, wenn die Minderheit des § 48 erreicht ist.
* **Abgleich mit `UGB.LiquidationGesellschaft` (`liquidatoren89_und_146`, `abberufung89_und_147`, `anmeldung89_und_148`, `befugt90_wie_149`):** Abweichungen: Liquidatoren sind die Geschäftsführer, nicht sämtliche Gesellschafter; die Abberufung durch Beschluss braucht die Mehrheit des § 39, nicht Einstimmigkeit; anzumelden haben die Liquidatoren, nicht sämtliche Gesellschafter. Gleich: gerichtliche Ernennung und Abberufung werden von Amts wegen eingetragen, und die Geschäfte des § 149 UGB sind für alle Handlungen gleich gewertet.
* **Abgleich mit `UGB.UnbeschraenkbarkeitBefugnisse` (`weisung90_und_152`):** Bei der offenen Gesellschaft binden einstimmige Beschlüsse (§ 152 UGB); bei der GmbH binden die gefassten Beschlüsse (§ 90 Abs 2), auch solche mit bloßer Mehrheit.
* **Abgleich mit `GmbHG.Stammeinlagen61` (`ausschreibung90_und_63`):** § 63 Abs 2 lässt eine andere Bestimmung zu, § 90 Abs 3 Satz 2 verlangt ‚stets‘ das Verhältnis: eine unverhältnismäßige Einforderung ist nach § 90 `ausgeschlossen`.
* **Abgleich mit `GmbHG.Vertragsaenderung49` (`veraeusserung90_wie_50`):** Die Veräußerung als Ganzes braucht für alle Stimmenzahlen genau die Mehrheit einer Abänderung des Vertrags ohne Vertragsbestimmung.
* **Abgleich mit `GmbHG.Minderheitsrechte45` (`pruefung91_und_45`):** Die Prüfung des Jahresabschlusses (§ 211 Abs 3 Satz 2 AktG sinngemäß) verlangt 5 vom Hundert oder 350 000 Euro; 6 vom Hundert reichen dort, für die Sonderprüfung nach § 45 nicht.
* **`GmbHG.Kapitalerhaltung82` (`anteil91_beispiele`):** Der Anteil an der Verteilung (§ 91 Abs 3 Satz 2) ist gleich lautend mit dem Anteil am Bilanzgewinn (§ 82 Abs 2) und rechnet über `Kapitalerhaltung82.anspruchAufGewinnanteil82`.
* **Lesart der Schuldenberichtigung (`verteilung91_lesarten`):** Ob die Berichtigung und Sicherstellung der Schulden Bedingung der Verteilung ist oder nur ihr Objekt bestimmt, ist Lesart (`Lesart91`); sie weichen nach Ablauf der Frist bei nicht berichtigten Schulden ab. `verteilung91` rechnet in der Lesart der Bedingung (RS0103902, RS0060106).
* **Abgleich mit `GmbHG.Pflichten21`, `GmbHG.Haftung25`, `GmbHG.Geschaeftsfuehrer15` (`verweis92_umfang`, `verbot89_nie`, `haftung92_wie_25`, `notliquidator92_wie_15a`):** § 24 ist auf Liquidatoren nicht anzuwenden (`ausgeschlossen`), § 25 und § 15a gelten wie für Geschäftsführer.
* **Abgleich mit `UGB.AnmeldungErloeschensEinsichtsrecht` (`einsicht93_und_157`, `verwahrer93_wie_157`):** Gesellschafter und Rechtsnachfolger (Erben) haben das Einsichtsrecht wie bei § 157 UGB; Gläubiger haben es nach § 93 Abs 4 Satz 2 mit Ermächtigung des Gerichts, § 157 UGB nennt sie nicht. Der Verwahrer wird in beiden Fällen ohne Bestimmung der Beteiligten vom Gericht bestimmt.
* **Abgleich mit `GmbHG.Aufloesung84` (`liquidation94_wie_89`, `einstellung94_wie_86`):** Nach Auflösung durch Verwaltungsbehörde oder Handelsgericht folgt die Liquidation; die Einstellung der Organe setzt dieselben Gründe wie die Verfügung nach § 86 voraus.
* **Fristen (`verteilung91_feiertag`, `aufbewahrung93_rahmen`):** Veröffentlichung des Gläubigeraufrufs am 8. 9. 2026: die drei Monate enden am Feiertag 8. 12.; Verteilung am 8. 12. `ausgeschlossen`, am 9. 12. `offen`, am 10. 12. zulässig. Liquidation 2026 beendet: Aufbewahrung bis Samstag, 31. 12. 2033, im Rahmen bis Montag, 2. 1. 2034.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis = `besteht`, ausdrücklich ausgeschlossen (‚nur‘, ‚nicht vor‘, ‚ausschließlich‘, ‚keine Anwendung‘) = `ausgeschlossen`, ‚Norm schweigt‘ oder ‚nur‘ erfüllt = ‚nicht geregelt‘, offene Wertung oder Sicht = `offen`.
* Beträge in Cent, Tage als `KalenderTag`. Die drei Monate des § 91 Abs 3 rechnen mit `Datum.plusMonate` ab dem Tag der Veröffentlichung (Klemmregel am Monatsende); am letzten Tag läuft die Frist noch. Die Verteilung ist keine fristgebundene Handlung: ob ein Ende an einem freien Tag verschoben wird, bleibt offen zwischen keiner Verschiebung und Art 5 EuFrÜb. Ebenso die Aufbewahrung bis zum 31. 12. des siebenten Jahres nach dem Jahr der Beendigung.
* Anlagen der Anmeldung (§ 89 Abs 4 Satz 2, § 95 Abs 2) und die unmittelbare Aufforderung bekannter Gläubiger (§ 91 Abs 1 Satz 4) sind Ordnungsvorschriften ohne genannte Rechtsfolge; sie sind keine Bedingung anderer Rechtsfolgen.

## Mutationstest

Voller Lauf (`tools/mutiere.py`, `-j 2`): 193 Mutanten, 166 gültig, 154 getötet, 12 überlebt, 27 ungültig. Behandlung der Überlebenden:

* `pruefung91`, Grenzen: neue Teilsätze in `pruefung91_und_45` töten drei Mutanten, nämlich `20` gegen `21` (4,8 % reichen nicht), `<` gegen `≤` (alle Stammeinlagen reichen) und `betrag211_91` minus 1 (ein Cent unter 350 000 Euro reicht nicht).
* `aufbewahrung93`, `<` gegen `≤`: getötet durch einen neuen Teilsatz in `aufbewahrung93_rahmen` (am Tag der Beendigung `some .besteht`).
* Konstruktortausch des Verweisziels, gleichwertig, weil das andere Ziel dasselbe gibt (`besteht`):
  * `haftung92`: `.p25` gegen `.p15a`.
  * `befugt90`: `.p149` gegen `.p150abs1`.
  * `beschlussGegenstand91`: `.abs2` gegen `.abs3`.
  * `ugbVorschrift91`: `.abs3` gegen `.abs4`.
  * `pruefung91`: `.abs3` gegen `.abs4`.
* Argumenttausch in `Nachschuesse72.anwenden73`, gleichwertig, weil der Verweis `besteht` gibt und das Zielergebnis nie `ausgeschlossen` ist:
  * `beschlussGegenstand91`: das Ziel ist `besteht` oder ‚nicht geregelt‘.
  * `pruefung91`: das Ziel ist `folgeWenn`.
* `verbot89`, `imAmt` negiert: gleichwertig, weil `verweis92 .p24` `ausgeschlossen` gibt und das Ergebnis deshalb für alle Eingaben gleich ist (`verbot89_nie`, § 89 Abs 5; seit dem Review `ausgeschlossen` über `anwenden92`).

Nachlauf mit `-j 1 --def pruefung91 betrag211_91 aufbewahrung93 liquidation94`: 24 Mutanten, 18 gültig, 16 getötet, 2 überlebt, 6 ungültig. Die zwei Überlebenden sind die gleichwertigen in `pruefung91` (Verweisziel `.abs4`, Argumenttausch). Handmutanten (Kopien unter `~/scratch/gmbhg/tmp-Liquidation89/hand_*.lean`), alle getötet:

* `verweis90`: ohne § 153.
* `verweis91`: der erste Teil des Abs 1 gibt `besteht`.
* `verweis92`: § 22 ‚nicht geregelt‘.
* `liquidation94`: ohne das Handelsgericht; der neue Satz `liquidation94_beispiele` tötet ihn, der Werkzeuglauf hatte keinen gültigen Mutanten.
* `einsichtGegen93`: die Sicht der Rechtsprechung gibt ‚nicht geregelt‘.
* `aufstellung91`: ohne Lagebericht.


Nachlauf nach dem Review mit `-j 1 --def`, über `anwenden92`, `verbot89`, `haftung92`, `notliquidator92`, `bestellungNotliquidator92`, `verteilungNach91`, `verteilung91` und `anteil91`: 26 Mutanten, 19 gültig, 16 getötet, 3 überlebt, 7 ungültig. Alle drei Überlebenden sind gleichwertig:

* `verbot89`: `imAmt` negiert, und `gleicherGeschaeftszweig` mit `einwilligung` vertauscht. `anwenden92 .p24` gibt für jedes Zielergebnis `ausgeschlossen`.
* `haftung92`: `.p25` gegen `.p15a`. `verweis92` gibt für beide `besteht`.

`sperrfrist91_wie_74` und `anteil91_wie_82` (reine `rfl`-Sätze) sind gestrichen; `anteil91` rechnet jetzt über `Kapitalerhaltung82.anspruchAufGewinnanteil82`.
## Nicht modelliert

Nicht abgebildet sind die Fortsetzung der aufgelösten Gesellschaft, die Insolvenzverwertung, die Bindung an rechtskräftige Bestellungen, Kuratoren, die sofortige Wirkung der Abberufung, Rechnungslegung für frühere Geschäftsjahre (RS0116955) und der allgemeine Informationsanspruch.

* @nicht-modelliert 10001720/p93/abs2: Aufgehoben durch BGBl. I Nr. 142/2000; kein geltender Text.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 89–95 GmbHG mit § 211 AktG, OGH RS0132583, RS0049011, RS0118726, OLG Wien RW0001068 | `ernennung89_sichten`, `vertretung90_ermaechtigung`, `ansuchen93_sichten`, `einsicht93_gegenueber`, `ernennung89_wie_48`, `verteilung91_feiertag`

namespace AustrianLawLean.GmbHG.Liquidation89

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.GmbHG.Gesellschafter (Mehrheit)
open AustrianLawLean.GmbHG.Aufloesung84 (Sicht84 Grund84)

/-! ## Unterbleiben der Liquidation (§ 95) -/

/-- Wer erwirbt oder übernimmt (§ 95 Abs 1). -/
inductive Erwerber95 where
  | bund
  | land
  | gemeinde
  | anderer
  deriving DecidableEq, Repr

/-- Der Vorgang des § 95 Abs 1. -/
inductive Vorgang95 where
  /-- Erwerb aller Geschäftsanteile; die Angabe sagt, ob ‚zwecks Auflösung der Gesellschaft‘. -/
  | alleAnteile (zwecksAufloesung : Bool)
  /-- Übernahme des Vermögens als Ganzes einschließlich der Schulden durch Vertrag. -/
  | uebernahmeDurchVertrag
  /-- Ein anderer Vorgang. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 95 Abs 1:** Unterbleibt die Liquidation? `besteht`, wenn Bund, Land oder Gemeinde alle Anteile zwecks Auflösung erworben hat oder das Vermögen als Ganzes durch Vertrag übernimmt und erklärt, in sämtliche Verpflichtungen einzutreten und auf die Liquidation zu verzichten, bei der Übernahme durch Vertrag auch die Befriedigung der Gesellschafter zu bewirken. Sonst sagt § 95 nichts (‚nicht geregelt‘; § 89 Abs 1 bleibt).
    * @key 10001720/p95/abs1 -/
def unterbleibt95 (e : Erwerber95) (v : Vorgang95) (eintrittErklaert verzichtErklaert befriedigungErklaert : Bool) : Ausgang :=
  if e = .anderer then .nichtGeregelt
  else
    let vorgangPasst := match v with
      | .alleAnteile z => z
      | .uebernahmeDurchVertrag => true
      | .anderer => false
    let befriedigungPasst := match v with
      | .uebernahmeDurchVertrag => befriedigungErklaert
      | _ => true
    if vorgangPasst && eintrittErklaert && verzichtErklaert && befriedigungPasst then .besteht else .nichtGeregelt

/-- **§ 95 Abs 2:** Sind der Anmeldung die Beilagen angeschlossen? Immer die Erklärung über die übernommenen Verpflichtungen; bei der Übernahme durch Vertrag auch der Vertrag und der genehmigende Beschluss der Gesellschafter. Ordnungsvorschrift ohne genannte Rechtsfolge.
    * @key 10001720/p95/abs2 -/
def beilagenVollstaendig95 (v : Vorgang95) (erklaerung vertrag beschluss : Bool) : Bool :=
  match v with
  | .uebernahmeDurchVertrag => erklaerung && vertrag && beschluss
  | _ => erklaerung

/-- **§ 95 Abs 3 Satz 1:** Ist die Firma zu löschen? Wenn die Liquidation nach § 95 unterbleibt, zugleich mit der Eintragung der Auflösung (`besteht`); vor der Eintragung oder ohne § 95 sagt der Satz nichts.
    * @key 10001720/p95/abs3/satz1 -/
def loeschung95 (unterbleibt : Ausgang) (eingetragen : Bool) : Ausgang :=
  if unterbleibt = .besteht && eingetragen then .besteht
  else if unterbleibt = .offen && eingetragen then .offen
  else .nichtGeregelt

/-- **§ 95 Abs 3 Satz 2:** Sind Vermögen und Schulden am Tag `tag` übergegangen? Ab dem Tag der Eintragung `besteht`; vorher und ohne Eintragung ‚nicht geregelt‘. Ohne Unterbleiben nach § 95 sagt der Satz nichts.
    * @key 10001720/p95/abs3/satz2 -/
def uebergang95 (unterbleibt : Ausgang) (eintragung : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  if unterbleibt ≠ .besteht then .nichtGeregelt
  else match eintragung with
    | none => .nichtGeregelt
    | some e => if e.val.toTag ≤ tag.val.toTag then .besteht else .nichtGeregelt

/-! ## Folge der Auflösung und Liquidatoren (§ 89 Abs 1 und 2) -/

/-- **§ 89 Abs 1:** Folgt der Auflösung die Liquidation? ‚wenn das Gesetz nichts anderes bestimmt‘:
    * Fusion: § 96 Abs 1 (Abwicklung ausgeschlossen) `ausgeschlossen`.
    * Konkurseröffnung: die Insolvenzordnung bestimmt die Verwertung; hier `offen`.
    * Unterbleibt die Liquidation nach § 95 (`unterbleibt95`): `ausgeschlossen`; ist das `offen`, `offen`.
    * Sonst `besteht`.
    * @key 10001720/p89/abs1 -/
def liquidationFolgt89 (g : Grund84) (unterbleibt : Ausgang) : Ausgang :=
  match g with
  | .fusion => .ausgeschlossen
  | .konkurseroeffnung => .offen
  | _ => match unterbleibt with
    | .besteht => .ausgeschlossen
    | .offen => .offen
    | _ => .besteht

/-- Wer Liquidator ist (§ 89 Abs 2 Satz 1). -/
inductive Liquidatoren89 where
  /-- Die Geschäftsführer (‚geborene‘ Liquidatoren). -/
  | geschaeftsfuehrer
  /-- Die durch Vertrag oder Beschluss bestellten Personen. -/
  | bestelltePersonen
  deriving DecidableEq, Repr

/-- **§ 89 Abs 2 Satz 1:** Liquidatoren sind die Geschäftsführer, wenn nicht durch Vertrag oder Beschluss andere Personen bestellt werden.
    * @key 10001720/p89/abs2/satz1 -/
def liquidatoren89 (bestelltDurchVertragOderBeschluss : Bool) : Liquidatoren89 :=
  if bestelltDurchVertragOderBeschluss then .bestelltePersonen else .geschaeftsfuehrer

/-- Wer die Ernennung durch das Gericht beantragt (§ 89 Abs 2 Satz 2). -/
inductive Antrag89 where
  /-- Der Aufsichtsrat. -/
  | aufsichtsrat
  /-- Gesellschafter mit zusammen `stammeinlagen` (Cent) bei `stammkapital`; `betragImVertrag` ist die im Vertrag festgelegte geringere Höhe (`none`: keine). -/
  | gesellschafter (stammeinlagen stammkapital : Nat) (betragImVertrag : Option Nat)
  /-- Eine andere Person (etwa ein Gläubiger oder eine zu kleine Minderheit über einen anderen Weg). -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 89 Abs 2 Satz 2 (Voraussetzungen, eine Sicht):** Kann das Handelsgericht auf diesen Antrag andere Liquidatoren ernennen?
    * Aufsichtsrat: `folgeWenn` wichtiger Grund.
    * Gesellschafter: erreicht die Minderheit (`Minderheitsrechte45.minderheitErreicht48`, gleiche Schwelle) `folgeWenn` wichtiger Grund; sonst nach dem Wortlaut ‚nicht geregelt‘, in der Sicht der Rechtsprechung `ausgeschlossen` (Folgerung aus der ‚Beschränkung der Antragslegitimation‘, die OGH RS0132583 voraussetzt; ausdrücklich sagt der Rechtssatz das nicht).
    * Andere: ebenso.
    * Unmögliche Beträge (`minderheitErreicht48` gibt `none`): `none`.
    * @key 10001720/p89/abs2/satz2 -/
def ernennung89 (s : Sicht84) (a : Antrag89) (wichtigerGrund : Wertung) : Option Ausgang :=
  let fehlt : Ausgang := match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .ausgeschlossen
  match a with
  | .aufsichtsrat => some (folgeWenn wichtigerGrund)
  | .gesellschafter se sk b =>
    (Minderheitsrechte45.minderheitErreicht48 se sk b).map fun m => if m then folgeWenn wichtigerGrund else fehlt
  | .anderer => some fehlt

/-! ## Abberufung (§ 89 Abs 3) -/

/-- Wie der Liquidator bestellt ist. -/
inductive Bestellung89 where
  | gerichtlichErnannt
  | nichtGerichtlich
  deriving DecidableEq, Repr

/-- Der Weg der Abberufung. -/
inductive Abberufung89 where
  /-- Durch das Gericht auf den Antrag `antrag` mit der Wertung des wichtigen Grundes. -/
  | durchGericht (antrag : Antrag89) (wichtigerGrund : Wertung)
  /-- Durch Beschluss der Gesellschafter mit `ja`, `nein`, `enthaltungen` Stimmen; `vertraglich` ist die im Vertrag bestimmte Mehrheit. -/
  | durchBeschluss (vertraglich : Option Mehrheit) (ja nein enthaltungen : Nat)
  deriving DecidableEq

/-- **§ 89 Abs 3 (eine Sicht):** Kann der Liquidator abberufen werden?
    * Gerichtlich ernannte: durch das Gericht aus wichtigen Gründen (`folgeWenn`); durch Beschluss sagt der Absatz nichts.
    * Nicht vom Gericht ernannte: durch Beschluss ‚jederzeit‘, mit der Mehrheit des § 39 Abs 1 (`Generalversammlung34.angenommen39`); durch das Gericht ‚unter den Voraussetzungen des Absatzes 2‘ (`ernennung89`).
    * @key 10001720/p89/abs3 -/
def abberufung89 (s : Sicht84) (b : Bestellung89) (w : Abberufung89) : Option Ausgang :=
  match b, w with
  | .gerichtlichErnannt, .durchGericht _ wg => some (folgeWenn wg)
  | .gerichtlichErnannt, .durchBeschluss _ _ _ _ => some .nichtGeregelt
  | .nichtGerichtlich, .durchGericht a wg => ernennung89 s a wg
  | .nichtGerichtlich, .durchBeschluss v j n e =>
    some (folgeWenn (Generalversammlung34.angenommen39 (Generalversammlung34.erforderlicheMehrheit39 v) j n e))

/-! ## Anmeldung (§ 89 Abs 4) und Verbot des § 24 (§ 89 Abs 5) -/

/-- Wie ein Vorgang ins Firmenbuch kommt (§ 89 Abs 4). -/
inductive Eintragung89 where
  /-- Anmeldung durch die Liquidatoren. -/
  | anmeldungDurchLiquidatoren
  /-- Von Amts wegen. -/
  | vonAmtsWegen
  deriving DecidableEq, Repr

/-- **§ 89 Abs 4 Satz 1 und 3:** Gerichtliche Ernennung oder Abberufung: von Amts wegen; die ersten Liquidatoren, jeder Wechsel und jede Änderung der Vertretungsbefugnis sonst: Anmeldung durch die Liquidatoren. Vorgänge wie in `UGB.LiquidationGesellschaft.Vorgang`.
    * @key 10001720/p89/abs4/satz1
    * @key 10001720/p89/abs4/satz3 -/
def eintragung89 : UGB.LiquidationGesellschaft.Vorgang → Eintragung89
  | .bestellungDurchGericht | .abberufungDurchGericht => .vonAmtsWegen
  | .bestellungDurchGesellschafterOderVertrag | .aenderungPersonenOderVertretungsmacht => .anmeldungDurchLiquidatoren

/-- Form einer beigefügten Urkunde (§ 89 Abs 4 Satz 2). -/
inductive Form89 where
  | urschrift
  | beglaubigteAbschrift
  | einfacheAbschrift
  | keine
  deriving DecidableEq, Repr

/-- **§ 89 Abs 4 Satz 2:** Ist die Urkunde in der verlangten Form beigefügt (Urschrift oder öffentlich beglaubigte Abschrift)? Ordnungsvorschrift ohne genannte Rechtsfolge.
    * @key 10001720/p89/abs4/satz2 -/
def formGenuegt89 : Form89 → Bool
  | .urschrift | .beglaubigteAbschrift => true
  | .einfacheAbschrift | .keine => false

/-! ## Verweis auf die Vorschriften über Geschäftsführer (§ 92 Abs 1) -/

/-- Eine Bestimmung über Geschäftsführer, auf die § 92 Abs 1 verweist. -/
inductive Bestimmung92 where
  /-- § 15a (Notgeschäftsführer). -/
  | p15a
  /-- § 16 (Widerruf); § 89 Abs 3 ordnet Abweichendes an. -/
  | p16
  /-- § 17 (Anmeldung); § 89 Abs 4 ordnet Abweichendes an. -/
  | p17
  /-- § 22 (Buchführung). -/
  | p22
  /-- § 24 (Wettbewerbsverbot); § 89 Abs 5 schließt es aus. -/
  | p24
  /-- § 25 (Haftung). -/
  | p25
  deriving DecidableEq, Repr

/-- **§ 92 Abs 1 mit § 89 Abs 5:** Gilt die Bestimmung für Liquidatoren? § 24 nicht (‚findet … keine Anwendung‘, `ausgeschlossen`); § 16 und § 17 nicht, weil § 89 Abs 3 und 4 ‚abweichende Anordnungen‘ enthalten (‚nicht geregelt‘); die übrigen sinngemäß (`besteht`).
    * @key 10001720/p92/abs1
    * @key 10001720/p89/abs5 -/
def verweis92 : Bestimmung92 → Ausgang
  | .p24 => .ausgeschlossen
  | .p16 | .p17 => .nichtGeregelt
  | .p15a | .p22 | .p25 => .besteht

/-- **§ 92 Abs 1 (Verweis anwenden):** Ist die Bestimmung ausdrücklich nicht anzuwenden (`verweis92` gibt `ausgeschlossen`, § 89 Abs 5), ist das Ergebnis `ausgeschlossen`; sonst wie `Nachschuesse72.anwenden73` (anwendbar: das Zielergebnis; nicht geregelt: ‚nicht geregelt‘).
    * @key 10001720/p92/abs1 -/
def anwenden92 (b : Bestimmung92) (ziel : Ausgang) : Ausgang :=
  match verweis92 b with
  | .ausgeschlossen => .ausgeschlossen
  | v => Nachschuesse72.anwenden73 v ziel

/-- **§ 89 Abs 5 mit § 24:** Trifft den Liquidator das Verbot des § 24? ‚findet … keine Anwendung‘: für alle Eingaben `ausgeschlossen` (`anwenden92`).
    * @key 10001720/p89/abs5 -/
def verbot89 (imAmt : Bool) (t : Pflichten21.Taetigkeit24) (gleicherGeschaeftszweig einwilligung : Wertung) : Ausgang :=
  anwenden92 .p24 (Pflichten21.verstoss24 imAmt t gleicherGeschaeftszweig einwilligung)

/-- **§ 92 Abs 1 mit § 25:** Haftet der Liquidator der Gesellschaft? Sinngemäß wie ein Geschäftsführer (`Haftung25.ersatzpflicht25`).
    * @key 10001720/p92/abs1 -/
def haftung92 (obliegenheitVerletzt schadenDarausEntstanden : Wertung) : Ausgang :=
  anwenden92 .p25 (Haftung25.ersatzpflicht25 .geschaeftsfuehrer obliegenheitVerletzt schadenDarausEntstanden)

/-- **§ 92 Abs 1 mit § 15a:** Notliquidator wie Notgeschäftsführer (`Geschaeftsfuehrer15.notgeschaeftsfuehrer15a`, OGH RS0118770).
    * @key 10001720/p92/abs1 -/
def notliquidator92 (erforderlicheFehlen keinerMitAufenthaltImInland antragEinesBeteiligten : Bool)
    (vertretungLahmgelegt dringend organeKoennenSelbstAbhelfen : Wertung) : Ausgang :=
  anwenden92 .p15a
    (Geschaeftsfuehrer15.notgeschaeftsfuehrer15a erforderlicheFehlen keinerMitAufenthaltImInland antragEinesBeteiligten
      vertretungLahmgelegt dringend organeKoennenSelbstAbhelfen)

/-- **§ 92 Abs 1 mit § 15a Abs 2 (OGH RS0119046):** Die Bestellung des Notliquidators wird mit seiner Zustimmung wirksam (`Geschaeftsfuehrer15.bestellungsbeschlussWirksam15a`).
    * @key 10001720/p92/abs1 -/
def bestellungNotliquidator92 (zustimmung : Wertung) (zugestellt anderesAngeordnet : Bool) : Ausgang :=
  anwenden92 .p15a (Geschaeftsfuehrer15.bestellungsbeschlussWirksam15a zustimmung zugestellt anderesAngeordnet)

/-- **§ 92 Abs 2:** Gelten die Anordnungen des Gesetzes über die Gesellschafter, die Gesellschaft gegenüber Dritten und den Aufsichtsrat weiter? Bis zur Beendigung der Liquidation `besteht`, soweit sich aus dem Abschnitt und dem Zweck der Liquidation nichts anderes ergibt (Wertung `abweichend`); nach der Beendigung sagt der Absatz nichts.
    * @key 10001720/p92/abs2 -/
def fortgeltung92 (vorBeendigung : Bool) (abweichend : Wertung) : Ausgang :=
  if !vorBeendigung then .nichtGeregelt else folgeWenn (Wertung.nicht abweichend)

/-! ## Vorschriften des UGB, Weisungen, Einzahlungen, Veräußerung (§ 90) -/

/-- Eine Vorschrift der §§ 149 bis 156 UGB. -/
inductive ZielUgb90 where
  | p149
  | p150abs1
  | p150abs2
  | p151
  | p152
  | p153
  | p154
  | p155
  | p156
  deriving DecidableEq, Repr

/-- **§ 90 Abs 1:** Kommt die Vorschrift des UGB zur Anwendung? §§ 149, 150 Abs 1 und 153 `besteht`; die übrigen nennt der Absatz nicht (‚nicht geregelt‘).
    * @key 10001720/p90/abs1 -/
def verweis90 : ZielUgb90 → Ausgang
  | .p149 | .p150abs1 | .p153 => .besteht
  | _ => .nichtGeregelt

/-- **§ 90 Abs 1 mit § 149 UGB:** Ist der Liquidator zur Handlung befugt (`UGB.LiquidationGesellschaft.liquidatorenBefugt`)?
    * @key 10001720/p90/abs1 -/
def befugt90 (h : UGB.LiquidationGesellschaft.Handlung) : Ausgang :=
  Nachschuesse72.anwenden73 (verweis90 .p149) (folgeWenn (UGB.LiquidationGesellschaft.liquidatorenBefugt h))

/-- **§ 90 Abs 1 mit § 150 Abs 1 UGB (eine Sicht):** Handeln `handelnde` von `liquidatoren` Liquidatoren wirksam für die Gesellschaft? Ohne Ermächtigung wie § 150 Abs 1 UGB. Mit Ermächtigung (§ 150 Abs 2 UGB, im Verweis nicht genannt): ist das Ergebnis ohne sie `nein`, nach dem Wortlaut `offen`, nach OGH RS0049011 wie § 150 Abs 2 UGB.
    * @key 10001720/p90/abs1 -/
def vertretung90 (s : Sicht84) (r : UGB.LiquidationGesellschaft.Vertretungsregel) (liquidatoren handelnde : Nat) (ermaechtigt : Bool) : Wertung :=
  let ohne := UGB.LiquidationGesellschaft.handelnWirksam r liquidatoren handelnde false
  if ermaechtigt && ohne = .nein then
    match s with
    | .wortlaut => .offen
    | .rechtsprechung => UGB.LiquidationGesellschaft.handelnWirksam r liquidatoren handelnde true
  else ohne

/-- **§ 90 Abs 2:** Haben die Liquidatoren dem Beschluss Folge zu leisten? Bei der Geschäftsführung `folgeWenn` der Beschluss ist gefasst (Wertung), gleich ob die Liquidatoren vom Gericht ernannt sind; außerhalb der Geschäftsführung sagt der Absatz nichts.
    * @key 10001720/p90/abs2 -/
def weisung90 (beschlussGefasst : Wertung) (betrifftGeschaeftsfuehrung : Bool) : Ausgang :=
  if betrifftGeschaeftsfuehrung then folgeWenn beschlussGefasst else .nichtGeregelt

/-- **§ 90 Abs 3 Satz 1 und 2:** Ist die Ausschreibung weiterer Einzahlungen zulässig?
    * Satz 1, ‚nur insoweit … als … erforderlich‘: Übersteigt der ausgeschriebene Gesamtbetrag den zur Befriedigung der Gläubiger erforderlichen, `ausgeschlossen`.
    * Satz 2, ‚stets nach Verhältnis der bis zur Auflösung geleisteten Einzahlungen‘ (`Kapitalerhoehung52.imVerhaeltnis52`): Fordert die Einzahlung von einem Gesellschafter mehr als seinen Anteil, `ausgeschlossen`.
    * Beides erfüllt: ‚nicht geregelt‘ (notwendige Bedingungen).
    * Keine geleisteten Einzahlungen, eigene über der Summe oder Gesamtbetrag null: `none`.
    * @key 10001720/p90/abs3/satz1
    * @key 10001720/p90/abs3/satz2 -/
def ausschreibung90 (erforderlich gesamt eigeneGeleistet summeGeleistet eigeneForderung : Nat) : Option Ausgang :=
  (Kapitalerhoehung52.imVerhaeltnis52 eigeneGeleistet summeGeleistet gesamt eigeneForderung).map fun v =>
    if erforderlich < gesamt then .ausgeschlossen
    else notwendigeBedingung (Wertung.ofBool v)

/-- **§ 90 Abs 4 (OGH RS0119054):** Kann das Vermögen als Ganzes veräußert werden? ‚nur auf Grund‘ eines Beschlusses mit drei Vierteln der abgegebenen Stimmen (`Generalversammlung34.angenommen39`): ohne ihn `ausgeschlossen`, mit ihm ‚nicht geregelt‘. Gilt auch gegen eine Vertragsbestimmung mit geringerer Mehrheit.
    * @key 10001720/p90/abs4 -/
def veraeusserung90 (ja nein enthaltungen : Nat) : Ausgang :=
  notwendigeBedingung (Generalversammlung34.angenommen39 .dreiViertel ja nein enthaltungen)

/-! ## Rechnungslegung, Gläubigeraufruf, Verteilung (§ 91) -/

/-- Eine Unterlage der Rechnungslegung. -/
inductive Unterlage91 where
  | eroeffnungsbilanz
  | jahresabschluss
  | lagebericht
  | corporateGovernanceBericht
  deriving DecidableEq, Repr

/-- **§ 91 Abs 1 Satz 1:** Haben die Liquidatoren die Unterlage aufzustellen? Eröffnungsbilanz, Jahresabschluss und Lagebericht `besteht`; den Corporate-Governance-Bericht nennt der Satz nicht, und Satz 2 verweist nicht auf den ersten Teil des § 211 Abs 1 AktG (‚nicht geregelt‘).
    * @key 10001720/p91/abs1/satz1 -/
def aufstellung91 : Unterlage91 → Ausgang
  | .eroeffnungsbilanz | .jahresabschluss | .lagebericht => .besteht
  | .corporateGovernanceBericht => .nichtGeregelt

/-- Die Pflicht nach § 211 Abs 1 erster Teil AktG (‚gegebenenfalls‘ der Corporate-Governance-Bericht), für den Abgleich. Keine Stelle des GmbHG.
    * @key 10002070/p211/abs1 -/
def aufstellungAktG211_91 : Unterlage91 → Ausgang
  | .eroeffnungsbilanz | .jahresabschluss | .lagebericht => .besteht
  | .corporateGovernanceBericht => .offen

/-- Ein Teil des § 211 AktG. -/
inductive Teil211_91 where
  | abs1ErsterTeil
  | abs1LetzterHalbsatz
  | abs2
  | abs3
  | abs4
  | abs5
  deriving DecidableEq, Repr

/-- **§ 91 Abs 1 Satz 2:** Ist der Teil des § 211 AktG sinngemäß anzuwenden? Abs 1 letzter Halbsatz und Abs 2 bis 5 `besteht`; der erste Teil des Abs 1 ‚nicht geregelt‘.
    * @key 10001720/p91/abs1/satz2 -/
def verweis91 : Teil211_91 → Ausgang
  | .abs1ErsterTeil => .nichtGeregelt
  | _ => .besteht

/-- **§ 91 Abs 1 Satz 2 mit § 211 Abs 1 letzter Halbsatz AktG:** Der Schluss des ersten Geschäftsjahres der Liquidation. Wird das bisherige Geschäftsjahr beibehalten, der nächste bisherige Bilanzstichtag (Eingabe); sonst der Tag vor dem Jahrestag des Beginns der Liquidation (neues Geschäftsjahr ab dem Beginn).
    * @key 10001720/p91/abs1/satz2
    * @key 10002070/p211/abs1 -/
def ersterSchluss91 (beginn : KalenderTag) (bisherigerStichtag : Option KalenderTag) : Datum :=
  match bisherigerStichtag with
  | some s => s.val
  | none => Datum.ofTag ((Datum.plusJahre beginn.val 1).toTag - 1)

/-- Ein Gegenstand der Beschlussfassung nach § 211 Abs 2 Satz 1 AktG. -/
inductive Gegenstand91 where
  | eroeffnungsbilanz
  | jahresabschluss
  | entlastungDerLiquidatoren
  | entlastungDesAufsichtsrats
  | anderer
  deriving DecidableEq, Repr

/-- **§ 91 Abs 1 Satz 2 mit § 211 Abs 2 Satz 1 AktG (sinngemäß: Gesellschafter statt Hauptversammlung):** Beschließen die Gesellschafter über den Gegenstand? Eröffnungsbilanz, Jahresabschluss, Entlastung der Liquidatoren und des Aufsichtsrats `besteht`; andere nennt der Satz nicht.
    * @key 10001720/p91/abs1/satz2
    * @key 10002070/p211/abs2/satz1 -/
def beschlussGegenstand91 (g : Gegenstand91) : Ausgang :=
  Nachschuesse72.anwenden73 (verweis91 .abs2) (if g = .anderer then .nichtGeregelt else .besteht)

/-- Vorschriften des UGB, die § 211 Abs 2 bis 4 AktG ordnet. -/
inductive VorschriftUgb91 where
  /-- §§ 222, 236 bis 243b, 277 bis 279 und 281 UGB (Abs 2 Satz 2). -/
  | jahresabschlussVorschriften
  /-- §§ 201 bis 211 UGB, Wertansätze (Abs 3 Satz 1). -/
  | wertansaetze
  /-- §§ 224 bis 230 UGB, Gliederung (Abs 3 Satz 1). -/
  | gliederung
  /-- §§ 269 bis 276 UGB, Prüfung (Abs 3). -/
  | pruefung
  /-- Vorschriften über die Bücher (Abs 4). -/
  | buecher
  /-- Andere Vorschriften. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 91 Abs 1 Satz 2 mit § 211 Abs 2 Satz 2 bis Abs 5 AktG:** Gilt die Vorschrift des UGB für den Jahresabschluss oder die Eröffnungsbilanz? Wertansätze und Gliederung `ausgeschlossen` (‚gelten nicht‘); die Prüfung `ausgeschlossen`, außer das Gericht hat sie angeordnet (`besteht`); die Vorschriften des Abs 2 Satz 2 und über die Bücher `besteht`; andere ‚nicht geregelt‘. Die Eröffnungsbilanz wie der Jahresabschluss (Abs 5). Für den Lagebericht gelten die Vorschriften des Abs 2 Satz 2 (‚Für den Jahresabschluß und den Lagebericht gelten sinngemäß‘), die übrigen nennt der Text für ihn nicht; für den Corporate-Governance-Bericht ‚nicht geregelt‘.
    * @key 10001720/p91/abs1/satz2
    * @key 10002070/p211/abs2/satz2
    * @key 10002070/p211/abs3/satz1
    * @key 10002070/p211/abs4
    * @key 10002070/p211/abs5 -/
def ugbVorschrift91 (u : Unterlage91) (v : VorschriftUgb91) (pruefungAngeordnet : Bool) : Ausgang :=
  let fuerJahresabschluss : Ausgang := match v with
    | .jahresabschlussVorschriften | .buecher => .besteht
    | .wertansaetze | .gliederung => .ausgeschlossen
    | .pruefung => if pruefungAngeordnet then .besteht else .ausgeschlossen
    | .andere => .nichtGeregelt
  match u with
  | .jahresabschluss => Nachschuesse72.anwenden73 (verweis91 .abs3) fuerJahresabschluss
  | .eroeffnungsbilanz => Nachschuesse72.anwenden73 (verweis91 .abs5) fuerJahresabschluss
  | .lagebericht => if v = .jahresabschlussVorschriften then Nachschuesse72.anwenden73 (verweis91 .abs2) .besteht else .nichtGeregelt
  | .corporateGovernanceBericht => .nichtGeregelt

/-- Der anteilige Betrag von 350 000 Euro in Cent (§ 211 Abs 3 Satz 2 AktG). -/
def betrag211_91 : Nat := 35000000

/-- **§ 91 Abs 1 Satz 2 mit § 211 Abs 3 Satz 2 AktG:** Hat das Gericht auf Antrag eine Prüfung des Jahresabschlusses anzuordnen? Antragsteller mit Stammeinlagen von zusammen fünf vom Hundert des Stammkapitals (Kreuzmultiplikation) oder 350 000 Euro: `folgeWenn` wichtiger Grund. Ohne Antrag oder unter der Schwelle sagt der Satz nichts. Kein Stammkapital oder Einlagen über dem Stammkapital: `none`.
    * @key 10001720/p91/abs1/satz2
    * @key 10002070/p211/abs3/satz2 -/
def pruefung91 (antrag : Bool) (stammeinlagen stammkapital : Nat) (wichtigerGrund : Wertung) : Option Ausgang :=
  if stammkapital = 0 || stammkapital < stammeinlagen then none
  else if !antrag then some .nichtGeregelt
  else if stammkapital ≤ 20 * stammeinlagen || betrag211_91 ≤ stammeinlagen then
    some (Nachschuesse72.anwenden73 (verweis91 .abs3) (folgeWenn wichtigerGrund))
  else some .nichtGeregelt

/-- **§ 91 Abs 1 Satz 3 (OGH RS0114311):** Ist der Gläubigeraufruf in den Bekanntmachungsblättern veröffentlicht? Sieht der Vertrag keine anderen Blätter vor, genügt die Wiener Zeitung. Sieht er andere vor: in beiden `ja`, in keinem `nein`, sonst `offen` (Wortlautfrage). Ohne Aufforderung zur Meldung `nein`.
    * @key 10001720/p91/abs1/satz3 -/
def veroeffentlicht91 (mitAufforderung inWienerZeitung vertraglicheBlaetter inVertraglichenBlaettern : Bool) : Wertung :=
  if !mitAufforderung then .nein
  else if !vertraglicheBlaetter then Wertung.ofBool inWienerZeitung
  else if inWienerZeitung && inVertraglichenBlaettern then .ja
  else if !inWienerZeitung && !inVertraglichenBlaettern then .nein
  else .offen

/-- **§ 91 Abs 1 Satz 4:** Ist der Gläubiger unmittelbar aufzufordern? Bekannte Gläubiger `besteht`; für andere sagt der Satz nichts. Ordnungsvorschrift; keine Bedingung der Verteilung.
    * @key 10001720/p91/abs1/satz4 -/
def unmittelbar91 (bekannt : Bool) : Ausgang :=
  if bekannt then .besteht else .nichtGeregelt

/-- Eine Verbindlichkeit der Gesellschaft (§ 91 Abs 2). -/
inductive Schuld91 where
  /-- Fällig, unstreitig, erhoben. -/
  | faelligUnstreitig
  /-- Nicht erhobener Schuldbetrag. -/
  | nichtErhoben
  /-- Noch nicht fällige Forderung. -/
  | nichtFaellig
  /-- Streitige Forderung. -/
  | streitig
  /-- Schwebende Verbindlichkeit. -/
  | schwebend
  deriving DecidableEq, Repr

/-- **§ 91 Abs 2 Satz 1 bis 3:** Was mit dem Betrag für die Verbindlichkeit geschieht: Fällige unstreitige Schulden sind aus den Geldern zu befriedigen (Satz 1); nicht erhobene, nicht fällige, streitige und schwebende sind zurückzubehalten (Sätze 2 und 3). Pflichten der Liquidatoren, kein Anspruch der Gläubiger auf Sicherstellung (OGH RS0060106).
    * @key 10001720/p91/abs2/satz1
    * @key 10001720/p91/abs2/satz2
    * @key 10001720/p91/abs2/satz3 -/
inductive Behandlung91 where
  | befriedigen
  | zurueckbehalten
  deriving DecidableEq, Repr

/-- **§ 91 Abs 2:** Die Behandlung der Verbindlichkeit.
    * @key 10001720/p91/abs2/satz1
    * @key 10001720/p91/abs2/satz2
    * @key 10001720/p91/abs2/satz3 -/
def zurueckbehaltung91 : Schuld91 → Behandlung91
  | .faelligUnstreitig => .befriedigen
  | .nichtErhoben | .nichtFaellig | .streitig | .schwebend => .zurueckbehalten

/-- **§ 91 Abs 3 Satz 1 (Ende der drei Monate, offener Rahmen):** drei Monate seit dem Tag der Veröffentlichung (`Datum.plusMonate`), zwischen keiner Verschiebung und Art 5 EuFrÜb.
    * @key 10001720/p91/abs3/satz1 -/
def sperrfristEnde91 (k : Fristkalender) (veroeffentlichung : KalenderTag) : Ende :=
  Kapitalherabsetzung54.rahmenOffen54 .keine .art5 k (Datum.plusMonate veroeffentlichung.val 3).toTag

/-- Was ‚das nach Berichtigung und Sicherstellung der Schulden verbleibende Vermögen‘ in § 91 Abs 3 Satz 1 ist (Lesart, keine Voreinstellung). -/
inductive Lesart91 where
  /-- Die Berichtigung und Sicherstellung ist Bedingung der Verteilung (gestützt auf OGH RS0103902 und RS0060106: ‚erst nach Berichtigung‘). -/
  | bedingung
  /-- Sie bestimmt das Objekt der Verteilung (den Rest); eine Bedingung nennt der Satz nicht. -/
  | objekt
  deriving DecidableEq, Repr

/-- **§ 91 Abs 3 Satz 1 (eine Lesart):** Dürfen die Liquidatoren am Tag `tag` das Vermögen verteilen?
    * Ohne Veröffentlichung des Aufrufs läuft die Frist nicht: `ausgeschlossen`.
    * ‚nicht vor Ablauf von drei Monaten‘: bis zum frühesten Ende `ausgeschlossen`, im Rahmen `offen`.
    * Danach in `Lesart91.bedingung` die Berichtigung und Sicherstellung der Schulden als notwendige Bedingung (`notwendigeBedingung`); in `Lesart91.objekt` ‚nicht geregelt‘ (verteilt wird der Rest).
    * Ein Tag vor der Veröffentlichung: `none`.
    * @key 10001720/p91/abs3/satz1 -/
def verteilungNach91 (l : Lesart91) (k : Fristkalender) (veroeffentlichung : Option KalenderTag) (tag : KalenderTag)
    (schuldenBerichtigtUndSichergestellt : Wertung) : Option Ausgang :=
  match veroeffentlichung with
  | none => some .ausgeschlossen
  | some v =>
    if tag.val.toTag < v.val.toTag then none
    else some (match (sperrfristEnde91 k v).rechtzeitig tag.val.toTag with
      | .ja => .ausgeschlossen
      | .offen => .offen
      | .nein => match l with
        | .bedingung => notwendigeBedingung schuldenBerichtigtUndSichergestellt
        | .objekt => .nichtGeregelt)

/-- **§ 91 Abs 3 Satz 1 in `Lesart91.bedingung`:** `verteilungNach91 .bedingung`; so rechnen die Verweise (etwa § 113 Abs 2 in `GmbHG.AuslaendischeGesellschaften107`). Die andere Lesart und die Abweichung: `verteilung91_lesarten`.
    * @key 10001720/p91/abs3/satz1 -/
def verteilung91 (k : Fristkalender) (veroeffentlichung : Option KalenderTag) (tag : KalenderTag)
    (schuldenBerichtigtUndSichergestellt : Wertung) : Option Ausgang :=
  verteilungNach91 .bedingung k veroeffentlichung tag schuldenBerichtigtUndSichergestellt

/-- **§ 91 Abs 3 Satz 2 (OGH RS0060114):** Steht dem Gesellschafter der begehrte Betrag aus der Verteilung zu? Ohne besondere Bestimmung des Vertrags nach dem Verhältnis der eingezahlten Stammeinlagen (Kreuzmultiplikation): bis zum Anteil `besteht`, darüber `ausgeschlossen`. Mit besonderer Bestimmung rechnet das Modell sie nicht: bis zum verteilbaren Betrag ‚nicht geregelt‘, darüber `ausgeschlossen`. Keine eingezahlten Stammeinlagen oder eigene über der Summe: `none`. Gleich lautend mit § 82 Abs 2 (‚in Ermangelung besonderer Bestimmungen … nach Verhältnis der eingezahlten Stammeinlagen‘): gerechnet über `Kapitalerhaltung82.anspruchAufGewinnanteil82`.
    * @key 10001720/p91/abs3/satz2 -/
def anteil91 (besondereBestimmung : Bool) (verteilbar eingezahlt summeEingezahlt begehrt : Nat) : Option Ausgang :=
  Kapitalerhaltung82.anspruchAufGewinnanteil82 besondereBestimmung verteilbar eingezahlt summeEingezahlt begehrt

/-- **§ 91 Abs 4:** Sind nicht behobene Beträge vor Beendigung zu Gericht zu erlegen? Mit nicht behobenen Beträgen `besteht` die Pflicht, ohne sie sagt der Absatz nichts. Nach der Beendigung sagt er nichts.
    * @key 10001720/p91/abs4 -/
def erlag91 (nichtBehoben : Nat) (beendet : Bool) : Ausgang :=
  if beendet || nichtBehoben = 0 then .nichtGeregelt else .besteht

/-! ## Löschung, Aufbewahrung, Einsicht, Nachtragsliquidation (§ 93) -/

/-- Sicht für die Voraussetzungen der Löschung. -/
inductive Sicht93 where
  | wortlaut
  /-- OLG Wien RW0001068 (Gericht zweiter Instanz). -/
  | olgWien
  deriving DecidableEq, Repr

/-- **§ 93 Abs 1:** Haben die Liquidatoren um die Löschung anzusuchen, und ist das Ansuchen belegt? Vor Beendigung der Liquidation (Wertung) sagt der Absatz nichts; nach ihr `besteht` die Pflicht. Belegt nach dem Wortlaut mit dem Nachweis der Entlastung; nach OLG Wien RW0001068 dazu mit der Erklärung sämtlicher Liquidatoren, dass die Liquidation ordnungsgemäß abgeschlossen ist. Ergebnis: Pflicht und Wertung ‚belegt‘.
    * @key 10001720/p93/abs1 -/
def ansuchen93 (s : Sicht93) (beendet : Wertung) (entlastungNachgewiesen erklaerungSaemtlicherLiquidatoren : Bool) : Ausgang × Wertung :=
  (folgeWenn beendet,
   match s with
   | .wortlaut => Wertung.ofBool entlastungNachgewiesen
   | .olgWien => Wertung.ofBool (entlastungNachgewiesen && erklaerungSaemtlicherLiquidatoren))

/-- **Rechtsprechungsregel (OGH RS0050186, RS0059984, RS0049388, RS0035064), keine Stelle des Gesetzes:** Besteht die Gesellschaft als Rechtsperson fort? Vor der Löschung `ja`; nach ihr, solange Aktivvermögen vorhanden ist (Wertung). -/
def fortbestand93 (geloescht : Bool) (aktivvermoegen : Wertung) : Wertung :=
  if geloescht then aktivvermoegen else .ja

/-- **Rechtsprechungsregel (OGH RS0060028), keine Stelle des Gesetzes:** Ist der Liquidator im Amt? Bis zur Löschung der Firma (bei Bestellung) `ja`, mit der Löschung `nein`. -/
def liquidatorImAmt93 (bestellt geloescht : Bool) : Wertung :=
  Wertung.ofBool (bestellt && !geloescht)

/-- **§ 93 Abs 3 Satz 1 (Ende der Aufbewahrung, offener Rahmen):** sieben Jahre nach dem Schluss des Kalenderjahres, in dem die Liquidation beendet wurde: der 31. 12. des siebenten Folgejahres; zwischen keiner Verschiebung und Art 5 EuFrÜb.
    * @key 10001720/p93/abs3/satz1 -/
def aufbewahrungEnde93 (k : Fristkalender) (beendigung : KalenderTag) : Ende :=
  Kapitalherabsetzung54.rahmenOffen54 .keine .art5 k (Datum.toTag ⟨beendigung.val.jahr + 7, 12, 31⟩)

/-- **§ 93 Abs 3 Satz 1:** Sind die Bücher am Tag `tag` aufzubewahren? Bis zum frühesten Ende `besteht`, im Rahmen `offen`, danach ‚nicht geregelt‘. Ein Tag vor der Beendigung: `none`.
    * @key 10001720/p93/abs3/satz1 -/
def aufbewahrung93 (k : Fristkalender) (beendigung tag : KalenderTag) : Option Ausgang :=
  if tag.val.toTag < beendigung.val.toTag then none
  else some (match (aufbewahrungEnde93 k beendigung).rechtzeitig tag.val.toTag with
    | .ja => .besteht
    | .offen => .offen
    | .nein => .nichtGeregelt)

/-- Wer den Verwahrer bestimmt (§ 93 Abs 3 Satz 2). -/
inductive Verwahrerbestimmung93 where
  /-- Gesellschaftsvertrag oder Beschluss der Gesellschafter. -/
  | vertragOderBeschluss
  /-- Das Handelsgericht. -/
  | handelsgericht
  deriving DecidableEq, Repr

/-- **§ 93 Abs 3 Satz 2:** In Ermangelung einer Bestimmung des Vertrags oder eines Beschlusses bestimmt das Handelsgericht den Verwahrer.
    * @key 10001720/p93/abs3/satz2 -/
def verwahrer93 (bestimmungImVertrag beschluss : Bool) : Verwahrerbestimmung93 :=
  if bestimmungImVertrag || beschluss then .vertragOderBeschluss else .handelsgericht

/-- Wer Einsicht verlangt (§ 93 Abs 4). -/
inductive Person93 where
  | gesellschafter
  | rechtsnachfolger
  | glaeubiger
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 93 Abs 4 Satz 1 und 2:** Hat die Person das Recht auf Einsicht? Gesellschafter und Rechtsnachfolger `besteht` (‚behalten‘); Gläubiger, wenn das Gericht sie ermächtigt hat (`besteht`), sonst ‚nicht geregelt‘; andere nennt der Absatz nicht.
    * @key 10001720/p93/abs4/satz1
    * @key 10001720/p93/abs4/satz2 -/
def einsicht93 (p : Person93) (vomGerichtErmaechtigt : Bool) : Ausgang :=
  match p with
  | .gesellschafter | .rechtsnachfolger => .besteht
  | .glaeubiger => if vomGerichtErmaechtigt then .besteht else .nichtGeregelt
  | .sonstiger => .nichtGeregelt

/-- Gegen wen die Einsicht verlangt wird. -/
inductive Adressat93 where
  | verwahrer
  | letzterLiquidator
  deriving DecidableEq, Repr

/-- **§ 93 Abs 4 Satz 1 mit Abs 3 (eine Sicht, OGH RS0118726):** Besteht das Recht gegen den Adressaten? Gegen den Verwahrer `besteht` es; gegen den letzten Liquidator sagt der Text nichts, nach der Rechtsprechung `ausgeschlossen`.
    * @key 10001720/p93/abs4/satz1 -/
def einsichtGegen93 (s : Sicht84) (a : Adressat93) : Ausgang :=
  match a, s with
  | .verwahrer, _ => .besteht
  | .letzterLiquidator, .wortlaut => .nichtGeregelt
  | .letzterLiquidator, .rechtsprechung => .ausgeschlossen

/-- **§ 93 Abs 5 (OGH RS0060128, RS0060134):** Hat das Handelsgericht die Liquidatoren wieder zu berufen oder andere zu ernennen? Ohne Antrag eines Beteiligten sagt der Absatz nichts; mit ihm `folgeWenn` weiteres, der Verteilung unterliegendes Vermögen hat sich herausgestellt (Wertung: verwertbares Vermögen).
    * @key 10001720/p93/abs5 -/
def nachtragsliquidation93 (antragEinesBeteiligten : Bool) (vermoegen : Wertung) : Ausgang :=
  if !antragEinesBeteiligten then .nichtGeregelt else folgeWenn vermoegen

/-! ## Auflösung durch Behörde oder Gericht (§ 94) -/

/-- **§ 94 Abs 1:** Gelten die Bestimmungen über die Liquidation? Bei Auflösung durch Verfügung der Verwaltungsbehörde oder Beschluss des Handelsgerichts `besteht`; für die anderen Gründe sagt der Absatz nichts (dort § 89 Abs 1).
    * @key 10001720/p94/abs1 -/
def liquidation94 : Grund84 → Ausgang
  | .verwaltungsbehoerde | .handelsgericht => .besteht
  | _ => .nichtGeregelt

/-- Wer Liquidatoren bestellt (für § 94 Abs 2). -/
inductive Ernennung94 where
  | handelsgericht
  | vertragOderBeschluss
  | geboreneGeschaeftsfuehrer
  deriving DecidableEq, Repr

/-- **§ 94 Abs 2 Satz 1:** Hat die Verfügung die sofortige Einstellung der Organe angeordnet, sind die Liquidatoren ‚ausschließlich‘ vom Handelsgericht zu ernennen: das Gericht `besteht`, andere Wege `ausgeschlossen`. Ohne Anordnung sagt der Satz nichts (§ 89 Abs 2).
    * @key 10001720/p94/abs2/satz1 -/
def ernennung94 (einstellungAngeordnet : Bool) (w : Ernennung94) : Ausgang :=
  if !einstellungAngeordnet then .nichtGeregelt
  else if w = .handelsgericht then .besteht else .ausgeschlossen

/-- Wer die Aufgabe wahrnimmt. -/
inductive Organ94 where
  | vomGerichtErnannterAufsichtsrat
  | bisherigesOrgan
  deriving DecidableEq, Repr

/-- **§ 94 Abs 2 Satz 2:** Bei angeordneter Einstellung ernennt das Gericht einen Aufsichtsrat, auch wenn der Vertrag keinen vorsieht; ihm fallen die Aufgaben des Aufsichtsrats und der Beschlussfassung der Gesellschafter zu. Ohne Anordnung bleibt es beim bisherigen Organ. Gilt für die Aufgaben des Aufsichtsrats und die Beschlussfassung der Gesellschafter gleich.
    * @key 10001720/p94/abs2/satz2 -/
def zustaendig94 (einstellungAngeordnet : Bool) : Organ94 :=
  if einstellungAngeordnet then .vomGerichtErnannterAufsichtsrat else .bisherigesOrgan

/-- **§ 94 Abs 3:** Kann die Behörde die Einstellung gegenüber einer aus anderen Gründen aufgelösten Gesellschaft verfügen? `folgeWenn` einer der Fälle des § 86 tritt ein (`Aufloesung84.verfuegungsgrund86`); für eine nicht aufgelöste Gesellschaft sagt der Absatz nichts.
    * @key 10001720/p94/abs3 -/
def einstellung94 (ausAnderemGrundAufgeloest : Bool) (versicherungsgeschaefte politischerVerein strafbareHandlung missbrauchZuBesorgen : Wertung) : Ausgang :=
  if !ausAnderemGrundAufgeloest then .nichtGeregelt
  else folgeWenn (Aufloesung84.verfuegungsgrund86 versicherungsgeschaefte politischerVerein strafbareHandlung missbrauchZuBesorgen)

/-! ## Sätze -/

/-- **§ 95 Abs 1:** Ein Land erwirbt alle Anteile zwecks Auflösung und erklärt Eintritt und Verzicht: die Liquidation unterbleibt; ohne Zweck oder ohne Verzicht nicht; bei Übernahme durch Vertrag braucht es auch die Erklärung über die Befriedigung der Gesellschafter; ein privater Erwerber reicht nicht. -/
theorem unterbleibt95_beispiele :
    unterbleibt95 .land (.alleAnteile true) true true false = .besteht ∧
    unterbleibt95 .land (.alleAnteile false) true true true = .nichtGeregelt ∧
    unterbleibt95 .bund (.alleAnteile true) true false true = .nichtGeregelt ∧
    unterbleibt95 .bund (.alleAnteile true) false true true = .nichtGeregelt ∧
    unterbleibt95 .gemeinde .uebernahmeDurchVertrag true true true = .besteht ∧
    unterbleibt95 .gemeinde .uebernahmeDurchVertrag true true false = .nichtGeregelt ∧
    unterbleibt95 .gemeinde .anderer true true true = .nichtGeregelt ∧
    unterbleibt95 .anderer (.alleAnteile true) true true true = .nichtGeregelt := by decide

/-- **§ 95 Abs 2 und 3:** Beilagen; Löschung zugleich mit der Eintragung; Übergang ab dem Tag der Eintragung. -/
theorem wirkung95_beispiele :
    beilagenVollstaendig95 (.alleAnteile true) true false false = true ∧
    beilagenVollstaendig95 .uebernahmeDurchVertrag true true false = false ∧
    beilagenVollstaendig95 .uebernahmeDurchVertrag true true true = true ∧
    beilagenVollstaendig95 .anderer false true true = false ∧
    loeschung95 .besteht true = .besteht ∧ loeschung95 .besteht false = .nichtGeregelt ∧
    loeschung95 .offen true = .offen ∧ loeschung95 .nichtGeregelt true = .nichtGeregelt ∧
    uebergang95 .besteht (some (kt 2026 12 10)) (kt 2026 12 9) = .nichtGeregelt ∧
    uebergang95 .besteht (some (kt 2026 12 10)) (kt 2026 12 10) = .besteht ∧
    uebergang95 .besteht none (kt 2026 12 10) = .nichtGeregelt ∧
    uebergang95 .nichtGeregelt (some (kt 2026 12 10)) (kt 2026 12 10) = .nichtGeregelt := by
  decide +kernel

/-- **§ 89 Abs 1 mit § 95:** Beschluss: Liquidation folgt; unterbleibt sie nach § 95, nicht; offen bleibt offen; Fusion nie; Konkurs `offen`. -/
theorem liquidationFolgt89_beispiele :
    liquidationFolgt89 .beschluss .nichtGeregelt = .besteht ∧
    liquidationFolgt89 .beschluss (unterbleibt95 .land (.alleAnteile true) true true false) = .ausgeschlossen ∧
    liquidationFolgt89 .zeitablauf .offen = .offen ∧
    liquidationFolgt89 .fusion .nichtGeregelt = .ausgeschlossen ∧
    liquidationFolgt89 .konkurseroeffnung .nichtGeregelt = .offen ∧
    liquidationFolgt89 .mangelsVermoegens .nichtGeregelt = .besteht := by decide

/-- **§ 94 Abs 1:** Verwaltungsbehörde und Handelsgericht `besteht`, Beschluss und Fusion ‚nicht geregelt‘. -/
theorem liquidation94_beispiele :
    liquidation94 .verwaltungsbehoerde = .besteht ∧ liquidation94 .handelsgericht = .besteht ∧
    liquidation94 .beschluss = .nichtGeregelt ∧ liquidation94 .fusion = .nichtGeregelt := by decide

/-- **Abgleich mit `GmbHG.Aufloesung84` und § 94 Abs 1 (für alle Gründe):** Wo § 94 Abs 1 die Liquidation anordnet, folgt sie auch nach § 89 Abs 1, wenn § 95 nicht greift. -/
theorem liquidation94_wie_89 (g : Grund84) (h : liquidation94 g = .besteht) :
    liquidationFolgt89 g .nichtGeregelt = .besteht := by
  cases g <;> simp_all [liquidation94, liquidationFolgt89]

/-- **Abweichung von `UGB.LiquidationGesellschaft` (§ 89 Abs 2 Satz 1 und § 146 Abs 1 UGB):** Ohne Bestellung sind bei der GmbH die Geschäftsführer Liquidatoren, bei der offenen Gesellschaft sämtliche Gesellschafter. -/
theorem liquidatoren89_und_146 :
    liquidatoren89 false = .geschaeftsfuehrer ∧
    UGB.LiquidationGesellschaft.liquidatorenNachGesetz false = .saemtlicheGesellschafter ∧
    liquidatoren89 true = .bestelltePersonen := by decide

/-- **Spannung (RS0132583):** Antrag einer zu kleinen Minderheit (5 % von 100 000 Euro) oder eines Dritten: nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `ausgeschlossen`. Aufsichtsrat und Minderheit von 10 %: mit wichtigem Grund `besteht`. Vertragsbetrag 4 000 Euro: 5 000 Euro reichen. Stammkapital null: `none`. -/
theorem ernennung89_sichten :
    ernennung89 .wortlaut (.gesellschafter 500000 10000000 none) .ja = some .nichtGeregelt ∧
    ernennung89 .rechtsprechung (.gesellschafter 500000 10000000 none) .ja = some .ausgeschlossen ∧
    ernennung89 .wortlaut .anderer .ja = some .nichtGeregelt ∧
    ernennung89 .rechtsprechung .anderer .ja = some .ausgeschlossen ∧
    ernennung89 .rechtsprechung .aufsichtsrat .ja = some .besteht ∧
    ernennung89 .rechtsprechung .aufsichtsrat .offen = some .offen ∧
    ernennung89 .rechtsprechung (.gesellschafter 1000000 10000000 none) .ja = some .besteht ∧
    ernennung89 .rechtsprechung (.gesellschafter 1000000 10000000 none) .nein = some .nichtGeregelt ∧
    ernennung89 .rechtsprechung (.gesellschafter 500000 10000000 (some 400000)) .ja = some .besteht ∧
    ernennung89 .wortlaut (.gesellschafter 0 0 none) .ja = none := by decide

/-- **Abgleich mit `GmbHG.Minderheitsrechte45` (§ 89 Abs 2 Satz 2 und § 48 Abs 1, für alle Beträge):** Bei feststehendem wichtigen Grund ernennt das Gericht auf Antrag von Gesellschaftern genau dann, wenn die Minderheit des § 48 erreicht ist. -/
theorem ernennung89_wie_48 (s : Sicht84) (se sk : Nat) (b : Option Nat) :
    (ernennung89 s (.gesellschafter se sk b) .ja = some .besteht ↔
      Minderheitsrechte45.minderheitErreicht48 se sk b = some true) := by
  cases s <;> cases h : Minderheitsrechte45.minderheitErreicht48 se sk b with
  | none => simp [ernennung89, h]
  | some m => cases m <;> simp [ernennung89, h, folgeWenn]

/-- **§ 89 Abs 3 und Abweichung von `UGB.LiquidationGesellschaft` (§ 147 UGB):** Ein nicht gerichtlich bestellter Liquidator wird mit 2 zu 1 Stimmen abberufen; bei der offenen Gesellschaft braucht der Beschluss alle Beteiligten. Ein gerichtlich ernannter: durch das Gericht aus wichtigem Grund, durch Beschluss ‚nicht geregelt‘. Ein nicht gerichtlich bestellter durch das Gericht auf Antrag eines Dritten: nach der Rechtsprechung `ausgeschlossen`. -/
theorem abberufung89_und_147 :
    abberufung89 .wortlaut .nichtGerichtlich (.durchBeschluss none 2 1 0) = some .besteht ∧
    UGB.LiquidationGesellschaft.abberufungDurchBeschluss 3 2 1 = .nein ∧
    abberufung89 .wortlaut .nichtGerichtlich (.durchBeschluss (some .einstimmig) 2 1 0) = some .nichtGeregelt ∧
    abberufung89 .wortlaut .gerichtlichErnannt (.durchGericht .anderer .ja) = some .besteht ∧
    abberufung89 .wortlaut .gerichtlichErnannt (.durchBeschluss none 3 0 0) = some .nichtGeregelt ∧
    abberufung89 .rechtsprechung .nichtGerichtlich (.durchGericht .anderer .ja) = some .ausgeschlossen ∧
    abberufung89 .rechtsprechung .nichtGerichtlich (.durchGericht .aufsichtsrat .ja) = some .besteht := by decide

/-- **OGH RS0060068 mit `UGB.LiquidationGesellschaft.wichtigerGrundAbberufung`:** Uneinigkeit der Liquidatoren, die die ordnungsgemäße Beendigung ohne Nachteil des Antragstellers nicht gewährleistet, ist ein wichtiger Grund: der Gesellschafter mit 10 % erreicht die Abberufung; ohne diese Umstände bleibt es `offen`. -/
theorem abberufung89_uneinigkeit :
    abberufung89 .rechtsprechung .nichtGerichtlich
      (.durchGericht (.gesellschafter 1000000 10000000 none) (UGB.LiquidationGesellschaft.wichtigerGrundAbberufung true true)) = some .besteht ∧
    abberufung89 .rechtsprechung .nichtGerichtlich
      (.durchGericht (.gesellschafter 1000000 10000000 none) (UGB.LiquidationGesellschaft.wichtigerGrundAbberufung true false)) = some .offen := by decide

/-- **Abgleich mit `UGB.LiquidationGesellschaft` (§ 89 Abs 4 und § 148 UGB, für alle Vorgänge):** Gerichtliche Vorgänge werden in beiden Fällen von Amts wegen eingetragen. Abweichung: die übrigen melden bei der GmbH die Liquidatoren an, bei der offenen Gesellschaft sämtliche Gesellschafter. -/
theorem anmeldung89_und_148 (v : UGB.LiquidationGesellschaft.Vorgang) :
    (eintragung89 v = .vonAmtsWegen ↔ UGB.LiquidationGesellschaft.eintragungsweg v = .vonAmtswegen) ∧
    (eintragung89 v = .anmeldungDurchLiquidatoren ↔
      UGB.LiquidationGesellschaft.eintragungsweg v = .anmeldung .saemtlicheGesellschafter) := by
  cases v <;> decide

/-- **§ 89 Abs 4 Satz 2:** Urschrift und beglaubigte Abschrift genügen, eine einfache Abschrift nicht. -/
theorem form89_beispiele :
    formGenuegt89 .urschrift = true ∧ formGenuegt89 .beglaubigteAbschrift = true ∧
    formGenuegt89 .einfacheAbschrift = false ∧ formGenuegt89 .keine = false := by decide

/-- **§ 92 Abs 1 und § 89 Abs 5 (Umfang des Verweises):** § 15a, § 22 und § 25 gelten; § 16 und § 17 nicht (abweichende Anordnungen); § 24 ist ausgeschlossen. -/
theorem verweis92_umfang :
    verweis92 .p15a = .besteht ∧ verweis92 .p22 = .besteht ∧ verweis92 .p25 = .besteht ∧
    verweis92 .p16 = .nichtGeregelt ∧ verweis92 .p17 = .nichtGeregelt ∧ verweis92 .p24 = .ausgeschlossen := by decide

/-- **Abgleich mit `GmbHG.Pflichten21` (§ 89 Abs 5, für alle Eingaben):** Das Verbot des § 24 ist auf den Liquidator nicht anzuwenden (`ausgeschlossen`), obwohl es den Geschäftsführer treffen kann. -/
theorem verbot89_nie (imAmt : Bool) (t : Pflichten21.Taetigkeit24) (g e : Wertung) :
    verbot89 imAmt t g e = .ausgeschlossen ∧
    Pflichten21.verstoss24 true .geschaeftFuerEigeneRechnung .ja .nein = .besteht := by
  refine ⟨?_, by decide⟩
  simp [verbot89, anwenden92, verweis92]

/-- **Abgleich mit `GmbHG.Haftung25` (§ 92 Abs 1, für alle Wertungen):** Der Liquidator haftet wie ein Geschäftsführer. -/
theorem haftung92_wie_25 (o s : Wertung) :
    haftung92 o s = Haftung25.ersatzpflicht25 .geschaeftsfuehrer o s := by
  simp [haftung92, anwenden92, verweis92, Nachschuesse72.anwenden73]

/-- **Abgleich mit `GmbHG.Geschaeftsfuehrer15` (§ 92 Abs 1 mit § 15a, für alle Eingaben):** Notliquidator wie Notgeschäftsführer; die Bestellung wirkt mit Zustimmung und Zustellung (RS0119046). -/
theorem notliquidator92_wie_15a (a b c : Bool) (x y z : Wertung) :
    notliquidator92 a b c x y z = Geschaeftsfuehrer15.notgeschaeftsfuehrer15a a b c x y z ∧
    bestellungNotliquidator92 .ja true false = .besteht ∧ bestellungNotliquidator92 .nein true false = .ausgeschlossen := by
  refine ⟨?_, by decide, by decide⟩
  simp [notliquidator92, anwenden92, verweis92, Nachschuesse72.anwenden73]

/-- **§ 92 Abs 2:** Vor Beendigung gilt das Gesetz weiter, wenn nichts anderes folgt; bei Abweichung nicht; nach Beendigung sagt der Absatz nichts. -/
theorem fortgeltung92_beispiele :
    fortgeltung92 true .nein = .besteht ∧ fortgeltung92 true .ja = .nichtGeregelt ∧
    fortgeltung92 true .offen = .offen ∧ fortgeltung92 false .nein = .nichtGeregelt := by decide

/-- **§ 90 Abs 1 (Umfang):** §§ 149, 150 Abs 1, 153 UGB gelten; § 150 Abs 2, § 152 und § 154 nennt der Verweis nicht. -/
theorem verweis90_umfang :
    verweis90 .p149 = .besteht ∧ verweis90 .p150abs1 = .besteht ∧ verweis90 .p153 = .besteht ∧
    verweis90 .p150abs2 = .nichtGeregelt ∧ verweis90 .p151 = .nichtGeregelt ∧ verweis90 .p152 = .nichtGeregelt ∧
    verweis90 .p154 = .nichtGeregelt ∧ verweis90 .p155 = .nichtGeregelt ∧ verweis90 .p156 = .nichtGeregelt := by decide

/-- **Abgleich mit `UGB.LiquidationGesellschaft` (§ 90 Abs 1 mit § 149 UGB, für alle Handlungen):** Befugt genau dann, wenn § 149 UGB die Handlung als Aufgabe der Liquidatoren wertet. -/
theorem befugt90_wie_149 (h : UGB.LiquidationGesellschaft.Handlung) :
    befugt90 h = folgeWenn (UGB.LiquidationGesellschaft.liquidatorenBefugt h) := by
  simp [befugt90, verweis90, Nachschuesse72.anwenden73]

/-- **Spannung (RS0049011):** Zwei Liquidatoren mit Gesamtvertretung, einer handelt mit Ermächtigung des anderen: nach dem Wortlaut `offen`, nach der Rechtsprechung wirksam. Ohne Ermächtigung unwirksam; beide zusammen wirksam. -/
theorem vertretung90_ermaechtigung :
    vertretung90 .wortlaut .gemeinschaft 2 1 true = .offen ∧
    vertretung90 .rechtsprechung .gemeinschaft 2 1 true = .ja ∧
    vertretung90 .wortlaut .gemeinschaft 2 1 false = .nein ∧
    vertretung90 .wortlaut .gemeinschaft 2 2 false = .ja ∧
    vertretung90 .wortlaut .einzeln 2 1 true = .ja := by decide

/-- **RS0049011, erster Satz, mit `UGB.LiquidationGesellschaft.verbliebenerAlleinvertretungsbefugt`:** Fällt einer von zwei gesamtvertretungsbefugten Liquidatoren durch Kollision aus, ist der andere nicht allein vertretungsbefugt; ohne Ermächtigung handelt er nach `vertretung90` unwirksam. -/
theorem vertretung90_kollision :
    UGB.LiquidationGesellschaft.verbliebenerAlleinvertretungsbefugt .gemeinschaft 2 1 = .nein ∧
    vertretung90 .rechtsprechung .gemeinschaft 2 1 false = .nein := by decide

/-- **Abweichung von `UGB.UnbeschraenkbarkeitBefugnisse` (§ 90 Abs 2 und § 152 UGB):** Ein mit Mehrheit, nicht einstimmig gefasster Beschluss zur Geschäftsführung bindet den GmbH-Liquidator; bei der offenen Gesellschaft bleibt die Bindung `offen`. -/
theorem weisung90_und_152 :
    weisung90 .ja true = .besteht ∧
    UGB.UnbeschraenkbarkeitBefugnisse.weisungBindend .nein true true = .offen ∧
    weisung90 .offen true = .offen ∧ weisung90 .ja false = .nichtGeregelt := by decide

/-- **§ 90 Abs 3 und Abweichung von `GmbHG.Stammeinlagen61` (§ 63 Abs 2):** Erforderlich 10 000, ausgeschrieben 10 000, ein Gesellschafter mit der Hälfte der Einzahlungen soll 5 000 leisten: zulässig (‚nicht geregelt‘); 6 000: `ausgeschlossen`, auch wenn § 63 bei anderer Bestimmung des Vertrags nichts sagt; ausgeschrieben 12 000 bei erforderlichen 10 000: `ausgeschlossen`. Keine Einzahlungen: `none`. -/
theorem ausschreibung90_und_63 :
    ausschreibung90 10000 10000 50 100 5000 = some .nichtGeregelt ∧
    ausschreibung90 10000 10000 50 100 6000 = some .ausgeschlossen ∧
    Stammeinlagen61.einforderungImVerhaeltnis63 true 50 100 10000 6000 = some .nichtGeregelt ∧
    ausschreibung90 10000 12000 50 100 6000 = some .ausgeschlossen ∧
    ausschreibung90 10000 10000 0 0 0 = none := by decide

/-- **Abgleich mit `GmbHG.Vertragsaenderung49` (§ 90 Abs 4 und § 50 Abs 1, für alle Stimmenzahlen):** Die Veräußerung als Ganzes ist genau dann nicht ausgeschlossen, wenn die Mehrheit einer Vertragsänderung ohne Vertragsbestimmung erreicht ist. -/
theorem veraeusserung90_wie_50 (ja nein enthaltungen : Nat) :
    veraeusserung90 ja nein enthaltungen =
      notwendigeBedingung (Vertragsaenderung49.mehrheitErreicht50 .sonstige none ja nein enthaltungen) := by
  simp [veraeusserung90, Vertragsaenderung49.mehrheitErreicht50, Vertragsaenderung49.erforderlicheMehrheitNach50]

/-- **§ 90 Abs 4 (RS0119054):** 3 zu 1: ‚nicht geregelt‘; 2 zu 1: `ausgeschlossen`. -/
theorem veraeusserung90_beispiele :
    veraeusserung90 3 1 0 = .nichtGeregelt ∧ veraeusserung90 2 1 0 = .ausgeschlossen := by decide

/-- **§ 91 Abs 1 Satz 1 und 2 mit § 211 Abs 1 AktG:** Den Corporate-Governance-Bericht verlangt § 211 Abs 1 AktG ‚gegebenenfalls‘, § 91 nicht; die übrigen Unterlagen in beiden gleich. -/
theorem aufstellung91_und_211 (u : Unterlage91) :
    (u ≠ .corporateGovernanceBericht → aufstellung91 u = aufstellungAktG211_91 u) ∧
    aufstellung91 .corporateGovernanceBericht = .nichtGeregelt ∧
    aufstellungAktG211_91 .corporateGovernanceBericht = .offen ∧
    verweis91 .abs1ErsterTeil = .nichtGeregelt := by
  refine ⟨?_, rfl, rfl, rfl⟩
  cases u <;> simp [aufstellung91, aufstellungAktG211_91]

/-- **§ 91 Abs 1 Satz 2 mit § 211 Abs 1 letzter Halbsatz AktG:** Liquidation ab 1. 7. 2026: ohne Beibehaltung endet das erste Geschäftsjahr am 30. 6. 2027, bei Beibehaltung am bisherigen Stichtag 31. 12. 2026. -/
theorem ersterSchluss91_beispiele :
    ersterSchluss91 (kt 2026 7 1) none = ⟨2027, 6, 30⟩ ∧
    ersterSchluss91 (kt 2026 7 1) (some (kt 2026 12 31)) = ⟨2026, 12, 31⟩ := by decide +kernel

/-- **§ 211 Abs 2 bis 5 AktG über § 91:** Die Gesellschafter beschließen über Bilanzen und Entlastung; Wertansätze und Gliederung des UGB gelten nicht, die Prüfung auf Anordnung; die Bücher gelten; für den Lagebericht gelten die Vorschriften des Abs 2 Satz 2, die Wertansätze nennt der Text für ihn nicht. -/
theorem ugbVorschrift91_beispiele :
    beschlussGegenstand91 .entlastungDerLiquidatoren = .besteht ∧ beschlussGegenstand91 .anderer = .nichtGeregelt ∧
    ugbVorschrift91 .jahresabschluss .wertansaetze false = .ausgeschlossen ∧
    ugbVorschrift91 .jahresabschluss .gliederung true = .ausgeschlossen ∧
    ugbVorschrift91 .jahresabschluss .pruefung false = .ausgeschlossen ∧
    ugbVorschrift91 .jahresabschluss .pruefung true = .besteht ∧
    ugbVorschrift91 .jahresabschluss .buecher false = .besteht ∧
    ugbVorschrift91 .jahresabschluss .jahresabschlussVorschriften false = .besteht ∧
    ugbVorschrift91 .jahresabschluss .andere false = .nichtGeregelt ∧
    ugbVorschrift91 .lagebericht .wertansaetze false = .nichtGeregelt ∧
    ugbVorschrift91 .lagebericht .jahresabschlussVorschriften false = .besteht ∧
    ugbVorschrift91 .corporateGovernanceBericht .jahresabschlussVorschriften false = .nichtGeregelt := by decide

/-- **§ 211 Abs 5 AktG über § 91 (für alle Vorschriften):** Für die Eröffnungsbilanz gilt dasselbe wie für den Jahresabschluss. -/
theorem eroeffnungsbilanz91_wie_jahresabschluss (v : VorschriftUgb91) (p : Bool) :
    ugbVorschrift91 .eroeffnungsbilanz v p = ugbVorschrift91 .jahresabschluss v p := by
  simp [ugbVorschrift91, verweis91, Nachschuesse72.anwenden73]

/-- **§ 211 Abs 3 Satz 2 AktG über § 91 und Abweichung von `GmbHG.Minderheitsrechte45` (§ 45):** 6 % des Stammkapitals reichen für die Prüfung, für die Sonderprüfung nicht; genau 5 % reichen, 4,8 % und 4 % nicht; genau 350 000 Euro reichen, ein Cent weniger nicht; alle Stammeinlagen reichen; ohne Antrag ‚nicht geregelt‘; Stammkapital null `none`. -/
theorem pruefung91_und_45 :
    pruefung91 true 600000 10000000 .ja = some .besteht ∧
    Minderheitsrechte45.minderheitErreicht45 600000 10000000 = some false ∧
    pruefung91 true 400000 10000000 .ja = some .nichtGeregelt ∧
    pruefung91 true 35000000 1000000000 .ja = some .besteht ∧
    pruefung91 true 34999999 1000000000 .ja = some .nichtGeregelt ∧
    pruefung91 true 480000 10000000 .ja = some .nichtGeregelt ∧
    pruefung91 true 500000 10000000 .ja = some .besteht ∧
    pruefung91 true 100 100 .ja = some .besteht ∧
    pruefung91 true 500000 10000000 .offen = some .offen ∧
    pruefung91 false 600000 10000000 .ja = some .nichtGeregelt ∧
    pruefung91 true 0 0 .ja = none := by decide

/-- **§ 91 Abs 1 Satz 3 und 4 (RS0114311):** Ohne vertragliche Blätter genügt die Wiener Zeitung; mit ihnen in einem allein `offen`; ohne Aufforderung `nein`. Bekannte Gläubiger sind unmittelbar aufzufordern. -/
theorem veroeffentlicht91_beispiele :
    veroeffentlicht91 true true false false = .ja ∧ veroeffentlicht91 true false false false = .nein ∧
    veroeffentlicht91 true true true false = .offen ∧ veroeffentlicht91 true false true true = .offen ∧
    veroeffentlicht91 true true true true = .ja ∧ veroeffentlicht91 true false true false = .nein ∧
    veroeffentlicht91 false true false false = .nein ∧
    unmittelbar91 true = .besteht ∧ unmittelbar91 false = .nichtGeregelt := by decide

/-- **§ 91 Abs 2:** Fällige Schulden werden befriedigt; nicht erhobene, nicht fällige, streitige und schwebende zurückbehalten. -/
theorem zurueckbehaltung91_beispiele :
    zurueckbehaltung91 .faelligUnstreitig = .befriedigen ∧ zurueckbehaltung91 .nichtErhoben = .zurueckbehalten ∧
    zurueckbehaltung91 .nichtFaellig = .zurueckbehalten ∧ zurueckbehaltung91 .streitig = .zurueckbehalten ∧
    zurueckbehaltung91 .schwebend = .zurueckbehalten := by decide

/-- **§ 91 Abs 3 Satz 1, Ende am Feiertag:** Veröffentlichung am 8. 9. 2026; die drei Monate enden am Feiertag 8. 12. (Rahmen bis 9. 12.). Verteilung am 8. 12. `ausgeschlossen`, am 9. 12. `offen`, am 10. 12. zulässig (‚nicht geregelt‘), wenn die Schulden berichtigt und sichergestellt sind; sonst `ausgeschlossen`. Ohne Veröffentlichung `ausgeschlossen`; vor ihr `none`; am Tag der Veröffentlichung `ausgeschlossen`. -/
theorem verteilung91_feiertag :
    sperrfristEnde91 (argKalender .offen) (kt 2026 9 8) = .offen (tagNr 2026 12 8) (tagNr 2026 12 9) ∧
    verteilung91 (argKalender .offen) (some (kt 2026 9 8)) (kt 2026 12 8) .ja = some .ausgeschlossen ∧
    verteilung91 (argKalender .offen) (some (kt 2026 9 8)) (kt 2026 12 9) .ja = some .offen ∧
    verteilung91 (argKalender .offen) (some (kt 2026 9 8)) (kt 2026 12 10) .ja = some .nichtGeregelt ∧
    verteilung91 (argKalender .offen) (some (kt 2026 9 8)) (kt 2026 12 10) .nein = some .ausgeschlossen ∧
    verteilung91 (argKalender .offen) (some (kt 2026 9 8)) (kt 2026 12 10) .offen = some .offen ∧
    verteilung91 (argKalender .offen) none (kt 2026 12 10) .ja = some .ausgeschlossen ∧
    verteilung91 (argKalender .offen) (some (kt 2026 9 8)) (kt 2026 9 7) .ja = none ∧
    verteilung91 (argKalender .offen) (some (kt 2026 9 8)) (kt 2026 9 8) .ja = some .ausgeschlossen := by
  decide +kernel

/-- **§ 91 Abs 3 Satz 1, Lesarten:** Nach Ablauf der Frist (10. 12. 2026) mit nicht berichtigten Schulden: als Bedingung `ausgeschlossen`, als Objekt der Verteilung ‚nicht geregelt‘; bei berichtigten Schulden in beiden ‚nicht geregelt‘; vor Ablauf in beiden `ausgeschlossen`. -/
theorem verteilung91_lesarten :
    verteilungNach91 .bedingung (argKalender .offen) (some (kt 2026 9 8)) (kt 2026 12 10) .nein = some .ausgeschlossen ∧
    verteilungNach91 .objekt (argKalender .offen) (some (kt 2026 9 8)) (kt 2026 12 10) .nein = some .nichtGeregelt ∧
    verteilungNach91 .objekt (argKalender .offen) (some (kt 2026 9 8)) (kt 2026 12 10) .ja = some .nichtGeregelt ∧
    verteilungNach91 .objekt (argKalender .offen) (some (kt 2026 9 8)) (kt 2026 12 8) .nein = some .ausgeschlossen ∧
    verteilungNach91 .objekt (argKalender .offen) (some (kt 2026 9 8)) (kt 2026 12 9) .nein = some .offen ∧
    verteilungNach91 .objekt (argKalender .offen) none (kt 2026 12 10) .ja = some .ausgeschlossen ∧
    verteilungNach91 .objekt (argKalender .offen) (some (kt 2026 9 8)) (kt 2026 9 7) .ja = none := by
  decide +kernel

/-- **§ 91 Abs 3 Satz 2 und Abs 4:** 1 000 zu verteilen, ein Viertel eingezahlt: 250 `besteht`, 251 `ausgeschlossen`. Erlag nicht behobener Beträge vor Beendigung `besteht`. -/
theorem anteil91_beispiele :
    anteil91 false 1000 25 100 250 = some .besteht ∧ anteil91 false 1000 25 100 251 = some .ausgeschlossen ∧
    anteil91 true 1000 25 100 900 = some .nichtGeregelt ∧ anteil91 false 1000 0 0 1 = none ∧
    erlag91 100 false = .besteht ∧ erlag91 0 false = .nichtGeregelt ∧ erlag91 100 true = .nichtGeregelt := by decide

/-- **Spannung (RW0001068):** Mit Nachweis der Entlastung, ohne Erklärung der Liquidatoren: nach dem Wortlaut belegt, nach dem OLG Wien nicht. Vor der Beendigung keine Pflicht. -/
theorem ansuchen93_sichten :
    ansuchen93 .wortlaut .ja true false = (.besteht, .ja) ∧
    ansuchen93 .olgWien .ja true false = (.besteht, .nein) ∧
    ansuchen93 .olgWien .ja true true = (.besteht, .ja) ∧
    ansuchen93 .wortlaut .nein true true = (.nichtGeregelt, .ja) ∧
    ansuchen93 .wortlaut .offen false false = (.offen, .nein) := by decide

/-- **RS0050186, RS0060028:** Nach der Löschung besteht die Gesellschaft fort, solange Aktivvermögen vorhanden ist; der Liquidator ist nicht mehr im Amt. -/
theorem fortbestand93_beispiele :
    fortbestand93 false .nein = .ja ∧ fortbestand93 true .ja = .ja ∧ fortbestand93 true .nein = .nein ∧
    liquidatorImAmt93 true false = .ja ∧ liquidatorImAmt93 true true = .nein ∧ liquidatorImAmt93 false false = .nein := by decide

/-- **§ 93 Abs 3 Satz 1, Ende am Samstag und Freitag:** Liquidation am 4. 5. 2026 beendet: Ende Samstag, 31. 12. 2033, im Rahmen bis Montag, 2. 1. 2034 (1. 1. Feiertag); am 31. 12. 2033 aufzubewahren, am 1. 1. 2034 `offen`, am 3. 1. 2034 nicht mehr. Beendet 2025: Ende Freitag, 31. 12. 2032. Vor der Beendigung `none`, am Tag der Beendigung aufzubewahren. -/
theorem aufbewahrung93_rahmen :
    aufbewahrungEnde93 (argKalender .offen) (kt 2026 5 4) = .offen (tagNr 2033 12 31) (tagNr 2034 1 2) ∧
    aufbewahrung93 (argKalender .offen) (kt 2026 5 4) (kt 2033 12 31) = some .besteht ∧
    aufbewahrung93 (argKalender .offen) (kt 2026 5 4) (kt 2034 1 1) = some .offen ∧
    aufbewahrung93 (argKalender .offen) (kt 2026 5 4) (kt 2034 1 3) = some .nichtGeregelt ∧
    aufbewahrungEnde93 (argKalender .offen) (kt 2025 3 1) = .am (tagNr 2032 12 31) ∧
    aufbewahrung93 (argKalender .offen) (kt 2026 5 4) (kt 2026 5 3) = none ∧
    aufbewahrung93 (argKalender .offen) (kt 2026 5 4) (kt 2026 5 4) = some .besteht := by
  decide +kernel

/-- **Abgleich mit `UGB.AnmeldungErloeschensEinsichtsrecht` (§ 93 Abs 3 Satz 2 und § 157 Abs 2 UGB, für alle Eingaben):** Das Gericht bestimmt den Verwahrer genau dann, wenn die Beteiligten ihn nicht bestimmt haben. -/
theorem verwahrer93_wie_157 (v b : Bool) (w : UGB.AnmeldungErloeschensEinsichtsrecht.Verwahrer) :
    (verwahrer93 v b = .handelsgericht ↔
      (UGB.AnmeldungErloeschensEinsichtsrecht.verwahrung (v || b) w).bestimmung = .gerichtDesSitzes) := by
  cases v <;> cases b <;> simp [verwahrer93, UGB.AnmeldungErloeschensEinsichtsrecht.verwahrung]

/-- **Abgleich mit `UGB.AnmeldungErloeschensEinsichtsrecht` (§ 93 Abs 4 und § 157 Abs 3 UGB):** Gesellschafter und Rechtsnachfolger (Erben) haben das Recht in beiden Fällen. Abweichung: Gläubiger mit Ermächtigung des Gerichts nach § 93 Abs 4 Satz 2; § 157 UGB nennt sie nicht (`offen`). -/
theorem einsicht93_und_157 :
    einsicht93 .gesellschafter false = .besteht ∧
    UGB.AnmeldungErloeschensEinsichtsrecht.einsichtsrecht .gesellschafter = .ja ∧
    einsicht93 .rechtsnachfolger false = .besteht ∧
    UGB.AnmeldungErloeschensEinsichtsrecht.einsichtsrecht .erbeEinesGesellschafters = .ja ∧
    einsicht93 .glaeubiger true = .besteht ∧ einsicht93 .glaeubiger false = .nichtGeregelt ∧
    UGB.AnmeldungErloeschensEinsichtsrecht.einsichtsrecht .sonstiger = .offen ∧
    einsicht93 .sonstiger true = .nichtGeregelt := by decide

/-- **Spannung (RS0118726):** Gegen den Verwahrer besteht das Recht; gegen den letzten Liquidator nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `ausgeschlossen`. -/
theorem einsicht93_gegenueber :
    einsichtGegen93 .wortlaut .verwahrer = .besteht ∧ einsichtGegen93 .rechtsprechung .verwahrer = .besteht ∧
    einsichtGegen93 .wortlaut .letzterLiquidator = .nichtGeregelt ∧
    einsichtGegen93 .rechtsprechung .letzterLiquidator = .ausgeschlossen := by decide

/-- **§ 93 Abs 5:** Mit Antrag und Vermögen `besteht`; ohne Vermögen ‚nicht geregelt‘; offen `offen`; ohne Antrag ‚nicht geregelt‘. -/
theorem nachtragsliquidation93_beispiele :
    nachtragsliquidation93 true .ja = .besteht ∧ nachtragsliquidation93 true .nein = .nichtGeregelt ∧
    nachtragsliquidation93 true .offen = .offen ∧ nachtragsliquidation93 false .ja = .nichtGeregelt := by decide

/-- **§ 94 Abs 2:** Bei angeordneter Einstellung ernennt ausschließlich das Gericht; Vertrag, Beschluss und geborene Geschäftsführer sind ausgeschlossen; der vom Gericht ernannte Aufsichtsrat übernimmt auch die Beschlussfassung der Gesellschafter. Ohne Anordnung ‚nicht geregelt‘ und bisherige Organe. -/
theorem ernennung94_beispiele :
    ernennung94 true .handelsgericht = .besteht ∧ ernennung94 true .vertragOderBeschluss = .ausgeschlossen ∧
    ernennung94 true .geboreneGeschaeftsfuehrer = .ausgeschlossen ∧ ernennung94 false .vertragOderBeschluss = .nichtGeregelt ∧
    zustaendig94 true = .vomGerichtErnannterAufsichtsrat ∧
    zustaendig94 false = .bisherigesOrgan := by decide

/-- **Abgleich mit `GmbHG.Aufloesung84` (§ 94 Abs 3 und § 86 Abs 1, für alle Wertungen):** Bei einer aus anderem Grund aufgelösten Gesellschaft kann die Einstellung genau aus den Gründen verfügt werden, aus denen die Auflösung verfügt werden kann. -/
theorem einstellung94_wie_86 (v p s m : Wertung) :
    einstellung94 true v p s m = Aufloesung84.verfuegung86 v p s m ∧ einstellung94 false v p s m = .nichtGeregelt := by
  simp [einstellung94, Aufloesung84.verfuegung86]

end AustrianLawLean.GmbHG.Liquidation89
