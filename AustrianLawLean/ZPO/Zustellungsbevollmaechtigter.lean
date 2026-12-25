import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ZPO.VerfahrenshilfeFristlauf
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Zustellungsbevollmächtigter, Ruhetage und Klagezustellung (§§ 97 bis 106 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 97 (`NOR40105042`), § 98 (`NOR40105043`), § 99 (`NOR12020232`), § 100 (`NOR12020233`), § 103 (`NOR12020236`), § 106 (`NOR40106058`).

Zitate:
* **§ 97 ZPO:**
  * § 97 Abs 1: „Ist eine Prozeßhandlung durch oder gegen mehrere Personen vorzunehmen, die keinen gemeinschaftlichen Vertreter oder Zustellungsbevollmächtigten haben, so kann ihnen das Gericht auf Antrag des Gegners oder von Amts wegen auftragen, einen von ihnen oder einen Dritten als gemeinschaftlichen Zustellungsbevollmächtigten namhaft zu machen.“
  * § 97 Abs 2: „Wird dieser Auftrag nicht befolgt, so hat das Gericht ihnen auf Antrag des Gegners oder von Amts wegen auf ihre Gefahr und Kosten einen gemeinschaftlichen Zustellungsbevollmächtigten zu bestellen.“
  * § 97 Abs 3 Satz 1: „Das Gericht hat eine solche Anordnung dann zu treffen, wenn zu erwarten ist, daß dadurch das Verfahren vereinfacht oder beschleunigt wird.“
  * § 97 Abs 3 Satz 2: „Es hat sie zu unterlassen, zu ändern oder aufzuheben, wenn erkennbar ist oder diese Personen glaubhaft machen, daß sie ein rechtliches Interesse daran haben, nicht gemeinsam vertreten zu werden.“
  * § 97 Abs 4: „Der § 9 Abs. 5 des Zustellgesetzes gilt nicht.“
  * § 97 Abs 5 Satz 1: „Einer Person, die keine Abgabestelle im Inland hat, kann eine Zustellungsvollmacht nicht wirksam erteilt werden.“
  * § 97 Abs 5 Satz 2: „§ 9 Abs. 2 des Zustellgesetzes gilt nicht.“
* **§ 98 ZPO:**
  * § 98 Abs 1 Satz 1: „Parteien oder Bevollmächtigten, die keine Abgabestelle im Inland haben, kann vom Gericht aufgetragen werden, innerhalb einer gleichzeitig zu bestimmenden, mindestens vierzehntägigen Frist ab Zustellung des Auftrages für diesen Rechtsstreit einen Zustellungsbevollmächtigten namhaft zu machen.“
  * § 98 Abs 1 Satz 2: „Wird diesem Auftrag nicht fristgerecht nachgekommen, so erfolgen weitere Zustellungen durch Übersendung des jeweiligen Schriftstücks ohne Zustellnachweis, bis ein geeigneter Zustellungsbevollmächtigter dem Gericht namhaft gemacht oder dem Gericht eine Abgabestelle im Inland bekannt gegeben wird.“
  * § 98 Abs 1 Satz 3: „Das Schriftstück gilt 14 Tage nach Aufgabe zur Post als zugestellt.“
  * § 98 Abs 1 Satz 4: „Auf diese Rechtsfolge ist im Auftrag hinzuweisen.“
  * § 98 Abs 2: „Für den Zustellungsbevollmächtigen gilt § 97 Abs. 5.“
* **§ 99 ZPO:**
  * § 99 Satz 1: „Der für eine einzelne Person bestellte Zustellungsbevollmächtigte hat dieser die für sie bestimmten, ihm zugestellten Schriftstücke jeweils ohne Aufschub zu übersenden.“
  * § 99 Satz 2: „Der gemeinschaftliche Zustellungsbevollmächtigte hat, wenn nicht durch Vereinbarung etwas anderes bestimmt ist, unverzüglich den Personen, für welche er die Zustellung übernommen hat, Einsicht in die empfangenen Schriftstücke zu gewähren und die Herstellung von Abschriften davon zu ermöglichen.“
* **§ 100 ZPO:**
  * § 100 Abs 1 Satz 1: „An Samstagen, Sonntagen und gesetzlichen Feiertagen darf eine Zustellung, sofern sie nicht durch die Post vollzogen wird, nur mit Erlaubnis des Gerichtes erfolgen, das die Zustellung veranlaßt.“
  * § 100 Abs 1 Satz 2: „Die Erlaubnis ist nur zu erteilen, wenn die Zustellung wegen der Gefahr des Ablaufes einer Frist oder des Verlustes eines Rechtes oder aus einem ähnlich wichtigen Grund dringlich ist.“
  * § 100 Abs 1 Satz 3: „Sie ist auf dem zuzustellenden Schriftstück ersichtlich zu machen.“
  * § 100 Abs 2: „Der Beschluss, durch welchen die Erlaubnis ertheilt oder verweigert wird, kann durch ein Rechtsmittel nicht angefochten werden.“
  * § 100 Abs 3: „Die vorstehenden Bestimmungen haben auch Anwendung zu finden, wenn eine Zustellung zur Nachtzeit bewirkt werden soll.“
* **§ 103 ZPO:**
  * § 103: „Die Ersatzzustellung an eine im § 16 Abs. 2 des Zustellgesetzes genannte Person darf nicht erfolgen, wenn sie an dem Rechtsstreit als Gegner des Empfängers beteiligt ist.“
* **§ 106 ZPO:**
  * § 106 Abs 1 Satz 1: „Klagen sind mit Zustellnachweis zuzustellen.“
  * § 106 Abs 1 Satz 2: „Die Zustellung an einen Ersatzempfänger ist zulässig.“
  * § 106 Abs 2 Satz 1: „Erfolgt die Zustellung im Ausland durch Behörden des Zustellstaates, so genügt die Einhaltung jener Vorschriften, die das Recht dieses Staates für die Zustellung entsprechender Schriftstücke vorsieht.“
  * § 106 Abs 2 Satz 2: „Das gilt nicht, wenn die Anwendung dieser Vorschriften mit Art. 6 der Europäischen Konvention zum Schutze der Menschenrechte und Grundfreiheiten, BGBl. Nr. 210/1958, unvereinbar wäre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 97 (10 Treffer), § 98 (5 Treffer), § 99 (3 Treffer), § 100 (2 Treffer), § 103 (15 Treffer), § 106 (36 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 97, OLG **RI0100087** (`ECLI:AT:OLG0819:2022:RI0100087`, 4R212/21i; 2022-02-15): »Die Frage, ob zwischen Ehegatten eine wirksame Einigung über die nacheheliche Aufteilung einer Liegenschaft vorliegt, ist jedenfalls im streitigen Rechtsweg mittels Feststellungsklage zu klären, gleichgültig, ob es sich um eine Vereinbarung nach § 97 Abs 1 oder § 97 Abs 5 EheG handelt.« Betrifft § 97 EheG, nicht § 97 ZPO: nicht modelliert.
* § 97, OGH **RS0036290** (`ECLI:AT:OGH0002:1986:RS0036290`, 3Ob65/86; 5Ob108/90; 5Ob2144/96x; 5Ob191/13v; 2013-11-06): »Die Bestellung des Zustellungsbevollmächtigten für die Partei erfolgt nur im Fall des § 97 Abs 1 ZPO, wenn eine Prozeßhandlung durch oder gegen mehrere Personen vorzunehmen ist, die mit der Befolgung des Auftrages, einen gemeinschaftlichen Vertreter oder (freiwillig bestellten) Zustellungsbevollmächtigten namhaft zu machen, säumig sind.« Die Bestellung durch das Gericht setzt säumige mehrere Personen voraus: siehe Spannung zur gerichtlichen Bestellung (`gerichtlicheBestellungNachRechtsprechung`).
* § 97, OGH **RS0113766** (`ECLI:AT:OGH0002:2000:RS0113766`, 5Ob145/00k; 5Ob60/01m; 2001-06-12): »In einem Verfahren nach §§ 18 ff MRG ist die Bestellung eines gemeinschaftlichen Zustellbevollmächtigten nach § 37 Abs 3 Z 6 zweiter Satz MRG iVm § 97 ZPO unter den dort bezeichneten Voraussetzungen zulässig. Die Antragsgegner in einem Verfahren nach § 18 MRG, die namentlich in der Mieterliste aufgeführten Personen, sind Parteien, deren Interessen in dem gegen sie vom Vermieter geführten Verfahren einander nicht offenbar widerstreiten. Voraussetzung für die Wirksamkeit der Bestellung eines solchen Zustellbevollmächtigten ist, dass die Parteien namentlich zur Bestellung eines Zustellbevollmächtigten ergebnislos aufgefordert wurden ( so schon 5 Ob 2144/96x; 5 Ob 108/90). Für die Wirksamkeit der Bestellung ist aber zunächst eine Zustellung auf andere Weise, nämlich gemäß § 37 Abs 3 Z 5 MRG, also die Zustellung durch Hausanschlag gemäß § 37 Abs 3 Z 4 MRG und die individuelle Zustellung an einen dieser Hauptmieter gemäß § 37 Abs 3 Z 5 MRG erforderlich.« Besonderheit des Verfahrens nach dem MRG: nicht modelliert.
* § 97, OGH **RS0102170** (`ECLI:AT:OGH0002:1996:RS0102170`, 5Ob2144/96x; 5Ob145/00k; 2000-06-15): »Der in § 37 Abs 3 Z 6 zweiter Satz MRG für die Bestellung eines gemeinsamen Zustellbevollmächtigten normierten Voraussetzung, die von dieser Passivvertretung betroffenen Parteien "namentlich bestimmt" zu bezeichnen, kann auch dadurch entsprochen werden, daß dem nach Maßgabe des § 37 Abs 3 Z 5 MRG zugestellten Aufforderungsschreiben eine Mieterliste (die namentliche Auflistung der Mieter des verfahrensgegenständlichen Hauses) angeschlossen wird. Der Fall, ob sich aus dem Ersuchen des nunmehrigen Rechtsmittelwerbers, ihm trotz Bestellung eines Zustellbevollmächtigten die künftig ergehenden Ladungen, Entscheidungen etc persönlich zukommen zu lassen, die Notwendigkeit einer individuellen Zustellung an ihn ergibt, ist im Gesetz nicht ausdrücklich geregelt; die Grundsätze der Analogie gebieten es jedoch.« Besonderheit des Verfahrens nach dem MRG (namentliche Bestimmung): nicht modelliert.
* § 97, OGH **RS0102708** (`ECLI:AT:OGH0002:1996:RS0102708`, ZPO § 97; 1996-09-19): »Informationen zu § 97 ZPO IdF Art II Z 3 BGBl 1982/201« Nur Gesetzesinformation ohne Aussage: nicht modelliert.
* § 97, OGH **RS0036284** (`ECLI:AT:OGH0002:1992:RS0036284`, 5Ob51/91; 1992-02-18): »Die in § 26 Abs 2 Z 7 WEG vorgesehene vereinfachte Zustellungsmöglichkeit ist etwas anderes als die in § 37 Abs 3 Z 6 MRG vorgesehene Möglichkeit, für namentlich bestimmte Parteien, deren Interessen nicht offenbar widerstreiten, von Amts wegen einen gemeinsamen Zustellbevollmächtigten unter sinngemäßer Anwendung des § 97 ZPO zu bestellen.« Abgrenzung zu den Sonderregeln des WEG und des MRG: nicht modelliert.
* § 97, OGH **RS0036292** (`ECLI:AT:OGH0002:1986:RS0036292`, 3Ob65/86; 1986-07-30): »Die Vorschrift des § 99 ZPO 1.Fall, wonach der für eine einzelne Person bestellte Zustellungsbevollmächtigte dieser die für sie bestimmten, ihm zugestellten Schriftstücke jeweils ohne Aufschub zu übersenden hat, ist insoweit irreführend, als für eine einzelne Person - anders nach § 97 Abs 2 ZPO für mehrere Personen - der Zustellungsbevollmächtigte nicht vom Gericht bestellt werden kann. Es handelt sich vielmehr um den von der Partei bevollmächtigten und namhaft gemachten Vertreter.« Für eine einzelne Person kann das Gericht keinen Zustellungsbevollmächtigten bestellen: siehe Spannung zur gerichtlichen Bestellung (`gerichtlicheBestellungNachRechtsprechung`).
* § 97, OGH **RS0036289** (`ECLI:AT:OGH0002:1986:RS0036289`, 3Ob65/86; 1986-07-30): »Der zu Unrecht bestellte Zustellungsbevollmächtigte ist durch den Bestellungsbeschluß wegen der ihn aus § 99 ZPO treffenden Verpflichtung beschwert.« Beschwer des zu Unrecht Bestellten (Rechtsmittelfrage): nicht modelliert.
* § 97, OGH **RS0036287** (`ECLI:AT:OGH0002:1983:RS0036287`, 5Ob25/83; 1983-09-20): »Zur Erleichterung des Verfahrens erscheint eine Aufforderung an die Parteien, einen gemeinschaftlichen Zustellungsbevollmächtigten namhaft zu machen, zweckmäßig.« Aussage über die Zweckmäßigkeit einer Aufforderung: nicht modelliert.
* § 97, OGH **RS0036378** (`ECLI:AT:OGH0002:1971:RS0036378`, 4Ob628/71; 1971-10-19): »Die Bestellung eines Zustellungsbevollmächtigten nach § 97 ZPO ist von der Bestellung eins solchen nach § 95 ZPO, die im Ermessen des Gerichtes liegt, grundsätzlich verschieden.« Abgrenzung zur Bestellung nach § 95 ZPO (Ermessen): nicht modelliert.
* § 98, OGH **RS0129145** (`ECLI:AT:OGH0002:2013:RS0129145`, 2Ob156/13z; 10Ob34/14v; 4Ob86/25p; 2025-05-22): »Schon die bloße, auf § 98 ZPO gestützte gerichtliche Aufforderung, einen in Österreich wohnhaften Zustellbevollmächtigten namhaft zu machen, ist unionsrechtswidrig.« Unionsrecht gegen den Auftrag: siehe Spannung zum Unionsrecht (`auftragNachRechtsprechung`).
* § 98, OGH **RS0129864** (`ECLI:AT:OGH0002:2014:RS0129864`, 2Ob101/14p; 4Ob81/18t; 2018-10-23): »Der gerichtliche, in Rechtskraft erwachsene Auftrag gemäß § 98 ZPO und die durch das Nichtbefolgen des Auftrags ausgelöste Anordnung der Zustellung ohne Zustellnachweis sind hinsichtlich ihrer Rechtswirkungen gesondert zu beurteilen. Verstößt die Zustellung ohne Zustellnachweis gegen Unionsrecht, löst sie keine Zustellungswirkung aus. Die Rechtskraft eines zuvor wirksam erfolgten Auftrags zur Bestellung eines Zustellungsbevollmächtigten vermag an dieser Beurteilung nichts zu ändern.« Unionsrecht gegen die Zustellfiktion trotz rechtskräftigen Auftrags: siehe Spannung zum Unionsrecht (`zustellfiktionNachRechtsprechung`).
* § 98, OGH **RS0129144** (`ECLI:AT:OGH0002:2013:RS0129144`, 2Ob156/13z; 10Ob34/14v; 2Ob101/14p; 4Ob81/18t; 2018-10-23): »Im Anwendungsbereich der EuZVO ist eine Zustellung ohne Zustellnachweis (samt Zustellfiktion), wie sie § 98 ZPO für den Fall der Nichtbenennung eines Zustellbevollmächtigten vorsieht, unionsrechtswidrig.« Unionsrecht gegen die Zustellfiktion im Anwendungsbereich der EuZVO: siehe Spannung zum Unionsrecht (`zustellfiktionNachRechtsprechung`).
* § 98, OGH **RS0127044** (`ECLI:AT:OGH0002:2011:RS0127044`, 1Ob105/11i; 2011-07-21): »Wird ein Rechtsfolgenhinweis iSd § 98 Abs 1 letzter Satz ZPO unterlassen, können nach der Zielrichtung der gesetzlichen Anordnung die grundsätzlich vorgesehenen Rechtsfolgen nicht eintreten, weil die aufgeforderte Partei nicht im Unklaren darüber gelassen werden darf, in welcher Weise zukünftige Zustellungen wirksam erfolgen werden, solange sie der Aufforderung, einen Zustellungsbevollmächtigten namhaft zu machen, nicht nachkommt. Die Anordnung in § 98 Abs 1 letzter Satz ZPO (Rechtsfolgenhinweis) ist daher Voraussetzung der Wirksamkeit und keine bloße Ordnungsvorschrift.« Der Rechtsfolgenhinweis ist Wirksamkeitsvoraussetzung: siehe Spannung zum Rechtsfolgenhinweis (`zustellfiktionNachRechtsprechung`).
* § 98, OGH **RS0035541** (`ECLI:AT:OGH0002:1953:RS0035541`, 1Ob764/53; 2Ob340/59; 3Ob32/60 (3Ob33/60, 3Ob34/60); 2Ob305/70; 2Ob16/81; 8Ob507/84; 1984-05-23): »Für den streitgenössischen Nebenintervenienten ist gemäß § 98 ZPO die Hauptpartei zustellungsbevollmächtigt. Erst durch die Zustellung der für den Nebenintervenienten bestimmten Urteilsausfertigung zu Handen der Hauptpartei wird die Rechtsmittelfrist für den streitgenössischen Nebenintervenienten in Lauf gesetzt.« Zustellung beim streitgenössischen Nebenintervenienten: nicht modelliert (siehe `Nebenintervention`).
* § 99, OGH **RS0102710** (`ECLI:AT:OGH0002:1996:RS0102710`, ZPO § 99; 1996-09-19): »Informationen zu § 99 ZPO IdF Art II Z 4 BGBl 1982/201« Nur Gesetzesinformation ohne Aussage: nicht modelliert.
* § 99, OGH **RS0036295** (`ECLI:AT:OGH0002:1981:RS0036295`, 6Ob761/80; 7Ob714/86 (7Ob715/86); 1986-12-11): »Die Jahresfrist nach § 12 Abs 3 MG ist eine von amtswegen (also auch im Fall des § 399 ZPO beim Fehlen einer diesbezüglichen Einwendung) wahrzunehmende Ausschlußfrist.« Betrifft die Jahresfrist nach dem Mietengesetz: nicht modelliert.
* § 99, OGH **RS0036292** (`ECLI:AT:OGH0002:1986:RS0036292`, 3Ob65/86; 1986-07-30): »Die Vorschrift des § 99 ZPO 1.Fall, wonach der für eine einzelne Person bestellte Zustellungsbevollmächtigte dieser die für sie bestimmten, ihm zugestellten Schriftstücke jeweils ohne Aufschub zu übersenden hat, ist insoweit irreführend, als für eine einzelne Person - anders nach § 97 Abs 2 ZPO für mehrere Personen - der Zustellungsbevollmächtigte nicht vom Gericht bestellt werden kann. Es handelt sich vielmehr um den von der Partei bevollmächtigten und namhaft gemachten Vertreter.« Für eine einzelne Person kann das Gericht keinen Zustellungsbevollmächtigten bestellen: siehe Spannung zur gerichtlichen Bestellung (`gerichtlicheBestellungNachRechtsprechung`).
* § 100, OLG **RW0000551** (`ECLI:AT:OLG0009:2000:RW0000551`, 7RA331/00y; 2000-11-21): »Gemäß §§ 187 bis 191 ZPO sind die erlassenen Anordnungen, soweit sie nicht eine Unterbrechung des Verfahrens verfügen, durch ein Rechtsmittel nicht anfechtbar. Ein Rekurs steht demnach gegen solche Beschlüsse nur zu, wenn eben eine Unterbrechung angeordnet worden ist (RZ1988/39 u.a.), oder wenn eine Unterbrechung verweigert worden ist, obwohl diese, anders als nach §190 ZPO zwingend vorgesehen ist (z.B. im Amtshaftungsverfahren oder wegen Gesetzes- bzw. Verordnungsprüfung vor dem Verfassungsgerichtshof). Allein wegen des Rekursausschlusses gemäß §192 Abs.2 ZPO erweist sich der Wiedereinsetzungsantrag als von Anfang an als nicht zielführend, weshalb allerdings - ohne auf die Frage des Beginnes des Laufes der Wiedereinsetzungsfrist eingehen zu müssen - der Wiedereinsetzungsantrag ab- und nicht zurückzuweisen war. Zur Frage der Beseitigung früher geschaffener österreichischer Unterhaltstitel bei Wegfall der inländischen Gerichtsbarkeit (Geltendmachung durch Oppositionsklage, jedoch kein Unterbrechungsgrund).« Betrifft die Anfechtbarkeit von Anordnungen nach den §§ 187 bis 191 ZPO (Unterbrechung): nicht modelliert.
* § 100, OGH **RS0000687** (`ECLI:AT:OGH0002:1955:RS0000687`, 4Ob10/55; 2Ob148/55; 1955-03-09): »Der 8. Dezember 1954 war kein gesetzlicher Feiertag.« Betrifft einen Feiertagskalender von 1954: nicht modelliert (der Kalender des Moduls gilt für 2026).
* § 103, OGH **RS0036428** (`ECLI:AT:OGH0002:1961:RS0036428`, 3Ob418/61; 3Ob29/65 (3Ob30/65); 3Ob33/65; 3Ob130/65; 5Ob326/71; 3Ob124/72; 3Ob98/73; 3Ob190/73; 3Ob94/76; 3Ob184/76; 3Ob45/78; 3Ob10/81; 3Ob43/82; 3Ob92/92; 3Ob8/96; 3Ob266/99k; 3Ob282/02w; 3Ob171/03y; 8Ob109/13g; 2013-11-29): »Der Gemeinschuldner hat bei kridamäßiger Versteigerung ein Rekursrecht und ist als verpflichtete Partei anzusehen.« Betrifft die Stellung des Gemeinschuldners bei der Versteigerung: nicht modelliert.
* § 103, OGH **RS0036422** (`ECLI:AT:OGH0002:1972:RS0036422`, 8Ob119/72; 2Ob118/10g; 2010-09-15): »Die zufolge der Abwesenheit des Rechtsanwaltes und seiner Kanzleiangestellten an die dem Postzustellorgan persönlich bekannte, in den Kanzleiräumen tätige Aufräumefrau vorgenommene Zustellung, die von der Aufräumefrau unter Verwendung der Kanzleistampiglie des Rechtsanwaltes bestätigt wurde, ist wirksam zustande gekommen.« Wirksamkeit einer Ersatzzustellung im Einzelfall: nicht modelliert.
* § 103, OGH **RS0036367** (`ECLI:AT:OGH0002:1981:RS0036367`, 1Ob715/81; 9ObA258/99b; 1999-11-17): »Bringt der Liquidator einer GmbH gegen die in Liquidation befindliche Gesellschaft eine Klage ein, entsteht zwangsläufig eine Kollision seiner eigenen Interessen mit denen der Gesellschaft; eine Zustellung der Klage an die beklagte Gesellschaft zu seinen Handen kann daher wirksam nicht erfolgen.« Interessenkollision des Liquidators einer GmbH: nicht modelliert (gesellschaftsrechtlicher Einzelfall).
* § 103, OGH **RS0102713** (`ECLI:AT:OGH0002:1996:RS0102713`, ZPO § 103; 1996-09-19): »Informationen zu § 103 ZPO IdF Art II Z 5 BGBl 1982/201« Nur Gesetzesinformation ohne Aussage: nicht modelliert.
* § 103, OGH **RS0036414** (`ECLI:AT:OGH0002:1981:RS0036414`, 6Ob845/81; 1981-12-23): »Soll einer unmittelbaren Ausfolgung eines Schriftstückes bei Gericht an einen Vertreter eines anwaltlichen Prozeßbevollmächtigten die Wirkung der Zustellung an die vertretene Partei zukommen, dann wird nach den aus § 103 Abs 2 ZPO ableitbaren Grundsätzen zu fordern sein, daß das das Schriftstück ausfolgende Gerichtsorgan annehmen dürfe, der Übernehmer besitze als Angestellter oder Bediensteter des anwaltlichen Prozeßbevollmächtigten dessen Zustimmung zur Annahme des zuzustellenden Schriftstückes. Gerade das ist aber bei einem mit Legitimationsurkunde ausgewiesenen Rechtsanwaltsanwärter, der schon wiederholt Schriftstücke für den Rechtsanwalt, bei dem er in Verwendung steht, bei Gericht übernommen hat, der Fall.« Ausfolgung bei Gericht an einen Vertreter (Anscheinsvollmacht): nicht modelliert.
* § 103, OGH **RS0036407** (`ECLI:AT:OGH0002:1981:RS0036407`, 6Ob845/81; 1981-12-23): »Ebenso wie nach der positiven Regelung des § 103 Abs 2 ZPO ist auch bei unmittelbarer Ausfolgung nach § 114 Abs 1 ZPO eine Art Anscheinsvollmacht des Empfängers als hinreichend anzuerkennen. Diesem Gedanken wird die Bestimmung des § 160 Abs 1 Geo vollauf gerecht.« Ausfolgung bei Gericht und Anscheinsvollmacht: nicht modelliert.
* § 103, OGH **RS0036338** (`ECLI:AT:OGH0002:1981:RS0036338`, 5Ob756/80; 1981-07-07): »Am Arbeitsplatz ist eine Ersatzzustellung im Sinne des § 103 Abs 1 ZPO nicht möglich.« Ersatzzustellung am Arbeitsplatz richtet sich nach dem Zustellgesetz: nicht modelliert.
* § 103, OGH **RS0004152** (`ECLI:AT:OGH0002:1980:RS0004152`, 4Ob75/80; 1980-06-17): »Kein Verbot der Ersatzzustellung der Drittschuldnerklage an den Arbeitnehmer des Beklagten, der nicht als Nebenintervenient beigetreten ist, auch wenn dieser möglicherweise ein Interesse am Obsiegen des Klägers hat, weil er in dem der Drittschuldnerklage zugrundeliegenden Exekutionsverfahren Verpflichteter und somit bis zur Pfändung und Überweisung seiner gegenüber dem Beklagten bestehenden Lohnforderung dessen Gläubiger war.« Bestätigt den Wortlaut: ein bloßes Interesse am Obsiegen des Klägers macht den Arbeitnehmer nicht zum Gegner (`ersatzzustellungWortlaut`).
* § 103, OGH **RS0036398** (`ECLI:AT:OGH0002:1967:RS0036398`, 1Ob216/67; 6Ob237/73; 6Ob238/73; 5Ob297/74; 1974-12-18): »Die Wirksamkeit der Ersatzzustellung nach § 103 ZPO setzt voraus, daß es dem Bediensteten (Angestellten) möglich ist, das Schriftstück dem Empfänger zu übergeben oder wenigstens so rechtzeitig zuzusenden, daß dieser keinem prozessualen Nachteil erleiden kann.« Wirksamkeit der Ersatzzustellung im Einzelfall (Weitergabe an den Empfänger): nicht modelliert.
* § 103, OGH **RS0006072** (`ECLI:AT:OGH0002:1966:RS0006072`, 1Ob290/66; 7Ob83/72; 1972-04-05): »Das Verbot der Ersatzzustellung an eine Person, die "am Rechtsstreit als Gegner des Empfängers beteiligt ist", bezieht sich im Außerstreitverfahren nicht nur auf den formellen Antragsgegner, sondern auch auf jede Person, deren Rechte im laufenden Verfahren in Widerstreit zu den Rechten des Empfängers treten können. Aus diesem Grund ist es unzulässig, den an den bisher Erziehungsberechtigten adressierten Beschluß auf Anordnung der Fürsorgeerziehung ersatzweise zu Handen des Minderjährigen zuzustellen, auf den sich die Anordnung der Fürsorgeerziehung bezieht. Ein unzulässige Ersatzzustellung ist wirkungslos.« Erweiterter Gegnerbegriff im Außerstreitverfahren: siehe Spannung zum Gegnerbegriff (`ersatzzustellungNachRechtsprechung`).
* § 106, OGH **RS0036430** (`ECLI:AT:OGH0002:1978:RS0036430`, 4Ob14/78; 6Ob711/78; 6Ob286/06m; 7Ob29/07a; 2Ob174/09s; 2Ob75/10h; 10ObS113/12h; 10ObS67/13w; 1Ob248/15z; 3Ob22/16f; 7Ob170/16z; 2Ob98/19d; 6Ob43/20x; 2Ob174/24p; 5Ob101/26b; 2026-07-30): »Zur Prüfung der Rechtzeitigkeit eines Rechtsmittels kann der OGH selbst Erhebungen durchführen.« Prüfung der Rechtzeitigkeit durch den OGH (Verfahrensfrage): nicht modelliert.
* § 106, OGH **RS0130977** (`ECLI:AT:OGH0002:2016:RS0130977`, 2Ob158/16y; 6Ob187/23b; 2024-01-17): »Die Rolle der Empfangsstelle beschränkt sich darauf, die Zustellung sicherzustellen; sie hat nicht über inhaltliche Fragen, etwa die Berechtigung einer Annahmeverweigerung aufgrund mangelnder Sprachkenntnisse des Empfängers zu entscheiden, was eine förmliche Bindung an die Zustellbestätigung ausschließt. Vielmehr ist die Wirksamkeit der Zustellung von jenem Gericht zu prüfen, für dessen Entscheidung sie präjudiziell ist.« Rolle der Empfangsstelle bei der Auslandszustellung: nicht modelliert.
* § 106, OGH **RS0036574** (`ECLI:AT:OGH0002:1963:RS0036574`, 1Ob92/63; 5Ob181/70; 7Ob226/70; 3Ob104/75; 7Ob266/75; 3Ob578/76; 7Ob709/79; 5Ob32/80; 2Ob32/82; 5Ob730/82; 8ObA184/98m; 6Ob40/17a; 2017-03-29): »Ist die Zustellung und Hinterlegung vorschriftsmäßig erfolgt, dann gilt der Tag der Hinterlegung als Zustelltag.« Hinterlegung und Zustelltag richten sich nach dem Zustellgesetz: nicht modelliert.
* § 106, OGH **RS0114434** (`ECLI:AT:OGH0002:1998:RS0114434`, 8ObA184/98m; 8Ob106/03a; 6Ob40/17a; 2017-03-29): »Die Nichtanführung der vertretungsbefugten Personen einer juristischen Person, die als solche den Bescheidadressaten darstellt, stellt keinen die Rechtsunwirksamkeit der erfolgten Hinterlegung bewirkenden Zustellmangel dar (VwGH 25. 9. 1990, Zl 90/04/0073; iglS 17. 6. 1992, Zl 92/02/0068 ua). Nach der Rechtsprechung des VwGH (VwSlg 13.568/A; iglS 24. 11. 1993, Zl 93/01/0950; 19. 1. 1995, Zl 94/09/0248 ua), der sich der erkennende Senat anschließt, hat die Verweigerung der Ausfolgung der hinterlegten Sendung keinen Einfluß auf die bereits vorher eingetretene Rechtswirksamkeit der Zustellung. Die Rechtswirksamkeit der Zustellung ist nicht davon abhängig, ob und wann eine gemäß § 17 Abs 3 dritter Satz ZustellG rechtswirksam hinterlegte Sendung vom Empfänger behoben wird und ob hiebei Hindernisse auftreten. Die bereits eingetretene Zustellwirkung kann nicht dadurch in Wegfall gebracht werden, daß der Empfänger der Sendung mit dem Zustellorgan vereinbart, letzterer möge die Sendung beheben und in den für die Abgabestelle bestimmten Briefkasten einwerfen.« Hinterlegung bei juristischen Personen im Verwaltungsverfahren: nicht modelliert.
* § 106, OGH **RS0130978** (`ECLI:AT:OGH0002:2016:RS0130978`, 2Ob158/16y; 2016-09-29): »Die mit dem Formular zur EuZVO vorgenommenen Zustellbestätigung ist wie der Rückschein bei Inlandszustellungen eine öffentliche Urkunde. Bis zum Beweis des Gegenteils ist daher von der Richtigkeit des beurkundeten Sachverhalts auszugehen.« Beweiskraft der Zustellbestätigung nach der EuZVO (Beweisfrage): nicht modelliert.
* § 106, OGH **RS0130976** (`ECLI:AT:OGH0002:2016:RS0130976`, 2Ob158/16y; 2016-09-29): »Für die Frage, ob und unter welchen Voraussetzungen wirksam an einem anderen Ort als der im Zustellersuchen angeführten Adresse des Empfängers zugestellt werden kann, ist das Recht des Zustellstaates maßgebend.« Bestätigt Abs 2 Satz 1 für die Frage des Zustellorts: nicht eigens modelliert.
* § 106, OLG **RW0000508** (`ECLI:AT:OLG0009:2011:RW0000508`, 1R102/11v; 2011-04-27): »Ein Auftrag zur Klagebeantwortung setzt voraus, dass dem Beklagten auch die Klage wirksam zugestellt worden ist, zumal die Klage nur bei deren Kenntnis durch den Beklagten "beantwortet" werden kann. Die Zustellung einer Klage ohne Zustellnachweis ist unwirksam. Die Wirksamkeit bzw die Heilung der Zustellung ist im Rekursverfahren von Amts wegen zu überprüfen, sodass die Verwertung der im Rekurs vorgelegten Urkunden bzw die Berücksichtigung neuen Vorbringens nicht gegen das Neuerungsverbot verstößt.« Eine Klage ohne Zustellnachweis ist unwirksam zugestellt: siehe Spannung zur Zustellung der Klage (`klagezustellungWirksam`).
* § 106, OGH **RS0036528** (`ECLI:AT:OGH0002:1931:RS0036528`, 4Ob57/31; 5Ob228/63; 5Ob105/66; 1Ob307/66; 4Ob91/02i; 3Ob149/08w; 2008-10-03): »Wenn ein Kaufmann an zwei aufeinanderfolgenden Tagen aus geschäftlichen Gründen vom Geschäft fernbleibt, ohne Versorge zu treffen, dass er von wichtigen Vorkommnissen unterrichtet werde, so kann die Zustellung von Klagen nach § 106 Abs 2 ZPO erfolgen.« Ersatzzustellung der Klage bei Abwesenheit eines Kaufmanns (Einzelfall): nicht modelliert.
* § 106, OGH **RS0036492** (`ECLI:AT:OGH0002:1953:RS0036492`, 5Os904/53 (5Os905/53); 5Os1022/56; 8Os421/60 (8Os422/60 - 8Os424/60); 7Os107/60 (7Os108/60); 8Os143/61 (8Os144/61); 10Os85/62 (10Os86/62 - 10Os88/62); 4Os766/37 (4Os767/37); 11Os189/63 (11Os190/63 - 11Os192/63); 10Os389/62; 5Ob55/63; 10Os98/64; 11Os208/66; 10Os125/67; 11Os143/68 (11Os144/68, 11Os145/68); 12Os200/68 (12Os201/68, 12Os202/68); 11Os57/70 (11Os58/70); 10Os81/70 (10Os82/70 - 10Os84/70); 3Ob80/70; 12Os143/70; 13Os10/73; 13Os129/73 (13Os130/73); 12Os159/73 (12Os160/73, 12Os161/73); 12Os177/73 (12Os178/73, 12Os179/73); 10Os72/74; 13Os165/74; 13Os89/76; 3Ob14/78; 1Ob564/79; 12Os28/79; 10Os30/80 (10Os31/80); 5Ob543/83; 11Os188/83 (11Os189/83); 11Os135/84 (11Os136/84, 11Os137/84); 14Os44/03; 14Os89/03; 12Os129/06x; 2007-06-28): »Die Zustellung der Beschuldigtenladung durch Hinterlegung ist auch für das Abwesenheitsverfahren (§§ 427, 459) hinreichend. Sie setzt jedoch voraus, dass der Beschuldigte die Möglichkeit hatte, von den Aufforderungen nach §§ 104, 106 ZPO zu erfahren und sie zu befolgen.« Betrifft Strafsachen: nicht modelliert.
* § 106, OGH **RS0036527** (`ECLI:AT:OGH0002:1954:RS0036527`, 3Ob390/54; 8Ob198/66; 7Ob77/69; 1Ob255/72; 1Ob148/74; 1Ob6/01s; 2001-12-18): »Nichtigkeitsklage gegen Versäumungsurteil infolge falscher Ersatzzustellung der Klage zulässig; das Spr 29 neu erklärt die Nichtigkeitsklage nur bei fehlerhafter Entscheidungszustellung für unzulässig.« Nichtigkeitsklage gegen ein Versäumungsurteil bei falscher Ersatzzustellung: nicht modelliert.

## Spannungen

### Der Rechtsfolgenhinweis ist Wirksamkeitsvoraussetzung
**Art:** Einschränkung

**Wortlaut:** § 98 Abs 1 Satz 4 ZPO: „Auf diese Rechtsfolge ist im Auftrag hinzuweisen.“ (`NOR40105043`) Der Text ordnet den Hinweis an und sagt nicht, was geschieht, wenn er fehlt.

**Rechtsprechung:** OGH RS0127044: »Die Anordnung in § 98 Abs 1 letzter Satz ZPO (Rechtsfolgenhinweis) ist daher Voraussetzung der Wirksamkeit und keine bloße Ordnungsvorschrift.«

**Modell:** `zustellfiktionWortlaut` lässt die Zustellfiktion unabhängig vom Hinweis eintreten; `zustellfiktionNachRechtsprechung` schließt sie ohne Hinweis aus (`hinweis_wortlaut_und_rechtsprechung`).

### Die Zustellung ohne Zustellnachweis im Anwendungsbereich der EuZVO
**Art:** Einschränkung

**Wortlaut:** § 98 Abs 1 Satz 1 bis 3 ZPO: Der Auftrag, einen Zustellungsbevollmächtigten namhaft zu machen, und bei Nichtbefolgung die Zustellung durch Übersendung ohne Zustellnachweis, wobei „Das Schriftstück gilt 14 Tage nach Aufgabe zur Post als zugestellt.“ (`NOR40105043`) Unionsrecht erwähnt der Text nicht.

**Rechtsprechung:** OGH RS0129145: »Schon die bloße, auf § 98 ZPO gestützte gerichtliche Aufforderung, einen in Österreich wohnhaften Zustellbevollmächtigten namhaft zu machen, ist unionsrechtswidrig.« OGH RS0129144: »Im Anwendungsbereich der EuZVO ist eine Zustellung ohne Zustellnachweis (samt Zustellfiktion), wie sie § 98 ZPO für den Fall der Nichtbenennung eines Zustellbevollmächtigten vorsieht, unionsrechtswidrig.« OGH RS0129864: »Verstößt die Zustellung ohne Zustellnachweis gegen Unionsrecht, löst sie keine Zustellungswirkung aus.«

**Modell:** Ob das Unionsrecht anwendbar ist, ist eine Wertung (unionsrechtAnwendbar, ohne Voreinstellung). `auftragNachRechtsprechung` und `zustellfiktionNachRechtsprechung` schließen den Auftrag und die Zustellwirkung aus, wenn sie anwendbar ist, und lassen die Frage offen, wenn die Wertung offen ist (`unionsrecht_wortlaut_und_rechtsprechung`). Die Rechtskraft eines früheren Auftrags ändert daran nichts (RS0129864): Auftrag und Zustellfiktion sind getrennt zu beurteilen.

### Gerichtliche Bestellung nur für mehrere Personen
**Art:** Ergänzung

**Wortlaut:** § 97 Abs 2 ZPO: „Wird dieser Auftrag nicht befolgt, so hat das Gericht ihnen auf Antrag des Gegners oder von Amts wegen auf ihre Gefahr und Kosten einen gemeinschaftlichen Zustellungsbevollmächtigten zu bestellen.“ (`NOR40105042`) § 99 Satz 1 spricht vom Zustellungsbevollmächtigten, der für eine einzelne Person bestellt ist, ohne zu sagen, wer ihn bestellt.

**Rechtsprechung:** OGH RS0036292: »für eine einzelne Person - anders nach § 97 Abs 2 ZPO für mehrere Personen - der Zustellungsbevollmächtigte nicht vom Gericht bestellt werden kann.«

**Modell:** `gerichtlicheBestellungWortlaut` sagt für eine einzelne Person nichts (`Ausgang.nichtGeregelt`); `gerichtlicheBestellungNachRechtsprechung` schließt die Bestellung durch das Gericht aus (`bestellung_wortlaut_und_rechtsprechung`).

### Der Gegner im Außerstreitverfahren
**Art:** Ergänzung

**Wortlaut:** § 103 ZPO: Die Ersatzzustellung darf nicht erfolgen, wenn die Person „an dem Rechtsstreit als Gegner des Empfängers beteiligt ist.“ (`NOR12020236`)

**Rechtsprechung:** OGH RS0006072: »bezieht sich im Außerstreitverfahren nicht nur auf den formellen Antragsgegner, sondern auch auf jede Person, deren Rechte im laufenden Verfahren in Widerstreit zu den Rechten des Empfängers treten können.«

**Modell:** `ersatzzustellungWortlaut` fragt nur nach dem formellen Gegner; `ersatzzustellungNachRechtsprechung` zählt im Außerstreitverfahren auch Personen mit widerstreitenden Rechten dazu (`gegner_wortlaut_und_rechtsprechung`).

### Zustellung der Klage ohne Zustellnachweis
**Art:** Ergänzung

**Wortlaut:** § 106 Abs 1 Satz 1 ZPO: „Klagen sind mit Zustellnachweis zuzustellen.“ (`NOR40106058`) Die Wirkung einer Zustellung ohne Nachweis nennt der Text nicht.

**Rechtsprechung:** OLG RW0000508: »Die Zustellung einer Klage ohne Zustellnachweis ist unwirksam.«

**Modell:** `zustellnachweisPflicht` bildet die Pflicht des Wortlauts ab; `klagezustellungWirksam` schließt nach dem Rechtssatz die Wirksamkeit ohne Nachweis aus (`klage_pflicht_und_wirksamkeit`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 97 Abs 3 Satz 1 und Satz 2 ordnen beide eine Pflicht des Gerichts an (die Anordnung zu treffen, wenn Vereinfachung zu erwarten ist; sie zu unterlassen, wenn ein rechtliches Interesse an getrennter Vertretung erkennbar ist oder glaubhaft gemacht wird). Der Wortlaut sagt nicht, welche Pflicht gilt, wenn beide Voraussetzungen vorliegen; `anordnungNachAbs3` ergibt dann `offen`.
* § 97 Abs 1 und Abs 2 verwenden „kann“ und „hat“, ohne zu sagen, dass sonst nichts gilt; das Modell zieht keinen Umkehrschluss (`Zustellungsbevollmaechtigter.auftragGemeinschaftlich`, `Zustellungsbevollmaechtigter.bestellungDesGerichts`).
* § 97 Abs 4 sagt, § 9 Abs 5 ZustG gelte nicht: Ein gemeinsames Anbringen mehrerer Parteien macht keinen von ihnen zum gemeinsamen Zustellungsbevollmächtigten (`Zustellungsbevollmaechtigter.gemeinsamesAnbringenBevollmaechtigt`: `Ausgang.ausgeschlossen`); folglich haben mehrere Personen auch nach einem gemeinsamen Anbringen keinen gemeinschaftlichen Zustellungsbevollmächtigten im Sinn von Abs 1 (`Zustellungsbevollmaechtigter.gemeinsames_anbringen_und_auftrag`).
* § 97 Abs 5 Satz 2 sagt, § 9 Abs 2 ZustG gelte nicht: Für die Wirksamkeit der Zustellungsvollmacht kommt es nur auf die Abgabestelle im Inland an, nicht auf den Wohnsitz oder Sitz des Bevollmächtigten (`Zustellungsbevollmaechtigter.vollmachtWirksam`).
* § 98 Abs 1 Satz 1 sagt, der Auftrag „kann“ erteilt werden, mit mindestens vierzehntägiger Frist; das Modell liest „mindestens“ als Untergrenze: Ein Auftrag mit kürzerer Frist ist nicht vorgesehen (`Zustellungsbevollmaechtigter.auftragWortlaut`: `Ausgang.ausgeschlossen`, Lesart); ob ein solcher Auftrag wirkungslos wäre, sagt der Text nicht.
* § 126 Abs 1 nennt richterliche Fristen ausdrücklich; die vom Gericht nach § 98 Abs 1 Satz 1 bestimmte Frist fällt darunter, das Modell verschiebt ihr Ende nach § 126 Abs 2 (`Bevollmaechtigte34.tagesfristEnde`, siehe Annahmen).
* § 98 Abs 1 Satz 3 lässt das Schriftstück „14 Tage nach Aufgabe zur Post“ als zugestellt gelten; das Modell rechnet den Tag der Aufgabe plus 14 Tage und verschiebt nicht (`zustellfiktionTag`; es ist ein Zustellzeitpunkt, kein Fristende).
* § 100 Abs 1 Satz 1 nimmt Zustellungen „durch die Post“ aus; Abs 3 erstreckt „die vorstehenden Bestimmungen“ auf die Nachtzeit. Das Modell nimmt die Post auch für die Nachtzeit aus (`erlaubnisErforderlich`); was Nachtzeit ist, sagt die Bestimmung nicht (Eingabe).
* § 100 Abs 1 Satz 2 sagt, die Erlaubnis sei „nur“ bei Dringlichkeit zu erteilen; bei Dringlichkeit sagt der Text nicht, dass sie zu erteilen ist (`erlaubnisZuErteilen`: `Ausgang.nichtGeregelt`).
* § 100 Abs 1 Satz 1 sagt, die Zustellung dürfe „nur mit Erlaubnis“ erfolgen; mit Erlaubnis sagt er nichts weiter (`zustellungOhneErlaubnis`: `Ausgang.nichtGeregelt`).
* § 106 Abs 1 Satz 2 nennt die Zustellung an einen Ersatzempfänger zulässig; § 103 verbietet die Ersatzzustellung an den Gegner. Das Verhältnis beider sagt der Wortlaut nicht, `klageAnErsatzempfaenger` ergibt in diesem Fall `offen`.
* § 106 Abs 2 Satz 2 sagt, das Genügen der Vorschriften des Zustellstaates „gilt nicht“, wenn deren Anwendung mit Art 6 EMRK unvereinbar wäre; ob die Zustellung dann auf andere Weise wirksam sein kann, sagt er nicht (`auslandszustellungGenuegt`: `ausgeschlossen` nur für das Genügen).
* § 97 Abs 4 und Abs 5 Satz 2 sowie § 98 Abs 2 verweisen auf das Zustellgesetz und auf § 97 Abs 5; die Zählung der Absätze ist ohne Besonderheit.

## Befunde

* **Befund:** Ein im Frühjahr 2020 offener Auftrag, einen Zustellungsbevollmächtigten zu nennen, bekam seine volle Frist ab 1. Mai noch einmal (`befolgungsfrist_fruehjahr2020`).
* **Gemeinschaftlicher Zustellungsbevollmächtigter (`auftrag_beispiele`, `anordnung_beispiele`, `anordnung_monoton_vereinfachung`, `anordnung_monoton_interesse`, `bestellung_beispiele`):** Das Gericht kann mehreren Personen ohne gemeinschaftlichen Vertreter auftragen, einen Zustellungsbevollmächtigten namhaft zu machen; befolgen sie das nicht, hat es einen zu bestellen, wenn dadurch Vereinfachung zu erwarten ist, und zu unterlassen, wenn ein rechtliches Interesse an getrennter Vertretung besteht; treffen beide Voraussetzungen zusammen, ist das Ergebnis `offen`.
* **Gemeinsames Anbringen (`gemeinsames_anbringen_und_auftrag`):** Ein gemeinsames Anbringen macht niemanden zum gemeinsamen Zustellungsbevollmächtigten; der Auftrag nach Abs 1 bleibt möglich.
* **Abgabestelle im Inland (`vollmacht_beispiele`, `zustellungsbevollmaechtigter_beispiele`):** Wer keine Abgabestelle im Inland hat, kann nicht wirksam bevollmächtigt werden; das gilt auch für den Zustellungsbevollmächtigten nach § 98.
* **Auftrag bei fehlender Abgabestelle (`auftragswortlaut_beispiele`, `frist_beispiele`, `befolgung_beispiele`):** Ein Auftrag kann Parteien oder Bevollmächtigten ohne Abgabestelle im Inland mit mindestens vierzehntägiger Frist ab Zustellung des Auftrags erteilt werden; das Ende der Frist wird nach § 126 Abs 2 verschoben (`Bevollmaechtigte34.tagesfristEnde`); ein Auftrag mit kürzerer Frist ist nicht vorgesehen (`Ausgang.ausgeschlossen`).
* **Zustellfiktion (`fiktion_beispiele`, `fiktionstag_beispiele`, `hinweis_wortlaut_und_rechtsprechung`, `unionsrecht_wortlaut_und_rechtsprechung`):** Wird dem Auftrag nicht fristgerecht nachgekommen und ist nicht abgeholfen, gilt das Schriftstück 14 Tage nach Aufgabe zur Post als zugestellt; ohne Hinweis im Auftrag und im Anwendungsbereich der EuZVO tritt nach der Rechtsprechung keine Zustellwirkung ein.
* **Pflichten des Bevollmächtigten (`uebersendung_beispiele`, `einsicht_beispiele`):** Der für eine einzelne Person bestellte Bevollmächtigte übersendet ohne Aufschub; der gemeinschaftliche gewährt Einsicht und ermöglicht Abschriften, wenn nichts anderes vereinbart ist.
* **Zustellung an Ruhetagen (`ruhetag_beispiele`, `erlaubnis_beispiele`, `erlaubnisgrund_beispiele`, `erlaubnisvermerk_beispiele`, `erlaubnisrechtsmittel_beispiele`):** An Samstagen, Sonntagen und gesetzlichen Feiertagen und zur Nachtzeit darf außer durch die Post nur mit Erlaubnis zugestellt werden; sie ist nur bei Dringlichkeit zu erteilen, auf dem Schriftstück ersichtlich zu machen und nicht anfechtbar.
* **Ersatzzustellung (`ersatzzustellung_beispiele`, `gegner_wortlaut_und_rechtsprechung`):** Die Ersatzzustellung an eine in § 16 Abs 2 ZustG genannte Person darf nicht erfolgen, wenn sie als Gegner beteiligt ist.
* **Zustellung der Klage (`klage_beispiele`, `klage_pflicht_und_wirksamkeit`, `ersatzempfaenger_beispiele`, `ausland_beispiele`):** Klagen sind mit Zustellnachweis zuzustellen, auch an einen Ersatzempfänger; im Ausland genügt das Recht des Zustellstaates, außer es wäre mit Art 6 EMRK unvereinbar.
* **Monotonie:** `anordnung_monoton_vereinfachung`, `anordnung_monoton_interesse`, `erlaubnisgrund_monoton`, `zustellfiktion_monoton`, `auslandszustellung_monoton` (Schnittstelle `Grundlagen.WertungSchnittstelle`).

**Annahmen:** Alle Tatsachen sind Pflichtfelder, die Wertungen ohne Voreinstellung. Die Fristen werden wie bei den anderen Modulen dieses Titels mit `Bevollmaechtigte34.tagesfristEnde` (Paket 2) verschoben, auch die vom Gericht bestimmte Frist des Auftrags (§ 126 Abs 1 nennt richterliche Fristen ausdrücklich); die Rechtzeitigkeit prüft `Zustellungsbevollmaechtigter.fristgerechtBefolgt` mit `VerfahrenshilfeFristlauf.rechtzeitig`. Die Ruhetage (`Zustellungsbevollmaechtigter.ruhetag`) bestimmen mit der Nachtzeit, ob eine Erlaubnis erforderlich ist (`Zustellungsbevollmaechtigter.erlaubnisErforderlich`). Die gesetzlichen Feiertage des § 100 sind die Feiertage des ARG (`ARG.Feiertage`). Die Nachtzeit ist Eingabe.

## Mutationstest

Nachlauf 25. Dezember 2026 (Fristen im Frühjahr 2020, nur die geänderten Definitionen, `-j 1`): `befolgungsfristEnde` hat keinen gültigen Werkzeug-Mutanten; der Handmutant ohne Neubeginn bricht `befolgungsfrist_fruehjahr2020`.

Der folgende Lauf ist älter als die Umstellung; seine Aussagen zu den seither geänderten Fristfunktionen sind überholt.

`tools/mutiere.py`: 86 Mutanten, 78 gültig, 77 getötet, 1 überlebt, 8 ungültig; `musterLage` ist ein Beispielwert und wird nicht mutiert. Sätze ohne brechenden Mutanten (9 von 33: `anordnung_beispiele`, `anordnung_monoton_vereinfachung`, `anordnung_monoton_interesse`, `frist_beispiele`, `zustellfiktion_monoton`, `uebersendung_beispiele`, `erlaubnisgrund_beispiele`, `erlaubnisgrund_monoton`, `auslandszustellung_monoton`); Definitionen ohne Killer: `befolgungsfristEnde` (nur der gleichwertige Mutant). Der Überlebende vertauscht in `befolgungsfristEnde` die Argumente von `Bevollmaechtigte34.tagesfristEnde` (gleichwertig: die Argumente von `Bevollmaechtigte34.tagesfristEnde` gehen nur als Summe `ereignis + tage` ein (Addition kommutativ)). Der Mutant `4 ≤ wtNr t` in `ruhetag` wird von `ruhetag_beispiele` (Freitag, 11. 12. 2026) getötet. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (ein Zweig geändert) und von einem Satz des Moduls gebrochen: `anordnungNachAbs3` (bricht `anordnung_beispiele`), `uebersendungspflicht` (bricht `uebersendung_beispiele`), `erlaubnisZuErteilen` (bricht `erlaubnisgrund_beispiele`), `befolgungsfristEnde` (`fristTage + 1`, bricht `frist_beispiele`). Von Hand gebrochen sind auch: `gemeinsamesAnbringenBevollmaechtigt` (bricht `gemeinsames_anbringen_und_auftrag`), `vollmachtWirksam` (bricht `vollmacht_beispiele` und `zustellungsbevollmaechtigter_beispiele`), `auftragWortlaut` (Frist unter 14 Tagen `nichtGeregelt`, bricht `auftragswortlaut_beispiele`), `erlaubnisErforderlich` (ohne den Ruhetag oder ohne die Nachtzeit, bricht `erlaubnis_beispiele`). Die Monotoniesätze und `uebersendung_beispiele` sind von Hand gebrochen: `anordnungNachAbs3` (Auffangzweig `offen` auf `nichtGeregelt`) bricht `anordnung_monoton_vereinfachung` und `anordnung_monoton_interesse`, `zustellfiktionNachRechtsprechung` (Zweig `offen` auf `besteht`) bricht `zustellfiktion_monoton`, `erlaubnisZuErteilen` (Zweig `offen` auf `besteht`) bricht `erlaubnisgrund_monoton`, `auslandszustellungGenuegt` (Zweig `offen` auf `besteht`) bricht `auslandszustellung_monoton`.

## Nicht modelliert

* Die Regeln des Zustellgesetzes zum Zustellungsbevollmächtigten (§ 9 Abs 2 und 5 ZustG) sind im ZustG-Modul nicht modelliert (nur § 9 Abs 3 Satz 1, `ZustG.Empfaenger`); die ZPO-Aussagen der Abs 4 und Abs 5 Satz 2 stehen hier selbst (`Zustellungsbevollmaechtigter.gemeinsamesAnbringenBevollmaechtigt`, `Zustellungsbevollmaechtigter.vollmachtWirksam`).
* Die Sonderregeln des MRG und des WEG zum gemeinsamen Zustellbevollmächtigten (RS0113766, RS0102170, RS0036284), die Abgrenzung zu § 95 ZPO (RS0036378), die Beschwer des zu Unrecht Bestellten (RS0036289) und die Zustellung beim streitgenössischen Nebenintervenienten (RS0035541).
* Die Einzelfälle der Ersatzzustellung (RS0036422, RS0036367, RS0036414, RS0036407, RS0036338, RS0036398, RS0036528), die Hinterlegung (RS0036574, RS0114434), die Beweiskraft der Zustellbestätigung (RS0130978), die Rolle der Empfangsstelle (RS0130977) und die Nichtigkeitsklage (RS0036527).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 97 bis 100, 103, 106 ZPO, OGH RS0127044, RS0129144, RS0006072 | `hinweis_wortlaut_und_rechtsprechung`, `unionsrecht_wortlaut_und_rechtsprechung`, `gegner_wortlaut_und_rechtsprechung`, `klage_pflicht_und_wirksamkeit`

namespace AustrianLawLean.ZPO.Zustellungsbevollmaechtigter

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (Tag tagNr wtNr)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Gemeinschaftlicher Zustellungsbevollmächtigter (§ 97) -/

/-- Kann das Gericht auftragen, einen gemeinschaftlichen Zustellungsbevollmächtigten namhaft zu machen? Wenn eine Prozesshandlung durch oder gegen
    mehrere Personen vorzunehmen ist, die keinen gemeinschaftlichen Vertreter oder Zustellungsbevollmächtigten haben (`besteht`); sonst sagt die
    Bestimmung nichts (kein Umkehrschluss aus „kann“).
    @key p97/abs1 -/
def auftragGemeinschaftlich (mehrerePersonen keinGemeinsamerVertreter : Bool) : Ausgang :=
  if mehrerePersonen && keinGemeinsamerVertreter then .besteht else .nichtGeregelt

/-- Macht ein gemeinsames Anbringen mehrerer Parteien eine von ihnen zum gemeinsamen Zustellungsbevollmächtigten? Nein (`ausgeschlossen`): § 9 Abs 5 ZustG
    gilt nicht. Ohne gemeinsames Anbringen sagt Abs 4 nichts.
    @key p97/abs4 -/
def gemeinsamesAnbringenBevollmaechtigt (gemeinsamesAnbringen : Bool) : Ausgang :=
  if gemeinsamesAnbringen then .ausgeschlossen else .nichtGeregelt

/-- Welche Anordnung trifft das Gericht? Zu treffen (`besteht`), wenn Vereinfachung oder Beschleunigung zu erwarten ist und kein rechtliches Interesse
    an getrennter Vertretung besteht; zu unterlassen (`ausgeschlossen`), wenn ein solches Interesse erkennbar ist oder glaubhaft gemacht wird und keine
    Vereinfachung zu erwarten ist. Treffen beide Voraussetzungen zusammen, regelt der Wortlaut nicht, welche Pflicht gilt: `offen`.
    @key p97/abs3/satz1-2 -/
def anordnungNachAbs3 (vereinfachungZuErwarten rechtlichesInteresse : Wertung) : Ausgang :=
  match vereinfachungZuErwarten, rechtlichesInteresse with
  | .ja, .nein => .besteht
  | .nein, .ja => .ausgeschlossen
  | .nein, .nein => .nichtGeregelt
  | _, _ => .offen

/-- Hat das Gericht einen gemeinschaftlichen Zustellungsbevollmächtigten zu bestellen? Wenn ein Auftrag erteilt und nicht befolgt wurde, nach der
    Anordnung des Abs 3 (`anordnungNachAbs3`); sonst sagt die Bestimmung nichts.
    @key p97/abs2 -/
def bestellungDesGerichts (auftragErteilt auftragBefolgt : Bool) (anordnung : Ausgang) : Ausgang :=
  if auftragErteilt && !auftragBefolgt then anordnung else .nichtGeregelt

/-- Für wen wird der Zustellungsbevollmächtigte bestellt? -/
inductive Bestellung where
  /-- Für eine einzelne Person (§ 99 Satz 1). -/
  | fuerEinzelne
  /-- Gemeinschaftlich für mehrere Personen (§ 97, § 99 Satz 2). -/
  | gemeinschaftlich
  deriving DecidableEq, Repr

/-- Kann das Gericht den Zustellungsbevollmächtigten bestellen, nach dem Wortlaut? Gemeinschaftlich nach Abs 2; für eine einzelne Person sagt der Text
    nichts (`nichtGeregelt`).
    @key p97/abs2 -/
def gerichtlicheBestellungWortlaut (b : Bestellung) (auftragErteilt auftragBefolgt : Bool) (anordnung : Ausgang) : Ausgang :=
  match b with
  | .gemeinschaftlich => bestellungDesGerichts auftragErteilt auftragBefolgt anordnung
  | .fuerEinzelne => .nichtGeregelt

/-- Kann das Gericht den Zustellungsbevollmächtigten bestellen, nach OGH RS0036292? Für eine einzelne Person nicht (`ausgeschlossen`).
    @key p97/abs2 -/
def gerichtlicheBestellungNachRechtsprechung (b : Bestellung) (auftragErteilt auftragBefolgt : Bool) (anordnung : Ausgang) : Ausgang :=
  match b with
  | .gemeinschaftlich => bestellungDesGerichts auftragErteilt auftragBefolgt anordnung
  | .fuerEinzelne => .ausgeschlossen

/-- Kann dem Zustellungsbevollmächtigten wirksam Vollmacht erteilt werden? Hat der Vollmachtgeber keine Abgabestelle im Inland, nicht (`ausgeschlossen`);
    sonst sagt die Bestimmung nichts. Allein die Abgabestelle im Inland ist maßgeblich: § 9 Abs 2 ZustG (Anforderungen an Wohnsitz oder Sitz des
    Bevollmächtigten) gilt nicht (Abs 5 Satz 2).
    @key p97/abs5/satz1
    @key p97/abs5/satz2 -/
def vollmachtWirksam (abgabestelleImInland : Bool) : Ausgang :=
  if abgabestelleImInland then .nichtGeregelt else .ausgeschlossen

/-- Ein gemeinsames Anbringen schafft keinen gemeinschaftlichen Zustellungsbevollmächtigten: Mehrere Personen, die gemeinsam angebracht haben und sonst keinen
    gemeinschaftlichen Vertreter oder Zustellungsbevollmächtigten haben, können nach Abs 1 aufgefordert werden. -/
theorem gemeinsames_anbringen_und_auftrag :
    gemeinsamesAnbringenBevollmaechtigt true = .ausgeschlossen ∧ gemeinsamesAnbringenBevollmaechtigt false = .nichtGeregelt ∧
    auftragGemeinschaftlich true true = .besteht := by decide

theorem auftrag_beispiele :
    auftragGemeinschaftlich true true = .besteht ∧ auftragGemeinschaftlich true false = .nichtGeregelt ∧
    auftragGemeinschaftlich false true = .nichtGeregelt := by decide

theorem anordnung_beispiele :
    anordnungNachAbs3 .ja .nein = .besteht ∧ anordnungNachAbs3 .nein .ja = .ausgeschlossen ∧
    anordnungNachAbs3 .nein .nein = .nichtGeregelt ∧ anordnungNachAbs3 .ja .ja = .offen ∧
    anordnungNachAbs3 .offen .nein = .offen ∧ anordnungNachAbs3 .nein .offen = .offen ∧
    anordnungNachAbs3 .ja .offen = .offen ∧ anordnungNachAbs3 .offen .ja = .offen := by decide

theorem anordnung_monoton_vereinfachung (i : Wertung) : Monoton (fun v : Wertung => anordnungNachAbs3 v i) := by
  intro x y h
  cases i <;> cases x <;> cases y <;>
    simp_all [anordnungNachAbs3, Verfeinerbar.Verfeinert, Wertung.Verfeinert]

theorem anordnung_monoton_interesse (v : Wertung) : Monoton (fun i : Wertung => anordnungNachAbs3 v i) := by
  intro x y h
  cases v <;> cases x <;> cases y <;>
    simp_all [anordnungNachAbs3, Verfeinerbar.Verfeinert, Wertung.Verfeinert]

theorem bestellung_beispiele :
    bestellungDesGerichts true false .besteht = .besteht ∧ bestellungDesGerichts true false .ausgeschlossen = .ausgeschlossen ∧
    bestellungDesGerichts true true .besteht = .nichtGeregelt ∧ bestellungDesGerichts false false .besteht = .nichtGeregelt := by decide

theorem bestellung_wortlaut_und_rechtsprechung :
    gerichtlicheBestellungWortlaut .fuerEinzelne true false .besteht = .nichtGeregelt ∧
    gerichtlicheBestellungNachRechtsprechung .fuerEinzelne true false .besteht = .ausgeschlossen ∧
    gerichtlicheBestellungWortlaut .gemeinschaftlich true false .besteht = .besteht ∧
    gerichtlicheBestellungNachRechtsprechung .gemeinschaftlich true false .besteht = .besteht := by decide

theorem vollmacht_beispiele :
    vollmachtWirksam false = .ausgeschlossen ∧ vollmachtWirksam true = .nichtGeregelt := by decide

/-! ## Zustellungsbevollmächtigter bei fehlender Abgabestelle (§ 98) -/

/-- Wirksamkeit der Vollmacht des Zustellungsbevollmächtigten nach § 98: Es gilt § 97 Abs 5, also keine Abgabestelle im Inland, keine wirksame Vollmacht.
    @key p98/abs2 -/
def zustellungsbevollmaechtigterNach98 (abgabestelleImInland : Bool) : Ausgang := vollmachtWirksam abgabestelleImInland

/-- Kann das Gericht den Auftrag nach § 98 erteilen, nach dem Wortlaut? Wenn die Partei oder der Bevollmächtigte keine Abgabestelle im Inland hat und die
    Frist mindestens vierzehn Tage beträgt (`besteht`); bei kürzerer Frist ist der Auftrag nach dem Wortlaut („mindestens vierzehntägig“) nicht vorgesehen
    (`ausgeschlossen`, Lesart); hat der Adressat eine Abgabestelle im Inland, sagt die Bestimmung nichts (`nichtGeregelt`).
    @key p98/abs1/satz1 -/
def auftragWortlaut (abgabestelleImInland : Bool) (fristTage : Nat) : Ausgang :=
  if abgabestelleImInland then .nichtGeregelt else if 14 ≤ fristTage then .besteht else .ausgeschlossen

/-- Kann das Gericht den Auftrag erteilen, nach OGH RS0129145? Im Anwendungsbereich des Unionsrechts nicht (`ausgeschlossen`); ist dessen Anwendbarkeit
    offen, ist es das Ergebnis auch, wenn nach dem Wortlaut etwas bestünde.
    @key p98/abs1/satz1 -/
def auftragNachRechtsprechung (abgabestelleImInland : Bool) (fristTage : Nat) (unionsrechtAnwendbar : Wertung) : Ausgang :=
  match auftragWortlaut abgabestelleImInland fristTage, unionsrechtAnwendbar with
  | .besteht, .ja => .ausgeschlossen
  | .besteht, .offen => .offen
  | a, _ => a

/-- Das Ende der Frist zur Namhaftmachung: Zustellung des Auftrags plus die bestimmten Tage, bei Ende an einem Samstag, Sonntag, Feiertag oder Karfreitag der
    nächste andere Tag (`Bevollmaechtigte34.tagesfristEnde`). § 126 Abs 1 nennt richterliche Fristen ausdrücklich; die vom Gericht bestimmte Frist fällt darunter.
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    @key p98/abs1/satz1 (Frist)
    @key 20011087/p1/abs1 -/
abbrev befolgungsfristEnde (k : Fristkalender) (zustellungDesAuftrags : Tag) (fristTage : Nat) : Tag :=
  letzterTag (fun a => AustrianLawLean.ZPO.Bevollmaechtigte34.tagesfristEnde k a fristTage) zustellungDesAuftrags

/-- Wurde dem Auftrag fristgerecht nachgekommen? Wenn der Zustellungsbevollmächtigte spätestens am Fristende namhaft gemacht wurde.
    @key p98/abs1/satz2 (fristgerecht) -/
def fristgerechtBefolgt (k : Fristkalender) (zustellungDesAuftrags : Tag) (fristTage : Nat) (namhaftGemachtAm : Tag) : Bool :=
  AustrianLawLean.ZPO.VerfahrenshilfeFristlauf.rechtzeitig k zustellungDesAuftrags fristTage namhaftGemachtAm

/-- Die Lage nach dem Auftrag. Alle Tatsachen sind Pflichtfelder. -/
structure Lage98 where
  /-- Ein Auftrag nach Abs 1 Satz 1 wurde erteilt. -/
  auftragErteilt : Bool
  /-- Dem Auftrag wurde fristgerecht nachgekommen. -/
  fristgerechtBefolgt : Bool
  /-- Ein geeigneter Zustellungsbevollmächtigter wurde namhaft gemacht oder eine Abgabestelle im Inland bekannt gegeben (Ende der Übersendung ohne
      Zustellnachweis). -/
  abgeholfen : Bool
  /-- Im Auftrag wurde auf die Rechtsfolge hingewiesen. -/
  hinweisImAuftrag : Bool

/-- Treten die Voraussetzungen der Übersendung ohne Zustellnachweis ein? Wenn der Auftrag erteilt, nicht fristgerecht befolgt und noch nicht abgeholfen
    wurde. -/
def uebersendungOhneNachweis (l : Lage98) : Bool := l.auftragErteilt && !l.fristgerechtBefolgt && !l.abgeholfen

/-- Gilt das Schriftstück 14 Tage nach der Aufgabe zur Post als zugestellt, nach dem Wortlaut? Wenn die Voraussetzungen der Übersendung eingetreten sind
    (`besteht`), unabhängig vom Hinweis; sonst sagt die Bestimmung nichts.
    @key p98/abs1/satz2-3 -/
def zustellfiktionWortlaut (l : Lage98) : Ausgang :=
  if uebersendungOhneNachweis l then .besteht else .nichtGeregelt

/-- Gilt die Zustellfiktion nach der Rechtsprechung? Nicht ohne Rechtsfolgenhinweis (RS0127044) und nicht im Anwendungsbereich des Unionsrechts
    (RS0129144, RS0129864): jeweils `ausgeschlossen`; ist die Anwendbarkeit offen, ist das Ergebnis `offen`. Ein fehlender Hinweis steht fest und schlägt
    die offene Wertung.
    @key p98/abs1/satz4 -/
def zustellfiktionNachRechtsprechung (l : Lage98) (unionsrechtAnwendbar : Wertung) : Ausgang :=
  if !uebersendungOhneNachweis l then .nichtGeregelt
  else if !l.hinweisImAuftrag then .ausgeschlossen
  else match unionsrechtAnwendbar with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen

/-- Der Tag, an dem das Schriftstück als zugestellt gilt: 14 Tage nach der Aufgabe zur Post (ohne Verschiebung).
    @key p98/abs1/satz3 -/
def zustellfiktionTag (aufgabeZurPost : Tag) : Tag := aufgabeZurPost + 14

/-- Muster-Lage: Auftrag erteilt, nicht befolgt, nicht abgeholfen, Hinweis erteilt. -/
def musterLage : Lage98 :=
  { auftragErteilt := true, fristgerechtBefolgt := false, abgeholfen := false, hinweisImAuftrag := true }

theorem zustellungsbevollmaechtigter_beispiele :
    zustellungsbevollmaechtigterNach98 false = .ausgeschlossen ∧ zustellungsbevollmaechtigterNach98 true = .nichtGeregelt := by decide

theorem auftragswortlaut_beispiele :
    auftragWortlaut false 14 = .besteht ∧ auftragWortlaut false 13 = .ausgeschlossen ∧
    auftragWortlaut true 14 = .nichtGeregelt ∧ auftragWortlaut false 30 = .besteht := by decide

theorem unionsrecht_auftrag_beispiele :
    auftragNachRechtsprechung false 14 .ja = .ausgeschlossen ∧ auftragNachRechtsprechung false 14 .nein = .besteht ∧
    auftragNachRechtsprechung false 14 .offen = .offen ∧ auftragNachRechtsprechung true 14 .ja = .nichtGeregelt ∧
    auftragNachRechtsprechung false 13 .ja = .ausgeschlossen := by decide

/-- Beispiele: Zustellung am Montag, 7. 12. 2026 mit 14 Tagen endet am Montag, 21. 12.; mit 15 Tagen am Dienstag, 22. 12. Zustellung am Dienstag, 8. 12. (Feiertag) mit
    14 Tagen endet am Dienstag, 22. 12. Zustellung am Samstag, 12. 12. mit 14 Tagen ergibt Samstag, 26. 12. (Feiertag), das Ende ist Montag, 28. 12. -/
theorem frist_beispiele :
    befolgungsfristEnde (argKalender .offen) (tagNr 2026 12 7) 14 = tagNr 2026 12 21 ∧
    befolgungsfristEnde (argKalender .offen) (tagNr 2026 12 7) 15 = tagNr 2026 12 22 ∧
    befolgungsfristEnde (argKalender .offen) (tagNr 2026 12 8) 14 = tagNr 2026 12 22 ∧
    befolgungsfristEnde (argKalender .offen) (tagNr 2026 12 12) 14 = tagNr 2026 12 28 := by
  decide +kernel

theorem befolgung_beispiele :
    fristgerechtBefolgt (argKalender .offen) (tagNr 2026 12 7) 14 (tagNr 2026 12 21) = true ∧
    fristgerechtBefolgt (argKalender .offen) (tagNr 2026 12 7) 14 (tagNr 2026 12 22) = false := by
  decide +kernel

theorem fiktion_beispiele :
    zustellfiktionWortlaut musterLage = .besteht ∧
    zustellfiktionWortlaut { musterLage with fristgerechtBefolgt := true } = .nichtGeregelt ∧
    zustellfiktionWortlaut { musterLage with abgeholfen := true } = .nichtGeregelt ∧
    zustellfiktionWortlaut { musterLage with auftragErteilt := false } = .nichtGeregelt := by decide

theorem fiktionstag_beispiele :
    zustellfiktionTag (tagNr 2026 12 1) = tagNr 2026 12 15 ∧ zustellfiktionTag (tagNr 2026 12 18) = tagNr 2027 1 1 := by decide +kernel

theorem hinweis_wortlaut_und_rechtsprechung :
    zustellfiktionWortlaut { musterLage with hinweisImAuftrag := false } = .besteht ∧
    zustellfiktionNachRechtsprechung { musterLage with hinweisImAuftrag := false } .nein = .ausgeschlossen ∧
    zustellfiktionNachRechtsprechung { musterLage with hinweisImAuftrag := false } .offen = .ausgeschlossen ∧
    zustellfiktionNachRechtsprechung musterLage .nein = .besteht := by decide

theorem unionsrecht_wortlaut_und_rechtsprechung :
    zustellfiktionWortlaut musterLage = .besteht ∧
    zustellfiktionNachRechtsprechung musterLage .ja = .ausgeschlossen ∧
    zustellfiktionNachRechtsprechung musterLage .offen = .offen ∧
    zustellfiktionNachRechtsprechung { musterLage with abgeholfen := true } .ja = .nichtGeregelt := by decide

theorem zustellfiktion_monoton (l : Lage98) : Monoton (fun w : Wertung => zustellfiktionNachRechtsprechung l w) := by
  intro x y h
  obtain ⟨a, b, c, d⟩ := l
  cases x <;> cases y <;> cases a <;> cases b <;> cases c <;> cases d <;>
    simp_all [zustellfiktionNachRechtsprechung, uebersendungOhneNachweis, Verfeinerbar.Verfeinert, Wertung.Verfeinert]

/-! ## Pflichten des Zustellungsbevollmächtigten (§ 99) -/

/-- Hat der Zustellungsbevollmächtigte die Schriftstücke jeweils ohne Aufschub zu übersenden? Der für eine einzelne Person bestellte ja (`besteht`); für
    den gemeinschaftlichen sagt Satz 1 nichts.
    @key p99/t1/satz1 -/
def uebersendungspflicht (b : Bestellung) : Ausgang :=
  match b with
  | .fuerEinzelne => .besteht
  | .gemeinschaftlich => .nichtGeregelt

/-- Hat der Zustellungsbevollmächtigte unverzüglich Einsicht zu gewähren und Abschriften zu ermöglichen? Der gemeinschaftliche, wenn nicht durch Vereinbarung
    etwas anderes bestimmt ist (`besteht`); bei Vereinbarung und für den einzelnen sagt Satz 2 nichts.
    @key p99/t1/satz2 -/
def einsichtspflicht (b : Bestellung) (vereinbarungAnderes : Bool) : Ausgang :=
  match b with
  | .gemeinschaftlich => if vereinbarungAnderes then .nichtGeregelt else .besteht
  | .fuerEinzelne => .nichtGeregelt

theorem uebersendung_beispiele :
    uebersendungspflicht .fuerEinzelne = .besteht ∧ uebersendungspflicht .gemeinschaftlich = .nichtGeregelt := by decide

theorem einsicht_beispiele :
    einsichtspflicht .gemeinschaftlich false = .besteht ∧ einsichtspflicht .gemeinschaftlich true = .nichtGeregelt ∧
    einsichtspflicht .fuerEinzelne false = .nichtGeregelt := by decide

/-! ## Zustellung an Samstagen, Sonntagen, Feiertagen und zur Nachtzeit (§ 100) -/

/-- Ist der Tag ein Samstag, Sonntag oder gesetzlicher Feiertag? Die Feiertage sind die des ARG (Annahme). -/
def ruhetag (t : Tag) : Bool :=
  decide (5 ≤ wtNr t) || AustrianLawLean.ARG.Feiertage.istFeiertag (AustrianLawLean.AVG.Fristen.Datum.ofTag t)

/-- Ist für die Zustellung die Erlaubnis des Gerichts erforderlich? An einem Ruhetag oder zur Nachtzeit, sofern die Zustellung nicht durch die Post vollzogen wird.
    @key p100/abs3 -/
def erlaubnisErforderlich (t : Tag) (nachtzeit durchPost : Bool) : Bool := (ruhetag t || nachtzeit) && !durchPost

/-- Ist die Zustellung ohne Erlaubnis ausgeschlossen? Wenn die Erlaubnis erforderlich ist und fehlt (`ausgeschlossen`); mit Erlaubnis sagt die Bestimmung
    nichts weiter (kein Umkehrschluss aus „nur“).
    @key p100/abs1/satz1 -/
def zustellungOhneErlaubnis (t : Tag) (nachtzeit durchPost erlaubnis : Bool) : Ausgang :=
  if erlaubnisErforderlich t nachtzeit durchPost && !erlaubnis then .ausgeschlossen else .nichtGeregelt

/-- Ist die Erlaubnis zu erteilen? Nur bei Dringlichkeit; ohne Dringlichkeit nicht (`ausgeschlossen`), mit ihr sagt Satz 2 nichts (`nichtGeregelt`), bei offener
    Dringlichkeit ist es `offen`.
    @key p100/abs1/satz2 -/
def erlaubnisZuErteilen (dringlich : Wertung) : Ausgang :=
  match dringlich with
  | .ja => .nichtGeregelt
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- Ist die Erlaubnis auf dem Schriftstück ersichtlich zu machen? Ja (`besteht`), wenn sie erteilt wurde.
    @key p100/abs1/satz3 -/
def erlaubnisErsichtlichZuMachen (erlaubnisErteilt : Bool) : Ausgang :=
  if erlaubnisErteilt then .besteht else .nichtGeregelt

/-- Ist der Beschluss über die Erlaubnis anfechtbar? Nein (`ausgeschlossen`), gleich ob sie erteilt oder verweigert wurde.
    @key p100/abs2 -/
def erlaubnisbeschlussRechtsmittel (beschlussUeberErlaubnis : Bool) : Ausgang :=
  if beschlussUeberErlaubnis then .ausgeschlossen else .nichtGeregelt

theorem ruhetag_beispiele :
    -- Montag, 7. 12. 2026 ist ein Werktag, Dienstag, 8. 12. ein Feiertag, Freitag, 11. 12. ein Werktag, Samstag, 12. 12. und Sonntag, 13. 12. sind Ruhetage
    ruhetag (tagNr 2026 12 7) = false ∧ ruhetag (tagNr 2026 12 8) = true ∧
    ruhetag (tagNr 2026 12 12) = true ∧ ruhetag (tagNr 2026 12 13) = true ∧ ruhetag (tagNr 2026 12 9) = false ∧
    ruhetag (tagNr 2026 12 11) = false := by
  decide +kernel

theorem erlaubnis_beispiele :
    -- Samstag, 12. 12. 2026 (Ruhetag); Montag, 7. 12. 2026 (Werktag)
    erlaubnisErforderlich (tagNr 2026 12 12) false false = true ∧ erlaubnisErforderlich (tagNr 2026 12 12) false true = false ∧
    erlaubnisErforderlich (tagNr 2026 12 7) false false = false ∧ erlaubnisErforderlich (tagNr 2026 12 7) true false = true ∧
    erlaubnisErforderlich (tagNr 2026 12 7) true true = false ∧
    zustellungOhneErlaubnis (tagNr 2026 12 12) false false false = .ausgeschlossen ∧
    zustellungOhneErlaubnis (tagNr 2026 12 12) false false true = .nichtGeregelt ∧
    zustellungOhneErlaubnis (tagNr 2026 12 12) false true false = .nichtGeregelt ∧
    zustellungOhneErlaubnis (tagNr 2026 12 7) false false false = .nichtGeregelt ∧
    zustellungOhneErlaubnis (tagNr 2026 12 7) true false false = .ausgeschlossen := by
  decide +kernel

theorem erlaubnisgrund_beispiele :
    erlaubnisZuErteilen .nein = .ausgeschlossen ∧ erlaubnisZuErteilen .ja = .nichtGeregelt ∧ erlaubnisZuErteilen .offen = .offen := by decide

theorem erlaubnisgrund_monoton : Monoton erlaubnisZuErteilen := by
  intro x y h
  cases x <;> cases y <;> simp_all [erlaubnisZuErteilen, Verfeinerbar.Verfeinert, Wertung.Verfeinert]

theorem erlaubnisvermerk_beispiele :
    erlaubnisErsichtlichZuMachen true = .besteht ∧ erlaubnisErsichtlichZuMachen false = .nichtGeregelt := by decide

theorem erlaubnisrechtsmittel_beispiele :
    erlaubnisbeschlussRechtsmittel true = .ausgeschlossen ∧ erlaubnisbeschlussRechtsmittel false = .nichtGeregelt := by decide

/-! ## Ersatzzustellung (§ 103) -/

/-- Die Art des Verfahrens. -/
inductive Verfahrensart where
  /-- Streitiges Verfahren (Zivilprozess). -/
  | streitig
  /-- Außerstreitverfahren. -/
  | ausserstreit
  deriving DecidableEq, Repr

/-- Darf die Ersatzzustellung erfolgen, nach dem Wortlaut? Nicht an eine in § 16 Abs 2 ZustG genannte Person, die als (formeller) Gegner des Empfängers beteiligt
    ist (`ausgeschlossen`); sonst sagt § 103 nichts.
    @key p103/t1 -/
def ersatzzustellungWortlaut (genanntInParagraph16Abs2 formellerGegner : Bool) : Ausgang :=
  if genanntInParagraph16Abs2 && formellerGegner then .ausgeschlossen else .nichtGeregelt

/-- Darf die Ersatzzustellung erfolgen, nach OGH RS0006072? Als Gegner zählt im Außerstreitverfahren auch, wer Rechte hat, die zu denen des Empfängers im
    Widerstreit stehen können.
    @key p103/t1 -/
def ersatzzustellungNachRechtsprechung (art : Verfahrensart) (genanntInParagraph16Abs2 formellerGegner widerstreitendeRechte : Bool) : Ausgang :=
  if genanntInParagraph16Abs2 && (formellerGegner || (decide (art = .ausserstreit) && widerstreitendeRechte)) then .ausgeschlossen
  else .nichtGeregelt

theorem ersatzzustellung_beispiele :
    ersatzzustellungWortlaut true true = .ausgeschlossen ∧ ersatzzustellungWortlaut true false = .nichtGeregelt ∧
    ersatzzustellungWortlaut false true = .nichtGeregelt := by decide

theorem gegner_wortlaut_und_rechtsprechung :
    ersatzzustellungWortlaut true false = .nichtGeregelt ∧
    ersatzzustellungNachRechtsprechung .ausserstreit true false true = .ausgeschlossen ∧
    ersatzzustellungNachRechtsprechung .streitig true false true = .nichtGeregelt ∧
    ersatzzustellungNachRechtsprechung .streitig true true false = .ausgeschlossen ∧
    ersatzzustellungNachRechtsprechung .ausserstreit false false true = .nichtGeregelt := by decide

/-! ## Zustellung von Klagen (§ 106) -/

/-- Ist die Zustellung mit Zustellnachweis vorgeschrieben? Für Klagen ja (`besteht`).
    @key p106/abs1/satz1 -/
def zustellnachweisPflicht (istKlage : Bool) : Ausgang :=
  if istKlage then .besteht else .nichtGeregelt

/-- Ist die Zustellung der Klage wirksam, nach OLG RW0000508? Ohne Zustellnachweis nicht (`ausgeschlossen`); sonst sagt der Rechtssatz nichts.
    @key p106/abs1/satz1 -/
def klagezustellungWirksam (istKlage mitZustellnachweis : Bool) : Ausgang :=
  if istKlage && !mitZustellnachweis then .ausgeschlossen else .nichtGeregelt

/-- Ist die Zustellung der Klage an einen Ersatzempfänger zulässig? Ja (`besteht`); ist der Ersatzempfänger eine in § 16 Abs 2 ZustG genannte Person, die als
    Gegner beteiligt ist, sagt der Wortlaut nicht, ob § 103 vorgeht: `offen`.
    @key p106/abs1/satz2 -/
def klageAnErsatzempfaenger (anErsatzempfaenger genanntInParagraph16Abs2 alsGegnerBeteiligt : Bool) : Ausgang :=
  if !anErsatzempfaenger then .nichtGeregelt
  else if genanntInParagraph16Abs2 && alsGegnerBeteiligt then .offen
  else .besteht

/-- Genügt bei der Zustellung im Ausland die Einhaltung des Rechts des Zustellstaates? Wenn die Behörden des Zustellstaates zustellen und dessen Vorschriften
    eingehalten wurden (`besteht`), außer die Anwendung wäre mit Art 6 EMRK unvereinbar (`ausgeschlossen`); sonst sagt Abs 2 nichts.
    @key p106/abs2/satz1-2 -/
def auslandszustellungGenuegt (durchBehoerdenDesZustellstaats vorschriftenEingehalten : Bool) (art6Unvereinbar : Wertung) : Ausgang :=
  if durchBehoerdenDesZustellstaats && vorschriftenEingehalten then
    match art6Unvereinbar with
    | .nein => .besteht
    | .ja => .ausgeschlossen
    | .offen => .offen
  else .nichtGeregelt

theorem klage_beispiele :
    zustellnachweisPflicht true = .besteht ∧ zustellnachweisPflicht false = .nichtGeregelt := by decide

theorem klage_pflicht_und_wirksamkeit :
    zustellnachweisPflicht true = .besteht ∧ klagezustellungWirksam true false = .ausgeschlossen ∧
    klagezustellungWirksam true true = .nichtGeregelt ∧ klagezustellungWirksam false false = .nichtGeregelt := by decide

theorem ersatzempfaenger_beispiele :
    klageAnErsatzempfaenger true false false = .besteht ∧ klageAnErsatzempfaenger true true false = .besteht ∧
    klageAnErsatzempfaenger true true true = .offen ∧ klageAnErsatzempfaenger false true true = .nichtGeregelt := by decide

theorem ausland_beispiele :
    auslandszustellungGenuegt true true .nein = .besteht ∧ auslandszustellungGenuegt true true .ja = .ausgeschlossen ∧
    auslandszustellungGenuegt true true .offen = .offen ∧ auslandszustellungGenuegt false true .nein = .nichtGeregelt ∧
    auslandszustellungGenuegt true false .nein = .nichtGeregelt := by decide

theorem auslandszustellung_monoton (a b : Bool) : Monoton (fun w : Wertung => auslandszustellungGenuegt a b w) := by
  intro x y h
  cases a <;> cases b <;> cases x <;> cases y <;>
    simp_all [auslandszustellungGenuegt, Verfeinerbar.Verfeinert, Wertung.Verfeinert]

/-- **Frühjahr 2020:** Auftrag am 16. 3. zugestellt, 14 Tage: das Ende ist der 15. 5., nicht der 30. 3. -/
theorem befolgungsfrist_fruehjahr2020 :
    befolgungsfristEnde (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 3 16) 14 = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) ∧
    fristgerechtBefolgt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 3 16) 14 (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) = true ∧
    fristgerechtBefolgt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 3 16) 14 (AustrianLawLean.AVG.Fristen.tagNr 2020 5 16) = false := by decide +kernel

/-- Dem Auftrag ist genau dann fristgerecht nachgekommen, wenn der Zustellungsbevollmächtigte nicht nach dem Fristende namhaft gemacht wird. -/
theorem fristgerechtBefolgt_iff_fristende (k : Fristkalender) (z t : Tag) (n : Nat) :
    fristgerechtBefolgt k z n t = true ↔ t ≤ befolgungsfristEnde k z n := by
  simp [fristgerechtBefolgt, AustrianLawLean.ZPO.VerfahrenshilfeFristlauf.rechtzeitig, befolgungsfristEnde]

end AustrianLawLean.ZPO.Zustellungsbevollmaechtigter
