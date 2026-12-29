import AustrianLawLean.EO.Antraege50
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.JN.Zustaendigkeit
import AustrianLawLean.ZPO.AuslaendischeSchiedssprueche614
import AustrianLawLean.ZPO.AntiSlapp

/-!
# Vollstreckbarerklärung: Bedürfnis, Voraussetzungen, Versagung, Vorrang (§§ 403, 406, 407, 408, 416, 417 EO)

Wann ein im Ausland errichteter Akt eine Vollstreckbarerklärung braucht, wann er für vollstreckbar zu erklären ist, wann die Erklärung zu versagen ist, wann Völker- und Unionsrecht vorgehen und wie Akte supranationaler Organisationen gelten. Zuständigkeit, Verfahren und Wirkung in `Vollstreckbarerklaerungsverfahren409`, der Rekurs in `Vollstreckbarerklaerungsrekurs411`.

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 403 (`NOR40187933`), § 406 (`NOR40187888`), § 407 (`NOR40237141`), § 408 (`NOR40283042`), § 507 (`NOR40283044`), § 416 (`NOR40187898`), § 417 (`NOR40233930`).

Zitierte Normen außerhalb der Fassung: § 2 EO (`NOR40233489`, über `Exekutionstitel1.gleichstellung2`), § 54 Abs 3 EO (über `Antraege50.auslaendisch54`), ZPO § 614 (`NOR40072300`, über `AuslaendischeSchiedssprueche614.massgeblicheRegelung614`), JN § 66 (über `JN.Zustaendigkeit.allgemeineGerichtsstaende`).

Alte Zählung: §§ 403 und 406 entsprechen § 79 EO aF (`NOR40188009`), § 407 dem § 80 aF (`NOR40124511`), § 408 dem § 81 aF (`NOR12038102`), § 416 dem § 86 aF (`NOR40041567`). Durch Wortlautvergleich mit diesen Fassungen (Stand 1. Dezember 2016): §§ 406 bis 408 und 416 sind, bis auf die Paragraphenverweise und einzelne Schreibweisen, unverändert; § 403 ist anders gefasst (§ 79 Abs 1 aF nahm die Titel des § 2 ausdrücklich aus). § 81 aF hatte zuletzt drei Ziffern; die Rechtssätze zu ‚§ 81 Z 4‘ meinen nach den Fundstellen den ordre public (heute Z 3).

Zitate:
* **§ 403 EO:**
  * § 403: „Akte und Urkunden, die im Ausland errichtet wurden (ausländische Exekutionstitel), bedürfen zur Vollstreckung einer Vollstreckbarerklärung im Inland, soweit sie nicht aufgrund einer völkerrechtlichen Vereinbarung oder eines Rechtsakts der Europäischen Union ohne gesonderte Vollstreckbarerklärung zu vollstrecken sind.“
* **§ 406 EO:**
  * § 406: „Akte und Urkunden sind für vollstreckbar zu erklären, wenn die Akte und Urkunden nach den Bestimmungen des Staates, in dem sie errichtet wurden, vollstreckbar sind und die Gegenseitigkeit durch Staatsverträge oder durch Verordnungen verbürgt ist.“
* **§ 407 EO:**
  * § 407 Satz 1: „Einem Antrag auf Vollstreckbarerklärung, der sich auf ein Erkenntnis eines ausländischen Gerichts oder einer sonstigen Behörde, auf einen vor diesen geschlossenen Vergleich oder auf eine ausländische öffentliche Urkunde gründet, ist überdies nur dann stattzugeben:“
  * § 407 Z 1: „wenn die Rechtssache nach Maßgabe der im Inlande über die Zuständigkeit geltenden Bestimmungen im auswärtigen Staate anhängig gemacht werden konnte;“
  * § 407 Z 2: „wenn die Ladung oder Verfügung, durch die das Verfahren vor dem auswärtigen Gericht oder der auswärtigen Behörde eingeleitet wurde, der Person, wider welche Exekution geführt werden soll, entweder in dem betreffenden auswärtigen Gebiete oder mittels Gewährung der Rechtshilfe in einem anderen Staatsgebiete oder im Inlande nach den für die Zustellung von Klagen geltenden Vorschriften zugestellt wurde;“
  * § 407 Z 3: „wenn das Erkenntnis gemäß dem darüber vorliegenden Zeugnisse der ausländischen Gerichts- oder sonstigen Behörde nach dem für letztere geltenden Rechte einem die Vollstreckbarkeit hemmenden Rechtszuge nicht mehr unterliegt.“
* **§ 408 EO:**
  * § 408 Satz 1: „Die Vollstreckbarerklärung ist ungeachtet des Vorhandenseins der in §§ 406 und 407 angeführten Bedingungen zu versagen:“
  * § 408 Z 1: „wenn es dem Antragsgegner wegen einer Unregelmäßigkeit des Verfahrens nicht möglich war, sich an dem vor dem ausländischen Gericht oder der ausländischen Behörde stattfindenden Verfahren zu beteiligen;“
  * § 408 Z 2: „wenn durch die Vollstreckbarerklärung eine Handlung erzwungen werden soll, die nach dem Recht des Inlands entweder überhaupt unerlaubt oder nicht erzwingbar ist;“
  * § 408 Z 3: „wenn durch die Vollstreckbarerklärung ein Rechtsverhältnis zur Anerkennung oder ein Anspruch zur Verwirklichung gelangen soll, dem durch das inländische Gesetz im Inland aus Rücksichten der öffentlichen Ordnung oder der Sittlichkeit die Gültigkeit oder Klagbarkeit versagt ist;“
  * § 408 Z 4 (Exekutionstitel nach dem 23. Dezember 2026): „wenn durch die Vollstreckbarerklärung eine Entscheidung aus einem Verfahren gegen öffentliche Beteiligung durchgesetzt werden soll und nach inländischem Recht die dem Verfahren zugrundeliegende Klage als offensichtlich unbegründet oder die Klageerhebung als missbräuchlich anzusehen ist.“
* **§ 507 EO:**
  * § 507 Abs 1 Satz 1: „§ 408 Z 3 und 4 sowie § 480 Abs. 1 und 2 in der Fassung der Anti-SLAPP-Richtlinie-Umsetzungsnovelle, BGBl. I Nr. 110/2026, tritt mit Ablauf des Tages der Kundmachung in Kraft.“
  * § 507 Abs 1 Satz 2: „§ 408 Z 4 ist anzuwenden, wenn der zu vollstreckende Exekutionstitel nach Ablauf des Tages der Kundmachung erlassen wurde.“
  * § 507 Abs 2: „Mit der Anti-SLAPP-Richtlinie-Umsetzungsnovelle – ASRUN, BGBl. I Nr. 110/2026, wird die Richtlinie (EU) 2024/1069 über den Schutz von Personen, die sich öffentlich beteiligen, vor offensichtlich unbegründeten Klagen oder missbräuchlichen Gerichtsverfahren („strategische Klagen gegen öffentliche Beteiligung“), ABl. Nr. L 2024/1069 vom 16. April 2024 umgesetzt.“
* **§ 416 EO:**
  * § 416 Abs 1: „Die vorstehenden Bestimmungen sind nicht anzuwenden, soweit nach Völkerrecht oder in Rechtsakten der Europäischen Union anderes bestimmt ist.“
  * § 416 Abs 2: „Ist zur Vollstreckbarerklärung eines ausländischen Titels auf Grund besonderer Vorschriften eine andere Behörde als das nach § 409 zuständige Gericht berufen, so sind von den Bestimmungen des Zweiten Abschnitts § 412 Abs. 2 und § 413 anzuwenden.“
* **§ 417 EO:**
  * § 417: „Akte und Urkunden supranationaler Organisationen, denen Österreich angehört, sind, unabhängig davon, ob sie im Inland oder im Ausland errichtet worden sind, ausländischen Akten und Urkunden gleichgestellt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz, mit Text, erste 10 Treffer: heutige Zählung § 403 (3 Treffer), § 406 (1), § 407 (0), § 408 (2), § 416 (3), § 417 (0); alte Zählung § 79 (68 Treffer), § 80 (15), § 81 (34), § 86 (4). Von §§ 79 bis 81 sind nur die ersten zehn gelesen; es kann weitere, auch abweichende Rechtssätze geben. Rechtssätze dieser Listen, die Zuständigkeit, Verfahren oder Rekurs betreffen, stehen in den beiden anderen Modulen. Nicht abgefragt: VwGH und VfGH.

* §§ 403, 416, OGH **RS0121017** (`ECLI:AT:OGH0002:2006:RS0121017`, 3Ob211/05h; 3Ob214/06a; 3Ob154/10h; 3Ob69/11k; 3Ob232/14k; 3Ob91/19g; 3Ob198/20v; 2021-01-20): »Das in den §§ 79 ff EO geregelte Verfahren zur Vollstreckbarerklärung und Anerkennung von Akten und Urkunden, die im Ausland errichtet wurden, ist durch zwischenstaatliche Vereinbarungen, die aufgrund der Subsidiaritätsklausel des § 86 EO Vorrang genießen, überlagert. Maßgebend sind somit die in diesen zwischenstaatlichen Vereinbarungen festgelegten Anerkennungs- und Versagungsgründe.« Einordnung: Zur alten Zählung (§§ 79 ff, § 86 aF, heute §§ 403 ff, 416). Ergänzt `anwendung416`: Gehen zwischenstaatliche Vereinbarungen vor, sind deren Anerkennungs- und Versagungsgründe maßgebend; die Gründe des § 408 gelten dann nicht (Ergebnis dort ‚nicht geregelt‘).
* § 416, OGH **RS0119480** (`ECLI:AT:OGH0002:2004:RS0119480`, 3Ob189/04x; 3Ob23/05m; 3Ob209/05i; 3Ob233/06w; 3Ob248/11h; 3Ob91/19g; 2019-08-29): »Der im § 86 EO idFd EO-Novelle 2000 angeordnete Vorrang der Rechtsakte der Europäischen Union vor den Bestimmungen der §§ 79 ff EO gilt auch für das Verfahrensrecht.« Einordnung: Zu § 86 aF. Der Vorrang gilt auch für das Verfahrensrecht; `anwendung416` rechnet daher für jede Bestimmung gleich, ohne nach Verfahrens- und Sachrecht zu trennen.
* § 416, OGH **RS0118556** (`ECLI:AT:OGH0002:2003:RS0118556`, 3Ob93/03b; 3Ob91/19g; 2019-08-29): »Der in § 86 EO genannte Vorrang bezieht sich nicht nur auf die Voraussetzungen der Vollstreckbarerklärung und die Versagungsgründe, sondern auch auf die Verfahrensvorschriften. Das LGVÜ (ebenso das EuGVÜ), das im zweiten Abschnitt die Vollstreckung von Entscheidungen aus anderen Vertragsstaaten regelt, geht somit den entsprechenden innerstaatlichen Vorschriften der §§ 79 ff EO vor.« Einordnung: Zu § 86 aF. Wie RS0119480, für LGVÜ und EuGVÜ (beide nicht gelesen und nicht modelliert).
* § 416, LG für ZRS Graz **RGZ0000028** (`ECLI:AT:LG00638:2008:RGZ0000028`, 4R268/08y; 2008-11-12; Gericht zweiter Instanz, nicht bindend): »Der Verlustschein infolge Pfändung (Art 149 SchKG) ist keine vollstreckbare öffentliche Urkunde, die im Sinn des Art 50 LGVÜ in Österreich für vollstreckbar erklärt werden könnte; er ist auch keine Entscheidung im Sinn des Art 25 LGVÜ« Einordnung: Zu § 86 aF (LG für ZRS Graz): Anwendung von Art 25 und 50 LGVÜ auf den schweizerischen Verlustschein; Staatsvertragsrecht, nicht modelliert.
* § 406, OGH **RS0132633** (`ECLI:AT:OGH0002:2019:RS0132633`, 4Ob230/18d; 2019-04-25): »Die Anerkennung der Tatbestandswirkung einer fremden Entscheidung richtet sich nach dem anwendbaren Sachrecht.« Einordnung: Die Tatbestandswirkung einer fremden Entscheidung richtet sich nach dem Sachrecht; sie ist keine Vollstreckbarerklärung. Nicht einschlägig, nicht modelliert.
* § 406, OGH **RS0002322** (`ECLI:AT:OGH0002:1976:RS0002322`, 3Ob12/76; 1Nd502/85; 1Ob2095/96m; 4Ob230/18d; 2Ob25/26d; 2026-04-28): »Fehlt es an der gem § 79 EO erforderlichen Verbürgung der Gegenseitigkeit, so rechtfertigt sebst der etwaige Nachweis, daß österrische Exekutionstitel in anderen Staat vollstreckt werden, nicht eine Exekutionsbewilligung im Inland.« Einordnung: Alte Zählung (§ 79 aF, wortgleich mit § 406). Tatsächliche Vollstreckung im anderen Staat ersetzt die Verbürgung nicht: `verbuergt406` gibt für die tatsächliche Übung `nein`, und `bedingungen406` führt dann zur Versagung.
* § 406, OGH **RS0002320** (`ECLI:AT:OGH0002:1985:RS0002320`, 1Nd502/85; 7Nd509/86; 10Nc6/22x; 9Nc8/22h; 10Nc24/22v; 8Nc51/22z; 5Nc22/23i; 2023-11-02): »Urteile eines ‘unteren‘ britischen Gerichtes sind in Österreich nicht vollstreckbar; bei gegebener inländischer Gerichtsbarkeit kann daher ein inländisches Gericht ordiniert werden, will dem Kläger die Rechtsverfolgung in Großbritannien nicht zumutbar ist.« Einordnung: Alte Zählung; Ordination nach § 28 JN bei nicht vollstreckbarem britischem Urteil. Zuständigkeit, nicht modelliert.
* § 406, OGH **RS0002303** (`ECLI:AT:OGH0002:1964:RS0002303`, 3Ob113/64; 3Ob40/65; 4Ob92/88; 3Ob162/93; 6Ob81/13z; 2013-05-08): »Auf einstweilige Verfügungen ist der Vollstreckungsvertrag zwischen Österreich und der Schweiz nicht anwendbar.« Einordnung: Alte Zählung; Reichweite eines bestimmten Vollstreckungsvertrags (Schweiz) für einstweilige Verfügungen. Staatsvertrag nicht modelliert.
* § 406, OGH **RS0128794** (`ECLI:AT:OGH0002:2013:RS0128794`, 10Ob45/12h; 2013-01-29): »Haben die ausländischen Behörden nicht bereits alle erforderlichen Maßnahmen zum Wohl und Schutz der betroffenen Person gesetzt, stellt sich aber die Frage nicht, ob ein Festhalten am Erfordernis der Gegenseitigkeit als Voraussetzung der Anerkennungsfähigkeit dem Wohl der Betroffenen abträglich sein könnte.« Einordnung: Alte Zählung; Gegenseitigkeit im Pflegschafts- und Sachwalterrecht (§ 79 Abs 2 aF mit § 273 ABGB). Sagt nur, dass sich die Frage nach dem Wohl dort nicht stellt; nicht modelliert.
* § 406, OGH **RS0111346** (`ECLI:AT:OGH0002:1998:RS0111346`, 6Ob24/98t; 5Ob131/02d; 1Ob21/04a; 10Ob45/12h; 2013-01-29): »Die sonst erforderliche Gegenseitigkeit (§ 79 EO, der Akten und Urkunden erfasst) ist für die Anerkennung von Entscheidungen, die den Personenstand betreffen, nicht notwendig. Waren beide Prozessparteien ausschließlich Angehörige des Entscheidungsstaates, sind lediglich die positiven Anerkennungsvoraussetzungen des § 80 EO und das Fehlen von Versagungsgründen des § 81 EO zu prüfen.« Einordnung: Alte Zählung: Für die Anerkennung von Entscheidungen über den Personenstand ist die Gegenseitigkeit nicht nötig. Sie betrifft keine Vollstreckbarerklärung und keine vermögensrechtliche Angelegenheit (§ 415 Z 2); dieses Modul rechnet die Vollstreckbarerklärung. Nicht modelliert.
* § 406, OGH **RS0119284** (`ECLI:AT:OGH0002:2004:RS0119284`, 3Ob22/04p; 2004-06-29): »Durch die bloße Antragstellung auf Verfügung der Nichtvollstreckung gemäß Art 260 des chinesischen Zivilprozessgesetzes tritt keine hemmende Wirkung hinsichtlich der Vollstreckbarkeit des chinesischen Schiedsspruches ein.« Einordnung: Alte Zählung: Der bloße Antrag auf Nichtvollstreckung nach chinesischem Recht hemmt die Vollstreckbarkeit nicht. Einzelfall zur Eingabe ‚vollstreckbar im Ursprungsstaat‘.
* § 406, LG Feldkirch **RFE0100038** (`ECLI:AT:LG00929:2017:RFE0100038`, 1R58/17p; 2017-03-28; Gericht zweiter Instanz, nicht bindend): »Bei einem Ersuchen eines anderen Mitgliedstaates um Vollstreckung von Abgabenansprüchen genügt der auf elektronischem Weg übermittelte einheitliche Vollstreckungstitel, der in Österreich weder durch einen besonderen Akt anerkannt noch ergänzt oder ersetzt werden muss. Vollstreckungsbehörde ist das zuständige Finanzamt. Die Bezeichnung des Rechtsträgers, für den es einschreitet, ist erst in einem allfälligen Rechtsmittelverfahren erforderlich.« Einordnung: Alte Zählung (LG Feldkirch): Vollstreckungsamtshilfe in Abgabensachen ohne Anerkennung; Sonderrecht, nicht modelliert.
* § 406, LG für ZRS Wien **RWZ0000225** (`ECLI:AT:LG00003:2022:RWZ0000225`, 46R25/22z; 2022-04-20; Gericht zweiter Instanz, nicht bindend): »Wurde das erweiterte Exekutionspaket bewilligt und kein Kostenvorschuss erlegt, ist die Exekution auf das einfache Exekutionspaket einzuschränken.« Einordnung: Alte Zählung (LG für ZRS Wien): Einschränkung des Exekutionspakets mangels Kostenvorschusses; betrifft die Vollstreckbarerklärung nicht.
* § 406, OGH **RS0002264** (`ECLI:AT:OGH0002:1932:RS0002264`, 3Ob169/32; 6Ob46/72; 3Ob47/89; 3Ob58/16z; 2016-06-14): »Ein von einem ausländischen Gerichte erlassenes Leistungsverbot an den Drittschuldner, der im Inlande seinen Sitz hat, ist auch, wenn es durch das inländische Gericht zugestellt worden ist, für den österreichischen Rechtsbereich nicht wirksam.« Einordnung: Alte Zählung: ausländisches Leistungsverbot an einen inländischen Drittschuldner ist unwirksam. Betrifft keine Vollstreckbarerklärung; nicht modelliert.
* § 407 Z 1, OGH **RS0002369** (`ECLI:AT:OGH0002:1986:RS0002369`, 3Ob107/86; 1Ob21/04a; 7Ob199/06z; 3Ob229/06g; 8Ob18/08t; 2Ob238/13h; 7Ob142/15f; 1Ob21/17w; 6Ob7/20b; 6Ob11/22v; 8Ob112/22m; 3Ob71/26a; 2026-06-23): »Ist die ‘österreichische Jurisdiktionsformel‘ anzuwenden, wird die Zuständigkeit der Behörden des Erststaates unter Anwendung des österreichischen Rechts geprüft; wird von Österreich nicht die ausschließliche inländische Gerichtsbarkeit beansprucht, ist zu prüfen, ob irgendeine Gerichtsbehörde des anderen Staates, also nicht unbedingt das erkennende Gericht, nach irgendeinem österreichischen Zuständigkeitstatbestand abstrakt zuständig geworden wäre. Es kommt nicht darauf an, ob die Klage bei einer Gerichtsbehörde des anderen Staates nach dessen Recht anhängig gemacht werden konnte.« Einordnung: Alte Zählung (§ 80 Z 1 aF, wortgleich). Grundlage von `z1_407`: abstrakt irgendeine Behörde des Erststaats nach österreichischem Zuständigkeitsrecht; ausgeschlossen, wenn Österreich ausschließliche Gerichtsbarkeit beansprucht.
* § 407 Z 2, OGH **RS0121592** (`ECLI:AT:OGH0002:2006:RS0121592`, 3Ob229/06g; 2006-11-30): »1. Ein ausländisches Gericht (in casu: ein Berufungsgericht in Florida, USA) hat bei einer Postzustellung an einen in Österreich aufhältigen, österreichischen Beklagten oder Antragsgegner den übermittelten fremdsprachigen Gerichtsstücken Übersetzungen in die deutsche Sprache anzuschließen. Wenn dies nicht geschah, ist die Vollstreckbarerklärung des ausländischen Exekutionstitels zu versagen (§ 81 Z1 EO). 2. Trotz Vorliegens eines Abweisungsgrundes nach §80 Z2 EO (Fehlen der Eigenhandzustellung der verfahrenseinleitenden Ladung oder Verfügung) oder eines Versagungsgrundes nach §81 Z 1 EO (wegen fehlender Übersetzungen der fremdsprachigen Gerichtsstücke) kann der ausländische Exekutionstitel für vollstreckbar erklärt werden, wenn sich der betroffene Beklagte oder Antragsgegner in das ausländische Verfahren eingelassen hat. Darunter ist nach den Umständen des Einzelfalls ein Verhalten zu verstehen, aus dem seine Bereitschaft zur Einlassung in die Sache hervorgeht. 3. Für Unterhaltstitel eines US-Gerichts in Florida ist die Gegenseitigkeit iSd §79 Abs2 EO verbürgt.« Einordnung: Alte Zählung. Zustellungsmangel und fehlende Übersetzung schaden nicht, wenn sich der Beklagte eingelassen hat: Spannung oben (`z2_407`, `z1_408`). Die Gegenseitigkeit mit Florida ist eine Tatsache, nicht modelliert.
* § 407 Z 3, OGH **RS0002373** (`ECLI:AT:OGH0002:1987:RS0002373`, 3Ob72/86; 1987-01-28): »Ob eine in Großbritannien ergangene Entscheidung im Sinne des § 411 ZPO rechtskräftig geworden ist, ist bei der Exekutionsbewilligung nicht zu prüfen, da der Begriff der (formellen) Rechtskraft dem englischen Prozeßrecht fremd ist.« Einordnung: Alte Zählung (§ 80 Z 3 aF): Rechtskraft nach § 411 ZPO ist nicht zu prüfen. Im Einklang mit dem Wortlaut der Z 3 (nur der hemmende Rechtszug); `z3_407` fragt nicht nach Rechtskraft.
* § 408 Z 3, OGH **RS0002409** (`ECLI:AT:OGH0002:1983:RS0002409`, 3Ob185/82; 3Ob89/85; 3Ob79/89; 3Ob84/01a; 3Ob251/02m; 3Ob73/04p; 3Ob221/04b; 3Ob229/06g; 3Ob233/06w; 3Ob154/10h; 3Ob198/10d; 3Ob65/11x; 3Ob46/13f; 3Ob123/15g; 3Ob208/15g; 3Ob10/17t; 3Ob153/18y; 3Ob251/18k; 3Ob182/19i; 3Nc2/22g; 3Ob80/22v; 2022-09-08): »Der in § 81 Z 4 EO und Art V Abs 2 lit b des Übereinkommens über die Anerkennung und Vollstreckung ausländischer Schiedssprüche, BGBl 1961/200, aufgenommene Vorbehalt des ordre public ist nur dort anzuwenden, wo die Vollstreckung des ausländischen Titels mit der inländischen Rechtsordnung völlig unvereinbar ist und darf keinesfalls dazu führen, eine Überprüfung des ausländischen Titels in tatsächlicher oder rechtlicher Beziehung von Grund auf durchzuführen.« Einordnung: Zu § 81 Z 4 aF (in der zuletzt geltenden Fassung des § 81 ist der ordre public Z 3, heute § 408 Z 3; Wortlaut der Z 3 unverändert). Spannung oben (`z3_408`).
* § 408 Z 3, OGH **RS0002402** (`ECLI:AT:OGH0002:1985:RS0002402`, 3Ob89/85; 3Ob93/87; 3Ob88/89; 3Ob126/89; 3Ob37/90; 3Ob205/93; 3Ob211/05h; 3Ob38/11a; 3Ob154/10h; 3Ob65/11x; 3Ob46/13f; 3Ob208/15g; 3Ob10/17t; 3Ob251/18k; 2019-02-20): »Nach herrschender Auffassung handelt es sich bei der Sonderregelung des § 81 Z 4 EO um eine Ausnahmeregel, von der nur sparsamster Gebrauch gemacht werden darf. Eine Vollstreckung ist nur zu versagen, wenn dem Exekutionstitel mit der inländischen Rechtsordnung vollkommen unvereinbare ausländische Rechtsgedanken zu Grunde liegen und daher die Vollstreckbarkeit des ausländischen Titels mit der inländischen Rechtsordnung völlig unvereinbar ist.« Einordnung: Zu § 81 Z 4 aF. Wie RS0002409 (völlig unvereinbar), ‚sparsamster Gebrauch‘; in `z3_408` mitgerechnet.
* § 408 Z 3, OGH **RS0109633** (`ECLI:AT:OGH0002:1998:RS0109633`, 3Ob115/95; 2Ob22/14w; 2015-02-18): »Art 85 und Art 86 EG-V gehören zu den tragenden Grundsätzen. Ein Verstoß gegen diese Regelungen bedeutet auch eine Verletzung des österreichischen ordre public. Kombinierte Know-how-Verträge und Warenzeichenlizenzverträge (Abfüllvertrag) fallen aber nicht darunter.« Einordnung: Zu § 81 Z 3 und 4 aF: Verstoß gegen das EG-Wettbewerbsrecht verletzt den ordre public. Einzelfall zur Eingabe ‚völlig unvereinbar‘; Unionsrecht nicht gelesen.
* § 408 Z 3, OGH **RS0133586** (`ECLI:AT:OGH0002:2021:RS0133586`, 3Ob2/21x; 2021-03-24): »Die Ablehnung der Vollstreckbarerklärung eines ausländischen Titels wegen des Verstoßes einer anderen, im Vorfeld ergangenen Entscheidung gegen den ordre public setzt jedenfalls voraus, dass jene Entscheidung, deren Vollstreckbarerklärung abgelehnt wird, unmittelbare Folge der vorhergehenden ordre public widrigen (Aufhebungs-) Entscheidung ist.« Einordnung: Zum geltenden § 408: Verstoß einer Vorentscheidung nur bei unmittelbarer Folge (`z3Ursache408`, notwendige Bedingung).
* § 408 Z 3, OGH **RS0119803** (`ECLI:AT:OGH0002:2005:RS0119803`, 3Ob221/04b; 2005-01-26): »Grundsätzlich ist es zulässig, einen ausländischen Schiedsspruch nur teilweise für vollstreckbar zu erklären (vgl dazu 3Ob2372/96m). Eine derartige Teilbarkeit kann aber nur dann in Betracht kommen, wenn der ausländische Schiedsspruch, der eine einheitliche Rechtsfolge mit mindestens teilweise ordre public-widrigem Inhalt ausspricht, selbst genügend Anhaltspunkte für eine sichere Aufspaltung in hinzunehmende und für die inländische Rechtsordnung schlechthin unverträgliche Rechtsfolgen enthält (Hier: Vollstreckbarkeit des zugesprochenen Kapitals und Ablehnung der Vollstreckbarkeit der zugesprochenen Zinsen).« Einordnung: Alte Zählung; teilweise Vollstreckbarerklärung eines Schiedsspruchs nur bei sicherer Aufspaltung (`teilweise408`).
* § 408 Z 1, OGH **RS0125459** (`ECLI:AT:OGH0002:2009:RS0125459`, 3Ob161/09m; 2009-09-30): »Der im angloamerikanischen Rechtskreis vorgesehene Ausschluss einer Partei vom weiteren Verfahren wegen ‚contempt of court‘ (hier nach kanadischem Verfahrensrecht wegen Nichterlags einer aufgetragenen Sicherheitsleistung) kann dem verfahrensrechtlichen ordre public (§ 81 Z 1 EO) zuwiderlaufen, dies aber nicht, wenn der Partei eine rechtliche Möglichkeit offen stand, eine Abänderung des Verfahrensausschlusses zu erreichen.« Einordnung: Alte Zählung (§ 81 Z 1 aF, wortgleich mit § 408 Z 1): Ausschluss wegen ‚contempt of court‘ kann den verfahrensrechtlichen ordre public verletzen, nicht aber bei Abänderungsmöglichkeit (`contempt408`).
* § 408 Z 1, OGH **RS0125460** (`ECLI:AT:OGH0002:2009:RS0125460`, 3Ob161/09m; 2009-09-30): »Unter den Begriff Unregelmäßigkeit des Verfahrens iSd § 81 Z 1 EO fällt eine Verletzung des österreichischen verfahrensrechtlichen ordre public durch eine ausländische Verfahrensordnung.« Einordnung: Alte Zählung: Unregelmäßigkeit des Verfahrens umfasst die Verletzung des verfahrensrechtlichen ordre public. Gehört zur Eingabe ‚Unregelmäßigkeit‘.
* § 408 Z 1, OGH **RS0127033** (`ECLI:AT:OGH0002:2011:RS0127033`, 3Ob198/10d; 2011-06-09): »Da die Frage, ob die Teilnichtigkeit einer Konkurrenzklausel hinsichtlich eines ein Jahr übersteigenden Zeitraums eine absolute Nichtigkeit ist, die von Amts wegen wahrzunehmen wäre, im Titelverfahren zu klären ist, ist sie vom Exekutionsgericht nicht zu überprüfen.« Einordnung: Alte Zählung (§ 81 aF): Teilnichtigkeit einer Konkurrenzklausel ist im Titelverfahren zu klären. Betrifft einen inländischen Titel (§ 7); nicht einschlägig.
* § 408, OGH **RS0128008** (`ECLI:AT:OGH0002:2012:RS0128008`, 3Ob18/12m; 2012-07-11): »Als Gründe für die Verweigerung der Vollstreckbarerklärung dürfen nur Umstände herangezogen werden, die nicht bloß derzeit ein inländisches Exekutionsverfahren ausschließen, sondern auch in die Zukunft wirken.« Einordnung: Alte Zählung: Gründe müssen in die Zukunft wirken. Spannung oben (`grundWirkt408`).
* § 408, OGH **RS0119161** (`ECLI:AT:OGH0002:2004:RS0119161`, 3Ob70/04x; 3Ob157/06v; 3Ob18/12m; 2012-07-11): »Die Eröffnung des Konkurses über das Vermögen des aufgrund eines ausländischen Titels (in casu: britischer Schiedsspruch) zu einer Leistung Verpflichteten steht der Vollstreckbarerklärung des ausländischen Titels nach § 79 EO nicht entgegen.« Einordnung: Alte Zählung: Konkurs über den Verpflichteten ist kein Versagungsgrund (`einwand408`).
* § 408, OGH **RS0001258** (`ECLI:AT:OGH0002:1974:RS0001258`, 3Ob130/74; 3Ob149/13b; 2013-10-29): »Die Einrede der Verjährung kann die Exekutionsbewilligung auf Grund eines ausländischen Exekutionstitels nicht verhindern, weil dieser Einwand nach den Bestimmungen des österreichischen Exekutionsrechtes - verfahrensrechtlich sind die österreichischen Bestimmungen maßgebend - nur mit Klage gemäß § 35 EO geltend gemacht werden.« Einordnung: Alte Zählung: Verjährung nur mit Klage nach § 35 EO (`einwand408`).
* § 408, OGH **RS0118555** (`ECLI:AT:OGH0002:2003:RS0118555`, 3Ob93/03b; 3Ob149/13b; 3Ob30/18k; 2018-06-27): »Der Antragsgegner kann Oppositionsgründe, die nicht zugleich (auch) konventionskonforme Versagungsgründe sind, nicht mit Rekurs gegen die Vollstreckbarerklärung eines ausländischen Titels, sondern nur mit Oppositionsklage geltend machen. (Hier: Zahlung nach Ergehen des Titels.)« Einordnung: Alte Zählung (LGVÜ, EuGVÜ, § 84 Abs 2 Z 2 aF): Oppositionsgründe nur mit Klage, außer sie sind zugleich Versagungsgründe des Übereinkommens (`einwand408`).
* § 408, OGH **RS0116739** (`ECLI:AT:OGH0002:2002:RS0116739`, 3Ob20/02s; 3Ob93/03b; 3Ob149/13b; 3Ob115/15f; 3Ob11/16p; 3Ob30/18k; 2018-06-27): »Im Vollstreckbarerklärungsverfahren können vor dem Gericht des Vollstreckungsstaats Gründe, auf Grund derer der Unterhaltsanspruch nachträglich erloschen sein oder sich vermindert haben soll, nicht mit dem Rechtsbehelf des Art 36 EuGVÜ geltend gemacht werden.« Einordnung: Alte Zählung: Erlöschen des Unterhaltsanspruchs ist nicht mit dem Rechtsbehelf des Art 36 EuGVÜ geltend zu machen. Staatsvertragsrecht (nicht gelesen); dieselbe Linie wie RS0118555.

## Spannungen

### Zustellungsmängel und Einlassung
**Art:** Einschränkung

**Wortlaut:** § 408 Z 1 EO (`NOR40283042`): „wenn es dem Antragsgegner wegen einer Unregelmäßigkeit des Verfahrens nicht möglich war, sich an dem vor dem ausländischen Gericht oder der ausländischen Behörde stattfindenden Verfahren zu beteiligen;“

**Rechtsprechung:** OGH RS0121592, 3Ob229/06g, 2006-11-30: »kann der ausländische Exekutionstitel für vollstreckbar erklärt werden, wenn sich der betroffene Beklagte oder Antragsgegner in das ausländische Verfahren eingelassen hat.«

**Modell:** `z2_407` und `z1_408` je Sicht: nach der Rechtsprechung heilt die Einlassung den Mangel der Zustellung und der Übersetzung. Für andere Unregelmäßigkeiten sagt der Rechtssatz nichts; wer etwa nach Einlassung vom Verfahren ausgeschlossen wurde (RS0125459), verliert den Versagungsgrund nicht schon deshalb.

### Nur in die Zukunft wirkende Gründe
**Art:** Einschränkung

**Wortlaut:** § 408 Satz 1 EO (`NOR40283042`): „Die Vollstreckbarerklärung ist ungeachtet des Vorhandenseins der in §§ 406 und 407 angeführten Bedingungen zu versagen:“

**Rechtsprechung:** OGH RS0128008, 3Ob18/12m, 2012-07-11: »Als Gründe für die Verweigerung der Vollstreckbarerklärung dürfen nur Umstände herangezogen werden, die nicht bloß derzeit ein inländisches Exekutionsverfahren ausschließen, sondern auch in die Zukunft wirken.«

**Modell:** `grundWirkt408` je Sicht, von `versagung408` für jeden der drei Gründe benutzt.

### Ordre public nur bei völliger Unvereinbarkeit
**Art:** Einschränkung

**Wortlaut:** § 408 Z 3 EO (`NOR40283042`): „aus Rücksichten der öffentlichen Ordnung oder der Sittlichkeit die Gültigkeit oder Klagbarkeit versagt ist“

**Rechtsprechung:** OGH RS0002409, 3Ob185/82 und weitere, zuletzt 2022-09-08: »ist nur dort anzuwenden, wo die Vollstreckung des ausländischen Titels mit der inländischen Rechtsordnung völlig unvereinbar ist«

**Modell:** `z3_408` je Sicht: nach der Rechtsprechung ist die völlige Unvereinbarkeit eine zusätzliche notwendige Bedingung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 406 ordnet ‚wenn‘ an; dass die beiden Voraussetzungen auch notwendig sind, folgt aus § 407 (‚überdies nur dann‘) und RS0002322 (Gegenseitigkeit).
* § 407 nennt Erkenntnis, Vergleich und Urkunde in einem Satz, die Z 1 bis 3 passen aber nach ihrem Gegenstand nicht alle auf Vergleich und Urkunde (Z 3 spricht vom Erkenntnis, Z 1 und 2 von einer Rechtssache und einem eingeleiteten Verfahren). `Lesart407` rechnet beide Auslegungen.
* In § 407 Z 2 ist nicht sicher, ob ‚nach den für die Zustellung von Klagen geltenden Vorschriften‘ nur zum Inland oder zu allen drei Wegen gehört; das Modell liest sie beim Inland (bei den anderen Wegen ist es die Eingabe des Weges selbst).

## Befunde

* Für jeden staatlichen Ort und jeden Akt stimmt `bedarf403` mit `Antraege50.auslaendisch54` überein (`bedarf403_wie_54`); braucht der Akt eine Vollstreckbarerklärung, ist er nach `Exekutionstitel1.exekutionstitel2` kein Exekutionstitel (`bedarf403_kein_titel`).
* Die Versagungsgründe gehen den §§ 406 und 407 vor: Liegt ein Grund vor, ist die Erklärung in allen Fällen ausgeschlossen (`stattgabe408_vorrang`).
* Nicht vom Wortlaut des § 408 erfasste Einwände (Verjährung, Konkurs, Oppositionsgründe) sind nach der Rechtsprechung im Verfahren über die Vollstreckbarerklärung kein Versagungsgrund (`einwand408`).

**Annahme (Übergangsrecht):** Im Jahr 2021 im Wortlaut geändert wurden nur § 417 (Gesamtreform, ab 1. Juli 2021) und § 407 (BGBl. I Nr. 147/2021, ab 27. Juli 2021); für § 417 ist angenommen, dass der Exekutionsantrag nach dem 30. Juni 2021 bei Gericht eingelangt ist (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für § 407 nennt § 502 keinen Tag; angenommen ist, dass der Antrag auf Vollstreckbarerklärung seit dem 27. Juli 2021 gestellt wird, dem Beginn der geltenden Fassung im RIS. Die übrigen gelten seit 2. Jänner 2017 (§ 498 Abs 2 EO); gefragt ist nach einem Tag danach.

**Annahmen:** Die Urheber eines Akts sind entweder staatlich (mit dem Ort nach `Exekutionstitel1.Ort2`) oder eine supranationale Organisation. Ob eine Vereinbarung oder ein EU-Rechtsakt gilt und anderes bestimmt, ob Österreich der Organisation angehört, ob der Akt im Ursprungsstaat vollstreckbar ist und ob die Gegenseitigkeit verbürgt ist, sind Eingaben. Ein Antrag auf Vollstreckbarerklärung ohne Erkenntnis, Vergleich oder öffentliche Urkunde (etwa ein Schiedsspruch) fällt nicht unter § 407.

## Mutationstest

Lauf am 22. Dezember 2026 (`-j 1`, Verzeichnis `~/scratch/mut/eo/Vollstreckbarerklaerung403/`): 79 Mutanten, 73 gültig, 58 getötet, 15 überlebt, 6 ungültig (Fehler in einer Definition). Alle Überlebenden sind gleichwertig: vierzehnmal werden die Argumente von `Wertung.und` oder `Wertung.oder` getauscht (auch in `entscheidung406` die Reihenfolge von Z 2 und Z 3 in `versagung408`), die kommutativ sind; einmal prüft `bedingungen407` für Z 1 die Ziffer Z 2, die `erfasst407` für jeden Titel gleich behandelt. `teilweise408` hat keinen Werkzeug-Mutanten; dafür, für `stattgabe408_vorrang` und für `entscheidung406` (Vorrang, Lesart, Voraussetzungen, Gegenseitigkeit) sechs Handmutanten, alle getötet; ein siebenter, der in `z1_408` jeden Mangel durch Einlassung heilt, ebenfalls.

## Nicht modelliert

* @nicht-modelliert 10001700/p507/abs2: Umsetzungshinweis ohne Rechtsfolge.

Alle Stellen der §§ 403, 406, 407, 408, 416 und 417 sind durch `@key` belegt (§ 408 Z 4 seit der Anti-SLAPP-Novelle, BGBl. I Nr. 110/2026). Nicht modelliert sind der Inhalt der Staatsverträge, der EU-Rechtsakte und des ausländischen Rechts (Eingaben), die Frage, welche Akte überhaupt ‚Akte und Urkunden‘ sind, und die Wirkung der Vollstreckbarerklärung (§ 413, im Verfahrensmodul).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 403, 406, 407, 408, 416, 417 EO, OGH RS0002322, RS0121592, RS0128008, RS0002409, RS0133586, RS0121017 | `bedarf403_wie_54`, `stattgabe408_vorrang`, `z4_408_beispiele`

namespace AustrianLawLean.EO.Vollstreckbarerklaerung403

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (notwendigeBedingung)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b)
open AustrianLawLean.EO.Exekutionstitel1 (Akt1 Ort2 gleichstellung2 exekutionstitel2 Sicht1)
open AustrianLawLean.EO.Antraege50 (auslaendisch54)
open AustrianLawLean.JN.Zustaendigkeit (Gerichtsstandslage allgemeineGerichtsstaende)
open AustrianLawLean.ZPO.AuslaendischeSchiedssprueche614 (massgeblicheRegelung614)

/-! ## Gemeinsame Typen -/

/-- Wer den Akt errichtet hat und wo (§§ 403 und 417). -/
inductive Urheber403 where
  /-- Ein staatlicher Akt, mit dem Ort nach § 2. -/
  | staatlich (ort : Ort2)
  /-- Ein Akt einer supranationalen Organisation: Gehört Österreich ihr an, wurde der Akt im Inland errichtet, ist er nach Völkerrecht oder EU-Recht ohne gesonderte Vollstreckbarerklärung zu vollstrecken? -/
  | supranational (oesterreichGehoertAn errichtetImInland ohneGesonderteErklaerung : Bool)
  deriving DecidableEq, Repr

/-- **§§ 403 und 417:** Ist der Akt ein ausländischer (oder ihm gleichgestellter) Akt? Staatliche Akte: wenn nicht im Inland errichtet. Akte supranationaler Organisationen, denen Österreich angehört, ‚unabhängig davon‘, wo errichtet (§ 417); andere, wenn im Ausland errichtet.
    * @key p403/t1
    * @key p417/t1 -/
def istAuslaendisch403 : Urheber403 → Bool
  | .staatlich o => o != .inland
  | .supranational mitglied imInland _ => mitglied || !imInland

/-! ## Bedürfnis nach Vollstreckbarerklärung (§§ 403, 417) -/

/-- **§§ 403 und 417 mit § 2:** Bedarf der Akt zur Vollstreckung einer Vollstreckbarerklärung? `besteht` heißt ja. Ein im Inland errichteter staatlicher Akt: § 403 sagt nichts (‚nicht geregelt‘). Ein im Ausland errichteter: nicht, wenn § 2 ihn gleichstellt (`gleichstellung2`, ‚soweit sie nicht ... ohne gesonderte Vollstreckbarerklärung zu vollstrecken sind‘ und Abs 1), sonst ja. Akte einer supranationalen Organisation nach § 417: wie ausländische, auch wenn im Inland errichtet.
    * @key p403/t1
    * @key p417/t1 -/
def bedarf403 (u : Urheber403) (a : Akt1) : Ausgang :=
  match u with
  | .staatlich .inland => .nichtGeregelt
  | .staatlich o => if gleichstellung2 o a = .besteht then .ausgeschlossen else .besteht
  | .supranational mitglied imInland ohne =>
    if !mitglied && imInland then .nichtGeregelt else if ohne then .ausgeschlossen else .besteht

/-! ## Voraussetzungen (§ 406) -/

/-- Wie die Gegenseitigkeit gesichert ist. -/
inductive Gegenseitigkeit406 where
  /-- Durch Staatsvertrag. -/
  | staatsvertrag
  /-- Durch Verordnung. -/
  | verordnung
  /-- Bloß durch tatsächliche Übung. -/
  | tatsaechlicheUebung
  /-- Gar nicht. -/
  | keine
  deriving DecidableEq, Repr

/-- **§ 406:** Ist die Gegenseitigkeit ‚durch Staatsverträge oder durch Verordnungen verbürgt‘? Eine bloße tatsächliche Übung genügt nicht (OGH RS0002322).
    * @key p406/t1 -/
def verbuergt406 : Gegenseitigkeit406 → Wertung
  | .staatsvertrag => .ja
  | .verordnung => .ja
  | .tatsaechlicheUebung => .nein
  | .keine => .nein

/-- **§ 406:** Sind beide Voraussetzungen erfüllt: vollstreckbar nach dem Recht des Ursprungsstaats (Eingabe) und verbürgte Gegenseitigkeit?
    * @key p406/t1 -/
def bedingungen406 (vollstreckbarImUrsprungsstaat : Wertung) (g : Gegenseitigkeit406) : Wertung :=
  Wertung.und vollstreckbarImUrsprungsstaat (verbuergt406 g)

/-! ## Weitere Voraussetzungen (§ 407) -/

/-- Worauf sich der Antrag gründet. -/
inductive Titelart407 where
  /-- Ein Erkenntnis eines ausländischen Gerichts oder einer sonstigen Behörde. -/
  | erkenntnis
  /-- Ein vor diesen geschlossener Vergleich. -/
  | vergleich
  /-- Eine ausländische öffentliche Urkunde. -/
  | urkunde
  /-- Etwas anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- Wie die Z 1 bis 3 auf die drei Titelarten passen (Wortlautfrage). -/
inductive Lesart407 where
  /-- Jede Ziffer gilt für jeden der drei Titel. -/
  | alle
  /-- Jede Ziffer gilt nur, wo ihr Gegenstand vorkommt: beim Vergleich Z 1 und 2, bei der Urkunde keine. -/
  | nachGegenstand
  deriving DecidableEq, Repr

/-- Die drei Ziffern. -/
inductive Ziffer407 where
  /-- Zuständigkeit. -/
  | z1
  /-- Zustellung der verfahrenseinleitenden Ladung. -/
  | z2
  /-- Kein hemmender Rechtszug. -/
  | z3
  deriving DecidableEq, Repr

/-- **§ 407 Satz 1 (je Lesart):** Verlangt § 407 diese Ziffer bei diesem Titel?
    * @key p407/t1/satz1 -/
def erfasst407 (l : Lesart407) : Titelart407 → Ziffer407 → Bool
  | .erkenntnis, _ => true
  | .vergleich, z => l == .alle || z != .z3
  | .urkunde, _ => l == .alle
  | .anderes, _ => false

/-- Ob im Ursprungsstaat irgendeine Behörde nach österreichischem Recht zuständig gewesen wäre: Hat der Beklagte dort einen allgemeinen Gerichtsstand (`allgemeineGerichtsstaende`, § 66 JN), ja; sonst die Wertung über einen anderen Zuständigkeitstatbestand (OGH RS0002369).
    * @key p407/z1 -/
def abstraktZustaendig407 (lageImUrsprungsstaat : Gerichtsstandslage) (sonstigerTatbestand : Wertung) : Wertung :=
  if (allgemeineGerichtsstaende lageImUrsprungsstaat).isEmpty then sonstigerTatbestand else .ja

/-- **§ 407 Z 1:** Konnte die Rechtssache im auswärtigen Staat anhängig gemacht werden? Abstrakt nach österreichischem Recht (`abstraktZustaendig407`), aber nicht, wenn Österreich ausschließliche Gerichtsbarkeit beansprucht (OGH RS0002369).
    * @key p407/z1 -/
def z1_407 (ausschliesslicheInlaendischeGerichtsbarkeit irgendeineAuslandsbehoerdeZustaendig : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht ausschliesslicheInlaendischeGerichtsbarkeit) irgendeineAuslandsbehoerdeZustaendig

/-- Wie die verfahrenseinleitende Ladung oder Verfügung zugestellt wurde. -/
inductive Zustellung407 where
  /-- Im Ursprungsgebiet. -/
  | ursprungsgebiet
  /-- Durch Rechtshilfe in einem anderen Staatsgebiet. -/
  | rechtshilfeAndererStaat
  /-- Im Inland; wurden die Vorschriften für die Zustellung von Klagen eingehalten? -/
  | inland (nachKlagevorschriften : Wertung)
  /-- Auf einem anderen Weg. -/
  | andererWeg
  /-- Gar nicht. -/
  | keine
  deriving DecidableEq, Repr

/-- **§ 407 Z 2 (Wortlaut):** Ist die Zustellung eine der drei zugelassenen?
    * @key p407/z2 -/
def zustellungWortlaut407 : Zustellung407 → Wertung
  | .ursprungsgebiet => .ja
  | .rechtshilfeAndererStaat => .ja
  | .inland w => w
  | .andererWeg => .nein
  | .keine => .nein

/-- **§ 407 Z 2 (je Sicht):** Ist die Z 2 erfüllt? Nach der Rechtsprechung auch, wenn sich der Beklagte trotz Mangel eingelassen hat (RS0121592).
    * @key p407/z2 -/
def z2_407 (s : Sicht5b) (z : Zustellung407) (eingelassen : Wertung) : Wertung :=
  match s with
  | .wortlaut => zustellungWortlaut407 z
  | .rechtsprechung => Wertung.oder (zustellungWortlaut407 z) eingelassen

/-- **§ 407 Z 3:** Liegt ein Zeugnis der ausländischen Behörde vor, nach dem die Entscheidung keinem die Vollstreckbarkeit hemmenden Rechtszug mehr unterliegt? Die Rechtskraft im Sinn des § 411 ZPO ist nicht verlangt (OGH RS0002373).
    * @key p407/z3 -/
def z3_407 (zeugnisLiegtVor : Bool) (keinHemmenderRechtszug : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool zeugnisLiegtVor) keinHemmenderRechtszug

/-- Die Angaben zu § 407. -/
structure Antrag407 where
  /-- Worauf sich der Antrag gründet. -/
  art : Titelart407
  /-- Das Ergebnis zu Z 1 (`z1_407`). -/
  z1 : Wertung
  /-- Das Ergebnis zu Z 2 (`z2_407`). -/
  z2 : Wertung
  /-- Das Ergebnis zu Z 3 (`z3_407`). -/
  z3 : Wertung
  deriving DecidableEq, Repr

/-- **§ 407 (je Lesart):** Sind die nach `erfasst407` verlangten Ziffern erfüllt? ‚überdies nur dann‘: alle verlangten zugleich.
    * @key p407/t1/satz1 -/
def bedingungen407 (l : Lesart407) (a : Antrag407) : Wertung :=
  Wertung.und (if erfasst407 l a.art .z1 then a.z1 else .ja)
    (Wertung.und (if erfasst407 l a.art .z2 then a.z2 else .ja) (if erfasst407 l a.art .z3 then a.z3 else .ja))

/-! ## Versagungsgründe (§ 408) -/

/-- Welche Unregelmäßigkeit des Verfahrens behauptet wird. -/
inductive Mangel408 where
  /-- Die fremdsprachigen Gerichtsstücke wurden ohne Übersetzung zugestellt. -/
  | uebersetzungFehlt
  /-- Eine andere, etwa der Ausschluss vom weiteren Verfahren (`contempt408`). -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 408 Z 1 (je Sicht):** War dem Antragsgegner die Beteiligung wegen einer Unregelmäßigkeit nicht möglich? Fehlte die Übersetzung, ist das nach der Rechtsprechung kein Grund, wenn er sich eingelassen hat (RS0121592); für andere Mängel sagt der Rechtssatz nichts, es bleibt beim Wortlaut.
    * @key p408/z1 -/
def z1_408 (s : Sicht5b) (m : Mangel408) (unregelmaessigkeit beteiligungNichtMoeglich eingelassen : Wertung) : Wertung :=
  let w := Wertung.und unregelmaessigkeit beteiligungNichtMoeglich
  match s, m with
  | .rechtsprechung, .uebersetzungFehlt => Wertung.und w (Wertung.nicht eingelassen)
  | _, _ => w

/-- **Zu § 408 Z 1 (OGH RS0125459):** Verletzt der Ausschluss wegen ‚contempt of court‘ den verfahrensrechtlichen ordre public? Konnte die Partei den Ausschluss abändern lassen, nein; sonst ‚kann‘ er das (`offen`).
    * @key p408/z1 -/
def contempt408 (abaenderungErreichbar : Wertung) : Wertung :=
  match abaenderungErreichbar with
  | .ja => .nein
  | _ => .offen

/-- **§ 408 Z 2:** Soll eine Handlung erzwungen werden, die im Inland ‚entweder überhaupt unerlaubt oder nicht erzwingbar‘ ist?
    * @key p408/z2 -/
def z2_408 (unerlaubt nichtErzwingbar : Wertung) : Wertung := Wertung.oder unerlaubt nichtErzwingbar

/-- **§ 408 Z 3 (je Sicht):** Ist dem Rechtsverhältnis oder Anspruch aus Gründen der öffentlichen Ordnung oder Sittlichkeit die Gültigkeit oder Klagbarkeit versagt? Nach der Rechtsprechung zusätzlich nur bei völliger Unvereinbarkeit (RS0002409, RS0002402).
    * @key p408/z3 -/
def z3_408 (s : Sicht5b) (versagt voelligUnvereinbar : Wertung) : Wertung :=
  match s with
  | .wortlaut => versagt
  | .rechtsprechung => Wertung.und versagt voelligUnvereinbar

/-- Woher der Verstoß gegen die öffentliche Ordnung stammt. -/
inductive Ursache408 where
  /-- Aus dem Titel selbst. -/
  | derTitel
  /-- Aus einer vorangegangenen Entscheidung; ist der Titel deren unmittelbare Folge? -/
  | vorentscheidung (unmittelbareFolge : Wertung)
  deriving DecidableEq, Repr

/-- **§ 408 Z 3 mit OGH RS0133586 (je Sicht):** Bei einem Verstoß einer Vorentscheidung ist nach der Rechtsprechung nötig, dass der Titel deren unmittelbare Folge ist.
    * @key p408/z3 -/
def z3Ursache408 (s : Sicht5b) (u : Ursache408) (z3 : Wertung) : Wertung :=
  match s, u with
  | .rechtsprechung, .vorentscheidung f => Wertung.und z3 f
  | _, _ => z3

/-- **§ 408 Z 3 mit OGH RS0119803:** Kann ein Schiedsspruch mit ordre-public-widrigem Teil teilweise für vollstreckbar erklärt werden? Nur, wenn er selbst sichere Anhaltspunkte für die Aufspaltung enthält (notwendige Bedingung).
    * @key p408/z3 -/
def teilweise408 (sicherAufspaltbar : Wertung) : Ausgang := notwendigeBedingung sicherAufspaltbar

/-- Ein vorgebrachter Versagungsgrund. -/
structure Grund408 where
  /-- Liegt der Tatbestand der Ziffer vor? -/
  liegtVor : Wertung
  /-- Wirkt der Umstand in die Zukunft, nicht bloß derzeit? -/
  wirktInDieZukunft : Wertung
  deriving DecidableEq, Repr

/-- **§ 408 mit OGH RS0128008 (je Sicht):** Ob ein Grund trägt. Nach der Rechtsprechung nur, wenn er auch in die Zukunft wirkt.
    * @key p408/t1/satz1 -/
def grundWirkt408 (s : Sicht5b) (g : Grund408) : Wertung :=
  match s with
  | .wortlaut => g.liegtVor
  | .rechtsprechung => Wertung.und g.liegtVor g.wirktInDieZukunft

/-- **§ 408 Satz 1 (je Sicht):** Ist die Erklärung zu versagen? Bei einem der vier Gründe (`grundWirkt408`): Z 1, Z 2, Z 3 oder Z 4 (der Tatbestand der Z 4 kommt aus `z4_408`).
    * @key p408/t1/satz1 -/
def versagung408 (s : Sicht5b) (z1 z2 z3 z4 : Grund408) : Wertung :=
  Wertung.oder (grundWirkt408 s z1) (Wertung.oder (grundWirkt408 s z2) (Wertung.oder (grundWirkt408 s z3) (grundWirkt408 s z4)))

/-- **§ 408 Z 4 mit § 507 Abs 1:** Liegt der Versagungsgrund vor? Nur für Exekutionstitel, die nach Ablauf des 23. Dezember 2026 erlassen wurden (sonst nein): Die Entscheidung stammt aus einem Verfahren gegen öffentliche Beteiligung, und die zugrunde liegende Klage ist nach inländischem Recht offensichtlich unbegründet oder ihre Erhebung missbräuchlich.
    * @key p408/z4
    * @key 10001700/p507/abs1/satz1
    * @key 10001700/p507/abs1/satz2 -/
def z4_408 (titelErlassen : AustrianLawLean.AVG.Fristen.Tag) (ausVerfahrenGegenBeteiligung unbegruendetOderMissbraeuchlich : Wertung) : Wertung :=
  if AustrianLawLean.ZPO.AntiSlapp.inKraftASRUN titelErlassen then Wertung.und ausVerfahrenGegenBeteiligung unbegruendetOderMissbraeuchlich
  else .nein

/-- Ein Einwand, den § 408 nicht nennt. -/
inductive Einwand408 where
  /-- Die Insolvenz des Verpflichteten. -/
  | insolvenzEroeffnet
  /-- Die Verjährung. -/
  | verjaehrung
  /-- Ein Oppositionsgrund (etwa nachträgliche Zahlung); ist er zugleich ein Versagungsgrund eines Übereinkommens? -/
  | oppositionsgrund (zugleichVersagungsgrund : Bool)
  /-- Ein anderer Einwand. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 408 mit OGH RS0119161, RS0001258, RS0118555 (je Sicht):** Ist der Einwand im Verfahren über die Vollstreckbarerklärung als Versagungsgrund beachtlich? `ausgeschlossen` heißt nein (er ist gegebenenfalls mit Klage nach § 35 EO geltend zu machen); nach dem Wortlaut nennt § 408 ihn nicht (‚nicht geregelt‘).
    * @key p408/t1/satz1 -/
def einwand408 (s : Sicht5b) : Einwand408 → Ausgang
  | .insolvenzEroeffnet => if s = .rechtsprechung then .ausgeschlossen else .nichtGeregelt
  | .verjaehrung => if s = .rechtsprechung then .ausgeschlossen else .nichtGeregelt
  | .oppositionsgrund zugleich => if s = .rechtsprechung && !zugleich then .ausgeschlossen else .nichtGeregelt
  | .sonstiger => .nichtGeregelt

/-! ## Gesamtergebnis -/

/-- **§§ 406 bis 408:** Ist dem Antrag stattzugeben? `besteht` heißt ja. Ein Versagungsgrund geht vor (‚ungeachtet des Vorhandenseins der in §§ 406 und 407 angeführten Bedingungen‘); sonst müssen § 406 und § 407 erfüllt sein, sonst nicht.
    * @key p406/t1
    * @key p407/t1/satz1
    * @key p408/t1/satz1 -/
def stattgabe408 (versagung bed406 bed407 : Wertung) : Ausgang :=
  match versagung, Wertung.und bed406 bed407 with
  | .ja, _ => .ausgeschlossen
  | _, .nein => .ausgeschlossen
  | .nein, .ja => .besteht
  | _, _ => .offen

/-- **§§ 406 bis 408 (je Sicht und Lesart):** Die Entscheidung aus den Angaben.
    * @key p406/t1 -/
def entscheidung406 (s : Sicht5b) (l : Lesart407) (vollstreckbarImUrsprungsstaat : Wertung) (g : Gegenseitigkeit406) (a : Antrag407)
    (z1 z2 z3 z4 : Grund408) : Ausgang :=
  stattgabe408 (versagung408 s z1 z2 z3 z4) (bedingungen406 vollstreckbarImUrsprungsstaat g) (bedingungen407 l a)

/-! ## Vorrang (§ 416) -/

/-- **§ 416 Abs 1:** Gelten die §§ 403 bis 415 hier? Soweit Völker- oder Unionsrecht anderes bestimmt, nicht (dann sagen diese Bestimmungen nichts: ‚nicht geregelt‘); ist offen, ob anderes bestimmt ist, `offen`. Rechnet über `massgeblicheRegelung614`, gleich wie § 614 Abs 1 ZPO.
    * @key p416/abs1 -/
def anwendung416 (voelkerrechtOderUnionsrechtBestimmtAnderes : Wertung) (x : Ausgang) : Ausgang :=
  match massgeblicheRegelung614 voelkerrechtOderUnionsrechtBestimmtAnderes with
  | .exekutionsordnung => x
  | .voelkerrechtOderUnionsrecht => .nichtGeregelt
  | .offen => if x = .nichtGeregelt then .nichtGeregelt else .offen

/-- Eine Bestimmung des Zweiten Abschnitts. -/
inductive Norm416 where
  /-- § 406. -/
  | p406
  /-- § 407. -/
  | p407
  /-- § 408. -/
  | p408
  /-- § 409. -/
  | p409
  /-- § 410. -/
  | p410
  /-- § 411. -/
  | p411
  /-- § 412 Abs 1. -/
  | p412Abs1
  /-- § 412 Abs 2. -/
  | p412Abs2
  /-- § 413. -/
  | p413
  /-- § 414. -/
  | p414
  /-- § 415. -/
  | p415
  deriving DecidableEq, Repr

/-- **§ 416 Abs 2:** Ist eine Bestimmung anzuwenden, wenn eine andere Behörde als das Gericht des § 409 berufen ist? Dann nur § 412 Abs 2 und § 413 (‚von den Bestimmungen des Zweiten Abschnitts‘: die übrigen `ausgeschlossen`). Ist keine andere Behörde berufen, sagt Abs 2 nichts.
    * @key p416/abs2 -/
def andereBehoerde416 (andereBehoerdeBerufen : Bool) (n : Norm416) : Ausgang :=
  if !andereBehoerdeBerufen then .nichtGeregelt
  else if n = .p412Abs2 || n = .p413 then .besteht
  else .ausgeschlossen

/-! ## Sätze -/

theorem istAuslaendisch403_beispiele :
    istAuslaendisch403 (.staatlich .inland) = false ∧ istAuslaendisch403 (.staatlich .auslandSonst) = true ∧
    istAuslaendisch403 (.staatlich .auslandUnterInlaendischerBehoerde) = true ∧
    istAuslaendisch403 (.supranational true true false) = true ∧ istAuslaendisch403 (.supranational false true false) = false ∧
    istAuslaendisch403 (.supranational false false false) = true := by decide

theorem bedarf403_beispiele :
    bedarf403 (.staatlich .inland) (.schiedsspruch .ja) = .nichtGeregelt ∧ bedarf403 (.staatlich .auslandSonst) (.urteil .ja .ja) = .besteht ∧
    bedarf403 (.staatlich .auslandOhneVollstreckbarerklaerung) (.schiedsspruch .ja) = .ausgeschlossen ∧
    bedarf403 (.staatlich .auslandUnterInlaendischerBehoerde) (.urteil .ja .ja) = .ausgeschlossen ∧
    bedarf403 (.staatlich .auslandUnterInlaendischerBehoerde) (.schiedsspruch .ja) = .besteht ∧
    bedarf403 (.supranational true true false) (.urteil .ja .ja) = .besteht ∧
    bedarf403 (.supranational true true true) (.urteil .ja .ja) = .ausgeschlossen ∧
    bedarf403 (.supranational false true false) (.urteil .ja .ja) = .nichtGeregelt ∧
    bedarf403 (.supranational false false false) (.urteil .ja .ja) = .besteht ∧
    bedarf403 (.supranational false false true) (.urteil .ja .ja) = .ausgeschlossen := by decide

theorem bedarf403_wie_54 (o : Ort2) (a : Akt1) : bedarf403 (.staatlich o) a = .besteht ↔ auslaendisch54 o (.akt a) = true := by
  cases o <;> simp [bedarf403, auslaendisch54, gleichstellung2] <;> split <;> simp_all

theorem bedarf403_kein_titel (s : Sicht1) (o : Ort2) (a : Akt1) (l : Wertung) (h : bedarf403 (.staatlich o) a = .besteht) :
    exekutionstitel2 s o a l = .nichtGeregelt := by
  cases o <;> simp_all [bedarf403, gleichstellung2, exekutionstitel2]

theorem verbuergt406_beispiele :
    verbuergt406 .staatsvertrag = .ja ∧ verbuergt406 .verordnung = .ja ∧ verbuergt406 .tatsaechlicheUebung = .nein ∧
    verbuergt406 .keine = .nein := by decide

theorem bedingungen406_beispiele :
    bedingungen406 .ja .staatsvertrag = .ja ∧ bedingungen406 .nein .staatsvertrag = .nein ∧ bedingungen406 .ja .tatsaechlicheUebung = .nein ∧
    bedingungen406 .offen .verordnung = .offen := by decide

theorem erfasst407_beispiele :
    erfasst407 .nachGegenstand .erkenntnis .z3 = true ∧ erfasst407 .nachGegenstand .vergleich .z2 = true ∧
    erfasst407 .nachGegenstand .vergleich .z1 = true ∧ erfasst407 .nachGegenstand .vergleich .z3 = false ∧
    erfasst407 .alle .vergleich .z3 = true ∧ erfasst407 .nachGegenstand .urkunde .z1 = false ∧ erfasst407 .alle .urkunde .z1 = true ∧
    erfasst407 .alle .anderes .z1 = false := by decide

theorem abstraktZustaendig407_beispiele :
    abstraktZustaendig407 { wohnsitze := [1] } .nein = .ja ∧ abstraktZustaendig407 { aufenthalte := [2] } .nein = .ja ∧
    abstraktZustaendig407 {} .nein = .nein ∧ abstraktZustaendig407 {} .offen = .offen := by decide

theorem z1_407_beispiele :
    z1_407 .nein .ja = .ja ∧ z1_407 .ja .ja = .nein ∧ z1_407 .nein .nein = .nein ∧ z1_407 .offen .ja = .offen := by decide

theorem zustellungWortlaut407_beispiele :
    zustellungWortlaut407 .ursprungsgebiet = .ja ∧ zustellungWortlaut407 .rechtshilfeAndererStaat = .ja ∧
    zustellungWortlaut407 (.inland .ja) = .ja ∧ zustellungWortlaut407 (.inland .nein) = .nein ∧
    zustellungWortlaut407 .andererWeg = .nein ∧ zustellungWortlaut407 .keine = .nein := by decide

theorem z2_407_sichten :
    z2_407 .wortlaut .andererWeg .ja = .nein ∧ z2_407 .rechtsprechung .andererWeg .ja = .ja ∧
    z2_407 .rechtsprechung .andererWeg .nein = .nein ∧ z2_407 .rechtsprechung .ursprungsgebiet .nein = .ja := by decide

theorem z3_407_beispiele :
    z3_407 true .ja = .ja ∧ z3_407 false .ja = .nein ∧ z3_407 true .nein = .nein ∧ z3_407 true .offen = .offen := by decide

/-- Urkunde: nach der einen Lesart braucht sie alle drei Ziffern, nach der anderen keine. -/
theorem bedingungen407_beispiele :
    bedingungen407 .alle ⟨.urkunde, .nein, .nein, .nein⟩ = .nein ∧ bedingungen407 .nachGegenstand ⟨.urkunde, .nein, .nein, .nein⟩ = .ja ∧
    bedingungen407 .nachGegenstand ⟨.vergleich, .ja, .ja, .nein⟩ = .ja ∧ bedingungen407 .alle ⟨.vergleich, .ja, .ja, .nein⟩ = .nein ∧
    bedingungen407 .nachGegenstand ⟨.erkenntnis, .ja, .ja, .nein⟩ = .nein ∧ bedingungen407 .nachGegenstand ⟨.erkenntnis, .nein, .ja, .ja⟩ = .nein ∧
    bedingungen407 .nachGegenstand ⟨.erkenntnis, .ja, .nein, .ja⟩ = .nein ∧ bedingungen407 .nachGegenstand ⟨.erkenntnis, .ja, .ja, .ja⟩ = .ja ∧
    bedingungen407 .nachGegenstand ⟨.vergleich, .ja, .nein, .ja⟩ = .nein := by decide

theorem z1_408_beispiele :
    z1_408 .wortlaut .uebersetzungFehlt .ja .ja .ja = .ja ∧ z1_408 .rechtsprechung .uebersetzungFehlt .ja .ja .ja = .nein ∧
    z1_408 .rechtsprechung .uebersetzungFehlt .ja .ja .nein = .ja ∧ z1_408 .rechtsprechung .anderer .ja .ja .ja = .ja ∧
    z1_408 .wortlaut .anderer .ja .nein .nein = .nein ∧ z1_408 .wortlaut .anderer .nein .ja .nein = .nein := by decide

theorem contempt408_beispiele : contempt408 .ja = .nein ∧ contempt408 .nein = .offen ∧ contempt408 .offen = .offen := by decide

theorem z2_408_beispiele :
    z2_408 .ja .nein = .ja ∧ z2_408 .nein .ja = .ja ∧ z2_408 .nein .nein = .nein := by decide

theorem z3_408_sichten :
    z3_408 .wortlaut .ja .nein = .ja ∧ z3_408 .rechtsprechung .ja .nein = .nein ∧ z3_408 .rechtsprechung .ja .ja = .ja ∧
    z3_408 .rechtsprechung .nein .ja = .nein := by decide

theorem z3Ursache408_beispiele :
    z3Ursache408 .rechtsprechung (.vorentscheidung .nein) .ja = .nein ∧ z3Ursache408 .wortlaut (.vorentscheidung .nein) .ja = .ja ∧
    z3Ursache408 .rechtsprechung .derTitel .ja = .ja ∧ z3Ursache408 .rechtsprechung (.vorentscheidung .ja) .ja = .ja ∧
    z3Ursache408 .rechtsprechung (.vorentscheidung .ja) .nein = .nein := by decide

theorem teilweise408_beispiele : teilweise408 .ja = .nichtGeregelt ∧ teilweise408 .nein = .ausgeschlossen ∧ teilweise408 .offen = .offen := by decide

theorem grundWirkt408_sichten :
    grundWirkt408 .wortlaut ⟨.ja, .nein⟩ = .ja ∧ grundWirkt408 .rechtsprechung ⟨.ja, .nein⟩ = .nein ∧
    grundWirkt408 .rechtsprechung ⟨.ja, .ja⟩ = .ja ∧ grundWirkt408 .rechtsprechung ⟨.nein, .ja⟩ = .nein := by decide

theorem versagung408_beispiele :
    versagung408 .wortlaut ⟨.ja, .ja⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ = .ja ∧ versagung408 .wortlaut ⟨.nein, .ja⟩ ⟨.ja, .ja⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ = .ja ∧
    versagung408 .wortlaut ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ ⟨.ja, .ja⟩ ⟨.nein, .ja⟩ = .ja ∧ versagung408 .wortlaut ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ = .nein ∧
    versagung408 .rechtsprechung ⟨.ja, .nein⟩ ⟨.ja, .nein⟩ ⟨.ja, .nein⟩ ⟨.nein, .ja⟩ = .nein ∧
    versagung408 .wortlaut ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ ⟨.ja, .ja⟩ = .ja := by decide

theorem z4_408_beispiele :
    z4_408 (AustrianLawLean.AVG.Fristen.tagNr 2026 12 24) .ja .ja = .ja ∧ z4_408 (AustrianLawLean.AVG.Fristen.tagNr 2026 12 23) .ja .ja = .nein ∧
    z4_408 (AustrianLawLean.AVG.Fristen.tagNr 2027 1 1) .nein .ja = .nein ∧ z4_408 (AustrianLawLean.AVG.Fristen.tagNr 2027 1 1) .ja .nein = .nein ∧
    z4_408 (AustrianLawLean.AVG.Fristen.tagNr 2027 1 1) .offen .ja = .offen := by decide +kernel

theorem einwand408_beispiele :
    einwand408 .rechtsprechung .insolvenzEroeffnet = .ausgeschlossen ∧ einwand408 .wortlaut .insolvenzEroeffnet = .nichtGeregelt ∧
    einwand408 .rechtsprechung .verjaehrung = .ausgeschlossen ∧ einwand408 .wortlaut .verjaehrung = .nichtGeregelt ∧
    einwand408 .rechtsprechung (.oppositionsgrund false) = .ausgeschlossen ∧ einwand408 .rechtsprechung (.oppositionsgrund true) = .nichtGeregelt ∧
    einwand408 .wortlaut (.oppositionsgrund false) = .nichtGeregelt ∧ einwand408 .rechtsprechung .sonstiger = .nichtGeregelt := by decide

theorem stattgabe408_vorrang (b c : Wertung) : stattgabe408 .ja b c = .ausgeschlossen := by
  cases b <;> cases c <;> rfl

theorem stattgabe408_beispiele :
    stattgabe408 .nein .ja .ja = .besteht ∧ stattgabe408 .nein .nein .ja = .ausgeschlossen ∧ stattgabe408 .nein .ja .nein = .ausgeschlossen ∧
    stattgabe408 .offen .ja .ja = .offen ∧ stattgabe408 .offen .nein .ja = .ausgeschlossen ∧ stattgabe408 .nein .offen .ja = .offen := by decide

theorem entscheidung406_beispiele :
    entscheidung406 .wortlaut .nachGegenstand .ja .staatsvertrag ⟨.erkenntnis, .ja, .ja, .ja⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ = .besteht ∧
    entscheidung406 .wortlaut .nachGegenstand .ja .tatsaechlicheUebung ⟨.erkenntnis, .ja, .ja, .ja⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ = .ausgeschlossen ∧
    entscheidung406 .wortlaut .nachGegenstand .ja .staatsvertrag ⟨.erkenntnis, .ja, .ja, .nein⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ = .ausgeschlossen ∧
    entscheidung406 .rechtsprechung .nachGegenstand .ja .staatsvertrag ⟨.erkenntnis, .ja, .ja, .ja⟩ ⟨.nein, .ja⟩ ⟨.ja, .nein⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ = .besteht ∧
    entscheidung406 .wortlaut .nachGegenstand .ja .staatsvertrag ⟨.erkenntnis, .ja, .ja, .ja⟩ ⟨.nein, .ja⟩ ⟨.ja, .nein⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ = .ausgeschlossen ∧
    entscheidung406 .wortlaut .nachGegenstand .nein .staatsvertrag ⟨.erkenntnis, .ja, .ja, .ja⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ ⟨.nein, .ja⟩ = .ausgeschlossen := by decide

theorem anwendung416_beispiele :
    anwendung416 .nein .besteht = .besteht ∧ anwendung416 .ja .besteht = .nichtGeregelt ∧ anwendung416 .offen .besteht = .offen ∧
    anwendung416 .offen .nichtGeregelt = .nichtGeregelt ∧ anwendung416 .nein .ausgeschlossen = .ausgeschlossen := by decide

theorem andereBehoerde416_beispiele :
    andereBehoerde416 true .p412Abs2 = .besteht ∧ andereBehoerde416 true .p413 = .besteht ∧ andereBehoerde416 true .p412Abs1 = .ausgeschlossen ∧
    andereBehoerde416 true .p406 = .ausgeschlossen ∧ andereBehoerde416 false .p413 = .nichtGeregelt := by decide

end AustrianLawLean.EO.Vollstreckbarerklaerung403
