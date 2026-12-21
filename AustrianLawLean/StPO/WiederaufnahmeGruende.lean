import AustrianLawLean.StPO.RechtsmittelBerechtigte
import AustrianLawLean.StPO.AntragEinstellung
import AustrianLawLean.StPO.AusschliessungBefangenheit
import AustrianLawLean.StPO.StaatsanwaltschaftErmittlungsverfahren
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft
import AustrianLawLean.StGB.Verjaehrungsablauf

/-!
# Wiederaufnahme des Verfahrens: Antragsgründe und Antragsberechtigte (§§ 352 bis 356 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 352 (`NOR40093401`), § 353 (`NOR40093403`), § 354 (`NOR40093404`), § 355 (`NOR40173774`), § 356 (`NOR40093408`).

Das Modul rechnet, **aus welchen Gründen und von wem die Wiederaufnahme eines rechtskräftig beendeten Strafverfahrens beantragt werden kann**: § 352 Abs 1 (Antrag der Staatsanwaltschaft nach einer Einstellung: nur bei nicht erloschener Strafbarkeit und bei einem der zwei Gründe der Z 1 und Z 2), Abs 2 (der Privatankläger nur nach einer Einstellung gemäß § 215 Abs 2), § 353 (der rechtskräftig Verurteilte: drei Gründe), § 354 (wer zugunsten des Angeklagten den Antrag stellen kann, und die Pflicht der Staatsanwaltschaft), § 355 (Wiederaufnahme nach rechtskräftigem Freispruch nur aus den Gründen des § 352 Abs 1) und § 356 (strengeres Strafgesetz: die Voraussetzungen des § 352 Abs 1 und eine von drei Strafdrohungsgrenzen). Dazu die Rechtsprechung zum Maßstab der Prüfung (keine vorgreifende Beweiswürdigung), zu den neuen Tatsachen und zur analogen Anwendung der Vorschriften auf Beschlüsse und andere Entscheidungen. Die Verjährung rechnet die Brücke `strafbarkeitNichtVerjaehrt` über `StGB.Verjaehrungsablauf.ende`, die Antragsberechtigung zugunsten des Angeklagten über `RechtsmittelBerechtigte.zumVorteilBerechtigt`, die Ausschließung des Richters über `AusschliessungBefangenheit.ausschlussAbs4`. Alle Wertungen, Lesarten und Tatsachen sind Eingaben.

Zitate:
* **§ 352 StPO:**
  * § 352 Abs 1 Satz 1: „Abgesehen von den Bestimmungen über die Fortführung des Ermittlungsverfahrens (§§ 193, 195 und 196), kann dem Antrag der Staatsanwaltschaft auf Wiederaufnahme eines Verfahrens gegen einen Beschuldigten, das durch gerichtlichen Beschluss oder einen nicht bloß vorläufigen Rücktritt der Staatsanwaltschaft von der Verfolgung nach den im 11. Hauptstück enthaltenen Bestimmungen eingestellt wurde, nur dann stattgegeben werden, wenn die Strafbarkeit der Tat noch nicht durch Verjährung erloschen ist, und“
  * § 352 Abs 1 Z 1: „die Einstellung durch Urkundenfälschung oder durch falsche Beweissaussage, Bestechung oder eine sonstige Straftat des Beschuldigten oder einer dritten Person herbeigeführt worden ist, oder“
  * § 352 Abs 1 Z 2: „der Beschuldigte später ein Geständnis der ihm angelasteten Tat ablegt oder sich andere neue Tatsachen oder Beweismittel ergeben, die geeignet scheinen, die Verurteilung des Beschuldigten nahe zu legen (§ 210 Abs. 1).“
  * § 352 Abs 2: „Dem Privatankläger steht der Antrag auf Wiederaufnahme ausschließlich im Fall einer Einstellung gemäß § 215 Abs. 2 zu.“
* **§ 353 StPO:**
  * § 353 Satz 1: „Der rechtskräftig Verurteilte kann die Wiederaufnahme des Strafverfahrens selbst nach vollzogener Strafe verlangen:“
  * § 353 Z 1: „wenn dargetan ist, daß seine Verurteilung durch Urkundenfälschung oder durch falsche Beweisaussage, Bestechung oder eine sonstige Straftat einer dritten Person veranlaßt worden ist;“
  * § 353 Z 2: „wenn er neue Tatsachen oder Beweismittel beibringt, die allein oder in Verbindung mit den früher erhobenen Beweisen geeignet erscheinen, seine Freisprechung oder die Verurteilung wegen einer unter ein milderes Strafgesetz fallenden Handlung zu begründen; oder“
  * § 353 Z 3: „wenn wegen derselben Tat zwei oder mehrere Personen durch verschiedene Erkenntnisse verurteilt worden sind und bei der Vergleichung dieser Erkenntnisse sowie der ihnen zugrunde liegenden Tatsachen die Nichtschuld einer oder mehrerer dieser Personen notwendig anzunehmen ist.“
* **§ 354 StPO:**
  * § 354 Satz 1: „Den Antrag auf Wiederaufnahme des Strafverfahrens zugunsten des Angeklagten können, und zwar auch nach dessen Tod, alle Personen stellen, die berechtigt wären, zu seinen Gunsten die Nichtigkeitsbeschwerde oder Berufung zu ergreifen.“
  * § 354 Satz 2: „Erlangt die Staatsanwaltschaft die Kenntnis eines Umstandes, der einen Antrag auf Wiederaufnahme des Strafverfahrens zugunsten des Angeklagten begründen kann (§ 353), so ist sie verpflichtet, hievon den Angeklagten oder sonst eine zur Stellung dieses Antrages berechtigte Person in Kenntnis zu setzen oder selbst den Antrag zu stellen.“
* **§ 355 StPO:**
  * § 355: „Die Staatsanwaltschaft oder der Privatankläger können die Wiederaufnahme des Strafverfahrens wegen einer Handlung, hinsichtlich der der Angeklagte rechtskräftig freigesprochen worden ist, nur aus den in § 352 Abs. 1 genannten Gründen beantragen.“
* **§ 356 StPO:**
  * § 356 Satz 1: „Die Staatsanwaltschaft kann die Wiederaufnahme des Verfahrens, um zu bewirken, daß eine Handlung, wegen der der Angeklagte verurteilt worden ist, nach einem strengeren Strafgesetz beurteilt werde, nur unter den im § 352 Abs. 1 erwähnten Voraussetzungen und überdies nur dann beantragen, wenn die wirklich verübte Tat“
  * § 356 Z 1: „mit mindestens zehnjähriger Freiheitsstrafe bedroht ist, während der Angeklagte nur wegen einer mit nicht mehr als zehnjähriger Freiheitsstrafe bedrohten Handlung verurteilt wurde, oder“
  * § 356 Z 2: „mit mehr als fünfjähriger Freiheitsstrafe bedroht ist, während der Angeklagte nur wegen eines Vergehens verurteilt wurde, oder“
  * § 356 Z 3: „sich als ein Verbrechen darstellt, während der Angeklagte nur wegen eines mit nicht mehr als einjähriger Freiheitsstrafe bedrohten Vergehens verurteilt wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 352: 69 Treffer, davon die ersten 10 gespeichert und gelesen (die übrigen 59 nicht gelesen); § 353: 29 Treffer (10 gelesen, 19 nicht gelesen); § 354: 5 Treffer (alle gelesen); § 355: 12 Treffer (10 gelesen, 2 nicht gelesen); § 356: 3 Treffer (alle gelesen). Nicht abgefragt: VwGH und VfGH.
* **OGH RS0100110** (`ECLI:AT:OGH0002:1972:RS0100110`, 10Os149/72; 13Os121/76; 12Os27/78; 13Os192/78; 15Os67/03; 12Os130/19p (12Os141/19f, 12Os142/19b, 12Ns83/19f); 2019-12-05; zu § 352): »Ein in Rechtskraft erwachsener Schuldspruch kann im zweiten Rechtsgang nicht mehr mit Nichtigkeitsbeschwerde bekämpft, sondern nur unter den Voraussetzungen der §§ 353 ff StPO durch eine allfällige Wiederaufnahme des Verfahrens beseitigt werden.« Gerechnet in `beseitigungRechtskraeftigerSchuldspruch`.
* **OGH RS0101213** (`ECLI:AT:OGH0002:1991:RS0101213`, 12Os71/91; 11Os82/96 (11Os83/96); 15Os7/05a; 11Os122/12v (11Os123/12s, 11Os124/12p); 2012-09-25; zu § 352): »Die Vorschriften des XX.Hauptstückes der Strafprozeßordnung über die Wiederaufnahme des Strafverfahrens sind nicht nur zugunsten, sondern auch zum Nachteil des Beschuldigten (Verurteilten) auch auf Rechtsgebieten (hier: Beschluß über bedingte Entlassung) sinngemäß (analog) anzuwenden, für die diese Bestimmungen im Gesetz nicht vorgesehen sind (so schon EvBl 1969/53).« Gerechnet in `analogeAnwendung`.
* **OGH RS0100236** (`ECLI:AT:OGH0002:1971:RS0100236`, 10Os194/71; 9Os6/79; 13Os86/80; 11Os55/81; 13Os166/83; 13Os70/87; 2017-05-24; zu § 352): »Kommt nachträglich hervor, dass der Angeklagte schon vor dem Tag gestorben ist, an dem der OGH - in Unkenntnis dieser Tatsache - seine Nichtigkeitsbeschwerde in nicht öffentlicher Sitzung zurückgewiesen hat, dann kann der OGH nach Analogie der §§ 352 ff StPO zugunsten des Verurteilten vorgehen (vgl SSt 20/40); er hat infolgedessen den Ausspruch über die Zurückweisung der Nichtigkeitsbeschwerde und die Ankündigung eines Gerichtstages zur Entscheidung über die Berufung aufzuheben und dem Erstgericht aufzutragen, im Sinne des § 224 StG zu entscheiden.« Gerechnet in `analogeAnwendung` (Analogie zugunsten des Verurteilten bei Tod vor der Entscheidung über die Nichtigkeitsbeschwerde).
* **OGH RS0101243** (`ECLI:AT:OGH0002:1994:RS0101243`, 12Os62/94; 11Os16/95; 1Ob101/04s; 28Os5/15t; 23Ds2/20a; 2021-08-02; zu § 353): »Bei Prüfung der Frage, ob einem neuen Beweismittel die Eignung zukommt, zu einer für den Wiederaufnahmswerber günstigeren Sachverhaltsbeurteilung zu gelangen, ist nicht anders vorzugehen als bei der Relevanzprüfung von Beweisanträgen in der Hauptverhandlung. Dies bedeutet, dass im Rahmen des Wiederaufnahmeverfahrens eine Beurteilung des Beweiswertes eines (angebotenen) neuen Beweismittels unzulässig ist; eine solche Würdigung ist vielmehr dem erkennenden Gericht nach den das österreichische Strafverfahrensrecht beherrschenden Grundsätzen der Mündlichkeit und Unmittelbarkeit vorbehalten. Dem über den Wiederaufnahmsantrag entscheidenden Gericht ist daher jede vorgreifende Beweiswürdigung verwehrt.« Gerechnet in `eignungBeurteilbar`.
* **OGH RS0099446** (`ECLI:AT:OGH0002:1955:RS0099446`, 5Os214/55 (5Os221/55); 6Os11/58 (6Os12/58); Bkd52/80; 12Os62/94; 1Ob101/04s; 25Os8/14k; 2022-09-27; zu § 353): »Das über einen Wiederaufnahmsantrag entscheidende Gericht darf Anträge des Wiederaufnahmswerbers nicht ablehnen, wenn die Ablehnung solcher Anträge durch das erkennende Gericht den Nichtigkeitsgrund des § 281 Z 4 StPO zu begründen geeignet wäre.« Gerechnet in `beweisantragAblehnbar`.
* **OGH RS0101262** (`ECLI:AT:OGH0002:1987:RS0101262`, 11Os41/87; 1987-06-09; zu § 354): »Eine Wiederaufnahme des Strafverfahrens nach dem Tod des Verurteilten führt keiner abschließenden materiellen Prüfung der Anklage, sondern lediglich zur Aufhebung des rechtskräftigen Schuldspruchs und zur Beendigung des Verfahrens.« Gerechnet in `abschliessendePruefungNachTod` (ebenso RS0074718: bezweckt eine Verfahrensfinalisierung unter Wahrung der Unschuldsvermutung, keine abschließende materielle Beurteilung).
* **OGH RS0096487** (`ECLI:AT:OGH0002:1982:RS0096487`, 11Os145/82 (11Os146/82); 15Os112/99 (15Os113/99); 1999-10-21; zu § 354): »Der Staatsanwalt besitzt ein uneingeschränktes Beschwerderecht zu Gunsten des Beschuldigten (Angeklagten) auch in Privatanklagesachen und Subsidiaranklagesachen.« Gerechnet in `antragZugunstenBerechtigt`.
* **OGH RS0101223** (`ECLI:AT:OGH0002:1950:RS0101223`, 1Os124/50 (1Os125/50); 11Os111/85; 1986-02-18; zu § 355): »Umstände, die erst nach der Urteilsfällung in erster Instanz bekannt wurden und im Rechtsmittelverfahren als Neuerungen unbeachtet bleiben mußten, sind neue Tatsachen und Beweismittel im Sinne des § 353 Z 2 StPO.« Gerechnet in `neuHervorgekommen`.
* **OGH RS0101222** (`ECLI:AT:OGH0002:1971:RS0101222`, 11Os201/71 (11Os202/71, 11Os203/71, 11Os204/71, 11Os205/71, 11Os206/71, 11Os207/71, 11Os208/71); 1971-10-11; zu § 355): »Auch bei seinerzeitiger schuldhafter Unkenntnis der Existenz einer Tatsache, kann diese als novum repertum benützt werden.« Gerechnet in `neuHervorgekommen` (als eine der zwei Lesarten).
* **OLG RI0000032** (`ECLI:AT:OLG0819:1995:RI0000032`, 6Bs483/95; 1995-11-14; zu § 355): »Beweise (Zeugenaussagen), die sich dem erkennenden Gericht nach dem Stand der Ermittlungen schon zur Zeit der Hauptverhandlung als wichtig dargeboten haben und unschwer (nach Ausforschung der betreffenden Zeugen) aufzunehmen gewesen wären, haben sich nach Rechtskraft des Urteiles nicht "neu ergeben" und sind daher keine "nova reperta", mag auch der Inhalt dieser Beweise (Aussagen) erst im Wiederaufnahmeverfahren Gestalt angenommen haben.« Gerechnet in `neuHervorgekommen` (als andere Lesart; Rechtssatz eines Oberlandesgerichts, nicht des Obersten Gerichtshofs).
* **OGH RS0091702** (`ECLI:AT:OGH0002:1991:RS0091702`, 12Os71/91; 11Os82/96 (11Os83/96); 14Os131/04; 11Os122/12v (11Os123/12s, 11Os124/12p); 2012-09-25; zu § 355): »Ein Beschluß über die bedingte Entlassung ist einem Strafurteil so ähnlich, daß eine analoge Anwendung der Voraussetzungen für eine Wiederaufnahme nach § 356 StPO durchaus zulässig erscheint, allerdings unter Ausklammerung der Einschränkungen (Z 1 bis 3), die für die Zulässigkeit eines strengeren Schuldspruches auf eine bestimmte (deutlich höhere) Strafdrohung abstellen.« Gerechnet in `analogeAnwendung` und `strengeresStrafgesetz` (Auszug; der Rechtssatz gehört zu § 355 und § 356).
* **OLG RW0000075** (`ECLI:AT:OLG0009:1996:RW0000075`, 19Bs44/96; 1996-02-28; zu § 355): »Die Bestimmungen über die Wiederaufnahme des Verfahrens zum Nachteil des Beschuldigten nach den §§ 355 und 357 StPO sind auf Beschlüsse analog anwendbar, wenn diese Beschlüsse in ihren Auswirkungen einem Strafurteil ähnlich sind, wie dies zum Beispiel bei Beschlüssen auf endgültige Strafnachsicht (§ 43 Abs 2 StGB) der Fall ist.« Gerechnet in `analogeAnwendung` (Rechtssatz des Oberlandesgerichts Wien).
* **OGH RS0097428** (`ECLI:AT:OGH0002:1992:RS0097428`, 14Os16/92; 1992-03-10; zu § 355): »Die Entscheidung über den vom Staatsanwalt gestellten Wiederaufnahmsantrag bewirkt keine Ausschließung des Richters von der Mitwirkung und Entscheidung in der Hauptverhandlung des wiederaufgenommenen Strafverfahrens.« Gerechnet in `richterVonWiederaufnahmeAusgeschlossen`.
* **OGH RS0092009** (`ECLI:AT:OGH0002:1956:RS0092009`, 5Os956/56; 5Os1102/55 (5Os1103/55); 1956-10-09; zu § 356): »Wird das Strafverfahren durch einen rechtskräftigen Freispruch oder durch Einstellung beendet, so beginnt die Verjährungsfrist von neuem zu laufen. Die Wiederaufnahme eines durch rechtskräftigen Freispruch oder durch Einstellung abgeschlossenen Strafverfahrens zum Nachteil eines Angeklagten ist daher nur dann möglich, wenn die Strafbarkeit der Tat noch nicht durch Verjährung erloschen ist, wobei als Beginn der nunmehr in Betracht zu ziehenden Verjährungsfrist der Zeitpunkt des Freispruches oder der Einstellung des Verfahrens in Betracht kommt.« Gerechnet in `antragNachFreispruch` (als Lesart; Rechtssatz von 1956, Auszug).

Gelesen und nicht übernommen:
* **§ 352:** RS0101270 (OGH; Verfahrensgrundsatz der materiellen Rechtskraft, keine Rechenregel zu den Gründen), RS0100442 (OGH; Zuständigkeit des Schwurgerichtshofs für ein Verfolgungshindernis, anderer Gegenstand), RS0075175 (OGH; nachträglicher Strafausspruch nach § 15 JGG, Fall des Jugendgerichtsgesetzes), RS0101132 (OGH; gerechnet in `StPO.WiederaufnahmeVerfahren.rechtmaessigkeitPruefbar`), RS0122333 (OGH; vorläufige Einstellung und Art 4 7. ZPMRK, Gegenstand des Doppelverfolgungsverbots, gerechnet in `EMRK.Doppelbestrafung`), RS0101040 (OGH; Sperrwirkung ab Verkündung, Verfolgungshindernis sui generis, keine Regel zu §§ 352 ff), RS0116584 (OGH; Art 4 7. ZPMRK im Verhältnis zu Verwaltungsstrafverfahren, anderer Gegenstand).
* **§ 353:** RS0112232 (OGH; absolute Wirkung der materiellen Rechtskraft des Schuldspruchs, keine Rechenregel), RS0119249 (OGH; Begriff des Strafsatzes bei Zusatzfragen, bestätigt nur, dass milderes Strafgesetz Gegenstand der Z 2 ist), RS0099391 (OGH; keine Rechtskraftwirkung für andere Angeklagte, Z 3 verlangt den Vergleich zweier Erkenntnisse), RS0056219 (OGH; Disziplinarverfahren, anderes Verfahren; die Rechtskraft steht für die Rechtsfolge als Eingabe), RS0129507 (OGH; Disziplinarstrafverfahren), RL0000208 (OLG Linz; Strafblock und Kosten bei bedingter Entlassung, anderer Gegenstand), RS0091834 (OGH; Wiederaufleben der §§ 57 und 58 StGB nach Beseitigung eines rechtskräftigen Erkenntnisses, gehört zur Verjährung und ist in `StGB.Verjaehrungsablauf` nicht modelliert), RS0117043 (OGH; Rechtssatz zum Untersuchungsrichter, also zur früheren Fassung des § 357 Abs 2; Altersvermerk: Wortlaut der damaligen Fassung nicht verglichen, nicht übernommen).
* **§ 354:** RS0098903 (OGH; Einspruch gegen das Abwesenheitsurteil nur durch den Angeklagten, anderer Rechtsbehelf), RS0099879 (OGH; Rechtssatz ohne Satzaussage: ‚Antragsberechtigung der Gattin‘).
* **§ 355:** RS0112938 (OGH; gerechnet in `StPO.WiederaufnahmeVerfahren.untersuchungshaftEingerechnet`), RS0092079 (OGH; Rechtssatz ohne Satzaussage: ‚Zur Gerichtsanhängigkeit im Wiederaufnahmsverfahren‘), RS0092534 (OGH; Beschluss über den endgültigen Strafnachlass kann nicht formlos aufgehoben werden, Einzelfall zu § 43 StGB), RS0101264 (OGH; Rechtssatz ohne Satzaussage: Möglichkeit einer Aufhebung oder Abänderung eines Beschlusses unter den Gesichtspunkten der Wiederaufnahme).
* **§ 356:** RS0101208 (OGH, 1956; Beginn der Verjährung nach Verurteilung nach einem zu milden Strafgesetz und nach Einstellung: erst der formelle Abschluss des Verfahrens; Altersvermerk: Wortlaut der damaligen Fassung nicht verglichen; die Verjährung rechnet heute `StGB.Verjaehrungsablauf` mit der Hemmung nach § 58 StGB, daher nicht übernommen).

## Spannungen

### § 355, Verjährung: Wortlaut ‚Gründe‘ gegen Rechtssatz von 1956 (RS0092009)
**Art:** Ergänzung

**Wortlaut:** § 355: „nur aus den in § 352 Abs. 1 genannten Gründen beantragen“ (NOR40173774)

**Rechtsprechung:** OGH RS0092009 (`ECLI:AT:OGH0002:1956:RS0092009`), 1956-10-09: »Die Wiederaufnahme eines durch rechtskräftigen Freispruch oder durch Einstellung abgeschlossenen Strafverfahrens zum Nachteil eines Angeklagten ist daher nur dann möglich, wenn die Strafbarkeit der Tat noch nicht durch Verjährung erloschen ist«

**Modell:** § 355 nennt „Gründe“ des § 352 Abs 1; die Verjährung steht dort als Voraussetzung neben den Gründen der Z 1 und Z 2. Der Rechtssatz stammt aus 1956 (frühere Fassung, nicht verglichen) und bezieht sich ausdrücklich auf den Freispruch. Das Modell führt die Lesart ‚die Verjährungsschranke gilt auch nach § 355‘ als Eingabe (`antragNachFreispruch`): Gilt sie und ist die Strafbarkeit erloschen, ist der Antrag ausgeschlossen; gilt sie nicht, sagt § 355 dazu nichts; offen bleibt offen.

### Wiederaufnahme zum Nachteil und Beschlüsse: Analogie ohne Z 1 bis 3 des § 356 (RS0091702)
**Art:** Ergänzung

**Wortlaut:** § 356 Z 1 bis 3 (NOR40093408)

**Rechtsprechung:** OGH RS0091702 (`ECLI:AT:OGH0002:1991:RS0091702`), 2012-09-25: »Ein Beschluß über die bedingte Entlassung ist einem Strafurteil so ähnlich, daß eine analoge Anwendung der Voraussetzungen für eine Wiederaufnahme nach § 356 StPO durchaus zulässig erscheint, allerdings unter Ausklammerung der Einschränkungen (Z 1 bis 3), die für die Zulässigkeit eines strengeren Schuldspruches auf eine bestimmte (deutlich höhere) Strafdrohung abstellen.«

**Modell:** Für den Beschluss über die bedingte Entlassung entfällt die Bedingung der Z 1 bis 3 (Analogie, Eingabe `Gegenstand356`); die Voraussetzungen des § 352 Abs 1 bleiben als notwendige Bedingung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Die geeignet scheinen‘ (§ 352 Abs 1 Z 2):** Der Relativsatz kann sich auf die anderen neuen Tatsachen und Beweismittel allein oder auf alle drei Alternativen einschließlich des Geständnisses beziehen (Wortlaut: „der Beschuldigte später ein Geständnis der ihm angelasteten Tat ablegt oder sich andere neue Tatsachen oder Beweismittel ergeben, die geeignet scheinen, die Verurteilung des Beschuldigten nahe zu legen“). Das Modell führt die Frage als Eingabe (`WiederaufnahmeGruende.z2Erfuellt`, Wertung ‚Eignung gilt auch für das Geständnis‘); ohne Entscheidung bleibt das Ergebnis offen, soweit es von der Eignung abhängt.
* **‚Mit mindestens zehnjähriger Freiheitsstrafe bedroht‘ (§ 356 Z 1 und Z 2):** Ob die Strafdrohung der wirklich verübten Tat nach ihrer Obergrenze (bis zu) oder nach ihrer Untergrenze (Mindeststrafe) verglichen wird, sagt der Text nicht. Das Modell trägt beide Maße der Strafdrohung und die Lesart als Eingabe (`WiederaufnahmeGruende.strengeresStrafgesetz`, Wertung ‚Obergrenze maßgebend‘); die Strafdrohung der verurteilten Handlung ist durch ‚nicht mehr als‘ nach der Obergrenze gemeint.
* **‚Dargetan‘ in § 353 Z 1:** Wie sicher der Nachweis sein muss, sagt der Text nicht; das Modell führt es als Wertung der Z 1 (Eingabe), die Aussage ‚veranlaßt worden‘ ist in ihr enthalten.
* **‚Geeignet erscheinen‘ in § 353 Z 2 und ‚notwendig anzunehmen‘ in Z 3:** Beides sind Wertungen des Gerichts (Eingaben), nicht Tatsachen.
* **Antragsberechtigte nach § 354 Satz 1 ‚alle Personen, die berechtigt wären‘:** Das Modell nimmt die Berechtigung der Nichtigkeitsbeschwerde zum Vorteil und der Berufung gegen die privatrechtlichen Ansprüche aus dem Modul der Rechtsmittelberechtigten und rechnet sie nicht neu; wer dort nicht berechtigt ist, den lässt der Satz offen (kein Umkehrschluss).

## Befunde

* **Wiederaufnahme zum Nachteil (`wiederaufnahme_352_beispiele`):** Nach einer Einstellung durch Beschluss oder nicht bloß vorläufigen Rücktritt ist der Antrag nur bei nicht erloschener Strafbarkeit und mit einem der zwei Gründe möglich; sind sie erfüllt, folgt daraus allein nichts (‚nur dann‘); bei einer anderen Einstellung sagt § 352 nichts; der Privatankläger kann nur nach einer Einstellung nach § 215 Abs 2 den Antrag stellen.
* **Verurteilter (`verurteilter_353_beispiele`):** Der rechtskräftig Verurteilte kann die Wiederaufnahme bei einem der drei Gründe verlangen; neue Tatsachen nach der Urteilsfällung in erster Instanz sind neu; die Eignung ist nicht nach dem Beweiswert zu beurteilen; die Rechtskraft des Schuldspruchs ist im zweiten Rechtsgang nur über §§ 353 ff zu beseitigen.
* **Zugunsten des Angeklagten (`berechtigte_354_beispiele`):** Antragsberechtigt zugunsten des Angeklagten sind, wer die Nichtigkeitsbeschwerde zu seinen Gunsten ergreifen kann, und seine Erben (über die Berufung gegen die privatrechtlichen Ansprüche); die Staatsanwaltschaft hat bei Kenntnis eines Umstands zu verständigen oder den Antrag zu stellen.
* **Freispruch und strengeres Gesetz (`freispruch_356_beispiele`):** Nach Freispruch nur aus den Gründen der Z 1 und Z 2; für das strengere Gesetz die Voraussetzungen des § 352 Abs 1 und eine von drei Grenzen (zehn Jahre, fünf Jahre, Verbrechen gegen Vergehen mit höchstens einem Jahr); beim Beschluss über die bedingte Entlassung entfallen die drei Grenzen.
* **Verjährung (`verjaehrung_352_beispiele`):** Die Brücke zu `StGB.Verjaehrungsablauf.ende`: vor dem Fristende nicht verjährt, danach verjährt, am Fristende offen.

**Annahmen:** Alle Wertungen, Lesarten und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Die Rechtssätze zu Gegenständen anderer Verfahren (Disziplinarverfahren, Finanzstrafverfahren) sind nicht übernommen. Die Strafdrohung nach § 356 trägt Mindest- und Höchstmaß in Monaten, die lebenslange Freiheitsstrafe hat kein Höchstmaß.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, zweiter Lauf nach neuen Beispielen): 102 Mutanten, 96 gültig, 86 getötet, 10 überlebt, 6 ungültig. Alle 10 Überlebenden vertauschen nur Operanden von `Wertung.und` oder `Wertung.oder` (in `z2Erfuellt` zweimal, `wiederaufnahmeAntragZumNachteil`, `wiederaufnahmeVerlangen` zweimal, `pflichtDerStaatsanwaltschaftNach354`, `antragNachFreispruch` zweimal, `strengeresStrafgesetz` zweimal; dabei auch Verschachtelungen); beide Verknüpfungen sind kommutativ und assoziativ (für alle Belegungen geprüft, kein Satz im Repository), die Mutanten sind gleichwertig. Im ersten Lauf überlebten drei weitere Mutanten: die Negation des Opferschutzdelikts in `strafbarkeitNichtVerjaehrt`, ‚und‘ statt ‚oder‘ für die Z 3 in `wiederaufnahmeVerlangen` und die Grenze der Untergrenze in `tatDrohungErreicht` (‚<‘ statt ‚≤‘); sie sind durch neue Beispiele in `verjaehrung_352_beispiele`, `verurteilter_353_beispiele` und `freispruch_356_beispiele` getötet. Sätze ohne brechenden Mutanten: `freispruch_ohne_grund_ausgeschlossen` (∀-Satz über `antragNachFreispruch`; die Definition ist durch `freispruch_356_beispiele` gebunden, ihre Überlebenden sind gleichwertig) und `bedingte_entlassung_ohne_grenzen` (∀-Satz über `strengeresStrafgesetz` für den Beschluss; die Definition ist durch `freispruch_356_beispiele` gebunden). Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `analogeAnwendung`.

## Nicht modelliert

Keine Stelle dieses Moduls ist ausgenommen; alle Sätze sind einer Funktion zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 352 bis 356 StPO, OGH RS0100110, RS0101213, RS0100236, RS0101243, RS0099446, RS0101262, RS0096487, RS0101223, RS0101222, RS0091702, RS0092009, RS0097428 | `wiederaufnahme_352_beispiele`, `verurteilter_353_beispiele`, `berechtigte_354_beispiele`, `freispruch_356_beispiele`, `verjaehrung_352_beispiele`

namespace AustrianLawLean.StPO.WiederaufnahmeGruende

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.AllgemeinerTeil (Verjaehrung)
open AustrianLawLean.StPO.AntragEinstellung (vonWertungVerbot)
open AustrianLawLean.StPO.AusschliessungBefangenheit (ausschlussAbs4)
open AustrianLawLean.StPO.Nichtigkeitsgruende (geltendmachungMoeglich sperrenVerbinden anlaesseVerbinden)
open AustrianLawLean.StPO.RechtsmittelBerechtigte (Rechtsmittelwerber zumVorteilBerechtigt berufungGegenPrivatrechtlicheAnsprueche)
open AustrianLawLean.StPO.StaatsanwaltschaftErmittlungsverfahren (nachLesart)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 352: Antrag der Staatsanwaltschaft nach einer Einstellung -/

/-- Wie das Verfahren eingestellt wurde (§ 352 Abs 1 Satz 1): durch gerichtlichen Beschluss, durch einen nicht bloß vorläufigen Rücktritt der Staatsanwaltschaft von der Verfolgung nach dem 11. Hauptstück,
    oder anders. -/
inductive Einstellungsart352 where
  | gerichtlicherBeschluss
  | nichtBlossVorlaeufigerRuecktritt
  | andere
  deriving DecidableEq, Repr

/-- Brücke zu `StGB.Verjaehrungsablauf.ende` für § 352 Abs 1 Satz 1 („wenn die Strafbarkeit der Tat noch nicht durch Verjährung erloschen ist“): Ob die Verfolgungsverjährung am Stichtag nicht abgelaufen ist.
    Vor dem Fristende nicht abgelaufen (`ja`), danach abgelaufen (`nein`); am Fristende selbst bleibt es `offen` (die Zählweise des letzten Tages legt der Text nicht fest); ohne Fristende (unverjährbar) nie
    abgelaufen (`ja`). Die Rechnung des Fristendes bleibt bei `StGB.Verjaehrungsablauf.ende`.
    * @key p352/abs1/satz1 -/
def strafbarkeitNichtVerjaehrt (frist : Verjaehrung) (tatende : Datum) (erfolg geburtOpfer : Option Datum) (opferschutzdelikt : Bool) (tage : Nat) (stichtag : Datum) : Wertung :=
  match AustrianLawLean.StGB.Verjaehrungsablauf.ende frist tatende erfolg geburtOpfer opferschutzdelikt tage with
  | none => .ja
  | some e => if Datum.lt stichtag e then .ja else if Datum.lt e stichtag then .nein else .offen

/-- § 352 Abs 1 Z 2: Der Beschuldigte legt später ein Geständnis ab oder es ergeben sich andere neue Tatsachen oder Beweismittel, die geeignet scheinen, die Verurteilung nahe zu legen (§ 210 Abs 1). Die
    Eignung bezieht sich sicher auf die anderen neuen Tatsachen und Beweismittel; ob auch das Geständnis geeignet scheinen muss, sagt der Wortlaut nicht (Eingabe ‚Eignung gilt auch für das Geständnis‘:
    `nein`: das Geständnis genügt, `ja`: es braucht zusätzlich die Eignung, `offen`: offen, soweit das Ergebnis davon abhängt).
    * @key p352/abs1/z2 -/
def z2Erfuellt (gestaendnisAbgelegt : Bool) (eignungGiltAuchFuerGestaendnis : Wertung) (andereNeueTatsachenOderBeweismittel : Bool) (eignungDerNeuerung : Wertung) : Wertung :=
  Wertung.oder
    (Wertung.und (Wertung.ofBool gestaendnisAbgelegt) (Wertung.oder (Wertung.nicht eignungGiltAuchFuerGestaendnis) eignungDerNeuerung))
    (Wertung.und (Wertung.ofBool andereNeueTatsachenOderBeweismittel) eignungDerNeuerung)

/-- § 352 Abs 1 Satz 1 und Z 1, Z 2: Dem Antrag der Staatsanwaltschaft auf Wiederaufnahme eines durch Beschluss oder nicht bloß vorläufigen Rücktritt eingestellten Verfahrens kann „nur dann“ stattgegeben
    werden, wenn die Strafbarkeit nicht durch Verjährung erloschen ist (Eingabe, siehe `strafbarkeitNichtVerjaehrt`) und die Einstellung durch eine Straftat herbeigeführt wurde (Z 1) oder die Neuerung nach Z 2
    vorliegt (`z2Erfuellt`). Notwendige Bedingungen: Fehlt eine, ist die Stattgabe `ausgeschlossen`; sind alle erfüllt, folgt daraus allein nichts (`nichtGeregelt`, nie `besteht`); `offen` bleibt `offen`.
    Bei einer anderen Einstellung als den beiden genannten sagt der Satz nichts (`nichtGeregelt`).
    * @key p352/abs1/satz1
    * @key p352/abs1/z1 -/
def wiederaufnahmeAntragZumNachteil (art : Einstellungsart352) (nichtVerjaehrt einstellungDurchStraftat z2 : Wertung) : Ausgang :=
  match art with
  | .andere => .nichtGeregelt
  | _ => vonWertungNotwendig (Wertung.und nichtVerjaehrt (Wertung.oder einstellungDurchStraftat z2))

/-- § 352 Abs 2: Dem Privatankläger steht der Antrag auf Wiederaufnahme „ausschließlich“ im Fall einer Einstellung gemäß § 215 Abs 2 zu (notwendige Bedingung): In jedem anderen Fall ist der Antrag
    `ausgeschlossen`; im Fall des § 215 Abs 2 folgt daraus allein nichts (`nichtGeregelt`, die weiteren Voraussetzungen des Abs 1 bleiben).
    * @key p352/abs2 -/
def antragDesPrivatanklaegers (einstellungNach215Abs2 : Bool) : Ausgang :=
  if einstellungNach215Abs2 then .nichtGeregelt else .ausgeschlossen

/-- Wie ein rechtskräftiger Schuldspruch beseitigt werden soll. -/
inductive Beseitigung where
  | nichtigkeitsbeschwerde
  | wiederaufnahme
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0100110) zu § 352: Ein in Rechtskraft erwachsener Schuldspruch kann im zweiten Rechtsgang nicht mehr mit Nichtigkeitsbeschwerde bekämpft, sondern nur unter den Voraussetzungen der
    §§ 353 ff durch Wiederaufnahme beseitigt werden: Die Nichtigkeitsbeschwerde ist `ausgeschlossen`; für die Wiederaufnahme sagt der Rechtssatz nichts weiter (`nichtGeregelt`, die Voraussetzungen rechnen
    die §§ 352 bis 356). Gilt nur für einen im ersten Rechtsgang rechtskräftig gewordenen Schuldspruch.
    * Rechtsprechung zu § 352. -/
def beseitigungRechtskraeftigerSchuldspruch (imErstenRechtsgangRechtskraeftig : Bool) (weg : Beseitigung) : Ausgang :=
  match imErstenRechtsgangRechtskraeftig, weg with
  | true, .nichtigkeitsbeschwerde => .ausgeschlossen
  | _, _ => .nichtGeregelt

/-! ## Analoge Anwendung der Wiederaufnahmevorschriften (Rechtsprechung) -/

/-- Entscheidungen, auf die die Rechtsprechung die Vorschriften des 20. Hauptstücks sinngemäß anwendet. -/
inductive Analogiefall where
  | todVorEntscheidungUeberDieBeschwerde
  | berufungAlsVerspaetetZurueckgewiesenAufUnrichtigerGrundlage
  | doppelteEntscheidungUeberDieStrafberufung
  | beschlussUeberDieBedingteEntlassung
  | beschlussUeberDenEndgueltigenStrafnachlass
  | sonstigeEntscheidung
  deriving DecidableEq, Repr

/-- Rechtsprechung zu §§ 352, 355 (Analogie): Der Oberste Gerichtshof wendet die Vorschriften des 20. Hauptstücks sinngemäß an, wenn er die Zurückweisung der Nichtigkeitsbeschwerde in Unkenntnis des Todes
    des Angeklagten erließ (RS0100236, zugunsten des Verurteilten), und auf den Beschluss über die bedingte Entlassung, auch zum Nachteil des Verurteilten (RS0101213, RS0091702); das Oberlandesgericht Wien
    wendet §§ 355 und 357 auf einen Beschluss an, der in seinen Auswirkungen einem Strafurteil ähnlich ist, wie der Beschluss auf endgültige Strafnachsicht (RW0000075). Diese Anwendung ist Analogie,
    nicht Wortlaut; sie `besteht` für die genannten Fälle (Befugnis), für jede andere Entscheidung sagt keiner der Rechtssätze etwas (`nichtGeregelt`). Die zwei übrigen Fälle (Unrichtigkeit der Grundlage der
    Zurückweisung der Berufung; doppelte Entscheidung über die Strafberufung, RS0101052 und RS0100471, § 358) rechnet `StPO.WiederaufnahmeVerfahren.analogeWirkungNach358`.
    * Rechtsprechung zu §§ 352 und 355. -/
def analogeAnwendung (f : Analogiefall) : Ausgang :=
  match f with
  | .todVorEntscheidungUeberDieBeschwerde | .beschlussUeberDieBedingteEntlassung | .beschlussUeberDenEndgueltigenStrafnachlass => .besteht
  | _ => .nichtGeregelt

/-! ## § 353: Antrag des Verurteilten -/

/-- Rechtsprechung (RS0101243) zu § 353 Z 2 und § 357: Die Eignung eines neuen Beweismittels ist nicht anders zu prüfen als die Relevanz von Beweisanträgen in der Hauptverhandlung; eine Beurteilung des
    Beweiswertes ist unzulässig, dem über den Antrag entscheidenden Gericht ist jede vorgreifende Beweiswürdigung verwehrt. Beurteilt das Gericht den Beweiswert, ist die Grundlage der Eignungsprüfung
    `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 353. -/
def eignungBeurteilbar (beurteiltDenBeweiswert : Bool) : Ausgang :=
  if beurteiltDenBeweiswert then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0099446) zu § 353: Das über einen Wiederaufnahmeantrag entscheidende Gericht darf Anträge des Wiederaufnahmewerbers nicht ablehnen, wenn die Ablehnung durch das erkennende Gericht den
    Nichtigkeitsgrund des § 281 Abs 1 Z 4 begründen würde: Dann ist die Ablehnung `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 353. -/
def beweisantragAblehnbar (ablehnungWuerdeNichtigkeitNachZ4Begruenden : Bool) : Ausgang :=
  if ablehnungWuerdeNichtigkeitNachZ4Begruenden then .ausgeschlossen else .nichtGeregelt

/-- § 353 Satz 1 und Z 1 bis 3: Der rechtskräftig Verurteilte kann die Wiederaufnahme selbst nach vollzogener Strafe verlangen, wenn dargetan ist, dass seine Verurteilung durch eine Straftat einer dritten Person
    veranlasst wurde (Z 1), wenn er neue Tatsachen oder Beweismittel beibringt, die allein oder mit den früheren Beweisen geeignet erscheinen, seine Freisprechung oder eine Verurteilung nach einem milderen
    Strafgesetz zu begründen (Z 2), oder wenn wegen derselben Tat zwei oder mehr Personen durch verschiedene Erkenntnisse verurteilt worden sind und bei der Vergleichung die Nichtschuld einer oder mehrerer
    notwendig anzunehmen ist (Z 3). Hinreichend: Ist die Voraussetzung erfüllt (`ja`), besteht die Befugnis; sonst sagt der Satz nichts (`nichtGeregelt`); `offen` bleibt `offen`.
    Die Wertungen ‚dargetan‘, ‚geeignet erscheinen‘ und ‚notwendig anzunehmen‘ sind Eingaben.
    * @key p353/t1/satz1
    * @key p353/z1
    * @key p353/z2
    * @key p353/z3 -/
def wiederaufnahmeVerlangen (rechtskraeftigVerurteilt : Bool) (z1Dargetan : Wertung) (neueTatsachenOderBeweismittelBeigebracht : Bool) (z2Eignung : Wertung)
    (zweiVerurteiltDurchVerschiedeneErkenntnisse : Bool) (z3NichtschuldNotwendig : Wertung) : Ausgang :=
  vonWertungHinreichend
    (Wertung.und (Wertung.ofBool rechtskraeftigVerurteilt)
      (Wertung.oder z1Dargetan
        (Wertung.oder (Wertung.und (Wertung.ofBool neueTatsachenOderBeweismittelBeigebracht) z2Eignung)
          (Wertung.und (Wertung.ofBool zweiVerurteiltDurchVerschiedeneErkenntnisse) z3NichtschuldNotwendig))))

/-- Rechtsprechung (RS0101223, RS0101222, RI0000032) zu §§ 353 Z 2 und 355: Wann eine Tatsache oder ein Beweismittel „neu“ ist. Hinreichend ist nach RS0101223, dass die Umstände erst nach der Urteilsfällung in
    erster Instanz bekannt wurden und im Rechtsmittelverfahren als Neuerungen unbeachtet bleiben mussten (`besteht`). Die Rechtsprechung geht auseinander, ob ein Umstand, der sich dem Gericht schon in der
    Hauptverhandlung als wichtig dargeboten hat und unschwer aufzunehmen gewesen wäre, nicht „neu“ ist: Nach dem Oberlandesgericht (RI0000032, 1995) ist er nicht neu (`ausgeschlossen`), nach dem Obersten
    Gerichtshof kann auch eine bei seinerzeitiger schuldhafter Unkenntnis verborgene Tatsache als neu benützt werden (RS0101222). Welche Lesart gilt, ist die Eingabe ‚strenge Lesart gilt‘ (`ja` ist die des
    Oberlandesgerichts, `nein` die des Obersten Gerichtshofs, `offen` bleibt `offen`); eine feststehende Sperre schlägt den hinreichenden Anlass.
    * Rechtsprechung zu §§ 353 und 355. -/
def neuHervorgekommen (erstNachUrteilErsterInstanzBekannt imRechtsmittelverfahrenUnbeachtet : Bool)
    (inDerHauptverhandlungAlsWichtigDargebotenUndUnschwerAufzunehmen : Bool) (strengeLesartGilt : Wertung) : Ausgang :=
  geltendmachungMoeglich
    (if inDerHauptverhandlungAlsWichtigDargebotenUndUnschwerAufzunehmen then vonWertungVerbot strengeLesartGilt else .nichtGeregelt)
    (hinreichend (erstNachUrteilErsterInstanzBekannt && imRechtsmittelverfahrenUnbeachtet))

/-! ## § 354: Antrag zugunsten des Angeklagten -/

/-- Rechtsprechung (RS0101262, RS0074718) zu § 354: Eine Wiederaufnahme nach dem Tod des Verurteilten führt zu keiner abschließenden materiellen Prüfung der Anklage, sondern nur zur Aufhebung des
    rechtskräftigen Schuldspruchs und zur Beendigung des Verfahrens: Ist der Verurteilte verstorben, ist die abschließende materielle Prüfung `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 354. -/
def abschliessendePruefungNachTod (verurteilterVerstorben : Bool) : Ausgang :=
  if verurteilterVerstorben then .ausgeschlossen else .nichtGeregelt

/-- § 354 Satz 1 (Brücke zu `RechtsmittelBerechtigte.zumVorteilBerechtigt` und `berufungGegenPrivatrechtlicheAnsprueche`, mit RS0096487): Den Antrag auf Wiederaufnahme zugunsten des Angeklagten können, auch nach
    dessen Tod, alle Personen stellen, die berechtigt wären, zu seinen Gunsten die Nichtigkeitsbeschwerde oder Berufung zu ergreifen. Wer zugunsten die Nichtigkeitsbeschwerde ergreifen kann
    (`zumVorteilBerechtigt`) oder gegen die privatrechtlichen Ansprüche Berufung einlegen kann (der Angeklagte, sein gesetzlicher Vertreter und seine Erben), ist berechtigt (`besteht`); die Staatsanwaltschaft
    hat nach RS0096487 ein uneingeschränktes Beschwerderecht zugunsten auch in Privatanklage- und Subsidiaranklagesachen (die Einschränkung für das kollegialgerichtliche Verfahren gilt dort nicht, weil es in diesen
    Sachen kein solches Verfahren gibt: Annahme). Wer so nicht berechtigt ist, den lässt der Satz offen (`nichtGeregelt`, kein ‚nur‘ im Text); `offen` bleibt `offen`.
    * @key p354/t1/satz1 -/
def antragZugunstenBerechtigt (b : Rechtsmittelwerber) (kollegialgerichtlichesVerfahren privatanklageOderSubsidiaranklage : Bool) (gegenDenWillenDesAngeklagten : Wertung) : Ausgang :=
  let nb := zumVorteilBerechtigt b (kollegialgerichtlichesVerfahren && !privatanklageOderSubsidiaranklage) gegenDenWillenDesAngeklagten
  if nb = .besteht || berufungGegenPrivatrechtlicheAnsprueche b = .besteht then .besteht
  else if nb = .offen then .offen
  else .nichtGeregelt

/-- § 354 Satz 2: Erlangt die Staatsanwaltschaft die Kenntnis eines Umstandes, der einen Antrag auf Wiederaufnahme zugunsten des Angeklagten begründen kann (§ 353), so ist sie verpflichtet, hievon den Angeklagten
    oder eine zur Antragstellung berechtigte Person in Kenntnis zu setzen oder selbst den Antrag zu stellen. Die Pflicht besteht (`besteht`), wenn sie die Kenntnis hat und der Umstand einen Antrag begründen kann
    (Wertung); sonst sagt der Satz nichts (`nichtGeregelt`); `offen` bleibt `offen`.
    * @key p354/t1/satz2 -/
def pflichtDerStaatsanwaltschaftNach354 (kenntnisErlangt : Bool) (umstandKannAntragBegruenden : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool kenntnisErlangt) umstandKannAntragBegruenden)

/-- § 354 Satz 2, Erfüllung: Die Pflicht ist erfüllt (`besteht`), wenn die Staatsanwaltschaft verständigt oder selbst den Antrag gestellt hat (jede der zwei Handlungen genügt); sonst ist sie verletzt
    (`ausgeschlossen`).
    * @key p354/t1/satz2 -/
def pflichtErfuellt (verstaendigt antragGestellt : Bool) : Ausgang :=
  if verstaendigt || antragGestellt then .besteht else .ausgeschlossen

/-! ## § 355: Antrag nach Freispruch -/

/-- § 355 (mit RS0092009, Lesart): Die Staatsanwaltschaft oder der Privatankläger können die Wiederaufnahme wegen einer Handlung, hinsichtlich der der Angeklagte rechtskräftig freigesprochen wurde, „nur
    aus den in § 352 Abs 1 genannten Gründen“ beantragen: Ohne einen Grund der Z 1 oder Z 2 ist der Antrag `ausgeschlossen`; mit einem folgt daraus allein nichts (`nichtGeregelt`). Für andere Antragsteller
    sagt der Satz nichts (`nichtGeregelt`). Eine feststehende Sperre schlägt offene Gründe: Ist die Strafbarkeit erloschen und gilt die Verjährungsschranke auch hier (Lesart von RS0092009, 1956, Eingabe), ist
    der Antrag `ausgeschlossen`.
    * @key p355/t1 -/
def antragNachFreispruch (antragsteller : Rechtsmittelwerber) (einstellungDurchStraftat z2 : Wertung) (strafbarkeitErloschen verjaehrungsschrankeGiltAuchHier : Wertung) : Ausgang :=
  match antragsteller with
  | .staatsanwaltschaft | .privatanklaeger =>
    sperrenVerbinden (vonWertungVerbot (Wertung.und strafbarkeitErloschen verjaehrungsschrankeGiltAuchHier)) (vonWertungNotwendig (Wertung.oder einstellungDurchStraftat z2))
  | _ => .nichtGeregelt

/-- Rechtsprechung (RS0097428) zu § 355: Die Entscheidung über den von der Staatsanwaltschaft gestellten Wiederaufnahmeantrag bewirkt keine Ausschließung des Richters von der Mitwirkung und Entscheidung in
    der Hauptverhandlung des wiederaufgenommenen Verfahrens. Dagegen schließt § 43 Abs 4 den Richter von der Entscheidung über den Antrag selbst aus, wenn er im Verfahren bereits als Richter tätig war
    (`AusschliessungBefangenheit.ausschlussAbs4`, RS0125149 für Rechtsmittelrichter). Die Funktion rechnet beides: Die Ausschließung von der Hauptverhandlung ist wegen der Entscheidung über den Antrag
    `ausgeschlossen`; von der Entscheidung über den Antrag besteht sie nach `ausschlussAbs4`.
    * Rechtsprechung zu § 355. -/
def richterVonWiederaufnahmeAusgeschlossen (entscheidungUeberAntrag : Bool) (warImVerfahrenAlsRichterTaetig : Bool) (hatUeberDenAntragDerStaatsanwaltschaftEntschieden : Bool) : Ausgang :=
  if entscheidungUeberAntrag then vonWertungAusloesend (ausschlussAbs4 warImVerfahrenAlsRichterTaetig)
  else if hatUeberDenAntragDerStaatsanwaltschaftEntschieden then .ausgeschlossen
  else .nichtGeregelt

/-! ## § 356: Wiederaufnahme wegen eines strengeren Strafgesetzes -/

/-- Die Strafdrohung einer Handlung in Monaten: Mindestmaß und Höchstmaß der Freiheitsstrafe; ohne Höchstmaß (`none`) ist die Strafdrohung lebenslang. -/
structure Strafdrohung where
  mindestMonate : Nat
  hoechstMonate : Option Nat
  deriving DecidableEq, Repr

/-- Der Gegenstand der Wiederaufnahme zum Nachteil (§ 356 und Analogie): ein Strafurteil oder der Beschluss über die bedingte Entlassung (RS0091702). -/
inductive Gegenstand356 where
  | strafurteil
  | beschlussBedingteEntlassung
  deriving DecidableEq, Repr

/-- Ob die Strafdrohung der wirklich verübten Tat die Grenze von `grenze` Monaten erreicht oder überschreitet: mit `gleichGenuegt` „mindestens“, sonst „mehr als“. Nach der Obergrenze (Lesart `ja`)
    entscheidet das Höchstmaß (lebenslang überschreitet jede Grenze), nach der Untergrenze (Lesart `nein`) das Mindestmaß; bei offener Lesart ist das Ergebnis offen, soweit die Lesarten verschieden
    ausgehen. -/
def tatDrohungErreicht (d : Strafdrohung) (grenze : Nat) (gleichGenuegt : Bool) (obergrenzeMassgebend : Wertung) : Wertung :=
  let obere := match d.hoechstMonate with
    | none => true
    | some h => if gleichGenuegt then decide (grenze ≤ h) else decide (grenze < h)
  let untere := if gleichGenuegt then decide (grenze ≤ d.mindestMonate) else decide (grenze < d.mindestMonate)
  match obergrenzeMassgebend with
  | .ja => Wertung.ofBool obere
  | .nein => Wertung.ofBool untere
  | .offen => if obere == untere then Wertung.ofBool obere else .offen

/-- Ob die Strafdrohung der verurteilten Handlung „nicht mehr als“ `grenze` Monate beträgt (nach dem Höchstmaß; lebenslang überschreitet jede Grenze). -/
def verurteiltDrohungHoechstens (d : Strafdrohung) (grenze : Nat) : Bool :=
  match d.hoechstMonate with
  | none => false
  | some h => decide (h ≤ grenze)

/-- § 356 Satz 1 und Z 1 bis 3: Die Staatsanwaltschaft kann die Wiederaufnahme, um die Beurteilung einer verurteilten Handlung nach einem strengeren Strafgesetz zu bewirken, „nur unter den im § 352 Abs 1
    erwähnten Voraussetzungen“ und „überdies nur dann“ beantragen, wenn die wirklich verübte Tat mit mindestens zehnjähriger Freiheitsstrafe bedroht ist, während der Angeklagte nur wegen einer mit nicht mehr als
    zehnjähriger Freiheitsstrafe bedrohten Handlung verurteilt wurde (Z 1), oder mit mehr als fünfjähriger Freiheitsstrafe bedroht ist, während er nur wegen eines Vergehens verurteilt wurde (Z 2), oder sich als
    Verbrechen darstellt, während er nur wegen eines mit nicht mehr als einjähriger Freiheitsstrafe bedrohten Vergehens verurteilt wurde (Z 3). Beide Bedingungen sind notwendig (nie `besteht`): Fehlt eine, ist der
    Antrag `ausgeschlossen`; sind beide erfüllt, folgt daraus allein nichts (`nichtGeregelt`). Das Ergebnis des § 352 Abs 1 (Eingabe, `wiederaufnahmeAntragZumNachteil`) und die Z 1 bis 3 werden mit
    `sperrenVerbinden` verbunden. Beim Beschluss über die bedingte Entlassung entfallen die Z 1 bis 3 (RS0091702, Analogie), die Voraussetzungen des § 352 Abs 1 bleiben.
    * @key p356/t1/satz1
    * @key p356/z1
    * @key p356/z2
    * @key p356/z3 -/
def strengeresStrafgesetz (gegenstand : Gegenstand356) (voraussetzungenNach352Abs1 : Ausgang) (tat : Strafdrohung) (tatIstVerbrechen : Bool) (verurteilt : Strafdrohung)
    (verurteiltNurWegenVergehen : Bool) (obergrenzeMassgebend : Wertung) : Ausgang :=
  let z1 := Wertung.und (tatDrohungErreicht tat 120 true obergrenzeMassgebend) (Wertung.ofBool (verurteiltDrohungHoechstens verurteilt 120))
  let z2 := Wertung.und (tatDrohungErreicht tat 60 false obergrenzeMassgebend) (Wertung.ofBool verurteiltNurWegenVergehen)
  let z3 := Wertung.ofBool (tatIstVerbrechen && verurteiltNurWegenVergehen && verurteiltDrohungHoechstens verurteilt 12)
  match gegenstand with
  | .strafurteil => sperrenVerbinden voraussetzungenNach352Abs1 (vonWertungNotwendig (Wertung.oder z1 (Wertung.oder z2 z3)))
  | .beschlussBedingteEntlassung => sperrenVerbinden voraussetzungenNach352Abs1 .nichtGeregelt

/-! ## Sätze -/

/-- Die Voraussetzungen des § 352 Abs 1 sind nur notwendig: Bei einer Einstellung durch Beschluss oder nicht bloß vorläufigen Rücktritt ist die Stattgabe nie `besteht`, und fehlt die nicht erloschene
    Strafbarkeit, ist sie für jede Eingabe der Gründe `ausgeschlossen`. -/
theorem wiederaufnahme_352_nur_notwendig (art : Einstellungsart352) (z1 z2 : Wertung) (h : art ≠ .andere) :
    wiederaufnahmeAntragZumNachteil art .nein z1 z2 = .ausgeschlossen ∧
    ∀ n : Wertung, wiederaufnahmeAntragZumNachteil art n z1 z2 ≠ .besteht := by
  cases art <;> cases z1 <;> cases z2 <;> first | exact absurd rfl h | (constructor <;> first | decide | (intro n; cases n <;> decide))

/-- Brücke zu `RechtsmittelBerechtigte.zumVorteilBerechtigt`: Wer nach § 282 Abs 1 zugunsten die Nichtigkeitsbeschwerde ergreifen kann, ist für jede Eingabe auch zum Antrag nach § 354 Satz 1 berechtigt
    (Allsatz über alle Rechtsmittelwerber, beide Verfahrensarten und alle Wertungen des Willens). -/
theorem antrag_zugunsten_wie_282_bruecke (b : Rechtsmittelwerber) (k p : Bool) (w : Wertung) (h : zumVorteilBerechtigt b (k && !p) w = .besteht) :
    antragZugunstenBerechtigt b k p w = .besteht := by
  simp [antragZugunstenBerechtigt, h]

/-- Der Rahmen der Wiederaufnahme zum Nachteil nach Freispruch ist wie der des § 352 Abs 1 Z 1 und 2 notwendig begrenzt: Ohne Grund der Z 1 und Z 2 ist der Antrag der Staatsanwaltschaft oder des Privatanklägers
    für jede Eingabe der Verjährungsfragen `ausgeschlossen`. -/
theorem freispruch_ohne_grund_ausgeschlossen (b : Rechtsmittelwerber) (e l : Wertung) (h : b = .staatsanwaltschaft ∨ b = .privatanklaeger) :
    antragNachFreispruch b .nein .nein e l = .ausgeschlossen := by
  rcases h with rfl | rfl <;> cases e <;> cases l <;> decide

/-- Beim Beschluss über die bedingte Entlassung entfallen die Grenzen der Z 1 bis 3: Das Ergebnis hängt nur vom Ergebnis des § 352 Abs 1 ab (und besteht nie), wie auch die Strafdrohungen lauten. -/
theorem bedingte_entlassung_ohne_grenzen (v : Ausgang) (t u : Strafdrohung) (b b' : Bool) (w : Wertung) :
    strengeresStrafgesetz .beschlussBedingteEntlassung v t b u b' w = sperrenVerbinden v .nichtGeregelt := by
  rfl

/-- Das Verhältnis zu `StGB.Verjaehrungsablauf.ende`: Ohne Fristende (unverjährbar) ist die Strafbarkeit nie verjährt; mit Fristende entscheidet der Vergleich des Stichtags (Beispiele in
    `verjaehrung_352_beispiele`). -/
theorem unverjaehrbar_bleibt_strafbar (tatende : Datum) (erfolg geburtOpfer : Option Datum) (o : Bool) (tage : Nat) (stichtag : Datum) :
    strafbarkeitNichtVerjaehrt .unverjaehrbar tatende erfolg geburtOpfer o tage stichtag = .ja := by
  rfl

/-- Beispiele zu § 352: Stattgabe nur bei nicht erloschener Strafbarkeit und einem der Gründe; sind sie erfüllt, folgt allein nichts; offen bleibt offen; bei einer anderen Einstellung nichts; die Eignung
    des Geständnisses nach der Lesart; der Privatankläger nur nach § 215 Abs 2; der rechtskräftige Schuldspruch ist im zweiten Rechtsgang nur über die Wiederaufnahme zu beseitigen. -/
theorem wiederaufnahme_352_beispiele :
    wiederaufnahmeAntragZumNachteil .gerichtlicherBeschluss .ja .ja .nein = .nichtGeregelt ∧
    wiederaufnahmeAntragZumNachteil .nichtBlossVorlaeufigerRuecktritt .ja .nein .ja = .nichtGeregelt ∧
    wiederaufnahmeAntragZumNachteil .gerichtlicherBeschluss .nein .ja .ja = .ausgeschlossen ∧
    wiederaufnahmeAntragZumNachteil .gerichtlicherBeschluss .ja .nein .nein = .ausgeschlossen ∧
    wiederaufnahmeAntragZumNachteil .gerichtlicherBeschluss .offen .ja .nein = .offen ∧
    wiederaufnahmeAntragZumNachteil .gerichtlicherBeschluss .ja .nein .offen = .offen ∧
    wiederaufnahmeAntragZumNachteil .andere .nein .nein .nein = .nichtGeregelt ∧
    z2Erfuellt true .nein false .nein = .ja ∧ z2Erfuellt true .ja false .nein = .nein ∧ z2Erfuellt true .offen false .nein = .offen ∧
    z2Erfuellt true .ja false .ja = .ja ∧ z2Erfuellt false .nein true .ja = .ja ∧ z2Erfuellt false .nein true .nein = .nein ∧
    antragDesPrivatanklaegers true = .nichtGeregelt ∧ antragDesPrivatanklaegers false = .ausgeschlossen ∧
    beseitigungRechtskraeftigerSchuldspruch true .nichtigkeitsbeschwerde = .ausgeschlossen ∧
    beseitigungRechtskraeftigerSchuldspruch true .wiederaufnahme = .nichtGeregelt ∧
    beseitigungRechtskraeftigerSchuldspruch false .nichtigkeitsbeschwerde = .nichtGeregelt ∧
    analogeAnwendung .todVorEntscheidungUeberDieBeschwerde = .besteht ∧ analogeAnwendung .beschlussUeberDieBedingteEntlassung = .besteht ∧
    analogeAnwendung .beschlussUeberDenEndgueltigenStrafnachlass = .besteht ∧ analogeAnwendung .sonstigeEntscheidung = .nichtGeregelt ∧
    analogeAnwendung .doppelteEntscheidungUeberDieStrafberufung = .nichtGeregelt := by
  decide

/-- Beispiele zu § 353: Die Befugnis des rechtskräftig Verurteilten bei einem der drei Gründe (jeder für sich), sonst nichts; ohne Rechtskraft nichts; offen bleibt offen; die neuen Tatsachen nach der
    Urteilsfällung in erster Instanz; die zwei Lesarten zu Umständen, die schon in der Hauptverhandlung unschwer aufzunehmen waren; der Maßstab der Eignungsprüfung. -/
theorem verurteilter_353_beispiele :
    wiederaufnahmeVerlangen true .ja false .nein false .nein = .besteht ∧ wiederaufnahmeVerlangen true .nein true .ja false .nein = .besteht ∧
    wiederaufnahmeVerlangen true .nein false .nein true .ja = .besteht ∧ wiederaufnahmeVerlangen true .nein true .nein false .nein = .nichtGeregelt ∧
    wiederaufnahmeVerlangen false .ja false .nein false .nein = .nichtGeregelt ∧ wiederaufnahmeVerlangen true .offen false .nein false .nein = .offen ∧
    wiederaufnahmeVerlangen true .nein true .offen false .nein = .offen ∧ wiederaufnahmeVerlangen true .nein false .nein true .nein = .nichtGeregelt ∧
    neuHervorgekommen true true false .nein = .besteht ∧ neuHervorgekommen true false false .nein = .nichtGeregelt ∧ neuHervorgekommen false true false .nein = .nichtGeregelt ∧
    neuHervorgekommen true true true .ja = .ausgeschlossen ∧ neuHervorgekommen true true true .nein = .besteht ∧ neuHervorgekommen true true true .offen = .offen ∧
    neuHervorgekommen false false true .ja = .ausgeschlossen ∧ neuHervorgekommen false false true .nein = .nichtGeregelt ∧
    eignungBeurteilbar true = .ausgeschlossen ∧ eignungBeurteilbar false = .nichtGeregelt ∧
    beweisantragAblehnbar true = .ausgeschlossen ∧ beweisantragAblehnbar false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 354: Berechtigt zugunsten des Angeklagten sind der Angeklagte, sein gesetzlicher Vertreter, die Staatsanwaltschaft (nicht gegen den Willen im kollegialgerichtlichen Verfahren, aber in
    Privatanklagesachen uneingeschränkt) und die Erben des Angeklagten; der Privatankläger und der Privatbeteiligte nicht (der Satz sagt nichts); die Pflicht der Staatsanwaltschaft und ihre Erfüllung; nach dem Tod
    keine abschließende materielle Prüfung. -/
theorem berechtigte_354_beispiele :
    antragZugunstenBerechtigt .angeklagter false false .nein = .besteht ∧ antragZugunstenBerechtigt .gesetzlicherVertreterDesAngeklagten false false .nein = .besteht ∧
    antragZugunstenBerechtigt .erbenDesAngeklagten false false .nein = .besteht ∧ antragZugunstenBerechtigt .staatsanwaltschaft false false .nein = .besteht ∧
    antragZugunstenBerechtigt .staatsanwaltschaft true false .ja = .nichtGeregelt ∧ antragZugunstenBerechtigt .staatsanwaltschaft true true .ja = .besteht ∧
    antragZugunstenBerechtigt .staatsanwaltschaft true false .offen = .offen ∧
    antragZugunstenBerechtigt .privatanklaeger false false .nein = .nichtGeregelt ∧ antragZugunstenBerechtigt .privatbeteiligter false false .nein = .nichtGeregelt ∧
    pflichtDerStaatsanwaltschaftNach354 true .ja = .besteht ∧ pflichtDerStaatsanwaltschaftNach354 false .ja = .nichtGeregelt ∧ pflichtDerStaatsanwaltschaftNach354 true .nein = .nichtGeregelt ∧
    pflichtDerStaatsanwaltschaftNach354 true .offen = .offen ∧
    pflichtErfuellt true false = .besteht ∧ pflichtErfuellt false true = .besteht ∧ pflichtErfuellt false false = .ausgeschlossen ∧
    abschliessendePruefungNachTod true = .ausgeschlossen ∧ abschliessendePruefungNachTod false = .nichtGeregelt := by
  decide

/-- Beispiele zu §§ 355 und 356: Nach Freispruch nur aus den Gründen der Z 1 oder Z 2; die Verjährungsschranke nach der Lesart (erloschen und gilt: ausgeschlossen; gilt nicht: nur der Grund entscheidet;
    offen: offen); andere Antragsteller; die Ausschließung des Richters; das strengere Gesetz: Z 1 (zehn Jahre, Höchstmaß 120 Monate gegen Höchstmaß höchstens 120), Z 2 (mehr als fünf Jahre, nur Vergehen),
    Z 3 (Verbrechen gegen Vergehen mit höchstens einem Jahr), Grenzfälle auf beiden Seiten (120 gegen 121 Monate, 60 gegen 61, 12 gegen 13), lebenslang, Lesart der Obergrenze, und beim Beschluss über die
    bedingte Entlassung ohne die drei Grenzen. -/
theorem freispruch_356_beispiele :
    antragNachFreispruch .staatsanwaltschaft .ja .nein .nein .nein = .nichtGeregelt ∧ antragNachFreispruch .privatanklaeger .nein .ja .nein .nein = .nichtGeregelt ∧
    antragNachFreispruch .staatsanwaltschaft .nein .nein .nein .nein = .ausgeschlossen ∧
    antragNachFreispruch .staatsanwaltschaft .ja .nein .ja .ja = .ausgeschlossen ∧ antragNachFreispruch .staatsanwaltschaft .ja .nein .ja .nein = .nichtGeregelt ∧
    antragNachFreispruch .staatsanwaltschaft .ja .nein .ja .offen = .offen ∧ antragNachFreispruch .angeklagter .nein .nein .nein .nein = .nichtGeregelt ∧
    richterVonWiederaufnahmeAusgeschlossen true true false = .besteht ∧ richterVonWiederaufnahmeAusgeschlossen true false false = .ausgeschlossen ∧
    richterVonWiederaufnahmeAusgeschlossen false false true = .ausgeschlossen ∧ richterVonWiederaufnahmeAusgeschlossen false false false = .nichtGeregelt ∧
    strengeresStrafgesetz .strafurteil .nichtGeregelt ⟨0, some 120⟩ false ⟨0, some 120⟩ false .ja = .nichtGeregelt ∧
    strengeresStrafgesetz .strafurteil .nichtGeregelt ⟨0, some 119⟩ false ⟨0, some 120⟩ false .ja = .ausgeschlossen ∧
    strengeresStrafgesetz .strafurteil .nichtGeregelt ⟨0, some 120⟩ false ⟨0, some 121⟩ false .ja = .ausgeschlossen ∧
    strengeresStrafgesetz .strafurteil .nichtGeregelt ⟨0, some 61⟩ false ⟨0, some 121⟩ true .ja = .nichtGeregelt ∧
    strengeresStrafgesetz .strafurteil .nichtGeregelt ⟨0, some 60⟩ false ⟨0, some 121⟩ true .ja = .ausgeschlossen ∧
    strengeresStrafgesetz .strafurteil .nichtGeregelt ⟨0, some 36⟩ true ⟨0, some 12⟩ true .ja = .nichtGeregelt ∧
    strengeresStrafgesetz .strafurteil .nichtGeregelt ⟨0, some 36⟩ true ⟨0, some 13⟩ true .ja = .ausgeschlossen ∧
    strengeresStrafgesetz .strafurteil .nichtGeregelt ⟨0, some 36⟩ false ⟨0, some 12⟩ true .ja = .ausgeschlossen ∧
    strengeresStrafgesetz .strafurteil .nichtGeregelt ⟨0, none⟩ false ⟨0, some 120⟩ false .ja = .nichtGeregelt ∧
    strengeresStrafgesetz .strafurteil .nichtGeregelt ⟨0, none⟩ false ⟨0, none⟩ false .ja = .ausgeschlossen ∧
    strengeresStrafgesetz .strafurteil .nichtGeregelt ⟨120, some 200⟩ false ⟨0, some 120⟩ false .nein = .nichtGeregelt ∧
    strengeresStrafgesetz .strafurteil .nichtGeregelt ⟨36, some 200⟩ false ⟨0, some 120⟩ false .nein = .ausgeschlossen ∧
    strengeresStrafgesetz .strafurteil .nichtGeregelt ⟨60, some 200⟩ false ⟨0, some 121⟩ true .nein = .ausgeschlossen ∧
    strengeresStrafgesetz .strafurteil .nichtGeregelt ⟨61, some 200⟩ false ⟨0, some 121⟩ true .nein = .nichtGeregelt ∧
    strengeresStrafgesetz .strafurteil .nichtGeregelt ⟨36, some 200⟩ false ⟨0, some 120⟩ false .offen = .offen ∧
    strengeresStrafgesetz .strafurteil .ausgeschlossen ⟨0, some 120⟩ false ⟨0, some 120⟩ false .ja = .ausgeschlossen ∧
    strengeresStrafgesetz .strafurteil .offen ⟨0, some 120⟩ false ⟨0, some 120⟩ false .ja = .offen ∧
    strengeresStrafgesetz .beschlussBedingteEntlassung .nichtGeregelt ⟨0, some 1⟩ false ⟨0, some 1⟩ false .nein = .nichtGeregelt ∧
    strengeresStrafgesetz .beschlussBedingteEntlassung .ausgeschlossen ⟨0, some 1⟩ false ⟨0, some 1⟩ false .nein = .ausgeschlossen := by
  decide

/-- Beispiele zur Verjährung (Brücke zu `StGB.Verjaehrungsablauf.ende`; fünf Jahre Frist ab Tatende am 1. Jänner 2020: Ende am 1. Jänner 2025, ohne Hemmung): Am Tag davor nicht verjährt, am Tag danach
    verjährt, am Fristende selbst offen; unverjährbar nie; bei einem Opferschutzdelikt beginnt die Frist für ein 2010 geborenes Opfer erst am 28. Geburtstag (1. Jänner 2038): 2030 nicht verjährt, ohne Opferschutzdelikt verjährt. -/
theorem verjaehrung_352_beispiele :
    strafbarkeitNichtVerjaehrt (.jahre 5) ⟨2020, 1, 1⟩ none none false 0 ⟨2024, 12, 31⟩ = .ja ∧
    strafbarkeitNichtVerjaehrt (.jahre 5) ⟨2020, 1, 1⟩ none none false 0 ⟨2025, 1, 2⟩ = .nein ∧
    strafbarkeitNichtVerjaehrt (.jahre 5) ⟨2020, 1, 1⟩ none none false 0 ⟨2025, 1, 1⟩ = .offen ∧
    strafbarkeitNichtVerjaehrt (.jahre 5) ⟨2020, 1, 1⟩ none none false 31 ⟨2025, 1, 2⟩ = .ja ∧
    strafbarkeitNichtVerjaehrt (.jahre 5) ⟨2020, 1, 1⟩ none (some ⟨2010, 1, 1⟩) true 0 ⟨2030, 1, 1⟩ = .ja ∧
    strafbarkeitNichtVerjaehrt (.jahre 5) ⟨2020, 1, 1⟩ none (some ⟨2010, 1, 1⟩) false 0 ⟨2030, 1, 1⟩ = .nein ∧
    strafbarkeitNichtVerjaehrt .unverjaehrbar ⟨2020, 1, 1⟩ none none false 0 ⟨2099, 1, 1⟩ = .ja := by
  decide +kernel

end AustrianLawLean.StPO.WiederaufnahmeGruende
