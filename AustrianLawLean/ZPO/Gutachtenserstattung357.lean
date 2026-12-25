import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.Parteienvortraege176
import AustrianLawLean.ZPO.FristenFestsetzung
import AustrianLawLean.ZPO.ZeugnisVerweigerung320
import AustrianLawLean.ZPO.Prozessleitung180
import AustrianLawLean.ZPO.Sachverstaendige351
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Gutachtenserstattung, Eid und Verzicht (§§ 357 bis 363 ZPO)

Das Modul erfasst, wie das Gutachten des Sachverständigen erstattet wird: die schriftliche Begutachtung samt Frist, Mitteilung der Unmöglichkeit, Verlängerung, Anzeige bei Fristüberschreitungen und Erläuterung auf Verlangen (§ 357), den Eid des Sachverständigen samt Verzicht und Erinnerung (§ 358), die Mitteilung der Gegenstände und die Mitwirkung der Parteien mit Frist, Nachbringung und Kosten (§ 359), Frist oder Tagsatzung und die Verständigung der Parteien vom Einlangen (§ 360), mehrere Sachverständige (§ 361), Begründung, Befund und neuerliche Begutachtung (§ 362) und den Verzicht auf den Sachverständigenbeweis (§ 363). Wo der Text einen unbestimmten Begriff nennt („angemessen“, „unverzüglich“, „sogleich“, „von Belang“, „ungenügend“), ist er eine Wertung der Eingabe; das Modell setzt keine Zahl dafür, wo der Text keine nennt (die einzige Ausnahme ist die von der Rechtsprechung genannte Mindestfrist von vier Wochen, die das Modul aus `Sachverstaendige351` übernimmt).

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 357 (`NOR40243666`), § 358 (`NOR12020494`), § 359 (`NOR40030250`), § 360 (`NOR12020496`), § 361 (`NOR12020497`), § 362 (`NOR12020498`), § 363 (`NOR12020499`).

Zitate:
* **§ 357 ZPO:**
  * § 357 Abs 1 Satz 1: „Das erkennende Gericht oder der mit der Leitung der Beweisaufnahme betraute Richter kann auch die schriftliche Begutachtung anordnen.“
  * § 357 Abs 1 Satz 2: „Dabei hat das Gericht dem Sachverständigen eine angemessene Frist zu setzen, binnen der er das schriftliche Gutachten zu erstatten hat.“
  * § 357 Abs 1 Satz 3: „Ist die Einhaltung der dem Sachverständigen vom Gericht gesetzten Frist für diesen nicht möglich, so hat er dies dem Gericht binnen 14 Tagen ab Zustellung des Auftrags mitzuteilen und anzugeben, ob überhaupt und innerhalb welcher Frist ihm die Erstattung des Gutachtens möglich ist.“
  * § 357 Abs 1 Satz 4: „Das Gericht kann dem Sachverständigen die Frist verlängern.“
  * § 357 Abs 1a: „Sachverständige, die zum Zeitpunkt der Befassung oder der Bestellung durch das Gericht in mehr als zehn Verfahren die ihnen von der beauftragenden Stelle gesetzte oder bereits verlängerte Frist zur Erstattung eines schriftlichen Gutachtens überschritten haben, haben diesen Umstand dem Gericht unverzüglich mitzuteilen und diesem gegenüber gegebenenfalls zugleich glaubhaft zu machen, dass für die Einhaltung der vom Gericht in Aussicht genommenen oder gesetzten Frist zur Gutachtenserstattung hinreichend vorgekehrt ist.“
  * § 357 Abs 2: „Wird das Gutachten schriftlich erstattet, so sind die Sachverständigen verpflichtet, auf Verlangen über das schriftliche Gutachten mündliche Aufklärungen zu geben oder dieses bei der mündlichen Verhandlung zu erläutern.“
* **§ 358 ZPO:**
  * § 358 Abs 1 Satz 1: „Jeder Sachverständige hat vor dem Beginne der Beweisaufnahme den Sachverständigeneid zu leisten.“
  * § 358 Abs 1 Satz 2: „Von der Beeidigung des Sachverständigen kann abgesehen werden, wenn beide Parteien auf die Beeidigung verzichten.“
  * § 358 Abs 2: „Ist der Sachverständige für die Erstattung von Gutachten der erforderten Art im allgemeinen beeidet, so genügt die Erinnerung und Berufung auf den geleisteten Eid.“
* **§ 359 ZPO:**
  * § 359 Abs 1: „Den Sachverständigen sind diejenigen bei Gericht befindlichen Gegenstände, Actenstücke und Hilfsmittel mitzutheilen, welche für die Beantwortung der denselben vorgelegten Fragen erforderlich sind.“
  * § 359 Abs 2 Satz 1: „Benötigt der Sachverständige die Mitwirkung der Parteien oder dritter Personen und wird ihm diese auf seine Aufforderung nicht unverzüglich geleistet, so hat der Sachverständige dies dem Gericht unter genauer Auflistung der erforderlichen Mitwirkungshandlungen und der entgegenstehenden Hindernisse mitzuteilen.“
  * § 359 Abs 2 Satz 2: „Das Gericht hat sodann mit abgesondert nicht anfechtbarem Beschluss den Parteien das Erforderliche aufzutragen und ihnen hiefür eine angemessene Frist zu setzen.“
  * § 359 Abs 2 Satz 3: „Dieser Zeitraum ist in die dem Sachverständigen für die Begutachtung gesetzte Frist nicht einzurechnen.“
  * § 359 Abs 2 Satz 4: „Kommen die Parteien der Aufforderung des Gerichts nicht fristgerecht nach, so hat der Sachverständige sein Gutachten ohne Berücksichtigung des Fehlenden zu erstatten.“
  * § 359 Abs 2 Satz 5: „Werden die fehlenden Informationen noch vor Ausarbeitung des Gutachtens nachgebracht, so hat sie der Sachverständige sogleich zu berücksichtigen, ansonsten hat er ein Ergänzungsgutachen zu erstatten.“
  * § 359 Abs 2 Satz 6: „Die Kosten dieses Gutachtens tragen unabhängig vom Verfahrensausgang die säumigen Parteien zur ungeteilten Hand.“
* **§ 360 ZPO:**
  * § 360 Abs 1: „Kann eine gründliche und erschöpfende Begutachtung nicht sogleich erfolgen, so hat der die Beweisaufnahme leitende Richter für die Abgabe des Gutachtens eine Frist oder eine besondere Tagsatzung zu bestimmen.“
  * § 360 Abs 2 Satz 1: „Von dem Einlangen des schriftlichen Gutachtens sind die Parteien in Kenntnis zu setzen (§.“
  * § 360 Abs 2 Satz 2: „286).“
* **§ 361 ZPO:**
  * § 361 Satz 1: „Sind zur Abgabe eines Gutachtens mehrere Sachverständige bestellt, so können sie dasselbe gemeinsam erstatten, wenn ihre Ansichten übereinstimmen.“
  * § 361 Satz 2: „Sind sie verschiedener Ansicht, so hat jeder Sachverständige seine Ansicht und die für dieselbe sprechenden Gründe besonders darzulegen.“
* **§ 362 ZPO:**
  * § 362 Abs 1 Satz 1: „Das Gutachten ist stets zu begründen.“
  * § 362 Abs 1 Satz 2: „Vor Darlegung seiner Ansicht hat der Sachverständige in denjenigen Fällen, in welchen der Abgabe seines Gutachtens die Besichtigung von Personen, Sachen, Örtlichkeiten u. dgl. vorausging und die Kenntnis ihrer Beschaffenheit für das Verständnis und die Würdigung des Gutachtens von Belang ist, eine Beschreibung der besichtigten Gegenstände zu geben (Befund).“
  * § 362 Abs 2 Satz 1: „Erscheint das abgegebene Gutachten ungenügend oder wurden von den Sachverständigen verschiedene Ansichten ausgesprochen, so kann das Gericht auf Antrag oder von amtswegen anordnen, dass eine neuerliche Begutachtung durch dieselben oder durch andere Sachverständige oder doch mit Zuziehung anderer Sachverständiger stattfinde.“
  * § 362 Abs 2 Satz 2: „Eine solche Anordnung ist insbesondere auch dann zulässig, wenn ein Sachverständiger nach Abgabe des Gutachtens mit Erfolg abgelehnt wurde.“
  * § 362 Abs 2 Satz 3: „Zu diesen Anordnungen ist auch der beauftragte oder ersuchte Richter berechtigt.“
* **§ 363 ZPO:**
  * § 363 Abs 1 Satz 1: „Die Partei, welche den Beweis durch Sachverständige angeboten hat, kann auf denselben verzichten.“
  * § 363 Abs 1 Satz 2: „Der Gegner kann jedoch verlangen, dass die angeordnete Beweisaufnahme demungeachtet vorgenommen werde, wenn entweder die Beweisaufnahme bereits begonnen hat oder wenigstens die Sachverständigen zum Zwecke der Beweisaufnahme schon bei Gericht erschienen sind.“
  * § 363 Abs 2 Satz 1: „Die dem Vorsitzenden nach §.“
  * § 363 Abs 2 Satz 2: „183 zustehende Befugnis, von amtswegen eine Begutachtung durch Sachverständige anzuordnen, wird durch einen Verzicht der Parteien nicht berührt.“
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 357 (11 Treffer), § 358 (0 Treffer), § 359 (5 Treffer), § 360 (2 Treffer), § 361 (1 Treffer), § 362 (34 Treffer), § 363 (1 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 357, OGH **RS0119439** (`ECLI:AT:OGH0002:2004:RS0119439`, 1Ob141/04y; 1Ob123/05b; 5Ob137/08w; 5Ob206/10w; 4Ob93/12y; 10Ob43/12i; 6Ob153/12m; 6Ob25/12p; 6Ob51/13p; 1Ob135/14f; 9Ob11/15f; 10Ob50/15y; 16Ok9/15g; 8Ob113/15y; 8ObA59/15g; 4Ob102/17d; 2Ob151/16v; 5Ob171/18k; 5Ob170/18p; 3Ob246/18z; 7Ob17/22h; 10Ob44/22a; 4Ob126/23t; 6Ob155/24y; 5Ob174/24k; 16Ok11/25s; 8Ob105/25m; 9Ob53/25x; 10ObS144/25m; 10ObS36/26f; 2026-05-19): »Bei der Beweisaufnahme durch Sachverständige ist es deren Aufgabe, aufgrund ihrer einschlägigen Fachkenntnisse jene Methode auszuwählen, die sich zur Klärung der nach dem Gerichtsauftrag jeweils maßgebenden strittigen Tatfrage(n) am besten eignet; andernfalls verhinderte das Gericht, dem es an der notwendigen Fachkunde zur Lösung der durch Sachverständige zu beurteilenden Tatfragen mangelt, die Fruchtbarmachung spezifischen Expertenwissens. Das Gericht hat daher Sachverständigen die im Zuge der Auftragserledigung anzuwendende(n) Methode(n) im Allgemeinen nicht vorzuschreiben, gehört doch die Methodenwahl zum Kern der Sachverständigentätigkeit. Hier: Zum Bewertungsverfahren nach § 3 Abs 1 LBG.« Einordnung: Das Gericht darf dem Sachverständigen die Methode im Allgemeinen nicht vorschreiben, die Methodenwahl gehört zum Kern der Sachverständigentätigkeit; modelliert in `methodeVorschreibbar` (Voraussetzung eines besonderen Grundes nur als notwendige Bedingung, der Rechtssatz sagt „im Allgemeinen“); der Anlassfall (Bewertungsverfahren nach dem LBG) ist nicht modelliert.
* § 357, OLG Graz **RG0000203** (`ECLI:AT:OLG0639:2023:RG0000203`, 6R5/23m; 2023-01-25): »1. Eine Kostenentscheidung nach Klagsrückziehung bei Richterwechsel ist kein Anwendungsfall des § 412 ZPO; 2. Das Recht beider Parteien auf Erörterung des schriftlichen Gutachtens besteht unabhängig von dessen Ergebnissen.« Einordnung: Das Recht beider Parteien auf Erörterung des schriftlichen Gutachtens besteht unabhängig von dessen Ergebnissen (Nummer 1 des Rechtssatzes, die Kostenentscheidung nach Klagsrückziehung bei Richterwechsel, ist nicht modelliert); modelliert in `aufklaerungPflicht` (kein Parameter für das Ergebnis); steht in Spannung zum Rechtssatz RS0040677 (siehe Spannungen).
* § 357, OLG Wien **RW0000386** (`ECLI:AT:OLG0009:2007:RW0000386`, 13R108/07b; 1R16/18g; 1R99/22v; 2022-09-19): »Wer Beweisführer ist, ist im Rekursverfahren gegen Aufträge zum Erlag von Kostenvorschüssen nicht überprüfbar. Kostenvorschüsse zur Deckung der zukünftigen Kosten der Gutachtenserörterung sind zulässig, deren Nichterlag bleibt aber sanktionslos. Die Anberaumung der Verhandlung zur Gutachtenserörterung bzw die Ladung des Sachverständigen darf nicht vom Erlag eines ergänzenden Kostenvorschusses abhängig gemacht werden. Einem Rekurs gegen den Auftrag zum Erlag eines Kostenvorschusses zur Deckung der zukünftigen Kosten der Gutachtenserörterung oder -ergänzung fehlt es wegen der Sanktionslosigkeit dieses Auftrages an der Beschwer. Daher ist die Höhe des aufgetragenen Vorschusses nicht überprüfbar. Im gesamten Gebührenbestimmungsverfahren - somit auch bei Rekursen gegen Aufträge zum Erlag von Kostenvorschüssen - findet kein Kostenersatz statt.« Einordnung: Kostenvorschüsse für die künftigen Kosten der Gutachtenserörterung sind zulässig, ihr Nichterlag bleibt sanktionslos; die Anberaumung der Verhandlung zur Erörterung oder die Ladung des Sachverständigen darf nicht vom Erlag eines ergänzenden Kostenvorschusses abhängig gemacht werden (modelliert in `erloerterungVomVorschussAbhaengig`); die Überprüfbarkeit des Beweisführers und der Höhe sowie die Kostenersatzfrage im Gebührenbestimmungsverfahren sind nicht modelliert.
* § 357, OGH **RS0037552** (`ECLI:AT:OGH0002:1968:RS0037552`, 8Ob173/68; 8Ob329/71; 4Ob625/75 (4Ob626/75); 4Ob329/97d; 10ObS277/02m; 2Ob8/14m; 9ObA10/17m; 6Ob112/20v; 2020-10-22): »Fragen an den Sachverständigen können Prozessbehauptungen nicht ersetzen.« Einordnung: Fragen an den Sachverständigen können Prozessbehauptungen nicht ersetzen; die Behauptungslast ist nicht Gegenstand dieses Moduls und nicht modelliert.
* § 357, OLG Wien **RW0000945** (`ECLI:AT:OLG0009:2019:RW0000945`, 14R13/19p; 2019-02-18): »Der in § 366 Abs 2 ZPO enthaltene Rechtsmittelausschluss für Beschlüsse, mit denen gemäß § 360 Abs 1 ZPO eine Frist für die Abgabe des (schriftlichen) Gutachtens bestimmt wird, ist analog auch auf Beschlüsse anzuwenden, mit denen das Gericht dem Sachverständigen gemäß § 357 Abs 1 ZPO eine Frist für die Erstattung des schriftlichen Gutachtens setzt. Auch die Fristsetzung an den Sachverständigen nach § 357 Abs 1 ZPO ist daher unanfechtbar.« Einordnung: Der Rechtsmittelausschluss des § 366 Abs 2 für die Fristbestimmung nach § 360 Abs 1 gilt analog für die Fristsetzung an den Sachverständigen nach § 357 Abs 1; die Anfechtbarkeit steht im Modul `SachverstaendigenVerfahren364` (dort der Satz zur Analogie), nicht in diesem.
* § 357, OGH **RS0040376** (`ECLI:AT:OGH0002:1971:RS0040376`, 1Ob85/71; 1Ob102/74; 7Ob76/75; 7Ob53/75; 4Ob340/78; 1Ob520/81; 3Ob585/81; 6Ob724/83; 7Ob686/88; 3Ob111/01x; 6Ob245/07h; 1Ob116/08b; 9Ob47/08i; 6Ob216/14d; 4Ob88/18x; 2018-06-11): »Den Parteien steht auch bei einer vom Gericht angeordneten schriftlichen Begutachtung das Fragerecht zu; auch sie (und nicht nur das Gericht) können das "Verlangen" im Sinne des § 357, 2.Satz stellen (unter Heranziehung der Lehre Pollaks und Neumanns gegen jene Faschings).« Einordnung: Den Parteien steht auch bei schriftlicher Begutachtung das Fragerecht zu; auch sie (nicht nur das Gericht) können das „Verlangen“ des § 357 Abs 2 stellen; modelliert in `aufklaerungPflicht` mit dem Verlangenden ‚Partei‘ (das Fragerecht selbst in `BeweisaufnahmeAkten286.fragerecht`).
* § 357, OGH **RS0124314** (`ECLI:AT:OGH0002:2008:RS0124314`, 2Ob180/08x; 2008-10-30): »Aus § 25 GebAG ist abzuleiten, dass ein gerichtliches Sachverständigengutachten grundsätzlich so abgefasst sein soll und muss, dass eine mündliche Erörterung nicht notwendig ist. Der gerichtliche Sachverständige darf daher keineswegs darauf vertrauen, dass er sein Gutachten ohnehin bei einer mündlichen Erörterung noch ergänzen, richtigstellen, überarbeiten oder vervollständigen kann. Dies insbesondere dann nicht, wenn er auf die Notwendigkeit ausständiger Beweisaufnahmen für die endgültigen Schlussfolgerungen seines Gutachtens nicht hinweist.« Einordnung: Ein gerichtliches Sachverständigengutachten ist grundsätzlich so abzufassen, dass eine mündliche Erörterung nicht notwendig ist (§ 25 GebAG); der Sachverständige darf nicht darauf vertrauen, es später ergänzen zu können. Pflicht des Sachverständigen nach dem GebAG, nicht Gegenstand der ZPO-Norm; nicht modelliert.
* § 357, OGH **RS0124051** (`ECLI:AT:OGH0002:2008:RS0124051`, 9Ob47/08i; 2008-08-20): »Der Rechtsmittelausschluss des § 386 Abs 4 ZPO betrifft nur den Beschluss, mit dem dem Beweissicherungsantrag stattgegeben wird. Es ist daher nicht jeder im Beweissicherungsverfahren gefasste Beschluss unanfechtbar. Es wäre auch mit dem Zweck der Beweissicherung unvereinbar, dass Entscheidungen über die mündliche Erörterung des schriftlichen Befunds im Sinn des § 366 ZPO erst mit der nächsten abgesondert anfechtbaren Entscheidung oder überhaupt erst mittels Mängelrüge in der Berufung gegen die Entscheidung in der Hauptsache bekämpft werden könnten.« Einordnung: Der Rechtsmittelausschluss des § 386 Abs 4 betrifft nur den stattgebenden Beschluss im Beweissicherungsverfahren; Entscheidungen über die mündliche Erörterung des schriftlichen Befunds sind abgesondert anfechtbar; steht im Beweissicherungsmodul (Beweissicherung384), nicht in diesem.
* § 357, OGH **RS0040463** (`ECLI:AT:OGH0002:1976:RS0040463`, 6Ob132/75 (6Ob133/75); 7Ob629/87; 1987-10-29): »Ein Sachverständigengutachten ist in dem Rechtsstreit, in welchem es erstattet wurde, keine Urkunde im Sinne der Zivilprozessordnung.« Einordnung: Ein Sachverständigengutachten ist in dem Rechtsstreit, in dem es erstattet wurde, keine Urkunde im Sinn der ZPO; modelliert in `gutachtenAlsUrkunde`.
* § 357, OGH **RS0040677** (`ECLI:AT:OGH0002:1972:RS0040677`, 4Ob601/72; 5Ob162/75; 1Ob659/77; 1Ob520/81; 3Ob585/81; 2Ob595/86; 1987-03-10): »Ob das Gericht die schriftliche oder die mündliche Begutachtung durch einen Sachverständigen anordnet, ist allein in sein pflichtgemäßes Ermessen gelegt (§357 ZPO, Fasching II 491). Die Unterlassung der mündlichen Erörterung des schriftlichen Gutachtens kann keinen Verfahrensmangel begründen.« Einordnung: Ob das Gericht schriftlich oder mündlich begutachten lässt, steht in seinem pflichtgemäßen Ermessen (Befugnis in `schriftlicheBegutachtungAnordenbar`); die Unterlassung der mündlichen Erörterung des schriftlichen Gutachtens kann keinen Verfahrensmangel begründen: modelliert in `verfahrensmangelBeiUnterbleibenDerErlaeuterung` (steht in Spannung zu § 357 Abs 2 und zu RG0000203, siehe Spannungen).
* § 359, OGH **RS0040425** (`ECLI:AT:OGH0002:1968:RS0040425`, 8Ob7/68; 7Ob165/75; 6Ob321/01a; 5Ob181/09t; 9Ob44/11b; 2Ob97/14z; 1Ob210/16p; 4Ob24/18k; 2018-09-25): »Gegen den vom Prozeßrichter einer Partei erteilten Auftrag, dem Sachverständigen die erforderlichen Unterlagen binnen einer bestimmten Frist zur Verfügung zu stellen, widrigenfalls das Verfahren ohne Rücksicht auf die Beweisaufnahme auf Antrag des Gegners fortgesetzt werden würde, ist ein Rechtsmittel nicht zulässig.« Einordnung: Gegen den vom Prozessrichter einer Partei erteilten Auftrag, dem Sachverständigen die Unterlagen binnen bestimmter Frist zur Verfügung zu stellen, ist ein Rechtsmittel nicht zulässig; deckt § 359 Abs 2 Satz 2 („abgesondert nicht anfechtbar“), modelliert in `auftragAnParteienAbgesondertAnfechtbar`.
* § 359, OGH **RS0124313** (`ECLI:AT:OGH0002:2008:RS0124313`, 2Ob180/08x; 3Ob39/11y; 6Ob51/13p; 2013-05-08): »Aufgabe des gerichtlich bestellten Sachverständigen ist es, selbst den Gutachtensauftrag kritisch zu hinterfragen, seine Terminologie klarzustellen und den Beurteilungsgegenstand eindeutig abzugrenzen. Es ist auch seine Aufgabe, allenfalls notwendige weitere Unterlagen beizuschaffen und die allfällige Durchführung eines Ortsaugenscheins oder von Beweisaufnahmen anzuregen, die zur Durchführung des Gutachtensauftrags notwendig sind. Tut er dies nicht, begründet dies ein Verschulden.« Einordnung: Der Sachverständige hat den Gutachtensauftrag kritisch zu hinterfragen, notwendige Unterlagen beizuschaffen und notwendige Beweisaufnahmen anzuregen; tut er es nicht, begründet das ein Verschulden (Haftung/Gebührenfolge des Sachverständigen, nicht modelliert).
* § 359, OGH **RS0040686** (`ECLI:AT:OGH0002:1970:RS0040686`, 2Ob96/70; 1970-04-09): »Der Sachverständige muß eine der Abgabe des Gutachtens vorausgehende Besichtigung nicht in Gegenwart des Gerichtes vornehmen.« Einordnung: Der Sachverständige muss eine Besichtigung vor Abgabe des Gutachtens nicht in Gegenwart des Gerichts vornehmen; eine Wirkung auf die modellierten Pflichten hat das nicht, nicht modelliert.
* § 359, OGH **RS0040506** (`ECLI:AT:OGH0002:1934:RS0040506`, 2Ob681/34; 1934-08-14): »Die Bestimmungen des § 169 Geo alt sind auf die den Sachverständigen zur Ermöglichung ihres Gutachtens übergebenen Hilfsmittel (Meßbrücke) sinngemäß anzuwenden.« Einordnung: Die Geschäftsordnung für die Gerichte (§ 169 Geo alt) gilt sinngemäß für die dem Sachverständigen übergebenen Hilfsmittel; außerhalb der ZPO, nicht modelliert.
* § 360, OGH **RS0036909** (`ECLI:AT:OGH0002:1953:RS0036909`, 1Ob678/53; 2Ob297/64; 4Ob565/73; 2Ob185/76 (2Ob186/76); 2Ob14/80; 2Ob504/82; 8Ob1559/89; 3Ob111/01x; 9ObA237/02x; 6Ob216/14d; 2015-01-29): »Bei Schluss der Verhandlung nach § 193 ZPO sind die Parteien gemäß § 360 Abs 2 ZPO vom Einlangen des schriftlichen Sachverständigengutachtens zu verständigen. Wenn das Gutachten zu Bedenken Anlass gibt, ist die Verhandlung gemäß § 194 ZPO wieder zu eröffnen. Wenn aber den Bedenken der Parteien gegen das Sachverständigengutachten keine entscheidende Bedeutung zukommt, kann bei Nichteinhaltung der Bestimmungen der §§ 194, 360 Abs 2 ZPO nicht von einer beachtlichen Mangelhaftigkeit im Sinne des § 503 Z 2 ZPO gesprochen werden.« Einordnung: Bei Schluss der Verhandlung sind die Parteien gemäß § 360 Abs 2 vom Einlangen des schriftlichen Gutachtens zu verständigen; gibt das Gutachten zu Bedenken Anlass, ist die Verhandlung wieder zu eröffnen (§ 194, nicht modelliert); der Mangel ist nur beachtlich, wenn den Bedenken der Parteien entscheidende Bedeutung zukommt; modelliert in `verstaendigungsmangelBeachtlich` (notwendige Bedingung).
* § 361, OLG Innsbruck **RI0100202** (`ECLI:AT:OLG0819:2024:RI0100202`, 23Rs55/23v; 23Rs4/24w; 2024-02-27): »Legt der Versicherte dem Sozialgericht private Befunde oder Gutachten von Ärzten, die ihn behandeln vor, dürfen diese nicht übergangen werden, sondern sind dem gerichtlich bestellten Sachverständigen, in dessen Fachgebiet sie fallen, zur Einsicht (und Berücksichtigung) vorzulegen.« Einordnung: Private Befunde oder Gutachten der behandelnden Ärzte dürfen im Sozialgerichtsverfahren nicht übergangen werden, sondern sind dem gerichtlich bestellten Sachverständigen zur Einsicht und Berücksichtigung vorzulegen; Sozialgerichtsverfahren (ASGG), Entscheidung eines Gerichts zweiter Instanz, nicht modelliert.
* § 362, OGH **RS0113643** (`ECLI:AT:OGH0002:2000:RS0113643`, 6Ob273/99m; 9Ob346/00y; 6Ob117/02b; 5Ob136/02i; 7Ob120/04d; 9Ob111/04w; 6Ob216/06t; 3Ob15/09s; 7Ob224/09f; 8ObA61/10v; 7Ob171/10p; 7Ob240/10k; 7Ob21/11f; 8Ob69/10w; 16Ok8/10; 7Ob236/11y; 3Ob230/11m; 3Ob68/14t; 5Ob33/15m; 3Ob67/15x; 6Ob78/15m; 8ObA59/15g; 8ObA53/16a; 1Ob10/17b; 5Ob34/18p; 9Ob90/18b; 4Ob98/19v; 3Ob27/20x; 4Ob188/20f; 10ObS100/21k; 10ObS196/21b; 8Ob12/22f; 10ObS36/22z; 6Ob214/22x; 10ObS5/23t; 2Ob13/23k; 1Ob32/23x; 7Ob90/23w; 10ObS67/23k; 9Ob12/23i; 7Ob69/24h; 7Ob61/24g; 7Ob201/24w; 2Ob155/24v; 1Ob30/25f; 6Ob155/24y; 5Ob174/24k; 4Ob146/25m; 1Ob114/25h; 2Ob176/25h; 1Ob176/25a; 5Ob199/25p; 1Ob101/25x; 4Ob165/25f; 3Ob25/26m; 3Ob76/26m; 3Ob107/26w; 10ObS36/26f; 3Ob141/26w; 2026-09-29): »Die Vollständigkeit und Schlüssigkeit eines Sachverständigengutachtens und die allfällige Notwendigkeit einer Ergänzung oder eines Vorgehens nach § 362 Abs 2 ZPO fallen in den Bereich der vom Obersten Gerichtshof nicht überprüfbaren Beweiswürdigung. Wenn das Berufungsgericht den Sachverhalt für noch nicht ausreichend festgestellt erachtet und dies nicht auf einer irrigen Rechtsansicht beruht, kann der Oberste Gerichtshof, der nicht Tatsacheninstanz ist, der Verfahrensergänzung nicht entgegentreten.« Einordnung: Vollständigkeit und Schlüssigkeit des Gutachtens und die Notwendigkeit der Ergänzung oder des Vorgehens nach § 362 Abs 2 fallen in die vom Obersten Gerichtshof nicht überprüfbare Beweiswürdigung; modelliert in `revisionsrechtlichPruefbar`; steht in Spannung zu RS0040597 (siehe Spannungen).
* § 362, OGH **RS0040667** (`ECLI:AT:OGH0002:1973:RS0040667`, 5Ob176/73 (5Ob214/73); 5Ob146/73 (5Ob155/73); 5Ob179/73 (5Ob215/73); 5Ob180/73 (5Ob216/73); 1Ob566/77; 2Ob149/78; 10ObS286/88; 10ObS253/89; 3Ob284/01p; 10ObS316/02x; 6Ob241/04s; 9Ob47/05k; 7Ob252/09y; 3Ob80/10a; 7Ob81/10b (7Ob97/10f); 2Ob184/11i; 7Ob53/12p; 6Ob238/12m; 1Ob20/13t; 4Ob87/21d; 9Ob86/24y; 9Ob29/25t; 2025-09-23): »Der Oberste Gerichtshof ist mit Fasching III 489 der Ansicht, dass ein Sachverständiger unter den Voraussetzungen des zweiten Satzes des § 355 Abs 2 ZPO auch noch im Verfahren zweiter Instanz abgelehnt werden kann. Wie in allen Fällen einer nachträglichen Ablehnung darf dann das bereits erstattete Gutachten des mit Erfolg abgelehnten Sachverständigen nicht mehr als Prozessstoff berücksichtigt werden (Fasching III 486 § 355 Anmerkung 1); das Gericht hat vielmehr im Sinne des § 362 Abs 2 Satz 2 ZPO eine neuerliche Begutachtung durch einen anderen, unbefangenen Sachverständigen anzuordnen. Das gleiche Recht zur Wiederholung eines in erster Instanz durchgeführten Sachverständigenbeweises steht gemäß § 488 Abs 3 ZPO auch dem Berufungsgericht zu.« Einordnung: Ein Sachverständiger kann unter den Voraussetzungen des § 355 Abs 2 Satz 2 auch noch im Verfahren zweiter Instanz abgelehnt werden; sein Gutachten darf nicht mehr als Prozessstoff verwertet werden, eine neuerliche Begutachtung ist anzuordnen; modelliert in `SachverstaendigenAblehnung355.gutachtenDesAbgelehntenVerwertbar` und, für die Anordnung, in `neuerlicheBegutachtungAnordenbar` (Satz `neuerliche_nach_ablehnung_stets`).
* § 362, OGH **RS0040597** (`ECLI:AT:OGH0002:1967:RS0040597`, 5Ob75/67; 1Ob160/72; 7Ob514/78; 1Ob42/79; 8Ob549/84; 10ObS93/99w; 10ObS141/00h; 10ObS350/00v; 7Ob46/01t; 1Ob188/01f; 8Ob110/02p; 10ObS228/02f; 1Ob35/02g; 7Ob213/03d; 7Ob271/02g; 7Ob256/03b; 6Ob216/14d; 9Ob90/18b; 10ObS39/22s; 10ObS147/22y; 10ObS24/23m; 10ObS19/24b; 9ObA33/24d; 10ObS91/23i; 10ObS49/24i; 1Ob87/24m; 10ob41/24p; 10ObS2/25d; 10ObS6/25t; 2025-03-18): »Wenn das Berufungsgericht trotz Mängelrüge die geltendgemachte Verletzung der Bestimmung des § 362 Abs 2 ZPO nicht wahrnimmt, vielmehr seinerseits diese Bestimmung verletzt, liegt darin ein Mangel des Berufungsverfahrens.« Einordnung: Nimmt das Berufungsgericht trotz Mängelrüge die gerügte Verletzung des § 362 Abs 2 nicht wahr, verletzt es die Bestimmung seinerseits: Mangel des Berufungsverfahrens; modelliert in `revisionsrechtlichPruefbar`; steht in Spannung zu RS0113643 (siehe Spannungen).
* § 362, OLG Innsbruck **RI0100181** (`ECLI:AT:OLG0819:2023:RI0100181`, 23Rs27/23a; 2023-08-30): »Da das Gericht auf das Fachwissen gerichtlich beeideter Sachverständiger angewiesen ist, muss es sich darauf beschränken, ein eingeholtes Gutachten nach allgemeinen Erfahrungssätzen und seinen besonderen, im Zug der Zivilgerichtsbarkeit erworbenen Kenntnissen auf seine Nachvollziehbarkeit zu überprüfen.« Einordnung: Das Gericht muss sich darauf beschränken, ein eingeholtes Gutachten eines gerichtlich beeideten Sachverständigen nach allgemeinen Erfahrungssätzen und seinen im Zivilrechtsweg erworbenen Kenntnissen auf Nachvollziehbarkeit zu überprüfen; Würdigungsmaßstab, nicht modelliert, Entscheidung eines Gerichts zweiter Instanz.
* § 362, OGH **RS0040598** (`ECLI:AT:OGH0002:1971:RS0040598`, 1Ob220/71; 1Ob272/71; 1Ob160/72; 5Ob31/75; 5Ob598/82 (5Ob599/82); 7Ob682/83; 4Ob19/99v; 4Ob77/01d; 8Ob110/02p; 9Ob216/02h; 9Ob21/03h; 4Ob214/04f; 8Ob161/06v; 6Ob213/11h; 16Ok8/10; 3Ob144/22f; 7Ob192/22v; 2022-11-23): »Ein Sachverständigengutachten kann durch Zeugen nicht entkräftet werden.« Einordnung: Ein Sachverständigengutachten kann durch Zeugen nicht entkräftet werden; modelliert in `entkraeftungDurchZeugen`.
* § 362, OGH **RS0040554** (`ECLI:AT:OGH0002:1987:RS0040554`, 9ObS23/87; 10ObS124/88; 10ObS260/88; 10ObS312/88; 10ObS19/89; 10ObS125/90; 10ObS396/90; 10ObS302/91; 10ObS368/91; 10ObS67/92; 10ObS230/92; 10ObS165/93; 10ObS234/93; 10ObS135/94; 10ObS177/95; 10ObS164/95; 10ObS2022/96t; 10ObS2464/96t; 10ObS69/97p; 10ObS179/97i; 10ObS318/97f; 10ObS362/97a; 10ObS414/97y; 10ObS386/97f; 10ObS405/97z; 10ObS256/98i; 10ObS55/99g; 10ObS50/99x; 10ObS73/99d; 10ObS97/01i; 10ObS187/01z; 10ObS120/01x; 10ObS328/01k; 10ObS97/02s; 10ObS59/02b; 10ObS218/02k; 10ObS22/07v; 10ObS43/08h; 10ObS90/16g; 10ObS35/22b; 2022-05-24): »Die Fragestellung an den ärztlichen Gutachter hat sich auch auf den Umfang der Minderung der Erwerbsfähigkeit zu erstrecken. Dem Gericht bleibt dann die Aufgabe, auf Grund des Befundes, der Beurteilung und der Antworten auf die an den Sachverständigen gestellten Fragen nachzuprüfen, ob diese Schätzung zutreffen kann oder dabei wichtige Gesichtspunkte nicht berücksichtigt wurden und ein Abweichen von dieser ärztlichen Schätzung daher richtig und begründet ist.« Einordnung: Die Fragestellung an den ärztlichen Gutachter hat sich auch auf den Umfang der Minderung der Erwerbsfähigkeit zu erstrecken; das Gericht prüft die Schätzung nach; Sozialrecht, nicht modelliert.
* § 362, OGH **RS0040632** (`ECLI:AT:OGH0002:1989:RS0040632`, 3Ob517/89; 2Ob208/20g; 2021-02-25): »Bestehen Bedenken gegen den Beweiswert eines Sachverständigengutachtens, können ergänzende Beweisaufnahmen auch dann stattfinden, wenn das Gutachten frei von Widersprüchen oder sonstigen Verstößen gegen die Denkgesetze ist.« Einordnung: Bei Bedenken gegen den Beweiswert eines Sachverständigengutachtens sind ergänzende Beweisaufnahmen auch bei einem Gutachten ohne Widersprüche zulässig; modelliert in `ergaenzendeBeweisaufnahmeZulaessig`.
* § 362, OGH **RS0040588** (`ECLI:AT:OGH0002:1955:RS0040588`, 7Ob359/55; 2Ob301/57; 2Ob353/66 (2Ob354/66); 2Ob94/68; 2Ob259/68; 2Ob289/74; 5Ob161/75; 2Ob116/76; 8Ob157/76; 8Ob196/76; 8Ob240/79; 1Ob25/82; 7Ob697/82; 1Ob718/82 (1Ob719/82); 7Ob707/83; 1Ob238/99b; 10ObS316/02x; 6Ob4/09w; 3Ob77/10k; 4Ob96/20a; 2020-09-22): »Das Gericht hat, wenn es ein Sachverständigengutachten für ungenügend erachtet, ein neues Gutachten durch einen anderen Sachverständigen einzuholen. Es ist aber nicht gehalten, das ungenügend erscheinende Gutachten ergänzen zu lassen oder Widersprüche zwischen diesem und dem neuen Gutachten aufklären zu lassen. Es kann sich vielmehr ohne weitere Erhebung dem ihm verlässlichen neuen Gutachten anschließen.« Einordnung: Hält das Gericht ein Gutachten für ungenügend, hat es ein neues Gutachten durch einen anderen Sachverständigen einzuholen; es muss das Gutachten nicht ergänzen lassen und nicht Widersprüche zum neuen Gutachten aufklären; modelliert in `ergaenzungPflicht` (keine Pflicht zur Ergänzung); die Befugnis zur neuerlichen Begutachtung selbst steht in `neuerlicheBegutachtungAnordenbar`.
* § 362, OGH **RS0040592** (`ECLI:AT:OGH0002:1968:RS0040592`, 2Ob94/68; 8Ob244/70 (8Ob245/70); 1Ob208/71; 1Ob100/73; 7Ob144/73; 4Ob577/74; 3Ob224/74; 2Ob15/75; 8Ob164/75; 7Ob55/76; 7Ob577/77; 8Ob201/77 (8Ob202/77); 2Ob109/78; 4Ob80/80; 6Ob721/81; 1Ob720/81; 5Ob578/82; 5Ob598/82 (5Ob599/82); 4Ob38/82; 7Ob506/83; 8Ob67/86; 3Ob657/86 (3Ob658/86); 9ObS21/87; 2Ob528/87; 10ObS266/89; 1Ob140/99s; 16Ok9/01; 10ObS19/02w; 7Ob316/01y; 7Ob53/02y; 6Ob172/02s; 8Ob110/02p; 6Ob119/03y; 8Ob152/03s; 6Ob49/04f; 9Ob3/05i; 10ObS151/13y; 6Ob193/16z; 9Ob90/18b; 6Ob55/19k; 9Ob47/19f; 2019-09-23): »Das Gericht ist nicht verpflichtet, allfällige Widersprüche zwischen einem Privatgutachten, auch wenn dieser Gutachter generell gerichtlich beeidet ist, und dem Gutachten eines vom Gericht zur Erstattung eines Gutachtens in einer bestimmten Rechtssache herangezogenen Sachverständigen aufzuklären. Es kann sich vielmehr ohne weitere Erhebungen dem ihm als verlässlich erscheinenden Gutachten anschließen.« Einordnung: Das Gericht muss Widersprüche zwischen einem Privatgutachten und dem Gutachten des gerichtlich bestellten Sachverständigen nicht aufklären und kann sich dem als verlässlich erscheinenden Gutachten anschließen; modelliert in `widerspruchZumPrivatgutachtenAufzuklaeren`.
* § 363, OGH **RS0040764** (`ECLI:AT:OGH0002:1967:RS0040764`, 1Ob1/67; 1967-02-09): »Zur Frage eines konkludenten Verzichtes der Partei auf die Durchführung des schon beschlossenen Sachverständigenbeweises.« Einordnung: Der Rechtssatz stellt nur die Frage eines konkludenten Verzichts der Partei auf die Durchführung des schon beschlossenen Sachverständigenbeweises; er sagt nichts zum Ergebnis, nicht modelliert.

## Spannungen

### Die Unterlassung der mündlichen Erörterung des schriftlichen Gutachtens: kein Verfahrensmangel nach dem einen Rechtssatz, ein Recht der Parteien nach dem Wortlaut und einem anderen
**Art:** Höchstgericht

**Wortlaut:** § 357 Abs 2: „Wird das Gutachten schriftlich erstattet, so sind die Sachverständigen verpflichtet, auf Verlangen über das schriftliche Gutachten mündliche Aufklärungen zu geben oder dieses bei der mündlichen Verhandlung zu erläutern.“ (`NOR40243666`); der Wortlaut sagt nicht, welche Folge es hat, wenn das Verlangte unterbleibt.

**Rechtsprechung:** OGH RS0040677: »Ob das Gericht die schriftliche oder die mündliche Begutachtung durch einen Sachverständigen anordnet, ist allein in sein pflichtgemäßes Ermessen gelegt (§357 ZPO, Fasching II 491). Die Unterlassung der mündlichen Erörterung des schriftlichen Gutachtens kann keinen Verfahrensmangel begründen.« Dagegen OLG Graz RG0000203 (2023): »… 2. Das Recht beider Parteien auf Erörterung des schriftlichen Gutachtens besteht unabhängig von dessen Ergebnissen.« und OGH RS0040376: »Den Parteien steht auch bei einer vom Gericht angeordneten schriftlichen Begutachtung das Fragerecht zu; auch sie (und nicht nur das Gericht) können das „Verlangen“ im Sinne des § 357, 2.Satz stellen …«

**Modell:** Das Modell lässt die Frage `offen`, wenn die Erörterung verlangt wurde (`verfahrensmangelBeiUnterbleibenDerErlaeuterung`); hat niemand sie verlangt, ist ein Mangel ausgeschlossen. Die Pflicht des Sachverständigen auf Verlangen ist unabhängig davon `besteht` (`aufklaerungPflicht`): Die Rechtssätze sind vereinbar, wenn der erste nur den Fall meint, in dem die Erörterung nicht verlangt wurde, oder die Folge des Unterbleibens nicht die Ablehnung eines Mangels überhaupt, sondern die Revisibilität im Einzelfall betrifft; der Text der Rechtssätze sagt es nicht.

### Die Notwendigkeit der Ergänzung (§ 362 Abs 2): nicht überprüfbare Beweiswürdigung nach dem einen Rechtssatz, Mangel des Berufungsverfahrens nach dem anderen
**Art:** Höchstgericht

**Wortlaut:** § 362 Abs 2 Satz 1: „Erscheint das abgegebene Gutachten ungenügend oder wurden von den Sachverständigen verschiedene Ansichten ausgesprochen, so kann das Gericht auf Antrag oder von amtswegen anordnen, dass eine neuerliche Begutachtung durch dieselben oder durch andere Sachverständige oder doch mit Zuziehung anderer Sachverständiger stattfinde.“ (`NOR12020498`); der Wortlaut sagt nichts zur Anfechtbarkeit der Entscheidung, ob das Gericht dies anordnet.

**Rechtsprechung:** OGH RS0113643: »Die Vollständigkeit und Schlüssigkeit eines Sachverständigengutachtens und die allfällige Notwendigkeit einer Ergänzung oder eines Vorgehens nach § 362 Abs 2 ZPO fallen in den Bereich der vom Obersten Gerichtshof nicht überprüfbaren Beweiswürdigung. …« Dagegen OGH RS0040597: »Wenn das Berufungsgericht trotz Mängelrüge die geltendgemachte Verletzung der Bestimmung des § 362 Abs 2 ZPO nicht wahrnimmt, vielmehr seinerseits diese Bestimmung verletzt, liegt darin ein Mangel des Berufungsverfahrens.«

**Modell:** Das Modell lässt die Prüfbarkeit durch den Obersten Gerichtshof `offen`, wenn die Verletzung gerügt wurde und das Berufungsgericht die Mängelrüge übergangen hat (`revisionsrechtlichPruefbar`); wurde sie gerügt und nicht übergangen, ist sie nach RS0113643 ausgeschlossen, wurde sie nicht gerügt, regeln die Rechtssätze nichts. Die Rechtssätze sind vereinbar, wenn ‚Notwendigkeit der Ergänzung‘ (Beweiswürdigung) und ‚Nichtwahrnehmung der gerügten Verletzung‘ (Verfahrensmangel) verschiedene Fragen betreffen; die Texte sagen nicht, wo die Grenze liegt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Angemessene Frist (§ 357 Abs 1 Satz 2):** „angemessene Frist“ sagt der Text nicht in Tagen; das Modul übernimmt die Mindestfrist der Rechtsprechung (OGH RS0111566, vier Wochen nach dem Untersuchungstermin) aus `Sachverstaendige351` (`fristSetzungPflicht`), mit der dortigen Behandlung kürzerer Fristen. Satz 2 beginnt mit „Dabei“ und knüpft an die angeordnete schriftliche Begutachtung (Satz 1) an; bei mündlicher Begutachtung regelt er nichts (`fristSetzungPflicht`, Parameter ‚schriftlicheBegutachtungAngeordnet‘).
* **Zeitpunkt der Anzeige (§ 357 Abs 1a):** „zum Zeitpunkt der Befassung oder der Bestellung“: Der Text nennt als Schwelle „mehr als zehn Verfahren“; das Modell zählt nur die Verfahren (`anzeigeSchwelle`, Grenzfälle 10 und 11) und lässt „unverzüglich“ als Wertung der Eingabe, weil der Text keine Frist nennt.
* **„Gegebenenfalls“ (§ 357 Abs 1a):** Wann die Glaubhaftmachung der hinreichenden Vorkehrung „gegebenenfalls zugleich“ geschuldet ist, sagt der Text nicht; das Modell übernimmt die Wertung aus der Eingabe (`glaubhaftmachungDerVorkehrung`).
* **Beeidigung nach Verzicht (§ 358 Abs 1 Satz 2):** „kann … wenn beide Parteien auf die Beeidigung verzichten“ ist als Befugnis mit der Voraussetzung des Verzichts beider Parteien gelesen (`beeidigungEntbehrlich`); ob das Gericht trotz Verzichts beeiden lassen kann, sagt der Text nicht und wird nicht geregelt. Dass das Gericht tatsächlich von der Beeidigung abgesehen hat, ist eine Tatsache der Eingabe (`eidVorBeginnErfuellt`, Parameter ‚gerichtHatVonDerBeeidigungAbgesehen‘); ohne sie bleibt der fehlende Eid eine verfehlte Pflicht.
* **Erinnerung an den Eid (§ 358 Abs 2):** „so genügt die Erinnerung und Berufung auf den geleisteten Eid“ sagt nicht, ob dann auch der Verzicht beider Parteien noch gefragt ist; das Modell lässt die Pflicht des Satzes 1 entfallen, sobald eine der beiden Voraussetzungen erfüllt ist und ihre Tatsache vorliegt: beim Verzicht das Absehen des Gerichts, bei der Erinnerung die tatsächliche Erinnerung und Berufung auf den Eid (Parameter ‚erinnerungUndBerufungAufDenEid‘ von `eidVorBeginnErfuellt`).
* **Kosten „dieses Gutachtens“ (§ 359 Abs 2 Satz 6):** Der Text nennt kein Beziehungswort; das Modell nimmt für das Ergänzungsgutachten (Satz 5) die Kostenfolge an und lässt sie für das Gutachten ohne Berücksichtigung des Fehlenden (Satz 4) `offen` (`kostenTragenSaeumige`).
* **Ende der Frist für den Sachverständigen (§ 359 Abs 2 Satz 3):** Der Text sagt, dass der Zeitraum nicht einzurechnen ist; das Modell verlängert das Ende der Frist um die Länge des Zeitraums und rechnet das neue Ende mit dem Fristbaustein (`Bevollmaechtigte34.tagesfristEndeOffen`), nicht von Hand. Ob die Verlängerung wie eine gerichtliche Frist nach § 126 Abs 2 auf den nächsten Werktag rückt, sagt der Text nicht: Fällt das rechnerische Ende auf einen freien Tag (Beispiel Freitag, 25. 12. 2026), ist das Ende `offen` zwischen ihm und dem verschobenen Tag (`gutachtenfristEndeOhneZeitraum`).
* **„Sogleich“ (§ 360 Abs 1):** Ob die Begutachtung sofort möglich ist, ist eine Wertung der Eingabe (`fristOderTagsatzungBestimmt`).
* **Folge der unterbliebenen Verständigung (§ 360 Abs 2):** Der Text ordnet keine Folge an; das Modell sagt nur, dass die Pflicht verfehlt ist (`parteienVomEinlangenVerstaendigt`); die Rechtsprechung (OGH RS0036909) macht den Mangel nur bei entscheidender Bedeutung der Bedenken beachtlich (`verstaendigungsmangelBeachtlich`).
* **Mehrere Sachverständige (§ 361):** „Wenn ihre Ansichten übereinstimmen“ ist eine Wertung der Eingabe; sind die Ansichten offen, bleiben beide Folgen offen (`gemeinsamesGutachtenMoeglich`, `ansichtBesondersDarzulegen`).
* **Berechtigte zur Anordnung (§ 362 Abs 2 Satz 3):** „Zu diesen Anordnungen“ nennt die neuerliche Begutachtung; das Modell gibt allen drei Organen die Berechtigung (`anordnungBerechtigt`), ohne Voraussetzungen, weil der Text keine nennt.
* **Verzicht und Fortsetzung (§ 363 Abs 1):** Das Verlangen des Gegners besteht nach dem Text bei begonnener Beweisaufnahme oder erschienenen Sachverständigen; für den Rest regelt der Text nichts, das Modell schließt das Verlangen dort aus, wie `ZeugenRechtsmittel345.verlangenDesGegners` für den Zeugen (`verlangenDesGegners`).

## Befunde

* **Befund:** Auch die 14 Tage, in denen Sachverständige melden müssen, dass sie die Frist nicht halten können, begannen am 1. Mai 2020 neu (`mitteilungsfrist357_fruehjahr2020`).

Das Modul `Gutachtenserstattung357` bildet die Paragraphen 357 bis 363 in 42 Definitionen ab; alle Sätze sind ohne `sorry` bewiesen, die Beispiele und die allgemeinen Sätze stehen am Ende. Die Befunde im Einzelnen:

* **Beispiele (`anordnung_357_beispiele`, `mitteilung_357_beispiele`, `anzeige_357_beispiele`, `aufklaerung_357_beispiele`, `rechtsprechung_357_beispiele`):** Jeweils beide Seiten der Grenze: 27 und 28 Tage, 10 und 11 Verfahren, 28. und 29. Dezember, Verlangender Gericht, Partei und andere.
* **Frist der Mitteilung (`mitteilung_357_beispiele`):** Die 14 Tage nach Zustellung des Auftrags am 11. Dezember 2026 enden am Freitag, 25. Dezember (Weihnachten) und rücken nach § 126 Abs 2 auf Montag, 28. Dezember; am 28. Dezember ist die Mitteilung rechtzeitig, am 29. Dezember nicht; ohne Feiertag (Zustellung am 1. Dezember) endet die Frist am 15. Dezember.
* **Eid (`eid_358_beispiele`):** Der Eid vor dem Beginn erfüllt die Pflicht; sie entfällt, wenn das Gericht bei Verzicht beider Parteien abgesehen hat oder wenn auf den allgemeinen Eid erinnert und berufen wurde; sonst ist sie verfehlt (auch bei Verzicht, aber ohne Absehen des Gerichts), bei offenen Voraussetzungen offen.
* **Baustein ‚Pflicht, die an eine Voraussetzung geknüpft ist‘ (`pflicht_baustein_beispiele`, `pflicht_bei_offener_voraussetzung_offen`, `pflichtWennVoraussetzung_monoton`):** Ist die Voraussetzung offen, ist das Ergebnis offen, gleich ob die Pflicht erfüllt ist; der Baustein ist monoton.
* **Mitwirkung (`mitwirkung_359_beispiele`, `nachbringung_359_beispiele`, `kosten_359_beispiele`):** Die Pflicht des Sachverständigen und der Gerichtsauftrag; die Frist der Parteien endet am Montag, 28. Dezember, rechtzeitige Leistung und verspätete Leistung; vor der Ausarbeitung die sogleiche Berücksichtigung, danach das Ergänzungsgutachten (Satz `kosten_359_unabhaengig_vom_ausgang`: Verfahrensausgang unerheblich).
* **Fristen und Verständigung (`frist_360_beispiele`, `verstaendigungsmangel_nie_besteht`):** Die Verständigung ist Pflicht, sobald ein schriftliches Gutachten eingelangt ist; der Mangel ist nur bei entscheidender Bedeutung beachtlich.
* **Mehrere Sachverständige (`mehrere_361_beispiele`, `gemeinsam_oder_gesondert`):** Die beiden Folgen schließen einander aus.
* **Neuerliche Begutachtung (`neuerliche_362_beispiele`, `neuerliche_nach_ablehnung_stets`, `revision_362_beispiele`):** Die Voraussetzungen „ungenügend“ oder „verschiedene Ansichten“, die Zulässigkeit nach erfolgreicher Ablehnung unabhängig davon, die Berechtigten, die Rechtssätze zur Ergänzung.
* **Verzicht (`verzicht_363_beispiele`, `amtswegig_363_beispiele`, `amtswegig_unabhaengig_vom_verzicht`):** Der Gegner kann bei begonnener Beweisaufnahme oder erschienenen Sachverständigen Fortsetzung verlangen; die Befugnis nach § 183 bleibt vom Verzicht unberührt.

**Annahmen:**

* Die Zerlegung des RIS-Textes ist nicht künstlich; jeder Absatz und Satz ist einer eigenen Stelle zugeordnet. § 360 Abs 2 Satz 1 und 2 (und § 363 Abs 2 Satz 1 und 2) sind im RIS-Text je ein Satz, der an der Abkürzung „§.“ geteilt ist; beide Teile sind derselben Definition zugeordnet.
* Kodierung wie in `Sachverstaendige351`: Pflicht erfüllt = `besteht`, verfehlt = `ausgeschlossen`, ‚Norm schweigt‘ = `nichtGeregelt`. Eine nicht geregelte Folge ist nie `false`.
* „kann … wenn“ (§ 358 Abs 1 Satz 2, § 361 Satz 1, § 363 Abs 1 Satz 2) ist eine Befugnis (`befugnis`): Ihre Voraussetzung ist notwendig; ohne sie ist die Befugnis ausgeschlossen (`beeidigungEntbehrlich`, `gemeinsamesGutachtenMoeglich`, `verlangenDesGegners`). Bei § 362 Abs 2 Satz 1 und der Verlängerung der Frist ist das nicht so gelesen: Fehlen beide Voraussetzungen der neuerlichen Begutachtung, sagt der Text nichts (`nichtGeregelt`), denn ergänzende Beweisaufnahmen sind auch ohne Widersprüche zulässig (OGH RS0040632).
* Die Frist der Parteien nach § 359 Abs 2 Satz 2 ist eine gerichtliche Frist in Tagen ab Zustellung, deren Ende nach § 126 Abs 2 verschoben wird (wie `Prozessfaehigkeitsmangel.gerichtlicheFristEnde`, `Bevollmaechtigte34.tagesfristEnde`); die dem Sachverständigen gesetzte Frist wird nicht berechnet, weil das Gericht ihr Ende bestimmt; nur ihre Verlängerung um den Zeitraum der Mitwirkung (Satz 3) rechnet das Modul mit dem Fristbaustein, mit offener Verschiebung nach § 126 Abs 2.
* Die 14 Tage des § 357 Abs 1 Satz 3 sind eine gesetzliche Tagesfrist mit der Verschiebung nach § 126 Abs 2.
* Die Rechtsprechung zur Mindestfrist von vier Wochen (OGH RS0111566) gilt für die Frist nach § 357 Abs 1 Satz 2 ebenso wie für die Frist in `Sachverstaendige351`; das Modul übernimmt sie, ohne neu zu entscheiden.
* § 363 Abs 2 verweist auf § 183; das Modul ruft `Prozessleitung180.verfuegungZulaessig` für den Sachverständigenbeweis auf (Z 4, dort `befugnis`, ohne den Ausschluss bei Erklärung beider Parteien).

## Nicht modelliert

Nicht abgebildet sind die Gebühren und die Haftung des Sachverständigen (GebAG: OGH RS0124314, RS0124313), die Behauptungslast (RS0037552), die Wiedereröffnung der Verhandlung nach § 194 (RS0036909), das Sozialgerichtsverfahren (ASGG: RI0100202, RS0040554), die Würdigungsmaßstäbe des Gerichts (RI0100181) und die Frage des konkludenten Verzichts (RS0040764). Der Anlassfall des Rechtssatzes RS0119439 (Bewertungsverfahren nach dem LBG) und die Kostenentscheidung nach Klagsrückziehung (RG0000203 Nr 1) sind nicht modelliert.

## Mutationstest

Nachlauf 25. Dezember 2026 (Fristen im Frühjahr 2020, nur die geänderten Definitionen, `-j 1`): `mitteilungsfristEnde`: 3 Mutanten, 2 gültig, 2 getötet, 0 überlebt, 1 ungültig.

Der folgende Lauf ist älter als die Umstellung; seine Aussagen zu den seither geänderten Fristfunktionen sind überholt.

Prüfung mit `tools/mutiere.py` (17. Dezember 2026, `-j 2`): 99 Mutanten, 85 gültig, 77 getötet, 8 überlebt, 14 ungültig (Fehler in einer Definition; zählen nicht).
* **Sätze ohne brechenden Mutanten (7 von 23):** `methode_nie_besteht`, `kosten_359_unabhaengig_vom_ausgang`, `verstaendigungsmangel_nie_besteht`, `gemeinsam_oder_gesondert`, `amtswegig_363_beispiele`, `amtswegig_unabhaengig_vom_verzicht`, `pflicht_ohne_voraussetzung_unerheblich`. Jeder ist durch mindestens einen Handmutanten gebrochen (Handmutanten der Definitionen ohne gültigen Mutanten oder gezielte Mutanten, siehe unten).
* **Definitionen ohne Killer (2):** `mitwirkungsfristEnde`, `amtswegigeBegutachtungNachVerzicht`: alle gültigen Mutanten dieser Definitionen sind gleichwertig (siehe Überlebende).
* **Nach dem Review (17. Dezember 2026), geänderte Definitionen erneut geprüft** (`pflichtWennVoraussetzung`, `fristSetzungPflicht`, `eidVorBeginnErfuellt`, `gutachtenfristEndeOhneZeitraum`, `neuerlicheBegutachtungAnordenbar`; `-j 2`): 20 Mutanten, 17 gültig, 14 getötet, 3 überlebt (alle gleichwertig: Vertauschung der Argumente von `Wertung.und` und `Wertung.oder`, in `eidVorBeginnErfuellt` zweimal, in `neuerlicheBegutachtungAnordenbar` einmal), 3 ungültig. Dazu sechs gezielte Handmutanten, alle getötet: (1) `| .offen => .offen` → `| .offen => if erfuellt then .besteht else .offen` in `pflichtWennVoraussetzung` (der überlebende Review-Mutant in anderer Richtung: bricht `pflichtWennVoraussetzung_monoton`, `pflicht_bei_offener_voraussetzung_offen` und `pflicht_baustein_beispiele` im eigenen Modul); (2) die Prüfung der angeordneten schriftlichen Begutachtung in `fristSetzungPflicht` entfernt; (3) `tagesfristEndeOffen` durch `Ende.am (… + …)` ersetzt; (4) der Verzicht ohne Absehen des Gerichts in `eidVorBeginnErfuellt` genügt; (5) `.nein => .ausgeschlossen` zu `.nichtGeregelt`; (6) `Ausgang.ausWertung` zu `befugnis` in `neuerlicheBegutachtungAnordenbar`.
* **Definitionen ohne gültigen Mutanten (7):** `methodeVorschreibbar`, `beeidigungEntbehrlich`, `erinnerungAnEidGenuegt`, `auftragAnParteienAbgesondertAnfechtbar`, `verstaendigungsmangelBeachtlich`, `anordnungBerechtigt`, `ergaenzendeBeweisaufnahmeZulaessig`. Dafür Handmutanten (Konstruktoren `Ausgang`, Wertungen und Bool-Literale tauschen; `befugnis`, `nurWenn` und `Ausgang.ausWertung` gegeneinander tauschen): 7 gebildet, 7 gültig, 7 getötet, 0 überlebt; Definitionen ohne Literal und ohne Tausch (Delegation, Gleichsetzung) durch den gezielten Mutanten unten.
* **Überlebende:**
  * `mitteilungsfristEnde` (argumente): gleichwertig: Die Argumente `ereignis` und `tage` gehen nur als Summe ein (`ereignis + tage`), die Addition auf `Nat` ist kommutativ.
  * `eidVorBeginnErfuellt` (argumente): gleichwertig: `Wertung.und` und `Wertung.oder` sind kommutativ (Wahrheitstafel nach Kleene); der Tausch ändert keinen Wert.
  * `mitwirkungsfristEnde` (argumente): gleichwertig: Die Argumente `ereignis` und `tage` gehen nur als Summe ein (`ereignis + tage`), die Addition auf `Nat` ist kommutativ.
  * `gutachtenOhneFehlendes` (argumente): gleichwertig: Die Argumente `ereignis` und `tage` gehen nur als Summe ein (`ereignis + tage`), die Addition auf `Nat` ist kommutativ.
  * `befundGegeben` (argumente): gleichwertig: `Wertung.und` und `Wertung.oder` sind kommutativ (Wahrheitstafel nach Kleene); der Tausch ändert keinen Wert.
  * `neuerlicheBegutachtungAnordenbar` (argumente): gleichwertig: `Wertung.und` und `Wertung.oder` sind kommutativ (Wahrheitstafel nach Kleene); der Tausch ändert keinen Wert.
  * `amtswegigeBegutachtungNachVerzicht` (negation): gleichwertig: Für die Maßnahme `sachverstaendigenbeweis` ist der Parameter `beideParteienDagegen` von `Prozessleitung180.verfuegungZulaessig` ohne Wirkung (§ 183, gewollt); der Satz `amtswegig_unabhaengig_vom_verzicht` bindet das, ein Mutant mit einer anderen Maßnahme bricht ihn (gezielter Mutant unten).
  * `amtswegigeBegutachtungNachVerzicht` (wertung): gleichwertig: Für die Maßnahme `sachverstaendigenbeweis` ist der Parameter `beideParteienDagegen` von `Prozessleitung180.verfuegungZulaessig` ohne Wirkung (§ 183, gewollt); der Satz `amtswegig_unabhaengig_vom_verzicht` bindet das, ein Mutant mit einer anderen Maßnahme bricht ihn (gezielter Mutant unten).
* **Gezielte Handmutanten (je einer, alle getötet):**
  * `kostenTragenSaeumige`: `if !saeumig then` → `if !saeumig || _obsiegt then` bricht `kosten_359_beispiele`, `kosten_359_unabhaengig_vom_ausgang`.
  * `ansichtBesondersDarzulegen`: `(Wertung.nicht ansichtenStimmenUeberein)` → `ansichtenStimmenUeberein` bricht `gemeinsam_oder_gesondert`, `mehrere_361_beispiele`.
  * `amtswegigeBegutachtungNachVerzicht`: `.sachverstaendigenbeweis` → `.zeugenladung` bricht `amtswegig_363_beispiele`, `amtswegig_unabhaengig_vom_verzicht`.
  * `pflichtWennVoraussetzung`: `| .nein => .nichtGeregelt` → `| .nein => if erfuellt then .besteht else .nichtGeregelt` bricht `pflicht_ohne_voraussetzung_unerheblich`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 357, 358, 359, 360, 361, 362, 363 ZPO, OGH RS0040677, RS0113643, RS0040597, RS0040588, RS0040632 | `anordnung_357_beispiele`, `mitteilung_357_beispiele`, `eid_358_beispiele`, `nachbringung_359_beispiele`, `frist_360_beispiele`, `neuerliche_362_beispiele`

namespace AustrianLawLean.ZPO.Gutachtenserstattung357

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.ZeugnisVerweigerung320 (Organ)
open AustrianLawLean.ZPO.Parteienvortraege176 (nurWenn)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026 Ende)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde tagesfristEndeOffen)

/-! ## Baustein: eine Pflicht, die an eine Voraussetzung geknüpft ist -/

/-- Eine Pflicht („hat … wenn“), die an eine Voraussetzung geknüpft ist: Fehlt die Voraussetzung (`nein`), regelt die Vorschrift nichts (`nichtGeregelt`); ist sie
    erfüllt (`ja`), ist die Pflicht erfüllt (`besteht`) oder verfehlt (`ausgeschlossen`); ist sie offen, so ist das Ergebnis `offen`, gleich ob die Pflicht erfüllt ist:
    Je nachdem, wie die Voraussetzung entschieden wird, geht es als `nichtGeregelt` (Voraussetzung fehlt) oder als `besteht` bzw. `ausgeschlossen` (Voraussetzung
    erfüllt) aus, der Baustein ist monoton (`pflichtWennVoraussetzung_monoton`). -/
def pflichtWennVoraussetzung (voraussetzung : Wertung) (erfuellt : Bool) : Ausgang :=
  match voraussetzung with
  | .nein => .nichtGeregelt
  | .ja => if erfuellt then .besteht else .ausgeschlossen
  | .offen => .offen

/-- Der Baustein ist monoton (Schnittstelle `Grundlagen.WertungSchnittstelle`): Entscheidet man die offene Voraussetzung, verfeinert sich das Ergebnis. -/
theorem pflichtWennVoraussetzung_monoton (e : Bool) : Monoton (fun w => pflichtWennVoraussetzung w e) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases e <;> simp [pflichtWennVoraussetzung]

/-! ## Schriftliche Begutachtung (§ 357) -/

/-- Kann die schriftliche Begutachtung angeordnet werden? Ja (`besteht`) für das erkennende Gericht und für den mit der Leitung der Beweisaufnahme betrauten (beauftragten oder ersuchten) Richter; ein Richter, der die Beweisaufnahme nicht leitet, ist vom Satz nicht erfasst (`nichtGeregelt`). Es ist eine Befugnis: Ob das Gericht schriftlich oder mündlich begutachten lässt, steht in seinem pflichtgemäßen Ermessen (OGH RS0040677).
    * @key p357/abs1/satz1 -/
def schriftlicheBegutachtungAnordenbar (o : Organ) (leitetDieBeweisaufnahme : Bool) : Ausgang :=
  match o with
  | .erkennendesGericht => .besteht
  | .beauftragterRichter | .ersuchterRichter => if leitetDieBeweisaufnahme then .besteht else .nichtGeregelt

/-- Hat das Gericht dem Sachverständigen eine angemessene Frist gesetzt? Satz 2 beginnt mit „Dabei“ und knüpft damit an die angeordnete schriftliche Begutachtung (Satz 1) an: Ist sie nicht angeordnet (mündliche Begutachtung), regelt Satz 2 nichts (`nichtGeregelt`). Ist sie angeordnet, ist die Pflicht erfüllt (`besteht`), wenn eine Frist gesetzt ist und sie angemessen ist; ohne Frist verfehlt (`ausgeschlossen`). Die Angemessenheit folgt dem Rechtssatz zur Mindestfrist von vier Wochen nach dem Untersuchungstermin (`Sachverstaendige351.gutachtensfristAngemessen`, OGH RS0111566), den dieses Modul unverändert übernimmt.
    * @key p357/abs1/satz2 -/
def fristSetzungPflicht (schriftlicheBegutachtungAngeordnet fristGesetzt : Bool) (fristTageNachUntersuchung : Nat) (kuerzereAusBesonderenGruendenMoeglichOderGeboten : Wertung) : Ausgang :=
  if !schriftlicheBegutachtungAngeordnet then .nichtGeregelt
  else if fristGesetzt then
    AustrianLawLean.ZPO.Sachverstaendige351.gutachtensfristAngemessen fristTageNachUntersuchung kuerzereAusBesonderenGruendenMoeglichOderGeboten
  else .ausgeschlossen

/-- Das Ende der Frist von 14 Tagen ab Zustellung des Auftrags: gesetzliche Tagesfrist, die nach § 126 Abs 2 auf den nächsten Werktag rückt (`Bevollmaechtigte34.tagesfristEnde`).
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1 -/
def mitteilungsfristEnde (k : Fristkalender) (zustellungDesAuftrags : Tag) : Tag :=
  letzterTag (fun a => tagesfristEnde k a 14) zustellungDesAuftrags

/-- Hat der Sachverständige die Unmöglichkeit der Fristeinhaltung rechtzeitig mitgeteilt und angegeben, ob und innerhalb welcher Frist ihm die Erstattung möglich ist? Pflicht erfüllt (`besteht`), wenn die Mitteilung binnen 14 Tagen ab Zustellung (bis zum Ende nach § 126 Abs 2) einlangt und die Angabe enthält; sonst verfehlt (`ausgeschlossen`). Ist die Einhaltung der Frist möglich, regelt Satz 3 nichts (`nichtGeregelt`).
    * @key p357/abs1/satz3 -/
def unmoeglichkeitMitgeteilt (k : Fristkalender) (zustellungDesAuftrags mitteilungstag : Tag) (einhaltungUnmoeglich angabeUeberMoeglichkeitUndFrist : Bool) : Ausgang :=
  if !einhaltungUnmoeglich then .nichtGeregelt
  else if mitteilungstag ≤ mitteilungsfristEnde k zustellungDesAuftrags && angabeUeberMoeglichkeitUndFrist then .besteht
  else .ausgeschlossen

/-- Kann das Gericht dem Sachverständigen die Frist verlängern? Ja (`besteht`) für das Gericht; sonst regelt Satz 4 nichts (`nichtGeregelt`). Eine Voraussetzung nennt der Text nicht.
    * @key p357/abs1/satz4 -/
def fristverlaengerungMoeglich (dasGericht : Bool) : Ausgang :=
  if dasGericht then .besteht else .nichtGeregelt

/-- Die Zahl der Verfahren, in denen die Frist überschritten wurde, ab der die Pflichten des Abs 1a gelten: mehr als zehn. -/
def anzeigeSchwelle : Nat := 10

/-- Hat der Sachverständige die Fristüberschreitungen dem Gericht anzuzeigen? Pflicht (`besteht`) bei mehr als zehn Verfahren mit überschrittener (gesetzter oder verlängerter) Frist zur Zeit der Befassung oder Bestellung; bis zu zehn Verfahren regelt Abs 1a nichts (`nichtGeregelt`; kein Umkehrschluss).
    * @key p357/abs1a -/
def anzeigeUeberFristueberschreitungen (verfahrenMitFristueberschreitung : Nat) : Ausgang :=
  if anzeigeSchwelle < verfahrenMitFristueberschreitung then .besteht else .nichtGeregelt

/-- Ist die Glaubhaftmachung der hinreichenden Vorkehrung für die Fristeinhaltung geschuldet? „Gegebenenfalls zugleich“: Die Voraussetzung des „gegebenenfalls“ nennt der Text nicht, sie ist eine Wertung (`ja` besteht, `nein` nicht geregelt, `offen` offen); ohne Anzeigepflicht regelt Abs 1a nichts (`nichtGeregelt`).
    * @key p357/abs1a -/
def glaubhaftmachungDerVorkehrung (verfahrenMitFristueberschreitung : Nat) (gegebenenfalls : Wertung) : Ausgang :=
  if anzeigeSchwelle < verfahrenMitFristueberschreitung then Ausgang.ausWertung gegebenenfalls else .nichtGeregelt

/-- Wer die mündliche Aufklärung oder Erläuterung des schriftlichen Gutachtens verlangt. -/
inductive Verlangender where
  /-- Das Gericht. -/
  | gericht
  /-- Eine Partei (OGH RS0040376: auch die Parteien können das „Verlangen“ stellen). -/
  | partei
  /-- Ein anderer Verfahrensbeteiligter, den der Text nicht nennt. -/
  | andere
  deriving DecidableEq, Repr

/-- Hat der Sachverständige auf Verlangen über das schriftliche Gutachten mündliche Aufklärungen zu geben oder es bei der mündlichen Verhandlung zu erläutern? Pflicht (`besteht`), wenn das Gutachten schriftlich erstattet wurde und das Gericht oder eine Partei es verlangt (OGH RS0040376); bei einem anderen Verlangenden oder einem mündlich erstatteten Gutachten regelt Abs 2 nichts (`nichtGeregelt`). Das Recht der Parteien besteht unabhängig vom Ergebnis des Gutachtens (OLG Graz RG0000203), daher hat die Funktion keinen Parameter dafür.
    * @key p357/abs2 -/
def aufklaerungPflicht (schriftlichErstattet : Bool) (v : Verlangender) : Ausgang :=
  if !schriftlichErstattet then .nichtGeregelt
  else match v with
    | .gericht | .partei => .besteht
    | .andere => .nichtGeregelt

/-- Begründet das Unterbleiben der mündlichen Erörterung des schriftlichen Gutachtens einen Verfahrensmangel? Hat niemand die Erörterung verlangt, nein (`ausgeschlossen`; OGH RS0040677, mangels Verlangens besteht auch nach dem Wortlaut kein Anspruch). Wurde sie verlangt, sagt der Wortlaut („auf Verlangen“, RG0000203: Recht beider Parteien) ja, der Rechtssatz RS0040677 nein: `offen` (siehe Spannungen).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 357 Abs 2. -/
def verfahrensmangelBeiUnterbleibenDerErlaeuterung (erlaeuterungVerlangt : Bool) : Ausgang :=
  if erlaeuterungVerlangt then .offen else .ausgeschlossen

/-- Kann das Gericht dem Sachverständigen die Methode vorschreiben? Im Allgemeinen nicht (`ausgeschlossen`; OGH RS0119439: Die Methodenwahl gehört zum Kern der Sachverständigentätigkeit). Ein besonderer Grund, der die Vorgabe ausnahmsweise erlaubt, ist eine notwendige Bedingung (`nurWenn`): Fehlt er, ist es ausgeschlossen, liegt er vor, regelt der Rechtssatz nichts (`nichtGeregelt`), ist er offen, bleibt es `offen`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu §§ 357 und 359. -/
def methodeVorschreibbar (besondererGrundFuerVorgabe : Wertung) : Ausgang :=
  nurWenn besondererGrundFuerVorgabe

/-- Ist ein im Rechtsstreit erstattetes Sachverständigengutachten eine Urkunde im Sinn der ZPO? Nein (`ausgeschlossen`; OGH RS0040463); in einem anderen Rechtsstreit erstattet regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 357. -/
def gutachtenAlsUrkunde (imselbenRechtsstreitErstattet : Bool) : Ausgang :=
  if imselbenRechtsstreitErstattet then .ausgeschlossen else .nichtGeregelt

/-- Darf die Anberaumung der Verhandlung zur Gutachtenserörterung oder die Ladung des Sachverständigen vom Erlag eines ergänzenden Kostenvorschusses abhängig gemacht werden? Nein (`ausgeschlossen`; OLG Wien RW0000386), wenn der Vorschuss noch nicht erlegt ist; sonst regelt der Rechtssatz nichts (`nichtGeregelt`). Ein Kostenvorschuss für die künftigen Kosten der Erörterung ist zulässig, sein Nichterlag aber sanktionslos.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 357. -/
def erloerterungVomVorschussAbhaengig (ergaenzenderVorschussNichtErlegt : Bool) : Ausgang :=
  if ergaenzenderVorschussNichtErlegt then .ausgeschlossen else .nichtGeregelt

/-! ## Eid des Sachverständigen (§ 358) -/

/-- Kann von der Beeidigung abgesehen werden? Ja (`besteht`), wenn beide Parteien verzichten; verzichtet eine Partei nicht, ist das Absehen ausgeschlossen (`ausgeschlossen`); „kann … wenn“ ist hier eine Befugnis, deren Voraussetzung der Verzicht beider Parteien ist (Annahmen).
    * @key p358/abs1/satz2 -/
def beeidigungEntbehrlich (verzichtBeiderParteien : Wertung) : Ausgang :=
  befugnis verzichtBeiderParteien

/-- Genügt die Erinnerung und Berufung auf den geleisteten Eid? Ja (`besteht`), wenn der Sachverständige für die Erstattung von Gutachten der erforderten Art im Allgemeinen beeidet ist; sonst regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p358/abs2 -/
def erinnerungAnEidGenuegt (imAllgemeinenFuerDieArtBeeidet : Wertung) : Ausgang :=
  Ausgang.ausWertung imAllgemeinenFuerDieArtBeeidet

/-- Ist die Pflicht, vor dem Beginn der Beweisaufnahme den Eid zu leisten, erfüllt? Ja (`besteht`), wenn der Eid vor dem Beginn geleistet ist. Sonst ist die Pflicht entfallen (`nichtGeregelt`), wenn das Gericht von der Beeidigung abgesehen hat und das Absehen zulässig war (Satz 2: Verzicht beider Parteien) oder wenn der Sachverständige im Allgemeinen beeidet ist und auf den geleisteten Eid erinnert und berufen wurde (Abs 2); die Tatsachen des Absehens und der Erinnerung sind Eingaben. Sonst ist die Pflicht verfehlt (`ausgeschlossen`); sind die Voraussetzungen des Entfalls offen und keine feststeht, `offen`.
    * @key p358/abs1/satz1 -/
def eidVorBeginnErfuellt (eidVorBeginnDerBeweisaufnahme : Bool) (verzichtBeiderParteien imAllgemeinenFuerDieArtBeeidet : Wertung) (gerichtHatVonDerBeeidigungAbgesehen erinnerungUndBerufungAufDenEid : Bool) : Ausgang :=
  if eidVorBeginnDerBeweisaufnahme then .besteht
  else match Wertung.oder (Wertung.und (Wertung.ofBool gerichtHatVonDerBeeidigungAbgesehen) verzichtBeiderParteien)
      (Wertung.und (Wertung.ofBool erinnerungUndBerufungAufDenEid) imAllgemeinenFuerDieArtBeeidet) with
    | .ja => .nichtGeregelt
    | .nein => .ausgeschlossen
    | .offen => .offen

/-! ## Gegenstände und Mitwirkung (§ 359) -/

/-- Hat das Gericht dem Sachverständigen die bei Gericht befindlichen Gegenstände, Aktenstücke und Hilfsmittel mitgeteilt, die für die Beantwortung der Fragen erforderlich sind? Pflicht erfüllt (`besteht`) oder verfehlt (`ausgeschlossen`), sobald sie erforderlich sind; sind sie nicht erforderlich oder nicht bei Gericht, regelt Abs 1 nichts (`nichtGeregelt`).
    * @key p359/abs1 -/
def gegenstaendeMitgeteilt (beiGerichtBefindlich : Bool) (erforderlich : Wertung) (mitgeteilt : Bool) : Ausgang :=
  if !beiGerichtBefindlich then .nichtGeregelt else pflichtWennVoraussetzung erforderlich mitgeteilt

/-- Hat der Sachverständige dem Gericht die fehlende Mitwirkung mit genauer Auflistung der erforderlichen Mitwirkungshandlungen und der entgegenstehenden Hindernisse mitgeteilt? Die Pflicht entsteht, wenn er die Mitwirkung der Parteien oder Dritter benötigt und sie auf seine Aufforderung nicht unverzüglich geleistet wird (Wertung, denn „unverzüglich“ nennt keine Frist); sonst regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p359/abs2/satz1 -/
def fehlendeMitwirkungAngezeigt (benoetigtMitwirkung : Bool) (nichtUnverzueglichGeleistet : Wertung) (mitgeteiltMitAuflistung : Bool) : Ausgang :=
  if !benoetigtMitwirkung then .nichtGeregelt else pflichtWennVoraussetzung nichtUnverzueglichGeleistet mitgeteiltMitAuflistung

/-- Ist ein Rechtsmittel gegen den Beschluss zulässig, mit dem den Parteien das Erforderliche aufgetragen wird? Nein (`ausgeschlossen`: „abgesondert nicht anfechtbar“, auch OGH RS0040425); die Anfechtung mit dem Rechtsmittel gegen die Endentscheidung regelt der Text nicht (`nichtGeregelt`, `Sachverstaendige351`-Konvention).
    * @key p359/abs2/satz2 -/
def auftragAnParteienAbgesondertAnfechtbar : Ausgang := .ausgeschlossen

/-- Das Ende der Frist, die das Gericht den Parteien für das Erforderliche setzt: eine gerichtliche Tagesfrist ab Zustellung, die nach § 126 Abs 2 auf den nächsten Werktag rückt (wie `Prozessfaehigkeitsmangel.gerichtlicheFristEnde`; Annahmen). War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1 -/
def mitwirkungsfristEnde (k : Fristkalender) (zustellungDesAuftrags : Tag) (tage : Nat) : Tag :=
  letzterTag (fun a => tagesfristEnde k a tage) zustellungDesAuftrags

/-- Das Ende der dem Sachverständigen gesetzten Frist, wenn der Zeitraum der Mitwirkung nicht einzurechnen ist: Die Frist endet um die Länge des Zeitraums später. Das neue Ende rechnet über den Baustein der Tagesfristen (`Bevollmaechtigte34.tagesfristEndeOffen`); ob die Verlängerung wie eine gerichtliche Frist nach § 126 Abs 2 auf den nächsten Werktag rückt, sagt der Text nicht, daher ist das Ende ein bestimmter Tag, wenn beide Lesarten übereinstimmen, sonst `offen` zwischen dem rechnerischen und dem verschobenen Ende (Annahmen).
    * @key p359/abs2/satz3 -/
def gutachtenfristEndeOhneZeitraum (k : Fristkalender) (urspruenglichesEnde : Tag) (zeitraumDerMitwirkungTage : Nat) : Ende :=
  tagesfristEndeOffen k urspruenglichesEnde zeitraumDerMitwirkungTage

/-- Hat der Sachverständige sein Gutachten ohne Berücksichtigung des Fehlenden zu erstatten? Ja (`besteht`), wenn die Parteien der Aufforderung nicht fristgerecht nachkommen: Die Leistung langt nicht oder nach dem Ende der Frist (§ 126 Abs 2) ein. Wurde sie rechtzeitig geleistet, regelt Satz 4 nichts (`nichtGeregelt`).
    * @key p359/abs2/satz4 -/
def gutachtenOhneFehlendes (k : Fristkalender) (zustellungDesAuftrags : Tag) (fristTage : Nat) (leistungAm : Option Tag) : Ausgang :=
  match leistungAm with
  | none => .besteht
  | some t => if t ≤ mitwirkungsfristEnde k zustellungDesAuftrags fristTage then .nichtGeregelt else .besteht

/-- Wie der Sachverständige mit den nachgebrachten Informationen umgeht. -/
inductive Nachbringungsfolge where
  /-- Die Informationen sind sogleich zu berücksichtigen (nachgebracht vor Ausarbeitung des Gutachtens). -/
  | sogleichBeruecksichtigen
  /-- Es ist ein Ergänzungsgutachten zu erstatten (nachgebracht danach). -/
  | ergaenzungsgutachten
  deriving DecidableEq, Repr

/-- Ist diese Folge geboten, wenn die fehlenden Informationen nachgebracht werden? Vor der Ausarbeitung des Gutachtens ist die sogleiche Berücksichtigung geboten (`besteht`), das Ergänzungsgutachten dann nicht (`ausgeschlossen`); danach umgekehrt. Werden sie nicht nachgebracht, regelt Satz 5 nichts (`nichtGeregelt`).
    * @key p359/abs2/satz5 -/
def nachbringungGeboten (f : Nachbringungsfolge) (nachgebracht nachgebrachtVorAusarbeitung : Bool) : Ausgang :=
  if !nachgebracht then .nichtGeregelt
  else match f with
    | .sogleichBeruecksichtigen => if nachgebrachtVorAusarbeitung then .besteht else .ausgeschlossen
    | .ergaenzungsgutachten => if nachgebrachtVorAusarbeitung then .ausgeschlossen else .besteht

/-- Welches Gutachten die Kostenfolge des Satzes 6 trifft. -/
inductive Gutachtenart where
  /-- Das Gutachten ohne Berücksichtigung des Fehlenden (Satz 4). -/
  | ohneFehlendes
  /-- Das Ergänzungsgutachten (Satz 5). -/
  | ergaenzungsgutachten
  deriving DecidableEq, Repr

/-- Tragen die säumigen Parteien zur ungeteilten Hand die Kosten dieses Gutachtens? Für das Ergänzungsgutachten ja (`besteht`), unabhängig vom Verfahrensausgang. „Dieses Gutachtens“ nennt das Gutachten, von dem Satz 5 zuletzt spricht; ob auch das Gutachten ohne das Fehlende gemeint ist, sagt der Text nicht: `offen`. Für Parteien, die nicht säumig sind, regelt Satz 6 nichts (`nichtGeregelt`).
    * @key p359/abs2/satz6 -/
def kostenTragenSaeumige (a : Gutachtenart) (saeumig : Bool) (_obsiegt : Bool) : Ausgang :=
  if !saeumig then .nichtGeregelt
  else match a with
    | .ergaenzungsgutachten => .besteht
    | .ohneFehlendes => .offen

/-! ## Frist und Tagsatzung, Verständigung der Parteien (§ 360) -/

/-- Hat der die Beweisaufnahme leitende Richter eine Frist oder eine besondere Tagsatzung für die Abgabe des Gutachtens bestimmt? Pflicht (`besteht` oder verletzt `ausgeschlossen`), wenn eine gründliche und erschöpfende Begutachtung nicht sogleich erfolgen kann (Wertung); kann sie sogleich erfolgen, regelt Abs 1 nichts (`nichtGeregelt`).
    * @key p360/abs1 -/
def fristOderTagsatzungBestimmt (kannSogleichErfolgen : Wertung) (bestimmt : Bool) : Ausgang :=
  pflichtWennVoraussetzung (Wertung.nicht kannSogleichErfolgen) bestimmt

/-- Sind die Parteien vom Einlangen des schriftlichen Gutachtens verständigt (§ 286)? Pflicht erfüllt (`besteht`) oder verfehlt (`ausgeschlossen`), sobald ein schriftliches Gutachten eingelangt ist; sonst regelt Abs 2 nichts (`nichtGeregelt`). Die Sätze 1 und 2 sind im RIS-Text an der Abkürzung „§.“ geteilt; beide Stellen gehören zu dieser Definition.
    * @key p360/abs2/satz1
    * @key p360/abs2/satz2 -/
def parteienVomEinlangenVerstaendigt (schriftlichesGutachtenEingelangt verstaendigt : Bool) : Ausgang :=
  pflichtWennVoraussetzung (Wertung.ofBool schriftlichesGutachtenEingelangt) verstaendigt

/-- Ist das Unterbleiben der Verständigung (oder der Wiedereröffnung) ein beachtlicher Mangel? Nur wenn den Bedenken der Parteien gegen das Gutachten entscheidende Bedeutung zukommt (OGH RS0036909): eine notwendige Bedingung (`nurWenn`), daher nie schon `besteht`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 360 Abs 2. -/
def verstaendigungsmangelBeachtlich (bedenkenVonEntscheidenderBedeutung : Wertung) : Ausgang :=
  nurWenn bedenkenVonEntscheidenderBedeutung

/-! ## Mehrere Sachverständige (§ 361) -/

/-- Können mehrere Sachverständige das Gutachten gemeinsam erstatten? Ja (`besteht`), wenn mehrere bestellt sind und ihre Ansichten übereinstimmen; stimmen sie nicht überein, ist es ausgeschlossen (`ausgeschlossen`); ist es offen, ob sie übereinstimmen, bleibt es `offen`. Ist nur einer bestellt, regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p361/t1/satz1 -/
def gemeinsamesGutachtenMoeglich (mehrereBestellt : Bool) (ansichtenStimmenUeberein : Wertung) : Ausgang :=
  if mehrereBestellt then befugnis ansichtenStimmenUeberein else .nichtGeregelt

/-- Hat jeder Sachverständige seine Ansicht und die dafür sprechenden Gründe besonders darzulegen? Ja (`besteht`), wenn mehrere bestellt sind und ihre Ansichten verschieden sind; stimmen sie überein, regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p361/t1/satz2 -/
def ansichtBesondersDarzulegen (mehrereBestellt : Bool) (ansichtenStimmenUeberein : Wertung) : Ausgang :=
  if mehrereBestellt then Ausgang.ausWertung (Wertung.nicht ansichtenStimmenUeberein) else .nichtGeregelt

/-! ## Begründung, Befund und neuerliche Begutachtung (§ 362) -/

/-- Ist das Gutachten begründet? Pflicht erfüllt (`besteht`), wenn es begründet ist, sonst verfehlt (`ausgeschlossen`); „stets“: kein Fall ist ausgenommen.
    * @key p362/abs1/satz1 -/
def gutachtenBegruendet (begruendet : Bool) : Ausgang :=
  if begruendet then .besteht else .ausgeschlossen

/-- Hat der Sachverständige vor Darlegung seiner Ansicht eine Beschreibung der besichtigten Gegenstände (Befund) gegeben? Pflicht (`besteht` oder `ausgeschlossen`), wenn der Abgabe eine Besichtigung vorausging und die Kenntnis der Beschaffenheit für das Verständnis und die Würdigung des Gutachtens von Belang ist (Wertung); sonst regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p362/abs1/satz2 -/
def befundGegeben (besichtigungVorausgegangen : Bool) (kenntnisVonBelang : Wertung) (befundBeschrieben : Bool) : Ausgang :=
  pflichtWennVoraussetzung (Wertung.und (Wertung.ofBool besichtigungVorausgegangen) kenntnisVonBelang) befundBeschrieben

/-- Kann das Gericht eine neuerliche Begutachtung durch dieselben oder andere Sachverständige oder mit Zuziehung anderer anordnen? Ja (`besteht`) nach erfolgreicher Ablehnung eines Sachverständigen nach Abgabe des Gutachtens (Satz 2); sonst, wenn das Gutachten ungenügend erscheint (Wertung) oder verschiedene Ansichten ausgesprochen wurden (Satz 1: Voraussetzung `ungenuegend` oder `verschiedeneAnsichten`): `ja` besteht, `offen` bleibt offen. Sind beide Voraussetzungen nicht erfüllt, sagt § 362 Abs 2 nichts (`nichtGeregelt`, kein Umkehrschluss auf `ausgeschlossen`): Bei Bedenken gegen den Beweiswert sind ergänzende Beweisaufnahmen auch ohne Widersprüche zulässig (OGH RS0040632, `ergaenzendeBeweisaufnahmeZulaessig`).
    * @key p362/abs2/satz1
    * @key p362/abs2/satz2 -/
def neuerlicheBegutachtungAnordenbar (ungenuegend : Wertung) (verschiedeneAnsichten nachErfolgreicherAblehnung : Bool) : Ausgang :=
  if nachErfolgreicherAblehnung then .besteht
  else Ausgang.ausWertung (Wertung.oder ungenuegend (Wertung.ofBool verschiedeneAnsichten))

/-- Wer zur Anordnung der neuerlichen Begutachtung berechtigt ist: das Gericht und auch der beauftragte oder ersuchte Richter.
    * @key p362/abs2/satz3 -/
def anordnungBerechtigt (o : Organ) : Ausgang :=
  match o with
  | .erkennendesGericht | .beauftragterRichter | .ersuchterRichter => .besteht

/-- Muss das Gericht ein als ungenügend erachtetes Gutachten ergänzen lassen? Nein (`ausgeschlossen`; OGH RS0040588): Es kann ein neues Gutachten durch einen anderen Sachverständigen einholen und sich ohne weitere Erhebung diesem anschließen; erachtet es das Gutachten nicht als ungenügend, regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 362 Abs 2. -/
def ergaenzungPflicht (gerichtHaeltGutachtenFuerUngenuegend : Bool) : Ausgang :=
  if gerichtHaeltGutachtenFuerUngenuegend then .ausgeschlossen else .nichtGeregelt

/-- Sind ergänzende Beweisaufnahmen zulässig? Ja (`besteht`), wenn Bedenken gegen den Beweiswert des Gutachtens bestehen, auch wenn es frei von Widersprüchen ist (OGH RS0040632); bestehen sie nicht, regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 362 Abs 2. -/
def ergaenzendeBeweisaufnahmeZulaessig (bedenkenGegenBeweiswert : Wertung) : Ausgang :=
  Ausgang.ausWertung bedenkenGegenBeweiswert

/-- Kann ein Sachverständigengutachten durch Zeugen entkräftet werden? Nein (`ausgeschlossen`; OGH RS0040598), wenn es durch Zeugen entkräftet werden soll; sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 362. -/
def entkraeftungDurchZeugen (durchZeugenVersucht : Bool) : Ausgang :=
  if durchZeugenVersucht then .ausgeschlossen else .nichtGeregelt

/-- Muss das Gericht Widersprüche zwischen einem Privatgutachten und dem Gutachten des gerichtlich bestellten Sachverständigen aufklären? Nein (`ausgeschlossen`; OGH RS0040592), auch wenn der Privatgutachter generell gerichtlich beeidet ist; es kann sich dem als verlässlich erscheinenden Gutachten ohne weitere Erhebungen anschließen. Ohne Privatgutachten regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 362. -/
def widerspruchZumPrivatgutachtenAufzuklaeren (privatgutachtenVorgelegt : Bool) : Ausgang :=
  if privatgutachtenVorgelegt then .ausgeschlossen else .nichtGeregelt

/-- Kann der Oberste Gerichtshof die Notwendigkeit der Ergänzung oder des Vorgehens nach § 362 Abs 2 prüfen? Ist sie nicht gerügt, regelt der Rechtssatz nichts (`nichtGeregelt`). Ist sie gerügt und hat das Berufungsgericht die Mängelrüge nicht übergangen, ist die Notwendigkeit Beweiswürdigung und nicht überprüfbar (`ausgeschlossen`; OGH RS0113643). Hat das Berufungsgericht trotz Mängelrüge die Bestimmung seinerseits verletzt, ist es ein Mangel des Berufungsverfahrens (RS0040597), Beweiswürdigung (RS0113643) trifft auch zu: `offen` (siehe Spannungen).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 362 Abs 2. -/
def revisionsrechtlichPruefbar (verletzungDesAbs2Geruegt berufungsgerichtHatMaengelruegeUebergangen : Bool) : Ausgang :=
  if !verletzungDesAbs2Geruegt then .nichtGeregelt
  else if berufungsgerichtHatMaengelruegeUebergangen then .offen
  else .ausgeschlossen

/-! ## Verzicht auf den Sachverständigenbeweis (§ 363) -/

/-- Kann die Partei auf den Beweis durch Sachverständige verzichten? Ja (`besteht`), wenn sie ihn angeboten hat; sonst regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p363/abs1/satz1 -/
def verzichtAufSachverstaendigenbeweis (vonDerPartieAngeboten : Bool) : Ausgang :=
  if vonDerPartieAngeboten then .besteht else .nichtGeregelt

/-- Kann der Gegner verlangen, dass die angeordnete Beweisaufnahme ungeachtet des Verzichts vorgenommen wird? Ja (`besteht`), wenn die Beweisaufnahme bereits begonnen hat oder wenigstens die Sachverständigen zum Zweck der Beweisaufnahme schon bei Gericht erschienen sind; sonst ausgeschlossen (`ausgeschlossen`). Für die verzichtende Partei selbst regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p363/abs1/satz2 -/
def verlangenDesGegners (istGegner beweisaufnahmeBegonnen sachverstaendigeErschienen : Bool) : Ausgang :=
  if !istGegner then .nichtGeregelt
  else if beweisaufnahmeBegonnen || sachverstaendigeErschienen then .besteht else .ausgeschlossen

/-- Kann der Vorsitzende nach dem Verzicht der Parteien von Amts wegen eine Begutachtung anordnen? Die Befugnis nach § 183 (Z 4, `Prozessleitung180.verfuegungZulaessig`) wird durch einen Verzicht der Parteien nicht berührt: Der Verzicht beider Parteien hat darauf keinen Einfluss (Satz `amtswegig_unabhaengig_vom_verzicht`).
    * @key p363/abs2/satz1
    * @key p363/abs2/satz2 -/
def amtswegigeBegutachtungNachVerzicht (beideParteienHabenVerzichtet : Bool) (zurErfuellungDerPflichtenNach182 : Wertung) : Ausgang :=
  AustrianLawLean.ZPO.Prozessleitung180.verfuegungZulaessig .sachverstaendigenbeweis zurErfuellungDerPflichtenNach182 beideParteienHabenVerzichtet false

/-! ## Beispiele und Sätze -/

/-- § 357 Abs 1: Anordnung durch das Gericht und den leitenden Richter, die Fristsetzung, die Verlängerung. -/
theorem anordnung_357_beispiele :
    schriftlicheBegutachtungAnordenbar .erkennendesGericht false = .besteht ∧
    schriftlicheBegutachtungAnordenbar .beauftragterRichter true = .besteht ∧
    schriftlicheBegutachtungAnordenbar .ersuchterRichter true = .besteht ∧
    schriftlicheBegutachtungAnordenbar .beauftragterRichter false = .nichtGeregelt ∧
    fristSetzungPflicht true true 28 .nein = .besteht ∧
    fristSetzungPflicht true true 27 .nein = .ausgeschlossen ∧
    fristSetzungPflicht true true 27 .ja = .offen ∧
    fristSetzungPflicht true false 60 .ja = .ausgeschlossen ∧
    fristSetzungPflicht false false 60 .ja = .nichtGeregelt ∧
    fristSetzungPflicht false true 10 .nein = .nichtGeregelt ∧
    fristverlaengerungMoeglich true = .besteht ∧ fristverlaengerungMoeglich false = .nichtGeregelt := by decide

/-- § 357 Abs 1 Satz 3: Der Auftrag wird am Freitag, 11. 12. 2026 zugestellt; die 14 Tage enden am Freitag, 25. 12. (Weihnachten) und rücken auf Montag, 28. 12.; am 28. 12. ist die Mitteilung rechtzeitig, am 29. 12. nicht; ohne die Angabe ist sie nicht erfüllt; ist die Einhaltung möglich, gilt Satz 3 nicht; ohne Feiertag (Zustellung 1. 12.) enden die 14 Tage am 15. 12. -/
theorem mitteilung_357_beispiele :
    mitteilungsfristEnde kalender2026 (tagNr 2026 12 11) = tagNr 2026 12 28 ∧
    mitteilungsfristEnde kalender2026 (tagNr 2026 12 1) = tagNr 2026 12 15 ∧
    unmoeglichkeitMitgeteilt kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 28) true true = .besteht ∧
    unmoeglichkeitMitgeteilt kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 29) true true = .ausgeschlossen ∧
    unmoeglichkeitMitgeteilt kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 16) true true = .ausgeschlossen ∧
    unmoeglichkeitMitgeteilt kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 28) true false = .ausgeschlossen ∧
    unmoeglichkeitMitgeteilt kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 29) false true = .nichtGeregelt := by decide

/-- § 357 Abs 1a: Bei zehn Verfahren gilt die Pflicht noch nicht, bei elf gilt sie; die Glaubhaftmachung folgt der Wertung „gegebenenfalls“ erst ab elf. -/
theorem anzeige_357_beispiele :
    anzeigeUeberFristueberschreitungen 10 = .nichtGeregelt ∧
    anzeigeUeberFristueberschreitungen 11 = .besteht ∧
    glaubhaftmachungDerVorkehrung 10 .ja = .nichtGeregelt ∧
    glaubhaftmachungDerVorkehrung 11 .ja = .besteht ∧
    glaubhaftmachungDerVorkehrung 11 .nein = .nichtGeregelt ∧
    glaubhaftmachungDerVorkehrung 11 .offen = .offen := by decide

/-- § 357 Abs 2 und die Rechtsprechung dazu: Auf Verlangen des Gerichts oder einer Partei besteht die Pflicht, nicht aber bei mündlicher Erstattung oder auf Verlangen anderer; das Unterbleiben der Erörterung ist ohne Verlangen kein Mangel, mit Verlangen `offen`. -/
theorem aufklaerung_357_beispiele :
    aufklaerungPflicht true .gericht = .besteht ∧
    aufklaerungPflicht true .partei = .besteht ∧
    aufklaerungPflicht true .andere = .nichtGeregelt ∧
    aufklaerungPflicht false .partei = .nichtGeregelt ∧
    verfahrensmangelBeiUnterbleibenDerErlaeuterung false = .ausgeschlossen ∧
    verfahrensmangelBeiUnterbleibenDerErlaeuterung true = .offen := by decide

/-- Rechtsprechung zu § 357: Die Methode darf das Gericht im Allgemeinen nicht vorschreiben; ein Gutachten ist keine Urkunde; die Erörterung hängt nicht vom ergänzenden Vorschuss ab. -/
theorem rechtsprechung_357_beispiele :
    methodeVorschreibbar .nein = .ausgeschlossen ∧
    methodeVorschreibbar .ja = .nichtGeregelt ∧
    methodeVorschreibbar .offen = .offen ∧
    gutachtenAlsUrkunde true = .ausgeschlossen ∧
    gutachtenAlsUrkunde false = .nichtGeregelt ∧
    erloerterungVomVorschussAbhaengig true = .ausgeschlossen ∧
    erloerterungVomVorschussAbhaengig false = .nichtGeregelt := by decide

/-- **Satz:** Die Methode vorzuschreiben ist nie schon `besteht`: ein besonderer Grund ist nur notwendige Bedingung. -/
theorem methode_nie_besteht (w : Wertung) : methodeVorschreibbar w ≠ .besteht := by
  cases w <;> decide

/-- § 358: Eid vor dem Beginn; Verzicht beider Parteien oder die Erinnerung an den allgemeinen Eid ersetzen ihn. -/
theorem eid_358_beispiele :
    beeidigungEntbehrlich .ja = .besteht ∧
    beeidigungEntbehrlich .nein = .ausgeschlossen ∧
    beeidigungEntbehrlich .offen = .offen ∧
    erinnerungAnEidGenuegt .ja = .besteht ∧
    erinnerungAnEidGenuegt .nein = .nichtGeregelt ∧
    eidVorBeginnErfuellt true .nein .nein false false = .besteht ∧
    eidVorBeginnErfuellt false .ja .nein true false = .nichtGeregelt ∧
    eidVorBeginnErfuellt false .ja .nein false false = .ausgeschlossen ∧
    eidVorBeginnErfuellt false .nein .ja false true = .nichtGeregelt ∧
    eidVorBeginnErfuellt false .nein .ja false false = .ausgeschlossen ∧
    eidVorBeginnErfuellt false .nein .nein true true = .ausgeschlossen ∧
    eidVorBeginnErfuellt false .offen .nein true false = .offen ∧
    eidVorBeginnErfuellt false .offen .ja false true = .nichtGeregelt := by decide

/-- § 359 Abs 1 und Abs 2 Satz 1: Gegenstände mitteilen, fehlende Mitwirkung anzeigen. -/
theorem mitwirkung_359_beispiele :
    gegenstaendeMitgeteilt true .ja true = .besteht ∧
    gegenstaendeMitgeteilt true .ja false = .ausgeschlossen ∧
    gegenstaendeMitgeteilt true .nein false = .nichtGeregelt ∧
    gegenstaendeMitgeteilt true .offen false = .offen ∧
    gegenstaendeMitgeteilt true .offen true = .offen ∧
    gegenstaendeMitgeteilt false .ja false = .nichtGeregelt ∧
    fehlendeMitwirkungAngezeigt true .ja true = .besteht ∧
    fehlendeMitwirkungAngezeigt true .ja false = .ausgeschlossen ∧
    fehlendeMitwirkungAngezeigt true .nein false = .nichtGeregelt ∧
    fehlendeMitwirkungAngezeigt false .ja false = .nichtGeregelt ∧
    auftragAnParteienAbgesondertAnfechtbar = .ausgeschlossen := by decide

/-- § 359 Abs 2 Satz 3 bis 5: Der Auftrag wird am Freitag, 11. 12. 2026 zugestellt, die Frist von 14 Tagen für die Parteien endet am Montag, 28. 12.; die Leistung am 28. 12. ist rechtzeitig (Satz 4 gilt nicht), am 29. 12. oder nie ist sie verspätet; die Frist des Sachverständigen endet um den Zeitraum später (am Montag, 14. 12. bei 4 Tagen ab Donnerstag, 10. 12.; fällt das rechnerische Ende auf den Feiertag Freitag, 25. 12., ist das Ende offen zwischen 25. und 28. 12.); nach der Ausarbeitung ist ein Ergänzungsgutachten geboten, vorher die sogleiche Berücksichtigung. -/
theorem nachbringung_359_beispiele :
    mitwirkungsfristEnde kalender2026 (tagNr 2026 12 11) 14 = tagNr 2026 12 28 ∧
    gutachtenOhneFehlendes kalender2026 (tagNr 2026 12 11) 14 (some (tagNr 2026 12 28)) = .nichtGeregelt ∧
    gutachtenOhneFehlendes kalender2026 (tagNr 2026 12 11) 14 (some (tagNr 2026 12 29)) = .besteht ∧
    gutachtenOhneFehlendes kalender2026 (tagNr 2026 12 11) 14 none = .besteht ∧
    gutachtenfristEndeOhneZeitraum kalender2026 (tagNr 2026 12 10) 4 = .am (tagNr 2026 12 14) ∧
    gutachtenfristEndeOhneZeitraum kalender2026 (tagNr 2026 12 18) 7 = .offen (tagNr 2026 12 25) (tagNr 2026 12 28) ∧
    nachbringungGeboten .sogleichBeruecksichtigen true true = .besteht ∧
    nachbringungGeboten .sogleichBeruecksichtigen true false = .ausgeschlossen ∧
    nachbringungGeboten .ergaenzungsgutachten true false = .besteht ∧
    nachbringungGeboten .ergaenzungsgutachten true true = .ausgeschlossen ∧
    nachbringungGeboten .ergaenzungsgutachten false false = .nichtGeregelt := by decide

/-- **Satz:** Die Verlängerung der Frist des Sachverständigen endet frühestens am rechnerischen Tag (Ende des ursprünglichen Endes plus Zeitraum), nie früher (§ 359 Abs 2 Satz 3: der Zeitraum ist nicht einzurechnen). -/
theorem gutachtenfrist_nicht_kuerzer (k : Fristkalender) (e : Tag) (n : Nat) :
    (gutachtenfristEndeOhneZeitraum k e n).frueh = e + n := by
  unfold gutachtenfristEndeOhneZeitraum tagesfristEndeOffen
  simp only [Ende.aus]
  split <;> rfl

/-- § 359 Abs 2 Satz 6: Kostentragung der säumigen Parteien. -/
theorem kosten_359_beispiele :
    kostenTragenSaeumige .ergaenzungsgutachten true true = .besteht ∧
    kostenTragenSaeumige .ohneFehlendes true true = .offen ∧
    kostenTragenSaeumige .ergaenzungsgutachten false true = .nichtGeregelt := by decide

/-- **Satz:** Die Kostentragung der säumigen Parteien hängt nicht vom Verfahrensausgang ab (§ 359 Abs 2 Satz 6: „unabhängig vom Verfahrensausgang“). -/
theorem kosten_359_unabhaengig_vom_ausgang (a : Gutachtenart) (s : Bool) :
    kostenTragenSaeumige a s true = kostenTragenSaeumige a s false := rfl

/-- § 360: Frist oder Tagsatzung, Verständigung der Parteien, beachtlicher Mangel. -/
theorem frist_360_beispiele :
    fristOderTagsatzungBestimmt .nein true = .besteht ∧
    fristOderTagsatzungBestimmt .nein false = .ausgeschlossen ∧
    fristOderTagsatzungBestimmt .ja false = .nichtGeregelt ∧
    fristOderTagsatzungBestimmt .offen false = .offen ∧
    parteienVomEinlangenVerstaendigt true true = .besteht ∧
    parteienVomEinlangenVerstaendigt true false = .ausgeschlossen ∧
    parteienVomEinlangenVerstaendigt false false = .nichtGeregelt ∧
    verstaendigungsmangelBeachtlich .nein = .ausgeschlossen ∧
    verstaendigungsmangelBeachtlich .ja = .nichtGeregelt := by decide

/-- **Satz:** Der Mangel der unterbliebenen Verständigung ist nie schon `besteht`: die entscheidende Bedeutung der Bedenken ist nur notwendige Bedingung. -/
theorem verstaendigungsmangel_nie_besteht (w : Wertung) : verstaendigungsmangelBeachtlich w ≠ .besteht := by
  cases w <;> decide

/-- § 361: Das gemeinsame Gutachten und die gesonderte Darlegung sind einander ausschließende Folgen der Übereinstimmung. -/
theorem mehrere_361_beispiele :
    gemeinsamesGutachtenMoeglich true .ja = .besteht ∧
    gemeinsamesGutachtenMoeglich true .nein = .ausgeschlossen ∧
    gemeinsamesGutachtenMoeglich true .offen = .offen ∧
    gemeinsamesGutachtenMoeglich false .ja = .nichtGeregelt ∧
    ansichtBesondersDarzulegen true .nein = .besteht ∧
    ansichtBesondersDarzulegen true .ja = .nichtGeregelt ∧
    ansichtBesondersDarzulegen true .offen = .offen ∧
    ansichtBesondersDarzulegen false .nein = .nichtGeregelt := by decide

/-- **Satz:** Bei mehreren Sachverständigen besteht höchstens eine der beiden Folgen: Wer gemeinsam erstatten kann, muss nicht gesondert darlegen, und umgekehrt. -/
theorem gemeinsam_oder_gesondert (w : Wertung) :
    gemeinsamesGutachtenMoeglich true w = .besteht → ansichtBesondersDarzulegen true w = .nichtGeregelt := by
  cases w <;> decide

/-- § 362 Abs 1: Begründung und Befund. -/
theorem begruendung_362_beispiele :
    gutachtenBegruendet true = .besteht ∧
    gutachtenBegruendet false = .ausgeschlossen ∧
    befundGegeben true .ja true = .besteht ∧
    befundGegeben true .ja false = .ausgeschlossen ∧
    befundGegeben true .nein false = .nichtGeregelt ∧
    befundGegeben false .ja false = .nichtGeregelt ∧
    befundGegeben true .offen false = .offen := by decide

/-- § 362 Abs 2: Die neuerliche Begutachtung bei ungenügendem Gutachten oder verschiedenen Ansichten, nach erfolgreicher Ablehnung, die Berechtigten; die Rechtssätze zur Ergänzung. -/
theorem neuerliche_362_beispiele :
    neuerlicheBegutachtungAnordenbar .ja false false = .besteht ∧
    neuerlicheBegutachtungAnordenbar .nein true false = .besteht ∧
    neuerlicheBegutachtungAnordenbar .nein false false = .nichtGeregelt ∧
    neuerlicheBegutachtungAnordenbar .offen false false = .offen ∧
    neuerlicheBegutachtungAnordenbar .nein false true = .besteht ∧
    anordnungBerechtigt .erkennendesGericht = .besteht ∧
    anordnungBerechtigt .beauftragterRichter = .besteht ∧
    anordnungBerechtigt .ersuchterRichter = .besteht ∧
    ergaenzungPflicht true = .ausgeschlossen ∧
    ergaenzungPflicht false = .nichtGeregelt ∧
    ergaenzendeBeweisaufnahmeZulaessig .ja = .besteht ∧
    ergaenzendeBeweisaufnahmeZulaessig .nein = .nichtGeregelt ∧
    entkraeftungDurchZeugen true = .ausgeschlossen ∧
    entkraeftungDurchZeugen false = .nichtGeregelt ∧
    widerspruchZumPrivatgutachtenAufzuklaeren true = .ausgeschlossen ∧
    widerspruchZumPrivatgutachtenAufzuklaeren false = .nichtGeregelt := by decide

/-- **Satz:** Nach erfolgreicher Ablehnung ist die neuerliche Begutachtung stets zulässig, gleich ob das Gutachten ungenügend erscheint oder verschiedene Ansichten vorliegen (§ 362 Abs 2 Satz 2: „insbesondere auch“). -/
theorem neuerliche_nach_ablehnung_stets (u : Wertung) (v : Bool) :
    neuerlicheBegutachtungAnordenbar u v true = .besteht := rfl

/-- Die Prüfbarkeit durch den Obersten Gerichtshof: nicht gerügt nicht geregelt; gerügt und nicht übergangen nicht überprüfbar; gerügt und übergangen offen (zwei Rechtssätze ziehen verschieden). -/
theorem revision_362_beispiele :
    revisionsrechtlichPruefbar false false = .nichtGeregelt ∧
    revisionsrechtlichPruefbar false true = .nichtGeregelt ∧
    revisionsrechtlichPruefbar true false = .ausgeschlossen ∧
    revisionsrechtlichPruefbar true true = .offen := by decide

/-- § 363: Verzicht auf den Sachverständigenbeweis und Verlangen des Gegners. -/
theorem verzicht_363_beispiele :
    verzichtAufSachverstaendigenbeweis true = .besteht ∧
    verzichtAufSachverstaendigenbeweis false = .nichtGeregelt ∧
    verlangenDesGegners true true false = .besteht ∧
    verlangenDesGegners true false true = .besteht ∧
    verlangenDesGegners true false false = .ausgeschlossen ∧
    verlangenDesGegners false true true = .nichtGeregelt := by decide

/-- § 363 Abs 2: Die Befugnis nach § 183 zur Anordnung einer Begutachtung von Amts wegen besteht unabhängig vom Verzicht der Parteien. -/
theorem amtswegig_363_beispiele :
    amtswegigeBegutachtungNachVerzicht true .ja = .besteht ∧
    amtswegigeBegutachtungNachVerzicht true .nein = .ausgeschlossen ∧
    amtswegigeBegutachtungNachVerzicht true .offen = .offen := by decide

/-- **Satz:** Der Verzicht beider Parteien berührt die Befugnis des Vorsitzenden nach § 183 nicht (§ 363 Abs 2). -/
theorem amtswegig_unabhaengig_vom_verzicht (w : Wertung) :
    amtswegigeBegutachtungNachVerzicht true w = amtswegigeBegutachtungNachVerzicht false w := by
  cases w <;> rfl

/-- Die Pflicht-Voraussetzung `pflichtWennVoraussetzung`: Fehlt die Voraussetzung, regelt die Vorschrift nichts, gleich ob die Pflicht erfüllt ist. -/
theorem pflicht_ohne_voraussetzung_unerheblich (e : Bool) :
    pflichtWennVoraussetzung .nein e = .nichtGeregelt := by
  cases e <;> rfl

/-- Die Pflicht-Voraussetzung `pflichtWennVoraussetzung`: Ist die Voraussetzung offen, bleibt das Ergebnis offen, gleich ob die Pflicht erfüllt ist (die Voraussetzung `nein` ginge als `nichtGeregelt`, `ja` als `besteht` aus). -/
theorem pflicht_bei_offener_voraussetzung_offen (e : Bool) :
    pflichtWennVoraussetzung .offen e = .offen := by
  cases e <;> rfl

/-- Der Baustein `pflichtWennVoraussetzung` in allen Fällen. -/
theorem pflicht_baustein_beispiele :
    pflichtWennVoraussetzung .ja true = .besteht ∧
    pflichtWennVoraussetzung .ja false = .ausgeschlossen ∧
    pflichtWennVoraussetzung .nein true = .nichtGeregelt ∧
    pflichtWennVoraussetzung .nein false = .nichtGeregelt ∧
    pflichtWennVoraussetzung .offen true = .offen ∧
    pflichtWennVoraussetzung .offen false = .offen := by decide

/-- **Frühjahr 2020:** Auftrag an die sachverständige Person am 16. 3. zugestellt: die 14 Tage enden am 15. 5., nicht am 30. 3. -/
theorem mitteilungsfrist357_fruehjahr2020 :
    mitteilungsfristEnde (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 3 16) = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) ∧
    unmoeglichkeitMitgeteilt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 3 16) (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) true true = .besteht ∧
    unmoeglichkeitMitgeteilt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 3 16) (AustrianLawLean.AVG.Fristen.tagNr 2020 5 16) true true = .ausgeschlossen := by decide +kernel

/-- Die Mitteilung samt Angaben ist genau dann rechtzeitig, wenn sie nicht nach dem Fristende einlangt. -/
theorem unmoeglichkeitMitgeteilt_iff_fristende (k : Fristkalender) (z t : Tag) :
    unmoeglichkeitMitgeteilt k z t true true = .besteht ↔ t ≤ mitteilungsfristEnde k z := by
  by_cases h : t ≤ mitteilungsfristEnde k z <;> simp [unmoeglichkeitMitgeteilt, h]

end AustrianLawLean.ZPO.Gutachtenserstattung357
