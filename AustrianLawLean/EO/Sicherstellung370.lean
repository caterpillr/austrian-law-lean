import AustrianLawLean.ZPO.Revisionserhebung505
import AustrianLawLean.ZPO.Zahlungsbefehl244
import AustrianLawLean.ZPO.Wechselmandat555
import AustrianLawLean.StPO.WiederaufnahmeVerfahren
import AustrianLawLean.EO.Exekutionstitel1
import AustrianLawLean.EO.Aufschiebung42
import AustrianLawLean.EO.Freibetrag291a

/-!
# Exekution zur Sicherstellung: Bewilligung (§§ 370, 371, 371a, 372 und 373 EO)

Auf welche Titel und unter welchen Voraussetzungen Exekutionshandlungen zur Sicherung von Geldforderungen bewilligt werden: mit Bescheinigung der Gefährdung (§ 370), ohne Bescheinigung (§ 371), gegen Sicherheit (§ 371a), für künftig fällig werdende Unterhaltsbeträge und Renten (§ 372) und nach einem infolge Widerspruchs aufgehobenen Versäumungsurteil (§ 373). Der Titel und der Stand des Verfahrens sind eine Aufzählung (`Stand370`), aus der alle vier Grundlagen lesen; die Titel des § 1 rechnet `Exekutionstitel1.voraussetzung1`. Die Sicherungsmittel, die Zuständigkeit, die Vollziehung und die Aufhebung stehen in §§ 374 bis 377.

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 370 (`NOR40233882`), § 371 (`NOR40233883`), § 371a (`NOR40237135`), § 372 (`NOR40233885`), § 373 (`NOR40233886`).

Zitierte Normen außerhalb der Fassung: EO § 1 (`NOR40237063`, in `Exekutionstitel1`, über `Exekutionstitel1.voraussetzung1`) und § 291c Abs 1 (`NOR40234152`, in `Freibetrag291a`, über `Freibetrag291a.zulaessigNach291c`); ZPO (Gesetzesnummer 10001699) § 505 (`NOR40106072`, über `ZPO.Revisionserhebung505.hemmungNachWortlaut`), § 244 (`NOR40106062`, über `ZPO.Zahlungsbefehl244.zahlungsbefehlBleibt`) und § 556 (`NOR40105059`, über `ZPO.Wechselmandat555.sicherstellungsexekutionVorZustellung556`); StPO (Gesetzesnummer 10002326) § 358 (`NOR40093412`, über `StPO.WiederaufnahmeVerfahren.aufhebungDesFruehrenUrteils`).

Zitate:
* **§ 370 EO:**
  * § 370: „Zur Sicherung von Geldforderungen kann auf Grund der von inländischen Zivilgerichten in nicht streitigen Rechtsangelegenheiten erlassenen, einstweilen noch nicht vollziehbaren Verfügungen, sowie auf Grund von Endurteilen und Zahlungsaufträgen inländischer Zivilgerichte schon vor Eintritt ihrer Rechtskraft oder vor Ablauf der für die Leistung bestimmten Frist auf Antrag die Vornahme von Exekutionshandlungen bewilligt werden, wenn dem Gericht glaubhaft gemacht wird, dass ohne diese die Einbringung der gerichtlich zuerkannten Geldforderung vereitelt oder erheblich erschwert werden würde oder dass zum Zweck ihrer Einbringung die Entscheidung in Staaten vollstreckt werden müsste, in denen die Vollstreckung des Anspruchs weder durch völkerrechtliche Verträge noch durch Unionsrecht gesichert ist.“
* **§ 371 EO:**
  * § 371 Satz 1: „Selbst ohne solche Bescheinigung ist die Vornahme von Exekutionshandlungen zur Sicherung von Geldforderungen auf Antrag zu bewilligen:“
  * § 371 Z 1: „auf Grund der infolge Anerkenntnis ergangenen Endurteile erster Instanz (§ 395 der ZPO), wenn wider diese Urteile Berufung erhoben wurde, auf Grund der nach den §§ 396, 442 der ZPO gefällten Versäumnisurteile, wenn gegen sie Widerspruch nach den §§ 397a, 398, 442a ZPO erhoben wurde, auf Grund eines in zweiter Instanz bestätigten Urteils, wenn wider das Urteil des Berufungsgerichts Revision erhoben wurde oder wenn wider ein Urteil zweiter Instanz ein Antrag verbunden mit einer ordentlichen Revision nach § 508 Abs. 1 ZPO gestellt wurde.“
  * § 371 Z 2: „aufgrund der in § 1 Z 2 angeführten Zahlungsaufträge“
  * § 371 Z 3: „auf Grund der im Mahnverfahren ergangenen bedingten Zahlungsbefehle, wenn der Beklagte die Wiedereinsetzung in den vorigen Stand zur Erhebung des Einspruchs beantragt hat;“
  * § 371 Z 4: „auf Grund von strafgerichtlichen Entscheidungen über privatrechtliche Ansprüche, wenn die Wiederaufnahme des Strafverfahrens bewilligt wurde.“
* **§ 371a EO:**
  * § 371a Satz 1: „Auf Grund von Endurteilen erster oder zweiter Instanz, wider die Berufung oder Revision erhoben wurde, sind Exekutionshandlungen zur Sicherung von Geldforderungen ohne die im § 370 geforderte Bescheinigung auch dann zulässig, wenn der betreibende Gläubiger eine vom Gericht nach freiem Ermessen zu bestimmende Sicherheit für den dem Verpflichteten durch die Exekutionshandlungen drohenden Schaden (§ 376 Abs. 2) leistet.“
  * § 371a Satz 2: „Vor Nachweis des gerichtlichen Erlages der zu leistenden Sicherheit darf mit dem Vollzuge der Exekutionshandlungen nicht begonnen werden.“
* **§ 372 EO:**
  * § 372: „Zur Sicherung noch nicht fälliger Unterhaltsansprüche und noch nicht fälliger Geldrenten wegen Tötung, Verletzung des Körpers oder der Gesundheit kann, soweit § 291c Abs. 1 nicht anzuwenden ist, zugleich mit der Exekution zur Hereinbringung fälliger Beträge Exekution zur Sicherung der innerhalb eines Jahres fällig werdenden Beträge begehrt werden.“
* **§ 373 EO:**
  * § 373: „Exekutionshandlungen zur Sicherung von Geldforderungen sind auf Grund eines Versäumungsurteils, gegen das Widerspruch nach den §§ 397a, 398, 442a ZPO erhoben worden ist, auch dann zu bewilligen, wenn das Versäumungsurteil zwar infolge des Widerspruchs aufgehoben, aber die Geldforderung dem Gläubiger noch nicht aberkannt oder deren Erlöschung noch nicht festgestellt worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 370 (56 Treffer), § 371 (54 Treffer), § 371a (31 Treffer), § 372 (7 Treffer), § 373 (6 Treffer). Bei § 370, § 371 und § 371a sind damit nur die ersten zehn Rechtssätze gelesen; bei § 372 und § 373 alle Treffer. Volltexte der Entscheidungen sind nicht gelesen. Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz (OLG Wien) sind als solche bezeichnet. Die Rechtssätze sind zu einer Rechtslage vor oder nach der Neufassung durch die GREx (BGBl. I Nr. 86/2021) ergangen; § 372 lautet in der bis 30. Juni 2021 geltenden Fassung (`NOR12021324`) gleich wie heute. Rechtssätze im Wortlaut:

* § 370, OGH **RS0005118** (`ECLI:AT:OGH0002:1963:RS0005118`, 6Ob31/63; 5Ob197/65; 5Ob64/66; 1Ob86/69 (1Ob87/69); 6Ob129/69; 8Ob152/69; 5Ob241/69; 1Ob11/73; 8Ob53/73; 1Ob52/73; 5Ob182/73; 5Ob241/73; 5Ob148/74; 6Ob232/74; 1Ob12/75 (1Ob13/75); 6Ob261/74; 4Ob636/75; 4Ob566/76; 2Ob574/77; 7Ob529/78; 3Ob544/78; 5Ob693/78; 7Ob619/80; 5Ob595/81 (5Ob596/81); 7Ob733/82; 2Ob622/85; 8Ob541/87; 8Ob614/87; 2Ob604/87; 2Ob563/87; 7Ob711/87; 6Ob545/88; 8Ob672/88; 2Ob546/89; 1Ob554/90; 7Ob559/91; 4Ob569/91; 1Ob16/95; 4Ob530/95; 2Ob2051/96y; 1Ob2/97v; 6Ob155/99h; 7Ob255/99x; 8Ob305/99g; 1Ob71/00y; 2Ob169/00t; 8Ob32/01s; 10Ob221/02a; 7Ob59/03g; 1Ob83/03t (1Ob84/03i); 3Ob67/04f; 9ObA122/05i; 3Ob212/05f; 4Ob76/06i; 2Ob223/06t; 10Ob74/06i; 10Ob84/07m; 7Ob187/07m; 2Ob82/08k; 7Ob102/08p; 6Ob52/08b; 6Ob29/08w; 2Ob138/08w; 1Ob62/09p; 7Ob93/10t; 6Ob215/10a; 3Ob228/10s; 6Ob230/10g; 8ObA95/10v; 8Ob67/10a; 9Ob60/11f; 4Ob36/12s; 1Ob213/12y; 3Ob25/14v; 1Ob132/14i; 1Ob189/14x; 3Ob209/14b; 8Ob42/15g; 1Ob176/15m; 7Ob234/16m; 1Ob82/17s; 3Ob100/18d; 1Ob233/18y; 8Ob39/19x; 5Ob121/19h; 1Ob135/19p; 3Ob81/20p; 4Ob185/20i; 5Ob210/22a; 7Ob76/24p; 2Ob182/24i; 9ObA50/25f; 7Ob164/25f; 2Ob194/25f; 6Ob148/26x; 2026-09-29): »Bei der Beurteilung der Anspruchsgefährdung kommt es immer auf die besonderen Umstände des Einzelfalles an (Hinweis auf die divergierende Judikatur).« Einordnung: Gefährdung als Frage des Einzelfalls; `gefahrNachUmstaenden370` gibt bei einem vorliegenden Umstand offen.
* § 370, OGH **RS0004606** (`ECLI:AT:OGH0002:1987:RS0004606`, 3Ob117/86; 3Ob212/05f; 3Ob81/20p; 2020-07-08): »Die in § 370 EO geforderte und ausreichende objektive Gefährdung liegt aber nur vor, wenn der Verpflichtete schon nahe einer Insolvenz steht, wenn er von Exekutionen verfolgt wird oder wenn sonst Umstände vorliegen, die zu einer ständigen Verschlechterung der Befriedigungslage führen.« Einordnung: Notwendige Umstände der Gefährdung (`gefahrNachUmstaenden370`, Spannung).
* § 370, OGH **RS0004635** (`ECLI:AT:OGH0002:1973:RS0004635`, 3Ob150/72; 3Ob90/83; 3Ob117/86; 3Ob81/20p; 2020-07-08): »Gefährdung der Einbringlichkeit kann einerseits in der schlechten Vermögenslage des Schuldners liegen, wodurch das Zuvorkommen anderer Gläubiger oder die Konkurseröffnung zu befürchten ist, sie kann andererseits aber auch in Handlung des Schuldners bestehen, durch die die Einbringung der Geldforderung des Gläubigers vereitelt oder erheblich erschwert werden könnte (3Ob 268/60).« Einordnung: Auch eine Handlung des Schuldners kann die Gefährdung begründen (`gefahrNachUmstaenden370`, Spannung).
* § 370, OGH **RS0004680** (`ECLI:AT:OGH0002:1979:RS0004680`, 3Ob130/79; 3Ob127/15w; 2015-07-15): »Ein in den §§ 370, 371 EO angeführten Exekutionstitel bildet solange eine taugliche Grundlage für eine Sicherungsexekution als er durch die Prozeßlage noch nicht überholt ist. Nur nach Bewilligung der Sicherungsexekution eingetretene Änderungen der Verfahrenslage bleiben bis zur rechtskräftigen Aberkennung des gesicherten Anspruches unberücksichtigt.« Einordnung: Ein Titel trägt, solange ihn die Prozesslage nicht überholt hat; spätere Änderungen wirken erst mit der rechtskräftigen Aberkennung. Den ersten Satz rechnet `vorhanden370`; der zweite betrifft die Zeit nach der Bewilligung und ist nicht modelliert.
* § 370, OGH **RS0106425** (`ECLI:AT:OGH0002:1996:RS0106425`, 3Ob2359/96z; 3Ob127/15w; 2015-07-15): »Ausgenommen den Fall eines auf Grund eines Widerspruches aufgehobenen Versäumungsurteiles ist auch eine Exekution zur Sicherstellung nur zulässig, wenn ein Exekutionstitel vorliegt. Ist ein Wechselzahlungsauftrag durch spätere Zurückweisung der Klage wegen Streitanhängigkeit und Zustellung dieses Beschlusses an die Partei wirksam beseitigt worden, kann auf dieser Grundlage eine Exekution zu Sicherstellung nach § 371 Z 2 EO nicht bewilligt werden. Aus dem Aufhebungsgrund nach § 376 Abs 1 Z 3 EO kann nicht geschlossen werden, daß für die Bewilligung der Exekution zur Sicherstellung ein wirksam aber noch nicht rechtskräftig aufgehobener Beschluß genügt.« Einordnung: Ohne Titel keine Exekution zur Sicherstellung, ausgenommen § 373; auch die nicht rechtskräftige Beseitigung nimmt den Titel weg (`vorhanden370`, `bewilligungNach373`).
* § 370, OGH **RS0004611** (`ECLI:AT:OGH0002:1980:RS0004611`, 3Ob106/80; 3Ob182/93; 3Ob2397/96p; 3Ob251/05s; 3Ob145/09h; 1Ob58/13f; 2013-05-21): »Auf Grund eines noch nicht zugestellten Wechselzahlungsauftrages darf die Exekution zur Sicherstellung nicht bewilligt werden. An dieser Rechtslage hat auch das Konsumentenschutzgesetz nichts geändert.« Einordnung: Zustellung des Wechselzahlungsauftrags (`mangel370`, Spannung).
* § 370, OGH **RS0004696** (`ECLI:AT:OGH0002:1952:RS0004696`, 2Ob880/52; 3Ob10/72; 4Ob599/75; 3Ob89/76; 2Ob542/83; 3Ob114/98f; 8Ob112/07i; 3Ob167/10w; 3Ob127/12s; 2012-09-19): »Übergang der Exekution zur Sicherstellung in eine solche auf Befriedigung nach Eintritt der Vollstreckbarkeit des Titels ohne neuerlichen Exekutionsbewilligungsantrag.« Einordnung: Übergang in die Befriedigungsexekution (`uebergang370`, Spannung).
* § 370, OGH **RS0004712** (`ECLI:AT:OGH0002:1958:RS0004712`, 3Ob422/58; 3Ob127/12s; 2012-09-19): »Die Bewilligung einer Sicherungsexekution setzt einen ausdrücklichen Antrag, die Exekution zur Sicherstellung zu bewilligen, voraus. Ist aber ein Antrag gestellt, liegen die Voraussetzungen vor und hat sich der betreibende Gläubiger nur im zulässigen Exekutionsmittel vergriffen, so ist die Exekution zur Sicherstellung mit dem richtigen Exekutionsmittel (zB statt zwangsweiser Pfandrechtsbegründung durch Einverleibung eines Pfandrechts Exekution zur Sicherstellung durch Vormerkung des Pfandreches) zu bewilligen und das Mehrbegehren abzuweisen. Hiebei kann die Frage, ob der Antrag auf Einverleibung eines Pfandrechtes auch den Antrag auf Vormerkung des Pfandrechtes umfaßt, für das Exekutionsverfahren unerörtert bleiben.« Einordnung: Ausdrücklicher Antrag (`mangel370`, Quelle zu ‚auf Antrag‘). Die Folge eines falsch gewählten Exekutionsmittels betrifft § 374.
* § 370, OGH **RS0004702** (`ECLI:AT:OGH0002:1936:RS0004702`, 2Ob470/36; 3Ob86/67; 3Ob154/68; 3Ob104/89 (3Ob105/89); 3Ob29/91; 3Ob1043/92; 3Ob247/10k; 2011-02-23): »Bei der Entscheidung über den Antrag auf Bewilligung der Exekution zur Sicherstellung ist noch nicht zu prüfen, ob die zu sichernde Forderung berichtigt oder hinlänglich sichergestellt ist.« Einordnung: Keine Prüfung der Sicherung bei der Bewilligung (`verweigerung370`, Spannung).
* § 370, OGH **RS0004600** (`ECLI:AT:OGH0002:1972:RS0004600`, 3Ob10/72; 3Ob56/82; 3Ob2009/96d; 3Ob167/10w; 2010-10-13): »Die beantragte Exekution zur Sicherstellung nach § 371 (hier Z 2) EO kann auch dann bewilligt werden, wenn der Titel (hier WZA) im Zeitpunkt der Entscheidung schon vollstreckbar ist. Die Sicherungsexekution geht sofort (mit der Bewilligung) von selbst in eine Exekution zur Hereinbringung über.« Einordnung: Bewilligung auch bei schon vollstreckbarem Titel, Übergang sofort (`uebergang370`, Spannung).
* § 371, OGH **RS0117815** (`ECLI:AT:OGH0002:2003:RS0117815`, 3Ob112/03x; 3Ob59/06g; 3Ob234/24v; 2025-01-22): »Der Bewilligung der Sicherstellungsexekution nach § 371 Z 1 EO steht auch dann kein Hindernis entgegen, wenn der Widerspruch gegen ein Versäumungsurteil mit einer dagegen erhobenen Berufung (mit oder ohne Reihung) kumuliert wird (mit ausführlicher Begründung).« Einordnung: Widerspruch neben Berufung (`fall371`, Quelle zum Wortlaut der Z 1).
* § 371, OGH **RS0004792** (`ECLI:AT:OGH0002:1933:RS0004792`, 3Ob24/33; 1Ob663/85; 3Ob127/15w; 3Ob234/24v; 2025-01-22): »Die Aufhebung des berufungsgerichtlichen Urteils wegen Verfahrensmangels durch den OGH mit gleichzeitiger Anordnung der Erneuerung der Verhandlung ist kein Einstellungsgrund für die nach § 371 Z 1 EO bewilligte Sicherungsexekution.« Einordnung: Aufhebung des Berufungsurteils nach der Bewilligung ist kein Einstellungsgrund; die Zeit nach der Bewilligung ist nicht modelliert.
* § 371, OLG Wien **RW0000507** (`ECLI:AT:OLG0009:2011:RW0000507`, 1R127/11w; 2011-06-14; Gericht zweiter Instanz, nicht bindend): »Die Exekution zur Sicherstellung kann auch aufgrund eines mangels rechtzeitiger Erstattung einer Klagebeantwortung nach § 396 Abs 1 ZPO gefällten Versäumungsurteils bewilligt werden. Die Bewilligung einer Sicherstellungsexekution ist davon unabhängig, ob eine unbestrittene Forderung iSd EuVTVO vorliegt.« Einordnung: Versäumungsurteil bei versäumter Klagebeantwortung; der Wortlaut der Z 1 verlangt den erhobenen Widerspruch, den das Modell als Eingabe führt.
* § 371, OGH **RS0004754** (`ECLI:AT:OGH0002:1991:RS0004754`, 3Ob29/91; 3Ob247/10k; 2011-02-23): »Die betreibende Partei ist nicht verpflichtet, schon in ihrem Exekutionsantrag darzutun, dass keine hinlängliche Sicherstellung gegeben sei; es ist dann dem Verpflichteten anheimgestellt, bei fehlenden Sicherungsbedürfnissen einen Aufhebungsantrag zu stellen. In einem klaren und offenkundigen Fall kann aber schon die Bewilligung der Sicherungsexekution verweigert werden.« Einordnung: Offenkundig gesicherte Forderung (`verweigerung370`, Spannung).
* § 371, OGH **RS0004763** (`ECLI:AT:OGH0002:1985:RS0004763`, 3Ob116/85; 5Ob231/08v; 2008-10-21): »Daß das über die Widerklage ergangene Urteil vom Berufungsgericht nicht bestätigt sondern abgeändert wurde, steht der Bewilligung der Sicherungsexekution für die Klageforderung nicht entgegen, weil Klage und Widerklage auch nach Verbindung zu gemeinsamer Verhandlung ihre Selbständigkeit behalten.« Einordnung: Widerklage und Klageforderung bleiben selbständig; betrifft die Bestätigung des Urteils je Anspruch, das Modell führt je Anspruch einen Titel.
* § 371, OGH **RS0110893** (`ECLI:AT:OGH0002:1998:RS0110893`, 3Ob185/98x; 3Ob175/10x; 3Ob5/14b; 5Ob119/14g; 5Ob104/14a; 2014-07-25): »Ein intabuliertes Belastungsverbot und Veräußerungsverbot hindert den Vollzug einer vom Titelgericht bewilligten zwangsweisen Vormerkung eines Pfandrechtes durch das Exekutionsgericht.« Einordnung: Ein Belastungs- und Veräußerungsverbot hindert den Vollzug der Vormerkung; der Vollzug ist nicht Gegenstand dieses Moduls.
* § 371, OGH **RS0108055** (`ECLI:AT:OGH0002:1997:RS0108055`, 3Ob2397/96p; 3Ob251/05s; 2006-05-30): »Eine Einstellung nach § 39 Abs 1 Z 10 EO kommt nur dann in Betracht, wenn nicht nur zum Zeitpunkt der Bewilligung der Exekution, sondern auch zum Zeitpunkt der Beschlußfassung über die Einstellung die Exekution durch einen Titel nicht gedeckt ist. Wurde aufgrund eines erlassenen aber nicht wirksam zugestellten Wechselzahlungsauftrages die Exekution zur Sicherstellung durch bücherliche Vormerkung eines Pfandrechts bewilligt und später die Rechtfertigung angemerkt, in der Folge aber die Zustellung nachgeholt, so ist der Pfandrang (der Vormerkung) richtig zustellen (hier: auf den Tag des Antrages auf Löschung der Anmerkung der Rechtfertigung).« Einordnung: Einstellung nach § 39 Abs 1 Z 10 und Pfandrang; nicht modelliert.
* § 371, RS0106425, RS0004702 und RS0004600 wie bei § 370.
* § 371a, OGH **RS0107697** (`ECLI:AT:OGH0002:1997:RS0107697`, 3Ob4/97b; 5Ob81/98t; 7Ob164/01w; 4Ob172/03b; 3Ob156/06x; 8Ob95/25s; 3Ob51/26k; 2026-04-29): »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält. Wird sie nicht rechtzeitig prolongiert, ist das Gericht verpflichtet, sie rechtzeitig abzurufen.« Einordnung: Befristete Bankgarantie (`eignung371a`, Spannung).
* § 371a, OGH **RS0004834** (`ECLI:AT:OGH0002:1933:RS0004834`, 1Ob871/33; 3Ob127/15w; 2015-07-15): »Die Sicherungsexekution nach § 371 a EO kann dann nicht bewilligt werden, wenn das erstrichterliche Urteil vom Berufungsgerichte aufgehoben und die Sache zur neuerlichen Verhandlung und Entscheidung an das Erstgericht zurückverwiesen worden ist.« Einordnung: Vom Berufungsgericht aufgehobenes Urteil: keine Bewilligung (Titelstand beseitigt, `ohneTitel370_ausgeschlossen`).
* § 371a, OGH **RS0130359** (`ECLI:AT:OGH0002:2015:RS0130359`, 3Ob136/15v; 2015-07-15): »Der in § 371a EO geforderten Erhebung einer Berufung oder Revision ist die Stellung eines Verfahrenshilfeantrags samt Beigabe eines Rechtsanwalts zur Erhebung einer Berufung oder Revision gleichzuhalten.« Einordnung: Verfahrenshilfeantrag steht der Erhebung gleich (`zulaessigNach371a`, Spannung).
* § 371a, OGH **RS0004858** (`ECLI:AT:OGH0002:1927:RS0004858`, 1Ob1005/27; 3Ob86/06b; 2006-07-26): »Während der Anhängigkeit einer noch nicht rechtskräftigen Sicherungsexekution nach § 371 a EO kann der Gläubiger auch die Bewilligung einer Sicherungsexekution nach § 370 EO begehren.« Einordnung: §§ 370 und 371a nebeneinander (`erwirkbar370`).
* § 371a, OLG Wien **RW0000082** (`ECLI:AT:OLG0009:2002:RW0000082`, 15R241/02z; 2002-11-20; Gericht zweiter Instanz, nicht bindend): »Bei bestätigenden Entscheidungen können auch die Kostenentscheidungen des Berufungsgerichts nach § 371 EO gesichert werden.« Einordnung: Kostenentscheidungen des Berufungsgerichts nach § 371; die Sicht ist im Modell nicht gesondert geführt (`zulaessigNach371a` behandelt die Kosten des Beklagten).
* § 371a, OGH **RS0084564** (`ECLI:AT:OGH0002:1995:RS0084564`, 3Ob57/95; 1995-12-21): »Ob bei deutschem Titel für die Bewilligung der Exekution zur Sicherstellung die Gefährdung des zu sichernden Anspruches glaubhaft gemacht werden muß, ist vom österreichischen Gericht nach den §§ 370 bis 371a EO zu beurteilen. Auf ein im Urkundenverfahren nach den §§ 592 ff dZPO ergangenes Vorbehaltsurteil ist § 371 EO anzuwenden.« Einordnung: Deutscher Titel (`titelNach370`, Spannung).
* § 371a, OGH **RS0004832** (`ECLI:AT:OGH0002:1935:RS0004832`, 1Ob542/35; 3Ob23/94; 1994-09-07): »Nur der Kläger kann zur Sicherung seiner Geldforderung, nicht aber der siegreiche Beklagte zur Sicherung seiner Prozesskostenforderung die Sicherungsexekution nach dem § 371 a EO in Anspruch nehmen.« Einordnung: Kosten des Beklagten nicht (`zulaessigNach371a`, Spannung).
* § 371a, OGH **RS0102848** (`ECLI:AT:OGH0002:1994:RS0102848`, 3Ob23/94; 1994-09-07): »Wurden Exekutionshandlungen vor dem Erlag der Sicherheit vollzogen, so sind sie über Antrag selbst dann aufzuheben, wenn in der Zwischenzeit der Exekutionstitel in Rechtskraft erwuchs oder nach dem Exekutionsvollzug die Sicherheit erlegt wurde.« Einordnung: Verfrühter Vollzug (`aufhebung371a`, Spannung).
* § 371a, OGH **RS0102854** (`ECLI:AT:OGH0002:1994:RS0102854`, 3Ob23/94; 1994-09-07): »Auch für die dem Beklagten zuerkannten Prozeßkosten kann nach § 371a EO Exekution bewilligt werden.« Einordnung: Kosten des Beklagten doch (`zulaessigNach371a`, Spannung).
* § 371a, OGH **RS0004814** (`ECLI:AT:OGH0002:1954:RS0004814`, 1Ob594/54; 3Ob90/83; 3Ob104/89 (3Ob105/89); 1989-11-15): »§ 371 a EO stellt es nicht in das Belieben des Gerichtes, die Exekution zur Sicherstellung zu bewilligen. Bei Vorliegen der gesetzlichen Voraussetzungen hat das Gericht den Antrag zu bewilligen. Exekution zur Sicherstellung durch Zweitverbot.« Einordnung: Kein Ermessen (`pflicht371a`, Spannung).
* § 372, OGH **RS0004863** (`ECLI:AT:OGH0002:1985:RS0004863`, 3Ob1010/85; 9Ob308/97b; 10Ob48/25v; 2025-09-16): »Im Antrag auf Bewilligung der Exekution zur Sicherstellung der innerhalb eines Jahres fällig werdenden Unterhaltsbeträge muß die Voraussetzung, daß Befriedigungsexekution nach § 6 Abs 3 LPfG nicht geführt werden kann dargetan werden.« Einordnung: Der Antrag muss darlegen, dass keine Befriedigungsexekution nach § 6 Abs 3 LPfG möglich ist: Rechtssatz zur früheren Rechtslage (LPfG; heute § 291c Abs 1, das ist eine Folgerung), nicht als eigene Voraussetzung gerechnet.
* § 372, OGH **RS0128314** (`ECLI:AT:OGH0002:2012:RS0128314`, 10Ob36/12k; 2012-10-23): »Ist der beim Exekutionsgericht eingebrachte Exekutionsantrag durch Nachbringung des Originals zu verbessern, etwa weil er mit Fax eingebracht wurde, gilt als Einbringungsdatum der Tag, an dem das Fax beim Exekutionsgericht eingelangt ist.« Einordnung: Einbringungsdatum bei Fax; nicht Gegenstand dieses Moduls.
* § 372, OGH **RS0004862** (`ECLI:AT:OGH0002:1985:RS0004862`, 3Ob64/85; 3Ob262/05h; 2005-11-24): »Zur Exekutionsführung nach § 372 Abs 1 EO muß der Exekutionstitel zwar nicht unbedingt rechtskräftig, wohl aber - anders als nach §§ 370 bis 371 a EO - vollstreckbar sein.« Einordnung: Titel muss vollstreckbar sein (`zulaessigNach372`, Spannung).
* § 372, OGH **RS0001146** (`ECLI:AT:OGH0002:1977:RS0001146`, 3Ob47/77; 7Ob510/82; 3Ob34/82; 3Ob79/83; 3Ob22/99k; 3Ob44/02w; 2002-05-24): »Die Vorschriften des § 1418 Satz 2 ABGB, wonach Alimente wenigstens auf einen Monat im voraus bezahlt werden, findet nur Anwendung, wenn Unterhalt in Geld zu leisten ist. Auch die Exekution zur Sicherstellung nach § 372 EO ist nur zugunsten von Unterhaltsansprüchen in Form einer Geldrente zulässig. Die Erzwingung künftiger, nicht in Geld bestehender Leistungen dieser Art ist daher mangels Fälligkeit unzulässig.« Einordnung: Nur Geldrenten (`zulaessigNach372`, Spannung).
* § 372, OGH **RS0110415** (`ECLI:AT:OGH0002:1998:RS0110415`, 3Ob146/98m; 1998-06-24): »Die Exekution zur Sicherstellung nach § 372 EO, bei der monatlich die Vollstreckbarkeit für einen weiteren Monatsbetrag eintritt, dient, im Gegensatz zur Befriedigungsexekution zur Hereinbringung von Rentenrückständen, der laufenden Deckung existentieller Bedürfnisse. Eine Aufschiebung kann nur erfolgen, wenn bescheinigt wird, dass die Deckung der Bedürfnisse oder des Aufwands (hier hohe Pflegekosten) anderwärtig sichergestellt ist.« Einordnung: Aufschiebung der Exekution nach § 372; nicht modelliert.
* § 372, OGH **RS0004758** (`ECLI:AT:OGH0002:1985:RS0004758`, 3Ob64/85; 1985-07-24): »Eine gewöhnliche Exekution zur Sicherstellung nach § 371 EO gibt es immer nur für den schon fälligen Unterhaltsrückstand, nicht aber für erst künftig fällig werdende Unterhaltsraten. Daß § 372 EO im Abschnitt über die Exekution zur Sicherstellung aufscheint, obwohl es sich nicht um den gewöhnlichen Fall einer solchen handelt, kann daran nichts ändern.« Einordnung: § 371 gibt nichts für künftige Raten (`bewilligungNach371`, Spannung).
* § 372, OGH **RS0004677** (`ECLI:AT:OGH0002:1981:RS0004677`, 6Ob634/81 (6Ob635/81); 1981-05-27): »Wenn die Voraussetzungen für den geltend gemachten Provisorialanspruch gegeben sind, geht auch das Rechtsschutzbedürfnis nicht deshalb verloren, weil gleichzeitig über den auch klageweise geltend gemachten Unterhaltsanspruch die letztinstanzliche Sachentscheidung gefällt wird. Nicht zuletzt die Möglichkeit einer auf Grund der erstinstanzlichen einstweiligen Verfügung bereits vollzogenen und noch aufrechten Exekution begründete ein aufrechtes rechtliches Interesse an einer sachlichen Erledigung des Rechtsmittels gegen die den Provisorialantrag abweisende Rekursentscheidung.« Einordnung: Rechtsschutzbedürfnis der einstweiligen Verfügung; betrifft §§ 378 ff., nicht modelliert.
* § 373, RS0106425 wie bei § 370.
* § 373, OGH **RS0001148** (`ECLI:AT:OGH0002:1983:RS0001148`, 3Ob3/83; 3Ob372/97w; 1997-12-17): »Wenn ein Exekutionstitel seine Eigung als Titel für eine Befriedigungsexekution verliert, jedoch seine Eignung als Grundlage einer Sicherungsexekution nach § 371 EO behält, dann kann die zunächst richtig als Exekution zur Befriedigung bewilligte Exekution in eine solche zur Sicherstellung umgewandelt und bei der Fahrnisexekution nach § 374 Abs 1 EO auf die Pfändung, allenfalls Verwahrung der Gegenstände des beweglichen Vermögens beschränkt werden. In einem solchen Fall darf die Exekution daher auf Grund eines Antrages des Verpflichteten nicht ohne weiteres nach § 39 Abs 1 Z 1 EO eingestellt werden; das Gericht muss dem betreibenden Gläubiger vielmehr die Gelegenheit geben, sich zu einem solchen Einstellungsantrag des Verpflichteten binnen einer zu erteilenden Frist zu äußern.« Einordnung: Umwandlung in eine Sicherungsexekution (`umwandlung371`, Spannung).
* § 373, OGH **RS0004865** (`ECLI:AT:OGH0002:1984:RS0004865`, 7Ob506/84; 4Ob353/84; 5Ob646/89; 3Ob47/93; 1993-09-15): »Im Hinblick auf die Bestimmung des § 373 EO ist durch die Aufhebung eines Versäumungsurteiles auf Grund eines Widerspruches nach § 397 a ZPO das Rechtsschutzinteresse des Beklagten an einer Erledigung seiner Nichtigkeitsberufung gegen dieses Versäumungsurteil nicht weggefallen.« Einordnung: Rechtsschutzinteresse an der Nichtigkeitsberufung; Rechtsmittel, nicht modelliert.
* § 373, OGH **RS0001158** (`ECLI:AT:OGH0002:1983:RS0001158`, 3Ob3/83; 1983-01-26): »Spricht sich der betreibende Gläubiger deshalb gegen den Einstellungsantrag aus, weil er dann, wenn der Beklagte binnen 14 Tagen nach der Zustellung der schriftlichen Ausfertigung des Versäumungsurteils gegen dieses Widerspruch erhoben hätte, Exekution zur Sicherung nach § 371 Z 1 EO hätte beantragen können, hindert diese Willensäußerung des betreibenden Gläubigers die gänzliche Einstellung der Exekution, die auch ohne ausdrücklichen Antrag des betreibenden Gläubigers in eine Sicherungsexekution umzuwandeln ist.« Einordnung: Umwandlung ohne ausdrücklichen Antrag (`umwandlung371`, Spannung).
* § 373, OGH **RS0004866** (`ECLI:AT:OGH0002:1982:RS0004866`, 3Ob20/82 (3Ob21/82); 1982-02-24): »Besteht im Falle der Sicherungsexekution auf Grund des über Widerspruch aufgehobenen Versäumungsurteiles kein Zweifel, was die betreibende Partei mit der hinsichtlich der Befristung der Sicherungsexekutionen gebrauchten Formulierung tatsächlich gemeint hat, nämlich nicht den Eintritt der Vollstreckbarkeit des - endgültig - aufgehobenen Versäumungsurteiles, sondern den Eintritt der Vollstreckbarkeit des im fortgesetzten Titelverfahren ergehenden Urteiles, ist es Sache des Gerichtes gemäß § 375 Abs 2 EO dementsprechend den Zeitraum, für dessen Dauer die Sicherungsexekution gewährt wird, anzugeben.« Einordnung: Zeitraum der Sicherung bei aufgehobenem Versäumungsurteil; betrifft § 375 Abs 2, nicht Gegenstand dieses Moduls.
* § 373, OGH **RS0004868** (`ECLI:AT:OGH0002:1949:RS0004868`, 3Ob369/49; 2Ob932/52 (2Ob933/52); 1952-12-23): »Eine sinngemäße Anwendung dieser Bestimmung ist bei Unterhaltsforderungen außerehelicher Kinder nicht möglich.« Einordnung: Keine sinngemäße Anwendung des § 373 auf Unterhalt außerehelicher Kinder (1952, frühere Rechtslage als Folgerung); nicht modelliert.

## Spannungen

### Gefährdung nur bei Insolvenznähe, Exekutionen oder Verschlechterung
**Art:** Einschränkung

**Wortlaut:** § 370 EO (`NOR40233882`): „Zur Sicherung von Geldforderungen kann auf Grund der von inländischen Zivilgerichten in nicht streitigen Rechtsangelegenheiten erlassenen, einstweilen noch nicht vollziehbaren Verfügungen, sowie auf Grund von Endurteilen und Zahlungsaufträgen inländischer Zivilgerichte schon vor Eintritt ihrer Rechtskraft oder vor Ablauf der für die Leistung bestimmten Frist auf Antrag die Vornahme von Exekutionshandlungen bewilligt werden, wenn dem Gericht glaubhaft gemacht wird, dass ohne diese die Einbringung der gerichtlich zuerkannten Geldforderung vereitelt oder erheblich erschwert werden würde oder dass zum Zweck ihrer Einbringung die Entscheidung in Staaten vollstreckt werden müsste, in denen die Vollstreckung des Anspruchs weder durch völkerrechtliche Verträge noch durch Unionsrecht gesichert ist.“

**Rechtsprechung:** OGH RS0004606, 3Ob117/86, 2020-07-08: »Die in § 370 EO geforderte und ausreichende objektive Gefährdung liegt aber nur vor, wenn der Verpflichtete schon nahe einer Insolvenz steht, wenn er von Exekutionen verfolgt wird oder wenn sonst Umstände vorliegen, die zu einer ständigen Verschlechterung der Befriedigungslage führen.« Daneben OGH RS0004635, 3Ob150/72, 2020-07-08: »Gefährdung der Einbringlichkeit kann einerseits in der schlechten Vermögenslage des Schuldners liegen, wodurch das Zuvorkommen anderer Gläubiger oder die Konkurseröffnung zu befürchten ist, sie kann andererseits aber auch in Handlung des Schuldners bestehen, durch die die Einbringung der Geldforderung des Gläubigers vereitelt oder erheblich erschwert werden könnte (3Ob 268/60).«

**Modell:** Die erste Linie begrenzt die Gefährdung auf drei Umstände, die zweite nennt auch eine Handlung des Schuldners. `gefahrNachUmstaenden370` gibt ohne jeden Umstand ‚nein‘, sonst offen (RS0005118: Einzelfall); die Wertung der Gefährdung bleibt Eingabe.

### Zustellung des Wechselzahlungsauftrags
**Art:** Einschränkung

**Wortlaut:** § 370 EO (`NOR40233882`): „Zur Sicherung von Geldforderungen kann auf Grund der von inländischen Zivilgerichten in nicht streitigen Rechtsangelegenheiten erlassenen, einstweilen noch nicht vollziehbaren Verfügungen, sowie auf Grund von Endurteilen und Zahlungsaufträgen inländischer Zivilgerichte schon vor Eintritt ihrer Rechtskraft oder vor Ablauf der für die Leistung bestimmten Frist auf Antrag die Vornahme von Exekutionshandlungen bewilligt werden, wenn dem Gericht glaubhaft gemacht wird, dass ohne diese die Einbringung der gerichtlich zuerkannten Geldforderung vereitelt oder erheblich erschwert werden würde oder dass zum Zweck ihrer Einbringung die Entscheidung in Staaten vollstreckt werden müsste, in denen die Vollstreckung des Anspruchs weder durch völkerrechtliche Verträge noch durch Unionsrecht gesichert ist.“

**Rechtsprechung:** OGH RS0004611, 3Ob106/80, 2013-05-21: »Auf Grund eines noch nicht zugestellten Wechselzahlungsauftrages darf die Exekution zur Sicherstellung nicht bewilligt werden. An dieser Rechtslage hat auch das Konsumentenschutzgesetz nichts geändert.«

**Modell:** Der Wortlaut verlangt die Zustellung nicht. `mangel370` sperrt nur in der Sicht der Rechtsprechung; beide Sichten zusammen sind offen (`bewilligung370_beispiele`, `bewilligung371_beispiele`).

### Übergang in die Befriedigungsexekution
**Art:** Ergänzung

**Wortlaut:** § 370 EO (`NOR40233882`): „Zur Sicherung von Geldforderungen kann auf Grund der von inländischen Zivilgerichten in nicht streitigen Rechtsangelegenheiten erlassenen, einstweilen noch nicht vollziehbaren Verfügungen, sowie auf Grund von Endurteilen und Zahlungsaufträgen inländischer Zivilgerichte schon vor Eintritt ihrer Rechtskraft oder vor Ablauf der für die Leistung bestimmten Frist auf Antrag die Vornahme von Exekutionshandlungen bewilligt werden, wenn dem Gericht glaubhaft gemacht wird, dass ohne diese die Einbringung der gerichtlich zuerkannten Geldforderung vereitelt oder erheblich erschwert werden würde oder dass zum Zweck ihrer Einbringung die Entscheidung in Staaten vollstreckt werden müsste, in denen die Vollstreckung des Anspruchs weder durch völkerrechtliche Verträge noch durch Unionsrecht gesichert ist.“

**Rechtsprechung:** OGH RS0004696, 2Ob880/52, 2012-09-19: »Übergang der Exekution zur Sicherstellung in eine solche auf Befriedigung nach Eintritt der Vollstreckbarkeit des Titels ohne neuerlichen Exekutionsbewilligungsantrag.« Und OGH RS0004600, 3Ob10/72, 2010-10-13: »Die beantragte Exekution zur Sicherstellung nach § 371 (hier Z 2) EO kann auch dann bewilligt werden, wenn der Titel (hier WZA) im Zeitpunkt der Entscheidung schon vollstreckbar ist. Die Sicherungsexekution geht sofort (mit der Bewilligung) von selbst in eine Exekution zur Hereinbringung über.«

**Modell:** Nur `uebergang370` in der Sicht der Rechtsprechung gibt den Übergang mit der Vollstreckbarkeit (`uebergang370_beispiele`); der Wortlaut sagt nichts.

### Prüfung der schon bestehenden Sicherung bei der Bewilligung
**Art:** Ergänzung

**Wortlaut:** § 370 EO (`NOR40233882`): „Zur Sicherung von Geldforderungen kann auf Grund der von inländischen Zivilgerichten in nicht streitigen Rechtsangelegenheiten erlassenen, einstweilen noch nicht vollziehbaren Verfügungen, sowie auf Grund von Endurteilen und Zahlungsaufträgen inländischer Zivilgerichte schon vor Eintritt ihrer Rechtskraft oder vor Ablauf der für die Leistung bestimmten Frist auf Antrag die Vornahme von Exekutionshandlungen bewilligt werden, wenn dem Gericht glaubhaft gemacht wird, dass ohne diese die Einbringung der gerichtlich zuerkannten Geldforderung vereitelt oder erheblich erschwert werden würde oder dass zum Zweck ihrer Einbringung die Entscheidung in Staaten vollstreckt werden müsste, in denen die Vollstreckung des Anspruchs weder durch völkerrechtliche Verträge noch durch Unionsrecht gesichert ist.“

**Rechtsprechung:** OGH RS0004702, 2Ob470/36, 2011-02-23: »Bei der Entscheidung über den Antrag auf Bewilligung der Exekution zur Sicherstellung ist noch nicht zu prüfen, ob die zu sichernde Forderung berichtigt oder hinlänglich sichergestellt ist.« Daneben OGH RS0004754, 3Ob29/91, 2011-02-23: »Die betreibende Partei ist nicht verpflichtet, schon in ihrem Exekutionsantrag darzutun, dass keine hinlängliche Sicherstellung gegeben sei; es ist dann dem Verpflichteten anheimgestellt, bei fehlenden Sicherungsbedürfnissen einen Aufhebungsantrag zu stellen. In einem klaren und offenkundigen Fall kann aber schon die Bewilligung der Sicherungsexekution verweigert werden.«

**Modell:** `verweigerung370`: nach dem Wortlaut nicht geregelt, nach der Rechtsprechung Verweigerung nur im klaren und offenkundigen Fall (Wertung).

### Verfahrenshilfeantrag statt Erhebung des Rechtsmittels
**Art:** Ergänzung

**Wortlaut:** § 371a Satz 1 EO (`NOR40237135`): „Auf Grund von Endurteilen erster oder zweiter Instanz, wider die Berufung oder Revision erhoben wurde, sind Exekutionshandlungen zur Sicherung von Geldforderungen ohne die im § 370 geforderte Bescheinigung auch dann zulässig, wenn der betreibende Gläubiger eine vom Gericht nach freiem Ermessen zu bestimmende Sicherheit für den dem Verpflichteten durch die Exekutionshandlungen drohenden Schaden (§ 376 Abs. 2) leistet.“

**Rechtsprechung:** OGH RS0130359, 3Ob136/15v, 2015-07-15: »Der in § 371a EO geforderten Erhebung einer Berufung oder Revision ist die Stellung eines Verfahrenshilfeantrags samt Beigabe eines Rechtsanwalts zur Erhebung einer Berufung oder Revision gleichzuhalten.«

**Modell:** `zulaessigNach371a` gibt in der Sicht der Rechtsprechung bei beantragter Verfahrenshilfe samt Beigabe eines Rechtsanwalts ‚besteht‘, nach dem Wortlaut nicht geregelt (`zulaessigNach371a_beispiele`).

### Prozesskosten des siegreichen Beklagten
**Art:** Gerichte

**Wortlaut:** § 371a Satz 1 EO (`NOR40237135`): „Auf Grund von Endurteilen erster oder zweiter Instanz, wider die Berufung oder Revision erhoben wurde, sind Exekutionshandlungen zur Sicherung von Geldforderungen ohne die im § 370 geforderte Bescheinigung auch dann zulässig, wenn der betreibende Gläubiger eine vom Gericht nach freiem Ermessen zu bestimmende Sicherheit für den dem Verpflichteten durch die Exekutionshandlungen drohenden Schaden (§ 376 Abs. 2) leistet.“

**Rechtsprechung:** OGH RS0004832, 1Ob542/35, 1994-09-07: »Nur der Kläger kann zur Sicherung seiner Geldforderung, nicht aber der siegreiche Beklagte zur Sicherung seiner Prozesskostenforderung die Sicherungsexekution nach dem § 371 a EO in Anspruch nehmen.« Dagegen OGH RS0102854, 3Ob23/94, 1994-09-07: »Auch für die dem Beklagten zuerkannten Prozeßkosten kann nach § 371a EO Exekution bewilligt werden.«

**Modell:** Die Rechtssätze widersprechen einander; `zulaessigNach371a` gibt schon in der Sicht der Rechtsprechung offen, nach dem Wortlaut ‚besteht‘.

### Pflicht statt Zulässigkeit
**Art:** Ergänzung

**Wortlaut:** § 371a Satz 1 EO (`NOR40237135`): „Auf Grund von Endurteilen erster oder zweiter Instanz, wider die Berufung oder Revision erhoben wurde, sind Exekutionshandlungen zur Sicherung von Geldforderungen ohne die im § 370 geforderte Bescheinigung auch dann zulässig, wenn der betreibende Gläubiger eine vom Gericht nach freiem Ermessen zu bestimmende Sicherheit für den dem Verpflichteten durch die Exekutionshandlungen drohenden Schaden (§ 376 Abs. 2) leistet.“

**Rechtsprechung:** OGH RS0004814, 1Ob594/54, 1989-11-15: »§ 371 a EO stellt es nicht in das Belieben des Gerichtes, die Exekution zur Sicherstellung zu bewilligen. Bei Vorliegen der gesetzlichen Voraussetzungen hat das Gericht den Antrag zu bewilligen. Exekution zur Sicherstellung durch Zweitverbot.«

**Modell:** `pflicht371a` gibt nur nach der Rechtsprechung eine Pflicht (`pflicht371a_beispiele`).

### Form der Sicherheit
**Art:** Ergänzung

**Wortlaut:** § 371a Satz 2 EO (`NOR40237135`): „Vor Nachweis des gerichtlichen Erlages der zu leistenden Sicherheit darf mit dem Vollzuge der Exekutionshandlungen nicht begonnen werden.“

**Rechtsprechung:** OGH RS0107697, 3Ob4/97b, 2026-04-29: »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält. Wird sie nicht rechtzeitig prolongiert, ist das Gericht verpflichtet, sie rechtzeitig abzurufen.«

**Modell:** Der Wortlaut setzt den gerichtlichen Erlag voraus; `eignung371a` führt die Bankgarantie ohne Bedingungen und Effektivklauseln nur in der Sicht der Rechtsprechung (RS0002277, siehe §§ 374 bis 377).

### Folge des verfrühten Vollzugs
**Art:** Ergänzung

**Wortlaut:** § 371a Satz 2 EO (`NOR40237135`): „Vor Nachweis des gerichtlichen Erlages der zu leistenden Sicherheit darf mit dem Vollzuge der Exekutionshandlungen nicht begonnen werden.“

**Rechtsprechung:** OGH RS0102848, 3Ob23/94, 1994-09-07: »Wurden Exekutionshandlungen vor dem Erlag der Sicherheit vollzogen, so sind sie über Antrag selbst dann aufzuheben, wenn in der Zwischenzeit der Exekutionstitel in Rechtskraft erwuchs oder nach dem Exekutionsvollzug die Sicherheit erlegt wurde.«

**Modell:** Die Norm ordnet nur die Sperre an; die Aufhebung auf Antrag gibt allein `aufhebung371a` in der Sicht der Rechtsprechung (`aufhebung371a_beispiele`).

### Vollstreckbarkeit und Geldleistung bei § 372
**Art:** Einschränkung

**Wortlaut:** § 372 EO (`NOR40233885`): „Zur Sicherung noch nicht fälliger Unterhaltsansprüche und noch nicht fälliger Geldrenten wegen Tötung, Verletzung des Körpers oder der Gesundheit kann, soweit § 291c Abs. 1 nicht anzuwenden ist, zugleich mit der Exekution zur Hereinbringung fälliger Beträge Exekution zur Sicherung der innerhalb eines Jahres fällig werdenden Beträge begehrt werden.“

**Rechtsprechung:** OGH RS0004862, 3Ob64/85, 2005-11-24: »Zur Exekutionsführung nach § 372 Abs 1 EO muß der Exekutionstitel zwar nicht unbedingt rechtskräftig, wohl aber - anders als nach §§ 370 bis 371 a EO - vollstreckbar sein.« Und OGH RS0001146, 3Ob47/77, 2002-05-24: »Die Vorschriften des § 1418 Satz 2 ABGB, wonach Alimente wenigstens auf einen Monat im voraus bezahlt werden, findet nur Anwendung, wenn Unterhalt in Geld zu leisten ist. Auch die Exekution zur Sicherstellung nach § 372 EO ist nur zugunsten von Unterhaltsansprüchen in Form einer Geldrente zulässig. Die Erzwingung künftiger, nicht in Geld bestehender Leistungen dieser Art ist daher mangels Fälligkeit unzulässig.«

**Modell:** Der Wortlaut nennt weder die Vollstreckbarkeit noch bei Unterhalt die Geldform; `zulaessigNach372` schließt beides nur in der Sicht der Rechtsprechung aus (`zulaessig372_beispiele`).

### Künftige Unterhaltsraten und § 371
**Art:** Einschränkung

**Wortlaut:** § 371 Satz 1 EO (`NOR40233883`): „Selbst ohne solche Bescheinigung ist die Vornahme von Exekutionshandlungen zur Sicherung von Geldforderungen auf Antrag zu bewilligen:“

**Rechtsprechung:** OGH RS0004758, 3Ob64/85, 1985-07-24: »Eine gewöhnliche Exekution zur Sicherstellung nach § 371 EO gibt es immer nur für den schon fälligen Unterhaltsrückstand, nicht aber für erst künftig fällig werdende Unterhaltsraten. Daß § 372 EO im Abschnitt über die Exekution zur Sicherstellung aufscheint, obwohl es sich nicht um den gewöhnlichen Fall einer solchen handelt, kann daran nichts ändern.«

**Modell:** `bewilligungNach371` schließt künftige Raten nur in der Sicht der Rechtsprechung aus.

### Deutscher Titel
**Art:** Ergänzung

**Wortlaut:** § 370 EO (`NOR40233882`): „Zur Sicherung von Geldforderungen kann auf Grund der von inländischen Zivilgerichten in nicht streitigen Rechtsangelegenheiten erlassenen, einstweilen noch nicht vollziehbaren Verfügungen, sowie auf Grund von Endurteilen und Zahlungsaufträgen inländischer Zivilgerichte schon vor Eintritt ihrer Rechtskraft oder vor Ablauf der für die Leistung bestimmten Frist auf Antrag die Vornahme von Exekutionshandlungen bewilligt werden, wenn dem Gericht glaubhaft gemacht wird, dass ohne diese die Einbringung der gerichtlich zuerkannten Geldforderung vereitelt oder erheblich erschwert werden würde oder dass zum Zweck ihrer Einbringung die Entscheidung in Staaten vollstreckt werden müsste, in denen die Vollstreckung des Anspruchs weder durch völkerrechtliche Verträge noch durch Unionsrecht gesichert ist.“

**Rechtsprechung:** OGH RS0084564, 3Ob57/95, 1995-12-21: »Ob bei deutschem Titel für die Bewilligung der Exekution zur Sicherstellung die Gefährdung des zu sichernden Anspruches glaubhaft gemacht werden muß, ist vom österreichischen Gericht nach den §§ 370 bis 371a EO zu beurteilen. Auf ein im Urkundenverfahren nach den §§ 592 ff dZPO ergangenes Vorbehaltsurteil ist § 371 EO anzuwenden.«

**Modell:** Der Wortlaut nennt inländische Zivilgerichte; die Ziffern des § 371 und § 373 knüpfen an die österreichische Verfahrensordnung an. `inlaendisch370` behandelt einen deutschen Titel nur in der Sicht der Rechtsprechung wie einen inländischen (§§ 370 bis 371a); § 373 nimmt nur inländische Titel. Der Rechtssatz betrifft die Bescheinigung der Gefährdung und § 371; ob und wann ein deutscher Titel in Österreich vollstreckbar ist, sagt er nicht. `vollstreckbar370` gibt darum auch für ihn höchstens offen (`uebergang370_ausland`).

### Umwandlung in die Exekution zur Sicherstellung
**Art:** Ergänzung

**Wortlaut:** § 371 Satz 1 EO (`NOR40233883`): „Selbst ohne solche Bescheinigung ist die Vornahme von Exekutionshandlungen zur Sicherung von Geldforderungen auf Antrag zu bewilligen:“

**Rechtsprechung:** OGH RS0001148, 3Ob3/83, 1997-12-17: »Wenn ein Exekutionstitel seine Eigung als Titel für eine Befriedigungsexekution verliert, jedoch seine Eignung als Grundlage einer Sicherungsexekution nach § 371 EO behält, dann kann die zunächst richtig als Exekution zur Befriedigung bewilligte Exekution in eine solche zur Sicherstellung umgewandelt und bei der Fahrnisexekution nach § 374 Abs 1 EO auf die Pfändung, allenfalls Verwahrung der Gegenstände des beweglichen Vermögens beschränkt werden. In einem solchen Fall darf die Exekution daher auf Grund eines Antrages des Verpflichteten nicht ohne weiteres nach § 39 Abs 1 Z 1 EO eingestellt werden; das Gericht muss dem betreibenden Gläubiger vielmehr die Gelegenheit geben, sich zu einem solchen Einstellungsantrag des Verpflichteten binnen einer zu erteilenden Frist zu äußern.« Und OGH RS0001158, 3Ob3/83, 1983-01-26: »Spricht sich der betreibende Gläubiger deshalb gegen den Einstellungsantrag aus, weil er dann, wenn der Beklagte binnen 14 Tagen nach der Zustellung der schriftlichen Ausfertigung des Versäumungsurteils gegen dieses Widerspruch erhoben hätte, Exekution zur Sicherung nach § 371 Z 1 EO hätte beantragen können, hindert diese Willensäußerung des betreibenden Gläubigers die gänzliche Einstellung der Exekution, die auch ohne ausdrücklichen Antrag des betreibenden Gläubigers in eine Sicherungsexekution umzuwandeln ist.«

**Modell:** `umwandlung371` gibt nur in der Sicht der Rechtsprechung eine Umwandlung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚inländisch‘ bei § 371a:** Satz 1 wiederholt das Wort nicht, verweist aber auf § 370: Ein Titel, der nicht aus dem Inland ist, gibt bei sonst erfüllter Voraussetzung offen (`zulaessigNach371a`).
* **‚Zahlungsaufträge‘ (§ 370):** Ob auch der bedingte Zahlungsbefehl gemeint ist, sagt der Text nicht: `titelNach370` rechnet ihn offen.
* **Vierter Fall der Z 1 (§ 371):** Ob das Urteil zweiter Instanz ein bestätigtes sein muss: zwei Lesarten (`Lesart371`), `bewilligung371` gibt offen, wo sie abweichen.
* **‚nicht aberkannt oder deren Erlöschung noch nicht festgestellt‘ (§ 373):** zwei Lesarten (`Lesart373`). Ob eine nicht rechtskräftige Feststellung genügt, sagt § 373, anders als § 376 Abs 1 Z 3, nicht: offen (`festgestellt373`).
* **Herkunft des Titels bei § 372:** Die Bestimmung nennt anders als § 370 keine inländischen Gerichte; nach dem Wortlaut liest `zulaessigNach372` die Herkunft deshalb nicht. Nach der Rechtsprechung muss der Titel vollstreckbar sein (OGH RS0004862); das ist bei einem Titel nicht aus dem Inland höchstens offen (`vollstreckbar370`).
* **‚innerhalb eines Jahres‘ (§ 372):** ab dem Antrag oder ab der Bewilligung (`LesartJahr372`); der gleich bezeichnete Tag des Folgejahres zählt mit.
* **Tag des Nachweises (§ 371a Satz 2):** Die Reihenfolge innerhalb des Tages ist unbekannt: offen.
* **Strafgerichtliche Entscheidung nach bewilligter Wiederaufnahme (§ 371 Z 4):** Sie ist nach § 358 StPO aufgehoben, § 371 Z 4 lässt sie dennoch als Grundlage zu (`vorhanden370`).

## Befunde

* **Ohne Titel (`ohneTitel370_ausgeschlossen`):** Ist der Titel beseitigt, sind §§ 370, 371 und 371a für jede Geldforderung in jeder Sicht und Lesart ausgeschlossen; nur § 373 trägt dann noch.
* **Antrag (`ohneAntrag370_ausgeschlossen`):** Ohne Antrag sind alle drei ausgeschlossen.
* **Keine Geldforderung (`keineGeldforderung370`):** §§ 370 bis 371a und 373 regeln dann nichts.
* **§ 371a Satz 2 (`vorNachweis371a_ausgeschlossen`):** Vor dem Tag des Nachweises ist der Vollzug bei jedem Betrag ausgeschlossen.
* **Herkunft des Titels (`herkunft370_beispiele`):** Ein Titel aus einem anderen Staat trägt weder § 370 noch § 371 noch § 373; bei § 371a bleibt es offen.
* **Vollstreckbarkeit eines Titels nicht aus dem Inland (`vollstreckbar370_ausland`, `uebergang370_ausland`, `zulaessig372_ausland`):** Sie steht im Modell nie fest, weil dieses Modul die Vollstreckbarkeit nach österreichischem Verfahrensrecht rechnet und die im Ursprungsstaat nicht kennt; ob eine Vollstreckbarerklärung nötig und zu erteilen ist, rechnet `Vollstreckbarerklaerung403`. Der Übergang in die Exekution zur Befriedigung und die Exekution nach § 372 bestehen für einen solchen Titel, auch einen deutschen, in der Sicht der Rechtsprechung daher nie.
* **Alle vier Grundlagen (`erwirkbar370_beispiele`):** Jede trägt in einem Fall allein.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* ‚kann … bewilligt werden, wenn … glaubhaft gemacht wird‘ (§ 370) ist mit § 371a (‚die im § 370 geforderte Bescheinigung‘) als notwendige Bedingung gerechnet; ‚ist … zu bewilligen‘ (§§ 371, 373) als Pflicht.
* Beträge in Cent. Die Leistungsfrist, die Zustellung und der Stand der Rechtsmittel sind Tatsachen der Eingabe.
* Der Zeitraum des Jahres in § 372 grenzt Beträge ab und ist keine Frist für eine Handlung; ein Ende an einem freien Tag verschiebt sich nicht.
* Unmögliche Eingaben ergeben none: eine Sicherheit von null, eine Bewilligung vor dem Antrag, keine Rate oder eine Rate über 0 Cent.

## Mutationstest

`tools/mutiere.py`: 263 Mutanten, 195 gültig, 185 getötet, 10 überlebt, 68 ungültig. Die Überlebenden sind gleichbedeutend:

* `akt370`, Urteil zweiter Instanz ohne weiteres Rechtsmittel, ‚nein‘ zu ‚offen‘: Das Urteil ist dann rechtskräftig, ein hemmendes Rechtsmittel ändert an der Voraussetzung nichts.
* Vertauschte Argumente symmetrischer Verknüpfungen: `gefaehrdung370` (zwei), `gefahrNachUmstaenden370`, `bewilligung370`, `bewilligung371`, `bewilligungNach373` (zwei), `bewilligung373`.
* `zulaessig372`, verneinte Forderungsexekution auf der Wortlautseite: `zulaessigNach291c` liest sie nach dem Wortlaut nicht.

`verweigerung370_beispiele` und `uebergang370_ausland` bricht kein Werkzeug-Mutant; `verweigerung370`, `uebergang370` und `nebeneinander370` haben keinen gültigen. Fünf Handmutanten (Ausgang der Rechtsprechung und des Wortlauts bei `verweigerung370`, Übergang ohne Vollstreckbarkeit, Rangfolge und fehlender Zweig bei `nebeneinander370`) brechen `verweigerung370_beispiele`, `uebergang370_beispiele` und `erwirkbar370_beispiele`. Fünf weitere zur Herkunft (ein deutscher Titel wie ein inländischer, jeder wie ein inländischer, ein ausländischer nie vollstreckbar, die Herkunft beim Übergang und bei § 372 nicht gelesen) brechen `vollstreckbar370_ausland`, `uebergang370_ausland`, `uebergang370_herkunft_beispiele` und `zulaessig372_ausland`.

## Nicht modelliert

* Die Zeit nach der Bewilligung (Bestand bei Änderung der Prozesslage, RS0004680 Satz 2, RS0004792), Pfandrang und Einstellung (RS0108055), die Aufschiebung nach § 372 (RS0110415) und die Rechtsmittel.
* Die Höhe der Sicherheit nach § 371a (‚nach freiem Ermessen‘) und die Bewilligung der einzelnen Exekutionsmittel (§ 374, `Sicherungsexekution374`).
* Die Vollstreckbarkeit eines ausländischen Titels im Ursprungsstaat. Ob er eine Vollstreckbarerklärung braucht und ob sie zu erteilen ist, steht in `Vollstreckbarerklaerung403` (§§ 403 ff); `Herkunft370` unterscheidet das nicht, die Vollstreckbarkeit eines Titels nicht aus dem Inland ist deshalb höchstens offen.
* Unionsrecht, insbesondere ob die Verordnung (EU) Nr. 1215/2012 bei Titeln aus einem Mitgliedstaat Sicherungsmaßnahmen neben den §§ 370 ff zulässt: Der Text der Verordnung ist nicht gelesen.

Alle Stellen der §§ 370 bis 373 sind in Definitionen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 370, 371, 371a, 372, 373 EO, OGH RS0004832, RS0102848, RS0106425 | `ohneTitel370_ausgeschlossen`, `ohneAntrag370_ausgeschlossen`, `keineGeldforderung370`, `vorNachweis371a_ausgeschlossen`, `erwirkbar370_beispiele`, `bewilligung371_beispiele`, `zulaessig372_beispiele`

namespace AustrianLawLean.EO.Sicherstellung370

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Revisionserhebung505 (Revisionsart505 hemmungNachWortlaut)
open AustrianLawLean.ZPO.Zahlungsbefehl244 (Einspruchsstand zahlungsbefehlBleibt)
open AustrianLawLean.StPO.WiederaufnahmeVerfahren (Bewilligungsgrund aufhebungDesFruehrenUrteils)
open AustrianLawLean.EO.Exekutionstitel1 (Akt1 voraussetzung1)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Aufschiebung42 (ausschlussUeber44)
open AustrianLawLean.EO.Freibetrag291a (Forderung291c Zeitpunkt291c zulaessigNach291c)

/-! ## Der Titel und der Stand des Verfahrens -/

/-- Stand der Berufung gegen ein Urteil erster Instanz. -/
inductive Berufung371 where
  /-- Noch nicht erhoben, die Berufung ist noch möglich; ob die Verfahrenshilfe samt Beigabe eines Rechtsanwalts zur Erhebung der Berufung beantragt ist. -/
  | nichtErhoben (verfahrenshilfeBeantragt : Bool)
  /-- Berufung ist erhoben. -/
  | erhoben
  /-- Eine Berufung ist nicht mehr möglich. -/
  | ausgeschlossen
  deriving DecidableEq, Repr

/-- Stand der Revision gegen ein Urteil zweiter Instanz. -/
inductive Revision371 where
  /-- Noch nicht erhoben, aber noch möglich; ob die Verfahrenshilfe samt Beigabe eines Rechtsanwalts beantragt ist und ob ein die Exekution hemmendes Rechtsmittel gewährt ist (Wertung). -/
  | nichtErhoben (verfahrenshilfeBeantragt : Bool) (hemmendesGewaehrt : Wertung)
  /-- Erhoben, in einer der Arten des § 505 ZPO: ordentliche Revision, Antrag nach § 508 Abs 1 ZPO verbunden mit einer ordentlichen Revision, außerordentliche Revision. -/
  | erhoben (art : Revisionsart505)
  /-- Eine Revision ist nicht mehr möglich. -/
  | ausgeschlossen
  deriving DecidableEq, Repr

/-- Art des Urteils erster Instanz (§ 371 Z 1). -/
inductive Urteilsart371 where
  /-- Infolge Anerkenntnis ergangen (§ 395 ZPO). -/
  | anerkenntnis
  /-- Versäumungsurteil (§§ 396, 442 ZPO); ob Widerspruch erhoben ist. -/
  | versaeumung (widerspruchErhoben : Bool)
  /-- Ein anderes Endurteil, etwa ein streitiges. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Ein noch bestehendes Endurteil eines Zivilgerichts. -/
inductive Urteil371 where
  /-- Urteil erster Instanz. -/
  | erste (art : Urteilsart371) (berufung : Berufung371)
  /-- Urteil zweiter Instanz; ob es das Urteil erster Instanz bestätigt. -/
  | zweite (bestaetigt : Bool) (revision : Revision371)
  deriving DecidableEq, Repr

/-- Stand eines im Wechselverfahren erlassenen Zahlungsauftrags (§ 1 Z 2). -/
inductive Auftrag371 where
  /-- Erlassen, aber dem Beklagten noch nicht zugestellt. -/
  | nichtZugestellt
  /-- Zugestellt; ob die Frist ohne rechtzeitige Einwendungen abgelaufen ist. -/
  | zugestellt (fristOhneEinwendungenAbgelaufen : Wertung)
  deriving DecidableEq, Repr

/-- Stand eines im Mahnverfahren ergangenen bedingten Zahlungsbefehls. -/
inductive Mahnstand371 where
  /-- Kein Antrag auf Wiedereinsetzung; Stand des Einspruchs. -/
  | ohneWiedereinsetzung (e : Einspruchsstand)
  /-- Die Einspruchsfrist ist versäumt, der Beklagte hat die Wiedereinsetzung in den vorigen Stand zur Erhebung des Einspruchs beantragt. -/
  | wiedereinsetzungBeantragt
  deriving DecidableEq, Repr

/-- Stand einer strafgerichtlichen Entscheidung über privatrechtliche Ansprüche. -/
inductive Strafstand371 where
  /-- Noch nicht rechtskräftig. -/
  | nichtRechtskraeftig
  /-- Rechtskräftig, keine Wiederaufnahme bewilligt. -/
  | rechtskraeftig
  /-- Die Wiederaufnahme des Strafverfahrens ist bewilligt (Grundlage nach der StPO). -/
  | wiederaufnahmeBewilligt (g : Bewilligungsgrund)
  deriving DecidableEq, Repr

/-- Ob das Gericht etwas (die Aberkennung oder das Erlöschen der Forderung) festgestellt hat (§ 373, § 376 Abs 1 Z 3). -/
inductive Feststellung373 where
  /-- Nicht festgestellt. -/
  | keine
  /-- Ausgesprochen, aber noch nicht rechtskräftig. -/
  | nichtRechtskraeftig
  /-- Rechtskräftig ausgesprochen. -/
  | rechtskraeftig
  deriving DecidableEq, Repr

/-- Der Titel und der Stand des Verfahrens, aus dem §§ 370, 371, 371a und 373 lesen. -/
inductive Stand370 where
  /-- Verfügung eines Zivilgerichts in einer nicht streitigen Rechtsangelegenheit; ob sie schon vollziehbar ist. -/
  | ausserstreit (vollziehbar : Wertung)
  /-- Endurteil eines Zivilgerichts. -/
  | endurteil (u : Urteil371)
  /-- Im Wechselverfahren erlassener Zahlungsauftrag (§ 1 Z 2). -/
  | zahlungsauftrag (a : Auftrag371)
  /-- Im Mahnverfahren ergangener bedingter Zahlungsbefehl (§ 1 Z 3). -/
  | zahlungsbefehl (m : Mahnstand371)
  /-- Strafgerichtliche Entscheidung über privatrechtliche Ansprüche (§ 1 Z 8). -/
  | strafgericht (s : Strafstand371)
  /-- Ein anderer Exekutionstitel, etwa ein Vergleich, ein Notariatsakt oder ein Unterlassungsauftrag; ob er vollstreckbar ist. -/
  | anderer (vollstreckbar : Wertung)
  /-- Versäumungsurteil, das infolge des Widerspruchs aufgehoben ist (§ 373); ob die Geldforderung aberkannt und ob ihre Erlöschung festgestellt ist. -/
  | aufgehobenNachWiderspruch (aberkannt erloschen : Feststellung373)
  /-- Aus einem anderen Grund wirksam beseitigt, etwa vom Berufungsgericht aufgehoben, wenn auch noch nicht rechtskräftig. -/
  | beseitigt
  deriving DecidableEq, Repr

/-- Wo der Titel errichtet ist. -/
inductive Herkunft370 where
  /-- Inland. -/
  | inland
  /-- Deutschland. -/
  | deutschland
  /-- Ein anderer Staat. -/
  | andererStaat
  deriving DecidableEq, Repr

/-- Was gesichert werden soll. -/
inductive Forderung370 where
  /-- Eine schon entstandene Geldforderung. -/
  | geld
  /-- Künftig fällig werdende Unterhaltsraten in Geld. -/
  | kuenftigeUnterhaltsraten
  /-- Keine Geldforderung. -/
  | keineGeldforderung
  deriving DecidableEq, Repr

/-- Ein Titel mit seinem Stand, der Herkunft und der Forderung, die gesichert werden soll. -/
structure Titel370 where
  /-- Art des Titels und Stand des Verfahrens. -/
  stand : Stand370
  /-- Die für die Leistung bestimmte Frist ist abgelaufen. -/
  leistungsfristAbgelaufen : Bool
  /-- Wo der Titel errichtet ist. -/
  herkunft : Herkunft370
  /-- Die Forderung, die gesichert werden soll. -/
  forderung : Forderung370
  deriving DecidableEq, Repr

/-- Ist ein Endurteil rechtskräftig? Ein Urteil erster Instanz, wenn keine Berufung mehr möglich und (beim Versäumungsurteil) kein Widerspruch erhoben ist; ein Urteil zweiter Instanz, wenn keine Revision mehr möglich ist. Eine erhobene Revision hemmt nach § 505 Abs 3 ZPO den Eintritt der Rechtskraft (`Revisionserhebung505.hemmungNachWortlaut`, rechtzeitig erhoben).
    * Baustein für §§ 370 und 371. -/
def rechtskraft370 : Urteil371 → Bool
  | .erste (.versaeumung true) _ => false
  | .erste _ .ausgeschlossen => true
  | .erste _ _ => false
  | .zweite _ .ausgeschlossen => true
  | .zweite _ (.nichtErhoben _ _) => false
  | .zweite _ (.erhoben art) => (hemmungNachWortlaut art true).rechtskraft != .besteht

/-- Der Titel als Akt des § 1 (`Exekutionstitel1.Akt1`), soweit er dort steht: beim Urteil zweiter Instanz ist ein hemmendes Rechtsmittel gewährt, wenn die erhobene Revision nach § 505 ZPO die Vollstreckbarkeit hemmt (die außerordentliche hemmt sie nicht). none: kein bestehender Titel dieser Art oder ein anderer Titel.
    * Baustein für §§ 370 und 371. -/
def akt370 : Stand370 → Option Akt1
  | .ausserstreit v => some (.ausserstreitbeschluss v)
  | .endurteil u =>
    let hemmend : Wertung := match u with
      | .erste _ _ => .ja
      | .zweite _ (.nichtErhoben _ h) => h
      | .zweite _ (.erhoben art) => Wertung.ofBool ((hemmungNachWortlaut art true).vollstreckbarkeit = .besteht)
      | .zweite _ .ausgeschlossen => .nein
    some (.urteil (Wertung.ofBool (rechtskraft370 u)) hemmend)
  | .zahlungsauftrag .nichtZugestellt => some (.zahlungsauftragWechsel .nein)
  | .zahlungsauftrag (.zugestellt f) => some (.zahlungsauftragWechsel f)
  | .zahlungsbefehl (.ohneWiedereinsetzung e) => some (.zahlungsbefehl (Wertung.ofBool (zahlungsbefehlBleibt e = .besteht)))
  | .zahlungsbefehl .wiedereinsetzungBeantragt => some (.zahlungsbefehl .ja)
  | .strafgericht .nichtRechtskraeftig => some (.strafgerichtserkenntnis .nein .kostenOderPrivatrecht)
  | .strafgericht .rechtskraeftig => some (.strafgerichtserkenntnis .ja .kostenOderPrivatrecht)
  | .strafgericht (.wiederaufnahmeBewilligt _) => none
  | .anderer _ => none
  | .aufgehobenNachWiderspruch _ _ => none
  | .beseitigt => none

/-- **§ 1 Z 1 bis 3, 6 und 8 mit §§ 370 und 371:** Ist der Titel schon vollstreckbar, sodass die Befriedigungsexekution möglich ist? Die Voraussetzung der Ziffer (`Exekutionstitel1.voraussetzung1`) und der Ablauf der Leistungsfrist. Ein beseitigter Titel ist nicht vollstreckbar. Ein Titel nicht aus dem Inland (auch ein deutscher: OGH RS0084564 sagt dazu nichts) ist höchstens ‚offen‘: Ob er im Ursprungsstaat vollstreckbar und hier für vollstreckbar erklärt ist, liest die Funktion nicht (ob er die Erklärung braucht: `Vollstreckbarerklaerung403.bedarf403`).
    * Baustein für §§ 370 bis 372. -/
def vollstreckbar370 (t : Titel370) : Wertung :=
  let v := match t.stand, akt370 t.stand with
    | .anderer v, _ => v
    | _, some a => voraussetzung1 a
    | _, none => .nein
  let imInland : Wertung := if t.herkunft = .inland then .ja else .offen
  Wertung.und imInland (Wertung.und v (Wertung.ofBool t.leistungsfristAbgelaufen))

/-- Liegt noch ein Titel vor, auf dessen Grund bewilligt werden könnte (OGH RS0106425: ohne Titel keine Exekution zur Sicherstellung, auch wenn die Beseitigung noch nicht rechtskräftig ist)? Beseitigt sind das infolge des Widerspruchs aufgehobene Versäumungsurteil (dafür gilt § 373), der durch rechtzeitigen Einspruch außer Kraft getretene Zahlungsbefehl und der sonst beseitigte Titel. Die strafgerichtliche Entscheidung nach bewilligter Wiederaufnahme zählt hier als vorhanden, weil § 371 Z 4 sie ausdrücklich genügen lässt.
    * Baustein für §§ 370, 371 und 371a. -/
def vorhanden370 : Stand370 → Bool
  | .aufgehobenNachWiderspruch _ _ => false
  | .beseitigt => false
  | .zahlungsbefehl (.ohneWiedereinsetzung e) => zahlungsbefehlBleibt e != .ausgeschlossen
  | _ => true

/-- Fehlt der Bewilligung etwas, das jede Grundlage verlangt (je Sicht)? Der Antrag (‚auf Antrag‘; nach OGH RS0004712 ein ausdrücklicher Antrag auf Exekution zur Sicherstellung) und ein noch vorhandener Titel (`vorhanden370`). Nach der **Rechtsprechung** auch die Zustellung des Wechselzahlungsauftrags (OGH RS0004611, über `Wechselmandat555.sicherstellungsexekutionVorZustellung556`); der **Wortlaut** nennt sie nicht.
    * Baustein für §§ 370, 371 und 371a. -/
def mangel370 (s : Sicht5b) (st : Stand370) (antrag : Bool) : Bool :=
  let zustellungFehlt := match s, st with
    | .rechtsprechung, .zahlungsauftrag a =>
      ZPO.Wechselmandat555.sicherstellungsexekutionVorZustellung556 (a != .nichtZugestellt) = .ausgeschlossen
    | _, _ => false
  !antrag || !vorhanden370 st || zustellungFehlt

/-! ## Gefährdung und Bewilligung nach § 370 -/

/-- Was für die Gefährdung nach § 370 glaubhaft gemacht ist (Wertungen des Gerichts). -/
structure Gefahr370 where
  /-- Ohne die Exekutionshandlungen würde die Einbringung vereitelt. -/
  vereitelt : Wertung
  /-- Ohne sie würde die Einbringung erheblich erschwert. -/
  erheblichErschwert : Wertung
  /-- Die Entscheidung müsste zur Einbringung in einem anderen Staat vollstreckt werden. -/
  auslandsvollstreckung : Wertung
  /-- Die Vollstreckung ist dort durch völkerrechtliche Verträge gesichert. -/
  vertraglichGesichert : Wertung
  /-- Die Vollstreckung ist dort durch Unionsrecht gesichert. -/
  unionsrechtlichGesichert : Wertung
  deriving DecidableEq, Repr

/-- **§ 370 (Bescheinigung):** Ist die Gefährdung glaubhaft gemacht? ‚vereitelt oder erheblich erschwert‘ **oder** Vollstreckung in Staaten, in denen sie ‚weder durch völkerrechtliche Verträge noch durch Unionsrecht gesichert ist‘ (eine der beiden Sicherungen nimmt diesen Fall weg).
    * @key p370/t1 -/
def gefaehrdung370 (g : Gefahr370) : Wertung :=
  Wertung.oder (Wertung.oder g.vereitelt g.erheblichErschwert)
    (Wertung.und g.auslandsvollstreckung (Wertung.nicht (Wertung.oder g.vertraglichGesichert g.unionsrechtlichGesichert)))

/-- Umstände, an die die Rechtsprechung die Gefährdung nach § 370 knüpft (Wertungen). -/
structure Umstaende370 where
  /-- Der Verpflichtete steht nahe einer Insolvenz. -/
  insolvenznaehe : Wertung
  /-- Er wird von Exekutionen verfolgt. -/
  exekutionen : Wertung
  /-- Sonstige Umstände führen zu einer ständigen Verschlechterung der Befriedigungslage. -/
  verschlechterung : Wertung
  /-- Eine Handlung des Schuldners könnte die Einbringung vereiteln oder erheblich erschweren. -/
  handlungDesSchuldners : Wertung
  deriving DecidableEq, Repr

/-- **§ 370, Rechtsprechung zu ‚vereitelt oder erheblich erschwert‘:** Was folgt aus den Umständen? Liegt keiner vor, ‚nein‘ (OGH RS0004606: Gefährdung ‚nur‘ bei Insolvenznähe, Exekutionen oder ständiger Verschlechterung; OGH RS0004635: auch eine Handlung des Schuldners). Liegt einer vor, ‚offen‘: Die Umstände sind notwendig, nicht hinreichend, es kommt auf den Einzelfall an (OGH RS0005118); bei einer Handlung des Schuldners allein gehen RS0004606 und RS0004635 auseinander.
    * @key p370/t1 -/
def gefahrNachUmstaenden370 (u : Umstaende370) : Wertung :=
  if Wertung.oder (Wertung.oder u.insolvenznaehe u.exekutionen) (Wertung.oder u.verschlechterung u.handlungDesSchuldners) = .nein then .nein
  else .offen

/-- Gilt der Titel nach seiner Herkunft als inländischer (je Sicht)? Das Inland stets; Deutschland nur nach der **Rechtsprechung** (OGH RS0084564: §§ 370 bis 371a, § 371 auch auf das Vorbehaltsurteil); ein anderer Staat nicht.
    * Baustein für §§ 370, 371 und 371a. -/
def inlaendisch370 (s : Sicht5b) (h : Herkunft370) : Bool :=
  match s, h with
  | _, .inland => true
  | .rechtsprechung, .deutschland => true
  | _, _ => false

/-- **§ 370 (Titel, je Sicht):** Gehört der Titel zu denen des § 370? Einstweilen noch nicht vollziehbare Verfügungen in nicht streitigen Rechtsangelegenheiten; Endurteile und Zahlungsaufträge ‚schon vor Eintritt ihrer Rechtskraft oder vor Ablauf der für die Leistung bestimmten Frist‘. Ob ‚Zahlungsaufträge‘ auch den bedingten Zahlungsbefehl des Mahnverfahrens meint, sagt der Text nicht: ‚offen‘. ‚inländischer Zivilgerichte‘: Ein ausländischer Titel ist nach dem **Wortlaut** nicht erfasst; einen deutschen beurteilt die **Rechtsprechung** nach §§ 370 bis 371a (OGH RS0084564).
    * @key p370/t1 -/
def titelNach370 (s : Sicht5b) (t : Titel370) : Wertung :=
  let nochNicht (rechtskraeftig : Wertung) : Wertung :=
    Wertung.oder (Wertung.nicht rechtskraeftig) (Wertung.ofBool (!t.leistungsfristAbgelaufen))
  let art := match t.stand with
    | .ausserstreit v => Wertung.nicht v
    | .endurteil u => nochNicht (Wertung.ofBool (rechtskraft370 u))
    | .zahlungsauftrag .nichtZugestellt => .ja
    | .zahlungsauftrag (.zugestellt f) => nochNicht f
    | .zahlungsbefehl (.ohneWiedereinsetzung e) => Wertung.und .offen (nochNicht (Wertung.ofBool (zahlungsbefehlBleibt e = .besteht)))
    | .zahlungsbefehl .wiedereinsetzungBeantragt => Wertung.und .offen (nochNicht .ja)
    | _ => .nein
  Wertung.und (Wertung.ofBool (inlaendisch370 s t.herkunft)) art

/-- **§ 370 (je Sicht):** Kann die Exekution zur Sicherstellung nach § 370 bewilligt werden? ‚besteht‘ heißt: Die Bewilligung ist möglich (Befugnis des Gerichts). Nur für Geldforderungen und die Titel nach `titelNach370` (sonst nicht geregelt); ohne Antrag oder Titel ausgeschlossen (`mangel370`). Ohne glaubhaft gemachte Gefährdung ausgeschlossen: § 371a nennt sie ‚die im § 370 geforderte Bescheinigung‘.
    * @key p370/t1 -/
def bewilligungNach370 (s : Sicht5b) (t : Titel370) (antrag : Bool) (gefaehrdung : Wertung) : Ausgang :=
  if t.forderung = .keineGeldforderung then .nichtGeregelt
  else if mangel370 s t.stand antrag then .ausgeschlossen
  else match titelNach370 s t, gefaehrdung with
    | .nein, _ => .nichtGeregelt
    | .ja, .ja => .besteht
    | .ja, .nein => .ausgeschlossen
    | _, _ => .offen

/-- **§ 370 (beide Sichten):** gleich, dann dieser Ausgang; sonst offen.
    * @key p370/t1 -/
def bewilligung370 (t : Titel370) (antrag : Bool) (gefaehrdung : Wertung) : Ausgang :=
  beide5b (bewilligungNach370 .wortlaut t antrag gefaehrdung) (bewilligungNach370 .rechtsprechung t antrag gefaehrdung)

/-! ## Bewilligung ohne Bescheinigung (§ 371) -/

/-- Lesart des vierten Falls von § 371 Z 1 (‚oder wenn wider ein Urteil zweiter Instanz ein Antrag … gestellt wurde‘; keine Voreinstellung). -/
inductive Lesart371 where
  /-- Beide ‚wenn‘ hängen an ‚auf Grund eines in zweiter Instanz bestätigten Urteils‘: nur das bestätigte Urteil. -/
  | nurBestaetigtes
  /-- ‚ein Urteil zweiter Instanz‘ ist jedes, auch das abändernde. -/
  | jedesZweiterInstanz
  deriving DecidableEq, Repr

/-- Die Ziffern des § 371. -/
inductive Ziffer371 where
  | z1
  | z2
  | z3
  | z4
  deriving DecidableEq, Repr

/-- **§ 371 Z 1 bis 4 (je Lesart):** Unter welche Ziffer fällt der Titel (none: unter keine)? Z 1, jeder Fall mit seinem Rechtsbehelf: Anerkenntnisurteil erster Instanz mit Berufung; Versäumungsurteil mit Widerspruch (auch neben einer Berufung, OGH RS0117815); in zweiter Instanz bestätigtes Urteil mit Revision; Urteil zweiter Instanz mit einem Antrag nach § 508 Abs 1 ZPO verbunden mit einer ordentlichen Revision. Z 2: der Zahlungsauftrag im Wechselverfahren, ohne weitere Voraussetzung. Z 3: bedingter Zahlungsbefehl mit Antrag auf Wiedereinsetzung. Z 4: Wiederaufnahme des Strafverfahrens bewilligt, soweit sie eine frühere Entscheidung betrifft (`StPO.WiederaufnahmeVerfahren.aufhebungDesFruehrenUrteils`; nach § 352 StPO gibt es keine).
    * @key p371/z1
    * @key p371/z2
    * @key p371/z3
    * @key p371/z4 -/
def fall371 (l : Lesart371) : Stand370 → Option Ziffer371
  | .endurteil (.erste .anerkenntnis .erhoben) => some .z1
  | .endurteil (.erste (.versaeumung true) _) => some .z1
  | .endurteil (.zweite bestaetigt (.erhoben art)) =>
    if bestaetigt || (art = .ordentlichMitAntrag508 && l = .jedesZweiterInstanz) then some .z1 else none
  | .zahlungsauftrag _ => some .z2
  | .zahlungsbefehl .wiedereinsetzungBeantragt => some .z3
  | .strafgericht (.wiederaufnahmeBewilligt g) => if aufhebungDesFruehrenUrteils g true = .besteht then some .z4 else none
  | _ => none

/-- **§ 371 (je Sicht und Lesart):** Ist die Exekution zur Sicherstellung ohne Bescheinigung zu bewilligen? ‚besteht‘ heißt hier Pflicht (‚ist … auf Antrag zu bewilligen‘). Ob der Titel inzwischen vollstreckbar ist, ändert nichts (OGH RS0004600). Die Ziffern nennen Titel nach der österreichischen ZPO, nach § 1 Z 2 EO und der StPO: Für einen Titel nicht aus dem Inland sagt § 371 nichts (`inlaendisch370`; einen deutschen behandelt die **Rechtsprechung** wie einen inländischen, OGH RS0084564). Künftig fällig werdende Unterhaltsraten sichert § 371 nach der **Rechtsprechung** nicht (OGH RS0004758: ausgeschlossen); der **Wortlaut** spricht nur von Geldforderungen.
    * @key p371/t1/satz1 -/
def bewilligungNach371 (s : Sicht5b) (l : Lesart371) (t : Titel370) (antrag : Bool) : Ausgang :=
  if t.forderung = .keineGeldforderung then .nichtGeregelt
  else if mangel370 s t.stand antrag then .ausgeschlossen
  else if !inlaendisch370 s t.herkunft then .nichtGeregelt
  else if s = .rechtsprechung && t.forderung = .kuenftigeUnterhaltsraten then .ausgeschlossen
  else if (fall371 l t.stand).isSome then .besteht else .nichtGeregelt

/-- **§ 371 (beide Lesarten, je Sicht):** gleich, dann dieser Ausgang; sonst offen.
    * @key p371/t1/satz1
    * @key p371/z1 -/
def bewilligung371 (s : Sicht5b) (t : Titel370) (antrag : Bool) : Ausgang :=
  beide5b (bewilligungNach371 s .nurBestaetigtes t antrag) (bewilligungNach371 s .jedesZweiterInstanz t antrag)

/-! ## Bewilligung gegen Sicherheit (§ 371a) -/

/-- Wessen Geldforderung aus dem Urteil gesichert werden soll (§ 371a). -/
inductive Glaeubiger371a where
  /-- Die dem Kläger zuerkannte Forderung. -/
  | klaeger
  /-- Die dem siegreichen Beklagten zuerkannten Prozesskosten. -/
  | kostenDesBeklagten
  deriving DecidableEq, Repr

/-- **§ 371a Satz 1 (je Sicht):** Sind Exekutionshandlungen ohne Bescheinigung gegen eine Sicherheit zulässig? Endurteil erster oder zweiter Instanz, ‚wider die Berufung oder Revision erhoben wurde‘; ein Widerspruch allein genügt nicht. ‚besteht‘ heißt: zulässig; vollzogen werden darf erst nach `vollzug371a`. Leistet der Gläubiger keine Sicherheit, sagt § 371a nichts (‚auch dann zulässig, wenn‘). Nach der **Rechtsprechung** steht der Antrag auf Verfahrenshilfe samt Beigabe eines Rechtsanwalts der Erhebung gleich (OGH RS0130359); für die Prozesskosten des siegreichen Beklagten widersprechen einander OGH RS0004832 (nur der Kläger) und RS0102854 (auch für die Kosten des Beklagten): offen. Satz 1 wiederholt ‚inländisch‘ nicht, verweist aber auf § 370: Für einen Titel, der nicht aus dem Inland ist (`inlaendisch370`; ein deutscher gilt nach der **Rechtsprechung** als inländischer, OGH RS0084564), ist bei sonst erfüllter Voraussetzung offen.
    * @key p371a/t1/satz1 -/
def zulaessigNach371a (s : Sicht5b) (t : Titel370) (g : Glaeubiger371a) (antrag leistetSicherheit : Bool) : Ausgang :=
  let erhoben := match t.stand with
    | .endurteil (.erste _ .erhoben) => true
    | .endurteil (.zweite _ (.erhoben _)) => true
    | .endurteil (.erste _ (.nichtErhoben vh)) => vh && s = .rechtsprechung
    | .endurteil (.zweite _ (.nichtErhoben vh _)) => vh && s = .rechtsprechung
    | _ => false
  if t.forderung = .keineGeldforderung then .nichtGeregelt
  else if mangel370 s t.stand antrag then .ausgeschlossen
  else if erhoben && leistetSicherheit then
    if !inlaendisch370 s t.herkunft || (s = .rechtsprechung && g = .kostenDesBeklagten) then .offen else .besteht
  else .nichtGeregelt

/-- **§ 371a Satz 1 (Pflicht, je Sicht):** Muss das Gericht dem Antrag nach § 371a stattgeben? Der **Wortlaut** sagt nur ‚zulässig‘, über eine Pflicht sagt er nichts; nach der **Rechtsprechung** ist die Bewilligung nicht ins Belieben gestellt, bei Vorliegen der Voraussetzungen (`zulaessigNach371a`) ist zu bewilligen (OGH RS0004814). Ausgeschlossen heißt: keine Pflicht, weil schon nicht zulässig.
    * @key p371a/t1/satz1 -/
def pflicht371a (s : Sicht5b) (t : Titel370) (g : Glaeubiger371a) (antrag leistetSicherheit : Bool) : Ausgang :=
  match s, zulaessigNach371a s t g antrag leistetSicherheit with
  | .wortlaut, .besteht => .nichtGeregelt
  | _, x => x

/-- Form der Sicherheit (§ 371a). -/
inductive Sicherheit371a where
  /-- Gerichtlicher Erlag. -/
  | gerichtlicherErlag
  /-- Bankgarantie; ob sie zusätzliche Bedingungen oder Effektivklauseln enthält. -/
  | bankgarantie (bedingungOderEffektivklausel : Bool)
  /-- Eine andere Sicherheit. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 371a (Form der Sicherheit, je Sicht):** Ist die Sicherheit geeignet? Der **Wortlaut** setzt in Satz 2 den gerichtlichen Erlag voraus; zu anderen Formen sagt er nichts. Nach der **Rechtsprechung** genügt eine Bankgarantie (OGH RS0002277), auch eine befristete, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält (OGH RS0107697); mit solchen Klauseln sagt sie nichts.
    * @key p371a/t1/satz1
    * @key p371a/t1/satz2 -/
def eignung371a (s : Sicht5b) (f : Sicherheit371a) : Ausgang :=
  match f, s with
  | .gerichtlicherErlag, _ => .besteht
  | .bankgarantie klausel, .rechtsprechung => if klausel then .nichtGeregelt else .besteht
  | .bankgarantie _, .wortlaut => .nichtGeregelt
  | .andere, _ => .nichtGeregelt

/-- Der Nachweis des gerichtlichen Erlags (§ 371a Satz 2). -/
structure Nachweis371a where
  /-- Tag, an dem der Erlag nachgewiesen wird. -/
  tag : KalenderTag
  /-- Nachgewiesener Betrag in Cent. -/
  betrag : Nat
  deriving DecidableEq, Repr

/-- **§ 371a Satz 2:** Darf mit dem Vollzug an diesem Tag begonnen werden, wenn diese Sicherheit (Cent) zu leisten ist? ‚Vor Nachweis des gerichtlichen Erlages … darf … nicht begonnen werden‘: ohne Nachweis, vor dem Tag des Nachweises oder bei einem zu geringen Betrag ausgeschlossen; am Tag des Nachweises offen (die Reihenfolge innerhalb des Tages ist hier nicht bekannt); danach steht Satz 2 nicht mehr entgegen (nicht geregelt). Eine Sicherheit von null: none. Satz 2 ist eine Sperre des Vollzugs, nicht der Bewilligung.
    * @key p371a/t1/satz2 -/
def vollzug371a (zuLeisten : Nat) (n : Option Nachweis371a) (tag : KalenderTag) : Option Ausgang :=
  if zuLeisten = 0 then none
  else some <| match n with
    | none => .ausgeschlossen
    | some n =>
      if n.betrag < zuLeisten || tag.val.toTag < n.tag.val.toTag then .ausgeschlossen
      else if tag.val.toTag = n.tag.val.toTag then .offen
      else .nichtGeregelt

/-- **§ 371a Satz 2 (Folge des verfrühten Vollzugs, je Sicht):** Sind an diesem Tag vollzogene Exekutionshandlungen aufzuheben? Der **Wortlaut** nennt keine Folge. Nach der **Rechtsprechung** sind sie auf Antrag aufzuheben, wenn sie vor dem Erlag vollzogen wurden (`vollzug371a`), selbst wenn die Sicherheit später erlegt oder der Titel inzwischen rechtskräftig wurde (OGH RS0102848; beides ändert daher nichts, der spätere Nachweis ist Eingabe). Ohne Antrag ausgeschlossen.
    * @key p371a/t1/satz2 -/
def aufhebung371a (s : Sicht5b) (antrag : Bool) (zuLeisten : Nat) (n : Option Nachweis371a) (vollzugAm : KalenderTag) : Option Ausgang :=
  (vollzug371a zuLeisten n vollzugAm).map fun v =>
    match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung =>
      if !antrag then .ausgeschlossen
      else match v with
        | .ausgeschlossen => .besteht
        | .offen => .offen
        | _ => .nichtGeregelt

/-! ## Prüfung bei der Bewilligung, Übergang und Umwandlung -/

/-- **§§ 370 und 371 (Prüfung einer schon bestehenden Sicherung, je Sicht):** Kann das Gericht die Bewilligung verweigern, weil die Forderung berichtigt oder hinlänglich sichergestellt ist? Der **Wortlaut** der §§ 370 und 371 sagt es nicht; § 376 Abs 1 Z 1 gibt dem Verpflichteten den Antrag auf Aufhebung. Nach der **Rechtsprechung** ist es bei der Bewilligung nicht zu prüfen (OGH RS0004702: ausgeschlossen), außer in einem klaren und offenkundigen Fall (OGH RS0004754; Wertung).
    * @key p370/t1
    * @key p371/t1/satz1 -/
def verweigerung370 (s : Sicht5b) (klarUndOffenkundig : Wertung) : Ausgang :=
  match s, klarUndOffenkundig with
  | .wortlaut, _ => .nichtGeregelt
  | .rechtsprechung, .ja => .besteht
  | .rechtsprechung, .nein => .ausgeschlossen
  | .rechtsprechung, .offen => .offen

/-- **§§ 370 und 371 (Übergang, je Sicht):** Wirkt die bewilligte Exekution zur Sicherstellung ohne neuen Antrag als Exekution zur Befriedigung? Der **Wortlaut** sagt es nicht; nach der **Rechtsprechung** geht sie mit dem Eintritt der Vollstreckbarkeit des Titels von selbst über (OGH RS0004696, RS0004876; bei schon vollstreckbarem Titel sofort, RS0004600). Vorher sagt sie nichts. Bei einem Titel nicht aus dem Inland, der sonst vollstreckbar wäre, offen (`vollstreckbar370`).
    * @key p370/t1
    * @key p371/t1/satz1 -/
def uebergang370 (s : Sicht5b) (t : Titel370) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => folgeWenn (vollstreckbar370 t)

/-- **§ 371 (Umwandlung, je Sicht):** Ist eine zunächst zur Befriedigung bewilligte Exekution in eine zur Sicherstellung umzuwandeln? Der **Wortlaut** sagt es nicht; nach der **Rechtsprechung** ja, wenn der Titel nicht mehr vollstreckbar ist, aber § 371 noch trägt (OGH RS0001148), auch ohne ausdrücklichen Antrag des betreibenden Gläubigers (OGH RS0001158).
    * @key p371/t1/satz1 -/
def umwandlung371 (s : Sicht5b) (t : Titel370) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung =>
    let traegt : Wertung := match bewilligung371 .rechtsprechung t true with
      | .besteht => .ja
      | .offen => .offen
      | _ => .nein
    folgeWenn (Wertung.und (Wertung.nicht (vollstreckbar370 t)) traegt)

/-! ## Noch nicht fällige Unterhaltsansprüche und Renten (§ 372) -/

/-- Der wiederkehrende Anspruch (§ 372). -/
inductive Anspruch372 where
  /-- Gesetzlicher Unterhalt (auch Forderung nach § 291b Abs 1). -/
  | gesetzlicherUnterhalt
  /-- Anderer Unterhalt, etwa rein vertraglicher. -/
  | andererUnterhalt
  /-- Geldrente wegen Tötung, Verletzung des Körpers oder der Gesundheit. -/
  | rente
  /-- Ein anderer wiederkehrender Anspruch. -/
  | anderer
  deriving DecidableEq, Repr

/-- Der Anspruch des § 372 als Forderung des § 291c Abs 1 (`Freibetrag291a.Forderung291c`): Z 1 verweist auf § 291b Abs 1, der den gesetzlichen Unterhalt nennt; anderer Unterhalt fällt nicht darunter.
    * Baustein für § 372. -/
def forderung372 : Anspruch372 → Forderung291c
  | .gesetzlicherUnterhalt => .z1
  | .rente => .z2
  | .andererUnterhalt => .andere
  | .anderer => .andere

/-- **§ 372 (je Sicht):** Kann Exekution zur Sicherung der noch nicht fälligen Beträge begehrt werden? Für Unterhalt und Renten in Geld, ‚zugleich mit der Exekution zur Hereinbringung fälliger Beträge‘ (ein fälliger Betrag ist zum Zeitpunkt der Lesart des § 291c noch ungetilgt) und ‚soweit § 291c Abs. 1 nicht anzuwenden ist‘: Lässt § 291c die Exekution wegen der künftigen Leistungen schon zu (`Freibetrag291a.zulaessigNach291c` in derselben Sicht), gibt § 372 nichts (nicht geregelt). Nach der **Rechtsprechung** ist nötig, dass der Titel vollstreckbar ist (`vollstreckbar370`; OGH RS0004862) und die Leistung in Geld besteht (OGH RS0001146): sonst ausgeschlossen; bei einem Titel nicht aus dem Inland höchstens offen.
    * @key p372/t1 -/
def zulaessigNach372 (s : Sicht5b) (lz : Zeitpunkt291c) (a : Anspruch372) (inGeld : Bool) (t : Titel370)
    (ungetilgtBeiAntrag ungetilgtBeiBeschluss forderungsexekution : Bool) : Ausgang :=
  let zugleich := match lz with
    | .beschlussfassung => ungetilgtBeiBeschluss
    | .antrag => ungetilgtBeiAntrag
  let nach291c := zulaessigNach291c s lz (forderung372 a) ungetilgtBeiAntrag ungetilgtBeiBeschluss forderungsexekution
  let grund : Ausgang :=
    if inGeld && zugleich && nach291c = .ausgeschlossen then .besteht else .nichtGeregelt
  if a = .anderer then .nichtGeregelt
  else match s with
    | .wortlaut => grund
    | .rechtsprechung => ausschlussUeber44 (Wertung.oder (Wertung.nicht (vollstreckbar370 t)) (Wertung.ofBool (!inGeld))) grund

/-- **§ 372 (beide Sichten):** gleich, dann dieser Ausgang; sonst offen.
    * @key p372/t1 -/
def zulaessig372 (lz : Zeitpunkt291c) (a : Anspruch372) (inGeld : Bool) (t : Titel370)
    (ungetilgtBeiAntrag ungetilgtBeiBeschluss forderungsexekution : Bool) : Ausgang :=
  beide5b (zulaessigNach372 .wortlaut lz a inGeld t ungetilgtBeiAntrag ungetilgtBeiBeschluss forderungsexekution)
    (zulaessigNach372 .rechtsprechung lz a inGeld t ungetilgtBeiAntrag ungetilgtBeiBeschluss forderungsexekution)

/-- Ab wann das Jahr des § 372 läuft (Lesart, keine Voreinstellung). -/
inductive LesartJahr372 where
  /-- Ab dem Antrag (‚kann … begehrt werden‘). -/
  | abAntrag
  /-- Ab der Bewilligung (der Zeitraum ist nach § 375 Abs 2 im bewilligenden Beschluss anzugeben). -/
  | abBewilligung
  deriving DecidableEq, Repr

/-- **§ 372 (Zeitraum, je Lesart):** Gehört ein an diesem Tag fällig werdender Betrag zu den ‚innerhalb eines Jahres fällig werdenden Beträgen‘? Nach dem Tag, ab dem gerechnet wird (an ihm fällige Beträge sind nicht mehr ‚noch nicht fällig‘), bis einschließlich des gleich bezeichneten Tages des nächsten Jahres (`Datum.plusJahre`; der 29. Februar wird zum 28.). Das Jahr grenzt die Beträge ab, es ist keine Frist für eine Handlung: Ein Ende an einem freien Tag verschiebt sich nicht. Bewilligung vor dem Antrag: none.
    * @key p372/t1 -/
def imJahr372 (l : LesartJahr372) (antrag bewilligung faelligkeit : KalenderTag) : Option Bool :=
  if bewilligung.val.toTag < antrag.val.toTag then none
  else
    let beginn := match l with
      | .abAntrag => antrag
      | .abBewilligung => bewilligung
    some (beginn.val.toTag < faelligkeit.val.toTag && faelligkeit.val.toTag ≤ (Datum.plusJahre beginn.val 1).toTag)

/-- **§ 372 (Zeitraum, beide Lesarten):** gleich, dann ‚ja‘ oder ‚nein‘; sonst offen.
    * @key p372/t1 -/
def imJahrBeide372 (antrag bewilligung faelligkeit : KalenderTag) : Option Wertung :=
  match imJahr372 .abAntrag antrag bewilligung faelligkeit, imJahr372 .abBewilligung antrag bewilligung faelligkeit with
  | some a, some b => some (if a = b then Wertung.ofBool a else .offen)
  | _, _ => none

/-- **§ 372 (Betrag, je Lesart):** Die Summe der Raten (Fälligkeit und Betrag in Cent), die zu sichern ist: die Raten, die `imJahr372` erfasst; erfasst es keine, 0 (nichts fällt in das Jahr). Keine Rate, eine Rate über 0 Cent oder eine Bewilligung vor dem Antrag: none.
    * @key p372/t1 -/
def betrag372 (l : LesartJahr372) (antrag bewilligung : KalenderTag) (raten : List (KalenderTag × Nat)) : Option Nat :=
  if raten.isEmpty || raten.any (fun r => r.2 = 0) then none
  else raten.foldr (fun r rest => rest.bind fun s =>
    (imJahr372 l antrag bewilligung r.1).map fun ja => if ja then r.2 + s else s)
    (if bewilligung.val.toTag < antrag.val.toTag then none else some 0)

/-! ## Aufgehobenes Versäumungsurteil (§ 373) -/

/-- Lesart von ‚noch nicht aberkannt oder deren Erlöschung noch nicht festgestellt‘ (keine Voreinstellung). -/
inductive Lesart373 where
  /-- Beides fehlt noch: Aberkennung **und** Feststellung der Erlöschung stehen je für sich entgegen. -/
  | beidesFehlt
  /-- Es genügt, dass eines von beiden fehlt. -/
  | einesFehlt
  deriving DecidableEq, Repr

/-- Steht die Feststellung fest? Rechtskräftig ‚ja‘, keine ‚nein‘; ausgesprochen, aber nicht rechtskräftig ‚offen‘: § 373 sagt, anders als § 376 Abs 1 Z 3, nicht ‚rechtskräftig‘.
    * Baustein für § 373. -/
def festgestellt373 : Feststellung373 → Wertung
  | .keine => .nein
  | .nichtRechtskraeftig => .offen
  | .rechtskraeftig => .ja

/-- **§ 373 (je Lesart):** Ist auf Grund eines infolge des Widerspruchs aufgehobenen Versäumungsurteils noch zu bewilligen? ‚besteht‘ heißt Pflicht (‚zu bewilligen‘). Ist die Voraussetzung nicht erfüllt, ausgeschlossen: Es fehlt dann jeder Titel (§ 1 Satz 1; OGH RS0106425: § 373 ist die einzige Ausnahme). Für jeden anderen Titel sagt § 373 nichts. Ohne Antrag ausgeschlossen (OGH RS0004712). Der Widerspruch ist der nach §§ 397a, 398, 442a ZPO: Für einen Titel nicht aus dem Inland sagt § 373 nichts.
    * @key p373/t1 -/
def bewilligungNach373 (l : Lesart373) (t : Titel370) (antrag : Bool) : Ausgang :=
  match t.stand with
  | .aufgehobenNachWiderspruch aberkannt erloschen =>
    let nichtAberkannt := Wertung.nicht (festgestellt373 aberkannt)
    let nichtErloschen := Wertung.nicht (festgestellt373 erloschen)
    let noch := match l with
      | .beidesFehlt => Wertung.und nichtAberkannt nichtErloschen
      | .einesFehlt => Wertung.oder nichtAberkannt nichtErloschen
    if t.forderung = .keineGeldforderung then .nichtGeregelt
    else if !antrag then .ausgeschlossen
    else if t.herkunft != .inland then .nichtGeregelt
    else ausschlussUeber44 (Wertung.nicht noch) .besteht
  | _ => .nichtGeregelt

/-- **§ 373 (beide Lesarten):** gleich, dann dieser Ausgang; sonst offen.
    * @key p373/t1 -/
def bewilligung373 (t : Titel370) (antrag : Bool) : Ausgang :=
  beide5b (bewilligungNach373 .beidesFehlt t antrag) (bewilligungNach373 .einesFehlt t antrag)

/-! ## Alle Grundlagen zusammen -/

/-- Mehrere Grundlagen nebeneinander: Trägt eine, ‚besteht‘; sonst offen, wenn eine offen ist; sonst ausgeschlossen, wenn eine ausschließt; sonst nicht geregelt.
    * Keine Stelle des Gesetzes; Baustein für §§ 370, 371, 371a und 373. -/
def nebeneinander370 (l : List Ausgang) : Ausgang :=
  if l.contains .besteht then .besteht
  else if l.contains .offen then .offen
  else if l.contains .ausgeschlossen then .ausgeschlossen
  else .nichtGeregelt

/-- **§§ 370, 371, 371a und 373 zusammen (je Sicht):** Gibt es eine Grundlage, auf der die Exekution zur Sicherstellung bewilligt werden kann? Die vier Grundlagen stehen nebeneinander (OGH RS0004858 zu § 371a und § 370). § 372 betrifft künftige Beträge auf Grund eines vollstreckbaren Titels und ist hier nicht enthalten.
    * @key p370/t1
    * @key p371/t1/satz1
    * @key p371a/t1/satz1
    * @key p373/t1 -/
def erwirkbar370 (s : Sicht5b) (t : Titel370) (antrag : Bool) (gefaehrdung : Wertung) (g : Glaeubiger371a) (leistetSicherheit : Bool) : Ausgang :=
  nebeneinander370 [bewilligungNach370 s t antrag gefaehrdung, bewilligung371 s t antrag,
    zulaessigNach371a s t g antrag leistetSicherheit, bewilligung373 t antrag]

/-! ## Sätze -/

/-- Ein Titel im Inland auf eine Geldforderung, die Leistungsfrist läuft nicht mehr. -/
def titelInland370 (st : Stand370) : Titel370 := ⟨st, true, .inland, .geld⟩

/-- Urteil erster Instanz nach Anerkenntnis mit erhobener Berufung. -/
def anerkenntnisBerufung370 : Stand370 := .endurteil (.erste .anerkenntnis .erhoben)

/-- **§§ 370 und 371 (Rechtskraft, Beispiele):** Ein Urteil erster Instanz ist rechtskräftig, wenn keine Berufung mehr möglich ist und kein Widerspruch gegen ein Versäumungsurteil erhoben wurde; eine erhobene Revision hemmt die Rechtskraft in jeder Art. -/
theorem rechtskraft370_beispiele :
    rechtskraft370 (.erste .anerkenntnis .ausgeschlossen) = true ∧ rechtskraft370 (.erste (.versaeumung true) .ausgeschlossen) = false ∧
    rechtskraft370 (.erste (.versaeumung false) .ausgeschlossen) = true ∧ rechtskraft370 (.erste .sonstiges .erhoben) = false ∧
    rechtskraft370 (.erste .sonstiges (.nichtErhoben false)) = false ∧ rechtskraft370 (.zweite true .ausgeschlossen) = true ∧
    rechtskraft370 (.zweite true (.nichtErhoben false .nein)) = false ∧ rechtskraft370 (.zweite false (.erhoben .ordentlich)) = false ∧
    rechtskraft370 (.zweite false (.erhoben .ordentlichMitAntrag508)) = false ∧ rechtskraft370 (.zweite false (.erhoben .ausserordentlich)) = false := by
  decide

/-- **§ 1 mit §§ 370 bis 372 (Vollstreckbarkeit, Beispiele):** Der Akt des § 1 rechnet: Eine außerordentliche Revision hemmt die Vollstreckbarkeit nicht, eine ordentliche schon; ohne Ablauf der Leistungsfrist, bei beseitigtem Titel und nach bewilligter Wiederaufnahme ist nichts vollstreckbar. -/
theorem vollstreckbar370_beispiele :
    vollstreckbar370 (titelInland370 (.endurteil (.zweite true (.erhoben .ausserordentlich)))) = .ja ∧
    vollstreckbar370 (titelInland370 (.endurteil (.zweite true (.erhoben .ordentlich)))) = .nein ∧
    vollstreckbar370 (titelInland370 (.endurteil (.zweite true (.nichtErhoben false .nein)))) = .ja ∧
    vollstreckbar370 (titelInland370 (.endurteil (.zweite true (.nichtErhoben false .ja)))) = .nein ∧
    vollstreckbar370 (titelInland370 (.endurteil (.zweite true .ausgeschlossen))) = .ja ∧
    vollstreckbar370 (titelInland370 (.endurteil (.erste .sonstiges .ausgeschlossen))) = .ja ∧
    vollstreckbar370 (titelInland370 anerkenntnisBerufung370) = .nein ∧
    vollstreckbar370 ⟨.ausserstreit .ja, false, .inland, .geld⟩ = .nein ∧ vollstreckbar370 (titelInland370 (.ausserstreit .ja)) = .ja ∧
    vollstreckbar370 (titelInland370 (.zahlungsauftrag (.zugestellt .ja))) = .ja ∧
    vollstreckbar370 (titelInland370 (.zahlungsauftrag .nichtZugestellt)) = .nein ∧
    vollstreckbar370 (titelInland370 (.zahlungsbefehl (.ohneWiedereinsetzung .unterlassen))) = .ja ∧
    vollstreckbar370 (titelInland370 (.zahlungsbefehl (.ohneWiedereinsetzung .fristLaeuft))) = .nein ∧
    vollstreckbar370 (titelInland370 (.zahlungsbefehl .wiedereinsetzungBeantragt)) = .ja ∧
    vollstreckbar370 (titelInland370 (.strafgericht .rechtskraeftig)) = .ja ∧
    vollstreckbar370 (titelInland370 (.strafgericht .nichtRechtskraeftig)) = .nein ∧
    vollstreckbar370 (titelInland370 (.strafgericht (.wiederaufnahmeBewilligt .nach353))) = .nein ∧
    vollstreckbar370 (titelInland370 (.anderer .ja)) = .ja ∧ vollstreckbar370 (titelInland370 (.anderer .offen)) = .offen ∧
    vollstreckbar370 (titelInland370 .beseitigt) = .nein ∧
    vollstreckbar370 (titelInland370 (.aufgehobenNachWiderspruch .keine .keine)) = .nein := by
  decide

/-- **§§ 370, 371 und 371a (ohne Titel):** Ist der Titel beseitigt (`vorhanden370`), ist für jede Geldforderung in jeder Sicht, Lesart und mit jedem Antrag die Bewilligung nach allen drei Bestimmungen ausgeschlossen. -/
theorem ohneTitel370_ausgeschlossen (s : Sicht5b) (l : Lesart371) (t : Titel370) (antrag : Bool) (gefahr : Wertung) (g : Glaeubiger371a)
    (leistet : Bool) (hf : t.forderung ≠ .keineGeldforderung) (h : vorhanden370 t.stand = false) :
    bewilligungNach370 s t antrag gefahr = .ausgeschlossen ∧ bewilligungNach371 s l t antrag = .ausgeschlossen ∧
    zulaessigNach371a s t g antrag leistet = .ausgeschlossen := by
  simp [bewilligungNach370, bewilligungNach371, zulaessigNach371a, mangel370, hf, h]

/-- **§§ 370, 371 und 371a (‚auf Antrag‘):** Ohne Antrag ist für jede Geldforderung alles ausgeschlossen. -/
theorem ohneAntrag370_ausgeschlossen (s : Sicht5b) (l : Lesart371) (t : Titel370) (gefahr : Wertung) (g : Glaeubiger371a)
    (leistet : Bool) (hf : t.forderung ≠ .keineGeldforderung) :
    bewilligungNach370 s t false gefahr = .ausgeschlossen ∧ bewilligungNach371 s l t false = .ausgeschlossen ∧
    zulaessigNach371a s t g false leistet = .ausgeschlossen := by
  simp [bewilligungNach370, bewilligungNach371, zulaessigNach371a, mangel370, hf]

/-- **§§ 370, 371, 371a und 373 (nur Geldforderungen):** Für eine andere Forderung regeln sie nichts. -/
theorem keineGeldforderung370 (s : Sicht5b) (l : Lesart371) (l3 : Lesart373) (st : Stand370) (a : Bool) (h : Herkunft370) (antrag : Bool)
    (gefahr : Wertung) (g : Glaeubiger371a) (leistet : Bool) :
    bewilligungNach370 s ⟨st, a, h, .keineGeldforderung⟩ antrag gefahr = .nichtGeregelt ∧
    bewilligungNach371 s l ⟨st, a, h, .keineGeldforderung⟩ antrag = .nichtGeregelt ∧
    zulaessigNach371a s ⟨st, a, h, .keineGeldforderung⟩ g antrag leistet = .nichtGeregelt ∧
    bewilligungNach373 l3 ⟨st, a, h, .keineGeldforderung⟩ antrag = .nichtGeregelt := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp [bewilligungNach370]
  · simp [bewilligungNach371]
  · simp [zulaessigNach371a]
  · cases st <;> simp [bewilligungNach373]

/-- **§ 370 (Gefährdung, Beispiele):** Jeder der drei Wege genügt; bei der Auslandsvollstreckung nimmt schon eine der beiden Sicherungen den Fall weg. -/
theorem gefaehrdung370_beispiele :
    gefaehrdung370 ⟨.ja, .nein, .nein, .nein, .nein⟩ = .ja ∧ gefaehrdung370 ⟨.nein, .ja, .nein, .nein, .nein⟩ = .ja ∧
    gefaehrdung370 ⟨.nein, .nein, .ja, .nein, .nein⟩ = .ja ∧ gefaehrdung370 ⟨.nein, .nein, .ja, .ja, .nein⟩ = .nein ∧
    gefaehrdung370 ⟨.nein, .nein, .ja, .nein, .ja⟩ = .nein ∧ gefaehrdung370 ⟨.nein, .nein, .nein, .nein, .nein⟩ = .nein ∧
    gefaehrdung370 ⟨.nein, .nein, .ja, .offen, .nein⟩ = .offen := by
  decide

/-- **§ 370 mit RS0004606 und RS0004635 (Umstände):** Ohne jeden Umstand ‚nein‘; mit einem bleibt es offen (Einzelfall, RS0005118). -/
theorem gefahrNachUmstaenden370_beispiele :
    gefahrNachUmstaenden370 ⟨.nein, .nein, .nein, .nein⟩ = .nein ∧ gefahrNachUmstaenden370 ⟨.ja, .nein, .nein, .nein⟩ = .offen ∧
    gefahrNachUmstaenden370 ⟨.nein, .ja, .nein, .nein⟩ = .offen ∧ gefahrNachUmstaenden370 ⟨.nein, .nein, .ja, .nein⟩ = .offen ∧
    gefahrNachUmstaenden370 ⟨.nein, .nein, .nein, .ja⟩ = .offen := by
  decide

/-- **§ 370 (Titel und Beschluss):** nicht rechtskräftig oder Leistungsfrist offen; Verfügung nicht vollziehbar; Zahlungsbefehl offen; deutscher Titel nach RS0084564; ein anderer Titel ist nicht geregelt. -/
theorem bewilligung370_beispiele :
    bewilligung370 (titelInland370 anerkenntnisBerufung370) true .ja = .besteht ∧
    bewilligung370 (titelInland370 anerkenntnisBerufung370) true .nein = .ausgeschlossen ∧
    bewilligung370 (titelInland370 anerkenntnisBerufung370) true .offen = .offen ∧
    bewilligung370 (titelInland370 (.endurteil (.erste .sonstiges .ausgeschlossen))) true .ja = .nichtGeregelt ∧
    bewilligung370 ⟨.endurteil (.erste .sonstiges .ausgeschlossen), false, .inland, .geld⟩ true .ja = .besteht ∧
    bewilligung370 (titelInland370 (.ausserstreit .nein)) true .ja = .besteht ∧
    bewilligung370 (titelInland370 (.ausserstreit .ja)) true .ja = .nichtGeregelt ∧
    bewilligung370 (titelInland370 (.zahlungsauftrag (.zugestellt .nein))) true .ja = .besteht ∧
    bewilligung370 (titelInland370 (.zahlungsauftrag (.zugestellt .ja))) true .ja = .nichtGeregelt ∧
    bewilligungNach370 .wortlaut (titelInland370 (.zahlungsauftrag .nichtZugestellt)) true .ja = .besteht ∧
    bewilligungNach370 .rechtsprechung (titelInland370 (.zahlungsauftrag .nichtZugestellt)) true .ja = .ausgeschlossen ∧
    bewilligung370 (titelInland370 (.zahlungsauftrag .nichtZugestellt)) true .ja = .offen ∧
    bewilligung370 (titelInland370 (.zahlungsbefehl (.ohneWiedereinsetzung .fristLaeuft))) true .ja = .offen ∧
    bewilligung370 (titelInland370 (.zahlungsbefehl .wiedereinsetzungBeantragt)) true .ja = .nichtGeregelt ∧
    bewilligung370 ⟨.zahlungsbefehl .wiedereinsetzungBeantragt, false, .inland, .geld⟩ true .ja = .offen ∧
    bewilligung370 (titelInland370 (.strafgericht .nichtRechtskraeftig)) true .ja = .nichtGeregelt ∧
    bewilligung370 (titelInland370 (.anderer .nein)) true .ja = .nichtGeregelt ∧
    bewilligungNach370 .wortlaut ⟨anerkenntnisBerufung370, true, .deutschland, .geld⟩ true .ja = .nichtGeregelt ∧
    bewilligungNach370 .rechtsprechung ⟨anerkenntnisBerufung370, true, .deutschland, .geld⟩ true .ja = .besteht ∧
    bewilligungNach370 .rechtsprechung ⟨anerkenntnisBerufung370, true, .andererStaat, .geld⟩ true .ja = .nichtGeregelt ∧
    bewilligung370 (titelInland370 (.zahlungsbefehl (.ohneWiedereinsetzung .rechtzeitigErhoben))) true .ja = .ausgeschlossen := by
  decide

/-- **§ 371 Z 1 bis 4 (Fälle):** Jeder der vier Fälle der Z 1 mit seinem Rechtsbehelf; das abändernde Urteil mit Antrag nach § 508 Abs 1 nur nach der zweiten Lesart; eine ordentliche oder außerordentliche Revision gegen das abändernde Urteil genügt nie; Widerspruch auch neben Berufung (RS0117815); Z 4 nicht bei § 352 StPO. -/
theorem fall371_beispiele :
    fall371 .nurBestaetigtes anerkenntnisBerufung370 = some .z1 ∧
    fall371 .nurBestaetigtes (.endurteil (.erste .anerkenntnis .ausgeschlossen)) = none ∧
    fall371 .nurBestaetigtes (.endurteil (.erste .sonstiges .erhoben)) = none ∧
    fall371 .nurBestaetigtes (.endurteil (.erste (.versaeumung true) (.nichtErhoben false))) = some .z1 ∧
    fall371 .nurBestaetigtes (.endurteil (.erste (.versaeumung true) .erhoben)) = some .z1 ∧
    fall371 .nurBestaetigtes (.endurteil (.erste (.versaeumung false) .erhoben)) = none ∧
    fall371 .nurBestaetigtes (.endurteil (.zweite true (.erhoben .ordentlich))) = some .z1 ∧
    fall371 .nurBestaetigtes (.endurteil (.zweite true (.erhoben .ausserordentlich))) = some .z1 ∧
    fall371 .nurBestaetigtes (.endurteil (.zweite false (.erhoben .ordentlichMitAntrag508))) = none ∧
    fall371 .jedesZweiterInstanz (.endurteil (.zweite false (.erhoben .ordentlichMitAntrag508))) = some .z1 ∧
    fall371 .jedesZweiterInstanz (.endurteil (.zweite false (.erhoben .ordentlich))) = none ∧
    fall371 .jedesZweiterInstanz (.endurteil (.zweite true (.nichtErhoben false .nein))) = none ∧
    fall371 .nurBestaetigtes (.zahlungsauftrag .nichtZugestellt) = some .z2 ∧
    fall371 .nurBestaetigtes (.zahlungsbefehl .wiedereinsetzungBeantragt) = some .z3 ∧
    fall371 .nurBestaetigtes (.zahlungsbefehl (.ohneWiedereinsetzung .unterlassen)) = none ∧
    fall371 .nurBestaetigtes (.strafgericht (.wiederaufnahmeBewilligt .nach353)) = some .z4 ∧
    fall371 .nurBestaetigtes (.strafgericht (.wiederaufnahmeBewilligt .nach352)) = none ∧
    fall371 .nurBestaetigtes (.strafgericht .rechtskraeftig) = none ∧
    fall371 .nurBestaetigtes (.ausserstreit .nein) = none := by
  decide

/-- **§ 371 (Bewilligung, Beispiele):** Pflicht zur Bewilligung ohne Bescheinigung; offen beim abändernden Urteil; künftige Unterhaltsraten nach RS0004758 nicht; nicht zugestellter Zahlungsauftrag nach RS0004611 nicht. -/
theorem bewilligung371_beispiele :
    bewilligung371 .wortlaut (titelInland370 anerkenntnisBerufung370) true = .besteht ∧
    bewilligung371 .wortlaut (titelInland370 (.endurteil (.zweite false (.erhoben .ordentlichMitAntrag508)))) true = .offen ∧
    bewilligung371 .wortlaut (titelInland370 (.ausserstreit .nein)) true = .nichtGeregelt ∧
    bewilligung371 .wortlaut ⟨anerkenntnisBerufung370, true, .inland, .kuenftigeUnterhaltsraten⟩ true = .besteht ∧
    bewilligung371 .rechtsprechung ⟨anerkenntnisBerufung370, true, .inland, .kuenftigeUnterhaltsraten⟩ true = .ausgeschlossen ∧
    bewilligung371 .wortlaut (titelInland370 (.zahlungsauftrag .nichtZugestellt)) true = .besteht ∧
    bewilligung371 .rechtsprechung (titelInland370 (.zahlungsauftrag .nichtZugestellt)) true = .ausgeschlossen ∧
    bewilligung371 .wortlaut (titelInland370 anerkenntnisBerufung370) false = .ausgeschlossen := by
  decide

/-- **§ 371a Satz 1 (Beispiele):** Berufung oder Revision mit Sicherheit; der bloße Widerspruch nicht; Verfahrenshilfeantrag nur nach RS0130359; Prozesskosten des Beklagten offen; aufgehobenes Urteil (RS0004834) ausgeschlossen. -/
theorem zulaessigNach371a_beispiele :
    zulaessigNach371a .wortlaut (titelInland370 anerkenntnisBerufung370) .klaeger true true = .besteht ∧
    zulaessigNach371a .wortlaut (titelInland370 anerkenntnisBerufung370) .klaeger true false = .nichtGeregelt ∧
    zulaessigNach371a .wortlaut (titelInland370 (.endurteil (.zweite false (.erhoben .ausserordentlich)))) .klaeger true true = .besteht ∧
    zulaessigNach371a .wortlaut (titelInland370 (.endurteil (.erste (.versaeumung true) (.nichtErhoben false)))) .klaeger true true = .nichtGeregelt ∧
    zulaessigNach371a .wortlaut (titelInland370 (.endurteil (.erste .sonstiges (.nichtErhoben true)))) .klaeger true true = .nichtGeregelt ∧
    zulaessigNach371a .rechtsprechung (titelInland370 (.endurteil (.erste .sonstiges (.nichtErhoben true)))) .klaeger true true = .besteht ∧
    zulaessigNach371a .rechtsprechung (titelInland370 (.endurteil (.erste .sonstiges (.nichtErhoben false)))) .klaeger true true = .nichtGeregelt ∧
    zulaessigNach371a .rechtsprechung (titelInland370 (.endurteil (.zweite true (.nichtErhoben true .nein)))) .klaeger true true = .besteht ∧
    zulaessigNach371a .wortlaut (titelInland370 (.endurteil (.zweite true (.nichtErhoben true .nein)))) .klaeger true true = .nichtGeregelt ∧
    zulaessigNach371a .wortlaut (titelInland370 anerkenntnisBerufung370) .kostenDesBeklagten true true = .besteht ∧
    zulaessigNach371a .rechtsprechung (titelInland370 anerkenntnisBerufung370) .kostenDesBeklagten true true = .offen ∧
    zulaessigNach371a .rechtsprechung (titelInland370 anerkenntnisBerufung370) .klaeger true true = .besteht ∧
    zulaessigNach371a .wortlaut (titelInland370 .beseitigt) .klaeger true true = .ausgeschlossen ∧
    zulaessigNach371a .wortlaut (titelInland370 (.zahlungsauftrag (.zugestellt .nein))) .klaeger true true = .nichtGeregelt := by
  decide

/-- **§ 371a Satz 1 mit RS0004814 (Pflicht):** Der Wortlaut sagt nur ‚zulässig‘; nach der Rechtsprechung ist zu bewilligen. -/
theorem pflicht371a_beispiele :
    pflicht371a .wortlaut (titelInland370 anerkenntnisBerufung370) .klaeger true true = .nichtGeregelt ∧
    pflicht371a .rechtsprechung (titelInland370 anerkenntnisBerufung370) .klaeger true true = .besteht ∧
    pflicht371a .wortlaut (titelInland370 anerkenntnisBerufung370) .klaeger false true = .ausgeschlossen ∧
    pflicht371a .rechtsprechung (titelInland370 anerkenntnisBerufung370) .kostenDesBeklagten true true = .offen := by
  decide

/-- **§ 371a (Form der Sicherheit, Beispiele):** Gerichtlicher Erlag nach beiden Sichten; die Bankgarantie ohne Bedingung nur nach der Rechtsprechung; andere Formen nicht geregelt. -/
theorem eignung371a_beispiele :
    eignung371a .wortlaut .gerichtlicherErlag = .besteht ∧ eignung371a .rechtsprechung .gerichtlicherErlag = .besteht ∧
    eignung371a .rechtsprechung (.bankgarantie false) = .besteht ∧ eignung371a .rechtsprechung (.bankgarantie true) = .nichtGeregelt ∧
    eignung371a .wortlaut (.bankgarantie false) = .nichtGeregelt ∧ eignung371a .rechtsprechung .andere = .nichtGeregelt := by
  decide

/-- **§ 371a Satz 2 (vor dem Nachweis):** Liegt der Vollzugstag vor dem Nachweis, ist der Vollzug bei jedem Betrag der Sicherheit ausgeschlossen. -/
theorem vorNachweis371a_ausgeschlossen (z : Nat) (n : Nachweis371a) (tag : KalenderTag) (hz : z ≠ 0) (h : tag.val.toTag < n.tag.val.toTag) :
    vollzug371a z (some n) tag = some .ausgeschlossen := by
  simp [vollzug371a, hz, h]

/-- **§ 371a Satz 2 (Beispiele):** ohne Nachweis, zu geringer Betrag, am Tag des Nachweises, danach; Sicherheit von null unmöglich. -/
theorem vollzug371a_beispiele :
    vollzug371a 500000 none (kt 2026 3 10) = some .ausgeschlossen ∧
    vollzug371a 500000 (some ⟨kt 2026 3 9, 499999⟩) (kt 2026 3 10) = some .ausgeschlossen ∧
    vollzug371a 500000 (some ⟨kt 2026 3 10, 500000⟩) (kt 2026 3 10) = some .offen ∧
    vollzug371a 500000 (some ⟨kt 2026 3 9, 500000⟩) (kt 2026 3 10) = some .nichtGeregelt ∧
    vollzug371a 500000 (some ⟨kt 2026 3 11, 500000⟩) (kt 2026 3 10) = some .ausgeschlossen ∧
    vollzug371a 0 none (kt 2026 3 10) = none := by
  decide

/-- **§ 371a Satz 2 mit RS0102848 (Aufhebung):** verfrüht vollzogen ist auf Antrag aufzuheben, auch wenn später erlegt wird; nach dem Wortlaut ist keine Folge genannt. -/
theorem aufhebung371a_beispiele :
    aufhebung371a .rechtsprechung true 500000 (some ⟨kt 2026 3 20, 500000⟩) (kt 2026 3 10) = some .besteht ∧
    aufhebung371a .rechtsprechung false 500000 none (kt 2026 3 10) = some .ausgeschlossen ∧
    aufhebung371a .rechtsprechung true 500000 (some ⟨kt 2026 3 10, 500000⟩) (kt 2026 3 10) = some .offen ∧
    aufhebung371a .rechtsprechung true 500000 (some ⟨kt 2026 3 9, 500000⟩) (kt 2026 3 10) = some .nichtGeregelt ∧
    aufhebung371a .wortlaut true 500000 none (kt 2026 3 10) = some .nichtGeregelt ∧
    aufhebung371a .rechtsprechung true 0 none (kt 2026 3 10) = none := by
  decide

/-- **§§ 370 und 371 (schon gesicherte Forderung, RS0004702, RS0004754):** Nur die Rechtsprechung spricht darüber. -/
theorem verweigerung370_beispiele :
    verweigerung370 .wortlaut .ja = .nichtGeregelt ∧ verweigerung370 .rechtsprechung .ja = .besteht ∧
    verweigerung370 .rechtsprechung .nein = .ausgeschlossen ∧ verweigerung370 .rechtsprechung .offen = .offen := by
  decide

/-- **§§ 370 und 371 (Übergang, RS0004696, RS0004600):** nach der Rechtsprechung mit der Vollstreckbarkeit von selbst. -/
theorem uebergang370_beispiele :
    uebergang370 .rechtsprechung (titelInland370 (.zahlungsauftrag (.zugestellt .ja))) = .besteht ∧
    uebergang370 .rechtsprechung (titelInland370 anerkenntnisBerufung370) = .nichtGeregelt ∧
    uebergang370 .rechtsprechung (titelInland370 (.anderer .offen)) = .offen ∧
    uebergang370 .wortlaut (titelInland370 (.zahlungsauftrag (.zugestellt .ja))) = .nichtGeregelt := by
  decide

/-- **§ 1 mit §§ 370 bis 372 (für alle Titel nicht aus dem Inland):** Die Vollstreckbarkeit steht nie fest; ‚nein‘ bleibt sie, wo auch ein inländischer Titel nicht vollstreckbar wäre. -/
theorem vollstreckbar370_ausland (t : Titel370) (h : t.herkunft ≠ .inland) :
    vollstreckbar370 t ≠ .ja ∧ (vollstreckbar370 t = .nein ↔ vollstreckbar370 { t with herkunft := .inland } = .nein) := by
  simp only [vollstreckbar370, h, ite_false, ite_true]
  generalize Wertung.und _ (Wertung.ofBool t.leistungsfristAbgelaufen) = w
  cases w <;> decide

/-- **§§ 370 und 371 (Übergang, für alle Sichten und Titel nicht aus dem Inland):** Der Übergang in die Exekution zur Befriedigung steht nie fest, auch nicht bei einem deutschen Titel. -/
theorem uebergang370_ausland (s : Sicht5b) (t : Titel370) (h : t.herkunft ≠ .inland) : uebergang370 s t ≠ .besteht := by
  have v := (vollstreckbar370_ausland t h).1
  cases s
  · simp [uebergang370]
  · simp only [uebergang370]
    cases e : vollstreckbar370 t <;> simp_all [folgeWenn]

/-- **§§ 370 und 371 (Übergang, Herkunft, Beispiele):** Derselbe Zahlungsauftrag nach Ablauf der Frist: im Inland geht die Exekution über, bei einem deutschen und einem anderen ausländischen Titel ist es offen. -/
theorem uebergang370_herkunft_beispiele :
    uebergang370 .rechtsprechung ⟨.zahlungsauftrag (.zugestellt .ja), true, .inland, .geld⟩ = .besteht ∧
    uebergang370 .rechtsprechung ⟨.zahlungsauftrag (.zugestellt .ja), true, .deutschland, .geld⟩ = .offen ∧
    uebergang370 .rechtsprechung ⟨.zahlungsauftrag (.zugestellt .ja), true, .andererStaat, .geld⟩ = .offen ∧
    uebergang370 .rechtsprechung ⟨.zahlungsauftrag (.zugestellt .ja), false, .andererStaat, .geld⟩ = .nichtGeregelt := by
  decide

/-- **§ 371 (Umwandlung, RS0001148, RS0001158):** Trägt § 371 noch und ist der Titel nicht vollstreckbar, ist nach der Rechtsprechung umzuwandeln; bei vollstreckbarem Titel nicht. -/
theorem umwandlung371_beispiele :
    umwandlung371 .rechtsprechung (titelInland370 anerkenntnisBerufung370) = .besteht ∧
    umwandlung371 .rechtsprechung (titelInland370 (.zahlungsauftrag (.zugestellt .ja))) = .nichtGeregelt ∧
    umwandlung371 .rechtsprechung (titelInland370 (.ausserstreit .nein)) = .nichtGeregelt ∧
    umwandlung371 .rechtsprechung (titelInland370 (.endurteil (.zweite false (.erhoben .ordentlichMitAntrag508)))) = .offen ∧
    umwandlung371 .wortlaut (titelInland370 anerkenntnisBerufung370) = .nichtGeregelt := by
  decide

/-- **§ 372 mit § 291c (Beispiele):** gesetzlicher Unterhalt, soweit § 291c Abs 1 nicht greift; vertraglicher Unterhalt; Rente; ohne fälligen Betrag nicht; in Sachleistung und ohne Vollstreckbarkeit nach der Rechtsprechung ausgeschlossen. -/
theorem zulaessig372_beispiele :
    zulaessig372 .antrag .gesetzlicherUnterhalt true (titelInland370 (.anderer .ja)) true true true = .nichtGeregelt ∧
    zulaessig372 .antrag .gesetzlicherUnterhalt true (titelInland370 (.anderer .ja)) true true false = .offen ∧
    zulaessig372 .antrag .gesetzlicherUnterhalt true (titelInland370 (.anderer .ja)) true false true = .nichtGeregelt ∧
    zulaessig372 .beschlussfassung .gesetzlicherUnterhalt true (titelInland370 (.anderer .ja)) false true true = .nichtGeregelt ∧
    zulaessig372 .antrag .andererUnterhalt true (titelInland370 (.anderer .ja)) true true true = .besteht ∧
    zulaessig372 .antrag .rente true (titelInland370 (.anderer .ja)) true true true = .nichtGeregelt ∧
    zulaessigNach372 .wortlaut .antrag .andererUnterhalt true (titelInland370 (.anderer .ja)) false true true = .nichtGeregelt ∧
    zulaessigNach372 .wortlaut .beschlussfassung .andererUnterhalt true (titelInland370 (.anderer .ja)) false true true = .besteht ∧
    zulaessigNach372 .wortlaut .beschlussfassung .gesetzlicherUnterhalt true (titelInland370 (.anderer .ja)) true true true = .nichtGeregelt ∧
    zulaessigNach372 .wortlaut .antrag .andererUnterhalt false (titelInland370 (.anderer .ja)) true true true = .nichtGeregelt ∧
    zulaessigNach372 .wortlaut .antrag .anderer true (titelInland370 (.anderer .ja)) true true true = .nichtGeregelt ∧
    zulaessigNach372 .rechtsprechung .antrag .andererUnterhalt false (titelInland370 (.anderer .ja)) true true true = .ausgeschlossen ∧
    zulaessigNach372 .rechtsprechung .antrag .andererUnterhalt true (titelInland370 (.anderer .nein)) true true true = .ausgeschlossen ∧
    zulaessigNach372 .rechtsprechung .antrag .andererUnterhalt true (titelInland370 (.anderer .offen)) true true true = .offen ∧
    zulaessigNach372 .wortlaut .antrag .andererUnterhalt true (titelInland370 (.anderer .nein)) true true true = .besteht ∧
    zulaessig372 .beschlussfassung .andererUnterhalt true (titelInland370 (.anderer .ja)) false true true = .besteht := by
  decide

/-- **§ 1 (Akt, Beispiele):** der nicht zugestellte Wechselzahlungsauftrag und die nicht rechtskräftige strafgerichtliche Entscheidung sind Akte des § 1, deren Voraussetzung fehlt. -/
theorem akt370_beispiele :
    akt370 (.zahlungsauftrag .nichtZugestellt) = some (.zahlungsauftragWechsel .nein) ∧
    akt370 (.strafgericht .nichtRechtskraeftig) = some (.strafgerichtserkenntnis .nein .kostenOderPrivatrecht) ∧
    akt370 (.aufgehobenNachWiderspruch .keine .keine) = none ∧ akt370 .beseitigt = none := by
  decide

/-- **§ 372 mit § 291c (Art der Forderung):** Unterhalt nach § 291b Abs 1 ist Z 1, die Rente Z 2. -/
theorem forderung372_beispiele :
    forderung372 .gesetzlicherUnterhalt = .z1 ∧ forderung372 .rente = .z2 ∧ forderung372 .andererUnterhalt = .andere ∧
    forderung372 .anderer = .andere := by
  decide

/-- **§§ 370 bis 371a (aufgehobenes Versäumungsurteil):** Auf dieser Grundlage trägt allein § 373. -/
theorem aufgehoben370_beispiele :
    bewilligung370 (titelInland370 (.aufgehobenNachWiderspruch .keine .keine)) true .ja = .ausgeschlossen ∧
    bewilligung371 .wortlaut (titelInland370 (.aufgehobenNachWiderspruch .keine .keine)) true = .ausgeschlossen ∧
    zulaessigNach371a .wortlaut (titelInland370 (.aufgehobenNachWiderspruch .keine .keine)) .klaeger true true = .ausgeschlossen := by
  decide

/-- **§ 372 (Herkunft, für alle übrigen Eingaben):** Bei einem Titel nicht aus dem Inland steht die Exekution nach § 372 weder nach der Rechtsprechung noch in der Zusammenschau beider Sichten fest. -/
theorem zulaessig372_ausland (lz : Zeitpunkt291c) (a : Anspruch372) (g : Bool) (t : Titel370) (x y z : Bool) (h : t.herkunft ≠ .inland) :
    zulaessigNach372 .rechtsprechung lz a g t x y z ≠ .besteht ∧ zulaessig372 lz a g t x y z ≠ .besteht := by
  have r : zulaessigNach372 .rechtsprechung lz a g t x y z ≠ .besteht := by
    have v := (vollstreckbar370_ausland t h).1
    simp only [zulaessigNach372]
    cases e : vollstreckbar370 t
    · exact absurd e v
    all_goals
      split
      · simp
      · cases g <;> simp [Wertung.nicht, Wertung.oder, Wertung.ofBool, ausschlussUeber44] <;> (repeat' split) <;> simp_all
  refine ⟨r, ?_⟩
  unfold zulaessig372 beide5b
  split
  · next e => rw [e]; exact r
  · simp

/-- **§ 372 (Zeitraum, Beispiele):** nach dem Anfangstag bis einschließlich des gleichen Tages im Folgejahr; Antrag und Bewilligung als zwei Lesarten; Schalttag. -/
theorem imJahr372_beispiele :
    imJahr372 .abAntrag (kt 2026 3 2) (kt 2026 3 20) (kt 2026 3 2) = some false ∧
    imJahr372 .abAntrag (kt 2026 3 2) (kt 2026 3 20) (kt 2026 3 10) = some true ∧
    imJahr372 .abBewilligung (kt 2026 3 2) (kt 2026 3 20) (kt 2026 3 10) = some false ∧
    imJahr372 .abAntrag (kt 2026 3 2) (kt 2026 3 20) (kt 2027 3 2) = some true ∧
    imJahr372 .abAntrag (kt 2026 3 2) (kt 2026 3 20) (kt 2027 3 3) = some false ∧
    imJahr372 .abBewilligung (kt 2026 3 2) (kt 2026 3 20) (kt 2027 3 20) = some true ∧
    imJahr372 .abBewilligung (kt 2026 3 2) (kt 2026 3 20) (kt 2027 3 21) = some false ∧
    imJahr372 .abAntrag (kt 2028 2 29) (kt 2028 2 29) (kt 2029 2 28) = some true ∧
    imJahr372 .abAntrag (kt 2028 2 29) (kt 2028 2 29) (kt 2029 3 1) = some false ∧
    imJahr372 .abAntrag (kt 2026 3 20) (kt 2026 3 2) (kt 2026 3 30) = none ∧
    imJahrBeide372 (kt 2026 3 2) (kt 2026 3 20) (kt 2026 3 10) = some .offen ∧
    imJahrBeide372 (kt 2026 3 2) (kt 2026 3 20) (kt 2026 4 1) = some .ja ∧
    imJahrBeide372 (kt 2026 3 2) (kt 2026 3 20) (kt 2028 4 1) = some .nein ∧
    imJahrBeide372 (kt 2026 3 20) (kt 2026 3 2) (kt 2026 4 1) = none := by
  decide

/-- **§ 372 (Betrag, Beispiele):** nur die Raten im Jahr; ohne Raten, mit einer Rate über 0 Cent oder mit vertauschten Tagen none. -/
theorem betrag372_beispiele :
    betrag372 .abAntrag (kt 2026 3 2) (kt 2026 3 20) [(kt 2026 3 10, 100), (kt 2026 4 1, 200), (kt 2027 4 1, 400)] = some 300 ∧
    betrag372 .abBewilligung (kt 2026 3 2) (kt 2026 3 20) [(kt 2026 3 10, 100), (kt 2026 4 1, 200), (kt 2027 3 10, 400)] = some 600 ∧
    betrag372 .abAntrag (kt 2026 3 2) (kt 2026 3 20) [(kt 2027 4 1, 400)] = some 0 ∧
    betrag372 .abAntrag (kt 2026 3 2) (kt 2026 3 20) [] = none ∧
    betrag372 .abAntrag (kt 2026 3 2) (kt 2026 3 20) [(kt 2026 4 1, 0)] = none ∧
    betrag372 .abAntrag (kt 2026 3 20) (kt 2026 3 2) [(kt 2026 4 1, 100)] = none ∧
    betrag372 .abAntrag (kt 2026 3 2) (kt 2026 3 2) [(kt 2026 4 1, 100)] = some 100 := by
  decide

/-- **§ 373 (Beispiele):** Fehlen beide Aussprüche, ist zu bewilligen; ist nur einer rechtskräftig, weichen die Lesarten ab; beide rechtskräftig oder ein anderer Stand. -/
theorem bewilligung373_beispiele :
    bewilligung373 (titelInland370 (.aufgehobenNachWiderspruch .keine .keine)) true = .besteht ∧
    bewilligung373 (titelInland370 (.aufgehobenNachWiderspruch .rechtskraeftig .keine)) true = .offen ∧
    bewilligungNach373 .beidesFehlt (titelInland370 (.aufgehobenNachWiderspruch .keine .rechtskraeftig)) true = .ausgeschlossen ∧
    bewilligungNach373 .einesFehlt (titelInland370 (.aufgehobenNachWiderspruch .keine .rechtskraeftig)) true = .besteht ∧
    bewilligung373 (titelInland370 (.aufgehobenNachWiderspruch .rechtskraeftig .rechtskraeftig)) true = .ausgeschlossen ∧
    bewilligung373 (titelInland370 (.aufgehobenNachWiderspruch .nichtRechtskraeftig .keine)) true = .offen ∧
    bewilligung373 (titelInland370 (.aufgehobenNachWiderspruch .keine .keine)) false = .ausgeschlossen ∧
    bewilligung373 (titelInland370 anerkenntnisBerufung370) true = .nichtGeregelt ∧
    bewilligungNach373 .beidesFehlt (titelInland370 (.aufgehobenNachWiderspruch .nichtRechtskraeftig .keine)) true = .offen ∧
    festgestellt373 .nichtRechtskraeftig = .offen := by
  decide

/-- **§§ 370 bis 373 (Herkunft des Titels, RS0084564):** Inland, Deutschland in beiden Sichten und ein anderer Staat bei § 371, § 371a und § 373. -/
theorem herkunft370_beispiele :
    bewilligung371 .wortlaut ⟨anerkenntnisBerufung370, true, .deutschland, .geld⟩ true = .nichtGeregelt ∧
    bewilligung371 .rechtsprechung ⟨anerkenntnisBerufung370, true, .deutschland, .geld⟩ true = .besteht ∧
    bewilligung371 .rechtsprechung ⟨anerkenntnisBerufung370, true, .andererStaat, .geld⟩ true = .nichtGeregelt ∧
    bewilligung371 .rechtsprechung ⟨anerkenntnisBerufung370, true, .andererStaat, .kuenftigeUnterhaltsraten⟩ true = .nichtGeregelt ∧
    bewilligung371 .wortlaut ⟨anerkenntnisBerufung370, true, .andererStaat, .geld⟩ false = .ausgeschlossen ∧
    zulaessigNach371a .wortlaut ⟨anerkenntnisBerufung370, true, .deutschland, .geld⟩ .klaeger true true = .offen ∧
    zulaessigNach371a .rechtsprechung ⟨anerkenntnisBerufung370, true, .deutschland, .geld⟩ .klaeger true true = .besteht ∧
    zulaessigNach371a .rechtsprechung ⟨anerkenntnisBerufung370, true, .andererStaat, .geld⟩ .klaeger true true = .offen ∧
    zulaessigNach371a .rechtsprechung ⟨anerkenntnisBerufung370, true, .andererStaat, .geld⟩ .klaeger true false = .nichtGeregelt ∧
    zulaessigNach371a .wortlaut ⟨.beseitigt, true, .andererStaat, .geld⟩ .klaeger true true = .ausgeschlossen ∧
    bewilligung373 ⟨.aufgehobenNachWiderspruch .keine .keine, true, .inland, .geld⟩ true = .besteht ∧
    bewilligung373 ⟨.aufgehobenNachWiderspruch .keine .keine, true, .deutschland, .geld⟩ true = .nichtGeregelt ∧
    bewilligung373 ⟨.aufgehobenNachWiderspruch .keine .keine, true, .andererStaat, .geld⟩ true = .nichtGeregelt ∧
    bewilligung373 ⟨.aufgehobenNachWiderspruch .keine .keine, true, .andererStaat, .geld⟩ false = .ausgeschlossen := by
  decide

/-- **§§ 370 bis 373 (eine Grundlage genügt):** je ein Fall, in dem nur § 370, nur § 371, nur § 371a und nur § 373 trägt, und einer ohne jede Grundlage. -/
theorem erwirkbar370_beispiele :
    nebeneinander370 [.offen, .besteht] = .besteht ∧ nebeneinander370 [.ausgeschlossen, .offen] = .offen ∧
    erwirkbar370 .wortlaut (titelInland370 (.ausserstreit .nein)) true .ja .klaeger false = .besteht ∧
    erwirkbar370 .wortlaut (titelInland370 (.zahlungsauftrag .nichtZugestellt)) true .nein .klaeger false = .besteht ∧
    erwirkbar370 .wortlaut (titelInland370 (.endurteil (.zweite false (.erhoben .ausserordentlich)))) true .nein .klaeger true = .besteht ∧
    erwirkbar370 .wortlaut (titelInland370 (.aufgehobenNachWiderspruch .keine .keine)) true .nein .klaeger false = .besteht ∧
    erwirkbar370 .wortlaut (titelInland370 (.endurteil (.zweite false (.erhoben .ausserordentlich)))) true .nein .klaeger false = .ausgeschlossen ∧
    erwirkbar370 .wortlaut (titelInland370 (.endurteil (.zweite false (.erhoben .ordentlichMitAntrag508)))) true .nein .klaeger false = .offen ∧
    erwirkbar370 .wortlaut (titelInland370 (.strafgericht .rechtskraeftig)) true .ja .klaeger true = .nichtGeregelt ∧
    erwirkbar370 .wortlaut (titelInland370 (.anderer .ja)) true .ja .klaeger false = .nichtGeregelt := by
  decide

end AustrianLawLean.EO.Sicherstellung370
