import AustrianLawLean.AVG.Fristen
import AustrianLawLean.BPGG.Entscheidungstraeger
import AustrianLawLean.BPGG.Pflegegeld
import AustrianLawLean.Grundlagen.Wertung

/-!
# Anspruchsübergang auf Bund und Träger, Schadenersatz, Auszahlung, Familienhospizkarenz und Tod des Anspruchsberechtigten (§§ 14a, 15, 16, 17, 18a, 19 BPGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, BPGG (Gesetzesnummer `10008859`): § 14a (`NOR40130112`), § 15 (`NOR12107010`), § 16 (`NOR40205188`), § 17 (`NOR40154074`), § 18a (`NOR40277592`), § 19 (`NOR12107014`).

Das Modul erfasst, wie das Pflegegeld zu Dritten wandert oder ausgezahlt wird: der Übergang des Anspruchs auf eine anrechenbare Leistung auf den Bund oder Sozialversicherungsträger (§ 14a), der Übergang von Schadenersatzansprüchen (§ 16), die Auszahlungsart je Personenkreis (§ 17), die Auszahlung bei Familienhospizkarenz mit Vorschüssen (§ 18a) und die Berechtigten beim Tod des Pflegebedürftigen (§ 19). Der Anspruchsübergang auf den Kostenträger bei Heimpflege (§ 13) steht in `AustrianLawLean.BPGG.AnrechnungRuhenRueckforderung`, Stufen und Beträge in `AustrianLawLean.BPGG.Pflegegeld`. Fristen rechnen nach den Bausteinen der AVG-Fristen (`AustrianLawLean.AVG.Fristen`).

Zitate:
* **§ 14a BPGG:**
  * § 14a Abs 1 Satz 1: „Hat ein Entscheidungsträger für einen Zeitraum ein Pflegegeld gewährt, in dem der Pflegebedürftige einen Anspruch auf eine nach bundesgesetzlichen Vorschriften gewährte und gemäß § 7 anrechenbare Geldleistung hat, so geht der Anspruch auf diese wegen Pflegebedürftigkeit gewährte Leistung auf den Bund oder den Träger der Sozialversicherung über, wenn der Entscheidungsträger den Anspruchsübergang innerhalb der im Abs. 2 bestimmten Frist geltend gemacht hat.“
  * § 14a Abs 1 Satz 2: „Der Anspruch geht in Höhe des Betrages über, der sich auf Grund der durch die Anrechnung der pflegebezogenen Geldleistung bedingten Minderung oder Einstellung des Pflegegeldes ergibt, jedoch nur bis zur Höhe des nachzuzahlenden Betrages.“
  * § 14a Abs 2 Satz 1: „Die für die Gewährung einer gemäß § 7 anrechenbaren Geldleistung zuständigen Behörden haben die Anspruchswerber bei Einleitung des Verfahrens zu befragen, ob sie auch ein Pflegegeld nach diesem Bundesgesetz beziehen oder beantragt haben; zutreffendenfalls haben sie den zuständigen Entscheidungsträger von der Einleitung des Verfahrens unverzüglich zu verständigen.“
  * § 14a Abs 2 Satz 2: „Der Entscheidungsträger hat innerhalb von vier Wochen nach Einlangen dieser Verständigung den Übergang des Anspruches dem Grunde nach geltend zu machen.“
  * § 14a Abs 3: „Hat die Pensionsversicherungsanstalt in Fällen des § 3a für einen Zeitraum Pflegegeld gewährt, in dem auf Grund der Rangordnung des § 6 ein anderer Entscheidungsträger für die Leistung des Pflegegeldes zuständig ist, so geht dieser Anspruch auf die Pensionsversicherungsanstalt über; Abs. 2 ist sinngemäß anzuwenden.“
* **§ 15 BPGG:**
  * § 15: „Die Exekutionsordnung, RGBl. Nr. 79/1896, regelt, inwieweit Pflegegelder nach diesem Bundesgesetz verpfändet und gepfändet werden können.“
* **§ 16 BPGG:**
  * § 16 Abs 1 Satz 1: „Kann ein Bezieher von Pflegegeld den Ersatz des Schadens, der ihm durch einen Unfall oder ein sonstiges Ereignis entstanden ist, auf Grund anderer Rechtsvorschriften beanspruchen, so geht dieser Anspruch insoweit auf den Bund oder den Träger der Sozialversicherung über, als dieser aus diesem Anlaß Pflegegeld zu leisten hat.“
  * § 16 Abs 1 Satz 2: „Dies gilt nicht für den Anspruch auf Schmerzengeld.“
  * § 16 Abs 2 Satz 1: „Der Entscheidungsträger hat Ersatzbeträge, die der Ersatzpflichtige dem Bezieher von Pflegegeld in Unkenntnis des Anspruchsüberganges gemäß Abs. 1 geleistet hat, auf das Pflegegeld anzurechnen.“
  * § 16 Abs 2 Satz 2: „Im Ausmaß der Anrechnung erlischt der auf den Bund oder Träger der Sozialversicherung übergegangene Ersatzanspruch gegen den Ersatzpflichtigen.“
  * § 16 Abs 3: „§ 332 Abs. 3, 5 und 6, §§ 333 bis 335 ASVG, § 190 Abs. 3 GSVG, § 3 FSVG, § 178 Abs. 3 BSVG, § 125 Abs. 3 und 4 B-KUVG sowie § 94 Abs. 3 und 4 HVG sind anzuwenden.“
  * § 16 Abs 4: „Der Bezieher von Pflegegeld oder sein gesetzlicher Vertreter (§ 1034 ABGB), zu dessen Wirkungsbereich die Empfangnahme von Pflegegeld gehört, ist verpflichtet, dem Entscheidungsträger über alle für die Prüfung bzw. Durchsetzung von Ansprüchen nach den Abs. 1 bis 3 maßgebenden Umstände binnen vier Wochen wahrheitsgemäß Auskunft zu erteilen.“
  * § 16 Abs 5: „Zur Entscheidung von Streitigkeiten betreffend Schadenersatz sind die ordentlichen Gerichte berufen.“
* **§ 17 BPGG:**
  * § 17 Abs 1: „Bezüglich der Auszahlung des Pflegegeldes gelten, soweit dieses Bundesgesetz nichts anderes bestimmt, die beim jeweiligen Entscheidungsträger in Vollziehung der im § 3 genannten Normen anzuwendenden Bestimmungen.“
  * § 17 Abs 2: „Abweichend von Abs. 1 wird das Pflegegeld für Personen gemäß § 3 Abs. 1 Z 4 lit. j und l jeweils monatlich im Nachhinein ausbezahlt.“
  * § 17 Abs 3: „Das Pflegegeld für Anspruchsberechtigte gemäß § 3 Abs. 1 Z 1 lit. e und g, Z 5, Z 6 und Z 8 sowie § 3a wird monatlich im Nachhinein am Ersten des Folgemonats ausbezahlt; § 104 Abs. 2 ASVG ist sinngemäß anzuwenden.“
* **§ 18a BPGG:**
  * § 18a Abs 1 Satz 1: „Personen, die zum Zwecke der Sterbebegleitung eines nahen Angehörigen oder der Begleitung von schwerst erkrankten Kindern (Wahl- oder Pflegekindern) eine Familienhospizkarenz“
  * § 18a Abs 1 Z 1: „gemäß §§ 14a oder 14b des Arbeitsvertragsrechts-Anpassungsgesetzes (AVRAG), BGBl. Nr. 459/1993, gegen gänzlichen Entfall des Arbeitsentgeltes oder“
  * § 18a Abs 1 Z 2: „gemäß § 32 des Arbeitslosenversicherungsgesetzes 1977, BGBl. Nr. 609, oder“
  * § 18a Abs 1 Z 3: „nach gleichartigen bundes- oder landesgesetzlichen Regelungen gegen gänzlichen Entfall der Bezüge“
  * § 18a Abs 1 Schlussteil: „in Anspruch nehmen, ist auf Antrag des Pflegebedürftigen das Pflegegeld auszuzahlen, sofern keine stationäre Pflege in einer der in § 13 Abs. 1 Z 1 bis 5 genannten Einrichtungen vorliegt.“
  * § 18a Abs 2 Satz 1: „Die Inanspruchnahme der Familienhospizkarenz ist zu bescheinigen.“
  * § 18a Abs 2 Satz 2: „Die Änderung der Auszahlung ist mit dem auf die Antragstellung auf geänderte Auszahlung folgenden Monat durchzuführen, frühestens jedoch mit dem Monat, in dem die Familienhospizkarenz beginnt.“
  * § 18a Abs 2 Satz 3: „Das Pflegegeld ist ab dem Monat, der auf das Ende der Familienhospizkarenz folgt, wieder nach den Vorschriften des § 18 auszuzahlen.“
  * § 18a Abs 3 Satz 1: „In den Fällen der Familienhospizkarenz gemäß Abs. 1 sind vor Abschluss des Verfahrens auf Gewährung oder Erhöhung des Pflegegeldes auf Antrag des Pflegebedürftigen Vorschüsse mindestens in Höhe des Pflegegeldes der Stufe 3 zu gewähren; sollte bereits ein Pflegegeld mindestens in Höhe der Stufe 3 rechtskräftig zuerkannt sein, sind Vorschüsse mindestens in Höhe des Pflegegeldes der Stufe 4 zu gewähren.“
  * § 18a Abs 3 Satz 2: „Ein bereits rechtskräftig zuerkanntes Pflegegeld und die gemäß § 7 anrechenbaren Geldleistungen sind bei der Berechnung des Vorschusses zu berücksichtigen.“
  * § 18a Abs 3 Satz 3: „Diese Vorschüsse sind ab dem Monat zu gewähren, in dem der Antrag gestellt wurde, frühestens jedoch mit dem Monat, in dem die Familienhospizkarenz beginnt.“
  * § 18a Abs 3 Satz 4: „Die Vorschüsse sind auf das gebührende Pflegegeld anzurechnen.“
  * § 18a Abs 3 Satz 5: „Bei der Auszahlung dieser Vorschüsse ist Abs. 1 anzuwenden.“
  * § 18a Abs 4: „Bescheide über die Änderung der Auszahlung des Pflegegeldes oder die Vorschüsse sind nur dann zu erlassen, wenn dies vom Pflegebedürftigen binnen vier Wochen verlangt wird.“
  * § 18a Abs 5 Satz 1: „§ 19 ist mit der Maßgabe anzuwenden, dass die im Abs. 1 genannten Personen zum Bezug des Pflegegeldes und zur Fortsetzung des Verfahrens vorrangig berechtigt sind.“
  * § 18a Abs 5 Satz 2: „§ 47 Abs. 4 und § 48c Abs. 8 sind nicht anzuwenden.“
* **§ 19 BPGG:**
  * § 19 Abs 1 Satz 1: „Ist im Zeitpunkt des Todes der pflegebedürftigen Person eine fällige Geldleistung noch nicht ausgezahlt, so sind, sofern in diesem Bundesgesetz nichts anderes bestimmt ist, auf Antrag in folgender Rangordnung bezugsberechtigt:“
  * § 19 Abs 1 Z 1: „die Person, die den Pflegebedürftigen in dem Zeitraum, für den die fällige Geldleistung gebührt, überwiegend und ohne angemessenes Entgelt gepflegt hat;“
  * § 19 Abs 1 Z 2: „die Person, die für den Zeitraum, für den die fällige Geldleistung gebührt, überwiegend für die Pflege aufgekommen ist.“
  * § 19 Abs 1 Schlussteil: „Liegt ein Überwiegen im Sinne der Z 1 oder 2 nicht vor, besteht die Bezugsberechtigung zu gleichen Teilen.“
  * § 19 Abs 2: „Wird innerhalb von sechs Monaten nach dem Tod der pflegebedürftigen Person von bezugsberechtigten Personen gemäß Abs. 1 kein Antrag auf Auszahlung gestellt oder sind keine solchen Personen vorhanden, fällt die noch nicht ausgezahlte Geldleistung in den Nachlaß.“
  * § 19 Abs 3 Satz 1: „Ist im Zeitpunkt des Todes des Anspruchswerbers oder Anspruchsberechtigten ein Verfahren auf Gewährung oder Neubemessung des Pflegegeldes noch nicht abgeschlossen, sind die im Abs. 1 genannten Personen in der dort festgelegten Rangordnung auf Antrag zur Fortsetzung des Verfahrens berechtigt.“
  * § 19 Abs 3 Satz 2: „Wird von diesen Personen innerhalb von sechs Monaten nach dem Tod des Anspruchswerbers oder Anspruchsberechtigten kein Antrag auf Fortsetzung gestellt oder sind keine zur Fortsetzung berechtigten Personen vorhanden, sind hiezu die Verlassenschaft nach dem Verstorbenen beziehungsweise dessen Erben berechtigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 14a: 0, § 15: 0, § 16: 6, § 17: 3, § 18a: 0, § 19: 15 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* Zu § 16:
* § 16, OGH **RS0133405** (`ECLI:AT:OGH0002:2020:RS0133405`, 2Ob67/20x; 2020-08-06): »Bei unfallbedingter Erhöhung eines schon zuvor bezogenen Pflegegelds tritt die Legalzession nach § 16 BPGG nur im Umfang der Erhöhung ein.« Einordnung: Der übergehende Anspruch ist im Modell nach oben durch das aus dem Anlass geleistete Pflegegeld begrenzt (`uebergangSchadenersatz`); bei Erhöhung eines schon bezogenen Pflegegeldes geht nur der Erhöhungsbetrag über, das gibt der Aufrufer als `pflegegeldAusAnlass` vor.
* § 16, OGH **RS0045190** (`ECLI:AT:OGH0002:1979:RS0045190`, 8Ob236/79; 2Ob71/82; 8Ob217/82; 8Ob32/85; 2Ob70/88; 2Ob158/88; 2Ob24/93; 2Ob242/03g; 2Ob48/05f; 2Ob69/06w; 2Ob268/06k; 2Ob256/06w; 2Ob190/07s; 2Ob226/07k; 2Ob172/08w; 2Ob12/09t; 2Ob6/13s; 7Ob89/14k; 2Ob53/17h; 7Ob77/17z; 2Ob230/18i; 2Ob228/21z; 2022-05-30): »Der Forderungsübergang erfolgt sowohl nach § 1542 RVO (deutscher Rechtsbereich) als nach österreichischem Recht sofort mit der Entstehung des Schadenersatzanspruches.«
* Zu § 19:
* § 19, OGH **RS0107495** (`ECLI:AT:OGH0002:1997:RS0107495`, 10ObS29/97f; 10ObS387/97b; 10ObS187/00y; 2000-10-24): »Als Berechtigte nach $ 19 Abs 1 Z 1 BPGG kommen nur natürliche Personen in Betracht, weil Betreuungsverrichtungen und Hilfsverrichtungen (nach § 1 bzw 2 EinstV) nur von natürlichen Personen durchgeführt werden können.« Einordnung: Im Modell zählt bei Z 1 nur eine natürliche Person (`Person.natuerlich`).
* § 19, OGH **RS0107496** (`ECLI:AT:OGH0002:1997:RS0107496`, 10ObS29/97f; 10ObS387/97b; 10ObS348/98v; 1998-10-20): »Berücksichtigt man den Zweck des Pflegegeldes (vgl § 1 BPGG) und den Wortlaut des § 19 Abs 1 Z 2 BPGG, der keine Einschränkung auf natürliche Personen enthält, so ist anders als nach dem Abs 1 Z 1 hier auch einer juristischen Person, welche pflegebedürftige Mehraufwendungen überwiegend getragen hat, die Berechtigung zum Bezug und damit zur Fortsetzung des Verfahrens einzuräumen (hier: Land als Sozialhilfeträger).« Einordnung: Bei Z 2 zählt auch eine juristische Person (kein Ausschluss im Modell).
* § 19, OGH **RS0108461** (`ECLI:AT:OGH0002:1997:RS0108461`, 10ObS270/97x; 10ObS348/98v; 1998-10-20): »§ 19 Abs 1 Z 2 BPGG stellt nur darauf ab, wer überwiegend für die Kosten der Pflege aufgekommen ist. Ob der Pflegebedürftige in der Lage gewesen wäre, diese Kosten auch aus eigenem Vermögen zu zahlen, steht der materiellen Anspruchsberechtigung desjenigen, der die Kosten tatsächlich gezahlt hat, und damit seiner Legitimation zur Fortsetzung des durch den Tod unterbrochenen Verfahrens nicht entgegen.«
* § 19, OGH **RS0109534** (`ECLI:AT:OGH0002:1998:RS0109534`, 10ObS387/97b; 10ObS187/00y; 2000-10-24): »Bei der Regelung des § 19 BPGG handelt es sich um eine Sondernorm zu den erbrechtlichen Vorschriften des bürgerlichen Rechts. Sind Personen aus dem im Abs 1 umschriebenen Personenkreis vorhanden, ist für die Auszahlung des Pflegegelds an diese Personen keine verlassenschaftsgerichtliche Verfügung erforderlich.«
* § 19, OGH **RS0107431** (`ECLI:AT:OGH0002:1997:RS0107431`, 10ObS56/97a; 10ObS29/97f; 10ObS274/97k; 10ObS384/97m; 10ObS90/98b; 10ObS387/97b; 10ObS210/02h; 2002-07-18): »Verstirbt der (vermeintlich) Pflegebedürftige während eines bereits anhängigen gerichtlichen Verfahrens, ergibt sich die Fortsetzungsberechtigung nicht unmittelbar aus dem Bundespflegegeldgesetz, sondern aus § 76 ASGG. Nach Abs 1 dieser Bestimmung unterbricht der Tod des Klägers das Verfahren an sich in jeder Lage. Die Aufnahmeberechtigung richtet sich in einem solchen Fall nicht nach Abs 2 dieser Bestimmung, sondern nach deren Abs 4, der wiederum auf § 19 Abs 3 BPGG verweist. Damit sind auch im gerichtlichen Pflegegeldverfahren primär die ehemaligen Pflegepersonen, dann die Träger der seinerzeitigen Pflegekosten (jeweils "Überwiegen" vorausgesetzt) und erst danach Nachlaß bzw Erben antragsberechtigt.«

Nicht übernommen: RS0026975, RS0114444, RS0114443, RS0113725 (§ 16, Schadenersatzrecht und Vertragsauslegung ohne Rechenregel für das Modell), RS0107442, RS0106363, RS0107460 (§ 17, Stufen 5 bis 7 und Hauptverbandsrichtlinie: betreffen die Einstufung, in `AustrianLawLean.BPGG.Pflegegeld` und `AustrianLawLean.BPGG.Einstufung`), RS0107497 und RS0111065 (§ 19 und § 13, Legalzession und Kostenträger: stehen bei § 13), RW0000758, RS0112043, RS0112042 (§ 19, Verfahrensfragen der Fortsetzung und der Zurückweisung, im Modell nur als Ergebnis Personen oder Verlassenschaft).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung festgestellt.

## Befunde

* **Übergang nach § 14a nur bei rechtzeitiger Geltendmachung und nur bis zur Minderung (`uebergang14a_beispiele`):** Der Betrag ist die durch die Anrechnung bedingte Minderung oder Einstellung des Pflegegeldes, höchstens der nachzuzahlende Betrag.
* **Schmerzengeld geht nie über (`uebergangSchadenersatz_beispiele`):** Der Ersatzanspruch ohne Schmerzengeld geht höchstens in der Höhe des Pflegegeldes über.
* **Die Auszahlung im Nachhinein am Ersten des Folgemonats gilt für fünf Gruppen, im Nachhinein ohne Stichtag für die Bundesbahn-Pensionisten (`auszahlungsart_beispiele`).**
* **Familienhospiz (§ 18a):** Die Änderung der Auszahlung wirkt ab dem Monat nach dem Antrag, frühestens ab dem Monat des Beginns der Karenz; die Vorschüsse schon ab dem Monat des Antrags (`auszahlungAbMonat_beispiele`).
* **Beim Tod gilt die Rangordnung der Pflegenden vor den Zahlenden (`berechtigte_beispiele`):** Fehlt jede Antragstellung binnen sechs Monaten, fällt die Leistung in den Nachlass.

**Annahmen:**

* **Fristrechnung:** § 24 BPGG erklärt vor den Sozialversicherungsträgern das ASVG (§§ 354, 358 bis 361, 362a bis 367) und nur vor den übrigen Entscheidungsträgern das AVG für anwendbar. Alle Entscheidungsträger des § 22 Abs 1 sind Sozialversicherungsträger, das ASVG ist also der Regelfall. Die Fristfunktionen der §§ 14a, 16, 18a und 19 haben deshalb einen Parameter `Verfahren` (`Entscheidungstraeger.Verfahren`): Im AVG-Zweig rechnen sie nach den AVG-Bausteinen (Wochen: gleicher Wochentag, Monate: gleicher Tag des Monats, danach Verschiebung nach § 33 Abs 2 AVG); im ASVG-Zweig ist das Ergebnis `none` (offen), weil die ASVG-Fristregeln nicht gelesen sind. Ob die Fristen verfahrens- oder materiell-rechtlich sind, ist nicht geprüft. Der Kalender ist ein Parameter.
* **§ 16 Abs 4:** Der Wortlaut nennt keinen Beginn der Vierwochenfrist; das Modell lässt sie mit dem Verlangen des Entscheidungsträgers beginnen.
* **§ 16 Abs 2:** Der Wortlaut nennt keine Obergrenze der Anrechnung; das Modell begrenzt sie mit dem übergegangenen Betrag, damit der übergegangene Ersatzanspruch nicht negativ wird.
* **§ 18a Abs 3 Satz 1 und 2 (Lesart):** Der Wortlaut sagt, ein rechtskräftig zuerkanntes Pflegegeld und die anrechenbaren Geldleistungen seien bei der Berechnung des Vorschusses zu berücksichtigen, nicht wie. Das Modell rechnet den Vorschuss als Unterschied zwischen dem Mindestbetrag (Stufe 3, bei bereits zuerkanntem Pflegegeld mindestens der Stufe 3 die Stufe 4) und dem Betrag, den die Person schon aus zuerkanntem Pflegegeld und anrechenbaren Leistungen bezieht (nie unter null). Eine andere Lesart ist möglich.
* **§ 19 Abs 1:** Wer überwiegend gepflegt hat oder für die Pflege überwiegend aufgekommen ist, ist eine Tatsache, die der Aufrufer liefert; liegt kein Überwiegen vor, teilen die an Pflege oder Kosten Beteiligten zu gleichen Teilen. Wie verteilt wird, wenn nur ein Teil der Berechtigten den Antrag stellt, sagt das Gesetz nicht; das Modell nennt die Antragsteller. Ein bloß Beteiligter ist bei vorliegendem Überwiegen nicht bezugsberechtigt (Abs 1 Schlussteil); stellt nur er den Antrag, fällt die Leistung in den Nachlass (Abs 2). Stellt dagegen nur die Person nach Z 2 den Antrag und die nach Z 1 nicht, sagt § 19 nichts darüber, ob der Nachrang berechtigt wird; das Ergebnis ist ‚offen‘ (`Berechtigte.offen`), ebenso wenn das Überwiegen nach den Eingaben nicht geklärt ist und eine als pflegend bezeichnete Person beantragt hat.
* Beträge und Jahr sind Parameter (`Betraege`); die Beispiele rechnen mit 2026.

## Nicht modelliert

* @nicht-modelliert p14a/abs2/satz1: Pflicht der für die anrechenbare Leistung zuständigen Behörden, Anspruchswerber zu befragen und den Entscheidungsträger zu verständigen; Organisationspflicht Dritter ohne Rechenregel. Die Verständigung ist als Tatsache Beginn der Vierwochenfrist (`geltendmachungEnde`).
* @nicht-modelliert p14a/abs3: Anspruchsübergang auf die Pensionsversicherungsanstalt, wenn sie in Fällen des § 3a für einen Zeitraum Pflegegeld gewährt hat, in dem nach § 6 ein anderer Entscheidungsträger zuständig ist. Der Wortlaut sagt nur „dieser Anspruch“ und nennt keine Obergrenze; ein Betrag lässt sich nicht ableiten, ohne etwas zu erfinden. Die Frist rechnet sinngemäß wie Abs 2 (`geltendmachungEnde`), die Zuständigkeit in `AustrianLawLean.BPGG.Anspruchsberechtigung`.
* @nicht-modelliert p15/t1: Verweis auf die Exekutionsordnung, die regelt, inwieweit Pflegegelder verpfändet und gepfändet werden können; die Pfändbarkeit steht nicht im BPGG.
* @nicht-modelliert p16/abs3: Verweis auf die Anwendung von § 332 Abs 3, 5 und 6, §§ 333 bis 335 ASVG und der Parallelvorschriften anderer Gesetze (Haftungsprivilegien und Regress); diese Vorschriften gehören den genannten Gesetzen.
* @nicht-modelliert p16/abs5: Zuständigkeit der ordentlichen Gerichte für Schadenersatzstreitigkeiten (Rechtswegzuweisung ohne Rechenregel).
* @nicht-modelliert p18a/abs2/satz1: Pflicht, die Inanspruchnahme der Familienhospizkarenz zu bescheinigen; Nachweispflicht ohne Rechenregel. Sie ist als Tatsache `familienhospizkarenz` Eingabe.
* @nicht-modelliert p18a/abs5: Verweis auf § 19 mit der Maßgabe des Vorrangs der in Abs 1 genannten Personen und Ausschluss von § 47 Abs 4 und § 48c Abs 8; die Rangordnung nach dem Tod ist in § 19 modelliert, der Vorrang der Hospizkarenz-Personen hier nicht (die Eingabe `Person` enthält keine Karenzdaten).

## Mutationstest

Lauf mit `python3 tools/mutiere.py` über dieses Modul (16. Dezember 2026): 61 Mutanten, 52 gültig, 51 getötet, 1 überlebt, 9 ungültig. Nachlauf am 22. Dezember 2026 nur für die geänderte Definition `berechtigte`: 6 Mutanten, 5 gültig, 5 getötet, 0 überlebt, 1 ungültig.

* **Überlebende:** Ein Überlebender, gleichwertig: das vertauschte Argument von `min` in `restUebergegangenerAnspruch` (die Funktion `min` ist kommutativ).
* **Sätze ohne brechenden Mutanten:** Keine.
* **Definitionen ohne gültigen Mutanten:** Keine (`berechtigte` ist durch `berechtigte_beispiele` mit mehr als zehn Fällen gedeckt, die Verknüpfung in der Offen-Bedingung mit je einem Fall für Z 2, für eine weitere pflegende natürliche Person und für eine juristische Person).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14a, 15, 16, 17, 18a, 19 BPGG | `uebergang14a_beispiele`, `geltendmachungEnde_beispiele`, `uebergangSchadenersatz_beispiele`, `anrechnung_und_rest`

namespace AustrianLawLean.BPGG.AnspruchsuebergangNachlass

open AustrianLawLean.BPGG.Entscheidungstraeger (Verfahren nachVerfahren)
open AustrianLawLean.AVG.Fristen (Tag Kalender fristEndeWochen fristEndeMonate kalender2026 tagNr)
open AustrianLawLean.BPGG.Pflegegeld (Betraege Stufe betrag betraege2026)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Anspruchsübergang auf Bund und Träger (§ 14a) -/

/-- **§ 14a Abs 1:** Der Anspruch auf die anrechenbare Leistung geht auf den Bund oder Träger über, wenn der Entscheidungsträger den Übergang rechtzeitig
geltend gemacht hat, in Höhe der durch die Anrechnung bedingten Minderung oder Einstellung des Pflegegeldes, höchstens bis zum nachzuzahlenden Betrag (Cent).
@key p14a/abs1/satz1
@key p14a/abs1/satz2 -/
def uebergang14a (geltendGemacht : Bool) (minderung nachzuzahlen : Nat) : Nat :=
  if geltendGemacht then min minderung nachzuzahlen else 0

/-- **§ 14a Abs 2 Satz 2:** Der Entscheidungsträger macht den Übergang dem Grunde nach binnen vier Wochen nach Einlangen der Verständigung geltend; die Frist
endet am gleichen Wochentag, bei freiem Tag am nächsten Werktag (§ 32 Abs 2, § 33 Abs 2 AVG, Annahme).
@key p14a/abs2/satz2 -/
def geltendmachungEnde (v : Verfahren) (k : Kalender) (einlangenVerstaendigung : Tag) : Option Tag :=
  nachVerfahren v (fristEndeWochen k einlangenVerstaendigung 4)

/-- Die Geltendmachung ist rechtzeitig, wenn sie spätestens am Endtag erfolgt. -/
def geltendmachungRechtzeitig (v : Verfahren) (k : Kalender) (einlangenVerstaendigung geltendgemachtAm : Tag) : Option Bool :=
  (geltendmachungEnde v k einlangenVerstaendigung).map fun ende => decide (geltendgemachtAm ≤ ende)

/-! ## Übergang von Schadenersatzansprüchen (§ 16) -/

/-- **§ 16 Abs 1:** Der Schadenersatzanspruch geht auf den Bund oder den Sozialversicherungsträger über, soweit er aus diesem Anlass Pflegegeld zu leisten
hat; nicht aber der Anspruch auf Schmerzengeld. Der übergehende Betrag ist der Ersatzanspruch ohne Schmerzengeld, höchstens das aus dem Anlass geleistete
Pflegegeld (Cent).
@key p16/abs1/satz1
@key p16/abs1/satz2 -/
def uebergangSchadenersatz (ersatzOhneSchmerzengeld pflegegeldAusAnlass : Nat) : Nat := min ersatzOhneSchmerzengeld pflegegeldAusAnlass

/-- **§ 16 Abs 2 Satz 1:** Der Entscheidungsträger rechnet Ersatzbeträge, die der Ersatzpflichtige dem Bezieher in Unkenntnis des Übergangs geleistet hat, auf das
Pflegegeld an (Annahme: höchstens der übergegangene Betrag).
@key p16/abs2/satz1 -/
def angerechneterErsatz (ersatzInUnkenntnis uebergegangen : Nat) : Nat := min ersatzInUnkenntnis uebergegangen

/-- **§ 16 Abs 2 Satz 2:** Im Ausmaß der Anrechnung erlischt der übergegangene Ersatzanspruch gegen den Ersatzpflichtigen; es bleibt der Rest.
@key p16/abs2/satz2 -/
def restUebergegangenerAnspruch (ersatzInUnkenntnis uebergegangen : Nat) : Nat := uebergegangen - angerechneterErsatz ersatzInUnkenntnis uebergegangen

/-- **§ 16 Abs 4:** Auskunft binnen vier Wochen (Beginn mit dem Verlangen des Entscheidungsträgers: Annahme).
@key p16/abs4 -/
def auskunftEnde (v : Verfahren) (k : Kalender) (verlangen : Tag) : Option Tag := nachVerfahren v (fristEndeWochen k verlangen 4)

/-! ## Auszahlung (§ 17) -/

/-- Die Gruppen des § 17 Abs 2 und 3.
@key p17/abs2
@key p17/abs3 -/
inductive Gruppe where
  /-- § 3 Abs 1 Z 4 lit j und l (Bundesbahn-Pensionsordnung 1966, Bundesbahn-Pensionsgesetz). -/
  | bundesbahn
  /-- § 3 Abs 1 Z 1 lit e und g (Notarversicherung, Strafvollzugsgesetz). -/
  | notarOderStrafvollzug
  /-- § 3 Abs 1 Z 5 (Kriegsopferversorgung, Heeresversorgung, Opferfürsorge, Impfschaden). -/
  | z5
  /-- § 3 Abs 1 Z 6 (umgewandelte Renten). -/
  | z6
  /-- § 3 Abs 1 Z 8 (Verbrechensopfer). -/
  | z8
  /-- Pflegegeld nach § 3a. -/
  | para3a
  /-- Jeder andere Personenkreis. -/
  | uebrige
  deriving DecidableEq, Repr

/-- Wann ausgezahlt wird. -/
inductive Auszahlungsart where
  /-- Abs 1: nach den Bestimmungen, die beim jeweiligen Entscheidungsträger gelten. -/
  | nachRegelnDesTraegers
  /-- Abs 2: monatlich im Nachhinein. -/
  | monatlichImNachhinein
  /-- Abs 3: monatlich im Nachhinein am Ersten des Folgemonats (§ 104 Abs 2 ASVG sinngemäß). -/
  | amErstenDesFolgemonats
  deriving DecidableEq, Repr

/-- **§ 17 Abs 1 bis 3:** Bundesbahn-Gruppen im Nachhinein (Abs 2); Notar- und Strafvollzugsgruppe, Z 5, Z 6, Z 8 und § 3a im Nachhinein am Ersten des Folgemonats
(Abs 3); alle anderen nach den Regeln des Entscheidungsträgers (Abs 1).
@key p17/abs1
@key p17/abs2
@key p17/abs3 -/
def auszahlungsart : Gruppe → Auszahlungsart
  | .bundesbahn => .monatlichImNachhinein
  | .notarOderStrafvollzug => .amErstenDesFolgemonats
  | .z5 => .amErstenDesFolgemonats
  | .z6 => .amErstenDesFolgemonats
  | .z8 => .amErstenDesFolgemonats
  | .para3a => .amErstenDesFolgemonats
  | .uebrige => .nachRegelnDesTraegers

/-! ## Familienhospizkarenz (§ 18a) -/

/-- Die Tatsachen zur Familienhospizkarenz. -/
structure Hospizkarenz where
  /-- Nimmt die Person zur Sterbebegleitung oder Begleitung schwerst erkrankter Kinder Familienhospizkarenz nach § 14a oder 14b AVRAG gegen gänzlichen
  Entfall des Arbeitsentgelts, nach § 32 AlVG oder nach gleichartigen Regelungen gegen gänzlichen Entfall der Bezüge in Anspruch? -/
  familienhospizkarenz : Bool
  /-- Antrag des Pflegebedürftigen gestellt? -/
  antrag : Bool
  /-- Liegt stationäre Pflege in einer der in § 13 Abs 1 Z 1 bis 5 genannten Einrichtungen vor? -/
  stationaerNachParagraph13 : Bool
  deriving DecidableEq, Repr

/-- **§ 18a Abs 1:** Das Pflegegeld ist auf Antrag auszuzahlen, wenn Familienhospizkarenz in Anspruch genommen wird und keine stationäre Pflege in einer der
Einrichtungen nach § 13 Abs 1 Z 1 bis 5 vorliegt.
@key p18a/abs1 -/
def auszahlungNachParagraph18a (h : Hospizkarenz) : Bool :=
  h.familienhospizkarenz && h.antrag && !h.stationaerNachParagraph13

/-- **§ 18a Abs 2 Satz 2:** Die geänderte Auszahlung beginnt mit dem Monat nach der Antragstellung, frühestens mit dem Monat, in dem die Karenz beginnt (Monatszähler).
@key p18a/abs2/satz2 -/
def auszahlungAbMonat (antragMonat karenzBeginnMonat : Nat) : Nat := max (antragMonat + 1) karenzBeginnMonat

/-- **§ 18a Abs 2 Satz 3:** Ab dem Monat nach dem Ende der Karenz wird wieder nach § 18 ausgezahlt.
@key p18a/abs2/satz3 -/
def rueckkehrAbMonat (karenzEndeMonat : Nat) : Nat := karenzEndeMonat + 1

/-- **§ 18a Abs 3 Satz 3:** Die Vorschüsse sind ab dem Monat zu gewähren, in dem der Antrag gestellt wurde, frühestens mit dem Monat, in dem die Karenz beginnt.
@key p18a/abs3/satz3 -/
def vorschussAbMonat (antragMonat karenzBeginnMonat : Nat) : Nat := max antragMonat karenzBeginnMonat

/-- **§ 18a Abs 3 Satz 1 und 2:** Der Vorschuss beträgt mindestens das Pflegegeld der Stufe 3; ist schon ein Pflegegeld mindestens der Stufe 3 rechtskräftig
zuerkannt, mindestens das der Stufe 4. Ein zuerkanntes Pflegegeld und anrechenbare Geldleistungen werden berücksichtigt (Lesart: abgezogen, nie unter null).
@key p18a/abs3/satz1
@key p18a/abs3/satz2 -/
def mindestvorschuss (b : Betraege) (zuerkannteStufe : Stufe) (zuerkannt anrechenbar : Nat) : Nat :=
  (if zuerkannteStufe = .s3 || zuerkannteStufe = .s4 || zuerkannteStufe = .s5 || zuerkannteStufe = .s6 || zuerkannteStufe = .s7
    then betrag b .s4 else betrag b .s3) - (zuerkannt + anrechenbar)

/-- **§ 18a Abs 3 Satz 4 und 5:** Die Vorschüsse sind auf das gebührende Pflegegeld anzurechnen; bei der Auszahlung gilt Abs 1. Der Rest in Cent.
@key p18a/abs3/satz4
@key p18a/abs3/satz5 -/
def restNachVorschuss (gebuehrend vorschuss : Nat) : Nat := gebuehrend - vorschuss

/-- **§ 18a Abs 4:** Ein Bescheid über die Änderung der Auszahlung oder die Vorschüsse ergeht nur, wenn ihn der Pflegebedürftige binnen vier Wochen verlangt.
@key p18a/abs4 -/
def bescheidVerlangenEnde (v : Verfahren) (k : Kalender) (zustellungMitteilung : Tag) : Option Tag :=
  nachVerfahren v (fristEndeWochen k zustellungMitteilung 4)

/-! ## Tod des Anspruchsberechtigten (§ 19) -/

/-- Eine Person, die nach dem Tod Bezugsberechtigte sein könnte. -/
structure Person where
  /-- Kennzahl. -/
  id : Nat
  /-- Natürliche Person? (Z 1 nur für natürliche Personen.) -/
  natuerlich : Bool
  /-- Z 1: hat den Pflegebedürftigen im Zeitraum überwiegend und ohne angemessenes Entgelt gepflegt. -/
  pflegteUeberwiegendOhneEntgelt : Bool
  /-- Z 2: ist für den Zeitraum überwiegend für die Pflege aufgekommen. -/
  kamUeberwiegendAuf : Bool
  /-- Hat an der Pflege oder den Kosten mitgewirkt (für gleiche Teile ohne Überwiegen). -/
  beteiligt : Bool
  /-- Hat binnen sechs Monaten nach dem Tod den Antrag gestellt. -/
  antragBinnenSechsMonaten : Bool
  deriving DecidableEq, Repr

/-- Wer ist berechtigt: Personen (mit ihren Kennzahlen) oder, wenn niemand den Antrag stellt oder niemand vorhanden ist, der Nachlass (bei der Auszahlung)
bzw. die Verlassenschaft oder die Erben (bei der Fortsetzung des Verfahrens). -/
inductive Berechtigte where
  /-- Die Personen mit diesen Kennzahlen (bei mehreren zu gleichen Teilen). -/
  | personen (ids : List Nat)
  /-- Offen: Niemand der Rangordnung hat den Antrag gestellt, wohl aber eine Person nach Z 2 (oder eine weitere als Pflegende bezeichnete Person, das Überwiegen ist dann nicht geklärt). -/
  | offen
  /-- Nachlass bzw. Verlassenschaft oder Erben. -/
  | nachlass
  deriving DecidableEq, Repr

/-- Die Bezugsberechtigten nach der Rangordnung des Abs 1, ohne Rücksicht auf den Antrag: Z 1 (überwiegend ohne Entgelt gepflegt, nur natürliche Personen), sonst
Z 2 (überwiegend für die Pflege aufgekommen), sonst zu gleichen Teilen die Beteiligten. Gibt es in einer Stufe mehr als eine Person, liegt kein Überwiegen vor und
alle Beteiligten teilen.
@key p19/abs1 -/
def bezugsberechtigte (ps : List Person) : List Person :=
  let z1 := ps.filter (fun p => p.natuerlich && p.pflegteUeberwiegendOhneEntgelt)
  let z2 := ps.filter (fun p => p.kamUeberwiegendAuf)
  match z1, z2 with
  | [p], _ => [p]
  | [], [p] => [p]
  | _, _ => ps.filter (fun p => p.beteiligt)

/-- **§ 19 Abs 1 und 2:** Auf Antrag sind die Bezugsberechtigten berechtigt; stellt keiner von ihnen binnen sechs Monaten den Antrag oder gibt es keine, fällt die
Leistung in den Nachlass (Abs 1 Schlussteil, Abs 2): Ein bloß Beteiligter ist bei vorliegendem Überwiegen nicht bezugsberechtigt, sein Antrag zählt nicht. Hat aber eine
Person nach Z 2 den Antrag gestellt, während die vorrangige nach Z 1 keinen stellte, entscheidet das Modell die Rangfrage nicht (‚offen‘); ebenso, wenn sich aus den
Eingaben kein geklärtes Überwiegen ergibt, aber eine als pflegend bezeichnete Person beantragt hat. Auch bei der Fortsetzung des Verfahrens (Abs 3) berechtigt, wer in der Rangordnung steht, sonst die Verlassenschaft oder die Erben.
@key p19/abs1
@key p19/abs2
@key p19/abs3 -/
def berechtigte (ps : List Person) : Berechtigte :=
  match (bezugsberechtigte ps).filter (fun p => p.antragBinnenSechsMonaten) with
  | [] =>
    if ps.any (fun p => p.antragBinnenSechsMonaten && (p.kamUeberwiegendAuf || (p.natuerlich && p.pflegteUeberwiegendOhneEntgelt))) then .offen else .nachlass
  | qs => .personen (qs.map (fun p => p.id))

/-- Das Ende der Frist von sechs Monaten nach dem Tod (§ 19 Abs 2 und 3): gleicher Tag des sechsten Folgemonats, bei freiem Tag der nächste Werktag
(Annahme zur Fristrechnung).
@key p19/abs2
@key p19/abs3 -/
def antragEnde (v : Verfahren) (k : Kalender) (tod : AustrianLawLean.AVG.Fristen.Datum) : Option Tag := nachVerfahren v (fristEndeMonate k tod 6)

/-! ## Sätze -/

/-- § 14a: Ohne rechtzeitige Geltendmachung geht nichts über; sonst die Minderung, höchstens der nachzuzahlende Betrag. -/
theorem uebergang14a_beispiele :
    uebergang14a false 5000 8000 = 0 ∧ uebergang14a true 5000 8000 = 5000 ∧ uebergang14a true 9000 8000 = 8000 ∧
    uebergang14a true 0 8000 = 0 := by
  decide

/-- Die Geltendmachung binnen vier Wochen: Einlangen Mittwoch, 2. 12. 2026, Ende Mittwoch, 30. 12. 2026 (rechtzeitig am Endtag, nicht danach); Einlangen Samstag, 2. 5. 2026,
Ende verschoben auf Montag, 1. 6. 2026. -/
theorem geltendmachungEnde_beispiele :
    geltendmachungEnde .avg kalender2026 (tagNr 2026 12 2) = some (tagNr 2026 12 30) ∧
    geltendmachungEnde .avg kalender2026 (tagNr 2026 5 2) = some (tagNr 2026 6 1) ∧
    geltendmachungRechtzeitig .avg kalender2026 (tagNr 2026 12 2) (tagNr 2026 12 30) = some true ∧
    geltendmachungRechtzeitig .avg kalender2026 (tagNr 2026 12 2) (tagNr 2026 12 31) = some false ∧
    geltendmachungEnde .asvg kalender2026 (tagNr 2026 12 2) = none ∧
    geltendmachungRechtzeitig .asvg kalender2026 (tagNr 2026 12 2) (tagNr 2026 12 30) = none := by
  decide +kernel

/-- § 16: Schmerzengeld geht nie über (der Aufrufer rechnet es vorher heraus); der Rest nur bis zum Pflegegeld aus dem Anlass; angerechnete Ersatzbeträge lassen den
übergegangenen Anspruch im selben Ausmaß erlöschen. -/
theorem uebergangSchadenersatz_beispiele :
    uebergangSchadenersatz 100000 59260 = 59260 ∧ uebergangSchadenersatz 20000 59260 = 20000 ∧ uebergangSchadenersatz 0 59260 = 0 ∧
    angerechneterErsatz 10000 59260 = 10000 ∧ angerechneterErsatz 70000 59260 = 59260 ∧
    restUebergegangenerAnspruch 10000 59260 = 49260 ∧ restUebergegangenerAnspruch 70000 59260 = 0 := by
  decide

/-- Das Erlöschen und die Anrechnung hängen zusammen: Angerechnetes und Rest ergeben den übergegangenen Betrag. -/
theorem anrechnung_und_rest (e u : Nat) : angerechneterErsatz e u + restUebergegangenerAnspruch e u = u := by
  unfold restUebergegangenerAnspruch angerechneterErsatz
  omega

/-- Auskunft binnen vier Wochen ab Verlangen am Montag, 2. 11. 2026: Montag, 30. 11. 2026. -/
theorem auskunftEnde_beispiel :
    auskunftEnde .avg kalender2026 (tagNr 2026 11 2) = some (tagNr 2026 11 30) ∧ auskunftEnde .asvg kalender2026 (tagNr 2026 11 2) = none := by
  decide +kernel

/-- § 17: Bundesbahn im Nachhinein; fünf Gruppen am Ersten des Folgemonats; alle anderen nach den Regeln des Trägers. -/
theorem auszahlungsart_beispiele :
    auszahlungsart .bundesbahn = .monatlichImNachhinein ∧ auszahlungsart .notarOderStrafvollzug = .amErstenDesFolgemonats ∧
    auszahlungsart .z5 = .amErstenDesFolgemonats ∧ auszahlungsart .z6 = .amErstenDesFolgemonats ∧
    auszahlungsart .z8 = .amErstenDesFolgemonats ∧ auszahlungsart .para3a = .amErstenDesFolgemonats ∧
    auszahlungsart .uebrige = .nachRegelnDesTraegers := by
  decide

/-- § 18a Abs 1: Ohne Karenz, ohne Antrag oder bei stationärer Pflege nach § 13 keine Auszahlung nach § 18a. -/
theorem auszahlungNachParagraph18a_beispiele :
    auszahlungNachParagraph18a { familienhospizkarenz := true, antrag := true, stationaerNachParagraph13 := false } = true ∧
    auszahlungNachParagraph18a { familienhospizkarenz := false, antrag := true, stationaerNachParagraph13 := false } = false ∧
    auszahlungNachParagraph18a { familienhospizkarenz := true, antrag := false, stationaerNachParagraph13 := false } = false ∧
    auszahlungNachParagraph18a { familienhospizkarenz := true, antrag := true, stationaerNachParagraph13 := true } = false := by
  decide

/-- § 18a Abs 2 und 3: Antrag im März (Monat 3), Beginn der Karenz im Februar: Auszahlung ab April, Vorschuss ab März. Beginnt die Karenz erst im Mai: beide ab Mai.
Die Rückkehr zu § 18 beginnt im Monat nach dem Ende der Karenz. -/
theorem auszahlungAbMonat_beispiele :
    auszahlungAbMonat 3 2 = 4 ∧ vorschussAbMonat 3 2 = 3 ∧ auszahlungAbMonat 3 5 = 5 ∧ vorschussAbMonat 3 5 = 5 ∧
    auszahlungAbMonat 3 4 = 4 ∧ vorschussAbMonat 3 3 = 3 ∧ rueckkehrAbMonat 8 = 9 := by
  decide

/-- § 18a Abs 3: Ohne zuerkanntes Pflegegeld mindestens die Stufe 3 (592,60 Euro); bei zuerkannter Stufe 3 oder höher mindestens die Stufe 4 (888,50 Euro) abzüglich
des Zuerkannten und der anrechenbaren Leistungen (Lesart); bei Stufe 1 oder 2 noch die Stufe 3. -/
theorem mindestvorschuss_beispiele :
    mindestvorschuss betraege2026 .keine 0 0 = 59260 ∧ mindestvorschuss betraege2026 .s1 20620 0 = 38640 ∧
    mindestvorschuss betraege2026 .s2 38030 0 = 21230 ∧ mindestvorschuss betraege2026 .s3 59260 0 = 29590 ∧
    mindestvorschuss betraege2026 .s4 88850 0 = 0 ∧ mindestvorschuss betraege2026 .s3 59260 10000 = 19590 ∧
    mindestvorschuss betraege2026 .keine 0 100000 = 0 ∧ mindestvorschuss betraege2026 .s7 221480 0 = 0 := by
  decide

/-- Ist schon ein Pflegegeld der Stufe 3 bis 7 zuerkannt, beträgt der Mindestvorschuss das Pflegegeld der Stufe 4; sonst das der Stufe 3 (ohne Abzug, Beträge 2026 in Cent). -/
theorem mindestvorschuss_je_stufe :
    mindestvorschuss betraege2026 .keine 0 0 = 59260 ∧ mindestvorschuss betraege2026 .s1 0 0 = 59260 ∧ mindestvorschuss betraege2026 .s2 0 0 = 59260 ∧
    mindestvorschuss betraege2026 .s3 0 0 = 88850 ∧ mindestvorschuss betraege2026 .s4 0 0 = 88850 ∧ mindestvorschuss betraege2026 .s5 0 0 = 88850 ∧
    mindestvorschuss betraege2026 .s6 0 0 = 88850 ∧ mindestvorschuss betraege2026 .s7 0 0 = 88850 := by
  decide

/-- Der Rest nach dem Vorschuss. -/
theorem restNachVorschuss_beispiele : restNachVorschuss 59260 20000 = 39260 ∧ restNachVorschuss 20000 59260 = 0 := by
  decide

/-- Der Bescheid binnen vier Wochen: Zustellung Freitag, 4. 12. 2026, Ende Freitag, 1. 1. 2027 ist Neujahr; die Frist verschiebt sich auf Montag, 4. 1. 2027. -/
theorem bescheidVerlangenEnde_beispiel :
    bescheidVerlangenEnde .avg kalender2026 (tagNr 2026 12 4) = some (tagNr 2027 1 4) ∧ bescheidVerlangenEnde .asvg kalender2026 (tagNr 2026 12 4) = none := by
  decide +kernel

/-- Beispielperson (Hilfsdefinition). -/
def person (i : Nat) (nat z1 z2 beteiligt antrag : Bool) : Person :=
  { id := i, natuerlich := nat, pflegteUeberwiegendOhneEntgelt := z1, kamUeberwiegendAuf := z2, beteiligt := beteiligt,
    antragBinnenSechsMonaten := antrag }

/-- § 19: Z 1 vor Z 2; eine juristische Person kommt nur über Z 2 in Betracht; ohne Antrag Nachlass; ohne Überwiegen alle Beteiligten zu gleichen Teilen; ohne
Personen Nachlass. -/
theorem berechtigte_beispiele :
    berechtigte [] = .nachlass ∧
    berechtigte [person 1 true true false true true, person 2 true false true true true] = .personen [1] ∧
    berechtigte [person 1 true true false true false, person 2 true false true true true] = .offen ∧
    berechtigte [person 1 true true false true false, person 2 true false true true false] = .nachlass ∧
    berechtigte [person 1 true true false true false, person 2 true false true false true] = .offen ∧
    berechtigte [person 1 true true false true false, person 2 true false false true true] = .nachlass ∧
    berechtigte [person 1 true true false false true, person 2 true true false false false] = .offen ∧
    berechtigte [person 1 false true false false true] = .nachlass ∧
    berechtigte [person 1 false true false true true, person 2 false false true true true] = .personen [2] ∧
    berechtigte [person 1 true false true true true] = .personen [1] ∧
    berechtigte [person 1 true true false true true, person 2 true true false true true] = .personen [1, 2] ∧
    berechtigte [person 1 true false false true true, person 2 true false false true false, person 3 true false false false true] = .personen [1] ∧
    berechtigte [person 1 true false false false true] = .nachlass := by
  decide

/-- Die Frist von sechs Monaten nach dem Tod am 15. 3. 2026 endet am 15. 9. 2026 (Dienstag); der Tod am 14. 11. 2025 ergibt den 14. 5. 2026 (Christi Himmelfahrt), verschoben
auf Freitag, den 15. 5. 2026. -/
theorem antragEnde_beispiele :
    antragEnde .avg kalender2026 ⟨2026, 3, 15⟩ = some (tagNr 2026 9 15) ∧ antragEnde .avg kalender2026 ⟨2025, 11, 14⟩ = some (tagNr 2026 5 15) ∧
    antragEnde .asvg kalender2026 ⟨2026, 3, 15⟩ = none := by
  decide +kernel

end AustrianLawLean.BPGG.AnspruchsuebergangNachlass
