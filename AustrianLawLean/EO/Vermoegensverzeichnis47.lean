import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Bewilligung7
import AustrianLawLean.EO.Vollstreckungsorgan24
import AustrianLawLean.EO.Vollzug16
import AustrianLawLean.EO.Mitwirkung27a
import AustrianLawLean.EO.Exekutionspaket19

/-!
# Vermögensverzeichnis, Haft, neuerliche Abgabe (§§ 47, 48, 49 EO)

Das Modul erfasst die Pflicht des Verpflichteten, nach einem erfolglosen Vollzug der Fahrnisexekution oder einer erfolglosen Forderungsexekution nach § 295 ein Vermögensverzeichnis abzugeben, den Inhalt des Verzeichnisses, seine Aufnahme durch Gericht oder Vollstreckungsorgan, das Verlangen der Finanzprokuratur und der Verwaltungsbehörden und zusätzliche Fragen (§ 47); die zwangsweise Vorführung mit zwei weiteren Versuchen, die Haft zur Erzwingung mit ihrer Höchstdauer von sechs Monaten, die Abgabe aus der Haft und den Verlust der Wirksamkeit der Verhängung nach einem Jahr (§ 48); die Sperre der neuerlichen Abgabe und der neuerlichen Haft ohne Glaubhaftmachung späteren Vermögenserwerbs für ein Jahr und die Übersendung des letzten Verzeichnisses (§ 49). Das Vollstreckungsorgan rechnet `Mitwirkung27a.alsOrgan27a`, den offenen Fristrahmen `Bewilligung7.rahmen7`, ‚mehr als ein Jahr‘ `Exekutionspaket19.mehrAlsEinJahr49`, die Sichten `Zustaendigkeit5b.beide5b`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 47 (`NOR40233559`), § 48 (`NOR40233560`), § 49 (`NOR40233561`).

Zitate:
* **§ 47 EO:**
  * § 47 Abs 1 Satz 1: „Wenn der betreibende Gläubiger nichts anderes beantragt, hat der Verpflichtete unter Angabe seines Geburtsdatums gegenüber dem Gericht sein gesamtes Vermögen anzugeben (Vermögensverzeichnis), wenn“
  * § 47 Abs 1 Z 1 Satz 1: „der Vollzug einer Exekution auf bewegliche Sachen am Vollzugsort oder zumindest an dem Vollzugsort erfolglos geblieben ist, an dem der Verpflichtete seinen gewöhnlichen Aufenthalt hat oder sein Unternehmen betreibt.“
  * § 47 Abs 1 Z 1 Satz 2: „Erfolglos geblieben ist der Vollzug, wenn beim Verpflichteten keine pfändbaren Sachen oder nur solche Sachen vorgefunden wurden, deren Unzulänglichkeit sich mit Rücksicht auf ihren geringen Wert oder auf die daran zugunsten anderer Gläubiger bereits begründeten Pfandrechte klar ergibt oder die von dritten Personen in Anspruch genommen werden, oder wenn“
  * § 47 Abs 1 Z 2: „eine Forderungsexekution nach § 295 erfolglos geblieben ist, weil der Dachverband der Sozialversicherungsträger die Anfrage des Gerichts nach § 295 nicht positiv beantwortet hat, oder wenn der Erlös dieser Exekution voraussichtlich nicht ausreichen wird, die vollstreckbare Forderung samt Nebengebühren im Lauf eines Jahres zu tilgen.“
  * § 47 Abs 2 Satz 1: „Im Vermögensverzeichnis hat der Verpflichtete insbesondere“
  * § 47 Abs 2 Z 1: „bei Vermögensstücken anzugeben, wo sie sich befinden; bei Sachen, die zugleich gepfändet werden, genügt ein Hinweis auf das Pfändungsprotokoll;“
  * § 47 Abs 2 Z 2 Satz 1: „bei Forderungen die Person des Schuldners und den Schuldgrund anzugeben.“
  * § 47 Abs 2 Z 2 Satz 2: „Ist eine Forderung streitig oder vermutlich nicht zur Gänze einbringlich, so ist darauf hinzuweisen.“
  * § 47 Abs 2 Z 2 Satz 3: „Die Beweismittel sind zu bezeichnen.“
  * § 47 Abs 2 Schlussteil Satz 1: „Die Angaben des Verpflichteten sind, soweit sie nicht unpfändbare oder wertlose Sachen betreffen, vom Gericht oder Vollstreckungsorgan zu Protokoll zu nehmen.“
  * § 47 Abs 2 Schlussteil Satz 2: „Hiebei ist das auf der Internet Website des Bundesministeriums für Justiz kundgemachte Formular zu verwenden.“
  * § 47 Abs 2 Schlussteil Satz 3: „Der Verpflichtete ist über die Straffolgen zu belehren; es ist ihm Einsicht in das aufgenommene Protokoll zu gewähren.“
  * § 47 Abs 2 Schlussteil Satz 4: „Dies sowie die Richtigkeit und Vollständigkeit seiner Angaben hat er mit seiner Unterschrift zu bestätigen.“
  * § 47 Abs 3 Satz 1: „Die Finanzprokuratur, die Abgabenbehörden oder das Amt für Betrugsbekämpfung, soweit diese nach den geltenden Vorschriften anstelle der Finanzprokuratur einzuschreiten berufen sind, und jede Verwaltungsbehörde können verlangen, dass der Verpflichtete gegenüber dem Gericht ein Vermögensverzeichnis abgibt, wenn die verwaltungs- oder abgabenbehördliche Exekution zur Hereinbringung der Steuern, der Zuschläge und der den Steuern hinsichtlich der Einbringung gleichgehaltenen Leistungen erfolglos geblieben ist.“
  * § 47 Abs 3 Satz 2: „Der Antrag ist bei dem Bezirksgericht zu stellen, in dessen Sprengel die Exekution erfolglos versucht wurde.“
  * § 47 Abs 4: „Das Exekutionsgericht kann auf Anregung des betreibenden Gläubigers oder von Amts wegen noch andere nach den gegebenen Verhältnissen zur Ermittlung der herauszugebenden oder in Exekution zu ziehenden Sachen dienliche Fragen in das Vermögensverzeichnis aufnehmen.“
* **§ 48 EO:**
  * § 48 Abs 1 Satz 1: „Erscheint der ordnungsgemäß geladene Verpflichtete ohne genügende Entschuldigung nicht bei Gericht, um das Vermögensverzeichnis abzugeben, so hat das Gericht die zwangsweise Vorführung des Verpflichteten anzuordnen.“
  * § 48 Abs 1 Satz 2: „Der Auftrag an das Vollstreckungsorgan zur zwangsweisen Vorführung erfasst auch die Aufnahme des Vermögensverzeichnisses.“
  * § 48 Abs 1 Satz 3: „Kann der Verpflichtete nicht vorgeführt werden, weil er nicht angetroffen wurde, so sind zwei weitere Versuche durchzuführen.“
  * § 48 Abs 2 Satz 1: „Wenn der Verpflichtete die Abgabe des Vermögensverzeichnisses vor Gericht ungerechtfertigter Weise verweigert, hat das Exekutionsgericht zu deren Erzwingung die Haft zu verhängen.“
  * § 48 Abs 2 Satz 2: „Die Haft ist nach den §§ 360 bis 366 zu vollziehen.“
  * § 48 Abs 2 Satz 3: „Sie darf in ihrer Gesamtdauer sechs Monate nicht überschreiten und endet, sobald der Verpflichtete das Vermögensverzeichnis abgibt.“
  * § 48 Abs 2 Satz 4: „Das Gericht kann die Haft auch dann verhängen, wenn eine Vorführung nach Abs. 1 gescheitert ist und die Verhängung der Haft bis zur Abgabe des Vermögensverzeichnisses vor Gericht erforderlich ist, um die Vorführung zu ermöglichen.“
  * § 48 Abs 3: „Auf Antrag des verhafteten Verpflichteten ist diesem unverzüglich vom Vollstreckungsorgan des Exekutionsgerichts oder des Bezirksgerichts des Haftorts die Abgabe des Vermögensverzeichnisses zu ermöglichen.“
  * § 48 Abs 4 Satz 1: „Die Verhängung der Haft verliert ihre Wirksamkeit, wenn sie nicht innerhalb eines Jahres vollzogen worden ist.“
  * § 48 Abs 4 Satz 2: „Der Verpflichtete kann jedoch neuerlich zur Abgabe eines Vermögensverzeichnisses verhalten werden.“
  * § 48 Abs 4 Satz 3: „Auch die Haft kann unter den in Abs. 2 bezeichneten Voraussetzungen neuerlich verhängt werden.“
* **§ 49 EO:**
  * § 49 Abs 1 Satz 1: „Wer ein Vermögensverzeichnis abgegeben hat, ist zur neuerlichen Abgabe auch dritten Gläubigern gegenüber nur dann verpflichtet, wenn glaubhaft gemacht wird, dass er später Vermögen erworben habe.“
  * § 49 Abs 1 Satz 2: „Gleicher Glaubhaftmachung bedarf es, wenn nach Vollziehung der sechsmonatigen Haft nach § 48 gegen den Verpflichteten neuerlich zur Erzwingung der Abgabe eines Vermögensverzeichnisses die Haft verhängt werden soll.“
  * § 49 Abs 1 Satz 3: „Der Glaubhaftmachung bedarf es jedoch in beiden Fällen nicht, wenn seit Vollziehung der Haft oder Abgabe des Vermögensverzeichnisses mehr als ein Jahr vergangen sind.“
  * § 49 Abs 2: „Sind zwar die Voraussetzungen zur Abgabe eines Vermögensverzeichnisses nach § 47 Abs. 1 gegeben, ist aber eine neuerliche Abgabe eines Vermögensverzeichnisses unzulässig, so ist dem betreibenden Gläubiger eine Ausfertigung des zuletzt abgegebenen Vermögensverzeichnisses zu übersenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 47 (52 Treffer, nur die ersten zehn gelesen), § 48 (1 Treffer, gelesen), § 49 (10 Treffer, alle gelesen). VwGH/VfGH: nicht abgefragt. Mehrere Rechtssätze betreffen den früheren Offenbarungseid (frühere Fassung). Rechtssätze im Wortlaut:
* § 47, OGH **RS0001804** (`ECLI:AT:OGH0002:1969:RS0001804`, 3Ob87/69; 6Ob206/74 (6Ob207/74); 3Ob213/12p; 2Ob81/23k; 2023-06-27): »Erbserklärte Erben haben für die Verlassenschaft den Offenbarungseid abzulegen. Wer bei einer Mehrheit von in Frage kommenden Vertretern zur Eidesleistung heranzuziehen ist, hat nicht das Gericht nach freiem Ermessen zu bestimmen; die Bezeichnung der eidespflichtigen Personen obliegt vielmehr dem betreibenden Gläubiger.« Einordnung: Wer für eine Verlassenschaft abgibt; nicht modelliert (der Verpflichtete ist keine Eingabe).
* § 47, OGH **RS0001705** (`ECLI:AT:OGH0002:1982:RS0001705`, 10Os183/82; 10Os184/83; 10Os134/85; 10Os157/85; 13Os32/21m; 2021-05-19): »a) Beim Offenbarungseid sind ohne Rücksicht auf ihre konkrete Verwertbarkeit im Einzelfall alle effektiven Bestandteile des wirtschaftlichen Schuldnervermögens zur Zeit der Eidesleistung anzugeben, also auch bedingte, betagte, uneinbringliche und zweifelhafte Ansprüche (10 Os 66/81 u.a.); b) ein Bankkonto ist demnach nur dann anzugeben, wenn es zu dieser Zeit ein Guthaben aufweist; die bloße Möglichkeit eines künftigen Aktivsaldos ist dabei ohne Belang.« Einordnung: Strafsenate (frühere Fassung, Offenbarungseid); gerechnet in `anzugebenNach47` (siehe Spannungen).
* § 47, OGH **RS0001697** (`ECLI:AT:OGH0002:1981:RS0001697`, 10Os66/81; 10Os183/82; 10Os126/84; 10Os134/85; 11Os5/20z; 2020-08-26): »Schon aus dem allgemein bekannten Sinn und Zweck eines Offenbarungseides, dem Gläubiger zur Wahl eines Befriedigungsobjektes die Kenntnis hiefür in Betracht kommender Vermögenswerte zu vermitteln, ergibt sich, daß ausnahmslos alle Vermögenswerte, also auch bedingte, betagte, uneinbringliche und zweifelhafte (hier: Pflichtteils-) Ansprüche, in das zu beschwörende Vermögensverzeichnis aufzunehmen sind.« Einordnung: Bestätigt den Wortlaut (‚gesamtes Vermögen‘); `anzugebenNach47` gibt zweifelhaften Forderungen `besteht`.
* § 47, LG Klagenfurt **RKL0000026** (`ECLI:AT:LGKL729:2007:RKL0000026`, 1R259/07v; 2007-10-12; Gericht zweiter Instanz): »Ergänzung des Vermögensbekenntnisses,Interventionskosten, Substitution eines am Sitz des Exekutionsgerichtes ansässigen Rechtsanwaltes« Einordnung: Nur Schlagworte ohne Rechtssatz; Kosten nicht modelliert.
* § 47, OGH **RS0113235** (`ECLI:AT:OGH0002:2000:RS0113235`, 3Ob166/99d; 2000-02-29): »Aufträge vom betreibenden Gläubiger zur Vorlage von Urkunden sind bei der Aufnahme eines Vermögensverzeichnisses nicht vorgesehen. Es dürfen nur zusätzliche Fragen des betreibenden Gläubigers in das Vermögensverzeichnis aufgenommen werden.« Einordnung: Gerechnet in `zusatzNach47` (siehe Spannungen).
* § 47, OGH **RS0001689** (`ECLI:AT:OGH0002:1976:RS0001689`, 10Os1/76; 10Os181/77; 12Os103/78; 10Os80/79; 10Os183/82; 13Os172/82; 13Os196/82; 15Os56/99; 1999-05-20): »Bei Beurteilung der Frage, ob der vom Verpflichteten abgelegte Offenbarungseid in objektiver Einsicht falsch ist, kommt es darauf an, ob dieser im Vermögensverzeichnis alles das an vermögensrechtlichen Werten angegeben hat, was zufolge einer ihm zustehenden Verfügungsmöglichkeit wirtschaftlich zu seinem Vermögen gehört und allenfalls für die Befriedigung des betreibenden Gläubigers von Bedeutung sein kann.« Einordnung: Strafrecht (falsches Verzeichnis); nicht modelliert.
* § 47, OGH **RS0107716** (`ECLI:AT:OGH0002:1997:RS0107716`, 3Ob2429/96v; 1997-03-26): »Unter den übrigen Voraussetzungen ist ein Antrag auf Vorlage und Unterfertigung des Vermögensverzeichnisses ohne neuerlichen Vollzug der Fahrnisexekution auch dann zu bewilligen, wenn - bei Untätigkeit des Gerichtes - zwischen dem erfolglosen Vollzug der Fahrnisexekution und dem Antrag mehr als neun Monate verstrichen sind.« Einordnung: Bestätigt den Wortlaut; `pflicht47` kennt keine Frist zwischen Vollzug und Antrag.
* § 47, OGH **RS0107714** (`ECLI:AT:OGH0002:1997:RS0107714`, 3Ob2429/96v; 1997-03-26): »Beantragt der betreibende Gläubiger Lohnpfändung und Fahrnisexekution, ist ein Vermögensverzeichnis erst dann vorzulegen und zu unterfertigen, wenn beide Voraussetzungen des § 47 Abs 2 EO gegeben sind.« Einordnung: Frühere Gliederung: § 47 Abs 2 in der Fassung `NOR12038084` (1. 10. 1995 bis 31. 8. 2005) mit Z 1 (erfolgloser Vollzug) und Z 2 (erfolglose Exekution nach § 294a), heute Abs 1 Z 1 und 2; gerechnet in `pflichtNach47` (siehe Spannungen).
* § 47, OGH **RS0107715** (`ECLI:AT:OGH0002:1997:RS0107715`, 3Ob2429/96v; 1997-03-26): »Auch dort, wo das Exekutionsgericht von Amts wegen vorzugehen hat, sind Parteianträge zulässig; über diese ist beschlußmäßig abzusprechen.« Einordnung: Verfahren; nicht modelliert.
* § 47, OGH **RS0001661** (`ECLI:AT:OGH0002:1976:RS0001661`, 11Os173/75; 12Os43/77; 10Os54/78; 12Os161/80; 10Os42/81; 13Os172/82; 13Os49/87; 14Os148/87; 13Os83/93; 1993-08-25): »Die bloße Tatsache, daß ein Offenbarungseid bewußt falsch geschworen wird, macht diesen bereits iS des § 288 Abs 2 StGB strafbar.« Einordnung: Strafrecht; nicht modelliert (die Belehrung über die Straffolgen rechnet `aufnahmePflicht47`).
* § 48, LG für ZRS Wien **RWZ0000215** (`ECLI:AT:LG00003:2020:RWZ0000215`, 47Fs1/20h; 2020-03-17; Gericht zweiter Instanz, nicht bindend): »Die Jahresfrist des § 48 Abs 4 EO beginnt mit der Bewilligung der zwangsweisen Vorführung des Verpflichteten zu laufen.« Einordnung: Gerechnet in `wirksamNach48` (siehe Spannungen).
* § 49, OGH **RS0001758** (`ECLI:AT:OGH0002:1979:RS0001758`, 3Ob77/79; 3Ob125/91; 1991-11-27): »Eine unvollständige Vermögensangabe berechtigt nur dann zur Ergänzung des Vermögensverzeichnisses, wenn dem betreibenden Gläubiger daran kein Mitverschulden, etwa durch Unterlassung des entsprechenden Fragerechtes, trifft, sondern darauf zurückzuführen ist, daß das Gericht nicht auf die Vollständigkeit der Angaben gedrungen hat.« Einordnung: Gerechnet in `ergaenzungNach49` (siehe Spannungen).
* § 49, OGH **RS0001874** (`ECLI:AT:OGH0002:1977:RS0001874`, 3Ob42/77; 6Ob7/86; 1986-09-04): »Die Aufhebung des Konkurses nach § 157 KO bewirkt für sich noch nicht die Fortsetzung der Gesellschaft; diese bedarf eines besonderen Beschlusses der Gesellschafter. Es ist also nicht offenkundig und muß deshalb nach § 49 EO glaubhaft gemacht werden, daß die Gesellschafter die Fortsetzung der aufgelösten Gesellschaft beschlossen und den Geschäftsbetrieb der Gesellschaft wieder aufgenommen haben. Nur dann kann von einer Veränderung der wirtschaftlichen Verhältnisse der Verpflichteten infolge Aufhebung des Konkurses über die Gesellschaft ausgegangen werden.« Einordnung: Was glaubhaft ist, ist die Wertung glaubhaft in `gesperrt49`.
* § 49, OGH **RS0001676** (`ECLI:AT:OGH0002:1966:RS0001676`, 3Ob47/66; 3Ob77/79; 1979-09-12): »Hat der Verpflichtete in seinem gemäß § 47 Abs 2 EO überreichten Vermögensverzeichnis irrtümlich eine falsche Person als Schuldner bezeichnet, so kann er dazu verhalten werden, das Verzeichnis durch Angabe des richtigen Schuldners zu ergänzen.« Einordnung: Gerechnet in `ergaenzungNach49` (Irrtum des Verpflichteten).
* § 49, OGH **RS0001718** (`ECLI:AT:OGH0002:1976:RS0001718`, 3Ob77/76; 3Ob77/79; 1979-09-12): »Eine Ergänzung des Offenbarungseides hat zur Voraussetzung, daß das Vermögensverzeichnis unvollständig ist, bzw - hier in Analogie zu § 49 EO - bescheinigt wird, daß hinsichtlich einzelner Vermögensbestandteile eine Änderung eingetreten ist.« Einordnung: Analogie zu § 49; gerechnet in `ergaenzungNach49` (notwendige Bedingung).
* § 49, OGH **RS0001684** (`ECLI:AT:OGH0002:1976:RS0001684`, 3Ob77/76; 1976-07-06): »Nur dann, wenn die Unvollständigkeit des Vermögensverzeichnisses darauf zurückzuführen ist, daß ein anwesender Gläubiger entsprechende Fragen unterlassen hat oder bei Nichtanwesenheit der betreibenden Partei die Unvollständigkeit nicht auf Gerichtsfehler zurückzuführen ist, erscheint eine Ergänzung des Offenbarungseides gerechtfertigt; auch der abwesende Gläubiger muß sich darauf verlassen können, daß alle Spalten des Vermögensverzeichnisses EForm 165 mit einer entsprechenden Antwort versehen sind.« Einordnung: Gerechnet in `ergaenzungNach49` (siehe Spannungen).
* § 49, OGH **RS0001863** (`ECLI:AT:OGH0002:1955:RS0001863`, 2Ob515/55; 1Ob304/57; 3Ob315/60; 3Ob30/69; 1969-03-26): »Dem Antrag auf neuerliche Abnahme des Offenbarungseides ist stattzugeben, wenn glaubhaft gemacht wird, daß der Schuldner nunmehr ein Arbeisverhältnis angetreten hat.« Einordnung: Inhalt der Wertung glaubhaft in `gesperrt49`.
* § 49, OGH **RS0001866** (`ECLI:AT:OGH0002:1963:RS0001866`, 3Ob140/62; 1963-01-23): »Zur Glaubhaftmachung nach § 49 Abs 1 EO.« Einordnung: Nur Titel; nicht modelliert.
* § 49, OGH **RS0001870** (`ECLI:AT:OGH0002:1958:RS0001870`, 3Ob391/58; 1958-09-30): »Durch die Ranganmerkung im Grundbuch wird der Empfang eines Darlehens nicht bescheinigt (die Frage, ob grundbücherliche Eintragungen dann gerichtsbekannt sind, wenn das Grundbuch vom Exekutionsgericht geführt wird, wurde dahingestellt gelassen).« Einordnung: Inhalt der Wertung glaubhaft in `gesperrt49`.
* § 49, OGH **RS0001726** (`ECLI:AT:OGH0002:1952:RS0001726`, 2Ob400/52; 1952-05-28): »Auch nach Ablauf der dreijährigen Frist des § 49 Abs 1 EO hat dem Antrage auf Leistung eines Offenbarungseides ein neuerlicher Exekutionsvollzug vorauszugehen; dies selbst dann, wenn schon nach Ablauf der Frist ein anderer Gläubiger erfolglose Exekutionsschritte unternommen hat.« Einordnung: Frühere Fassung (drei Jahre); `neuerlicheAbgabe49` verlangt auch nach dem Jahr die Pflicht nach § 47 Abs 1 (`neuerlicheAbgabe49_grenze`).
* § 49, OGH **RS0001859** (`ECLI:AT:OGH0002:1926:RS0001859`, 1Ob1055/26; 1926-12-22): »Die Vorschrift des § 49 Abs 1 EO gilt auch für den Fall des nach § 100 KO geleisteten Eides.« Einordnung: Analogie zum Eid im Konkurs (frühere Fassung); nicht modelliert.

## Spannungen

### Lohnpfändung und Fahrnisexekution: beide Voraussetzungen
**Art:** Einschränkung

**Wortlaut:** § 47 Abs 1 Satz 1 EO: „Wenn der betreibende Gläubiger nichts anderes beantragt, hat der Verpflichtete unter Angabe seines Geburtsdatums gegenüber dem Gericht sein gesamtes Vermögen anzugeben (Vermögensverzeichnis), wenn“ (`NOR40233559`)

**Rechtsprechung:** OGH RS0107714, 3Ob2429/96v, 1997-03-26: »Beantragt der betreibende Gläubiger Lohnpfändung und Fahrnisexekution, ist ein Vermögensverzeichnis erst dann vorzulegen und zu unterfertigen, wenn beide Voraussetzungen des § 47 Abs 2 EO gegeben sind.«

**Modell:** `pflichtNach47` rechnet beide Sichten: Nach dem Wortlaut genügt Z 1 oder Z 2, nach dem Rechtssatz braucht es bei beiden Anträgen beide. `pflicht47_sichten` zeigt den Unterschied (nur die Fahrnisexekution erfolglos), `pflicht47_wortlaut_nie_ausgeschlossen`, dass der Ausschluss nur aus der Rechtsprechung kommt.

### Konto ohne Guthaben
**Art:** Ergänzung

**Wortlaut:** § 47 Abs 1 Satz 1 EO: „Wenn der betreibende Gläubiger nichts anderes beantragt, hat der Verpflichtete unter Angabe seines Geburtsdatums gegenüber dem Gericht sein gesamtes Vermögen anzugeben (Vermögensverzeichnis), wenn“ (`NOR40233559`)

**Rechtsprechung:** OGH RS0001705, 13Os32/21m, 2021-05-19: »b) ein Bankkonto ist demnach nur dann anzugeben, wenn es zu dieser Zeit ein Guthaben aufweist; die bloße Möglichkeit eines künftigen Aktivsaldos ist dabei ohne Belang.«

**Modell:** `anzugebenNach47` rechnet beide Sichten: Ein Konto ohne Guthaben nennt der Wortlaut nicht (‚nicht geregelt‘), nach dem Rechtssatz ist es nicht anzugeben (`ausgeschlossen`); `anzugeben47_sichten`.

### Keine Aufträge zur Urkundenvorlage
**Art:** Ergänzung

**Wortlaut:** § 47 Abs 4 EO: „Das Exekutionsgericht kann auf Anregung des betreibenden Gläubigers oder von Amts wegen noch andere nach den gegebenen Verhältnissen zur Ermittlung der herauszugebenden oder in Exekution zu ziehenden Sachen dienliche Fragen in das Vermögensverzeichnis aufnehmen.“ (`NOR40233559`)

**Rechtsprechung:** OGH RS0113235, 3Ob166/99d, 2000-02-29: »Aufträge vom betreibenden Gläubiger zur Vorlage von Urkunden sind bei der Aufnahme eines Vermögensverzeichnisses nicht vorgesehen.«

**Modell:** `zusatzNach47` rechnet beide Sichten: Den Auftrag zur Urkundenvorlage nennt der Wortlaut nicht (‚nicht geregelt‘), nach dem Rechtssatz ist er ausgeschlossen; `abs3_abs4_47_beispiele`.

### Beginn der Jahresfrist des § 48 Abs 4
**Art:** Gerichte

**Wortlaut:** § 48 Abs 4 Satz 1 EO: „Die Verhängung der Haft verliert ihre Wirksamkeit, wenn sie nicht innerhalb eines Jahres vollzogen worden ist.“ (`NOR40233560`)

**Rechtsprechung:** LG für ZRS Wien RWZ0000215, 47Fs1/20h, 2020-03-17 (Gericht zweiter Instanz): »Die Jahresfrist des § 48 Abs 4 EO beginnt mit der Bewilligung der zwangsweisen Vorführung des Verpflichteten zu laufen.«

**Modell:** `wirksamNach48` rechnet beide Sichten: Nach dem Wortlaut beginnt das Jahr mit der Verhängung, nach dem Rechtssatz mit der Bewilligung der Vorführung, wenn eine vorausging. `wirksam48_sichten` zeigt einen Tag, an dem die Verhängung nach dem Wortlaut noch wirksam ist, nach dem Rechtssatz nicht mehr.

### Ergänzung des Verzeichnisses: wessen Versäumnis?
**Art:** Höchstgericht

**Wortlaut:** § 49 Abs 1 Satz 1 EO: „Wer ein Vermögensverzeichnis abgegeben hat, ist zur neuerlichen Abgabe auch dritten Gläubigern gegenüber nur dann verpflichtet, wenn glaubhaft gemacht wird, dass er später Vermögen erworben habe.“ (`NOR40233561`)

**Rechtsprechung:** OGH RS0001758, 3Ob125/91, 1991-11-27: »Eine unvollständige Vermögensangabe berechtigt nur dann zur Ergänzung des Vermögensverzeichnisses, wenn dem betreibenden Gläubiger daran kein Mitverschulden, etwa durch Unterlassung des entsprechenden Fragerechtes, trifft, sondern darauf zurückzuführen ist, daß das Gericht nicht auf die Vollständigkeit der Angaben gedrungen hat.« Dagegen OGH RS0001684, 3Ob77/76, 1976-07-06: »Nur dann, wenn die Unvollständigkeit des Vermögensverzeichnisses darauf zurückzuführen ist, daß ein anwesender Gläubiger entsprechende Fragen unterlassen hat oder bei Nichtanwesenheit der betreibenden Partei die Unvollständigkeit nicht auf Gerichtsfehler zurückzuführen ist, erscheint eine Ergänzung des Offenbarungseides gerechtfertigt«

**Modell:** Der Wortlaut regelt die Ergänzung nicht. `ergaenzungNach49` rechnet beide Rechtssätze als Lesarten (`LesartErgaenzung49`); sie kommen bei unterlassenen Fragen und bei einem Gerichtsfehler zu entgegengesetzten Ergebnissen, zusammen `offen` (`ergaenzung49_lesarten`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Mehrere Vollzugsorte (§ 47 Abs 1 Z 1 Satz 1):** ‚am Vollzugsort oder zumindest an dem Vollzugsort …, an dem der Verpflichtete seinen gewöhnlichen Aufenthalt hat‘. Das Modell liest: erfolglos an allen Vollzugsorten oder an einem Ort des Aufenthalts oder Unternehmens (`z1_47`). Zwei erfolglose und ein erfolgreicher Ort ohne Aufenthalt ergeben `nein`.
* **Unterschrift (§ 47 Abs 2 Schlussteil Satz 4):** Ob das Verzeichnis ohne Unterschrift schon abgegeben ist, sagt der Text nicht: `offen` (`abgegeben47`).
* **§ 361 (§ 48 Abs 2 Satz 2):** Ob mit dem Vollzug nach §§ 360 bis 366 auch die Grenze von zwei Monaten je Verhängung gilt, sagt der Text nicht; beide Lesarten (`Lesart48`, `haftAm48`).
* **Zählweise der Haftdauer (§ 48 Abs 2 Satz 3):** Ob der Tag gleicher Zahl noch zur Höchstdauer gehört, sagt der Text nicht: an diesem Tag `offen`, ab dem folgenden ausgeschlossen (`haftAm48_enden`). Eine Verschiebung an einem freien Tag gibt es nicht: § 126 Abs 2 ZPO betrifft das Ende einer Frist, nicht die Dauer einer Haft.
* **Freie Tage (§ 48 Abs 4 Satz 1):** Ob das Ende des Jahres an einem freien Tag verschoben wird, sagt der Text nicht: `offen` zwischen den Enden (`Bewilligung7.rahmen7`, `wirksam48_feiertag`).
* **Abs 3 (§ 47):** Die Abgabenbehörden und das Amt für Betrugsbekämpfung sind nur ‚soweit … anstelle der Finanzprokuratur einzuschreiten berufen‘ genannt; das Modell fasst sie bei der Finanzprokuratur und rechnet jede Verwaltungsbehörde gleich (Folgerung, `verlangen47`).
* **‚mehr als ein Jahr‘ (§ 49 Abs 1 Satz 3):** keine Frist für eine Handlung; ohne Verschiebung an freien Tagen, wie `Exekutionspaket19.mehrAlsEinJahr49`.

## Befunde

* **Abgleich mit `Exekutionspaket19` (`neuerlicheAbgabe49_wie_20`):** Für alle Tage und Wertungen ist die neuerliche Abgabe nach § 49 Abs 1 bei gegebener Pflicht nach § 47 genau dann ausgeschlossen (und genau dann unmöglich), wenn `Exekutionspaket19.neuerlichesVerzeichnis20` außerhalb des erweiterten Pakets das sagt; im erweiterten Paket fällt die Sperre weg (`neuerlicheAbgabe49_und_paket`).
* **Grenze ein Jahr (`neuerlicheAbgabe49_grenze`, `neuerlicheHaft49_grenze`):** Abgabe oder Haft bis 8. 12. 2025: am 8. 12. 2026 ohne Glaubhaftmachung ausgeschlossen, am 9. 12. 2026 nicht mehr gesperrt; ohne Voraussetzungen des § 47 auch nach dem Jahr keine Pflicht.
* **Ende der Haft (`haftAm48_enden`):** Haft ab 8. 6. 2026: sechs Monate enden am 8. 12. 2026; am 7. 12. innerhalb, am 8. 12. `offen`, ab 9. 12. ausgeschlossen, obwohl der 8. 12. ein Feiertag ist. Mit § 361 enden zwei Monate am Samstag 8. 8. 2026; ab 9. 8. ausgeschlossen.
* **Abgabe beendet die Haft (`haft48_endet_mit_abgabe`):** Für alle Tage und beide Lesarten ist die Haft ab dem Tag der Abgabe ausgeschlossen, solange die frühere Haft die sechs Monate nicht überschreitet; mehr frühere Tage sind eine unmögliche Eingabe (`haftAm48_fruehereTage_unmoeglich`).
* **Wortlaut ohne Ausschluss (`pflicht47_wortlaut_nie_ausgeschlossen`):** Für alle Eingaben ist die Pflicht nach § 47 Abs 1 nach dem Wortlaut nie `ausgeschlossen`.
* **Sperre (`gesperrt49_ausschluss`):** Für alle Tage bleibt ein Ausschluss ausgeschlossen; innerhalb des Jahres ohne Glaubhaftmachung ist jedes Ergebnis ausgeschlossen.
* **Vorführung (`vorfuehrung48_grenze`):** nach einem oder zwei Fehlversuchen ein weiterer Versuch, nach dem dritten nicht; ab dem dritten ist die Vorführung gescheitert und Haft nach § 48 Abs 2 Satz 4 möglich (`haft48_beispiele`).

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Befugnis = `besteht`; ‚nur dann‘, ‚endet‘, ‚verliert ihre Wirksamkeit‘ = `ausgeschlossen`, wo die Voraussetzung fehlt; der Text schweigt = ‚nicht geregelt‘ (kein Umkehrschluss aus ‚wenn‘).
* Erscheinen, Ladung, Antreffen, Antrag, Verhaftung, Haftbefehl, Abgabe, Vollzug und Tage sind Tatsachen (Eingaben); genügende Entschuldigung, ungerechtfertigte Verweigerung, Erforderlichkeit, Gefahr für die Gesundheit, Glaubhaftmachung, Dienlichkeit und Unzulänglichkeit der Sachen sind Wertungen. Beträge in Cent, Tage als `KalenderTag`.

## Mutationstest

`tools/mutiere.py` mit `-j 1`: 164 Mutanten, 127 gültig, 106 getötet, 21 überlebt, 37 ungültig. Sieben Überlebende sind nach Ergänzung der Sätze getötet: die vier Listenmutanten von `vollstaendig47` (`angaben47_beispiele`), die Grenzen von `wirksamNach48` am Tag der Verhängung (`wirksam48_feiertag`) und von `neuerlicheHaft49` am Tag des Haftendes (`neuerlicheHaft49_grenze`); Nachlauf (`-j 1 --def vollstaendig47 --def wirksamNach48 --def neuerlicheHaft49 --def aufnahmeDurchOrgan48`): 26 Mutanten, 17 gültig, 15 getötet, 2 überlebt, 9 ungültig.

Die übrigen 14 Überlebenden sind gleichwertig: vertauschte Argumente des Kleene-‚und‘ oder ‚oder‘ (`z1_47` zweimal, `pflichtNach47` zweimal, `haftZurVorfuehrung48`, `uebersendung49`) und von `Zustaendigkeit5b.beide5b` (`pflicht47`, `haftAm48`, `wirksam48`, `ergaenzung49`; symmetrisch); `pflicht47` mit verneintem ‚beide beantragt‘ in der Wortlautsicht (die sie nicht liest); `abgabeErmoeglichen48` mit vertauschten Wertungen von `Mitwirkung27a.alsOrgan27a` (dort nur durch ‚und‘ verknüpft); `wirksamNach48` mit ‚<‘ statt ‚≤‘ zwischen Vollzugstag und Tag (bei Gleichheit rechnen beide Zweige denselben Tag); `neuerlicheHaft49` mit `neuerlicheAbgabe49` statt `gesperrt49` (gleiche Rechnung).

Handmutanten für `anzugebenNach47`, `aufnahmePflicht47`, `zusatzNach47`, `aufnahmeDurchOrgan48` und `wirksamAus48`, die keinen gültigen Werkzeug-Mutanten haben (Kopien unter `~/scratch/eo/tmp-Vermoegensverzeichnis47/hm/`): 15, alle getötet (je ein Zweig auf einen anderen Ausgang, Wertung nicht verneint, Organprüfung weggelassen; `anzugeben47_sichten`, `aufnahme47_beispiele`, `abs3_abs4_47_beispiele`, `vorfuehrung48_grenze`, `wirksam48_sichten`, `wirksam48_feiertag`). Der Mutant ohne Organprüfung in `aufnahmeDurchOrgan48` überlebte zuerst und ist seit dem Zusatz in `vorfuehrung48_grenze` getötet.

Nachlauf nach dem Review (`-j 1 --def hoechstTage48 --def haftAmNach48`, unmögliche frühere Haft als `none`): 30 Mutanten, 20 gültig, 20 getötet, 0 überlebt, 10 ungültig (`haftAm48_fruehereTage_unmoeglich`, `haftAm48_enden`, damals `haftAm48_feiertag`).

Nachlauf ohne die Verschiebung des Haftendes (`-j 2 --def haftAmNach48 --def haftAm48`): 23 Mutanten, 13 gültig, 12 getötet, 1 überlebt (`haftAm48` mit vertauschten Argumenten von `Zustaendigkeit5b.beide5b`, symmetrisch), 10 ungültig.

## Nicht modelliert

Nicht abgebildet sind das Geburtsdatum und der Inhalt des Formulars, die Straffolgen selbst (§ 292a StGB), der Vollzug der Haft nach §§ 360 bis 366 im Einzelnen (nur Haftbefehl, § 361 als Lesart und § 365 als Ausschluss), die Kosten und wer für eine Verlassenschaft abgibt.

Alle Stellen der §§ 47 bis 49 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 47, 48, 49 EO, OGH RS0107714, RS0001705, RS0113235, RS0001758, RS0001684, LG für ZRS Wien RWZ0000215 | `neuerlicheAbgabe49_wie_20`, `haftAm48_enden`, `haft48_endet_mit_abgabe`, `pflicht47_sichten`, `wirksam48_sichten`, `ergaenzung49_lesarten`

namespace AustrianLawLean.EO.Vermoegensverzeichnis47

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Vollstreckungsorgan24 (Bediensteter24)

/-! ## Voraussetzungen des Vermögensverzeichnisses (§ 47 Abs 1) -/

/-- Was der Vollzug der Exekution auf bewegliche Sachen an einem Vollzugsort vorgefunden hat (§ 47 Abs 1 Z 1 Satz 2). -/
inductive Befund47 where
  /-- Keine pfändbaren Sachen. -/
  | keinePfaendbaren
  /-- Nur Sachen, die von dritten Personen in Anspruch genommen werden. -/
  | nurVonDrittenBeansprucht
  /-- Andere pfändbare Sachen (daneben auch solche, die Dritte beanspruchen); ob sich ihre Unzulänglichkeit mit Rücksicht auf ihren geringen Wert oder auf schon begründete Pfandrechte anderer Gläubiger klar ergibt, ist eine Wertung. -/
  | sachen (unzulaenglichKlar : Wertung)
  deriving DecidableEq, Repr

/-- **§ 47 Abs 1 Z 1 Satz 2:** Ist der Vollzug an diesem Vollzugsort erfolglos geblieben? Keine pfändbaren Sachen oder nur von Dritten beanspruchte: `ja`; sonst die Wertung, ob die Unzulänglichkeit der vorgefundenen Sachen sich klar ergibt. `nein` heißt nur, dass Satz 2 nicht erfüllt ist (die Pflicht ist dann ‚nicht geregelt‘, `pflicht47`).
    * @key p47/abs1/z1/satz2 -/
def erfolglos47 : Befund47 → Wertung
  | .keinePfaendbaren => .ja
  | .nurVonDrittenBeansprucht => .ja
  | .sachen w => w

/-- Ein Vollzug der Exekution auf bewegliche Sachen an einem Vollzugsort (§ 47 Abs 1 Z 1). -/
structure Vollzug47 where
  /-- Am Vollzugsort hat der Verpflichtete seinen gewöhnlichen Aufenthalt oder betreibt er sein Unternehmen (Tatsache). -/
  aufenthaltOderUnternehmen : Bool
  /-- Was der Vollzug dort vorgefunden hat. -/
  befund : Befund47
  deriving DecidableEq, Repr

/-- **§ 47 Abs 1 Z 1 Satz 1:** Ist der Vollzug ‚am Vollzugsort oder zumindest an dem Vollzugsort erfolglos geblieben …, an dem der Verpflichtete seinen gewöhnlichen Aufenthalt hat oder sein Unternehmen betreibt‘? Lesart des Modells: erfolglos an jedem Vollzugsort (bei einem einzigen Vollzugsort an diesem) oder an einem Vollzugsort des gewöhnlichen Aufenthalts oder Unternehmens (Kleene-‚oder‘). Kein Vollzug: `nein`.
    * @key p47/abs1/z1/satz1 -/
def z1_47 (vollzuege : List Vollzug47) : Wertung :=
  match vollzuege with
  | [] => .nein
  | _ =>
    Wertung.oder
      (vollzuege.foldr (fun v w => if v.aufenthaltOderUnternehmen then Wertung.oder (erfolglos47 v.befund) w else w) .nein)
      (vollzuege.foldr (fun v w => Wertung.und (erfolglos47 v.befund) w) .ja)

/-- **§ 47 Abs 1 Z 2:** Ist die Forderungsexekution nach § 295 erfolglos geblieben? Ohne Forderungsexekution nach § 295 `nein`; sonst `ja`, wenn der Dachverband die Anfrage nicht positiv beantwortet hat oder der voraussichtliche Erlös eines Jahres (Eingabe in Cent, die Prognose ist Tatfrage des Gerichts) die vollstreckbare Forderung samt Nebengebühren nicht tilgt. Forderung null: `none`.
    * @key p47/abs1/z2 -/
def z2_47 (forderungsexekution295 anfrageNichtPositiv : Bool) (erloesImJahr forderungSamtNebengebuehren : Nat) : Option Wertung :=
  if forderungSamtNebengebuehren = 0 then none
  else if !forderungsexekution295 then some .nein
  else some (Wertung.ofBool (anfrageNichtPositiv || decide (erloesImJahr < forderungSamtNebengebuehren)))

/-- **§ 47 Abs 1 Satz 1 (je Sicht):** Hat der Verpflichtete ein Vermögensverzeichnis abzugeben? Beantragt der betreibende Gläubiger etwas anderes, sagt Abs 1 nichts (‚nicht geregelt‘). Nach dem **Wortlaut** genügt Z 1 oder Z 2 (Pflicht `besteht`; sonst ‚nicht geregelt‘, kein Umkehrschluss). Nach der **Rechtsprechung** ist das Verzeichnis, wenn der Gläubiger Lohnpfändung und Fahrnisexekution beantragt hat, ‚erst dann‘ abzugeben, wenn beide Voraussetzungen gegeben sind (OGH RS0107714, zur früheren Gliederung als § 47 Abs 2): fehlt eine, `ausgeschlossen`.
    * @key p47/abs1/satz1 -/
def pflichtNach47 (s : Sicht5b) (andererAntrag : Bool) (z1 z2 : Wertung) (beideBeantragt : Bool) : Ausgang :=
  if andererAntrag then .nichtGeregelt
  else match s with
    | .wortlaut => folgeWenn (Wertung.oder z1 z2)
    | .rechtsprechung =>
      if beideBeantragt then
        (match Wertung.und z1 z2 with
          | .ja => .besteht
          | .nein => .ausgeschlossen
          | .offen => .offen)
      else folgeWenn (Wertung.oder z1 z2)

/-- **§ 47 Abs 1 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p47/abs1/satz1 -/
def pflicht47 (andererAntrag : Bool) (z1 z2 : Wertung) (beideBeantragt : Bool) : Ausgang :=
  beide5b (pflichtNach47 .wortlaut andererAntrag z1 z2 beideBeantragt) (pflichtNach47 .rechtsprechung andererAntrag z1 z2 beideBeantragt)

/-! ## Inhalt des Vermögensverzeichnisses (§ 47 Abs 1 und 2) -/

/-- Ein Bestandteil des Vermögens, soweit §§ 47 und 49 ihn unterscheiden. -/
inductive Vermoegensstueck47 where
  /-- Eine bewegliche oder unbewegliche Sache. -/
  | sache (zugleichGepfaendet : Bool)
  /-- Eine Forderung; ob sie streitig oder vermutlich nicht zur Gänze einbringlich ist (auch bedingt, betagt oder zweifelhaft), ist Tatsache. -/
  | forderung (streitigOderZweifelhaft : Bool)
  /-- Ein Bankkonto mit Guthaben zur Zeit der Angabe. -/
  | kontoMitGuthaben
  /-- Ein Bankkonto ohne Guthaben zur Zeit der Angabe. -/
  | kontoOhneGuthaben
  deriving DecidableEq, Repr

/-- **§ 47 Abs 1 Satz 1 (je Sicht):** Ist das Stück im Vermögensverzeichnis anzugeben (‚sein gesamtes Vermögen‘)? Sachen, Forderungen (auch streitige und zweifelhafte, OGH RS0001697) und Konten mit Guthaben: `besteht`. Ein Konto ohne Guthaben nennt der **Wortlaut** nicht (‚nicht geregelt‘); nach der **Rechtsprechung** ist ein Bankkonto ‚nur dann anzugeben, wenn es zu dieser Zeit ein Guthaben aufweist‘ (OGH RS0001705, Strafsenat zum Offenbarungseid): `ausgeschlossen`.
    * @key p47/abs1/satz1 -/
def anzugebenNach47 (s : Sicht5b) : Vermoegensstueck47 → Ausgang
  | .kontoOhneGuthaben => match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .ausgeschlossen
  | _ => .besteht

/-- Eine Angabe zu einem Vermögensstück (§ 47 Abs 2). -/
inductive Verzeichnisangabe47 where
  /-- Wo es sich befindet (Z 1). -/
  | ort
  /-- Die Person des Schuldners (Z 2 Satz 1). -/
  | schuldner
  /-- Der Schuldgrund (Z 2 Satz 1). -/
  | schuldgrund
  /-- Der Hinweis, dass die Forderung streitig oder vermutlich nicht zur Gänze einbringlich ist (Z 2 Satz 2). -/
  | hinweisStreitig
  /-- Die Bezeichnung der Beweismittel (Z 2 Satz 3). -/
  | beweismittel
  deriving DecidableEq, Repr

/-- Ist das Stück eine Forderung (ein Konto mit oder ohne Guthaben ist eine Forderung gegen die Bank)?
    * Keine Stelle des Gesetzes; Baustein für § 47 Abs 2 Z 2. -/
def istForderung47 : Vermoegensstueck47 → Bool
  | .sache _ => false
  | _ => true

/-- **§ 47 Abs 2 Z 1 und 2:** Ist die Angabe zu diesem Stück zu machen (‚insbesondere‘: eine Mindestliste)? Der Ort bei jedem Vermögensstück, außer bei einer zugleich gepfändeten Sache mit Hinweis auf das Pfändungsprotokoll (dann ‚genügt‘ der Hinweis: ‚nicht geregelt‘). Schuldner, Schuldgrund und Beweismittel bei Forderungen; der Hinweis nur bei einer streitigen oder zweifelhaften Forderung. Sonst ‚nicht geregelt‘.
    * @key p47/abs2/satz1
    * @key p47/abs2/z1
    * @key p47/abs2/z2/satz1
    * @key p47/abs2/z2/satz2
    * @key p47/abs2/z2/satz3 -/
def angabePflicht47 (v : Vermoegensstueck47) (hinweisAufPfaendungsprotokoll : Bool) : Verzeichnisangabe47 → Ausgang
  | .ort => match v with
    | .sache true => if hinweisAufPfaendungsprotokoll then .nichtGeregelt else .besteht
    | _ => .besteht
  | .hinweisStreitig => match v with
    | .forderung true => .besteht
    | _ => .nichtGeregelt
  | _ => if istForderung47 v then .besteht else .nichtGeregelt

/-- **§ 47 Abs 2 Z 1 und 2:** Sind alle Pflichtangaben zu dem Stück gemacht? Jede Angabe, deren Pflicht `besteht` (`angabePflicht47`), muss unter den gemachten sein.
    * @key p47/abs2/satz1 -/
def vollstaendig47 (v : Vermoegensstueck47) (hinweisAufPfaendungsprotokoll : Bool) (gemacht : List Verzeichnisangabe47) : Bool :=
  [Verzeichnisangabe47.ort, .schuldner, .schuldgrund, .hinweisStreitig, .beweismittel].all fun a =>
    angabePflicht47 v hinweisAufPfaendungsprotokoll a != .besteht || gemacht.contains a

/-! ## Aufnahme des Verzeichnisses (§ 47 Abs 2 Schlussteil) -/

/-- Wer die Angaben aufnimmt (§ 47 Abs 2 Schlussteil Satz 1). -/
inductive Aufnehmender47 where
  /-- Das Gericht. -/
  | gericht
  /-- Eine Person als Vollstreckungsorgan (§ 24, `Vollstreckungsorgan24.vollstreckungsorgan24`): ein Bediensteter mit den Wertungen ‚besonderer Fall‘ und ‚geeignet‘. -/
  | organ (b : Bediensteter24) (besondererFall geeignet : Wertung)
  deriving DecidableEq, Repr

/-- Ein Schritt der Aufnahme (§ 47 Abs 2 Schlussteil Satz 1 bis 3). -/
inductive Aufnahmeschritt47 where
  /-- Die Angaben zu Protokoll nehmen (Satz 1). -/
  | protokoll
  /-- Dabei das kundgemachte Formular verwenden (Satz 2). -/
  | formular
  /-- Über die Straffolgen belehren (Satz 3). -/
  | belehrung
  /-- Einsicht in das Protokoll gewähren (Satz 3). -/
  | einsicht
  deriving DecidableEq, Repr

/-- **§ 47 Abs 2 Schlussteil Satz 1 bis 3:** Trifft den Aufnehmenden die Pflicht zu diesem Schritt? Protokoll und Formular (‚Hiebei‘), soweit die Angaben nicht unpfändbare oder wertlose Sachen betreffen (Wertung; betreffen sie solche, ‚nicht geregelt‘); Belehrung und Einsicht immer. Für das Gericht `besteht`; für eine Person nur, wenn sie als Vollstreckungsorgan einschreitet (`Mitwirkung27a.alsOrgan27a`). Eine Rechtsfolge der Verletzung nennt der Text nicht (Ordnungsvorschrift).
    * @key p47/abs2/s1/satz1
    * @key p47/abs2/s1/satz2
    * @key p47/abs2/s1/satz3 -/
def aufnahmePflicht47 (a : Aufnehmender47) (unpfaendbarOderWertlos : Wertung) (s : Aufnahmeschritt47) : Ausgang :=
  let x : Ausgang := match s with
    | .protokoll | .formular => folgeWenn (Wertung.nicht unpfaendbarOderWertlos)
    | .belehrung | .einsicht => .besteht
  match a with
  | .gericht => x
  | .organ b f g => Mitwirkung27a.alsOrgan27a b f g x

/-- **§ 47 Abs 2 Schlussteil Satz 4:** Ist das Vermögensverzeichnis abgegeben (für § 48 Abs 2 und § 49)? Der Verpflichtete hat die Belehrung, die Einsicht ‚sowie die Richtigkeit und Vollständigkeit seiner Angaben … mit seiner Unterschrift zu bestätigen‘. Ohne aufgenommene Angaben `nein`; mit Angaben und Unterschrift `ja`; mit Angaben ohne Unterschrift `offen` (Wortlautfrage: ob die Unterschrift Teil der Abgabe ist, sagt der Text nicht).
    * @key p47/abs2/s1/satz4 -/
def abgegeben47 (angabenAufgenommen unterschrieben : Bool) : Wertung :=
  if !angabenAufgenommen then .nein else if unterschrieben then .ja else .offen

/-! ## Verlangen einer Behörde, zusätzliche Fragen (§ 47 Abs 3 und 4) -/

/-- Wer nach § 47 Abs 3 das Vermögensverzeichnis verlangen könnte. -/
inductive Behoerde47 where
  /-- Die Finanzprokuratur. -/
  | finanzprokuratur
  /-- Eine Verwaltungsbehörde (darunter Abgabenbehörden und das Amt für Betrugsbekämpfung). -/
  | verwaltungsbehoerde
  /-- Ein anderer (etwa ein privater Gläubiger oder ein Gericht). -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 47 Abs 3 Satz 1:** Kann die Stelle verlangen, dass der Verpflichtete gegenüber dem Gericht ein Vermögensverzeichnis abgibt? Die Finanzprokuratur und ‚jede Verwaltungsbehörde‘ (Abgabenbehörden und das Amt für Betrugsbekämpfung sind Verwaltungsbehörden; die Einschränkung ‚soweit diese … anstelle der Finanzprokuratur einzuschreiten berufen sind‘ wirkt deshalb im Ergebnis nicht, Folgerung): Befugnis (`besteht`), wenn die verwaltungs- oder abgabenbehördliche Exekution zur Hereinbringung von Steuern, Zuschlägen oder gleichgehaltenen Leistungen geführt wurde (Tatsache) und erfolglos geblieben ist (Wertung). Sonst ‚nicht geregelt‘.
    * @key p47/abs3/satz1 -/
def verlangen47 (b : Behoerde47) (zurHereinbringungVonSteuern : Bool) (erfolglos : Wertung) : Ausgang :=
  match b with
  | .andere => .nichtGeregelt
  | _ => if zurHereinbringungVonSteuern then folgeWenn erfolglos else .nichtGeregelt

/-- **§ 47 Abs 3 Satz 2:** Ist das Bezirksgericht `gericht` für den Antrag der Behörde das richtige? ‚bei dem Bezirksgericht …, in dessen Sprengel die Exekution erfolglos versucht wurde‘: dieses `besteht`; ein anderes nennt der Text nicht (‚nicht geregelt‘).
    * @key p47/abs3/satz2 -/
def gericht47 (sprengelDesVersuchs gericht : Nat) : Ausgang :=
  if gericht = sprengelDesVersuchs then .besteht else .nichtGeregelt

/-- Was das Exekutionsgericht in das Verzeichnis aufnehmen will (§ 47 Abs 4). -/
inductive Zusatz47 where
  /-- Eine weitere Frage. -/
  | frage
  /-- Einen Auftrag zur Vorlage von Urkunden. -/
  | urkundenvorlage
  deriving DecidableEq, Repr

/-- **§ 47 Abs 4 (je Sicht):** Kann das Exekutionsgericht (auf Anregung des Gläubigers oder von Amts wegen; der Anstoß ändert nichts) den Zusatz aufnehmen? Eine Frage, die zur Ermittlung der herauszugebenden oder in Exekution zu ziehenden Sachen dienlich ist (Wertung): Befugnis (`folgeWenn`). Einen Auftrag zur Vorlage von Urkunden nennt der **Wortlaut** nicht (‚nicht geregelt‘); nach der **Rechtsprechung** ist er nicht vorgesehen, ‚es dürfen nur zusätzliche Fragen‘ aufgenommen werden (OGH RS0113235): `ausgeschlossen`.
    * @key p47/abs4 -/
def zusatzNach47 (s : Sicht5b) (z : Zusatz47) (dienlich : Wertung) : Ausgang :=
  match z with
  | .frage => folgeWenn dienlich
  | .urkundenvorlage => match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .ausgeschlossen

/-! ## Vorführung und Haft (§ 48 Abs 1 bis 3) -/

/-- **§ 48 Abs 1 Satz 1:** Hat das Gericht die zwangsweise Vorführung anzuordnen? Wenn der ordnungsgemäß geladene Verpflichtete nicht erschienen ist (beides Tatsachen) und nicht genügend entschuldigt ist (Wertung): Pflicht (`besteht`). Erschienen oder nicht geladen: ‚nicht geregelt‘.
    * @key p48/abs1/satz1 -/
def vorfuehrung48 (ordnungsgemaessGeladen erschienen : Bool) (genuegendEntschuldigt : Wertung) : Ausgang :=
  if ordnungsgemaessGeladen && !erschienen then folgeWenn (Wertung.nicht genuegendEntschuldigt) else .nichtGeregelt

/-- **§ 48 Abs 1 Satz 2:** Darf die vorführende Person das Vermögensverzeichnis aufnehmen? Der Auftrag zur Vorführung ‚erfasst auch die Aufnahme‘: so weit die Vorführung angeordnet ist (`vorfuehrung48`), für eine Person, die als Vollstreckungsorgan einschreitet (`Mitwirkung27a.alsOrgan27a`).
    * @key p48/abs1/satz2 -/
def aufnahmeDurchOrgan48 (vorfuehrung : Ausgang) (b : Bediensteter24) (besondererFall geeignet : Wertung) : Ausgang :=
  Mitwirkung27a.alsOrgan27a b besondererFall geeignet vorfuehrung

/-- **§ 48 Abs 1 Satz 3:** Ist ein weiterer Versuch der Vorführung durchzuführen, nachdem der Verpflichtete so oft nicht angetroffen wurde? Nach einem oder zwei Versuchen ohne Antreffen `besteht` (‚zwei weitere Versuche‘); nach dem dritten sagt der Text nichts mehr (‚nicht geregelt‘), ebenso ohne erfolglosen Versuch.
    * @key p48/abs1/satz3 -/
def weitererVersuch48 (nichtAngetroffen : Nat) : Ausgang :=
  if nichtAngetroffen = 0 then .nichtGeregelt else if nichtAngetroffen ≤ 2 then .besteht else .nichtGeregelt

/-- **§ 48 Abs 1 Satz 3 und Abs 2 Satz 4:** Ist die Vorführung gescheitert? Nach drei Versuchen ohne Antreffen (der erste und die zwei weiteren) `ja`; sonst die Wertung, ob sie aus einem anderen Grund gescheitert ist (Kleene-‚oder‘).
    * @key p48/abs1/satz3 -/
def gescheitert48 (nichtAngetroffen : Nat) (sonstGescheitert : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool (decide (3 ≤ nichtAngetroffen))) sonstGescheitert

/-- **§ 48 Abs 2 Satz 1:** Hat das Exekutionsgericht die Haft zu verhängen? Wenn der Verpflichtete vor Gericht ist (erschienen oder vorgeführt, Tatsache), die Abgabe verweigert (Tatsache) und das ungerechtfertigt ist (Wertung): Pflicht (`besteht`); sonst ‚nicht geregelt‘.
    * @key p48/abs2/satz1 -/
def haftWegenVerweigerung48 (vorGericht verweigert : Bool) (ungerechtfertigt : Wertung) : Ausgang :=
  if vorGericht && verweigert then folgeWenn ungerechtfertigt else .nichtGeregelt

/-- **§ 48 Abs 2 Satz 4:** Kann das Gericht die Haft verhängen, um die Vorführung zu ermöglichen? Wenn die Vorführung gescheitert ist (`gescheitert48`) und die Haft bis zur Abgabe erforderlich ist (Wertung): Befugnis (`folgeWenn`).
    * @key p48/abs2/satz4 -/
def haftZurVorfuehrung48 (gescheitert erforderlich : Wertung) : Ausgang :=
  folgeWenn (Wertung.und gescheitert erforderlich)

/-- **§ 48 Abs 2 Satz 2 mit § 360 Abs 2 Satz 1:** Darf die Person den Verpflichteten verhaften? Die Haft ist nach den §§ 360 bis 366 zu vollziehen; die Verhaftung nimmt auf Grund eines Haftbefehls des Exekutionsgerichts das Vollstreckungsorgan vor: mit Haftbefehl `besteht` für eine Person, die als Vollstreckungsorgan einschreitet (`Mitwirkung27a.alsOrgan27a`), ohne ‚nicht geregelt‘. Nach § 365 kann die Haft nicht vollzogen werden, solange die Gesundheit des Verpflichteten einer nahen und erheblichen Gefahr ausgesetzt würde (Wertung): dann `ausgeschlossen`. Ob ein Kostenvorschuss erlegt ist, ist unerheblich (§ 366; keine Eingabe).
    * @key p48/abs2/satz2 -/
def verhaftung48 (haftbefehl : Bool) (gesundheitGefaehrdet : Wertung) (b : Bediensteter24) (besondererFall geeignet : Wertung) : Ausgang :=
  match gesundheitGefaehrdet with
  | .ja => .ausgeschlossen
  | w => let x : Ausgang := if haftbefehl then .besteht else .nichtGeregelt
         let y := Mitwirkung27a.alsOrgan27a b besondererFall geeignet x
         if w = .offen ∧ y ≠ .nichtGeregelt then .offen else y

/-- Ob § 48 Abs 2 Satz 2 mit dem Vollzug nach §§ 360 bis 366 auch die Grenze des § 361 Satz 1 (höchstens zwei Monate je Verhängung) übernimmt (Lesart, keine Voreinstellung). -/
inductive Lesart48 where
  /-- Nur die Gesamtdauer von sechs Monaten (§ 361 betrifft die Verhängung, nicht den Vollzug). -/
  | ohne361
  /-- Zusätzlich höchstens zwei Monate je Verhängung (§ 361 Satz 1). -/
  | mit361
  deriving DecidableEq, Repr

/-- **§ 48 Abs 2 Satz 3 (Grenze in Tagen):** Wie viele Tage darf die Haft ab `beginn` höchstens dauern? Sechs Monate (`Datum.plusMonate`) abzüglich der Tage früherer Haft zur Erzwingung desselben Verzeichnisses (`fruehereTage`, ‚Gesamtdauer‘); nach `Lesart48.mit361` höchstens zwei Monate. Mehr frühere Tage als die sechs Monate kann es nach derselben Grenze nicht geben (unmögliche Eingabe): `none`; genau sechs Monate: `some 0`.
    * @key p48/abs2/satz3 -/
def hoechstTage48 (l : Lesart48) (beginn : KalenderTag) (fruehereTage : Nat) : Option Nat :=
  let sechs := (Datum.plusMonate beginn.val 6).toTag - beginn.val.toTag
  if sechs < fruehereTage then none
  else
    let gesamt := sechs - fruehereTage
    match l with
    | .ohne361 => some gesamt
    | .mit361 => some (min gesamt ((Datum.plusMonate beginn.val 2).toTag - beginn.val.toTag))

/-- **§ 48 Abs 2 Satz 3 (eine Lesart):** Darf die Haft am Tag `tag` andauern? Sie ‚endet, sobald der Verpflichtete das Vermögensverzeichnis abgibt‘: ab dem Tag der Abgabe `ausgeschlossen`. Sie ‚darf in ihrer Gesamtdauer sechs Monate nicht überschreiten‘ (`hoechstTage48`): vor dem Tag gleicher Zahl ‚nicht geregelt‘ (innerhalb der Grenze); an diesem Tag `offen` (Zählweise: ob er noch zur Dauer gehört, sagt der Text nicht); danach `ausgeschlossen`. Ein Ende an einem freien Tag wird nicht verschoben: § 126 Abs 2 ZPO betrifft das Ende einer Frist, nicht die Dauer einer Haft. Tag vor dem Beginn oder mehr frühere Tage als die sechs Monate (`hoechstTage48` gibt `none`): `none`.
    * @key p48/abs2/satz3 -/
def haftAmNach48 (l : Lesart48) (beginn tag : KalenderTag) (fruehereTage : Nat) (abgabe : Option KalenderTag) : Option Ausgang :=
  if tag.val.toTag < beginn.val.toTag then none
  else match hoechstTage48 l beginn fruehereTage with
  | none => none
  | some h =>
    let abgegeben : Bool := match abgabe with
      | some a => decide (a.val.toTag ≤ tag.val.toTag)
      | none => false
    if abgegeben then some .ausgeschlossen
    else
      let grenze := beginn.val.toTag + h
      if tag.val.toTag < grenze then some .nichtGeregelt
      else if tag.val.toTag = grenze then some .offen
      else some .ausgeschlossen

/-- **§ 48 Abs 2 Satz 3 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p48/abs2/satz3 -/
def haftAm48 (beginn tag : KalenderTag) (fruehereTage : Nat) (abgabe : Option KalenderTag) : Option Ausgang :=
  match haftAmNach48 .ohne361 beginn tag fruehereTage abgabe, haftAmNach48 .mit361 beginn tag fruehereTage abgabe with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-- **§ 48 Abs 3:** Ist dem verhafteten Verpflichteten auf seinen Antrag die Abgabe zu ermöglichen, durch die Person am Gericht `gerichtDesOrgans`? Auf Antrag eines Verhafteten (Tatsachen) ‚unverzüglich vom Vollstreckungsorgan des Exekutionsgerichts oder des Bezirksgerichts des Haftorts‘: Pflicht (`besteht`) für ein Vollstreckungsorgan eines dieser Gerichte (`Mitwirkung27a.alsOrgan27a`); ein anderes Gericht nennt der Text nicht.
    * @key p48/abs3 -/
def abgabeErmoeglichen48 (antrag verhaftet : Bool) (exekutionsgericht haftort gerichtDesOrgans : Nat)
    (b : Bediensteter24) (besondererFall geeignet : Wertung) : Ausgang :=
  if antrag && verhaftet then
    Mitwirkung27a.alsOrgan27a b besondererFall geeignet
      (if gerichtDesOrgans = exekutionsgericht ∨ gerichtDesOrgans = haftort then .besteht else .nichtGeregelt)
  else .nichtGeregelt

/-! ## Wirksamkeit der Verhängung (§ 48 Abs 4) -/

/-- **§ 48 Abs 4 Satz 1 (Ende des Jahres, offener Rahmen):** ein Jahr ab dem Beginn (`Datum.plusJahre`, Tag gleicher Zahl); ein Ende an einem freien Tag liegt zwischen keiner Verschiebung und § 126 Abs 2 ZPO (`Bewilligung7.rahmen7`).
    * @key p48/abs4/satz1 -/
def jahresfristEnde48 (k : Fristkalender) (beginn : KalenderTag) : Ende :=
  Bewilligung7.rahmen7 .keine .zpo126 k (Datum.plusJahre beginn.val 1).toTag

/-- Eine Wertung über die Rechtzeitigkeit als Wirksamkeit: `ja` = wirksam (`besteht`), `nein` = Wirksamkeit verloren (`ausgeschlossen`), `offen` = `offen`.
    * Keine Stelle des Gesetzes; Baustein für § 48 Abs 4. -/
def wirksamAus48 : Wertung → Ausgang
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- **§ 48 Abs 4 Satz 1 (je Sicht):** Ist die Verhängung der Haft am Tag `tag` noch wirksam? Sie ‚verliert ihre Wirksamkeit, wenn sie nicht innerhalb eines Jahres vollzogen worden ist‘ (`jahresfristEnde48`). Beginn nach dem **Wortlaut** die Verhängung; nach der **Rechtsprechung** (LG für ZRS Wien RWZ0000215) die Bewilligung der zwangsweisen Vorführung, wenn eine vorausging. Vollzogen am Tag `v`: wirksam, wenn `v` rechtzeitig war; nicht (noch nicht) vollzogen: wirksam, solange `tag` im Jahr liegt. Tag oder Vollzug vor der Verhängung: `none`.
    * @key p48/abs4/satz1 -/
def wirksamNach48 (s : Sicht5b) (k : Fristkalender) (verhaengung : KalenderTag) (vorfuehrungBewilligt vollzug : Option KalenderTag)
    (tag : KalenderTag) : Option Ausgang :=
  let beginn : KalenderTag := match s, vorfuehrungBewilligt with
    | .rechtsprechung, some v => v
    | _, _ => verhaengung
  let ende := jahresfristEnde48 k beginn
  if tag.val.toTag < verhaengung.val.toTag then none
  else match vollzug with
    | some v =>
      if v.val.toTag < verhaengung.val.toTag then none
      else if v.val.toTag ≤ tag.val.toTag then some (wirksamAus48 (ende.rechtzeitig v.val.toTag))
      else some (wirksamAus48 (ende.rechtzeitig tag.val.toTag))
    | none => some (wirksamAus48 (ende.rechtzeitig tag.val.toTag))

/-- **§ 48 Abs 4 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p48/abs4/satz1 -/
def wirksam48 (k : Fristkalender) (verhaengung : KalenderTag) (vorfuehrungBewilligt vollzug : Option KalenderTag) (tag : KalenderTag) : Option Ausgang :=
  match wirksamNach48 .wortlaut k verhaengung vorfuehrungBewilligt vollzug tag,
      wirksamNach48 .rechtsprechung k verhaengung vorfuehrungBewilligt vollzug tag with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-- **§ 48 Abs 4 Satz 2 und 3:** Hat die Verhängung ihre Wirksamkeit verloren (`ausgeschlossen` aus `wirksam48`), kann der Verpflichtete ‚jedoch neuerlich‘ zur Abgabe verhalten werden (Satz 2, `x` = `pflicht47`) und die Haft ‚unter den in Abs. 2 bezeichneten Voraussetzungen neuerlich verhängt werden‘ (Satz 3, `x` = `haftWegenVerweigerung48` oder `haftZurVorfuehrung48`): dann gilt `x`. Ist die Verhängung noch wirksam, sagt Abs 4 nichts; offen bleibt `offen`, außer `x` ist ‚nicht geregelt‘.
    * @key p48/abs4/satz2
    * @key p48/abs4/satz3 -/
def neuerlich48 (wirksamkeit x : Ausgang) : Ausgang :=
  match wirksamkeit with
  | .ausgeschlossen => x
  | .offen => if x = .nichtGeregelt then .nichtGeregelt else .offen
  | _ => .nichtGeregelt

/-! ## Neuerliche Abgabe (§ 49) -/

/-- **§ 49 Abs 1:** Sperre nach einer Abgabe oder einer vollzogenen Haft (Tag `seit`). Bis ein Jahr vergangen ist, ist die Glaubhaftmachung späteren Vermögenserwerbs notwendige Bedingung (‚nur dann‘, Satz 1 und 2): ohne sie `ausgeschlossen`; mit ihr gilt das Ergebnis `x` der Pflicht oder Haft; offen `offen` (außer `x` ist ‚nicht geregelt‘). Ist ‚mehr als ein Jahr‘ vergangen (`Exekutionspaket19.mehrAlsEinJahr49`, Satz 3), gilt `x`. Ein ausgeschlossenes `x` bleibt ausgeschlossen. Tag vor `seit`: `none`.
    * @key p49/abs1/satz1
    * @key p49/abs1/satz2
    * @key p49/abs1/satz3 -/
def gesperrt49 (x : Ausgang) (glaubhaft : Wertung) (seit tag : KalenderTag) : Option Ausgang :=
  if tag.val.toTag < seit.val.toTag then none
  else if Exekutionspaket19.mehrAlsEinJahr49 seit tag then some x
  else some (match glaubhaft with
    | .nein => .ausgeschlossen
    | .ja => x
    | .offen => if x = .ausgeschlossen then .ausgeschlossen else if x = .nichtGeregelt then .nichtGeregelt else .offen)

/-- **§ 49 Abs 1 Satz 1 und 3:** Ist der Verpflichtete, der am Tag `abgabe` ein Vermögensverzeichnis abgegeben hat, am Tag `tag` zur neuerlichen Abgabe verpflichtet, ‚auch dritten Gläubigern gegenüber‘ (der Gläubiger ist deshalb keine Eingabe)? Die Pflicht nach § 47 Abs 1 (`pflicht`, aus `pflicht47`; auch nach Ablauf des Jahres setzt die neuerliche Abgabe einen neuerlichen erfolglosen Vollzug voraus, vgl OGH RS0001726 zur früheren dreijährigen Frist) unter der Sperre des § 49 Abs 1 (`gesperrt49`).
    * @key p49/abs1/satz1
    * @key p49/abs1/satz3 -/
def neuerlicheAbgabe49 (pflicht : Ausgang) (glaubhaft : Wertung) (abgabe tag : KalenderTag) : Option Ausgang :=
  gesperrt49 pflicht glaubhaft abgabe tag

/-- **§ 49 Abs 1 Satz 2 und 3:** Darf gegen den Verpflichteten, an dem die sechsmonatige Haft nach § 48 bis zum Tag `vollzogenBis` vollzogen wurde, neuerlich die Haft verhängt werden? Die Haft nach § 48 Abs 2 (`haft`) unter der Sperre des § 49 Abs 1 (`gesperrt49`). Wurde keine sechsmonatige Haft vollzogen (Tatsache), sagt § 49 nichts: es gilt `haft`.
    * @key p49/abs1/satz2
    * @key p49/abs1/satz3 -/
def neuerlicheHaft49 (haft : Ausgang) (sechsMonateVollzogen : Bool) (glaubhaft : Wertung) (vollzogenBis tag : KalenderTag) : Option Ausgang :=
  if sechsMonateVollzogen then gesperrt49 haft glaubhaft vollzogenBis tag
  else if tag.val.toTag < vollzogenBis.val.toTag then none
  else some haft

/-- **§ 49 Abs 2:** Ist dem betreibenden Gläubiger eine Ausfertigung des zuletzt abgegebenen Verzeichnisses zu übersenden? Wenn die Voraussetzungen des § 47 Abs 1 gegeben sind (`pflicht` = `besteht`) und die neuerliche Abgabe unzulässig ist (`neuerlich` = `ausgeschlossen`, aus `neuerlicheAbgabe49`): Pflicht (`besteht`); sonst ‚nicht geregelt‘; offene Teile `offen`.
    * @key p49/abs2 -/
def uebersendung49 (pflicht neuerlich : Ausgang) : Ausgang :=
  let unzulaessig : Wertung := match neuerlich with
    | .ausgeschlossen => .ja
    | .offen => .offen
    | _ => .nein
  folgeWenn (Wertung.und (Vollzug16.alsWertung18 pflicht) unzulaessig)

/-! ## Ergänzung des Verzeichnisses (Rechtsprechung zu §§ 47 und 49) -/

/-- Worauf die Unvollständigkeit des Verzeichnisses zurückgeht (Rechtsprechung zu § 49). -/
inductive Ursache49 where
  /-- Ein anwesender betreibender Gläubiger hat entsprechende Fragen unterlassen. -/
  | fragenUnterlassen
  /-- Das Gericht hat nicht auf die Vollständigkeit der Angaben gedrungen. -/
  | gerichtNichtGedrungen
  /-- Der Verpflichtete hat sich geirrt (etwa eine falsche Person als Schuldner bezeichnet, OGH RS0001676). -/
  | irrtumDesVerpflichteten
  deriving DecidableEq, Repr

/-- Welcher der beiden Rechtssätze zur Ergänzung gerechnet wird (Lesart, keine Voreinstellung). -/
inductive LesartErgaenzung49 where
  /-- OGH RS0001758: nur ohne Mitverschulden des Gläubigers, wenn das Gericht nicht auf Vollständigkeit gedrungen hat. -/
  | rs0001758
  /-- OGH RS0001684: nur wenn ein anwesender Gläubiger Fragen unterlassen hat oder die Unvollständigkeit nicht auf einen Gerichtsfehler zurückgeht. -/
  | rs0001684
  deriving DecidableEq, Repr

/-- **Rechtsprechung zu § 49 (eine Lesart):** Ist der Verpflichtete zur Ergänzung seines Verzeichnisses zu verhalten? Der Wortlaut der §§ 47 bis 49 sagt dazu nichts. Voraussetzung ist, dass das Verzeichnis unvollständig ist oder, in Analogie zu § 49, eine Änderung bescheinigt wird (OGH RS0001718; notwendige Bedingung: fehlt beides, `ausgeschlossen`). Ist es unvollständig, nach `LesartErgaenzung49.rs0001758` ausgeschlossen bei unterlassenen Fragen des Gläubigers, nach `LesartErgaenzung49.rs0001684` ausgeschlossen bei einem Gerichtsfehler; sonst `besteht` (auch beim Irrtum des Verpflichteten, OGH RS0001676). Nur eine bescheinigte Änderung: `besteht`, offen `offen`.
    * @key p49/abs1/satz1 -/
def ergaenzungNach49 (l : LesartErgaenzung49) (unvollstaendig : Bool) (aenderungBescheinigt : Wertung) (u : Ursache49) : Ausgang :=
  if unvollstaendig then
    match l, u with
    | .rs0001758, .fragenUnterlassen => .ausgeschlossen
    | .rs0001684, .gerichtNichtGedrungen => .ausgeschlossen
    | _, _ => .besteht
  else match aenderungBescheinigt with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- **Rechtsprechung zu § 49 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen` (`Zustaendigkeit5b.beide5b`).
    * @key p49/abs1/satz1 -/
def ergaenzung49 (unvollstaendig : Bool) (aenderungBescheinigt : Wertung) (u : Ursache49) : Ausgang :=
  beide5b (ergaenzungNach49 .rs0001758 unvollstaendig aenderungBescheinigt u) (ergaenzungNach49 .rs0001684 unvollstaendig aenderungBescheinigt u)

/-! ## Sätze -/

/-- **§ 47 Abs 1 Z 1:** Kein Vollzug: `nein`. Ein einziger Vollzugsort ohne pfändbare Sachen: `ja`. Zwei Vollzugsorte, erfolglos am Ort des gewöhnlichen Aufenthalts, am anderen Sachen von ausreichendem Wert: `ja`. Zwei Orte ohne Aufenthalt, einer erfolglos, einer nicht: `nein`; eine offene Unzulänglichkeit macht das Ergebnis `offen`. -/
theorem z1_47_beispiele :
    z1_47 [] = .nein ∧
    z1_47 [⟨false, .keinePfaendbaren⟩] = .ja ∧
    z1_47 [⟨false, .sachen .nein⟩] = .nein ∧
    z1_47 [⟨true, .nurVonDrittenBeansprucht⟩, ⟨false, .sachen .nein⟩] = .ja ∧
    z1_47 [⟨false, .keinePfaendbaren⟩, ⟨false, .sachen .nein⟩] = .nein ∧
    z1_47 [⟨false, .keinePfaendbaren⟩, ⟨false, .sachen .offen⟩] = .offen ∧
    z1_47 [⟨true, .sachen .nein⟩, ⟨false, .keinePfaendbaren⟩] = .nein ∧
    z1_47 [⟨false, .keinePfaendbaren⟩, ⟨false, .sachen .ja⟩] = .ja := by decide

/-- **Grenze (§ 47 Abs 1 Z 2):** Forderung samt Nebengebühren 1 000 Euro: voraussichtlicher Jahreserlös 999,99 Euro reicht nicht (`ja`), 1 000 Euro reicht (`nein`); die nicht positive Antwort des Dachverbands genügt allein; ohne Forderungsexekution nach § 295 `nein`; Forderung null `none`. -/
theorem z2_47_grenze :
    z2_47 true false 99999 100000 = some .ja ∧ z2_47 true false 100000 100000 = some .nein ∧
    z2_47 true true 100000 100000 = some .ja ∧ z2_47 false true 0 100000 = some .nein ∧
    z2_47 true true 0 0 = none := by decide

/-- **Spannung (§ 47 Abs 1, OGH RS0107714):** Lohnpfändung und Fahrnisexekution beantragt, nur die Fahrnisexekution erfolglos: nach dem Wortlaut Pflicht, nach der Rechtsprechung ausgeschlossen, zusammen `offen`; beide erfolglos: Pflicht; nur eine Exekution beantragt: Pflicht nach beiden Sichten. Nichts erfolglos: nach dem Wortlaut ‚nicht geregelt‘. Anderer Antrag des Gläubigers: ‚nicht geregelt‘. -/
theorem pflicht47_sichten :
    pflichtNach47 .wortlaut false .ja .nein true = .besteht ∧
    pflichtNach47 .rechtsprechung false .ja .nein true = .ausgeschlossen ∧
    pflicht47 false .ja .nein true = .offen ∧
    pflicht47 false .ja .ja true = .besteht ∧
    pflicht47 false .ja .nein false = .besteht ∧
    pflicht47 false .nein .ja false = .besteht ∧
    pflichtNach47 .wortlaut false .nein .nein true = .nichtGeregelt ∧
    pflichtNach47 .rechtsprechung false .ja .offen true = .offen ∧
    pflicht47 false .nein .nein false = .nichtGeregelt ∧
    pflicht47 false .offen .nein false = .offen ∧
    pflicht47 true .ja .ja true = .nichtGeregelt := by decide

/-- **§ 47 Abs 1 (für alle Eingaben):** Nach dem Wortlaut ist die Pflicht nie `ausgeschlossen` (kein Umkehrschluss aus ‚wenn‘); einen Ausschluss bringt nur die Rechtsprechung (RS0107714). -/
theorem pflicht47_wortlaut_nie_ausgeschlossen (a : Bool) (z1 z2 : Wertung) (b : Bool) :
    pflichtNach47 .wortlaut a z1 z2 b ≠ .ausgeschlossen := by
  cases a <;> cases z1 <;> cases z2 <;> cases b <;> decide

/-- **Spannung (§ 47 Abs 1 Satz 1, OGH RS0001705, RS0001697):** Sachen, Forderungen (auch zweifelhafte) und Konten mit Guthaben sind anzugeben; ein Konto ohne Guthaben nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung nicht anzugeben (`ausgeschlossen`). Ob eine Forderung zweifelhaft ist, ändert an der Pflicht zur Angabe nichts. -/
theorem anzugeben47_sichten :
    anzugebenNach47 .wortlaut (.sache false) = .besteht ∧ anzugebenNach47 .rechtsprechung (.forderung true) = .besteht ∧
    anzugebenNach47 .rechtsprechung .kontoMitGuthaben = .besteht ∧
    anzugebenNach47 .wortlaut .kontoOhneGuthaben = .nichtGeregelt ∧
    anzugebenNach47 .rechtsprechung .kontoOhneGuthaben = .ausgeschlossen ∧
    (∀ s : Sicht5b, anzugebenNach47 s (.forderung true) = anzugebenNach47 s (.forderung false)) := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, ?_⟩
  intro s; cases s <;> rfl

/-- **§ 47 Abs 2:** Zugleich gepfändete Sache mit Hinweis auf das Protokoll: keine Ortsangabe nötig, ohne Hinweis schon. Streitige Forderung: Schuldner, Schuldgrund, Hinweis und Beweismittel; unstreitige: kein Hinweis. Vollständig nur mit allen Pflichtangaben. -/
theorem angaben47_beispiele :
    angabePflicht47 (.sache true) true .ort = .nichtGeregelt ∧ angabePflicht47 (.sache true) false .ort = .besteht ∧
    angabePflicht47 (.sache false) true .ort = .besteht ∧ angabePflicht47 (.sache false) false .schuldner = .nichtGeregelt ∧
    angabePflicht47 (.forderung true) false .hinweisStreitig = .besteht ∧
    angabePflicht47 (.forderung false) false .hinweisStreitig = .nichtGeregelt ∧
    angabePflicht47 .kontoMitGuthaben false .schuldgrund = .besteht ∧
    angabePflicht47 (.forderung false) false .beweismittel = .besteht ∧
    vollstaendig47 (.sache true) true [] = true ∧ vollstaendig47 (.sache false) false [] = false ∧
    vollstaendig47 (.forderung true) false [.ort, .schuldner, .schuldgrund, .beweismittel] = false ∧
    vollstaendig47 (.forderung true) false [.ort, .schuldner, .schuldgrund, .hinweisStreitig, .beweismittel] = true ∧
    vollstaendig47 (.forderung false) false [.ort, .schuldner, .schuldgrund, .beweismittel] = true ∧
    vollstaendig47 (.forderung false) false [.ort, .schuldgrund, .beweismittel] = false ∧
    vollstaendig47 (.forderung false) false [.ort, .schuldner, .beweismittel] = false ∧
    vollstaendig47 (.forderung false) false [.ort, .schuldner, .schuldgrund] = false := by decide

/-- **§ 47 Abs 2 Schlussteil:** Das Gericht protokolliert Angaben über pfändbare Sachen (Formular), nicht über unpfändbare oder wertlose; Belehrung und Einsicht immer. Ein Gerichtsvollzieher wie das Gericht; ein anderer Bediensteter nur im besonderen Fall und geeignet; eine Person, die kein Gerichtsbediensteter ist, nicht. Abgabe: ohne Angaben `nein`, ohne Unterschrift `offen`, mit Unterschrift `ja`. -/
theorem aufnahme47_beispiele :
    aufnahmePflicht47 .gericht .nein .protokoll = .besteht ∧ aufnahmePflicht47 .gericht .ja .formular = .nichtGeregelt ∧
    aufnahmePflicht47 .gericht .offen .protokoll = .offen ∧ aufnahmePflicht47 .gericht .ja .belehrung = .besteht ∧
    aufnahmePflicht47 .gericht .ja .einsicht = .besteht ∧
    aufnahmePflicht47 (.organ .gerichtsvollzieher .nein .nein) .nein .protokoll = .besteht ∧
    aufnahmePflicht47 (.organ .andererGerichtsbediensteter .ja .ja) .ja .belehrung = .besteht ∧
    aufnahmePflicht47 (.organ .andererGerichtsbediensteter .nein .ja) .nein .protokoll = .nichtGeregelt ∧
    aufnahmePflicht47 (.organ .keinGerichtsbediensteter .ja .ja) .nein .einsicht = .nichtGeregelt ∧
    abgegeben47 false true = .nein ∧ abgegeben47 true false = .offen ∧ abgegeben47 true true = .ja := by decide

/-- **Spannung (§ 47 Abs 3 und 4, OGH RS0113235):** Finanzprokuratur und Verwaltungsbehörde nach erfolgloser Exekution wegen Steuern: Befugnis; ein Privater oder andere Forderungen: ‚nicht geregelt‘. Antrag beim Bezirksgericht des erfolglosen Versuchs. Zusätzliche dienliche Frage: Befugnis; Auftrag zur Urkundenvorlage nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung ausgeschlossen. -/
theorem abs3_abs4_47_beispiele :
    verlangen47 .finanzprokuratur true .ja = .besteht ∧ verlangen47 .verwaltungsbehoerde true .offen = .offen ∧
    verlangen47 .verwaltungsbehoerde false .ja = .nichtGeregelt ∧ verlangen47 .andere true .ja = .nichtGeregelt ∧
    verlangen47 .finanzprokuratur true .nein = .nichtGeregelt ∧
    gericht47 12 12 = .besteht ∧ gericht47 12 13 = .nichtGeregelt ∧
    zusatzNach47 .wortlaut .frage .ja = .besteht ∧ zusatzNach47 .rechtsprechung .frage .nein = .nichtGeregelt ∧
    zusatzNach47 .wortlaut .urkundenvorlage .ja = .nichtGeregelt ∧
    zusatzNach47 .rechtsprechung .urkundenvorlage .ja = .ausgeschlossen ∧
    beide5b (zusatzNach47 .wortlaut .urkundenvorlage .ja) (zusatzNach47 .rechtsprechung .urkundenvorlage .ja) = .offen := by decide

/-- **§ 48 Abs 1:** Geladen, nicht erschienen, nicht entschuldigt: Vorführung anzuordnen; entschuldigt oder erschienen oder nicht geladen: ‚nicht geregelt‘. Der Vorführungsauftrag erfasst die Aufnahme durch den Gerichtsvollzieher, nicht durch eine Person, die kein Gerichtsbediensteter ist. **Grenze:** nach zwei Versuchen ohne Antreffen noch ein Versuch, nach dem dritten nicht mehr; gescheitert ab dem dritten. -/
theorem vorfuehrung48_grenze :
    vorfuehrung48 true false .nein = .besteht ∧ vorfuehrung48 true false .ja = .nichtGeregelt ∧
    vorfuehrung48 true false .offen = .offen ∧ vorfuehrung48 true true .nein = .nichtGeregelt ∧
    vorfuehrung48 false false .nein = .nichtGeregelt ∧
    aufnahmeDurchOrgan48 .besteht .gerichtsvollzieher .nein .nein = .besteht ∧
    aufnahmeDurchOrgan48 .nichtGeregelt .gerichtsvollzieher .nein .nein = .nichtGeregelt ∧
    aufnahmeDurchOrgan48 .besteht .keinGerichtsbediensteter .ja .ja = .nichtGeregelt ∧
    weitererVersuch48 0 = .nichtGeregelt ∧ weitererVersuch48 1 = .besteht ∧ weitererVersuch48 2 = .besteht ∧
    weitererVersuch48 3 = .nichtGeregelt ∧
    gescheitert48 2 .nein = .nein ∧ gescheitert48 3 .nein = .ja ∧ gescheitert48 2 .offen = .offen ∧
    gescheitert48 1 .ja = .ja := by decide

/-- **§ 48 Abs 2:** Ungerechtfertigte Verweigerung vor Gericht: Haft zu verhängen; nicht vor Gericht oder nicht verweigert: ‚nicht geregelt‘. Haft zur Vorführung: gescheitert und erforderlich. Verhaftung durch den Gerichtsvollzieher mit Haftbefehl; ohne Haftbefehl ‚nicht geregelt‘; bei Gefahr für die Gesundheit ausgeschlossen (§ 365), offene Gefahr `offen`. -/
theorem haft48_beispiele :
    haftWegenVerweigerung48 true true .ja = .besteht ∧ haftWegenVerweigerung48 true true .nein = .nichtGeregelt ∧
    haftWegenVerweigerung48 false true .ja = .nichtGeregelt ∧ haftWegenVerweigerung48 true false .ja = .nichtGeregelt ∧
    haftZurVorfuehrung48 (gescheitert48 3 .nein) .ja = .besteht ∧ haftZurVorfuehrung48 (gescheitert48 2 .nein) .ja = .nichtGeregelt ∧
    haftZurVorfuehrung48 .ja .offen = .offen ∧
    verhaftung48 true .nein .gerichtsvollzieher .nein .nein = .besteht ∧
    verhaftung48 false .nein .gerichtsvollzieher .nein .nein = .nichtGeregelt ∧
    verhaftung48 true .ja .gerichtsvollzieher .nein .nein = .ausgeschlossen ∧
    verhaftung48 true .offen .gerichtsvollzieher .nein .nein = .offen ∧
    verhaftung48 false .offen .gerichtsvollzieher .nein .nein = .nichtGeregelt ∧
    verhaftung48 true .nein .keinGerichtsbediensteter .nein .nein = .nichtGeregelt := by decide

/-- **§ 48 Abs 2 Satz 3 (Ende der Haft):** Haft ab Montag, 8. 6. 2026; die sechs Monate enden am Feiertag 8. 12. 2026. Ohne § 361: am 7. 12. innerhalb, am 8. 12. (Zählweise) `offen`, am 9. 12. ausgeschlossen (keine Verschiebung). Mit § 361 enden die zwei Monate am Samstag, 8. 8. 2026: am 7. 8. innerhalb, am 8. 8. `offen`, am 9. 8. ausgeschlossen. Beide Lesarten zusammen: am 7. 8. innerhalb, am 1. 9. `offen`. Mit zehn Tagen früherer Haft ohne § 361 am 27. 11. innerhalb, am 28. 11. `offen`. Tag vor dem Beginn `none`. -/
theorem haftAm48_enden :
    haftAmNach48 .ohne361 (kt 2026 6 8) (kt 2026 12 7) 0 none = some .nichtGeregelt ∧
    haftAmNach48 .ohne361 (kt 2026 6 8) (kt 2026 12 8) 0 none = some .offen ∧
    haftAmNach48 .ohne361 (kt 2026 6 8) (kt 2026 12 9) 0 none = some .ausgeschlossen ∧
    haftAmNach48 .mit361 (kt 2026 6 8) (kt 2026 8 7) 0 none = some .nichtGeregelt ∧
    haftAmNach48 .mit361 (kt 2026 6 8) (kt 2026 8 8) 0 none = some .offen ∧
    haftAmNach48 .mit361 (kt 2026 6 8) (kt 2026 8 9) 0 none = some .ausgeschlossen ∧
    haftAm48 (kt 2026 6 8) (kt 2026 8 7) 0 none = some .nichtGeregelt ∧
    haftAm48 (kt 2026 6 8) (kt 2026 9 1) 0 none = some .offen ∧
    haftAmNach48 .ohne361 (kt 2026 6 8) (kt 2026 11 27) 10 none = some .nichtGeregelt ∧
    haftAmNach48 .ohne361 (kt 2026 6 8) (kt 2026 11 28) 10 none = some .offen ∧
    haftAm48 (kt 2026 6 8) (kt 2026 6 7) 0 none = none := by decide +kernel

/-- **§ 48 Abs 2 Satz 3 (unmögliche Eingabe):** Haft ab 8. 6. 2026; die sechs Monate bis 8. 12. 2026 sind 183 Tage. Mit 183 Tagen früherer Haft bleiben 0 Tage (am Tag des Beginns `offen` wie am Tag gleicher Zahl, danach ausgeschlossen); mit 184 Tagen wäre die Gesamtdauer schon überschritten: `none`, nach beiden Lesarten und zusammen. -/
theorem haftAm48_fruehereTage_unmoeglich :
    hoechstTage48 .ohne361 (kt 2026 6 8) 183 = some 0 ∧ hoechstTage48 .ohne361 (kt 2026 6 8) 184 = none ∧
    hoechstTage48 .mit361 (kt 2026 6 8) 183 = some 0 ∧ hoechstTage48 .mit361 (kt 2026 6 8) 184 = none ∧
    hoechstTage48 .mit361 (kt 2026 6 8) 0 = some 61 ∧
    haftAmNach48 .ohne361 (kt 2026 6 8) (kt 2026 6 8) 183 none = some .offen ∧
    haftAmNach48 .ohne361 (kt 2026 6 8) (kt 2026 6 9) 183 none = some .ausgeschlossen ∧
    haftAmNach48 .ohne361 (kt 2026 6 8) (kt 2026 6 9) 184 none = none ∧
    haftAm48 (kt 2026 6 8) (kt 2026 6 9) 184 (some (kt 2026 6 9)) = none := by decide +kernel

/-- **§ 48 Abs 2 Satz 3:** Abgabe am 1. 7. 2026: am 30. 6. Haft innerhalb der Grenze, ab dem 1. 7. ausgeschlossen. -/
theorem haftAm48_abgabe :
    haftAm48 (kt 2026 6 8) (kt 2026 6 30) 0 (some (kt 2026 7 1)) = some .nichtGeregelt ∧
    haftAm48 (kt 2026 6 8) (kt 2026 7 1) 0 (some (kt 2026 7 1)) = some .ausgeschlossen ∧
    haftAm48 (kt 2026 6 8) (kt 2026 7 2) 0 (some (kt 2026 7 1)) = some .ausgeschlossen := by
  decide +kernel

/-- **§ 48 Abs 2 Satz 3 (für alle Tage):** Hat der Verpflichtete das Verzeichnis an oder vor dem Tag abgegeben, ist die Haft an diesem Tag nach jeder Lesart ausgeschlossen (sie ‚endet, sobald‘ er abgibt); vorausgesetzt, die früheren Tage `f` überschreiten die sechs Monate nicht (sonst `none`, `haftAm48_fruehereTage_unmoeglich`). -/
theorem haft48_endet_mit_abgabe (l : Lesart48) (b t a : KalenderTag) (f : Nat)
    (hb : b.val.toTag ≤ t.val.toTag) (ha : a.val.toTag ≤ t.val.toTag)
    (hf : f ≤ (Datum.plusMonate b.val 6).toTag - b.val.toTag) :
    haftAmNach48 l b t f (some a) = some .ausgeschlossen := by
  have h1 : ¬ (t.val.toTag < b.val.toTag) := by omega
  have h2 : ¬ ((Datum.plusMonate b.val 6).toTag - b.val.toTag < f) := by omega
  unfold haftAmNach48 hoechstTage48
  cases l <;> simp [h1, h2, ha]

/-- **§ 48 Abs 3:** Auf Antrag des Verhafteten: Gerichtsvollzieher des Exekutionsgerichts oder des Bezirksgerichts des Haftorts verpflichtet; eines anderen Gerichts ‚nicht geregelt‘; ohne Antrag ‚nicht geregelt‘. -/
theorem abgabeErmoeglichen48_beispiele :
    abgabeErmoeglichen48 true true 3 7 3 .gerichtsvollzieher .nein .nein = .besteht ∧
    abgabeErmoeglichen48 true true 3 7 7 .gerichtsvollzieher .nein .nein = .besteht ∧
    abgabeErmoeglichen48 true true 3 7 9 .gerichtsvollzieher .nein .nein = .nichtGeregelt ∧
    abgabeErmoeglichen48 false true 3 7 3 .gerichtsvollzieher .nein .nein = .nichtGeregelt ∧
    abgabeErmoeglichen48 true false 3 7 3 .gerichtsvollzieher .nein .nein = .nichtGeregelt ∧
    abgabeErmoeglichen48 true true 3 7 3 .andererGerichtsbediensteter .offen .ja = .offen := by decide

/-- **Spannung (§ 48 Abs 4, LG für ZRS Wien RWZ0000215):** Vorführung am 1. 12. 2025 bewilligt, Haft am 15. 1. 2026 verhängt, nicht vollzogen. Am 1. 12. 2026 nach beiden Sichten wirksam; am 2. 12. 2026 nach dem Wortlaut wirksam, nach der Rechtsprechung (Jahr ab der Vorführung) nicht mehr, zusammen `offen`; am 16. 1. 2027 nach beiden verloren. Ohne Vorführung rechnen beide gleich. -/
theorem wirksam48_sichten :
    wirksamNach48 .wortlaut (argKalender .offen) (kt 2026 1 15) (some (kt 2025 12 1)) none (kt 2026 12 1) = some .besteht ∧
    wirksamNach48 .rechtsprechung (argKalender .offen) (kt 2026 1 15) (some (kt 2025 12 1)) none (kt 2026 12 1) = some .besteht ∧
    wirksamNach48 .wortlaut (argKalender .offen) (kt 2026 1 15) (some (kt 2025 12 1)) none (kt 2026 12 2) = some .besteht ∧
    wirksamNach48 .rechtsprechung (argKalender .offen) (kt 2026 1 15) (some (kt 2025 12 1)) none (kt 2026 12 2) = some .ausgeschlossen ∧
    wirksam48 (argKalender .offen) (kt 2026 1 15) (some (kt 2025 12 1)) none (kt 2026 12 2) = some .offen ∧
    wirksam48 (argKalender .offen) (kt 2026 1 15) (some (kt 2025 12 1)) none (kt 2027 1 16) = some .ausgeschlossen ∧
    wirksam48 (argKalender .offen) (kt 2026 1 15) none none (kt 2027 1 15) = some .besteht ∧
    wirksam48 (argKalender .offen) (kt 2026 1 15) none none (kt 2027 1 16) = some .ausgeschlossen := by decide +kernel

/-- **§ 48 Abs 4, Ende am Feiertag:** Haft am 8. 12. 2025 verhängt, ein Jahr endet am Feiertag 8. 12. 2026: nicht vollzogen am 8. 12. 2026 wirksam, am 9. 12. `offen` (Verschiebung), am 10. 12. verloren. Vollzogen am 9. 12. 2026: auch später `offen`; am 8. 12. 2026: wirksam. Tag oder Vollzug vor der Verhängung `none`. -/
theorem wirksam48_feiertag :
    wirksam48 (argKalender .offen) (kt 2025 12 8) none none (kt 2026 12 8) = some .besteht ∧
    wirksam48 (argKalender .offen) (kt 2025 12 8) none none (kt 2026 12 9) = some .offen ∧
    wirksam48 (argKalender .offen) (kt 2025 12 8) none none (kt 2026 12 10) = some .ausgeschlossen ∧
    wirksam48 (argKalender .offen) (kt 2025 12 8) none (some (kt 2026 12 9)) (kt 2027 2 1) = some .offen ∧
    wirksam48 (argKalender .offen) (kt 2025 12 8) none (some (kt 2026 12 8)) (kt 2027 2 1) = some .besteht ∧
    wirksam48 (argKalender .offen) (kt 2025 12 8) none none (kt 2025 12 7) = none ∧
    wirksam48 (argKalender .offen) (kt 2025 12 8) none none (kt 2025 12 8) = some .besteht ∧
    wirksam48 (argKalender .offen) (kt 2025 12 8) none (some (kt 2025 12 8)) (kt 2027 2 1) = some .besteht ∧
    wirksam48 (argKalender .offen) (kt 2025 12 8) none (some (kt 2025 12 7)) (kt 2026 1 7) = none := by decide +kernel

/-- **§ 48 Abs 4 Satz 2 und 3:** Verlorene Wirksamkeit: neuerliche Pflicht und neuerliche Haft nach Abs 2; noch wirksam: ‚nicht geregelt‘; offen: `offen`. -/
theorem neuerlich48_beispiele :
    neuerlich48 .ausgeschlossen .besteht = .besteht ∧ neuerlich48 .ausgeschlossen (haftWegenVerweigerung48 true true .ja) = .besteht ∧
    neuerlich48 .besteht .besteht = .nichtGeregelt ∧ neuerlich48 .offen .besteht = .offen ∧
    neuerlich48 .offen .nichtGeregelt = .nichtGeregelt := by decide

/-- **Grenze (§ 49 Abs 1):** Abgabe am Montag, 8. 12. 2025, Pflicht nach § 47 gegeben. Am 8. 12. 2026 (genau ein Jahr) ohne Glaubhaftmachung ausgeschlossen, mit ihr Pflicht, offen `offen`; am 9. 12. 2026 Pflicht ohne Glaubhaftmachung. Ohne Voraussetzungen des § 47 auch nach dem Jahr keine Pflicht (‚nicht geregelt‘, RS0001726). Tag vor der Abgabe `none`. -/
theorem neuerlicheAbgabe49_grenze :
    neuerlicheAbgabe49 .besteht .nein (kt 2025 12 8) (kt 2026 12 8) = some .ausgeschlossen ∧
    neuerlicheAbgabe49 .besteht .ja (kt 2025 12 8) (kt 2026 12 8) = some .besteht ∧
    neuerlicheAbgabe49 .besteht .offen (kt 2025 12 8) (kt 2026 12 8) = some .offen ∧
    neuerlicheAbgabe49 .besteht .nein (kt 2025 12 8) (kt 2026 12 9) = some .besteht ∧
    neuerlicheAbgabe49 .nichtGeregelt .nein (kt 2025 12 8) (kt 2026 12 9) = some .nichtGeregelt ∧
    neuerlicheAbgabe49 .nichtGeregelt .offen (kt 2025 12 8) (kt 2026 6 9) = some .nichtGeregelt ∧
    neuerlicheAbgabe49 .ausgeschlossen .offen (kt 2025 12 8) (kt 2026 6 9) = some .ausgeschlossen ∧
    neuerlicheAbgabe49 .besteht .nein (kt 2025 12 8) (kt 2025 12 8) = some .ausgeschlossen ∧
    neuerlicheAbgabe49 .besteht .nein (kt 2025 12 8) (kt 2025 12 7) = none := by decide +kernel

/-- **Abgleich mit `EO.Exekutionspaket19` (§ 49 Abs 1 und § 20 Abs 3 Satz 2, für alle Eingaben):** Ist die Pflicht nach § 47 gegeben, ist die neuerliche Abgabe genau dann ausgeschlossen, wenn sie außerhalb des erweiterten Pakets nach `Exekutionspaket19.neuerlichesVerzeichnis20` ausgeschlossen ist, und genau dann unmöglich (`none`), wenn dort. -/
theorem neuerlicheAbgabe49_wie_20 (g : Wertung) (a t : KalenderTag) :
    (neuerlicheAbgabe49 .besteht g a t = some .ausgeschlossen ↔
      Exekutionspaket19.neuerlichesVerzeichnis20 false g a t = some .ausgeschlossen) ∧
    (neuerlicheAbgabe49 .besteht g a t = none ↔ Exekutionspaket19.neuerlichesVerzeichnis20 false g a t = none) := by
  unfold neuerlicheAbgabe49 gesperrt49 Exekutionspaket19.neuerlichesVerzeichnis20
  by_cases h1 : t.val.toTag < a.val.toTag
  · simp [h1]
  · by_cases h2 : Exekutionspaket19.mehrAlsEinJahr49 a t = true
    · simp [h1, h2]
    · cases g <;> simp [h1, h2, notwendigeBedingung]

/-- **Abweichung von § 20 Abs 3 Satz 2:** Im erweiterten Paket kann der Verwalter den Verpflichteten am 8. 12. 2026 auffordern (§ 49 Abs 1 nicht anzuwenden), außerhalb ist die neuerliche Abgabe ohne Glaubhaftmachung ausgeschlossen. -/
theorem neuerlicheAbgabe49_und_paket :
    Exekutionspaket19.neuerlichesVerzeichnis20 true .nein (kt 2025 12 8) (kt 2026 12 8) = some .besteht ∧
    neuerlicheAbgabe49 .besteht .nein (kt 2025 12 8) (kt 2026 12 8) = some .ausgeschlossen := by decide +kernel

/-- **§ 49 Abs 1 Satz 2 und 3:** Sechsmonatige Haft bis 8. 12. 2025 vollzogen: neuerliche Haft am 8. 12. 2026 nur mit Glaubhaftmachung, am 9. 12. 2026 ohne; ohne vollzogene sechsmonatige Haft gilt § 48 allein. -/
theorem neuerlicheHaft49_grenze :
    neuerlicheHaft49 .besteht true .nein (kt 2025 12 8) (kt 2026 12 8) = some .ausgeschlossen ∧
    neuerlicheHaft49 .besteht true .ja (kt 2025 12 8) (kt 2026 12 8) = some .besteht ∧
    neuerlicheHaft49 .besteht true .nein (kt 2025 12 8) (kt 2026 12 9) = some .besteht ∧
    neuerlicheHaft49 .besteht false .nein (kt 2025 12 8) (kt 2026 3 1) = some .besteht ∧
    neuerlicheHaft49 .besteht false .nein (kt 2025 12 8) (kt 2025 12 8) = some .besteht ∧
    neuerlicheHaft49 .besteht false .nein (kt 2025 12 8) (kt 2025 12 7) = none := by decide +kernel

/-- **§ 49 Abs 1 (für alle Eingaben):** Ein ausgeschlossenes Ergebnis bleibt unter der Sperre ausgeschlossen, und ohne Glaubhaftmachung ist es innerhalb des Jahres immer ausgeschlossen. -/
theorem gesperrt49_ausschluss (g : Wertung) (x : Ausgang) (s t : KalenderTag) (h : s.val.toTag ≤ t.val.toTag) :
    gesperrt49 .ausgeschlossen g s t = some .ausgeschlossen ∧
    (Exekutionspaket19.mehrAlsEinJahr49 s t = false → gesperrt49 x .nein s t = some .ausgeschlossen) := by
  have h1 : ¬ (t.val.toTag < s.val.toTag) := by omega
  constructor
  · unfold gesperrt49; cases g <;> simp [h1]
  · intro hj; unfold gesperrt49; simp [h1, hj]

/-- **§ 49 Abs 2:** Voraussetzungen des § 47 gegeben und neuerliche Abgabe ausgeschlossen: Ausfertigung zu übersenden (etwa am 8. 12. 2026 nach einer Abgabe am 8. 12. 2025 ohne Glaubhaftmachung); neuerliche Abgabe zulässig oder Voraussetzungen nicht gegeben: ‚nicht geregelt‘; offen `offen`. -/
theorem uebersendung49_beispiele :
    uebersendung49 .besteht .ausgeschlossen = .besteht ∧ uebersendung49 .besteht .besteht = .nichtGeregelt ∧
    uebersendung49 .nichtGeregelt .ausgeschlossen = .nichtGeregelt ∧ uebersendung49 .offen .ausgeschlossen = .offen ∧
    uebersendung49 .besteht .offen = .offen ∧
    (neuerlicheAbgabe49 .besteht .nein (kt 2025 12 8) (kt 2026 12 8)).map (uebersendung49 .besteht) = some .besteht ∧
    (neuerlicheAbgabe49 .besteht .nein (kt 2025 12 8) (kt 2026 12 9)).map (uebersendung49 .besteht) = some .nichtGeregelt := by
  decide +kernel

/-- **Spannung (Ergänzung, OGH RS0001758 und RS0001684):** Unvollständig, weil der anwesende Gläubiger Fragen unterlassen hat: nach RS0001758 ausgeschlossen, nach RS0001684 zu ergänzen; weil das Gericht nicht gedrungen hat: umgekehrt; zusammen je `offen`. Irrtum des Verpflichteten: nach beiden zu ergänzen (RS0001676). Vollständig: nur mit bescheinigter Änderung (RS0001718). -/
theorem ergaenzung49_lesarten :
    ergaenzungNach49 .rs0001758 true .nein .fragenUnterlassen = .ausgeschlossen ∧
    ergaenzungNach49 .rs0001684 true .nein .fragenUnterlassen = .besteht ∧
    ergaenzungNach49 .rs0001758 true .nein .gerichtNichtGedrungen = .besteht ∧
    ergaenzungNach49 .rs0001684 true .nein .gerichtNichtGedrungen = .ausgeschlossen ∧
    ergaenzung49 true .nein .fragenUnterlassen = .offen ∧ ergaenzung49 true .nein .gerichtNichtGedrungen = .offen ∧
    ergaenzung49 true .nein .irrtumDesVerpflichteten = .besteht ∧
    ergaenzung49 false .ja .fragenUnterlassen = .besteht ∧ ergaenzung49 false .nein .irrtumDesVerpflichteten = .ausgeschlossen ∧
    ergaenzung49 false .offen .gerichtNichtGedrungen = .offen := by decide

end AustrianLawLean.EO.Vermoegensverzeichnis47
