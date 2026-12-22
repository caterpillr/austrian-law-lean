import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.ZPO.FristenFestsetzung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Exekutionspaket19
import AustrianLawLean.EO.Saeumnis55a
import AustrianLawLean.EO.Rekurs65
import AustrianLawLean.EO.Kosten74

/-!
# Verwalter in Exekutionssachen (§§ 79, 80, 80a, 80b, 80c, 80d EO)

Das Modul erfasst den Verwalter in Exekutionssachen: seine Bestellung nur, wo das Gesetz sie vorsieht, und erst nach dem Erlag des Kostenvorschusses, die Frist für diesen Vorschuss und den Umfang des erweiterten Exekutionspakets ohne Vorschuss, die Unanfechtbarkeit der Bestellung und die Anwendung auf den Zwangsverwalter (§ 79); die Anforderungen an die Person, die Bestellungsurkunde und den Vertreter einer juristischen Person (§ 80); die Auswahl im Einzelfall, die Auswahl außerhalb der Verwalterliste und dieselbe Person in verbundenen Verfahren (§ 80a); Unabhängigkeit, Anzeige und Bekanntgabe (§ 80b); Enthebung, Einvernehmung und Neubestellung (§ 80c); Informationsaustausch und Akteneinsicht in verbundenen Verfahren (§ 80d). Den Verwalter des erweiterten Pakets rechnet `Exekutionspaket19.verwalter20`, Fristen ab Zustellung `Saeumnis55a.fristEnde56`, den Rekurs `Rekurs65.rekurs65`. Die gemeinsamen Typen `Verwalter79`, `Rechtsform80` und `Art79` verwendet auch das Modul zu §§ 81 bis 82c.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 79 (`NOR40233609`), § 80 (`NOR40233610`), § 80a (`NOR40233611`), § 80b (`NOR40233612`), § 80c (`NOR40233613`), § 80d (`NOR40233614`).

Zitate:
* **§ 79 EO:**
  * § 79 Abs 1 Satz 1: „Ein Verwalter ist nur zu bestellen, wenn dies in diesem Gesetz vorgesehen ist.“
  * § 79 Abs 1 Satz 2: „Er ist erst zu bestellen, sobald ein Kostenvorschuss zur Deckung der Mindestentlohnung des Verwalters erlegt worden ist.“
  * § 79 Abs 2: „Dem betreibenden Gläubiger ist der Erlag eines Kostenvorschusses binnen einer mindestens vierwöchigen Frist zur Deckung der Mindestentlohnung des Verwalters aufzutragen.“
  * § 79 Abs 3: „Der Beschluss, mit dem ein Verwalter bestellt wird, ist nicht anfechtbar.“
  * § 79 Abs 4: „Soweit in diesem Gesetz nichts anderes angeordnet ist, sind die Bestimmungen der §§ 79 bis 84 auf den Zwangsverwalter anzuwenden.“
* **§ 80 EO:**
  * § 80 Abs 1: „Zum Verwalter ist eine unbescholtene, verlässliche und geschäftskundige Person zu bestellen, die über die notwendigen Kenntnisse verfügt und eine zügige Durchführung der Verwaltung gewährleistet.“
  * § 80 Abs 2: „Dem Verwalter ist auf dessen Antrag eine Bestellungsurkunde auszufertigen.“
  * § 80 Abs 3 Satz 1: „Zum Verwalter kann auch eine juristische Person oder eingetragene Personengesellschaft bestellt werden.“
  * § 80 Abs 3 Satz 2: „Sie hat dem Gericht bekanntzugeben, wer sie bei Ausübung der Verwaltung vertritt.“
* **§ 80a EO:**
  * § 80a Abs 1 Satz 1: „Das Exekutionsgericht hat eine für den jeweiligen Einzelfall geeignete Person auszuwählen.“
  * § 80a Abs 1 Satz 2: „Dabei hat das Gericht insbesondere das Vorhandensein einer hinreichenden Kanzleiorganisation und einer zeitgemäßen technischen Ausstattung sowie die Belastung mit anhängigen Exekutionsverfahren zu berücksichtigen.“
  * § 80a Abs 2 Satz 1: „Bei der Auswahl hat das Gericht weiters zu berücksichtigen:“
  * § 80a Abs 2 Z 1: „allfällige besondere Kenntnisse,“
  * § 80a Abs 2 Z 2: „die bisherige Tätigkeit der in Aussicht genommenen Person als Verwalter und“
  * § 80a Abs 2 Z 3: „deren Berufserfahrung.“
  * § 80a Abs 3: „Erfüllt keine der in die Verwalterliste in Exekutionssachen aufgenommenen Personen diese Anforderungen oder ist keine bereit, die Verwaltung zu übernehmen, oder ist eine besser geeignete, zur Übernahme bereite Person nicht in die Liste eingetragen, so kann das Exekutionsgericht eine nicht in die Verwalterliste eingetragene Person auswählen.“
  * § 80a Abs 4 Satz 1: „In nach § 33 Abs. 1 verbundenen Verfahren ist dieselbe Person als Verwalter zu bestellen, die die Voraussetzungen zur Bestellung in allen Verfahren erfüllt.“
  * § 80a Abs 4 Satz 2: „Ist bereits ein Verwalter bestellt, der nicht in allen Verfahren die Voraussetzungen zur Bestellung erfüllt, so ist dieser zu entheben.“
* **§ 80b EO:**
  * § 80b Abs 1 Satz 1: „Der Verwalter muss vom Verpflichteten und von den betreibenden Gläubigern unabhängig sein.“
  * § 80b Abs 1 Satz 2: „Er darf kein naher Angehöriger (§ 32 IO) und kein Konkurrent des Verpflichteten sein.“
  * § 80b Abs 2 Satz 1: „Der Verwalter hat Umstände, die geeignet sind, seine Unabhängigkeit in Zweifel zu ziehen, unverzüglich dem Gericht anzuzeigen.“
  * § 80b Abs 2 Satz 2: „Er hat dem Exekutionsgericht jedenfalls bekanntzugeben, dass er“
  * § 80b Abs 2 Z 1: „den Verpflichteten, dessen nahe Angehörige (§ 32 IO) oder dessen organschaftliche Vertreter vertritt oder berät oder dies innerhalb von fünf Jahren vor der Verwaltung getan hat,“
  * § 80b Abs 2 Z 2: „einen Gläubiger des Verpflichteten vertritt oder berät oder einen betreibenden Gläubiger gegen den Verpflichteten innerhalb von drei Jahren vor der Verwaltung vertreten oder beraten hat oder“
  * § 80b Abs 2 Z 3: „einen unmittelbaren Konkurrenten des Verpflichteten, am Verfahren Beteiligten oder vom Verfahren wesentlich Betroffenen vertritt oder berät.“
  * § 80b Abs 3: „Ist der Verwalter eine juristische Person oder eine eingetragene Personengesellschaft, so hat diese das Vorliegen einer Vertretung oder Beratung nach Abs. 2 Z 1 bis 3 auch hinsichtlich der Gesellschafter, der zur Vertretung nach außen berufenen Personen sowie der maßgeblich an dieser juristischen Person oder eingetragenen Personengesellschaft beteiligten Personen dem Exekutionsgericht bekanntzugeben.“
  * § 80b Abs 4: „Die vom Verwalter bekanntgegebenen Umstände sind, wenn sie das Gericht nicht zum Anlass nimmt, den Verwalter zu entheben, den Parteien mitzuteilen.“
* **§ 80c EO:**
  * § 80c Abs 1 Satz 1: „Der betreibende Gläubiger und der Verpflichtete können innerhalb von 14 Tagen nach Zustellung des Beschlusses über die Bestellung des Verwalters dessen Enthebung beantragen.“
  * § 80c Abs 1 Satz 2: „Der Enthebungsantrag ist zu begründen.“
  * § 80c Abs 2: „Das Exekutionsgericht hat den Verwalter überdies jederzeit aus wichtigen Gründen von Amts wegen oder auf Antrag zu entheben.“
  * § 80c Abs 3: „Sofern dies rechtzeitig möglich ist, hat der Entscheidung über den Antrag die Einvernehmung des Verwalters und, je nach der Person des Antragstellers, des Verpflichteten oder des betreibenden Gläubigers vorauszugehen.“
  * § 80c Abs 4 Satz 1: „Wird der Verwalter seines Amtes enthoben, lehnt der Bestellte die Übernahme der Tätigkeit ab oder fällt er sonst weg, so hat das Gericht von Amts wegen eine andere Person zum Verwalter zu bestellen.“
  * § 80c Abs 4 Satz 2: „Gegen den Beschluss, mit dem ein anderer Verwalter bestellt wird, ist kein Rekurs zulässig.“
* **§ 80d EO:**
  * § 80d Abs 1: „Bei verbundenen Exekutionsverfahren nach § 33 Abs. 1 haben der Verwalter und das Vollstreckungsorgan einander alle Informationen zu erteilen, die für das jeweilige andere Verfahren von Bedeutung sind, soweit die Verfahren die gleichen Exekutionsmittel umfassen.“
  * § 80d Abs 2: „Der Verwalter und das Vollstreckungsorgan sind zur Einsicht in die Akten des jeweiligen anderen Verfahrens berechtigt, soweit dies für die Durchführung der Exekution erforderlich ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 79 (68 Treffer, nur die ersten zehn gelesen), § 80 (15 Treffer, nur die ersten zehn gelesen), § 80a (0 Treffer), § 80b (0 Treffer), § 80c (0 Treffer), § 80d (0 Treffer). 0 Treffer heißt nur, dass unter der Norm im RIS (Justiz) nichts verzeichnet ist. VwGH/VfGH: nicht abgefragt. Fast alle Treffer betreffen §§ 79 ff in einer früheren Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel), nicht den Verwalter. Rechtssätze im Wortlaut:
* § 79, OGH **RS0002322** (`ECLI:AT:OGH0002:1976:RS0002322`, 3Ob12/76; 1Nd502/85; 1Ob2095/96m; 4Ob230/18d; 2Ob25/26d; 2026-04-28): »Fehlt es an der gem § 79 EO erforderlichen Verbürgung der Gegenseitigkeit, so rechtfertigt sebst der etwaige Nachweis, daß österrische Exekutionstitel in anderen Staat vollstreckt werden, nicht eine Exekutionsbewilligung im Inland.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Exekutionstitel: Gegenseitigkeit als Voraussetzung der Vollstreckung ausländischer Titel); betrifft den geltenden § 79 (Verwalter) nicht; gerechnet in `Vollstreckbarerklaerung403`.
* § 79, OGH **RS0002320** (`ECLI:AT:OGH0002:1985:RS0002320`, 1Nd502/85; 7Nd509/86; 10Nc6/22x; 9Nc8/22h; 10Nc24/22v; 8Nc51/22z; 5Nc22/23i; 2023-11-02): »Urteile eines "unteren" britischen Gerichtes sind in Österreich nicht vollstreckbar; bei gegebener inländischer Gerichtsbarkeit kann daher ein inländisches Gericht ordiniert werden, will dem Kläger die Rechtsverfolgung in Großbritannien nicht zumutbar ist.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Exekutionstitel: Vollstreckbarkeit britischer Urteile, Ordination); betrifft den geltenden § 79 (Verwalter) nicht; nicht modelliert.
* § 79, OGH **RS0117940** (`ECLI:AT:OGH0002:2003:RS0117940`, 3Ob98/03p; 3Ob212/06g; 3Ob233/08y; 9Ob88/10x; 3Ob127/12s; 6Ob247/12k; 4Ob30/15p; 10Ob62/22y; 2023-08-22): »An die Bestimmtheit ausländischer Exekutionstitel dürfen nicht dieselben Anforderungen wie an die inländischer Titel gestellt werden. Diese grundsätzliche Großzügigkeit bei der Vollstreckung ausländischer Titel kann aber keinesfalls so weit gehen, einem ausländischen Exekutionstitel im Inland mehr an Wirkung zuzuerkennen als im Herkunftsland. Ein wegen Unbestimmtheit im Herkunftsstaat nicht vollstreckbarer Exekutionstitel darf demnach nach § 84b zweiter Satz EO in Österreich zu keiner Exekutionsbewilligung und damit nicht zur Vollstreckung führen.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Exekutionstitel: Bestimmtheit ausländischer Exekutionstitel); betrifft den geltenden § 79 (Verwalter) nicht; gerechnet in `Vollstreckbarerklaerungsverfahren409`.
* § 79, LG für ZRS Wien **RWZ0000225** (`ECLI:AT:LG00003:2022:RWZ0000225`, 46R25/22z; 2022-04-20; Gericht zweiter Instanz, nicht bindend): »Wurde das erweiterte Exekutionspaket bewilligt und kein Kostenvorschuss erlegt, ist die Exekution auf das einfache Exekutionspaket einzuschränken.« Einordnung: Zum Kostenvorschuss nach § 79 Abs 2 beim erweiterten Exekutionspaket; über den Wortlaut hinaus (siehe Spannungen); gerechnet in `umfang79` über `Exekutionspaket19.umfangNachVorschuss20`.
* § 79, LG Feldkirch **RFE0100038** (`ECLI:AT:LG00929:2017:RFE0100038`, 1R58/17p; 2017-03-28; Gericht zweiter Instanz, nicht bindend): »Bei einem Ersuchen eines anderen Mitgliedstaates um Vollstreckung von Abgabenansprüchen genügt der auf elektronischem Weg übermittelte einheitliche Vollstreckungstitel, der in Österreich weder durch einen besonderen Akt anerkannt noch ergänzt oder ersetzt werden muss. Vollstreckungsbehörde ist das zuständige Finanzamt. Die Bezeichnung des Rechtsträgers, für den es einschreitet, ist erst in einem allfälligen Rechtsmittelverfahren erforderlich.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Exekutionstitel: Vollstreckung von Abgabenansprüchen eines anderen Mitgliedstaats); betrifft den geltenden § 79 (Verwalter) nicht; nicht modelliert.
* § 79, OGH **RS0002264** (`ECLI:AT:OGH0002:1932:RS0002264`, 3Ob169/32; 6Ob46/72; 3Ob47/89; 3Ob58/16z; 2016-06-14): »Ein von einem ausländischen Gerichte erlassenes Leistungsverbot an den Drittschuldner, der im Inlande seinen Sitz hat, ist auch, wenn es durch das inländische Gericht zugestellt worden ist, für den österreichischen Rechtsbereich nicht wirksam.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Exekutionstitel: ausländisches Leistungsverbot an einen inländischen Drittschuldner); betrifft den geltenden § 79 (Verwalter) nicht; nicht modelliert.
* § 79, OGH **RS0118766** (`ECLI:AT:OGH0002:2004:RS0118766`, 3Ob175/03m (3Ob214/03x); 3Ob149/13b; 8Nc25/15s; 2015-05-20): »Die Vollstreckbarerklärung ist kein Teil des Exekutionsverfahrens, sondern eine im Inland nach inländischem Recht geführte, allerdings ein selbständiges Verfahren bildende Ergänzung zum ausländischen Erkenntnisverfahren.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Exekutionstitel: Natur der Vollstreckbarerklärung); betrifft den geltenden § 79 (Verwalter) nicht; nicht modelliert.
* § 79, OGH **RS0001258** (`ECLI:AT:OGH0002:1974:RS0001258`, 3Ob130/74; 3Ob149/13b; 2013-10-29): »Die Einrede der Verjährung kann die Exekutionsbewilligung auf Grund eines ausländischen Exekutionstitels nicht verhindern, weil dieser Einwand nach den Bestimmungen des österreichischen Exekutionsrechtes - verfahrensrechtlich sind die österreichischen Bestimmungen maßgebend - nur mit Klage gemäß § 35 EO geltend gemacht werden.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Exekutionstitel: Einrede der Verjährung gegen einen ausländischen Titel); betrifft den geltenden § 79 (Verwalter) nicht; gerechnet in `Vollstreckbarerklaerung403`.
* § 79, OGH **RS0002303** (`ECLI:AT:OGH0002:1964:RS0002303`, 3Ob113/64; 3Ob40/65; 4Ob92/88; 3Ob162/93; 6Ob81/13z; 2013-05-08): »Auf einstweilige Verfügungen ist der Vollstreckungsvertrag zwischen Österreich und der Schweiz nicht anwendbar.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Exekutionstitel: Vollstreckungsvertrag mit der Schweiz); betrifft den geltenden § 79 (Verwalter) nicht; nicht modelliert.
* § 79, OGH **RS0128794** (`ECLI:AT:OGH0002:2013:RS0128794`, 10Ob45/12h; 2013-01-29): »Haben die ausländischen Behörden nicht bereits alle erforderlichen Maßnahmen zum Wohl und Schutz der betroffenen Person gesetzt, stellt sich aber die Frage nicht, ob ein Festhalten am Erfordernis der Gegenseitigkeit als Voraussetzung der Anerkennungsfähigkeit dem Wohl der Betroffenen abträglich sein könnte.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Exekutionstitel: Gegenseitigkeit bei der Anerkennung); betrifft den geltenden § 79 (Verwalter) nicht; nicht modelliert.
* § 80, OGH **RS0002369** (`ECLI:AT:OGH0002:1986:RS0002369`, 3Ob107/86; 1Ob21/04a; 7Ob199/06z; 3Ob229/06g; 8Ob18/08t; 2Ob238/13h; 7Ob142/15f; 1Ob21/17w; 6Ob7/20b; 6Ob11/22v; 8Ob112/22m; 3Ob71/26a; 2026-06-23): »Ist die "österreichische Jurisdiktionsformel" anzuwenden, wird die Zuständigkeit der Behörden des Erststaates unter Anwendung des österreichischen Rechts geprüft; wird von Österreich nicht die ausschließliche inländische Gerichtsbarkeit beansprucht, ist zu prüfen, ob irgendeine Gerichtsbehörde des anderen Staates, also nicht unbedingt das erkennende Gericht, nach irgendeinem österreichischen Zuständigkeitstatbestand abstrakt zuständig geworden wäre. Es kommt nicht darauf an, ob die Klage bei einer Gerichtsbehörde des anderen Staates nach dessen Recht anhängig gemacht werden konnte.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Exekutionstitel: Anerkennungszuständigkeit nach der ‚österreichischen Jurisdiktionsformel‘); betrifft den geltenden § 80 (Verwalter) nicht; gerechnet in `Vollstreckbarerklaerung403`.
* § 80, OGH **RS0111346** (`ECLI:AT:OGH0002:1998:RS0111346`, 6Ob24/98t; 5Ob131/02d; 1Ob21/04a; 10Ob45/12h; 2013-01-29): »Die sonst erforderliche Gegenseitigkeit (§ 79 EO, der Akten und Urkunden erfasst) ist für die Anerkennung von Entscheidungen, die den Personenstand betreffen, nicht notwendig. Waren beide Prozessparteien ausschließlich Angehörige des Entscheidungsstaates, sind lediglich die positiven Anerkennungsvoraussetzungen des § 80 EO und das Fehlen von Versagungsgründen des § 81 EO zu prüfen.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Exekutionstitel: Anerkennung von Personenstandsentscheidungen); betrifft den geltenden § 80 (Verwalter) nicht; nicht modelliert.
* § 80, OGH **RS0128008** (`ECLI:AT:OGH0002:2012:RS0128008`, 3Ob18/12m; 2012-07-11): »Als Gründe für die Verweigerung der Vollstreckbarerklärung dürfen nur Umstände herangezogen werden, die nicht bloß derzeit ein inländisches Exekutionsverfahren ausschließen, sondern auch in die Zukunft wirken.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Exekutionstitel: Gründe für die Verweigerung der Vollstreckbarerklärung); betrifft den geltenden § 80 (Verwalter) nicht; gerechnet in `Vollstreckbarerklaerung403`.
* § 80, OGH **RS0119161** (`ECLI:AT:OGH0002:2004:RS0119161`, 3Ob70/04x; 3Ob157/06v; 3Ob18/12m; 2012-07-11): »Die Eröffnung des Konkurses über das Vermögen des aufgrund eines ausländischen Titels (in casu: britischer Schiedsspruch) zu einer Leistung Verpflichteten steht der Vollstreckbarerklärung des ausländischen Titels nach § 79 EO nicht entgegen.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Exekutionstitel: Konkurs des Verpflichteten und Vollstreckbarerklärung); betrifft den geltenden § 80 (Verwalter) nicht; gerechnet in `Vollstreckbarerklaerung403`.
* § 80, OGH **RS0002515** (`ECLI:AT:OGH0002:1963:RS0002515`, 3Ob86/63; 3Ob32/86; 3Ob1075/95; 3Ob65/11x; 2011-08-24): »Exekutionsanträgen auf Grund ausländischer Schiedssprüche, für welche die Bestimmung des Übereinkommens BGBl 1961 Nr 200 gelten, braucht eine Bestätigung der Schiedsrichter über die Rechtskraft und Vollstreckbarkeit des Erkenntnisses nicht beizuliegen (die Entscheidung 3 Ob 406/60, die Gegenteiliges sagte, erging noch vor dem Übereinkommen BGBl Nr 200/1961, das die Rechtslage änderte).« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Exekutionstitel: Bestätigung der Schiedsrichter bei ausländischen Schiedssprüchen); betrifft den geltenden § 80 (Verwalter) nicht; nicht modelliert.
* § 80, OGH **RS0121592** (`ECLI:AT:OGH0002:2006:RS0121592`, 3Ob229/06g; 2006-11-30): »1. Ein ausländisches Gericht (in casu: ein Berufungsgericht in Florida, USA) hat bei einer Postzustellung an einen in Österreich aufhältigen, österreichischen Beklagten oder Antragsgegner den übermittelten fremdsprachigen Gerichtsstücken Übersetzungen in die deutsche Sprache anzuschließen. Wenn dies nicht geschah, ist die Vollstreckbarerklärung des ausländischen Exekutionstitels zu versagen (§ 81 Z1 EO). 2. Trotz Vorliegens eines Abweisungsgrundes nach §80 Z2 EO (Fehlen der Eigenhandzustellung der verfahrenseinleitenden Ladung oder Verfügung) oder eines Versagungsgrundes nach §81 Z 1 EO (wegen fehlender Übersetzungen der fremdsprachigen Gerichtsstücke) kann der ausländische Exekutionstitel für vollstreckbar erklärt werden, wenn sich der betroffene Beklagte oder Antragsgegner in das ausländische Verfahren eingelassen hat. Darunter ist nach den Umständen des Einzelfalls ein Verhalten zu verstehen, aus dem seine Bereitschaft zur Einlassung in die Sache hervorgeht. 3. Für Unterhaltstitel eines US-Gerichts in Florida ist die Gegenseitigkeit iSd §79 Abs2 EO verbürgt.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Exekutionstitel: Zustellung ohne Übersetzung, Einlassung); betrifft den geltenden § 80 (Verwalter) nicht; nicht modelliert.
* § 80, OGH **RS0119803** (`ECLI:AT:OGH0002:2005:RS0119803`, 3Ob221/04b; 2005-01-26): »Grundsätzlich ist es zulässig, einen ausländischen Schiedsspruch nur teilweise für vollstreckbar zu erklären (vgl dazu 3Ob2372/96m). Eine derartige Teilbarkeit kann aber nur dann in Betracht kommen, wenn der ausländische Schiedsspruch, der eine einheitliche Rechtsfolge mit mindestens teilweise ordre public-widrigem Inhalt ausspricht, selbst genügend Anhaltspunkte für eine sichere Aufspaltung in hinzunehmende und für die inländische Rechtsordnung schlechthin unverträgliche Rechtsfolgen enthält (Hier: Vollstreckbarkeit des zugesprochenen Kapitals und Ablehnung der Vollstreckbarkeit der zugesprochenen Zinsen).« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Exekutionstitel: teilweise Vollstreckbarerklärung eines Schiedsspruchs); betrifft den geltenden § 80 (Verwalter) nicht; gerechnet in `Vollstreckbarerklaerung403`.
* § 80, OGH **RS0119284** (`ECLI:AT:OGH0002:2004:RS0119284`, 3Ob22/04p; 2004-06-29): »Durch die bloße Antragstellung auf Verfügung der Nichtvollstreckung gemäß Art 260 des chinesischen Zivilprozessgesetzes tritt keine hemmende Wirkung hinsichtlich der Vollstreckbarkeit des chinesischen Schiedsspruches ein.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Exekutionstitel: Vollstreckbarkeit eines chinesischen Schiedsspruchs); betrifft den geltenden § 80 (Verwalter) nicht; nicht modelliert.
* § 80, OGH **RS0116461** (`ECLI:AT:OGH0002:2002:RS0116461`, 3Ob18/02x; 2002-05-24): »Dem aus einem ausländischen Exekutionstitel ausschließlich Verpflichteten kommt kein Antragsrecht auf Vollstreckbarerklärung zu.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Exekutionstitel: Antragsrecht des Verpflichteten auf Vollstreckbarerklärung); betrifft den geltenden § 80 (Verwalter) nicht; gerechnet in `Vollstreckbarerklaerungsverfahren409`.
* § 80, OGH **RS0002373** (`ECLI:AT:OGH0002:1987:RS0002373`, 3Ob72/86; 1987-01-28): »Ob eine in Großbritannien ergangene Entscheidung im Sinne des § 411 ZPO rechtskräftig geworden ist, ist bei der Exekutionsbewilligung nicht zu prüfen, da der Begriff der (formellen) Rechtskraft dem englischen Prozeßrecht fremd ist.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Exekutionstitel: Rechtskraft britischer Entscheidungen); betrifft den geltenden § 80 (Verwalter) nicht; gerechnet in `Vollstreckbarerklaerung403`.

## Spannungen

### Ohne Kostenvorschuss nur das einfache Exekutionspaket
**Art:** Ergänzung

**Wortlaut:** § 79 Abs 2 EO: „Dem betreibenden Gläubiger ist der Erlag eines Kostenvorschusses binnen einer mindestens vierwöchigen Frist zur Deckung der Mindestentlohnung des Verwalters aufzutragen.“ (`NOR40233609`)

**Rechtsprechung:** LG für ZRS Wien RWZ0000225, 46R25/22z, 2022-04-20 (Gericht zweiter Instanz): »Wurde das erweiterte Exekutionspaket bewilligt und kein Kostenvorschuss erlegt, ist die Exekution auf das einfache Exekutionspaket einzuschränken.«

**Modell:** `umfang79` rechnet beide Sichten über `Exekutionspaket19.umfangNachVorschuss20`: Nach dem Wortlaut nennt § 79 keine Folge des fehlenden Vorschusses für den Umfang; nach der Rechtsprechung ist ohne Vorschuss auf das einfache Paket einzuschränken. Dass die Einschränkung mit dem Ablauf der Vorschussfrist wirkt und ein späterer Erlag sie beendet, ist Folgerung, nicht Inhalt des Rechtssatzes (`umfang79_feiertag`, `umfang79_erlegt_gleich`). Dieselbe Spannung führt `Exekutionspaket19` zu § 20.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚nur …, wenn dies in diesem Gesetz vorgesehen ist‘ und ‚erst …, sobald‘ (§ 79 Abs 1):** notwendige Bedingungen; die Pflicht zur Bestellung folgt aus der vorsehenden Bestimmung, etwa § 20 Abs 1 Satz 2 (`bestellung79`, `bestellung79_mit_20`).
* **Enthebung (§ 79 Abs 3):** Unanfechtbar ist die Bestellung; über den Rekurs gegen die Enthebung sagen §§ 79 bis 80d nichts, er richtet sich nach § 65 (`rekurs79`, `rekurs79_beispiele`).
* **‚Erfüllt keine … oder ist keine bereit‘ (§ 80a Abs 3):** Ob die beiden Fälle getrennt zu lesen sind (eine Listenperson erfüllt nicht, eine andere ist nicht bereit: keiner der Fälle) oder zusammen (keine geeignete und bereite Listenperson), sagt der Text nicht: Lesart als Eingabe (`Lesart80a`, `ausserhalbListe80a_lesarten`).
* **‚vor der Verwaltung‘ (§ 80b Abs 2 Z 1 und 2):** Ob die fünf und drei Jahre ab der Bestellung oder ab der Zustellung des Bestellungsbeschlusses zurückzurechnen sind, sagt der Text nicht: Lesart als Eingabe (`Bezug80b`, `bekanntgabe80b_lesarten`). Endet das Mandat genau am Jahrestag, bleibt offen, ob es ‚innerhalb‘ der Jahre liegt (`bekanntgabe80b_grenzen`).
* **‚nahe Angehörige (§ 32 IO)‘ (§ 80b):** Der Begriff ist Wertung; § 32 IO ist im Projekt nicht als Funktion modelliert.
* **Stattgabe des Enthebungsantrags (§ 80c Abs 1):** Abs 1 regelt Antragsrecht, Frist und Begründung, nicht, wann dem rechtzeitigen Antrag stattzugeben ist; das Modell rechnet nur die Rechtzeitigkeit (`antrag80c`). Die Begründungspflicht nennt keine Folge (`begruendung80c`). Ein Fristende an einem freien Tag rückt nach § 126 Abs 2 ZPO über § 78 Abs 1 EO (Verfahrensfrist, `Fristart78.ende78`; `antrag80c_feiertag`).
* **Neubestellung (§ 80c Abs 4):** Ob für den neuen Verwalter wieder ein Kostenvorschuss nach § 79 Abs 1 Satz 2 zu erlegen ist, sagt Abs 4 nicht; `neubestellung80c` rechnet nur die Pflicht zur Bestellung.
* **Akteneinsicht (§ 80d Abs 2):** Ob Abs 2 nur für die verbundenen Verfahren des Abs 1 gilt oder allgemein, sagt der Text nicht: Lesart als Eingabe (`Lesart80d`, `einsicht80d_lesarten`).

## Befunde

Das Modul `Verwalter79` bildet §§ 79 bis 80d EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Bestellung mit § 20 (`bestellung79_beispiele`, `bestellung79_mit_20`):** Für alle Anträge und Vorschüsse ist ein Verwalter genau dann zu bestellen, wenn das erweiterte Exekutionspaket beantragt (`Exekutionspaket19.verwalter20`) und der Vorschuss erlegt ist; sonst ist die Bestellung ausgeschlossen.
* **Vorschussfrist und Umfang (`vorschussfrist79_grenze`, `umfang79_feiertag`, `umfang79_erlegt_gleich`):** 27 Tage sind zu kurz, 28 genügen. Auftrag zugestellt am 10. 11. 2026, 28 Tage: rechnerisches Ende am Feiertag 8. 12., verschoben auf den 9. 12.; ohne Erlag erfasst das Paket ein Kontoguthaben nach der Rechtsprechung am 8. und 9. 12. noch, ab 10. 12. nicht mehr. Mit rechtzeitigem Erlag rechnen beide Sichten für alle Eingaben gleich.
* **Rekurs (`rekurs79_bestellung`, `rekurs79_beispiele`):** Für alle Sichten und Wertungen ist der Rekurs gegen die Bestellung und gegen die Bestellung eines anderen Verwalters ausgeschlossen; gegen die Enthebung gilt § 65 (`Rekurs65.rekurs65`).
* **Zwangsverwalter (`fuerArt79_umfang`):** Für alle Wertungen und Ausgänge rechnet § 79 Abs 4 wie § 78 Abs 1 (`Kosten74.sinngemaess78`): die Rechtsfolge gilt, wenn nichts anderes angeordnet ist.
* **Person (`bestellbar80_verbote`, `bestellbar80_beispiele`):** Für alle Personen schließen Abhängigkeit vom Verpflichteten, nahe Angehörigkeit und Konkurrenz die Bestellung aus.
* **Auswahl (`besserGeeignet80a_beispiele`, `ausserhalbListe80a_lesarten`, `keineAusListe80a_getrennt_zusammen`):** Für alle Listen lässt das getrennte Lesen des Abs 3 nie mehr Auswahl außerhalb der Liste zu als das gemeinsame.
* **Verbundene Verfahren (`enthebung80a_gdw_ausgeschlossen`, `verbunden80a_beispiele`, `enthebung80c_beispiele`):** Für alle verbundenen Verfahren ist der bestellte Verwalter genau dann nach § 80a Abs 4 zu entheben, wenn er nicht bestellt werden dürfte; das wirkt in § 80c Abs 2 wie ein wichtiger Grund.
* **Bekanntgabe (`bekanntgabe80b_grenzen`, `bekanntgabe80b_z1_grenzen`, `bekanntgabe80b_lesarten`, `mitteilung80b_beispiele`):** Bestellung am 1. 7. 2026: Beratung des Verpflichteten bis 2. 7. 2021 bekanntzugeben, bis 1. 7. 2021 `offen`, bis 30. 6. 2021 nicht; mit Zustellung am 3. 7. 2026 weichen die Lesarten des Bezugstags ab.
* **Enthebungsantrag (`antrag80c_feiertag`, `antrag80c_zustelltag`, `zustelltag_rechtzeitig79`):** Zustellung am 24. 11. 2026: Antrag am 8. und 9. 12. rechtzeitig, am 10. 12. verspätet; für alle Kalender und Tage ist der Antrag am Zustelltag rechtzeitig.
* **Einvernehmung und Neubestellung (`einvernehmung80c_beispiele`, `neubestellung80c_beispiele`).**
* **Informationen (`information80d_mit_19`, `einsicht80d_lesarten`):** Für alle Arten und Wertungen ist neben einem einfachen Paket nur über dessen Arten Auskunft zu geben (`Exekutionspaket19.erfasst19`), zwischen zwei erweiterten Paketen über alle Arten des beweglichen Vermögens.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ‚nur‘, ‚erst‘ und ‚muss‘ = notwendige Bedingung (`ausgeschlossen`, wo sie fehlt); ‚darf kein‘, ‚nicht anfechtbar‘, ‚kein Rekurs zulässig‘ = `ausgeschlossen`; ‚kann … wenn‘ und das Schweigen des Textes = ‚nicht geregelt‘.
* Tage als `KalenderTag`. Antrag, Erlag, Zustellung, Bestellung, Rechtsform, Verbindung, Mandate und ihr Ende sind Tatsachen; Unbescholtenheit, Verlässlichkeit, Eignung, Unabhängigkeit, Angehörigkeit, Konkurrenz, wichtiger Grund, Bedeutung einer Information, Erforderlichkeit und abweichende Anordnungen sind Wertungen.
* Unmögliche Eingaben ergeben `none`: keine verbundenen Verfahren oder nur eines bei Verbindung (`verbunden80a`), Zustellung vor der Bestellung (`bekanntgabe80b`).

## Mutationstest

Erster Lauf (`tools/mutiere.py` mit `-j 1`): 160 Mutanten, 133 gültig, 104 getötet, 29 überlebt, 27 ungültig. Danach: `jedenfalls80b` vereinfacht (ein Mandat, das nach dem Beginn endet, liegt ohnehin innerhalb der fünf oder drei Jahre; der tote Zweig für ein fehlendes Ende entfiel), getötet mit `bekanntgabe80b_z1_grenzen` (Grenzen bei Angehörigen und Organvertretern, Zustellung am Tag der Bestellung, Ende nach dem Beginn) und neuen Gliedern in `bestellbar80_beispiele` (geschäftskundig, zügig) und `besserGeeignet80a_beispiele` (Kanzleiorganisation).

Zweiter Lauf (voll, nach den neuen Sätzen; `-j 1`): 151 Mutanten, 124 gültig, 109 getötet, 15 überlebt, 27 ungültig. Alle Überlebenden sind gleichwertig: vertauschte Argumente des Kleene-‚und‘ und ‚oder‘ (`bestellbar80` viermal, `irgendeine80a`, `alle80a`, `ausserhalbNach80a`, `bekanntgabe80b`, `rekurs79` beim ‚oder‘ der Unanfechtbarkeit), vertauschte Sichten oder Lesarten in `Zustaendigkeit5b.beide5b` (`umfang79`, `ausserhalbListe80a`, `bekanntgabeBeide80b`, `einsicht80d`), vertauschte Beschwer und Rechtsschutzinteresse in `rekurs79` (`ZPO.Rekurs514.rekursZulaessig514` verknüpft beide mit ‚und‘) und die Negation der Verbindung in `einsicht80d` (die allgemeine Lesart liest sie nicht).

Handmutanten (Kopien unter `~/scratch/eo/tmp-Verwalter79/hm/`) für die Definitionen ohne gültigen Werkzeug-Mutanten (`vertreter80`, `begruendung80c`, `enthebung80c`, `einvernehmung80c`, `neubestellung80c`): 12 Mutanten, alle getötet; eine unveränderte Kopie übersetzt fehlerfrei. Die Sätze ohne brechenden Werkzeug-Mutanten (`zustelltag_rechtzeitig79`, `antrag80c_zustelltag`, `enthebung80c_beispiele`, `einvernehmung80c_beispiele`, `neubestellung80c_beispiele`) betreffen diese Definitionen oder gelten für alle Eingaben.

Nachlauf nach dem Review: geändert sind nur Doc-Kommentare (Parameter in Worten), keine Definition und kein Satz; die Zahlen des zweiten Laufs gelten unverändert.

## Nicht modelliert

Alle Stellen der §§ 79 bis 80d sind mit `@key` abgebildet. Inhalt, Führung und Löschung der Verwalterliste rechnet `Begleitregelungen432` (§ 436). Nicht abgebildet sind der Begriff des nahen Angehörigen nach § 32 IO (Wertung), die Höhe der Mindestentlohnung (gerechnet zu § 82 im Modul der §§ 81 bis 82c) und die Rechtssätze zu früheren Fassungen der §§ 79 und 80 (Anerkennung und Vollstreckung ausländischer Exekutionstitel).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 79, 80, 80a, 80b, 80c, 80d EO, LG für ZRS Wien RWZ0000225 | `umfang79_feiertag`, `bestellung79_mit_20`, `rekurs79_bestellung`, `bestellbar80_verbote`, `ausserhalbListe80a_lesarten`, `enthebung80a_gdw_ausgeschlossen`, `bekanntgabe80b_grenzen`, `antrag80c_feiertag`, `information80d_mit_19`

namespace AustrianLawLean.EO.Verwalter79

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Exekutionspaket19 (Exekutionsart19 Antrag19)

/-! ## Gemeinsame Typen: der Verwalter -/

/-- Wer zum Verwalter bestellt wird (§ 80 Abs 1 und Abs 3 Satz 1): eine natürliche Person, ‚auch eine juristische Person oder eingetragene Personengesellschaft‘. Gemeinsamer Typ für §§ 79 bis 84 (auch §§ 81 bis 82c und die Rechnungslegung).
    * @key p80/abs3/satz1 -/
inductive Rechtsform80 where
  /-- Eine natürliche Person. -/
  | natuerlichePerson
  /-- Eine juristische Person. -/
  | juristischePerson
  /-- Eine eingetragene Personengesellschaft. -/
  | personengesellschaft
  deriving DecidableEq, Repr

/-- Ob die Bestimmung den Verwalter oder den Zwangsverwalter betrifft (§ 79 Abs 4, § 82 Abs 3). Gemeinsamer Typ für §§ 79 bis 84. -/
inductive Art79 where
  /-- Der Verwalter nach §§ 79 ff. -/
  | verwalter
  /-- Der Zwangsverwalter. -/
  | zwangsverwalter
  deriving DecidableEq, Repr

/-- Der bestellte Verwalter: seine Rechtsform und der Tag des Bestellungsbeschlusses. Gemeinsamer Typ für §§ 79 bis 84 (auch §§ 81 bis 82c und die Rechnungslegung); Tatsachen, keine Voreinstellungen. -/
structure Verwalter79 where
  /-- Natürliche Person, juristische Person oder eingetragene Personengesellschaft (§ 80 Abs 3). -/
  rechtsform : Rechtsform80
  /-- Der Tag des Beschlusses, mit dem der Verwalter bestellt wird. -/
  bestellung : KalenderTag
  deriving DecidableEq, Repr

/-! ## Bestellung, Kostenvorschuss, Anfechtung, Zwangsverwalter (§ 79) -/

/-- **§ 79 Abs 1 Satz 1 und 2:** Ist ein Verwalter zu bestellen? Der erste Parameter ist der Ausgang der Bestimmung, die einen Verwalter vorsieht (etwa `Exekutionspaket19.verwalter20`). ‚nur …, wenn dies in diesem Gesetz vorgesehen ist‘ und ‚erst …, sobald ein Kostenvorschuss zur Deckung der Mindestentlohnung … erlegt worden ist‘ (Tatsache) sind notwendige Bedingungen: fehlt der Vorschuss oder sieht das Gesetz nichts vor, `ausgeschlossen` (feststehend schlägt offen). Sind beide erfüllt, folgt die Pflicht aus der vorsehenden Bestimmung (ihr `besteht` bleibt, ihr `offen` auch), nicht aus § 79.
    * @key p79/abs1/satz1
    * @key p79/abs1/satz2 -/
def bestellung79 (vorgesehen : Ausgang) (vorschussErlegt : Bool) : Ausgang :=
  if !vorschussErlegt then .ausgeschlossen
  else match vorgesehen with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .ausgeschlossen

/-- **§ 79 Abs 2:** Ist die aufgetragene Frist zum Erlag des Kostenvorschusses (in Tagen) zulässig bemessen? ‚binnen einer mindestens vierwöchigen Frist‘: unter 28 Tagen `ausgeschlossen`, ab 28 Tagen `besteht` (wie lang darüber, ist Ermessen des Gerichts).
    * @key p79/abs2 -/
def vorschussfrist79 (tage : Nat) : Ausgang :=
  if tage < 28 then .ausgeschlossen else .besteht

/-- **§ 79 Abs 1 Satz 2 und Abs 2 mit § 20 (je Sicht):** Erfasst das bewilligte erweiterte Exekutionspaket an einem Tag eine Exekutionsart? Der Auftrag zum Erlag (Frist in Tagen ab der Zustellung des Auftrags, Ende über `Saeumnis55a.fristEnde56`) und der Tag des Erlags (keiner: `none`). Nach dem **Wortlaut** nennt § 79 keine Folge des fehlenden Vorschusses für den Umfang: wie bewilligt (`Exekutionspaket19.umfangNachVorschuss20`). Nach der **Rechtsprechung** (LG für ZRS Wien RWZ0000225, zweite Instanz) ist ohne Vorschuss auf das einfache Paket einzuschränken; **Folgerung** (nicht im Rechtssatz): ab dem Ablauf der Frist, vorher und nach einem Erlag wie mit Vorschuss.
    * @key p79/abs2 -/
def umfang79 (s : Sicht5b) (k : Fristkalender) (zustellung : KalenderTag) (tage : Nat) (erlag : Option KalenderTag) (tag : KalenderTag)
    (art : Exekutionsart19) : Ausgang :=
  let erlegt := match erlag with
    | some e => decide (e.val.toTag ≤ tag.val.toTag)
    | none => false
  if erlegt then Exekutionspaket19.umfangNachVorschuss20 s true art
  else match Wertung.nicht ((Saeumnis55a.fristEnde56 .verfahren k zustellung tage).rechtzeitig tag.val.toTag) with
    | .ja => Exekutionspaket19.umfangNachVorschuss20 s false art
    | .nein => Exekutionspaket19.umfangNachVorschuss20 s true art
    | .offen => beide5b (Exekutionspaket19.umfangNachVorschuss20 s false art) (Exekutionspaket19.umfangNachVorschuss20 s true art)

/-- Welcher Beschluss über den Verwalter angefochten wird (§ 79 Abs 3, § 80c). -/
inductive Beschluss79 where
  /-- Der Beschluss, mit dem ein Verwalter bestellt wird (§ 79 Abs 3). -/
  | bestellung
  /-- Der Beschluss, mit dem ein anderer Verwalter bestellt wird (§ 80c Abs 4 Satz 2). -/
  | andererVerwalter
  /-- Der Beschluss über die Enthebung (§ 80c Abs 1 und 2). -/
  | enthebung
  /-- Ein anderer Beschluss. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 79 Abs 3 und § 80c Abs 4 Satz 2 mit § 65 Abs 1 (je Sicht):** Ist der Rekurs zulässig? ‚ist nicht anfechtbar‘ (§ 79 Abs 3) und ‚ist kein Rekurs zulässig‘ (§ 80c Abs 4 Satz 2) erklären den Beschluss für unanfechtbar; für andere Beschlüsse sagen §§ 79 bis 80d das nicht, eine andere Bestimmung kann es (Wertung). Gerechnet mit `Rekurs65.rekurs65`.
    * @key p79/abs3
    * @key p80c/abs4/satz2 -/
def rekurs79 (s : Sicht5b) (b : Beschluss79) (andereBestimmung abgesondertVersagt beschwer rechtsschutzinteresse : Wertung) : Ausgang :=
  let hier : Wertung := match b with
    | .bestellung => .ja
    | .andererVerwalter => .ja
    | _ => .nein
  Rekurs65.rekurs65 s (Wertung.oder hier andereBestimmung) abgesondertVersagt beschwer rechtsschutzinteresse

/-- **§ 79 Abs 4:** Gilt eine Rechtsfolge der §§ 79 bis 84 (ihr Ausgang beim Verwalter) für die Art des Verwalters? Beim Verwalter unmittelbar; beim Zwangsverwalter ‚soweit in diesem Gesetz nichts anderes angeordnet ist‘ (Wertung): nicht angeordnet, dann diese Rechtsfolge; angeordnet, dann sagt Abs 4 nichts (‚nicht geregelt‘); offen, dann `offen`, außer die Rechtsfolge sagt selbst nichts.
    * @key p79/abs4 -/
def fuerArt79 (a : Art79) (andersAngeordnet : Wertung) (regel : Ausgang) : Ausgang :=
  match a with
  | .verwalter => regel
  | .zwangsverwalter =>
    match andersAngeordnet with
    | .nein => regel
    | .ja => .nichtGeregelt
    | .offen => if regel = .nichtGeregelt then .nichtGeregelt else .offen

/-! ## Person des Verwalters, Auswahl, Unabhängigkeit (§§ 80, 80a, 80b Abs 1) -/

/-- Die in Aussicht genommene Person: Rechtsform (Tatsache) und je Merkmal des § 80 Abs 1, § 80a Abs 1 Satz 1 und § 80b Abs 1 eine Wertung (keine Voreinstellung). -/
structure Person80 where
  /-- Rechtsform (§ 80 Abs 3). -/
  rechtsform : Rechtsform80
  /-- ‚unbescholten‘ (§ 80 Abs 1). -/
  unbescholten : Wertung
  /-- ‚verlässlich‘ (§ 80 Abs 1). -/
  verlaesslich : Wertung
  /-- ‚geschäftskundig‘ (§ 80 Abs 1). -/
  geschaeftskundig : Wertung
  /-- ‚über die notwendigen Kenntnisse verfügt‘ (§ 80 Abs 1). -/
  kenntnisse : Wertung
  /-- ‚eine zügige Durchführung der Verwaltung gewährleistet‘ (§ 80 Abs 1). -/
  zuegig : Wertung
  /-- ‚für den jeweiligen Einzelfall geeignet‘ (§ 80a Abs 1 Satz 1). -/
  geeignetImEinzelfall : Wertung
  /-- Unabhängig vom Verpflichteten (§ 80b Abs 1 Satz 1). -/
  unabhaengigVomVerpflichteten : Wertung
  /-- Unabhängig von den betreibenden Gläubigern (§ 80b Abs 1 Satz 1). -/
  unabhaengigVonGlaeubigern : Wertung
  /-- Naher Angehöriger des Verpflichteten (§ 80b Abs 1 Satz 2, Begriff des § 32 IO). -/
  naherAngehoeriger : Wertung
  /-- Konkurrent des Verpflichteten (§ 80b Abs 1 Satz 2). -/
  konkurrent : Wertung
  deriving DecidableEq, Repr

/-- **§ 80 Abs 1, § 80a Abs 1 Satz 1, § 80b Abs 1:** Darf die Person zum Verwalter bestellt werden? ‚Zum Verwalter ist eine unbescholtene, verlässliche und geschäftskundige Person zu bestellen, die …‘ und ‚eine für den jeweiligen Einzelfall geeignete Person auszuwählen‘ nennen die Anforderungen an die Person (§ 80a Abs 3 nennt sie ‚diese Anforderungen‘), ‚muss … unabhängig sein‘ und ‚darf kein naher Angehöriger … und kein Konkurrent … sein‘ Verbote: Fehlt eine Anforderung, `ausgeschlossen`; sind alle erfüllt, wählt das Gericht (‚nicht geregelt‘). Die Rechtsform steht nicht entgegen (Abs 3 Satz 1: ‚kann auch‘); die Funktion liest sie nicht. Kleene-‚und‘ über alle Merkmale.
    * @key p80/abs1
    * @key p80a/abs1/satz1
    * @key p80b/abs1/satz1
    * @key p80b/abs1/satz2 -/
def bestellbar80 (p : Person80) : Ausgang :=
  notwendigeBedingung
    (Wertung.und (Wertung.und (Wertung.und p.unbescholten p.verlaesslich) (Wertung.und p.geschaeftskundig p.kenntnisse))
      (Wertung.und (Wertung.und p.zuegig p.geeignetImEinzelfall)
        (Wertung.und (Wertung.und p.unabhaengigVomVerpflichteten p.unabhaengigVonGlaeubigern)
          (Wertung.und (Wertung.nicht p.naherAngehoeriger) (Wertung.nicht p.konkurrent)))))

/-- **§ 80 Abs 2:** Ist dem Verwalter eine Bestellungsurkunde auszufertigen? ‚auf dessen Antrag‘ (Tatsache): `besteht`; ohne Antrag sagt Abs 2 nichts.
    * @key p80/abs2 -/
def urkunde80 (antrag : Bool) : Ausgang :=
  if antrag then .besteht else .nichtGeregelt

/-- **§ 80 Abs 3 Satz 2:** Hat der Verwalter dem Gericht bekanntzugeben, wer ihn bei Ausübung der Verwaltung vertritt? Die juristische Person oder eingetragene Personengesellschaft (‚Sie‘): `besteht`; für eine natürliche Person sagt Satz 2 nichts.
    * @key p80/abs3/satz2 -/
def vertreter80 (v : Verwalter79) : Ausgang :=
  match v.rechtsform with
  | .natuerlichePerson => .nichtGeregelt
  | _ => .besteht

/-- Wie eine Person bei einem Kriterium der Auswahl gegenüber einer anderen abschneidet (§ 80a Abs 1 Satz 2 und Abs 2). -/
inductive Vergleich80a where
  /-- Besser. -/
  | besser
  /-- Gleich. -/
  | gleich
  /-- Schlechter. -/
  | schlechter
  /-- Nicht festgestellt. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Vergleich zweier Personen je Kriterium, das das Gericht bei der Auswahl zu berücksichtigen hat; ‚insbesondere‘ (Abs 1 Satz 2): weitere Umstände des Einzelfalls stehen in `sonstige`.
    * @key p80a/abs1/satz2
    * @key p80a/abs2/satz1
    * @key p80a/abs2/z1
    * @key p80a/abs2/z2
    * @key p80a/abs2/z3 -/
structure Abwaegung80a where
  /-- ‚das Vorhandensein einer hinreichenden Kanzleiorganisation‘ (Abs 1 Satz 2). -/
  kanzlei : Vergleich80a
  /-- ‚einer zeitgemäßen technischen Ausstattung‘ (Abs 1 Satz 2). -/
  ausstattung : Vergleich80a
  /-- ‚die Belastung mit anhängigen Exekutionsverfahren‘ (Abs 1 Satz 2; besser heißt weniger belastet). -/
  belastung : Vergleich80a
  /-- ‚allfällige besondere Kenntnisse‘ (Abs 2 Z 1). -/
  besondereKenntnisse : Vergleich80a
  /-- ‚die bisherige Tätigkeit … als Verwalter‘ (Abs 2 Z 2). -/
  bisherigeTaetigkeit : Vergleich80a
  /-- ‚deren Berufserfahrung‘ (Abs 2 Z 3). -/
  berufserfahrung : Vergleich80a
  /-- Weitere Umstände des Einzelfalls (‚insbesondere‘). -/
  sonstige : Vergleich80a
  deriving DecidableEq, Repr

/-- Die Kriterien als Liste.
    * Keine Stelle des Gesetzes; Baustein für `besserGeeignet80a`. -/
def Abwaegung80a.liste (a : Abwaegung80a) : List Vergleich80a :=
  [a.kanzlei, a.ausstattung, a.belastung, a.besondereKenntnisse, a.bisherigeTaetigkeit, a.berufserfahrung, a.sonstige]

/-- **§ 80a Abs 1 Satz 2, Abs 2 und Abs 3:** Ist die Person ‚besser geeignet‘ als die andere? Bei keinem Kriterium schlechter und bei mindestens einem besser: `ja`; bei keinem besser und bei keinem offen: `nein` (auch wenn alles gleich ist); sonst ist es eine Abwägung des Gerichts (`offen`).
    * @key p80a/abs1/satz2
    * @key p80a/abs2/satz1
    * @key p80a/abs3 -/
def besserGeeignet80a (a : Abwaegung80a) : Wertung :=
  let l := a.liste
  if l.all (fun v => v = .besser || v = .gleich) && l.any (· = .besser) then .ja
  else if l.all (fun v => v = .schlechter || v = .gleich) then .nein
  else .offen

/-- Eine in die Verwalterliste in Exekutionssachen aufgenommene Person (§ 80a Abs 3). -/
structure Listenperson80a where
  /-- Erfüllt ‚diese Anforderungen‘ (§ 80 Abs 1, § 80a Abs 1 und 2; Wertung). -/
  erfuellt : Wertung
  /-- Ist ‚bereit, die Verwaltung zu übernehmen‘ (Tatsache). -/
  bereit : Bool
  deriving DecidableEq, Repr

/-- Wie ‚Erfüllt keine der … Personen diese Anforderungen oder ist keine bereit‘ (§ 80a Abs 3) zu lesen ist (Lesart, keine Voreinstellung). -/
inductive Lesart80a where
  /-- Zwei getrennte Fälle: keine erfüllt die Anforderungen, oder keine ist bereit. -/
  | getrennt
  /-- Ein Fall: keine erfüllt die Anforderungen und ist zugleich bereit. -/
  | zusammen
  deriving DecidableEq, Repr

/-- Kleene-‚oder‘ über eine Liste (leer: `nein`).
    * Keine Stelle des Gesetzes; Baustein für `keineAusListe80a`. -/
def irgendeine80a : List Wertung → Wertung
  | [] => .nein
  | w :: r => Wertung.oder w (irgendeine80a r)

/-- **§ 80a Abs 3 (eine Lesart):** Erfüllt keine Person der Liste die Anforderungen oder ist keine bereit? Nach `Lesart80a.getrennt` die beiden Fälle des Wortlauts, nach `Lesart80a.zusammen` keine Person, die die Anforderungen erfüllt und bereit ist. Eine leere Liste: `ja`.
    * @key p80a/abs3 -/
def keineAusListe80a (l : Lesart80a) (liste : List Listenperson80a) : Wertung :=
  match l with
  | .getrennt =>
    Wertung.oder (Wertung.nicht (irgendeine80a (liste.map (·.erfuellt))))
      (Wertung.ofBool (liste.all (fun p => !p.bereit)))
  | .zusammen => Wertung.nicht (irgendeine80a (liste.map (fun p => Wertung.und p.erfuellt (Wertung.ofBool p.bereit))))

/-- **§ 80a Abs 3 (eine Lesart):** Kann das Gericht eine nicht in die Verwalterliste eingetragene Person auswählen? Wenn keine Person der Liste in Betracht kommt (`keineAusListe80a`) oder die Person außerhalb der Liste ‚besser geeignet‘ (`besserGeeignet80a` mit dem Vergleich der Eignung) und ‚zur Übernahme bereit‘ (Tatsache) ist: `besteht`; sonst sagt Abs 3 nichts (‚kann … wenn‘, kein ‚nur‘).
    * @key p80a/abs3 -/
def ausserhalbNach80a (l : Lesart80a) (liste : List Listenperson80a) (vergleich : Abwaegung80a) (bereit : Bool) : Ausgang :=
  folgeWenn (Wertung.oder (keineAusListe80a l liste) (Wertung.und (besserGeeignet80a vergleich) (Wertung.ofBool bereit)))

/-- **§ 80a Abs 3 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen` (`Zustaendigkeit5b.beide5b`).
    * @key p80a/abs3 -/
def ausserhalbListe80a (liste : List Listenperson80a) (vergleich : Abwaegung80a) (bereit : Bool) : Ausgang :=
  beide5b (ausserhalbNach80a .getrennt liste vergleich bereit) (ausserhalbNach80a .zusammen liste vergleich bereit)

/-- Kleene-‚und‘ über eine Liste (leer: `ja`).
    * Keine Stelle des Gesetzes; Baustein für § 80a Abs 4. -/
def alle80a : List Wertung → Wertung
  | [] => .ja
  | w :: r => Wertung.und w (alle80a r)

/-- **§ 80a Abs 4 Satz 1:** Darf die Person in verbundenen Verfahren bestellt werden? ‚In nach § 33 Abs. 1 verbundenen Verfahren‘ (Tatsache) ‚ist dieselbe Person … zu bestellen, die die Voraussetzungen zur Bestellung in allen Verfahren erfüllt‘ (je Verfahren eine Wertung): erfüllt sie sie nicht in allen, `ausgeschlossen`; sonst wählt das Gericht (‚nicht geregelt‘). Nicht verbunden: ‚nicht geregelt‘. Keine Verfahren, oder verbunden mit weniger als zwei: `none`.
    * @key p80a/abs4/satz1 -/
def verbunden80a (verbunden : Bool) (erfuelltJe : List Wertung) : Option Ausgang :=
  if erfuelltJe = [] then none
  else if verbunden then
    if erfuelltJe.length < 2 then none else some (notwendigeBedingung (alle80a erfuelltJe))
  else some .nichtGeregelt

/-- **§ 80a Abs 4 Satz 2:** Ist der bereits bestellte Verwalter zu entheben? In verbundenen Verfahren, wenn er ‚nicht in allen Verfahren die Voraussetzungen zur Bestellung erfüllt‘: `besteht`; erfüllt er sie in allen, oder sind die Verfahren nicht verbunden, sagt Satz 2 nichts. Unmögliche Eingaben wie in `verbunden80a`: `none`.
    * @key p80a/abs4/satz2 -/
def enthebung80a (verbunden : Bool) (erfuelltJe : List Wertung) : Option Ausgang :=
  if erfuelltJe = [] then none
  else if verbunden then
    if erfuelltJe.length < 2 then none else some (folgeWenn (Wertung.nicht (alle80a erfuelltJe)))
  else some .nichtGeregelt

/-! ## Anzeige- und Bekanntgabepflichten (§ 80b Abs 2 bis 4) -/

/-- Wen der Verwalter vertritt oder berät (§ 80b Abs 2 Z 1 bis 3). -/
inductive Mandant80b where
  /-- Den Verpflichteten (Z 1). -/
  | verpflichteter
  /-- Einen nahen Angehörigen des Verpflichteten (Z 1, § 32 IO). -/
  | angehoeriger
  /-- Einen organschaftlichen Vertreter des Verpflichteten (Z 1). -/
  | organvertreter
  /-- Einen Gläubiger des Verpflichteten, der nicht gegen ihn betreibt (Z 2, erster Fall). -/
  | glaeubiger
  /-- Einen betreibenden Gläubiger gegen den Verpflichteten (Z 2, beide Fälle). -/
  | betreibenderGlaeubiger
  /-- Einen unmittelbaren Konkurrenten des Verpflichteten (Z 3). -/
  | konkurrent
  /-- Einen am Verfahren Beteiligten (Z 3). -/
  | beteiligter
  /-- Einen vom Verfahren wesentlich Betroffenen (Z 3). -/
  | betroffener
  /-- Jemand anderen. -/
  | anderer
  deriving DecidableEq, Repr

/-- Bei wem das Mandat besteht (§ 80b Abs 3). -/
inductive Traeger80b where
  /-- Beim Verwalter selbst. -/
  | verwalter
  /-- Bei einem Gesellschafter. -/
  | gesellschafter
  /-- Bei einer zur Vertretung nach außen berufenen Person. -/
  | vertreter
  /-- Bei einer maßgeblich beteiligten Person. -/
  | beteiligter
  deriving DecidableEq, Repr

/-- Eine Vertretung oder Beratung (§ 80b Abs 2 und 3): Mandant, Träger und Ende (`none`: sie dauert an). -/
structure Mandat80b where
  /-- Wer vertreten oder beraten wird. -/
  mandant : Mandant80b
  /-- Bei wem das Mandat besteht. -/
  traeger : Traeger80b
  /-- Der letzte Tag der Vertretung oder Beratung; `none`: sie dauert an. -/
  ende : Option KalenderTag
  deriving DecidableEq, Repr

/-- Welcher Tag ‚vor der Verwaltung‘ (§ 80b Abs 2 Z 1 und 2) maßgeblich ist (Lesart, keine Voreinstellung). -/
inductive Bezug80b where
  /-- Der Tag des Bestellungsbeschlusses. -/
  | bestellung
  /-- Der Tag der Zustellung des Bestellungsbeschlusses an den Verwalter (vgl. § 81a Abs 1 Satz 2). -/
  | zustellung
  deriving DecidableEq, Repr

/-- **§ 80b Abs 2 Z 1 und 2 (Rückblick):** Liegt das Ende eines Mandats ‚innerhalb von‘ fünf oder drei ‚Jahren vor der Verwaltung‘ (Zahl der Jahre und Beginn der Verwaltung sind Eingaben)? Gezählt mit `Grundlagen.Datum.plusJahre` (Jahrestag, 29. Februar wird zum 28.): `ja`, wenn das Ende plus die Zahl der Jahre nach dem Beginn liegt, `nein`, wenn davor; genau am Jahrestag ist offen, ob der Tag noch dazugehört (`offen`).
    * Keine Stelle des Gesetzes; Baustein für `bekanntgabe80b`. -/
def innerhalb80b (jahre : Nat) (ende beginn : KalenderTag) : Wertung :=
  let grenze := (ende.val.plusJahre jahre).toTag
  if beginn.val.toTag < grenze then .ja
  else if grenze < beginn.val.toTag then .nein
  else .offen

/-- **§ 80b Abs 2 Satz 2 mit Z 1 bis 3 und Abs 3 (eine Lesart):** Fällt das Mandat unter die Bekanntgabe ‚jedenfalls‘? Ein andauerndes Mandat (kein Ende oder Ende nicht vor dem Beginn der Verwaltung) bei jedem genannten Mandanten; nach Z 1 jedes Mandat, das innerhalb von fünf Jahren vor dem Beginn endet oder später, nach Z 2 beim betreibenden Gläubiger innerhalb von drei Jahren (`innerhalb80b`; ein Ende ab dem Beginn liegt stets innerhalb), sonst nicht. Bei Gesellschaftern, Vertretern und Beteiligten nur, wenn der Verwalter eine juristische Person oder eingetragene Personengesellschaft ist (Abs 3).
    * @key p80b/abs2/satz2
    * @key p80b/abs2/z1
    * @key p80b/abs2/z2
    * @key p80b/abs2/z3
    * @key p80b/abs3 -/
def jedenfalls80b (v : Verwalter79) (beginn : KalenderTag) (m : Mandat80b) : Wertung :=
  let traegerErfasst := m.traeger = .verwalter || v.rechtsform != .natuerlichePerson
  if !traegerErfasst then .nein
  else match m.mandant, m.ende with
    | .anderer, _ => .nein
    | _, none => .ja
    | .verpflichteter, some e => innerhalb80b 5 e beginn
    | .angehoeriger, some e => innerhalb80b 5 e beginn
    | .organvertreter, some e => innerhalb80b 5 e beginn
    | .betreibenderGlaeubiger, some e => innerhalb80b 3 e beginn
    | _, some e => Wertung.ofBool (decide (beginn.val.toTag ≤ e.val.toTag))

/-- **§ 80b Abs 2 und 3 (eine Lesart des Bezugstags):** Hat der Verwalter das Mandat dem Gericht anzuzeigen oder bekanntzugeben? Satz 1: Umstände, ‚die geeignet sind, seine Unabhängigkeit in Zweifel zu ziehen‘ (Wertung), ‚unverzüglich‘; Satz 2: ‚jedenfalls‘ die Mandate der Z 1 bis 3 (`jedenfalls80b`). Eines davon: `besteht`; keines: ‚nicht geregelt‘. Beginn der Verwaltung nach `Bezug80b`; eine Zustellung vor dem Bestellungsbeschluss ist unmöglich: `none`.
    * @key p80b/abs2/satz1
    * @key p80b/abs2/satz2
    * @key p80b/abs3 -/
def bekanntgabe80b (b : Bezug80b) (v : Verwalter79) (zustellung : KalenderTag) (zweifel : Wertung) (m : Mandat80b) : Option Ausgang :=
  if zustellung.val.toTag < v.bestellung.val.toTag then none
  else
    let beginn := match b with
      | .bestellung => v.bestellung
      | .zustellung => zustellung
    some (folgeWenn (Wertung.oder zweifel (jedenfalls80b v beginn m)))

/-- **§ 80b Abs 2 und 3 (beide Lesarten des Bezugstags):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p80b/abs2/satz2 -/
def bekanntgabeBeide80b (v : Verwalter79) (zustellung : KalenderTag) (zweifel : Wertung) (m : Mandat80b) : Option Ausgang :=
  match bekanntgabe80b .bestellung v zustellung zweifel m, bekanntgabe80b .zustellung v zustellung zweifel m with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-- **§ 80b Abs 4:** Sind die bekanntgegebenen Umstände den Parteien mitzuteilen? Bekanntgegeben und nicht zum Anlass einer Enthebung genommen (Tatsachen): `besteht`; sonst sagt Abs 4 nichts.
    * @key p80b/abs4 -/
def mitteilung80b (bekanntgegeben deshalbEnthoben : Bool) : Ausgang :=
  if bekanntgegeben && !deshalbEnthoben then .besteht else .nichtGeregelt

/-! ## Enthebung und Neubestellung (§ 80c) -/

/-- Wer die Enthebung beantragt (§ 80c Abs 1 und 3). -/
inductive Antragsteller80c where
  /-- Der betreibende Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Jemand anderer (Abs 2: ‚auf Antrag‘ ohne Nennung des Antragstellers). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 80c Abs 1 Satz 1:** Kann der Antragsteller die Enthebung nach Abs 1 beantragen? Betreibender Gläubiger und Verpflichteter ‚innerhalb von 14 Tagen nach Zustellung des Beschlusses über die Bestellung‘ (Tag der Zustellung, Tag der Einbringung des Antrags): rechtzeitig `besteht`, nach dem Ende `ausgeschlossen` (Frist der Befugnis; `Saeumnis55a.fristEnde56`, Zustelltag zählt nicht, Verschiebung nach § 126 Abs 2 ZPO). Ein Antrag vor der Zustellung ist rechtzeitig. Andere Antragsteller: Abs 1 sagt nichts (Abs 2 bleibt).
    * @key p80c/abs1/satz1 -/
def antrag80c (k : Fristkalender) (a : Antragsteller80c) (zustellung einbringung : KalenderTag) : Ausgang :=
  match a with
  | .sonstiger => .nichtGeregelt
  | _ => befugnis ((Saeumnis55a.fristEnde56 .verfahren k zustellung 14).rechtzeitig einbringung.val.toTag)

/-- **§ 80c Abs 1 Satz 2:** Ist der Enthebungsantrag zu begründen? Der Antrag nach Abs 1 (betreibender Gläubiger oder Verpflichteter): `besteht`; eine Folge des Fehlens nennt der Satz nicht. Für den Antrag eines anderen nach Abs 2 sagt Satz 2 nichts.
    * @key p80c/abs1/satz2 -/
def begruendung80c (a : Antragsteller80c) : Ausgang :=
  match a with
  | .sonstiger => .nichtGeregelt
  | _ => .besteht

/-- **§ 80c Abs 2 mit § 80a Abs 4 Satz 2:** Hat das Exekutionsgericht den Verwalter zu entheben? ‚jederzeit aus wichtigen Gründen von Amts wegen oder auf Antrag‘ (Wertung; Zeitpunkt und Anlass sind unerheblich und deshalb keine Parameter) oder nach § 80a Abs 4 Satz 2 (Ausgang, etwa aus `enthebung80a`): eines `besteht`, dann `besteht`; sonst `offen`, wenn eines offen ist, und ‚nicht geregelt‘, wenn keines etwas sagt.
    * @key p80c/abs2 -/
def enthebung80c (wichtigerGrund : Wertung) (nach80a : Ausgang) : Ausgang :=
  match folgeWenn wichtigerGrund, nach80a with
  | .besteht, _ => .besteht
  | _, .besteht => .besteht
  | .offen, _ => .offen
  | _, .offen => .offen
  | _, _ => .nichtGeregelt

/-- Wer vor der Entscheidung über den Enthebungsantrag einzuvernehmen ist (§ 80c Abs 3). -/
inductive Anzuhoeren80c where
  /-- Der Verwalter. -/
  | verwalter
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Der betreibende Gläubiger. -/
  | betreibenderGlaeubiger
  deriving DecidableEq, Repr

/-- **§ 80c Abs 3:** Ist die Person vor der Entscheidung über den Antrag (Antragsteller; `none`: Enthebung von Amts wegen, keine Entscheidung über einen Antrag) einzuvernehmen? ‚Sofern dies rechtzeitig möglich ist‘ (Wertung): der Verwalter stets, ‚je nach der Person des Antragstellers‘ der Verpflichtete (beim Antrag des Gläubigers) oder der betreibende Gläubiger (beim Antrag des Verpflichteten); sonst sagt Abs 3 nichts.
    * @key p80c/abs3 -/
def einvernehmung80c (antrag : Option Antragsteller80c) (p : Anzuhoeren80c) (rechtzeitigMoeglich : Wertung) : Ausgang :=
  match antrag, p with
  | none, _ => .nichtGeregelt
  | some _, .verwalter => folgeWenn rechtzeitigMoeglich
  | some .betreibenderGlaeubiger, .verpflichteter => folgeWenn rechtzeitigMoeglich
  | some .verpflichteter, .betreibenderGlaeubiger => folgeWenn rechtzeitigMoeglich
  | _, _ => .nichtGeregelt

/-- Wie der Verwalter wegfällt (§ 80c Abs 4 Satz 1). -/
inductive Wegfall80c where
  /-- ‚Wird der Verwalter seines Amtes enthoben‘. -/
  | enthoben
  /-- ‚lehnt der Bestellte die Übernahme der Tätigkeit ab‘. -/
  | abgelehnt
  /-- ‚oder fällt er sonst weg‘. -/
  | sonst
  deriving DecidableEq, Repr

/-- **§ 80c Abs 4 Satz 1:** Hat das Gericht von Amts wegen eine andere Person zum Verwalter zu bestellen? Bei jedem Wegfall (`some`): `besteht`; solange der Verwalter nicht weggefallen ist (`none`), sagt Satz 1 nichts.
    * @key p80c/abs4/satz1 -/
def neubestellung80c (w : Option Wegfall80c) : Ausgang :=
  match w with
  | some _ => .besteht
  | none => .nichtGeregelt

/-! ## Informationsaustausch und Akteneinsicht (§ 80d) -/

/-- **§ 80d Abs 1:** Haben Verwalter und Vollstreckungsorgan einander die Information über eine Exekutionsart zu erteilen? Bei verbundenen Verfahren (Tatsache) ‚soweit die Verfahren die gleichen Exekutionsmittel umfassen‘ (beide Anträge erfassen die Art, `Exekutionspaket19.erfasst19`) und die Information für das andere Verfahren ‚von Bedeutung‘ ist (Wertung): `besteht`; sonst sagt Abs 1 nichts (‚soweit‘, kein ‚nur‘).
    * @key p80d/abs1 -/
def information80d (verbunden : Bool) (a b : Antrag19) (art : Exekutionsart19) (bedeutung : Wertung) : Ausgang :=
  if verbunden && Exekutionspaket19.erfasst19 a art = .besteht && Exekutionspaket19.erfasst19 b art = .besteht then folgeWenn bedeutung
  else .nichtGeregelt

/-- Ob § 80d Abs 2 (‚des jeweiligen anderen Verfahrens‘) nur verbundene Verfahren nach Abs 1 meint (Lesart, keine Voreinstellung). -/
inductive Lesart80d where
  /-- Nur bei verbundenen Verfahren (Bezug auf Abs 1). -/
  | nurVerbunden
  /-- Bei jedem anderen Verfahren gegen denselben Verpflichteten. -/
  | allgemein
  deriving DecidableEq, Repr

/-- **§ 80d Abs 2 (eine Lesart):** Sind Verwalter und Vollstreckungsorgan zur Einsicht in die Akten des anderen Verfahrens berechtigt? ‚soweit dies für die Durchführung der Exekution erforderlich ist‘ (Wertung): `besteht`; sonst, oder bei `Lesart80d.nurVerbunden` ohne Verbindung, sagt Abs 2 nichts.
    * @key p80d/abs2 -/
def einsichtNach80d (l : Lesart80d) (verbunden : Bool) (erforderlich : Wertung) : Ausgang :=
  match l with
  | .nurVerbunden => if verbunden then folgeWenn erforderlich else .nichtGeregelt
  | .allgemein => folgeWenn erforderlich

/-- **§ 80d Abs 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p80d/abs2 -/
def einsicht80d (verbunden : Bool) (erforderlich : Wertung) : Ausgang :=
  beide5b (einsichtNach80d .nurVerbunden verbunden erforderlich) (einsichtNach80d .allgemein verbunden erforderlich)

/-! ## Sätze -/

/-- **§ 79 Abs 1 (Grenzen):** Vorgesehen und Vorschuss erlegt: `besteht`; ohne Vorschuss `ausgeschlossen`, auch wenn die Vorsehung offen ist; nicht vorgesehen `ausgeschlossen`; offen bleibt offen. -/
theorem bestellung79_beispiele :
    bestellung79 .besteht true = .besteht ∧ bestellung79 .besteht false = .ausgeschlossen ∧
    bestellung79 .offen false = .ausgeschlossen ∧ bestellung79 .offen true = .offen ∧
    bestellung79 .nichtGeregelt true = .ausgeschlossen ∧ bestellung79 .ausgeschlossen true = .ausgeschlossen := by decide

/-- **§ 79 Abs 1 mit § 20 Abs 1 Satz 2 (für alle Anträge und Vorschüsse):** Ein Verwalter ist genau dann zu bestellen, wenn das erweiterte Exekutionspaket beantragt ist (`Exekutionspaket19.verwalter20`) und der Kostenvorschuss erlegt ist; sonst ist die Bestellung ausgeschlossen. -/
theorem bestellung79_mit_20 (a : Antrag19) (erlegt : Bool) :
    (bestellung79 (Exekutionspaket19.verwalter20 a) erlegt = .besteht ↔ (∃ n, a = .erweitert n) ∧ erlegt = true) ∧
    (bestellung79 (Exekutionspaket19.verwalter20 a) erlegt ≠ .besteht → bestellung79 (Exekutionspaket19.verwalter20 a) erlegt = .ausgeschlossen) := by
  cases a <;> cases erlegt <;> simp [bestellung79, Exekutionspaket19.verwalter20]

/-- **§ 79 Abs 2 (Grenze):** 27 Tage sind zu kurz, 28 Tage (vier Wochen) genügen. -/
theorem vorschussfrist79_grenze : vorschussfrist79 27 = .ausgeschlossen ∧ vorschussfrist79 28 = .besteht := by decide

/-- **§ 79 Abs 2 mit RWZ0000225 (Fristende am Feiertag):** Auftrag zugestellt am 10. November 2026, Frist 28 Tage: rechnerisches Ende am 8. Dezember (Feiertag), mit § 126 Abs 2 ZPO am 9. Dezember. Ohne Erlag erfasst das erweiterte Paket ein Kontoguthaben nach der Rechtsprechung am 8. und 9. Dezember noch, ab 10. Dezember nicht mehr; nach dem Wortlaut stets; ein Erlag am 9. Dezember hält den Umfang; die Fahrnis bleibt erfasst. -/
theorem umfang79_feiertag :
    umfang79 .rechtsprechung (argKalender .offen) (kt 2026 11 10) 28 none (kt 2026 12 8) .anderesBeweglich = .besteht ∧
    umfang79 .rechtsprechung (argKalender .offen) (kt 2026 11 10) 28 none (kt 2026 12 9) .anderesBeweglich = .besteht ∧
    umfang79 .rechtsprechung (argKalender .offen) (kt 2026 11 10) 28 none (kt 2026 12 10) .anderesBeweglich = .nichtGeregelt ∧
    umfang79 .wortlaut (argKalender .offen) (kt 2026 11 10) 28 none (kt 2026 12 10) .anderesBeweglich = .besteht ∧
    umfang79 .rechtsprechung (argKalender .offen) (kt 2026 11 10) 28 (some (kt 2026 12 9)) (kt 2026 12 10) .anderesBeweglich = .besteht ∧
    umfang79 .rechtsprechung (argKalender .offen) (kt 2026 11 10) 28 (some (kt 2026 12 11)) (kt 2026 12 10) .anderesBeweglich = .nichtGeregelt ∧
    umfang79 .rechtsprechung (argKalender .offen) (kt 2026 11 10) 28 none (kt 2026 12 10) .fahrnis = .besteht := by decide +kernel

/-- **§ 79 Abs 1 Satz 2 mit RWZ0000225 (für alle Kalender, Fristen, Tage und Arten):** Ist der Vorschuss bis zum Tag erlegt, rechnen Wortlaut und Rechtsprechung denselben Umfang wie das bewilligte erweiterte Paket; die Sichten weichen nur ohne Erlag ab. -/
theorem umfang79_erlegt_gleich (k : Fristkalender) (z : KalenderTag) (t : Nat) (e tag : KalenderTag) (art : Exekutionsart19)
    (h : e.val.toTag ≤ tag.val.toTag) :
    umfang79 .wortlaut k z t (some e) tag art = umfang79 .rechtsprechung k z t (some e) tag art ∧
    umfang79 .rechtsprechung k z t (some e) tag art = Exekutionspaket19.erfasst19 (.erweitert true) art := by
  simp [umfang79, h, Exekutionspaket19.umfangNachVorschuss20]

/-- **§ 79 Abs 3 und § 80c Abs 4 Satz 2 (für alle Sichten und Wertungen):** Gegen die Bestellung eines Verwalters, auch eines anderen nach dem Wegfall, ist der Rekurs ausgeschlossen. -/
theorem rekurs79_bestellung (s : Sicht5b) (b : Beschluss79) (h : b = .bestellung ∨ b = .andererVerwalter) (w a be r : Wertung) :
    rekurs79 s b w a be r = .ausgeschlossen := by
  rcases h with h | h <;> subst h <;> cases s <;> cases w <;> cases a <;> cases be <;> cases r <;> decide

/-- **§ 79 Abs 3 und § 65 Abs 1:** Gegen die Enthebung sagen §§ 79 bis 80d nichts; ohne andere Bestimmung ist der Rekurs nach dem Wortlaut zulässig, nach der Rechtsprechung ohne Beschwer ausgeschlossen; eine offene andere Bestimmung lässt ihn offen. -/
theorem rekurs79_beispiele :
    rekurs79 .wortlaut .enthebung .nein .nein .nein .nein = .besteht ∧
    rekurs79 .rechtsprechung .enthebung .nein .nein .ja .ja = .besteht ∧
    rekurs79 .rechtsprechung .enthebung .nein .nein .nein .ja = .ausgeschlossen ∧
    rekurs79 .wortlaut .enthebung .offen .nein .ja .ja = .offen ∧
    rekurs79 .wortlaut .sonstiger .ja .nein .ja .ja = .ausgeschlossen := by decide

/-- **§ 79 Abs 4 (Umfang des Verweises, für alle Wertungen und Ausgänge):** Für den Zwangsverwalter gilt die Rechtsfolge der §§ 79 bis 84 genau dann wie für den Verwalter, wenn nichts anderes angeordnet ist; ist anderes angeordnet, sagt Abs 4 nichts. Kodiert wie ‚sinngemäß, soweit die EO nichts anderes anordnet‘ in § 78 (`Kosten74.sinngemaess78`). -/
theorem fuerArt79_umfang (w : Wertung) (r : Ausgang) :
    fuerArt79 .verwalter w r = r ∧ fuerArt79 .zwangsverwalter .nein r = r ∧ fuerArt79 .zwangsverwalter .ja r = .nichtGeregelt ∧
    fuerArt79 .zwangsverwalter w r = Kosten74.sinngemaess78 .sonstige w r := by
  cases w <;> cases r <;> decide

/-- **§ 80 Abs 1 und § 80b Abs 1 (für alle Personen):** Ein naher Angehöriger oder Konkurrent des Verpflichteten, oder wer vom Verpflichteten nicht unabhängig ist, darf nicht bestellt werden, was immer die übrigen Merkmale sind. -/
theorem bestellbar80_verbote (p : Person80) (h : p.naherAngehoeriger = .ja ∨ p.konkurrent = .ja ∨ p.unabhaengigVomVerpflichteten = .nein) :
    bestellbar80 p = .ausgeschlossen := by
  have hu : ∀ a : Wertung, Wertung.und a .nein = .nein := by intro a; cases a <;> rfl
  have hu' : ∀ a : Wertung, Wertung.und .nein a = .nein := by intro a; cases a <;> rfl
  rcases h with h | h | h <;> simp [bestellbar80, h, Wertung.nicht, hu, hu', notwendigeBedingung]

/-- Muster: eine geeignete, unabhängige Person mit der gegebenen Rechtsform. -/
def musterPerson80 (r : Rechtsform80) : Person80 := ⟨r, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .nein, .nein⟩

/-- **§ 80 Abs 1 bis 3:** Die geeignete Person erfüllt die Voraussetzungen (‚nicht geregelt‘: das Gericht wählt), auch als juristische Person; ist die Unbescholtenheit offen, bleibt es offen; fehlt sie, ausgeschlossen. Bestellungsurkunde auf Antrag, ohne Antrag sagt Abs 2 nichts; den Vertreter gibt die juristische Person oder Personengesellschaft bekannt, für die natürliche Person sagt Abs 3 Satz 2 nichts. -/
theorem bestellbar80_beispiele :
    bestellbar80 (musterPerson80 .natuerlichePerson) = .nichtGeregelt ∧
    bestellbar80 (musterPerson80 .juristischePerson) = .nichtGeregelt ∧
    bestellbar80 { musterPerson80 .natuerlichePerson with unbescholten := .offen } = .offen ∧
    bestellbar80 { musterPerson80 .natuerlichePerson with unbescholten := .nein } = .ausgeschlossen ∧
    bestellbar80 { musterPerson80 .natuerlichePerson with geeignetImEinzelfall := .nein } = .ausgeschlossen ∧
    bestellbar80 { musterPerson80 .natuerlichePerson with unabhaengigVonGlaeubigern := .nein } = .ausgeschlossen ∧
    bestellbar80 { musterPerson80 .natuerlichePerson with geschaeftskundig := .nein } = .ausgeschlossen ∧
    bestellbar80 { musterPerson80 .natuerlichePerson with zuegig := .nein } = .ausgeschlossen ∧
    urkunde80 true = .besteht ∧ urkunde80 false = .nichtGeregelt ∧
    vertreter80 ⟨.personengesellschaft, kt 2026 7 1⟩ = .besteht ∧ vertreter80 ⟨.juristischePerson, kt 2026 7 1⟩ = .besteht ∧
    vertreter80 ⟨.natuerlichePerson, kt 2026 7 1⟩ = .nichtGeregelt := by decide

/-- Muster: ein Vergleich mit allen Kriterien gleich, außer dem genannten Wert bei der Berufserfahrung. -/
def musterAbwaegung80a (berufserfahrung : Vergleich80a) : Abwaegung80a :=
  ⟨.gleich, .gleich, .gleich, .gleich, .gleich, berufserfahrung, .gleich⟩

/-- **§ 80a Abs 1 Satz 2 und Abs 2:** Besser bei der Berufserfahrung, sonst gleich: besser geeignet; alles gleich oder schlechter: nicht besser; besser und schlechter zugleich oder etwas offen: Abwägung (`offen`). -/
theorem besserGeeignet80a_beispiele :
    besserGeeignet80a (musterAbwaegung80a .besser) = .ja ∧
    besserGeeignet80a (musterAbwaegung80a .gleich) = .nein ∧
    besserGeeignet80a (musterAbwaegung80a .schlechter) = .nein ∧
    besserGeeignet80a (musterAbwaegung80a .offen) = .offen ∧
    besserGeeignet80a { musterAbwaegung80a .besser with belastung := .schlechter } = .offen ∧
    besserGeeignet80a { musterAbwaegung80a .schlechter with sonstige := .offen } = .offen ∧
    besserGeeignet80a { musterAbwaegung80a .besser with kanzlei := .besser, ausstattung := .besser } = .ja ∧
    besserGeeignet80a { musterAbwaegung80a .gleich with kanzlei := .besser } = .ja ∧
    besserGeeignet80a { musterAbwaegung80a .gleich with kanzlei := .schlechter } = .nein := by decide

/-- **§ 80a Abs 3 (Lesarten):** Eine Listenperson erfüllt die Anforderungen, ist aber nicht bereit, eine andere ist bereit, erfüllt sie aber nicht: nach dem getrennten Lesen keiner der beiden Fälle (‚nicht geregelt‘), nach dem gemeinsamen kann das Gericht außerhalb der Liste wählen; zusammen `offen`. Leere Liste: in beiden Lesarten `besteht`; eine geeignete, bereite Listenperson und ein gleich guter Außenstehender: ‚nicht geregelt‘; ein besser geeigneter, bereiter: `besteht`, nicht bereit: ‚nicht geregelt‘. -/
theorem ausserhalbListe80a_lesarten :
    ausserhalbNach80a .getrennt [⟨.ja, false⟩, ⟨.nein, true⟩] (musterAbwaegung80a .gleich) true = .nichtGeregelt ∧
    ausserhalbNach80a .zusammen [⟨.ja, false⟩, ⟨.nein, true⟩] (musterAbwaegung80a .gleich) true = .besteht ∧
    ausserhalbListe80a [⟨.ja, false⟩, ⟨.nein, true⟩] (musterAbwaegung80a .gleich) true = .offen ∧
    ausserhalbListe80a [] (musterAbwaegung80a .gleich) true = .besteht ∧
    ausserhalbListe80a [⟨.ja, true⟩] (musterAbwaegung80a .gleich) true = .nichtGeregelt ∧
    ausserhalbListe80a [⟨.ja, true⟩] (musterAbwaegung80a .besser) true = .besteht ∧
    ausserhalbListe80a [⟨.ja, true⟩] (musterAbwaegung80a .besser) false = .nichtGeregelt ∧
    ausserhalbListe80a [⟨.offen, true⟩] (musterAbwaegung80a .gleich) true = .offen ∧
    ausserhalbListe80a [⟨.nein, true⟩, ⟨.nein, false⟩] (musterAbwaegung80a .gleich) true = .besteht := by decide

/-- **§ 80a Abs 3 (Lesarten, für alle Listen):** Was nach dem getrennten Lesen keine Person der Liste in Betracht kommen lässt, lässt auch nach dem gemeinsamen keine in Betracht kommen. -/
theorem keineAusListe80a_getrennt_zusammen (liste : List Listenperson80a) (h : keineAusListe80a .getrennt liste = .ja) :
    keineAusListe80a .zusammen liste = .ja := by
  induction liste with
  | nil => rfl
  | cons p r ih =>
    rcases p with ⟨e, b⟩
    simp only [keineAusListe80a, List.map, irgendeine80a, List.all_cons] at h ih ⊢
    cases e <;> cases b <;>
      cases hr : irgendeine80a (List.map (fun p => p.erfuellt) r) <;>
      cases hz : irgendeine80a (List.map (fun p => Wertung.und p.erfuellt (Wertung.ofBool p.bereit)) r) <;>
      cases ha : r.all (fun p => !p.bereit) <;>
      simp_all [Wertung.oder, Wertung.nicht, Wertung.und, Wertung.ofBool]

/-- **§ 80a Abs 4 Satz 1 und 2 (für alle verbundenen Verfahren und Wertungen):** Der bereits bestellte Verwalter ist genau dann zu entheben, wenn er nach Satz 1 nicht bestellt werden dürfte. -/
theorem enthebung80a_gdw_ausgeschlossen (l : List Wertung) (h : 2 ≤ l.length) :
    enthebung80a true l = some .besteht ↔ verbunden80a true l = some .ausgeschlossen := by
  have hne : l ≠ [] := by intro h'; subst h'; simp at h
  have hl : ¬ l.length < 2 := by omega
  simp only [enthebung80a, verbunden80a, hne, hl, ite_false, ite_true]
  cases alle80a l <;> decide

/-- **§ 80a Abs 4:** Zwei verbundene Verfahren: erfüllt die Person die Voraussetzungen in beiden, darf sie bestellt werden und ist nicht zu entheben; in einem nicht: ausgeschlossen bzw. zu entheben; offen: offen. Nicht verbunden: nichts; keine Verfahren oder nur eines bei Verbindung: `none`. -/
theorem verbunden80a_beispiele :
    verbunden80a true [.ja, .ja] = some .nichtGeregelt ∧ enthebung80a true [.ja, .ja] = some .nichtGeregelt ∧
    verbunden80a true [.ja, .nein] = some .ausgeschlossen ∧ enthebung80a true [.ja, .nein] = some .besteht ∧
    verbunden80a true [.ja, .offen] = some .offen ∧ enthebung80a true [.offen, .ja] = some .offen ∧
    verbunden80a false [.nein] = some .nichtGeregelt ∧ enthebung80a false [.nein, .nein] = some .nichtGeregelt ∧
    verbunden80a true [.ja] = none ∧ enthebung80a true [.nein] = none ∧ verbunden80a false [] = none := by decide

/-- Muster: eine natürliche Person, bestellt am 1. Juli 2026. -/
def musterVerwalter79 (r : Rechtsform80) : Verwalter79 := ⟨r, kt 2026 7 1⟩

/-- **§ 80b Abs 2 Z 1 und 2 (Grenzen der fünf und drei Jahre):** Bestellung am 1. Juli 2026, ohne sonstige Zweifel. Den Verpflichteten bis 2. Juli 2021 beraten: bekanntzugeben; bis 1. Juli 2021: `offen` (Jahrestag); bis 30. Juni 2021: Satz 2 sagt nichts. Einen betreibenden Gläubiger gegen den Verpflichteten: dieselben Tage 2023. Ein anderer Gläubiger nur, solange das Mandat andauert. Zustellung vor der Bestellung: `none`. -/
theorem bekanntgabe80b_grenzen :
    bekanntgabe80b .bestellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) .nein ⟨.verpflichteter, .verwalter, some (kt 2021 7 2)⟩ = some .besteht ∧
    bekanntgabe80b .bestellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) .nein ⟨.verpflichteter, .verwalter, some (kt 2021 7 1)⟩ = some .offen ∧
    bekanntgabe80b .bestellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) .nein ⟨.verpflichteter, .verwalter, some (kt 2021 6 30)⟩ = some .nichtGeregelt ∧
    bekanntgabe80b .bestellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) .nein ⟨.betreibenderGlaeubiger, .verwalter, some (kt 2023 7 2)⟩ = some .besteht ∧
    bekanntgabe80b .bestellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) .nein ⟨.betreibenderGlaeubiger, .verwalter, some (kt 2023 7 1)⟩ = some .offen ∧
    bekanntgabe80b .bestellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) .nein ⟨.betreibenderGlaeubiger, .verwalter, some (kt 2023 6 30)⟩ = some .nichtGeregelt ∧
    bekanntgabe80b .bestellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) .nein ⟨.glaeubiger, .verwalter, some (kt 2026 6 30)⟩ = some .nichtGeregelt ∧
    bekanntgabe80b .bestellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) .nein ⟨.glaeubiger, .verwalter, some (kt 2026 7 1)⟩ = some .besteht ∧
    bekanntgabe80b .bestellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) .nein ⟨.konkurrent, .verwalter, none⟩ = some .besteht ∧
    bekanntgabe80b .bestellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) .ja ⟨.anderer, .verwalter, none⟩ = some .besteht ∧
    bekanntgabe80b .bestellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) .nein ⟨.anderer, .verwalter, none⟩ = some .nichtGeregelt ∧
    bekanntgabe80b .bestellung (musterVerwalter79 .natuerlichePerson) (kt 2026 6 30) .nein ⟨.konkurrent, .verwalter, none⟩ = none := by decide

/-- **§ 80b Abs 2 und 3 (Lesarten des Bezugstags, Rechtsform):** Bestellung am 1. Juli 2026, Zustellung am 3. Juli 2026, Beratung des Verpflichteten bis 2. Juli 2021: ab der Bestellung gezählt bekanntzugeben, ab der Zustellung nicht mehr (zusammen `offen`). Das andauernde Mandat eines Gesellschafters zählt bei der juristischen Person und der Personengesellschaft, bei der natürlichen Person nicht. -/
theorem bekanntgabe80b_lesarten :
    bekanntgabe80b .bestellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) .nein ⟨.verpflichteter, .verwalter, some (kt 2021 7 2)⟩ = some .besteht ∧
    bekanntgabe80b .zustellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) .nein ⟨.verpflichteter, .verwalter, some (kt 2021 7 2)⟩ = some .nichtGeregelt ∧
    bekanntgabeBeide80b (musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) .nein ⟨.verpflichteter, .verwalter, some (kt 2021 7 2)⟩ = some .offen ∧
    bekanntgabe80b .bestellung (musterVerwalter79 .juristischePerson) (kt 2026 7 3) .nein ⟨.verpflichteter, .gesellschafter, none⟩ = some .besteht ∧
    bekanntgabe80b .bestellung (musterVerwalter79 .personengesellschaft) (kt 2026 7 3) .nein ⟨.betroffener, .beteiligter, none⟩ = some .besteht ∧
    bekanntgabe80b .bestellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) .nein ⟨.verpflichteter, .gesellschafter, none⟩ = some .nichtGeregelt := by decide

/-- **§ 80b Abs 2 Z 1 (Angehörige, Organvertreter, Grenzen) und Zustellung am Tag der Bestellung:** Bestellung und Zustellung am 1. Juli 2026. Ein Mandat für einen nahen Angehörigen oder einen Organvertreter, das am 2. Juli 2021 endete: bekanntzugeben; am 1. Juli 2021: `offen`; am 30. Juni 2021: Satz 2 sagt nichts. Ein Mandat für den Verpflichteten, das nach dem Beginn endet, und eines für den betreibenden Gläubiger bis zum Beginn: bekanntzugeben. -/
theorem bekanntgabe80b_z1_grenzen :
    bekanntgabe80b .zustellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 1) .nein ⟨.angehoeriger, .verwalter, some (kt 2021 7 2)⟩ = some .besteht ∧
    bekanntgabe80b .zustellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 1) .nein ⟨.angehoeriger, .verwalter, some (kt 2021 7 1)⟩ = some .offen ∧
    bekanntgabe80b .zustellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 1) .nein ⟨.angehoeriger, .verwalter, some (kt 2021 6 30)⟩ = some .nichtGeregelt ∧
    bekanntgabe80b .zustellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 1) .nein ⟨.organvertreter, .verwalter, some (kt 2021 7 2)⟩ = some .besteht ∧
    bekanntgabe80b .zustellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 1) .nein ⟨.organvertreter, .verwalter, some (kt 2021 7 1)⟩ = some .offen ∧
    bekanntgabe80b .zustellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 1) .nein ⟨.organvertreter, .verwalter, some (kt 2021 6 30)⟩ = some .nichtGeregelt ∧
    bekanntgabe80b .zustellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 1) .nein ⟨.verpflichteter, .verwalter, some (kt 2026 7 5)⟩ = some .besteht ∧
    bekanntgabe80b .zustellung (musterVerwalter79 .natuerlichePerson) (kt 2026 7 1) .nein ⟨.betreibenderGlaeubiger, .verwalter, some (kt 2026 7 1)⟩ = some .besteht := by decide

/-- **§ 80b Abs 4:** Bekanntgegeben und nicht deshalb enthoben: mitzuteilen; sonst nichts. -/
theorem mitteilung80b_beispiele :
    mitteilung80b true false = .besteht ∧ mitteilung80b true true = .nichtGeregelt ∧ mitteilung80b false false = .nichtGeregelt := by decide

/-- **§ 80c Abs 1 Satz 1 (Fristende am Feiertag):** Bestellungsbeschluss zugestellt am 24. November 2026: rechnerisches Ende am 8. Dezember (Feiertag), mit § 126 Abs 2 ZPO am 9. Dezember. Antrag am Tag der Zustellung sowie am 8. und 9. Dezember rechtzeitig, am 10. Dezember ausgeschlossen; ein Antrag eines anderen ist nach Abs 1 nicht geregelt. -/
theorem antrag80c_feiertag :
    antrag80c (argKalender .offen) .verpflichteter (kt 2026 11 24) (kt 2026 11 24) = .besteht ∧
    antrag80c (argKalender .offen) .betreibenderGlaeubiger (kt 2026 11 24) (kt 2026 12 8) = .besteht ∧
    antrag80c (argKalender .offen) .verpflichteter (kt 2026 11 24) (kt 2026 12 9) = .besteht ∧
    antrag80c (argKalender .offen) .verpflichteter (kt 2026 11 24) (kt 2026 12 10) = .ausgeschlossen ∧
    antrag80c (argKalender .offen) .sonstiger (kt 2026 11 24) (kt 2026 11 25) = .nichtGeregelt ∧
    begruendung80c .verpflichteter = .besteht ∧ begruendung80c .sonstiger = .nichtGeregelt := by decide +kernel

/-- **§ 80c Abs 1 Satz 1, Ende an einem Werktag:** Beschluss zugestellt am Mittwoch, 25. 11. 2026: Antrag am 9. 12. rechtzeitig, am 10. 12. ausgeschlossen. Bindet die Länge der Frist. -/
theorem antrag80c_werktag :
    antrag80c (argKalender .offen) .verpflichteter (kt 2026 11 25) (kt 2026 12 9) = .besteht ∧
    antrag80c (argKalender .offen) .verpflichteter (kt 2026 11 25) (kt 2026 12 10) = .ausgeschlossen := by decide +kernel

/-- **§ 79 Abs 2 und § 80c Abs 1, Ende am Karfreitag:** Auftrag am 6. 3. 2026 (28 Tage) oder Bestellung zugestellt am 20. 3. 2026 (14 Tage): rechnerisches Ende am Karfreitag, 3. 4. 2026, als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. Am 7. 4. hält das erweiterte Paket seinen Umfang, der Antrag ist rechtzeitig. -/
theorem fristen79_80c_karfreitag :
    umfang79 .rechtsprechung (argKalender .offen) (kt 2026 3 6) 28 none (kt 2026 4 7) .anderesBeweglich = .besteht ∧
    antrag80c (argKalender .offen) .verpflichteter (kt 2026 3 20) (kt 2026 4 7) = .besteht := by
  decide +kernel

/-- **Fristen ab Zustellung (für alle Kalender, Zustelltage und Fristen):** Eine Handlung am Tag der Zustellung ist bei einer Verfahrensfrist (`Saeumnis55a.fristEnde56`) stets rechtzeitig.
    * Keine Stelle des Gesetzes; Baustein für § 80c Abs 1 und § 82c Abs 2 Satz 3. -/
theorem zustelltag_rechtzeitig79 (k : Fristkalender) (z : KalenderTag) (n : Nat) :
    (Saeumnis55a.fristEnde56 .verfahren k z n).rechtzeitig z.val.toTag = .ja := by
  have h2 := Grundlagen.Fristende.ende_frueh_nie_frueher .zpo126 k (z.val.toTag + n)
  have hle : z.val.toTag ≤ (Saeumnis55a.fristEnde56 .verfahren k z n).frueh :=
    Nat.le_trans (Nat.le_add_right _ n) h2
  generalize Saeumnis55a.fristEnde56 .verfahren k z n = e at hle ⊢
  cases e <;> simp_all [Ende.rechtzeitig, Ende.frueh, Wertung.ofBool]

/-- **§ 80c Abs 1 Satz 1 (für alle Kalender, Tage und Antragsteller des Abs 1):** Ein Enthebungsantrag am Tag der Zustellung ist rechtzeitig. -/
theorem antrag80c_zustelltag (k : Fristkalender) (a : Antragsteller80c) (h : a ≠ .sonstiger) (z : KalenderTag) :
    antrag80c k a z z = .besteht := by
  cases a <;> simp_all [antrag80c, zustelltag_rechtzeitig79, befugnis]
/-- **§ 80c Abs 2 mit § 80a Abs 4 Satz 2:** Ein wichtiger Grund oder die fehlende Voraussetzung in einem verbundenen Verfahren genügt; ein offener Grund ohne den anderen bleibt offen; ohne beides sagt § 80c nichts. -/
theorem enthebung80c_beispiele :
    enthebung80c .ja .nichtGeregelt = .besteht ∧ enthebung80c .nein (folgeWenn .ja) = .besteht ∧
    enthebung80c .offen .nichtGeregelt = .offen ∧ enthebung80c .nein .offen = .offen ∧
    enthebung80c .offen .besteht = .besteht ∧ enthebung80c .nein .nichtGeregelt = .nichtGeregelt := by decide

/-- **§ 80c Abs 3:** Beim Antrag des Gläubigers sind der Verwalter und der Verpflichtete einzuvernehmen, nicht der Gläubiger selbst; beim Antrag des Verpflichteten der Gläubiger; von Amts wegen sagt Abs 3 nichts; ist die Einvernehmung nicht rechtzeitig möglich, auch nicht. -/
theorem einvernehmung80c_beispiele :
    einvernehmung80c (some .betreibenderGlaeubiger) .verwalter .ja = .besteht ∧
    einvernehmung80c (some .betreibenderGlaeubiger) .verpflichteter .ja = .besteht ∧
    einvernehmung80c (some .betreibenderGlaeubiger) .betreibenderGlaeubiger .ja = .nichtGeregelt ∧
    einvernehmung80c (some .verpflichteter) .betreibenderGlaeubiger .ja = .besteht ∧
    einvernehmung80c (some .verpflichteter) .verpflichteter .ja = .nichtGeregelt ∧
    einvernehmung80c (some .sonstiger) .verwalter .offen = .offen ∧
    einvernehmung80c (some .sonstiger) .verpflichteter .ja = .nichtGeregelt ∧
    einvernehmung80c none .verwalter .ja = .nichtGeregelt ∧
    einvernehmung80c (some .verpflichteter) .verwalter .nein = .nichtGeregelt := by decide

/-- **§ 80c Abs 4:** Nach Enthebung, Ablehnung oder sonstigem Wegfall ist von Amts wegen ein anderer Verwalter zu bestellen; dagegen kein Rekurs (für alle Sichten, `rekurs79_bestellung`). Solange der Verwalter im Amt ist, sagt Abs 4 nichts. -/
theorem neubestellung80c_beispiele :
    neubestellung80c (some .enthoben) = .besteht ∧ neubestellung80c (some .abgelehnt) = .besteht ∧
    neubestellung80c (some .sonst) = .besteht ∧ neubestellung80c none = .nichtGeregelt := by decide

/-- **§ 80d Abs 1 mit § 19 Abs 2 und § 20 Abs 1 (für alle Arten und Wertungen):** Sind zwei verbundene Verfahren erweiterte Exekutionspakete, ist jede Information über eine Art des beweglichen Vermögens auszutauschen, soweit sie von Bedeutung ist; neben einem einfachen Paket nur über dessen Arten (ein Kontoguthaben nicht); ohne Verbindung sagt Abs 1 nichts. -/
theorem information80d_mit_19 (art : Exekutionsart19) (w : Wertung) :
    (Exekutionspaket19.imErweitertenPaket20 art = true → information80d true (.erweitert true) (.erweitert true) art w = folgeWenn w) ∧
    (Exekutionspaket19.imPaket19 art = true → information80d true (.ohneMittel true) (.erweitert true) art w = folgeWenn w) ∧
    information80d true (.ohneMittel true) (.erweitert true) .anderesBeweglich w = .nichtGeregelt ∧
    information80d false (.erweitert true) (.erweitert true) art w = .nichtGeregelt := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro h; simp [information80d, Exekutionspaket19.erfasst19, h]
  · intro h
    have h2 : Exekutionspaket19.imErweitertenPaket20 art = true := by cases art <;> simp_all [Exekutionspaket19.imPaket19, Exekutionspaket19.imErweitertenPaket20]
    simp [information80d, Exekutionspaket19.erfasst19, h, h2]
  · simp [information80d, Exekutionspaket19.erfasst19, Exekutionspaket19.imPaket19]
  · simp [information80d]

/-- **§ 80d Abs 2 (Lesarten):** Ohne Verbindung berechtigt Abs 2 nur bei allgemeiner Lesart zur Einsicht (zusammen `offen`); mit Verbindung in beiden, soweit erforderlich. -/
theorem einsicht80d_lesarten :
    einsichtNach80d .nurVerbunden false .ja = .nichtGeregelt ∧ einsichtNach80d .allgemein false .ja = .besteht ∧
    einsicht80d false .ja = .offen ∧ einsicht80d true .ja = .besteht ∧ einsicht80d true .nein = .nichtGeregelt ∧
    einsicht80d true .offen = .offen := by decide

end AustrianLawLean.EO.Verwalter79
