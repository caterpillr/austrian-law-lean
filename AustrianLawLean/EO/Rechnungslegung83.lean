import AustrianLawLean.EO.Verwalter79
import AustrianLawLean.EO.Taetigkeit81
import AustrianLawLean.EO.Versteigerung84a

/-!
# Berichtspflicht und Rechnungslegung (§§ 83, 83a, 83b, 83c, 84 EO)

Das Modul erfasst die Pflicht des Verwalters, nach jedem Rechnungsjahr und nach Schluss der Verwaltung zu berichten und Rechnung zu legen, mit dem Ende des Rechnungsjahres, der Frist von 14 Tagen und der Säumnis (§ 83), die Äußerung der Parteien mit der Anerkennung der Rechnung (§ 83a), die Entscheidung über die Rechnung mit dem Ausschluss des Rekurses (§ 83b), die Zwangsmittel gegen den säumigen Verwalter und die Hereinbringung von Ersätzen (§ 83c) und die Überwachung des Verwalters mit Geldstrafen, besonderem Verwalter und Beschwerden (§ 84). Der Verwalter, seine Art und die Enthebung kommen aus `EO.Verwalter79`, der Anspruch auf Entlohnung und Barauslagen und die gemeinsame Entscheidung nach § 82c aus `EO.Taetigkeit81`, die Pflichten bei der Verteilung aus `EO.Versteigerung84a`. Fristen rechnen über `Saeumnis55a.fristEnde56`, die Anerkennung über § 56 (`EO.Saeumnis55a`), der Rekurs über § 65 (`EO.Rekurs65`), die Höhe der Geldstrafe über § 78 (`EO.Kosten74`) und § 220 ZPO (`ZPO.Strafen220`).

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 83 (`NOR40233621`), § 83a (`NOR40233622`), § 83b (`NOR40233623`), § 83c (`NOR40233624`), § 84 (`NOR40233625`).

Zitate:
* **§ 83 EO:**
  * § 83 Abs 1 Satz 1: „Der Verwalter hat, wenn das Gericht nichts anderes anordnet, innerhalb von 14 Tagen nach Abschluss jedes Rechnungsjahres sowie nach Schluss der Verwaltung zu berichten und Rechnung zu legen.“
  * § 83 Abs 1 Satz 2: „Das erste Rechnungsjahr endet mit dem Kalendermonat, in den im Vorjahr die Bestellung des Verwalters gefallen ist.“
  * § 83 Abs 1 Satz 3: „Bei Verwaltungen, die kürzer als ein Jahr gedauert haben, ist lediglich nach Schluss der Verwaltung zu berichten und Rechnung zu legen.“
  * § 83 Abs 2: „Die Rechnungslegung hat mittels Überreichung einer mit den nötigen Belegen versehenen Rechnung zu geschehen.“
* **§ 83a EO:**
  * § 83a Satz 1: „Das Exekutionsgericht hat dem Verpflichteten und dem betreibenden Gläubiger unter Setzung einer bestimmten Frist Gelegenheit zu geben, sich zu der vom Verwalter gelegten Rechnung zu äußern.“
  * § 83a Satz 2: „Über Einwendungen kann eine Tagsatzung anberaumt werden.“
  * § 83a Satz 3: „Von den Personen, die keine Einwendungen erhoben haben, wird angenommen, dass sie die gelegte Rechnung als richtig anerkennen.“
  * § 83a Satz 4: „Diese Rechtsfolge ist in der Aufforderung zur Äußerung bekanntzugeben.“
* **§ 83b EO:**
  * § 83b Abs 1 Satz 1: „Die Rechnung ist vom Exekutionsgericht zu genehmigen, wenn nach dem Ergebnis der Prüfung keine Bedenken dagegen bestehen.“
  * § 83b Abs 1 Satz 2: „In der Entscheidung können dem Verwalter Aufträge erteilt werden.“
  * § 83b Abs 2: „Den Personen, die keine Einwendungen erhoben haben, steht der Rekurs gegen die Entscheidung über die Verwaltungsrechnung nicht zu.“
* **§ 83c EO:**
  * § 83c Abs 1: „Der mit der Rechnungslegung oder mit der Erfüllung der ihm in der Entscheidung über die Rechnung vom Exekutionsgericht erteilten Aufträge säumige Verwalter ist durch Geldstrafen, durch Abzüge an der zugesprochenen Entlohnung oder durch Zurückhaltung derselben zur Erfüllung seiner Pflichten zu verhalten.“
  * § 83c Abs 2 Satz 1: „Dem Verwalter rechtskräftig auferlegte Ersätze sind durch Einrechnung auf die ihm zugesprochene Entlohnung oder auf die ihm als Barauslagen gebührende Summe, falls dies aber unausführbar wäre oder nicht vollen Erfolg hätte, durch Exekution auf das Vermögen des Verwalters hereinzubringen.“
  * § 83c Abs 2 Satz 2: „Das Exekutionsgericht hat dies von Amts wegen zwangsweise durchzusetzen.“
* **§ 84 EO:**
  * § 84 Abs 1 Satz 1: „Das Exekutionsgericht hat die Tätigkeit des Verwalters zu überwachen.“
  * § 84 Abs 1 Satz 2: „Es kann ihm schriftlich oder mündlich Weisungen erteilen, Berichte und Aufklärungen einholen, Rechnungen oder sonstige Schriftstücke einsehen und die erforderlichen Erhebungen vornehmen.“
  * § 84 Abs 2: „Kommt der Verwalter seinen Obliegenheiten nicht oder nicht rechtzeitig nach, so kann ihn das Gericht zur pünktlichen Erfüllung seiner Pflichten durch Geldstrafen anhalten und in dringenden Fällen auf seine Kosten und Gefahr zur Besorgung einzelner Geschäfte einen besonderen Verwalter bestellen.“
  * § 84 Abs 3: „Über Beschwerden von beteiligten Gläubigern, vom Verpflichteten und von Miteigentümern des verwalteten Vermögensobjekts gegen einzelne Maßnahmen oder das Verhalten des Verwalters entscheidet das Exekutionsgericht nach Einvernehmung des Verwalters und derjenigen Personen, für welche diese Entscheidung von Belang ist.“

Verglichene Bestimmungen anderer Gesetze (nur zitiert, Wortlaut in ihren Modulen): §§ 56, 65, 78, 79 Abs 4, 80c, 82, 82c und 87a EO (`EO.Saeumnis55a`, `EO.Rekurs65`, `EO.Kosten74`, `EO.Verwalter79`, `EO.Taetigkeit81`, `EO.Versteigerung84a`), § 220 Abs 1 ZPO (`ZPO.Strafen220`).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 83 (47 Treffer; nur die ersten zehn gelesen, die übrigen 37 nicht gelesen), § 83a (0 Treffer), § 83b (0 Treffer), § 83c (0 Treffer), § 84 (38 Treffer; nur die ersten zehn gelesen, die übrigen 28 nicht gelesen). Nicht abgefragt: VwGH und VfGH. Die §§ 83 bis 84 gelten in dieser Fassung seit dem 1. 7. 2021 (BGBl. I Nr. 86/2021, laut RIS); vorher regelten dieselben Nummern die Exekution aus ausländischen Titeln und die Vollstreckbarerklärung. Alle gelesenen Rechtssätze ergingen zu dieser früheren Gliederung oder zu allgemeinen Verfahrensfragen; keiner betrifft den geltenden Text, keiner ist modelliert, keiner begründet eine Spannung. Rechtssätze im Wortlaut:
* § 83, OGH **RS0002321** (`ECLI:AT:OGH0002:1983:RS0002321`, 3Ob157/83; 3Ob93/84; 3Ob106/84; 3Ob127/84; 2Ob672/84; 3Ob134/84; 6Ob504/85; 3Ob16/85; 3Ob28/85; 3Ob1020/85; 3Ob1024/85; 3Ob1022/85; 3Ob84/85; 3Ob101/85; 3Ob94/85; 3Ob95/85; 3Ob126/85; 3Ob130/85; 3Ob18/86; 3Ob8/86; 3Ob49/86; 3Ob54/86 (3Ob55/86); 8Ob600/86; 8Ob596/86; 3Ob80/86; 3Ob69/86; 3Ob99/86; 3Ob127/86; 3Ob26/87; 3Ob121/86; 3Ob9/87; 3Ob25/87; 2Ob590/87; 3Ob18/87; 7Ob562/87; 3Ob64/87; 3Ob40/87; 3Ob79/87; 3Ob101/87; 3Ob121/87; 3Ob109/87; 1Ob701/87; 3Ob138/87; 3Ob157/87; 3Ob67/88; 3Ob8/88; 3Ob86/88; 3Ob124/88; 5Ob613/88; 7Ob651/88; 3Ob117/88 (3Ob118/88); 3Ob25/89; 3Ob31/89; 8Ob515/89; 3Ob20/90; 8Ob513/90; 1Ob541/90; 3Ob61/90; 3Ob140/90; 3Ob85/91 (3Ob86/91); 3Ob76/91; 3Ob38/92; 3Ob30/92; 3Ob47/92; 3Ob55/92; 3Ob58/92; 3Ob67/92; 3Ob4/93 (3Ob5/93); 3Ob16/93; 3Ob44/93; 3Ob202/93; 3Ob181/93 (3Ob185/93); 3Ob9/94; 3Ob53/94; 3Ob179/94; 3Ob5/95; 1Ob2082/96z; 3Ob2272/96f; 3Ob141/98a; 3Ob216/98f; 3Ob340/99t; 3Ob125/01f; 3Ob127/01z; 3Ob45/03v; 3Ob191/03i; 3Ob77/04a; 3Ob189/04x; 3Ob205/04z; 3Ob195/04d; 3Ob38/05t; 3Ob284/04t; 3Ob126/06k; 3Ob140/06v (3Ob141/06s); 3Ob189/06z; 3Ob199/06w; 3Ob277/08v; 3Ob43/09h; 3Ob116/09v; 3Ob225/09y; 3Ob22/10x; 3Ob123/10z; 3Ob222/10h; 4Ob189/10p; 3Ob24/11t; 3Ob52/11k (3Ob53/11g); 1Ob79/11s; 3Ob64/11z; 3Ob85/11p; 3Ob73/11y; 3Ob61/11h; 3Ob133/11x; 3Ob16/12t; 3Ob89/12b; 3Ob120/12m; 3Ob121/12h; 3Ob17/13s; 3Ob8/13t; 3Ob100/14y; 3Ob146/14p; 3Ob199/15h; 3Ob18/16t; 3Ob196/16v; 3Ob253/16a; 3Ob254/16y; 3Ob111/17w; 3Ob74/18f; 3Ob23/18f; 3Ob169/20d; 4Ob126/21i (4Ob127/21m; 4Ob128/21h); 10Ob4/24x; 3Ob118/25m; 3Ob120/25f; 3Ob126/25p; 3Ob11/26b; 3Ob35/26g; 3Ob17/26k; 3Ob101/26p (3Ob102/26k); 3Ob24/26i; 3Ob167/26v; 2026-10-28): »Die Bestimmung des § 528 ZPO ist eine "allgemeine" Bestimmung der ZPO über das Rechtsmittel des Rekurses und gilt daher gemäß § 78 EO auch im Exekutionsverfahren. Auch wenn man aus § 65 EO ableiten könnte, dass die Frage, ob wider die im Exekutionsverfahren ergehenden gerichtlichen Beschlüsse das Rechtsmittel des Rekurses zulässig ist oder nicht, nur in der EO selbst und nicht gemäß § 78 EO, § 514 f ZPO auch in der ZPO geregelt sein kann, kommt man zum Ergebnis der Geltung des § 528 ZPO; denn durch die Bestimmungen der §§ 83 Abs 3, 239 Abs 3 EO ist klargestellt, dass die EO selbst von der Geltung des § 528 ZPO auch ohne Heranziehung des § 78 EO ausgeht.« Einordnung: Rechtssatz zu § 78 EO und § 528 ZPO; er nennt § 83 Abs 3 der früheren Fassung, der geltende § 83 hat keinen Abs 3. Für den Revisionsrekurs gegen die Entscheidung über die Rechnung (nicht modelliert) bleibt er über § 78 von Bedeutung; die Zulässigkeit des Rekurses nach § 83b Abs 2 berührt er nicht. Nicht modelliert.
* § 83, OGH **RS0116739** (`ECLI:AT:OGH0002:2002:RS0116739`, 3Ob20/02s; 3Ob93/03b; 3Ob149/13b; 3Ob115/15f; 3Ob11/16p; 3Ob30/18k; 2018-06-27): »Im Vollstreckbarerklärungsverfahren können vor dem Gericht des Vollstreckungsstaats Gründe, auf Grund derer der Unterhaltsanspruch nachträglich erloschen sein oder sich vermindert haben soll, nicht mit dem Rechtsbehelf des Art 36 EuGVÜ geltend gemacht werden.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckbarerklärung nach dem EuGVÜ); betrifft den geltenden § 83 nicht. Nicht modelliert.
* § 83, OGH **RS0117942** (`ECLI:AT:OGH0002:2003:RS0117942`, 3Ob145/03z; 3Ob155/09d; 3Ob69/11k; 2011-07-06): »Die unterbliebene Vorlage von urkundlichen Nachweisen der Vollstreckbarkeit und Zustellung iSd Art 47 Z 1 EuGVÜ ist ein verbesserungsfähiger Mangel iSd Art 48 EuGVÜ und § 54 Abs 3 EO.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckbarerklärung nach dem EuGVÜ); betrifft den geltenden § 83 nicht. Gerechnet in `Vollstreckbarerklaerungsverfahren409`.
* § 83, OGH **RS0000184** (`ECLI:AT:OGH0002:1984:RS0000184`, 3Ob55/84; 3Ob106/86; 3Ob106/92; 3Ob69/11k; 2011-07-06): »Auch für den Bereich des New Yorker Unterhaltsschutzabkommens ist auf der Beibringung einer beweiskräftigen Ausfertigung der Entscheidung zu bestehen, die im anderen Staat vollstreckt werden soll. Die Vorlage einer bloßen Abschrift der Entscheidung oder einer Ablichtung einer Ausfertigung genügt nicht.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckung ausländischer Unterhaltstitel); betrifft den geltenden § 83 nicht. Nicht modelliert.
* § 83, OGH **RS0121018** (`ECLI:AT:OGH0002:2006:RS0121018`, 3Ob211/05h; 3Ob154/10h; 2011-04-13): »Das Thema Minderheitsvotum ist in der ICC-SchiedsO 1998 unerwähnt und ungeregelt. Wenn ein - im ICC-Schiedsverfahren grundsätzlich mögliches - Minderheitsvotumin einem separatem Dokument besteht, ist es vom Schiedsgerichtshof, der gemäß Art 27 der ICC-SchiedsO 1998 den Entwurf des Schiedsspruchs vor der Unterzeichnung durch das Schiedsgericht zu prüfen hat, nicht „genehmigt". Jedenfalls in diesem Fall besteht keine Verpflichtung zur Vorlage auch dieses Minderheitsvotums mit dem Antrag auf Vollstreckbarerklärung, weil es sich hiebei nicht um einen Bestandteil des Schiedsspruchs handelt.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckbarerklärung eines Schiedsspruchs); betrifft den geltenden § 83 nicht. Nicht modelliert.
* § 83, OGH **RS0102925** (`ECLI:AT:OGH0002:2003:RS0102925`, 3Ob142/03h; 2003-09-26): »Das Verfahren über den Antrag auf Vollstreckbarerklärung ist wie das Exekutionsbewilligungsverfahren ein (grundsätzlich einseitiges) Urkundenverfahren.« Einordnung: Rechtssatz zu früherer Fassung (Verfahren über die Vollstreckbarerklärung); betrifft den geltenden § 83 nicht. Gerechnet in `Vollstreckbarerklaerungsverfahren409`.
* § 83, OGH **RS0002441** (`ECLI:AT:OGH0002:1983:RS0002441`, 3Ob33/83; 3Ob72/86; 3Ob51/88 (3Ob52/88); 3Ob87/88; 5Ob2128/96v; 3Ob196/02y; 2002-11-28): »Neuerungsverbot gilt auch für den Rekurs gegen die Exekutionsbewilligung eines ausländischen Exekutionstitels.« Einordnung: Rechtssatz zu früherer Fassung (Rekurs gegen die Bewilligung der Exekution aus einem ausländischen Titel); betrifft den geltenden § 83 nicht. Nicht modelliert.
* § 83, OGH **RS0116740** (`ECLI:AT:OGH0002:2002:RS0116740`, 3Ob31/02h; 2002-07-18): »Die Gerichtsferien gelten im Verfahren über die Vollstreckbarerklärung ausländischer Entscheidungen nicht.« Einordnung: Rechtssatz zu früherer Fassung (Verfahren über die Vollstreckbarerklärung); betrifft den geltenden § 83 nicht. Gerechnet in `Vollstreckbarerklaerungsrekurs411`.
* § 83, OGH **RS0116461** (`ECLI:AT:OGH0002:2002:RS0116461`, 3Ob18/02x; 2002-05-24): »Dem aus einem ausländischen Exekutionstitel ausschließlich Verpflichteten kommt kein Antragsrecht auf Vollstreckbarerklärung zu.« Einordnung: Rechtssatz zu früherer Fassung (Antragsrecht im Verfahren über die Vollstreckbarerklärung); betrifft den geltenden § 83 nicht. Gerechnet in `Vollstreckbarerklaerungsverfahren409`.
* § 83, OGH **RS0002461** (`ECLI:AT:OGH0002:1972:RS0002461`, 3Ob20/72; 3Ob208/97b; 1997-11-12): »Die Entscheidung über den Widerspruch gegen die Exekutionsbewilligung bildet ungeachtet dessen, daß sie gem § 83 Abs 2 EO in Form eines Urteils zu ergehen hat, einen Teil des Exekutionsverfahrens.« Einordnung: Rechtssatz zu früherer Fassung (Widerspruch gegen die Exekutionsbewilligung nach § 83 Abs 2 der früheren Fassung); der geltende § 83 Abs 2 regelt die Form der Rechnungslegung. Nicht modelliert.
* § 84, OGH **RS0016473** (`ECLI:AT:OGH0002:1959:RS0016473`, 6Ob46/59; 3Ob252/51; 6Ob281/63; 1Ob158/64; 8Ob163/65; 6Ob54/66; 6Ob372/66; 1Ob266/70; 6Ob274/71; 7Ob10/73; 5Ob123/73; 5Ob244/73; 3Ob125/75; 1Ob550/77; 1Ob740/77; 5Ob735/78; 6Ob503/79; 5Ob561/79; 3Ob588/78 (3Ob589/78); 2Ob249/80; 7Ob27/81; 2Ob173/81; 2Ob129/82; 7Ob684/82; 6Ob664/83; 6Ob820/83; 3Ob612/85; 7Ob644/86; 7Ob35/86; 7Ob519/88; 9ObA216/93 (9ObA217/93); 5Ob557/94; 5Ob523/95; 3Ob1526/96; 8Ob2301/96g; 1Ob128/98z; 8Ob5/99i; 7Ob137/99v; 4Ob215/99t; 2Ob319/01b; 9Ob219/02z; 3Ob196/02y; 3Ob49/02f; 7Ob279/03k; 5Ob292/03g; 8ObS22/03y; 7Ob62/06b; 9ObA155/07w; 6Ob136/07d; 3Ob195/09m; 3Ob51/10m; 3Ob109/10s; 1Ob122/11i; 4Ob142/12d; 9ObA7/13i; 4Ob160/13b; 3Ob243/13a; 6Ob41/14v; 6Ob48/16a; 9ObA91/16x; 4Ob64/17s; 4Ob245/17h; 9ObA30/18d; 1Ob66/20t; 1Ob137/20h; 6Ob230/20x; 1Ob137/21k; 10Ob51/22f; 8Ob159/22y; 6Ob141/22m; 9ObA21/23p; 10ObS53/23a; 9ObA16/23b; 8Ob114/22f; 8ObA69/23i; 9Ob23/24h; 4Ob47/24a; 2Ob65/24h; 4Ob102/23p; 10Ob30/24w; 8ObA57/23z; 10Ob47/24w; 10Ob38/25y; 3Ob55/25x; 3Ob218/24s; 7Ob128/25m; 7Ob205/25k; 7Ob170/25p; 9Ob18/26a; 6Ob144/25g; 7Ob83/26w; 6Ob164/26z; 2026-10-20): »Eine Änderung der rechtlichen Argumentation einer Partei beziehungsweise die Geltendmachung eines neuen Gesichtspunktes bei der rechtlichen Beurteilung ist auch im Rechtsmittelverfahren zulässig, sofern die hiezu erforderlichen Tatsachen bereits im Verfahren erster Instanz behauptet oder festgestellt wurden und nicht etwa - wie bei der Verjährung (§ 1501 ABGB) - eine ausdrückliche Vorschrift besteht, die den Erstrichter hinderte, ohne diesbezügliche Einwendung der Partei auf diese Rechtsfrage einzugehen. Zur Frage der Einwendung der Sittenwidrigkeit im Rechtsmittelverfahren.« Einordnung: allgemeiner Rechtssatz zum Rechtsmittelverfahren (neue rechtliche Gesichtspunkte), unter § 84 der früheren Gliederung verzeichnet; betrifft den geltenden § 84 nicht. Nicht modelliert.
* § 84, OGH **RS0114023** (`ECLI:AT:OGH0002:2000:RS0114023`, 3Ob78/00t; 3Ob287/99y; 3Ob189/04x; 3Ob205/04z; 3Ob76/05f; 3Ob49/06m; 3Ob233/06w; 3Ob157/07w; 3Ob35/08f; 3Ob40/09t; 3Ob101/09p; 3Ob251/09x; 3Ob119/10m; 3Ob38/12b; 3Ob46/13f; 3Ob149/13b; 3Ob157/15g; 3Ob208/15g; 3Ob11/16p; 3Ob119/16w; 3Ob32/17b; 3Ob148/18p; 3Ob137/20y; 3Ob66/26s; 2026-09-29): »Hat das Erstgericht sowohl den Antrag auf Vollstreckbarerklärung als auch den damit gemäß § 84a Abs 1 EO verbundenen Exekutionsantrag abgewiesen und hat das Rekursgericht diese Entscheidung zur Gänze bestätigt, ist der Revisionsrekurs dagegen in analoger Anwendung des § 84 Abs 6 EO auch zulässig, wenn und soweit er sich gegen die Abweisung des Exekutionsantrags richtet.« Einordnung: Rechtssatz zu früherer Fassung (§ 84 Abs 6 und § 84a Abs 1 der früheren Gliederung: Vollstreckbarerklärung); der geltende § 84 hat keinen Abs 6. Gerechnet in `Vollstreckbarerklaerungsrekurs411`.
* § 84, OGH **RS0116739** (`ECLI:AT:OGH0002:2002:RS0116739`, 3Ob20/02s; 3Ob93/03b; 3Ob149/13b; 3Ob115/15f; 3Ob11/16p; 3Ob30/18k; 2018-06-27): »Im Vollstreckbarerklärungsverfahren können vor dem Gericht des Vollstreckungsstaats Gründe, auf Grund derer der Unterhaltsanspruch nachträglich erloschen sein oder sich vermindert haben soll, nicht mit dem Rechtsbehelf des Art 36 EuGVÜ geltend gemacht werden.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckbarerklärung nach dem EuGVÜ); betrifft den geltenden § 84 nicht. Nicht modelliert.
* § 84, OGH **RS0118555** (`ECLI:AT:OGH0002:2003:RS0118555`, 3Ob93/03b; 3Ob149/13b; 3Ob30/18k; 2018-06-27): »Der Antragsgegner kann Oppositionsgründe, die nicht zugleich (auch) konventionskonforme Versagungsgründe sind, nicht mit Rekurs gegen die Vollstreckbarerklärung eines ausländischen Titels, sondern nur mit Oppositionsklage geltend machen. (Hier: Zahlung nach Ergehen des Titels.)« Einordnung: Rechtssatz zu früherer Fassung (Rekurs gegen die Vollstreckbarerklärung); betrifft den geltenden § 84 nicht. Gerechnet in `Vollstreckbarerklaerung403`.
* § 84, OGH **RS0116242** (`ECLI:AT:OGH0002:2002:RS0116242`, 3Ob20/02s; 3Ob7/04g; 3Ob205/04z; 3Ob191/06v; 3Ob119/10m; 3Ob248/11h; 3Ob38/12b; 3Ob149/13b; 3Ob49/15z; 3Ob208/15g; 3Ob119/16w; 3Ob32/17b; 3Ob110/17y; 2017-07-04): »Durch die Bestimmung des § 84 Abs 4 EO ist nur die Bestimmung des § 528 Abs 2 Z 2 ZPO unanwendbar, die übrigen Rechtsmittelbeschränkungen des § 528 ZPO gelten gemäß § 78 EO und § 83 Abs 2 EO auch im Verfahren über die Vollstreckbarerklärung.« Einordnung: Rechtssatz zu früherer Fassung (§ 84 Abs 4 und § 83 Abs 2 der früheren Gliederung); betrifft den geltenden § 84 nicht. Gerechnet in `Vollstreckbarerklaerungsrekurs411`.
* § 84, OGH **RS0120291** (`ECLI:AT:OGH0002:2005:RS0120291`, 3Ob201/05p; 3Ob242/05t; 3Ob74/06p; 3Ob266/06y; 3Ob157/07w; 3Ob122/10b; 3Ob39/13a; 3Ob84/13v; 3Ob46/13f; 3Ob54/14h; 3Ob232/14k; 3Ob119/16w; 3Ob32/17b; 2017-06-07): »Gemäß § 84 Abs 2 Z 2 EO hat der Antragsgegner im Rekurs gegen eine Vollstreckbarerklärung - bei sonstigem Ausschluss - alle nicht aktenkundigen Versagungsgründe gleichzeitig geltend zu machen. Die damit normierte Eventualmaxime führt im Fall einer aufhebenden Entscheidung des Rekursgerichts auch zum Ausschluss neuer Versagungsgründe im zweiten Rechtsgang, soweit sie der Antragsgegner bereits im ersten Rechtsgang hätte vorbringen können.« Einordnung: Rechtssatz zu früherer Fassung (§ 84 Abs 2 Z 2 der früheren Gliederung: Versagungsgründe im Rekurs gegen die Vollstreckbarerklärung); der geltende § 84 Abs 2 regelt Geldstrafen und den besonderen Verwalter. Gerechnet in `Vollstreckbarerklaerungsrekurs411`.
* § 84, OGH **RS0116742** (`ECLI:AT:OGH0002:2002:RS0116742`, 3Ob31/02h; 3Ob295/02g; 3Ob145/03z; 3Ob98/03p; 3Ob161/09m; 3Ob219/10t; 3Ob65/11x; 3Ob39/13a; 3Ob84/13v; 3Ob46/13f; 3Ob54/14h; 3Ob123/15g; 3Ob10/17t; 2017-06-07): »Die Neuerungserlaubnis des § 84 Abs 2 Z 2 EO gilt nur für Rekurse an die zweite Instanz und nicht für Revisionsrekurse an die dritte Instanz.« Einordnung: Rechtssatz zu früherer Fassung (§ 84 Abs 2 Z 2 der früheren Gliederung); betrifft den geltenden § 84 nicht. Gerechnet in `Vollstreckbarerklaerungsrekurs411`.
* § 84, OGH **RS0120345** (`ECLI:AT:OGH0002:2005:RS0120345`, 3Ob209/05i; 3Ob49/06m; 3Ob233/06w; 3Ob248/11h; 3Ob75/14x; 2015-04-21): »Die Sicherheitsleistung nach Art 46 Abs 3 EuGVVO beziehungsweise § 84 Abs 5 zweiter Satz EO soll die für den Schuldner mit der Zwangsvollstreckung eines ausländischen Titels, die auch Verwertungshandlungen umfasst, verbundene Gefahr ausgleichen, zumal die EuGVVO die Zwangsvollstreckung einerseits zur Hereinbringung auch noch nicht rechtskräftig festgestellter Forderungen sowie andererseits noch vor Rechtskraft der Vollstreckbarerklärung zulässt. Die Sicherheitsleistung hat zweifellos auch den Zweck, den Verpflichteten vor dem Einbringlichkeitsrisiko und Insolvenzrisiko in Ansehung seines Gegners zu schützen und ihm eine gewisse Sicherheit bei einer langdauernden Prozessführung im Ursprungsstaat und einer allenfalls dadurch langdauernden Unmöglichkeit, über gepfändete Vermögenswerte zu verfügen, zu bieten.« Einordnung: Rechtssatz zu früherer Fassung (Sicherheitsleistung nach § 84 Abs 5 der früheren Gliederung); der geltende § 84 hat keinen Abs 5. Nicht modelliert.
* § 84, OGH **RS0115609** (`ECLI:AT:OGH0002:2001:RS0115609`, 3Ob104/01t; 7Ob172/02y; 3Ob39/13a; 2013-04-16): »Zweiseitig ist das Rekursverfahren nach der EO lediglich nach § 84 Abs 1 EO (idF der EO-Novelle 2000) und im Verfahren über einstweilige Verfügungen.« Einordnung: Rechtssatz zu früherer Fassung (ausdrücklich § 84 Abs 1 idF der EO-Novelle 2000); betrifft den geltenden § 84 nicht. Gerechnet in `Vollstreckbarerklaerungsrekurs411`.
* § 84, OGH **RS0127785** (`ECLI:AT:OGH0002:2012:RS0127785`, 3Ob38/12b; 2012-04-18): »Aus Art 46 iVm Art 44 EuGVVO ist abzuleiten, dass ein Rekurs gegen die Abweisung des Antrags, dem Betreibenden eine Sicherheitsleistung nach § 84 Abs 5 EO aufzuerlegen, unzulässig ist.« Einordnung: Rechtssatz zu früherer Fassung (Sicherheitsleistung nach § 84 Abs 5 der früheren Gliederung); betrifft den geltenden § 84 nicht. Gerechnet in `Vollstreckbarerklaerungsrekurs411`.

## Spannungen

Zum geltenden Text der §§ 83 bis 84 gibt es unter den gelesenen Treffern keinen Rechtssatz; es wird keine Spannung geführt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Bezugstag des Rechnungsjahres (§ 83 Abs 1 Satz 2 und 3):** In welchen Kalendermonat ‚die Bestellung des Verwalters gefallen ist‘ und ab wann die Verwaltung ‚gedauert‘ hat, sagt der Text nicht genau: ab dem Bestellungsbeschluss oder ab seiner Zustellung an den Verwalter, an die § 81a Abs 1 Satz 2 die Befugnisse knüpft. `bezugstag83` nimmt die Lesart als Eingabe (`Verwalter79.Bezug80b`, wie in § 80b), `pflichtBeide83` und `saeumigBeide83` geben `offen`, wo die Lesarten abweichen (`pflicht83_lesarten`, `frist83_lesarten`).
* **Fehlende Bekanntgabe der Rechtsfolge (§ 83a Satz 3 und 4):** Satz 4 verlangt, die Anerkennung in der Aufforderung bekanntzugeben, nennt aber keine Folge, wenn das unterbleibt. Nach dem Wortlaut tritt die Anerkennung trotzdem ein (Ordnungsvorschrift); liest man § 83a wie § 56, für den die Rechtsprechung die Säumnisfolge nur bei ausdrücklicher Ankündigung eintreten lässt (Analogie: OGH RS0002078 betrifft § 56), tritt sie nicht ein. `Lesart83a` rechnet beide, `anerkennungBeide83a` gibt dann `offen` (`anerkennung83a_beispiele`, `anerkennung83a_wie_56`).
* **Verspätete Einwendungen (§ 83a Satz 3):** Ob Einwendungen nach dem Ende der gesetzten Frist noch ‚erhoben‘ sind, sagt der Text nicht. Das Modell zählt sie wie eine verspätete Äußerung nach § 56 Abs 3 nicht (Analogie: OGH RS0002096 betrifft § 56; gerechnet über `Saeumnis55a.fristVersaeumt56`). Für den Ausschluss des Rekurses nach § 83b Abs 2 gilt dieselbe Rechnung (`rekurs83b_nach_83a`, `rekurs83b_verspaetet`).
* **Personen ohne Einwendungen (§ 83b Abs 2):** Ob ‚Den Personen, die keine Einwendungen erhoben haben‘ nur die nach § 83a Aufgeforderten meint oder nach dem Wortlaut jede Person, auch den Verwalter, der die Rechnung gelegt hat, sagt der Text nicht. `Kreis83b` rechnet beide, `rekursBeide83b` gibt dann `offen` (`rekurs83b_beispiele`).
* **Rekurs gegen die Entscheidung über die Entlohnung (§ 83b Abs 2 und § 82c Abs 2):** Über Rechnung und Entlohnung ist gemeinsam zu entscheiden; Abs 2 schließt den Rekurs ‚gegen die Entscheidung über die Verwaltungsrechnung‘ aus. Ob das auch den Teil über die Entlohnung erfasst, rechnet `Lesart83b` getrennt, `rekursBeide83b` gibt dann `offen` (`rekurs83b_beispiele`).
* **Höhe der Geldstrafe (§ 83c Abs 1, § 84 Abs 2):** Beide nennen keine Grenze, anders als § 86 Abs 2 (10 000 Euro). Ob über § 78 die Grenze des § 220 Abs 1 ZPO (2 000 Euro) gilt, rechnet `LesartGeldstrafe84`; bis 2 000 Euro stimmen beide Lesarten überein, darüber `offen` (`hoehe84_lesarten`).
* **Umsatzsteuer bei der Einrechnung (§ 83c Abs 2 Satz 1):** ‚auf die ihm zugesprochene Entlohnung oder auf die ihm als Barauslagen gebührende Summe‘ nennt die Umsatzsteuer nicht, die § 82 Abs 1 Satz 1 neben der Entlohnung zuspricht. `Lesart83c` rechnet mit und ohne sie (`summe83c`); die Lesarten stimmen genau dann überein, wenn keine Umsatzsteuer zugesprochen ist oder Entlohnung und Barauslagen den Ersatz decken (`einrechnung83c_lesarten`).

## Befunde

Alle Sätze sind vollständig bewiesen.

* **Rechnungsjahr (`rechnungsjahr83_beispiele`, `pflicht83_lesarten`, `frist83_lesarten`):** Bezugstag 10. April 2025: das erste Rechnungsjahr endet am 30. April 2026, das zweite am 30. April 2027. Bezugstag 29. Februar 2028: am 28. Februar 2029, das vierte am 29. Februar 2032. Bestellung am 10. April, Zustellung am 5. Mai 2025: nach der Lesart der Bestellung endet das erste Rechnungsjahr am 30. April 2026, nach der der Zustellung am 31. Mai 2026 (Frist bis Sonntag, 14. Juni, verschoben auf den 15. Juni); dazwischen sind Pflicht und Säumnis `offen`.
* **Satz 3 folgt aus Satz 2 (`kuerzer83_vor_rechnungsjahr`):** Hat die Verwaltung kürzer als ein Jahr gedauert, endet sie vor dem Ende jedes Rechnungsjahres (für alle Bezugstage ab 2000, also nach beiden Lesarten). Das erste Rechnungsjahr dauert mindestens ein Jahr; Satz 3 betrifft also Rechnungsjahre, die ohnehin nicht abgeschlossen sind, und stellt klar, dass dann nach Schluss zu berichten ist.
* **Pflicht und Frist (`pflicht83_beispiele`, `frist83_feiertag`, `saeumig83_beispiele`):** Das erste Rechnungsjahr endet am 30. April 2026; der 14. Tag danach ist Christi Himmelfahrt (14. Mai), das Ende rückt auf den 15. Mai; am 16. Mai ist der Verwalter ohne Rechnung säumig. Endet es am 31. Oktober 2026, fällt der 14. Tag auf einen Samstag: Ende am Montag, 16. November. Eine Rechnung ohne die nötigen Belege oder vor dem Abschluss beendet die Säumnis nicht.
* **Zwangsverwalter (`pflichtArt83_zwangsverwalter`, `ueberwachung84_beispiele`):** Über § 79 Abs 4 gilt die Berichtspflicht für den Zwangsverwalter wie für den Verwalter, wenn das Gesetz nichts anderes anordnet (für alle Eingaben); ebenso im Beispiel die Überwachung.
* **Anerkennung und § 56 (`anerkennung83a_wie_56`):** Die Anerkennung der Rechnung rechnet für die Aufgeforderten genau wie die Zustimmung des Säumigen nach § 56 (für alle Eingaben), die Lesart wie § 56 wie dessen Rechtsprechungssicht.
* **Rechnung und Entlohnung (`aeusserung83a_wie_82c`, `rekurs83b_ohne_einwendungen`):** Zur Rechnung äußern können sich der Verpflichtete und der betreibende Gläubiger, dieselben Personen, die vor der Entscheidung über die Entlohnung einzuvernehmen sind (§ 82c Abs 2), über die nach § 82c Abs 2 gemeinsam mit der Rechnung entschieden wird. Eine aufgeforderte Person ohne Einwendungen kann die Entscheidung über die Rechnung nicht anfechten (für jede Sicht und Lesart); wer nach § 83a als anerkennend gilt, dem steht der Rekurs gegen die Rechnung nicht zu (`rekurs83b_nach_83a`, für alle Eingaben).
* **Säumnis und Zwangsmittel (`verhalten83c_mit_83`, `mittel83c_beispiele`):** Ist der Verwalter mit der Rechnung säumig (am 16. Mai 2026 im Beispiel), hat ihn das Gericht nach § 83c zu verhalten (Pflicht) und kann ihn nach § 84 Abs 2 mit Geldstrafen anhalten (Befugnis); im offenen Fristrahmen ist die Pflicht offen. Abzüge und Zurückhaltung setzen eine zugesprochene Entlohnung voraus (`Taetigkeit81.Anspruch82`).
* **Hereinbringung von Ersätzen (`hereinbringung83c_vollstaendig`, `einrechnung83c_lesarten`, `hereinbringung83c_beispiele`):** Einrechnung und Exekution bringen zusammen den ganzen Ersatz herein; durch Exekution ist der Teil hereinzubringen, den die Summe der Einrechnung nicht deckt, und nichts, wenn sie ihn deckt (für alle Eingaben und beide Lesarten zur Umsatzsteuer).
* **Pflichten bei der Verteilung (`obliegenheit84_mit_87a`):** Erstellt der Verwalter den Verteilungsentwurf nach § 87a nicht, kann ihn das Gericht nach § 84 Abs 2 mit Geldstrafen anhalten und in dringenden Fällen einen besonderen Verwalter auf seine Kosten bestellen; beim Zwangsverwalter, den § 87a nicht nennt, nicht.
* **Beschwerde und Enthebung (`einvernehmung84_gegen_80c`):** Vor der Entscheidung über eine Beschwerde ist der Verwalter stets einzuvernehmen, vor der über einen Enthebungsantrag nach § 80c Abs 3 ‚sofern dies rechtzeitig möglich ist‘; die Regeln stimmen genau dann überein, wenn das möglich ist (für alle Wertungen). Die Zwangsmittel des § 84 Abs 2 setzen den Verwalter nicht ab; ob eine Säumnis ein wichtiger Grund für die Enthebung nach § 80c Abs 2 ist, bleibt die Wertung in `Verwalter79.enthebung80c`.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Rechtsfolge = `besteht`; ‚lediglich‘, ‚steht … nicht zu‘ = `ausgeschlossen`; ‚wenn‘ und ‚soweit‘ ohne ‚nur‘ = außerhalb ‚nicht geregelt‘; der Text schweigt = ‚nicht geregelt‘. Satz 4 des § 83a ist nach der Lesart des Wortlauts eine Ordnungsvorschrift ohne Folge.
* Jedes Rechnungsjahr nach dem ersten dauert zwölf Monate; ‚kürzer als ein Jahr‘ rechnet vom Bezugstag bis zum selben Tag des Folgejahres (29. Februar: 28. Februar). Tage ab dem Jahr 2000.
* ‚wenn das Gericht nichts anderes anordnet‘, ob eine Rechnung überreicht ist und die Tage der Zustellung des Bestellungsbeschlusses und der Einwendungen sind Tatsachen; ob jemand keine Einwendungen erhoben hat, ist für § 83b Abs 2 eine Wertung (bei den Aufgeforderten aus § 83a gerechnet); ob die Belege die nötigen sind, ob Bedenken bestehen, ob der Verwalter säumig, der Fall dringend, eine Erhebung erforderlich und die Entscheidung für jemanden von Belang ist, sind Wertungen ohne Voreinstellung.
* Beträge in Cent; eine Geldstrafe von null Cent ist keine Eingabe (`none`).

## Mutationstest

`tools/mutiere.py` (zwei volle Läufe mit `-j 1`). Erster Lauf: 125 Mutanten, 97 gültig, 85 getötet, 12 überlebt, 28 ungültig. Gegen sieben tötbare Überlebende kamen Beispiele hinzu (Rechnung am Tag des Abschlusses und am Prüftag, Entlohnung von 1 Cent, Grenzen der Bestellungstage im Oktober und am 29. Februar) und `aeusserung83a_wie_82c` vergleicht die Personen nun ausdrücklich. Endstand (zweiter Lauf): 123 Mutanten, 96 gültig, 91 getötet, 5 überlebt, 27 ungültig (Fehler in einer Definition). Die fünf Überlebenden sind gleichwertig, nicht tötbar:

* `anerkennungBeide83a`: Verneinen der Bekanntgabe im Aufruf der Lesart des Wortlauts, die die Bekanntgabe nicht liest.
* `rekurs83b`, `rekursBeide83b` (zweimal): Vertauschen von Beschwer und Rechtsschutzinteresse, die § 65 nur mit ‚und‘ verknüpft.
* `besondererVerwalter84`: Vertauschen der Argumente des symmetrischen ‚und‘.

Ohne gültigen Mutanten (zu klein für die Mutationen des Werkzeugs) sind `rechnungsjahrEnde83`, `gelegenheit83a`, `sicht83a`, `genehmigung83b`, `verhalten83c`, `ueberwachung84`, `mittel84`, `geldstrafe84`, `beschwerde84` und `einvernehmung84`; deshalb brechen `aeusserung83a_wie_82c`, `einvernehmung84_gegen_80c`, `ueberwachung84_beispiele` und `beschwerde84_beispiele` unter keinem Mutanten. Sie sind über ihre Beispielsätze geprüft.

Nachlauf nach dem Review (Bezugstag, Personenkreis, Umsatzsteuer; `--def` für die 16 geänderten oder neuen Definitionen `bezugstag83`, `rechnungsjahrEnde83`, `kuerzerAlsJahr83`, `pflicht83`, `pflichtBeide83`, `abschluss83`, `fristEnde83`, `saeumig83`, `saeumigBeide83`, `pflichtArt83`, `unanfechtbar83b`, `rekurs83b`, `rekursBeide83b`, `summe83c`, `einrechnung83c`, `exekution83c`): 81 Mutanten, 54 gültig, 42 getötet, 12 überlebt, 27 ungültig. Zwei Überlebende des ersten Nachlaufs (Ersetzen der Kombination ‚jede Person, ganze Entscheidung‘ in `rekursBeide83b`) tötet das Beispiel des Verwalters beim Teil über die Entlohnung in `rekurs83b_beispiele`. Die zwölf Überlebenden sind gleichwertig:

* `pflichtBeide83`: Vertauschen der Argumente von `beide5b`, das symmetrisch ist.
* `rekurs83b` und `rekursBeide83b` (fünfmal): Vertauschen von Beschwer und Rechtsschutzinteresse, die § 65 nur mit ‚und‘ verknüpft.
* `rekursBeide83b` (sechsmal): Ersetzen einer der Kombinationen ‚Aufgeforderte, nur Rechnung‘, ‚Aufgeforderte, ganze Entscheidung‘ oder ‚jede Person, nur Rechnung‘ durch eine andere. Das Ergebnis hängt nur von der Menge der vier Ausgänge ab, und jede dieser drei Kombinationen ist für alle Eingaben gleich einer verbleibenden: bei einer aufgeforderten Person spielt der Personenkreis keine Rolle; bei anderen sind beide Kombinationen der Aufgeforderten gleich, und ‚jede Person, nur Rechnung‘ ist beim Teil über die Rechnung gleich ‚jede Person, ganze Entscheidung‘, beim Teil über die Entlohnung gleich den Kombinationen der Aufgeforderten.

`rechnungsjahrEnde83` und `abschluss83` haben im Nachlauf keinen gültigen Mutanten; sie sind über `rechnungsjahr83_beispiele`, `frist83_lesarten` und `frist83_feiertag` geprüft.

## Nicht modelliert

* Inhalt von Bericht und Rechnung, die Prüfung der Rechnung, Inhalt der Aufträge, Weisungen und Beschwerdeentscheidungen; die Bemessung der Geldstrafe im Rahmen (Ermessen); der Revisionsrekurs gegen die Entscheidung über die Rechnung (§ 528 ZPO über § 78).

Alle Stellen der §§ 83 bis 84 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 83, 83a, 83b, 83c, 84 EO | `kuerzer83_vor_rechnungsjahr`, `frist83_feiertag`, `anerkennung83a_wie_56`, `rekurs83b_ohne_einwendungen`, `hereinbringung83c_vollstaendig`, `obliegenheit84_mit_87a`, `hoehe84_lesarten`, `einvernehmung84_gegen_80c`

namespace AustrianLawLean.EO.Rechnungslegung83

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)

/-! ## Rechnungsjahr, Bericht und Rechnung (§ 83) -/

/-- Der letzte Tag des Kalendermonats, in den der Bezugstag (als Datum) fiel, im Jahr, das um die gegebene Zahl plus eins nach ihm liegt.
    * Keine Stelle des Gesetzes; Baustein für `rechnungsjahrEnde83`. -/
def endeDatum83 (b : Datum) (n : Nat) : Datum :=
  ⟨b.jahr + 1 + n, b.monat, Datum.tageImMonat (b.jahr + 1 + n) b.monat⟩

/-- Das Ende eines Rechnungsjahres ist ein gültiger Kalendertag.
    * Keine Stelle des Gesetzes; Baustein für `rechnungsjahrEnde83`. -/
theorem endeDatum83_gueltig (b : KalenderTag) (n : Nat) : (endeDatum83 b.val n).gueltig = true := by
  have h := b.property
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨h1, h2⟩, _⟩, _⟩ := h
  have hp := Datum.tageImMonat_pos (b.val.jahr + 1 + n) b.val.monat h1 h2
  simp [endeDatum83, Datum.gueltig, h1, h2, hp]

/-- **§ 83 Abs 1 Satz 2 und 3 (Bezugstag, je Lesart):** Der Tag, in dessen Kalendermonat ‚die Bestellung des Verwalters gefallen ist‘ und ab dem die Dauer der Verwaltung zählt. Der Text sagt nicht, ob der Tag des Bestellungsbeschlusses oder der Tag seiner Zustellung an den Verwalter gemeint ist (§ 81a Abs 1 Satz 2 knüpft die Befugnisse an die Zustellung): Lesart als Eingabe, mit demselben Typ wie in § 80b (`Verwalter79.Bezug80b`). Eine Zustellung vor dem Beschluss ist unmöglich: `none`.
    * @key p83/abs1/satz2 -/
def bezugstag83 (b : Verwalter79.Bezug80b) (v : Verwalter79.Verwalter79) (zustellung : KalenderTag) : Option KalenderTag :=
  if zustellung.val.toTag < v.bestellung.val.toTag then none
  else some (match b with
    | .bestellung => v.bestellung
    | .zustellung => zustellung)

/-- **§ 83 Abs 1 Satz 2:** Der letzte Tag eines Rechnungsjahres, gezählt ab dem Bezugstag (`bezugstag83`); die Zahl null steht für das erste Rechnungsjahr. ‚Das erste Rechnungsjahr endet mit dem Kalendermonat, in den im Vorjahr die Bestellung des Verwalters gefallen ist‘: am letzten Tag dieses Monats im Jahr nach dem Bezugstag. Jedes weitere Rechnungsjahr dauert zwölf Monate (Annahme; der Text sagt nur ‚jedes Rechnungsjahres‘).
    * @key p83/abs1/satz2 -/
def rechnungsjahrEnde83 (beginn : KalenderTag) (n : Nat) : KalenderTag :=
  ⟨endeDatum83 beginn.val n, endeDatum83_gueltig beginn n⟩

/-- Wonach der Verwalter zu berichten und Rechnung zu legen hat (§ 83 Abs 1 Satz 1). -/
inductive Anlass83 where
  /-- Nach Abschluss eines Rechnungsjahres (die Zahl null steht für das erste). -/
  | rechnungsjahr (n : Nat)
  /-- Nach Schluss der Verwaltung. -/
  | schluss
  deriving DecidableEq, Repr

/-- **§ 83 Abs 1 Satz 3:** Hat die Verwaltung, die am gegebenen Tag geschlossen wurde, ‚kürzer als ein Jahr gedauert‘? Gerechnet ab dem Bezugstag (`bezugstag83`); das Jahr endet an demselben Tag des Folgejahres (29. Februar: 28. Februar, `Datum.plusJahre`).
    * @key p83/abs1/satz3 -/
def kuerzerAlsJahr83 (beginn schluss : KalenderTag) : Bool :=
  decide (schluss.val.toTag < (beginn.val.plusJahre 1).toTag)

/-- Liegt der Schluss der Verwaltung vor der Bestellung? Dann sind die Eingaben unmöglich.
    * Keine Stelle des Gesetzes; Baustein für `pflicht83`. -/
def vorBestellung83 (v : Verwalter79.Verwalter79) (schluss : Option KalenderTag) : Bool :=
  match schluss with
  | some s => decide (s.val.toTag < v.bestellung.val.toTag)
  | none => false

/-- **§ 83 Abs 1 (eine Lesart des Bezugstags):** Hat der Verwalter aus diesem Anlass zu berichten und Rechnung zu legen? Eingaben sind der Tag der Zustellung des Bestellungsbeschlusses und der Tag, an dem die Verwaltung geschlossen wurde (keiner: sie läuft noch). ‚wenn das Gericht nichts anderes anordnet‘ (Tatsache): sonst gilt die Anordnung (‚nicht geregelt‘). Nach Schluss der Verwaltung: `besteht`. Nach Abschluss eines Rechnungsjahres: `besteht`, wenn die Verwaltung bis zu seinem Ende gedauert hat; endet sie davor, schließt das Rechnungsjahr nicht ab (‚nicht geregelt‘); hat sie kürzer als ein Jahr gedauert, ist ‚lediglich nach Schluss der Verwaltung‘ zu berichten (Satz 3, `ausgeschlossen`). Zustellung oder Schluss vor der Bestellung: `none`.
    * @key p83/abs1/satz1
    * @key p83/abs1/satz3 -/
def pflicht83 (b : Verwalter79.Bezug80b) (v : Verwalter79.Verwalter79) (zustellung : KalenderTag) (gerichtOrdnetAnderesAn : Bool)
    (schluss : Option KalenderTag) (a : Anlass83) : Option Ausgang :=
  match bezugstag83 b v zustellung with
  | none => none
  | some t =>
    if vorBestellung83 v schluss then none
    else if gerichtOrdnetAnderesAn then some .nichtGeregelt
    else match a, schluss with
      | .schluss, none => some .nichtGeregelt
      | .schluss, some _ => some .besteht
      | .rechnungsjahr _, none => some .besteht
      | .rechnungsjahr n, some s =>
        if kuerzerAlsJahr83 t s then some .ausgeschlossen
        else if s.val.toTag < (rechnungsjahrEnde83 t n).val.toTag then some .nichtGeregelt
        else some .besteht

/-- **§ 83 Abs 1 (beide Lesarten des Bezugstags):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p83/abs1/satz2 -/
def pflichtBeide83 (v : Verwalter79.Verwalter79) (zustellung : KalenderTag) (gerichtOrdnetAnderesAn : Bool)
    (schluss : Option KalenderTag) (a : Anlass83) : Option Ausgang :=
  match pflicht83 .bestellung v zustellung gerichtOrdnetAnderesAn schluss a,
      pflicht83 .zustellung v zustellung gerichtOrdnetAnderesAn schluss a with
  | some x, some y => some (beide5b x y)
  | _, _ => none

/-- **§ 83 Abs 1 Satz 1 (eine Lesart des Bezugstags):** Der Tag, nach dem die Frist läuft: das Ende des Rechnungsjahres oder der Schluss der Verwaltung (solange sie läuft, keiner; Zustellung vor der Bestellung: keiner).
    * @key p83/abs1/satz1 -/
def abschluss83 (b : Verwalter79.Bezug80b) (v : Verwalter79.Verwalter79) (zustellung : KalenderTag) (schluss : Option KalenderTag) :
    Anlass83 → Option KalenderTag
  | .rechnungsjahr n => (bezugstag83 b v zustellung).map (fun t => rechnungsjahrEnde83 t n)
  | .schluss => schluss

/-- **§ 83 Abs 1 Satz 1 (eine Lesart des Bezugstags):** Das Ende der Frist ‚innerhalb von 14 Tagen nach Abschluss‘: über `Saeumnis55a.fristEnde56` (der Tag des Abschlusses zählt nicht; ein Ende an einem Samstag, Sonntag oder Feiertag rückt nach § 126 Abs 2 ZPO über § 78 EO, Verfahrensfrist).
    * @key p83/abs1/satz1 -/
def fristEnde83 (k : Fristkalender) (b : Verwalter79.Bezug80b) (v : Verwalter79.Verwalter79) (zustellung : KalenderTag)
    (schluss : Option KalenderTag) (a : Anlass83) : Option Ende :=
  (abschluss83 b v zustellung schluss a).map (fun t => Saeumnis55a.fristEnde56 .verfahren k t 14)

/-- **§ 83 Abs 2:** Ist Rechnung gelegt? ‚mittels Überreichung einer mit den nötigen Belegen versehenen Rechnung‘: überreicht (Tatsache) und mit den nötigen Belegen versehen (Wertung); nicht überreicht: `nein`.
    * @key p83/abs2 -/
def rechnungslegung83 (ueberreicht : Bool) (noetigeBelege : Wertung) : Wertung :=
  if ueberreicht then noetigeBelege else .nein

/-- **§ 83 Abs 1 und 2 (für § 83c Abs 1, eine Lesart des Bezugstags):** Ist der Verwalter am Prüftag mit der Rechnungslegung säumig? Nur wenn die Pflicht besteht (`pflicht83`): die Rechnung ist nicht zwischen dem Abschluss und dem Prüftag überreicht (Tag der Überreichung, keiner: nicht überreicht) und mit den nötigen Belegen versehen (`rechnungslegung83`), und die Frist ist abgelaufen (`fristEnde83`). Besteht die Pflicht nicht, `nein`; unmögliche Eingaben `none`.
    * @key p83/abs1/satz1
    * @key p83/abs2 -/
def saeumig83 (k : Fristkalender) (b : Verwalter79.Bezug80b) (v : Verwalter79.Verwalter79) (zustellung : KalenderTag)
    (gerichtOrdnetAnderesAn : Bool) (schluss : Option KalenderTag) (a : Anlass83) (gelegt : Option KalenderTag)
    (noetigeBelege : Wertung) (heute : KalenderTag) : Option Wertung :=
  match pflicht83 b v zustellung gerichtOrdnetAnderesAn schluss a, abschluss83 b v zustellung schluss a with
  | none, _ => none
  | some .besteht, some t =>
    let nichtGelegt : Wertung := match gelegt with
      | some g =>
        if t.val.toTag ≤ g.val.toTag ∧ g.val.toTag ≤ heute.val.toTag then Wertung.nicht (rechnungslegung83 true noetigeBelege)
        else .ja
      | none => .ja
    some (Wertung.und nichtGelegt (Wertung.nicht ((Saeumnis55a.fristEnde56 .verfahren k t 14).rechtzeitig heute.val.toTag)))
  | _, _ => some .nein

/-- **§ 83 Abs 1 und 2 (beide Lesarten des Bezugstags):** gleich, dann diese Wertung; sonst `offen`.
    * @key p83/abs1/satz2 -/
def saeumigBeide83 (k : Fristkalender) (v : Verwalter79.Verwalter79) (zustellung : KalenderTag) (gerichtOrdnetAnderesAn : Bool)
    (schluss : Option KalenderTag) (a : Anlass83) (gelegt : Option KalenderTag) (noetigeBelege : Wertung) (heute : KalenderTag) :
    Option Wertung :=
  match saeumig83 k .bestellung v zustellung gerichtOrdnetAnderesAn schluss a gelegt noetigeBelege heute,
      saeumig83 k .zustellung v zustellung gerichtOrdnetAnderesAn schluss a gelegt noetigeBelege heute with
  | some x, some y => some (if x = y then x else .offen)
  | _, _ => none

/-- **§ 83 Abs 1 mit § 79 Abs 4:** Die Pflicht nach `pflicht83` für den Verwalter oder den Zwangsverwalter (`Verwalter79.fuerArt79`): beim Zwangsverwalter, soweit das Gesetz nichts anderes anordnet (Wertung).
    * @key p83/abs1/satz1 -/
def pflichtArt83 (art : Verwalter79.Art79) (gesetzOrdnetAnderesAn : Wertung) (b : Verwalter79.Bezug80b) (v : Verwalter79.Verwalter79)
    (zustellung : KalenderTag) (gerichtOrdnetAnderesAn : Bool) (schluss : Option KalenderTag) (a : Anlass83) : Option Ausgang :=
  (pflicht83 b v zustellung gerichtOrdnetAnderesAn schluss a).map (Verwalter79.fuerArt79 art gesetzOrdnetAnderesAn)

/-! ## Äußerung zur Rechnung (§ 83a) -/

/-- Wer sich zur Rechnung äußern kann (§ 83a Satz 1). -/
inductive Person83a where
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Der betreibende Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Jemand anderer. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 83a Satz 1:** Hat das Exekutionsgericht der Person Gelegenheit zur Äußerung zu geben? Dem Verpflichteten und dem betreibenden Gläubiger: `besteht`; für andere sagt Satz 1 nichts.
    * @key p83a/t1/satz1 -/
def gelegenheit83a (p : Person83a) : Ausgang :=
  match p with
  | .sonstige => .nichtGeregelt
  | _ => .besteht

/-- **§ 83a Satz 1:** Das Ende der ‚bestimmten Frist‘ (in Tagen) ab der Zustellung der Aufforderung (`Saeumnis55a.fristEnde56`, Verfahrensfrist). Eine Frist von null Tagen ist keine bestimmte Frist: `none`.
    * @key p83a/t1/satz1 -/
def aeusserungsfrist83a (k : Fristkalender) (zustellung : KalenderTag) (tage : Nat) : Option Ende :=
  if tage = 0 then none else some (Saeumnis55a.fristEnde56 .verfahren k zustellung tage)

/-- **§ 83a Satz 2:** Kann das Gericht eine Tagsatzung anberaumen? ‚Über Einwendungen‘: sind Einwendungen erhoben (Tatsache), `besteht` (Befugnis); sonst sagt Satz 2 nichts.
    * @key p83a/t1/satz2 -/
def tagsatzung83a (einwendungenErhoben : Bool) : Ausgang :=
  if einwendungenErhoben then .besteht else .nichtGeregelt

/-- Wie § 83a Satz 3 und 4 zusammen zu lesen sind (Lesart, keine Voreinstellung). -/
inductive Lesart83a where
  /-- Satz 3 knüpft die Anerkennung nur an das Fehlen von Einwendungen; Satz 4 ist eine Ordnungsvorschrift ohne Folge. -/
  | wortlaut
  /-- Die Anerkennung tritt nur ein, wenn sie in der Aufforderung bekanntgegeben ist, wie nach der Rechtsprechung zu § 56 (OGH RS0002078; `Saeumnis55a.zustimmung56`). -/
  | wie56
  deriving DecidableEq, Repr

/-- Die Sicht des § 56, die der Lesart entspricht.
    * Keine Stelle des Gesetzes; Baustein für `anerkennung83a_wie_56`. -/
def sicht83a : Lesart83a → Sicht5b
  | .wortlaut => .wortlaut
  | .wie56 => .rechtsprechung

/-- **§ 83a Satz 3 und 4 (je Lesart):** Wird angenommen, dass die Person die gelegte Rechnung als richtig anerkennt? Nur für die nach Satz 1 Aufgeforderten (sonst und ohne Zustellung der Aufforderung ‚nicht geregelt‘). ‚keine Einwendungen erhoben‘: die Frist ist am Prüftag versäumt, Einwendungen (Tag der Einwendung, keiner: keine) nach dem Fristende zählen nicht (`Saeumnis55a.fristVersaeumt56`). Nach der **Lesart des Wortlauts** dann `besteht`; nach der **Lesart wie § 56** nur, wenn die Rechtsfolge in der Aufforderung bekanntgegeben ist (Tatsache), sonst `ausgeschlossen`. Frist von null Tagen oder Einwendung vor der Zustellung: `none`.
    * @key p83a/t1/satz3
    * @key p83a/t1/satz4 -/
def anerkennung83a (l : Lesart83a) (k : Fristkalender) (p : Person83a) (zustellung : Option KalenderTag) (tage : Nat)
    (einwendung : Option KalenderTag) (angekuendigt : Bool) (heute : KalenderTag) : Option Ausgang :=
  match p, zustellung with
  | .sonstige, _ => some .nichtGeregelt
  | _, none => some .nichtGeregelt
  | _, some z => (Saeumnis55a.fristVersaeumt56 .verfahren k z tage einwendung heute).map fun versaeumt =>
    match l with
    | .wortlaut => folgeWenn versaeumt
    | .wie56 => if angekuendigt then folgeWenn versaeumt else .ausgeschlossen

/-- **§ 83a Satz 3 und 4 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p83a/t1/satz3
    * @key p83a/t1/satz4 -/
def anerkennungBeide83a (k : Fristkalender) (p : Person83a) (zustellung : Option KalenderTag) (tage : Nat)
    (einwendung : Option KalenderTag) (angekuendigt : Bool) (heute : KalenderTag) : Option Ausgang :=
  (anerkennung83a .wortlaut k p zustellung tage einwendung angekuendigt heute).bind fun a =>
    (anerkennung83a .wie56 k p zustellung tage einwendung angekuendigt heute).map (beide5b a)

/-! ## Entscheidung über die Rechnung (§ 83b) -/

/-- **§ 83b Abs 1 Satz 1:** Ist die Rechnung zu genehmigen? ‚wenn nach dem Ergebnis der Prüfung keine Bedenken dagegen bestehen‘ (Wertung): ohne Bedenken `besteht`; mit Bedenken sagt der Satz nichts (kein ‚nur‘).
    * @key p83b/abs1/satz1 -/
def genehmigung83b (bedenken : Wertung) : Ausgang :=
  folgeWenn (Wertung.nicht bedenken)

/-- **§ 83b Abs 1 Satz 2:** Kann das Gericht dem Verwalter Aufträge erteilen? ‚In der Entscheidung‘ über die Rechnung: `besteht` (Befugnis); außerhalb der Entscheidung sagt Satz 2 nichts (dort § 84 Abs 1 Satz 2, `mittel84`).
    * @key p83b/abs1/satz2 -/
def auftrag83b (inDerEntscheidung : Bool) : Ausgang :=
  if inDerEntscheidung then .besteht else .nichtGeregelt

/-- Wer gegen die Entscheidung über die Rechnung Rekurs erhebt (§ 83b Abs 2). -/
inductive Rekurswerber83b where
  /-- Eine nach § 83a Satz 1 zur Äußerung aufgeforderte Person (Verpflichteter oder betreibender Gläubiger). -/
  | aufgefordert
  /-- Der Verwalter, der die Rechnung gelegt hat. -/
  | verwalter
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Welcher Teil der Entscheidung angefochten wird: die Entscheidung über die Rechnung (§ 83b) oder die gemeinsam mit ihr gefällte über die Entlohnung und die Barauslagen (§ 82c Abs 2 Satz 1). -/
inductive Teil83b where
  /-- Die Entscheidung über die Verwaltungsrechnung. -/
  | rechnung
  /-- Die Entscheidung über Entlohnung und Barauslagen. -/
  | entlohnung
  deriving DecidableEq, Repr

/-- Wie weit der Ausschluss des Rekurses nach § 83b Abs 2 reicht (Lesart, keine Voreinstellung). -/
inductive Lesart83b where
  /-- Nur die Entscheidung ‚über die Verwaltungsrechnung‘. -/
  | nurRechnung
  /-- Die ganze gemeinsam gefällte Entscheidung, auch über die Entlohnung. -/
  | ganzeEntscheidung
  deriving DecidableEq, Repr

/-- Wen ‚Den Personen, die keine Einwendungen erhoben haben‘ (§ 83b Abs 2) meint (Lesart, keine Voreinstellung). -/
inductive Kreis83b where
  /-- Wie in § 83a Satz 3 nur die nach § 83a Satz 1 zur Äußerung Aufgeforderten; den Verwalter und andere meint Abs 2 nicht. -/
  | aufgeforderte
  /-- Nach dem Wortlaut jede Person, die keine Einwendungen erhoben hat, auch der Verwalter und andere. -/
  | jedePerson
  deriving DecidableEq, Repr

/-- **§ 83b Abs 2 (je Lesart):** Ist der angefochtene Teil für den Rekurswerber unanfechtbar? Eingabe ist die Wertung, ob er keine Einwendungen erhoben hat; bei den Aufgeforderten ist das wie in § 83a Satz 3 die versäumte Äußerungsfrist (`Saeumnis55a.fristVersaeumt56`, verspätete Einwendungen zählen nicht; siehe `anerkennung83a` und `rekurs83b_nach_83a`). Erfasst sind nach `Kreis83b` nur die Aufgeforderten oder jede Person; erfasst und ohne Einwendungen beim Teil über die Rechnung so unanfechtbar, wie die Wertung ausfällt, beim Teil über die Entlohnung nur nach der Lesart der ganzen Entscheidung (`Lesart83b`); sonst `nein`.
    * @key p83b/abs2 -/
def unanfechtbar83b (kreis : Kreis83b) (l : Lesart83b) (t : Teil83b) (r : Rekurswerber83b) (keineEinwendungen : Wertung) : Wertung :=
  let erfasst : Wertung := match kreis, r with
    | _, .aufgefordert => keineEinwendungen
    | .jedePerson, _ => keineEinwendungen
    | .aufgeforderte, _ => .nein
  match t, l with
  | .rechnung, _ => erfasst
  | .entlohnung, .ganzeEntscheidung => erfasst
  | .entlohnung, .nurRechnung => .nein

/-- **§ 83b Abs 2 mit § 65 Abs 1 (je Sicht und Lesart):** Ist der Rekurs zulässig? Gerechnet mit `Rekurs65.rekurs65`.
    * @key p83b/abs2 -/
def rekurs83b (s : Sicht5b) (kreis : Kreis83b) (l : Lesart83b) (t : Teil83b) (r : Rekurswerber83b) (keineEinwendungen : Wertung)
    (abgesondertVersagt beschwer rechtsschutzinteresse : Wertung) : Ausgang :=
  Rekurs65.rekurs65 s (unanfechtbar83b kreis l t r keineEinwendungen) abgesondertVersagt beschwer rechtsschutzinteresse

/-- **§ 83b Abs 2 (alle Lesarten des Umfangs und des Personenkreises):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p83b/abs2 -/
def rekursBeide83b (s : Sicht5b) (t : Teil83b) (r : Rekurswerber83b) (keineEinwendungen : Wertung)
    (abgesondertVersagt beschwer rechtsschutzinteresse : Wertung) : Ausgang :=
  beide5b
    (beide5b (rekurs83b s .aufgeforderte .nurRechnung t r keineEinwendungen abgesondertVersagt beschwer rechtsschutzinteresse)
      (rekurs83b s .aufgeforderte .ganzeEntscheidung t r keineEinwendungen abgesondertVersagt beschwer rechtsschutzinteresse))
    (beide5b (rekurs83b s .jedePerson .nurRechnung t r keineEinwendungen abgesondertVersagt beschwer rechtsschutzinteresse)
      (rekurs83b s .jedePerson .ganzeEntscheidung t r keineEinwendungen abgesondertVersagt beschwer rechtsschutzinteresse))

/-! ## Erfüllung der Rechnungslegungspflicht (§ 83c) -/

/-- **§ 83c Abs 1:** Ist der Verwalter zur Erfüllung seiner Pflichten zu verhalten? Ist er mit der Rechnungslegung (etwa `saeumig83`) oder mit der Erfüllung der in der Entscheidung über die Rechnung erteilten Aufträge (`auftrag83b`) säumig (Wertung): `besteht` (Pflicht des Gerichts); sonst sagt Abs 1 nichts.
    * @key p83c/abs1 -/
def verhalten83c (saeumig : Wertung) : Ausgang :=
  folgeWenn saeumig

/-- Die Zwangsmittel des § 83c Abs 1. -/
inductive Zwangsmittel83c where
  /-- Geldstrafen. -/
  | geldstrafe
  /-- Abzüge an der zugesprochenen Entlohnung. -/
  | abzug
  /-- Zurückhaltung der zugesprochenen Entlohnung. -/
  | zurueckhaltung
  deriving DecidableEq, Repr

/-- **§ 83c Abs 1:** Steht das Zwangsmittel zur Verfügung? Geldstrafen: `besteht`. Abzüge und Zurückhaltung betreffen ‚die zugesprochene Entlohnung‘ (der zugesprochene Anspruch nach `Taetigkeit81.Anspruch82`; keiner: `none`): ist eine Entlohnung zugesprochen, `besteht`; sonst sagt Abs 1 nichts. Unter den Mitteln wählt das Gericht.
    * @key p83c/abs1 -/
def mittel83c (m : Zwangsmittel83c) (zugesprochen : Option Taetigkeit81.Anspruch82) : Ausgang :=
  match m, zugesprochen with
  | .geldstrafe, _ => .besteht
  | _, some a => if 0 < a.entlohnung then .besteht else .nichtGeregelt
  | _, none => .nichtGeregelt

/-- Worauf nach § 83c Abs 2 Satz 1 eingerechnet wird (Lesart, keine Voreinstellung): ‚auf die ihm zugesprochene Entlohnung oder auf die ihm als Barauslagen gebührende Summe‘ nennt die Umsatzsteuer nicht. -/
inductive Lesart83c where
  /-- Die zugesprochene Entlohnung samt Umsatzsteuer und die Barauslagen (`Taetigkeit81.Anspruch82.gesamt`). -/
  | mitUmsatzsteuer
  /-- Nur die zugesprochene Entlohnung ohne Umsatzsteuer und die Barauslagen. -/
  | ohneUmsatzsteuer
  deriving DecidableEq, Repr

/-- **§ 83c Abs 2 Satz 1 (je Lesart):** Die Summe in Cent, auf die der Ersatz eingerechnet wird: Entlohnung und Barauslagen, nach der einen Lesart samt Umsatzsteuer (`Taetigkeit81.Anspruch82.gesamt`).
    * @key p83c/abs2/satz1 -/
def summe83c (l : Lesart83c) (a : Taetigkeit81.Anspruch82) : Nat :=
  match l with
  | .mitUmsatzsteuer => a.gesamt
  | .ohneUmsatzsteuer => a.entlohnung + a.barauslagen

/-- **§ 83c Abs 2 Satz 1 (je Lesart):** Der Teil des rechtskräftig auferlegten Ersatzes (in Cent), der durch Einrechnung hereinzubringen ist: so viel, wie die Summe nach `summe83c` deckt.
    * @key p83c/abs2/satz1 -/
def einrechnung83c (l : Lesart83c) (ersatz : Nat) (a : Taetigkeit81.Anspruch82) : Nat :=
  min ersatz (summe83c l a)

/-- **§ 83c Abs 2 Satz 1 (je Lesart):** Der Teil des Ersatzes, der durch Exekution auf das Vermögen des Verwalters hereinzubringen ist: was die Einrechnung nicht deckt (‚falls dies aber unausführbar wäre oder nicht vollen Erfolg hätte‘).
    * @key p83c/abs2/satz1 -/
def exekution83c (l : Lesart83c) (ersatz : Nat) (a : Taetigkeit81.Anspruch82) : Nat :=
  ersatz - summe83c l a

/-- **§ 83c Abs 2 Satz 2:** Hat das Exekutionsgericht die Hereinbringung von Amts wegen zwangsweise durchzusetzen? Für ‚rechtskräftig auferlegte Ersätze‘ (Tatsache): `besteht`; sonst sagt Abs 2 nichts.
    * @key p83c/abs2/satz1
    * @key p83c/abs2/satz2 -/
def vonAmtsWegen83c (rechtskraeftigAuferlegt : Bool) : Ausgang :=
  if rechtskraeftigAuferlegt then .besteht else .nichtGeregelt

/-! ## Überwachung (§ 84) -/

/-- **§ 84 Abs 1 Satz 1 mit § 79 Abs 4:** Hat das Exekutionsgericht die Tätigkeit zu überwachen? Beim Verwalter `besteht`; beim Zwangsverwalter, soweit das Gesetz nichts anderes anordnet (`Verwalter79.fuerArt79`).
    * @key p84/abs1/satz1 -/
def ueberwachung84 (art : Verwalter79.Art79) (gesetzOrdnetAnderesAn : Wertung) : Ausgang :=
  Verwalter79.fuerArt79 art gesetzOrdnetAnderesAn .besteht

/-- Die Mittel der Überwachung (§ 84 Abs 1 Satz 2). -/
inductive Mittel84 where
  /-- Schriftliche oder mündliche Weisungen erteilen. -/
  | weisung
  /-- Berichte und Aufklärungen einholen. -/
  | bericht
  /-- Rechnungen oder sonstige Schriftstücke einsehen. -/
  | einsicht
  /-- Erhebungen vornehmen. -/
  | erhebung
  deriving DecidableEq, Repr

/-- **§ 84 Abs 1 Satz 2:** Kann das Gericht das Mittel einsetzen? Weisungen (schriftlich oder mündlich), Berichte, Aufklärungen und Einsicht: `besteht` (Befugnis); Erhebungen, soweit sie ‚erforderlich‘ sind (Wertung): dann `besteht`, sonst sagt Satz 2 nichts.
    * @key p84/abs1/satz2 -/
def mittel84 (m : Mittel84) (erforderlich : Wertung) : Ausgang :=
  match m with
  | .erhebung => folgeWenn erforderlich
  | _ => .besteht

/-- **§ 84 Abs 2:** Hat der Verwalter eine Obliegenheit versäumt? Besteht sie nach einer Bestimmung (deren Ausgang, etwa `Versteigerung84a.pflicht87a` oder `pflicht83`), versäumt, wenn er ihr nicht oder nicht rechtzeitig nachkommt (Verneinung der Wertung, ob sie erfüllt ist); besteht sie nicht oder ist die Eingabe unmöglich, `nein`; ist sie offen, `offen`, außer sie ist erfüllt.
    * @key p84/abs2 -/
def obliegenheit84 (pflicht : Option Ausgang) (erfuellt : Wertung) : Wertung :=
  match pflicht with
  | some .besteht => Wertung.nicht erfuellt
  | some .offen => Wertung.und .offen (Wertung.nicht erfuellt)
  | _ => .nein

/-- **§ 84 Abs 2:** Kann das Gericht den Verwalter durch Geldstrafen anhalten? Kommt er seinen Obliegenheiten nicht oder nicht rechtzeitig nach (Wertung, etwa `obliegenheit84`): `besteht` (Befugnis); sonst sagt Abs 2 nichts.
    * @key p84/abs2 -/
def geldstrafe84 (versaeumt : Wertung) : Ausgang :=
  folgeWenn versaeumt

/-- **§ 84 Abs 2:** Kann das Gericht zur Besorgung einzelner Geschäfte einen besonderen Verwalter bestellen? Bei versäumter Obliegenheit ‚in dringenden Fällen‘ (je eine Wertung, Kleene-‚und‘): `besteht` (Befugnis); sonst sagt Abs 2 nichts.
    * @key p84/abs2 -/
def besondererVerwalter84 (versaeumt dringend : Wertung) : Ausgang :=
  folgeWenn (Wertung.und versaeumt dringend)

/-- **§ 84 Abs 2:** Trägt der Verwalter Kosten und Gefahr der Geschäfte des besonderen Verwalters? Ist einer bestellt (Tatsache), ‚auf seine Kosten und Gefahr‘: `besteht`; sonst sagt Abs 2 nichts.
    * @key p84/abs2 -/
def kostenGefahr84 (besondererBestellt : Bool) : Ausgang :=
  if besondererBestellt then .besteht else .nichtGeregelt

/-- Wie hoch die Geldstrafe des § 83c Abs 1 und des § 84 Abs 2 sein darf, die keine Grenze nennen (Lesart, keine Voreinstellung). -/
inductive LesartGeldstrafe84 where
  /-- Die EO nennt keine Grenze; es gibt keine. -/
  | ohneGrenze
  /-- Die Grenze der Ordnungsstrafe nach § 220 Abs 1 ZPO gilt sinngemäß (§ 78). -/
  | wie220
  deriving DecidableEq, Repr

/-- **§ 83c Abs 1 und § 84 Abs 2 (je Lesart):** Ist eine Geldstrafe in der gegebenen Höhe (in Cent) zulässig? Ohne Grenze `besteht`; nach § 220 Abs 1 ZPO mit § 78 (`Kosten74.sinngemaess78`, die EO ordnet keine Höhe an) bis 2 000 Euro `besteht`, darüber `ausgeschlossen`. Null Cent ist keine Geldstrafe: `none`.
    * @key p83c/abs1
    * @key p84/abs2 -/
def hoehe84 (l : LesartGeldstrafe84) (betragCent : Nat) : Option Ausgang :=
  if betragCent = 0 then none
  else some (match l with
    | .ohneGrenze => .besteht
    | .wie220 => Kosten74.sinngemaess78 .sonstige .nein (ZPO.Strafen220.ordnungsstrafeZulaessig betragCent))

/-- **§ 83c Abs 1 und § 84 Abs 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p83c/abs1
    * @key p84/abs2 -/
def hoeheBeide84 (betragCent : Nat) : Option Ausgang :=
  (hoehe84 .ohneGrenze betragCent).bind fun a => (hoehe84 .wie220 betragCent).map (beide5b a)

/-- Wer sich beim Exekutionsgericht über den Verwalter beschwert (§ 84 Abs 3). -/
inductive Beschwerdefuehrer84 where
  /-- Ein beteiligter Gläubiger. -/
  | beteiligterGlaeubiger
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Ein Miteigentümer des verwalteten Vermögensobjekts. -/
  | miteigentuemer
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 84 Abs 3:** Hat das Exekutionsgericht über die Beschwerde gegen einzelne Maßnahmen oder das Verhalten des Verwalters zu entscheiden? Bei den genannten Beschwerdeführern `besteht`; für andere sagt Abs 3 nichts.
    * @key p84/abs3 -/
def beschwerde84 (b : Beschwerdefuehrer84) : Ausgang :=
  match b with
  | .sonstiger => .nichtGeregelt
  | _ => .besteht

/-- Wer vor der Entscheidung über die Beschwerde einzuvernehmen ist (§ 84 Abs 3). -/
inductive Anzuhoeren84 where
  /-- Der Verwalter. -/
  | verwalter
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 84 Abs 3:** Ist die Person vor der Entscheidung über die Beschwerde einzuvernehmen? Der Verwalter stets (`besteht`); eine andere Person, wenn die Entscheidung für sie ‚von Belang‘ ist (Wertung), sonst sagt Abs 3 nichts.
    * @key p84/abs3 -/
def einvernehmung84 (p : Anzuhoeren84) (vonBelang : Wertung) : Ausgang :=
  match p with
  | .verwalter => .besteht
  | .andere => folgeWenn vonBelang

/-! ## Sätze -/

/-- Ein Verwalter, bestellt am 10. April 2025 (erstes Rechnungsjahr bis 30. April 2026, wenn der Bezugstag im April liegt). -/
def verwalterApril : Verwalter79.Verwalter79 := ⟨.natuerlichePerson, kt 2025 4 10⟩

/-- Ein Verwalter, bestellt am 20. Oktober 2025 (erstes Rechnungsjahr bis 31. Oktober 2026). -/
def verwalterOktober : Verwalter79.Verwalter79 := ⟨.juristischePerson, kt 2025 10 20⟩

/-- Ein Verwalter, bestellt am 29. Februar 2028. -/
def verwalterSchalttag : Verwalter79.Verwalter79 := ⟨.natuerlichePerson, kt 2028 2 29⟩

/-- **§ 83 Abs 1 Satz 2:** Bezugstag 10. April 2025: das erste Rechnungsjahr endet am 30. April 2026, das zweite am 30. April 2027; Bezugstag 20. Oktober 2025: am 31. Oktober 2026. Bezugstag 29. Februar 2028: am 28. Februar 2029, das vierte am 29. Februar 2032. Bestellung am 10. April 2025, Zustellung am 5. Mai 2025: nach der Lesart der Bestellung endet das erste Rechnungsjahr am 30. April 2026, nach der Lesart der Zustellung am 31. Mai 2026. Eine Zustellung am Tag des Beschlusses ist möglich, eine davor nicht. -/
theorem rechnungsjahr83_beispiele :
    (rechnungsjahrEnde83 (kt 2025 4 10) 0).val = ⟨2026, 4, 30⟩ ∧ (rechnungsjahrEnde83 (kt 2025 4 10) 1).val = ⟨2027, 4, 30⟩ ∧
    (rechnungsjahrEnde83 (kt 2025 10 20) 0).val = ⟨2026, 10, 31⟩ ∧
    (rechnungsjahrEnde83 (kt 2028 2 29) 0).val = ⟨2029, 2, 28⟩ ∧ (rechnungsjahrEnde83 (kt 2028 2 29) 3).val = ⟨2032, 2, 29⟩ ∧
    (bezugstag83 .bestellung verwalterApril (kt 2025 5 5)).map (fun t => (rechnungsjahrEnde83 t 0).val) = some ⟨2026, 4, 30⟩ ∧
    (bezugstag83 .zustellung verwalterApril (kt 2025 5 5)).map (fun t => (rechnungsjahrEnde83 t 0).val) = some ⟨2026, 5, 31⟩ ∧
    (bezugstag83 .zustellung verwalterApril (kt 2025 4 10)).map (·.val) = some ⟨2025, 4, 10⟩ ∧
    bezugstag83 .bestellung verwalterApril (kt 2025 4 9) = none := by
  decide

/-- **§ 83 Abs 1 Satz 2 und 3:** Hat die Verwaltung kürzer als ein Jahr gedauert, endet sie vor dem Ende jedes Rechnungsjahres (für alle Bezugstage ab 2000, also nach beiden Lesarten): Satz 3 schließt nur Berichte über Rechnungsjahre aus, die nach Satz 2 ohnehin nicht abgeschlossen sind; er stellt klar, dass dann nur nach Schluss zu berichten ist. -/
theorem kuerzer83_vor_rechnungsjahr (t s : KalenderTag) (n : Nat)
    (h2000 : 2000 ≤ t.val.jahr) (h : kuerzerAlsJahr83 t s = true) :
    s.val.toTag < (rechnungsjahrEnde83 t n).val.toTag := by
  have hb := t.property
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hb
  obtain ⟨⟨⟨h1, h2⟩, _⟩, _⟩ := hb
  simp only [kuerzerAlsJahr83, decide_eq_true_eq] at h
  have hj : (t.val.monat - 1 + 12 * 1) / 12 = 1 := by omega
  have hm : (t.val.monat - 1 + 12 * 1) % 12 + 1 = t.val.monat := by omega
  have e1 : (t.val.plusJahre 1).toTag ≤ (endeDatum83 t.val 0).toTag := by
    simp only [Datum.plusJahre, Datum.plusMonate, hj, hm, Datum.toTag, endeDatum83, Nat.add_zero]
    have := Nat.min_le_right t.val.tag (Datum.tageImMonat (t.val.jahr + 1) t.val.monat)
    omega
  have e2 : (endeDatum83 t.val 0).toTag ≤ (endeDatum83 t.val n).toTag := by
    rcases Nat.eq_zero_or_pos n with hn | hn
    · subst hn; exact Nat.le_refl _
    · apply Nat.le_of_lt
      apply Datum.toTag_lt _ _ (endeDatum83_gueltig t 0) (endeDatum83_gueltig t n)
      · simp only [endeDatum83]; omega
      · apply Datum.lt_of_monatsindex <;> simp only [endeDatum83] <;> omega
  show s.val.toTag < (endeDatum83 t.val n).toTag
  omega

/-- **§ 83 Abs 1 (Bestellung am 10. April 2025, zugestellt am 14. April, Lesart der Bestellung):** Läuft die Verwaltung, ist nach dem ersten Rechnungsjahr zu berichten. Schluss am 1. März 2026 (kürzer als ein Jahr): kein Bericht über das Rechnungsjahr, nur nach Schluss. Schluss am 20. April 2026 (länger als ein Jahr, vor dem Ende des Rechnungsjahres): das Rechnungsjahr schließt nicht ab. Schluss am 30. April 2026: beides. Ordnet das Gericht anderes an, gilt die Anordnung. Schluss oder Zustellung vor der Bestellung: unmöglich. Bestellung am 20. Oktober 2025: Schluss am 19. Oktober 2026 ist kürzer als ein Jahr, am 20. nicht. Bestellung am 29. Februar 2028: das Jahr endet am 28. Februar 2029. -/
theorem pflicht83_beispiele :
    pflicht83 .bestellung verwalterApril (kt 2025 4 14) false none (.rechnungsjahr 0) = some .besteht ∧
    pflicht83 .bestellung verwalterApril (kt 2025 4 14) false none .schluss = some .nichtGeregelt ∧
    pflicht83 .bestellung verwalterApril (kt 2025 4 14) false (some (kt 2026 3 1)) (.rechnungsjahr 0) = some .ausgeschlossen ∧
    pflicht83 .bestellung verwalterApril (kt 2025 4 14) false (some (kt 2026 3 1)) .schluss = some .besteht ∧
    pflicht83 .bestellung verwalterApril (kt 2025 4 14) false (some (kt 2026 4 20)) (.rechnungsjahr 0) = some .nichtGeregelt ∧
    pflicht83 .bestellung verwalterApril (kt 2025 4 14) false (some (kt 2026 4 30)) (.rechnungsjahr 0) = some .besteht ∧
    pflicht83 .bestellung verwalterApril (kt 2025 4 14) false (some (kt 2026 4 30)) .schluss = some .besteht ∧
    pflicht83 .bestellung verwalterApril (kt 2025 4 14) true none (.rechnungsjahr 0) = some .nichtGeregelt ∧
    pflicht83 .bestellung verwalterApril (kt 2025 4 14) true (some (kt 2026 3 1)) .schluss = some .nichtGeregelt ∧
    pflicht83 .bestellung verwalterApril (kt 2025 4 14) false (some (kt 2025 4 9)) .schluss = none ∧
    pflicht83 .bestellung verwalterApril (kt 2025 4 14) false (some (kt 2025 4 10)) .schluss = some .besteht ∧
    pflicht83 .bestellung verwalterApril (kt 2025 4 9) false none (.rechnungsjahr 0) = none ∧
    pflicht83 .bestellung verwalterOktober (kt 2025 10 20) false (some (kt 2026 10 19)) (.rechnungsjahr 0) = some .ausgeschlossen ∧
    pflicht83 .bestellung verwalterOktober (kt 2025 10 20) false (some (kt 2026 10 20)) (.rechnungsjahr 0) = some .nichtGeregelt ∧
    pflicht83 .bestellung verwalterSchalttag (kt 2028 3 2) false (some (kt 2028 2 28)) .schluss = none ∧
    pflicht83 .bestellung verwalterSchalttag (kt 2028 3 2) false (some (kt 2029 2 27)) (.rechnungsjahr 0) = some .ausgeschlossen ∧
    pflicht83 .bestellung verwalterSchalttag (kt 2028 3 2) false (some (kt 2029 2 28)) (.rechnungsjahr 0) = some .besteht := by
  decide

/-- **§ 83 Abs 1 (Bezugstag, beide Lesarten; Bestellung am 10. April 2025, Zustellung am 5. Mai 2025):** Schluss am 15. Mai 2026: nach der Lesart der Bestellung ist über das erste Rechnungsjahr (bis 30. April) zu berichten, nach der Lesart der Zustellung schließt es erst am 31. Mai ab (beide: `offen`). Schluss am 4. Mai 2026: nach der Zustellung kürzer als ein Jahr, nur nach Schluss zu berichten (beide: `offen`); der Bericht nach Schluss ist nach beiden Lesarten zu erstatten. Bei laufender Verwaltung stimmen beide überein; eine Zustellung vor der Bestellung ist unmöglich. -/
theorem pflicht83_lesarten :
    pflicht83 .bestellung verwalterApril (kt 2025 5 5) false (some (kt 2026 5 15)) (.rechnungsjahr 0) = some .besteht ∧
    pflicht83 .zustellung verwalterApril (kt 2025 5 5) false (some (kt 2026 5 15)) (.rechnungsjahr 0) = some .nichtGeregelt ∧
    pflichtBeide83 verwalterApril (kt 2025 5 5) false (some (kt 2026 5 15)) (.rechnungsjahr 0) = some .offen ∧
    pflicht83 .zustellung verwalterApril (kt 2025 5 5) false (some (kt 2026 5 4)) (.rechnungsjahr 0) = some .ausgeschlossen ∧
    pflicht83 .zustellung verwalterApril (kt 2025 5 5) false (some (kt 2026 5 5)) (.rechnungsjahr 0) = some .nichtGeregelt ∧
    pflichtBeide83 verwalterApril (kt 2025 5 5) false (some (kt 2026 5 4)) (.rechnungsjahr 0) = some .offen ∧
    pflichtBeide83 verwalterApril (kt 2025 5 5) false (some (kt 2026 5 4)) .schluss = some .besteht ∧
    pflicht83 .zustellung verwalterApril (kt 2025 5 5) false (some (kt 2025 4 20)) (.rechnungsjahr 0) = some .ausgeschlossen ∧
    pflichtBeide83 verwalterApril (kt 2025 5 5) false none (.rechnungsjahr 0) = some .besteht ∧
    pflichtBeide83 verwalterApril (kt 2025 4 9) false none (.rechnungsjahr 0) = none := by
  decide

/-- **§ 83 Abs 1 Satz 1 (Fristende an einem Feiertag und an einem Samstag):** Das erste Rechnungsjahr endet am 30. April 2026; 14 Tage danach ist der 14. Mai 2026, Christi Himmelfahrt: das Ende rückt auf den 15. Mai. Am 14. und 15. Mai ist der Verwalter nicht säumig, am 16. säumig. Endet es am 31. Oktober 2026, fällt der 14. Tag auf Samstag, den 14. November: Ende am Montag, dem 16. November. -/
theorem frist83_feiertag :
    fristEnde83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) none (.rechnungsjahr 0) =
      some (.am (kt 2026 5 15).val.toTag) ∧
    fristEnde83 kalender2026 .bestellung verwalterOktober (kt 2025 10 20) none (.rechnungsjahr 0) =
      some (.am (kt 2026 11 16).val.toTag) ∧
    saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) false none (.rechnungsjahr 0) none .ja (kt 2026 5 14) = some .nein ∧
    saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) false none (.rechnungsjahr 0) none .ja (kt 2026 5 15) = some .nein ∧
    saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) false none (.rechnungsjahr 0) none .ja (kt 2026 5 16) = some .ja ∧
    saeumig83 kalender2026 .bestellung verwalterOktober (kt 2025 10 20) false none (.rechnungsjahr 0) none .ja (kt 2026 11 16) = some .nein ∧
    saeumig83 kalender2026 .bestellung verwalterOktober (kt 2025 10 20) false none (.rechnungsjahr 0) none .ja (kt 2026 11 17) = some .ja := by
  decide

/-- **§ 83 Abs 1 Satz 1, Ende an einem Werktag:** Bestellung am 10. Juni 2025: das erste Rechnungsjahr endet am 30. Juni 2026, die Frist am Dienstag, 14. Juli; säumig ab 15. Juli. Bindet die Länge der Frist. -/
theorem frist83_werktag :
    fristEnde83 kalender2026 .bestellung ⟨.natuerlichePerson, kt 2025 6 10⟩ (kt 2025 6 12) none (.rechnungsjahr 0) =
      some (.am (kt 2026 7 14).val.toTag) ∧
    saeumig83 kalender2026 .bestellung ⟨.natuerlichePerson, kt 2025 6 10⟩ (kt 2025 6 12) false none (.rechnungsjahr 0) none .ja (kt 2026 7 14) = some .nein ∧
    saeumig83 kalender2026 .bestellung ⟨.natuerlichePerson, kt 2025 6 10⟩ (kt 2025 6 12) false none (.rechnungsjahr 0) none .ja (kt 2026 7 15) = some .ja := by
  decide

/-- **§ 83a Satz 1, Ende an einem Feiertag:** Aufforderung zugestellt am 24. 11. 2026, bestimmte Frist von 14 Tagen: Das Ende rückt vom Feiertag 8. 12. auf den 9. 12. -/
theorem aeusserungsfrist83a_feiertag :
    aeusserungsfrist83a kalender2026 (kt 2026 11 24) 14 = some (.am (kt 2026 12 9).val.toTag) := by
  decide

/-- **§ 83 Abs 1 und § 83a, Ende am Karfreitag:** Schluss der Verwaltung oder Zustellung der Aufforderung am 20. 3. 2026: vierzehn Tage enden rechnerisch am Karfreitag, 3. 4. 2026, als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. Am 7. 4. ist der Verwalter nicht säumig und die Rechnung nicht anerkannt. -/
theorem fristen83_83a_karfreitag :
    fristEnde83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) (some (kt 2026 3 20)) .schluss = some (.am (kt 2026 4 7).val.toTag) ∧
    saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) false (some (kt 2026 3 20)) .schluss none .ja (kt 2026 4 7) = some .nein ∧
    aeusserungsfrist83a kalender2026 (kt 2026 3 20) 14 = some (.am (kt 2026 4 7).val.toTag) ∧
    anerkennung83a .wortlaut kalender2026 .verpflichteter (some (kt 2026 3 20)) 14 none false (kt 2026 4 7) = some .nichtGeregelt := by
  decide +kernel

/-- **§ 83 Abs 1 Satz 1 (beide Lesarten des Bezugstags; Bestellung am 10. April 2025, Zustellung am 5. Mai 2025):** Nach der Lesart der Zustellung endet das erste Rechnungsjahr am Sonntag, 31. Mai 2026, die Frist rechnerisch am Sonntag, 14. Juni, verschoben auf Montag, 15. Juni. Ohne Rechnung ist der Verwalter am 20. Mai nach der Lesart der Bestellung säumig, nach der der Zustellung nicht (beide: `offen`); am 16. Juni nach beiden. -/
theorem frist83_lesarten :
    fristEnde83 kalender2026 .zustellung verwalterApril (kt 2025 5 5) none (.rechnungsjahr 0) =
      some (.am (kt 2026 6 15).val.toTag) ∧
    saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 5 5) false none (.rechnungsjahr 0) none .ja (kt 2026 5 20) = some .ja ∧
    saeumig83 kalender2026 .zustellung verwalterApril (kt 2025 5 5) false none (.rechnungsjahr 0) none .ja (kt 2026 5 20) = some .nein ∧
    saeumigBeide83 kalender2026 verwalterApril (kt 2025 5 5) false none (.rechnungsjahr 0) none .ja (kt 2026 5 20) = some .offen ∧
    saeumigBeide83 kalender2026 verwalterApril (kt 2025 5 5) false none (.rechnungsjahr 0) none .ja (kt 2026 6 16) = some .ja ∧
    saeumigBeide83 kalender2026 verwalterApril (kt 2025 4 9) false none (.rechnungsjahr 0) none .ja (kt 2026 6 16) = none := by
  decide

/-- **§ 83 Abs 1 und 2 (Bestellung am 10. April 2025, Lesart der Bestellung, am 20. Mai 2026):** Am 15. Mai mit den nötigen Belegen überreicht: nicht säumig; ohne sie: säumig; ob sie reichen, offen: offen. Am 20. April (vor dem Abschluss) überreicht: säumig; am 30. April (Tag des Abschlusses) oder am 20. Mai selbst überreicht: nicht säumig. Erst am 21. Mai überreicht: am 20. säumig. Ordnet das Gericht anderes an: nicht säumig. Kürzer als ein Jahr: über das Rechnungsjahr nicht säumig. -/
theorem saeumig83_beispiele :
    saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) false none (.rechnungsjahr 0) (some (kt 2026 5 15)) .ja (kt 2026 5 20) = some .nein ∧
    saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) false none (.rechnungsjahr 0) (some (kt 2026 5 15)) .nein (kt 2026 5 20) = some .ja ∧
    saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) false none (.rechnungsjahr 0) (some (kt 2026 5 15)) .offen (kt 2026 5 20) = some .offen ∧
    saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) false none (.rechnungsjahr 0) (some (kt 2026 4 20)) .ja (kt 2026 5 20) = some .ja ∧
    saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) false none (.rechnungsjahr 0) (some (kt 2026 4 30)) .ja (kt 2026 5 20) = some .nein ∧
    saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) false none (.rechnungsjahr 0) (some (kt 2026 5 20)) .ja (kt 2026 5 20) = some .nein ∧
    saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) false none (.rechnungsjahr 0) (some (kt 2026 5 21)) .ja (kt 2026 5 20) = some .ja ∧
    saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) true none (.rechnungsjahr 0) none .ja (kt 2026 5 20) = some .nein ∧
    saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) false (some (kt 2026 3 1)) (.rechnungsjahr 0) none .ja (kt 2026 5 20) = some .nein ∧
    saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) false (some (kt 2026 3 1)) .schluss none .ja (kt 2026 3 17) = some .ja ∧
    saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) false (some (kt 2025 3 1)) .schluss none .ja (kt 2026 3 17) = none ∧
    rechnungslegung83 false .ja = .nein := by
  decide

/-- **§ 83 Abs 1 mit § 79 Abs 4 (Umfangssatz für den Verweis):** Für den Zwangsverwalter gilt die Pflicht wie für den Verwalter, wenn das Gesetz nichts anderes anordnet (für alle Eingaben und beide Lesarten des Bezugstags); ordnet es anderes an, sagt § 83 nichts; ist das offen, bleibt die Pflicht offen, eine nicht bestehende Pflicht bleibt ‚nicht geregelt‘. -/
theorem pflichtArt83_zwangsverwalter (b : Verwalter79.Bezug80b) (v : Verwalter79.Verwalter79) (z : KalenderTag) (g : Bool)
    (s : Option KalenderTag) (a : Anlass83) :
    pflichtArt83 .zwangsverwalter .nein b v z g s a = pflicht83 b v z g s a ∧
    pflichtArt83 .zwangsverwalter .ja .bestellung verwalterApril (kt 2025 4 14) false none (.rechnungsjahr 0) = some .nichtGeregelt ∧
    pflichtArt83 .zwangsverwalter .offen .bestellung verwalterApril (kt 2025 4 14) false none (.rechnungsjahr 0) = some .offen ∧
    pflichtArt83 .zwangsverwalter .offen .bestellung verwalterApril (kt 2025 4 14) true none (.rechnungsjahr 0) = some .nichtGeregelt := by
  refine ⟨?_, by decide, by decide, by decide⟩
  simp only [pflichtArt83]
  cases pflicht83 b v z g s a <;> rfl

/-- **§ 83a Satz 3 und 4 mit § 56:** Die Anerkennung rechnet für die Aufgeforderten wie die Zustimmung des Säumigen nach § 56 Abs 2 und 3 (`Saeumnis55a.zustimmung56`, Antrag einer Partei, gehörig aufgefordert, das Gesetz bestimmt nichts anderes), die Lesart des Wortlauts wie dessen Wortlaut, die Lesart wie § 56 wie dessen Rechtsprechung (für alle Eingaben). -/
theorem anerkennung83a_wie_56 (l : Lesart83a) (k : Fristkalender) (p : Person83a) (hp : p ≠ .sonstige) (z : KalenderTag) (tage : Nat)
    (e : Option KalenderTag) (ang : Bool) (heute : KalenderTag) :
    anerkennung83a l k p (some z) tage e ang heute =
      (Saeumnis55a.fristVersaeumt56 .verfahren k z tage e heute).map
        (fun w => Saeumnis55a.zustimmung56 (sicht83a l) .antragEinerPartei true w false ang) := by
  cases p with
  | sonstige => exact absurd rfl hp
  | verpflichteter =>
    cases l <;> cases ang <;> simp [anerkennung83a, sicht83a, Saeumnis55a.zustimmung56]
  | betreibenderGlaeubiger =>
    cases l <;> cases ang <;> simp [anerkennung83a, sicht83a, Saeumnis55a.zustimmung56]

/-- **§ 83a (Aufforderung am 4. Mai 2026 zugestellt, Frist 14 Tage, Ende Montag, 18. Mai):** Ohne Einwendungen am 1. Juni: mit Bekanntgabe der Rechtsfolge gilt die Rechnung nach beiden Lesarten als anerkannt, ohne sie nur nach dem Wortlaut (beide Lesarten: `offen`). Einwendungen am 10. Mai: keine Anerkennung (‚nicht geregelt‘), Tagsatzung möglich; Einwendungen erst am 20. Mai zählen nicht. Am 18. Mai ist die Frist nicht versäumt. Frist von null Tagen: keine. -/
theorem anerkennung83a_beispiele :
    anerkennungBeide83a kalender2026 .verpflichteter (some (kt 2026 5 4)) 14 none true (kt 2026 6 1) = some .besteht ∧
    anerkennung83a .wortlaut kalender2026 .verpflichteter (some (kt 2026 5 4)) 14 none false (kt 2026 6 1) = some .besteht ∧
    anerkennung83a .wie56 kalender2026 .verpflichteter (some (kt 2026 5 4)) 14 none false (kt 2026 6 1) = some .ausgeschlossen ∧
    anerkennungBeide83a kalender2026 .verpflichteter (some (kt 2026 5 4)) 14 none false (kt 2026 6 1) = some .offen ∧
    anerkennungBeide83a kalender2026 .betreibenderGlaeubiger (some (kt 2026 5 4)) 14 (some (kt 2026 5 10)) true (kt 2026 6 1) =
      some .nichtGeregelt ∧
    anerkennungBeide83a kalender2026 .betreibenderGlaeubiger (some (kt 2026 5 4)) 14 (some (kt 2026 5 20)) true (kt 2026 6 1) =
      some .besteht ∧
    anerkennungBeide83a kalender2026 .verpflichteter (some (kt 2026 5 4)) 14 none true (kt 2026 5 18) = some .nichtGeregelt ∧
    anerkennungBeide83a kalender2026 .sonstige (some (kt 2026 5 4)) 14 none true (kt 2026 6 1) = some .nichtGeregelt ∧
    anerkennungBeide83a kalender2026 .verpflichteter none 14 none true (kt 2026 6 1) = some .nichtGeregelt ∧
    anerkennungBeide83a kalender2026 .verpflichteter (some (kt 2026 5 4)) 0 none true (kt 2026 6 1) = none ∧
    aeusserungsfrist83a kalender2026 (kt 2026 5 4) 14 = some (.am (kt 2026 5 18).val.toTag) ∧
    aeusserungsfrist83a kalender2026 (kt 2026 5 4) 0 = none ∧
    tagsatzung83a true = .besteht ∧ tagsatzung83a false = .nichtGeregelt := by
  decide

/-- **§ 83a Satz 1 und § 82c Abs 2 Satz 1 (Beispiel):** Der Verpflichtete und der betreibende Gläubiger können sich zur Rechnung äußern und sind vor der gemeinsam gefällten Entscheidung über die Entlohnung einzuvernehmen; für andere sagen beide Bestimmungen nichts. -/
theorem aeusserung83a_wie_82c :
    gelegenheit83a .verpflichteter = Taetigkeit81.einvernahme82c .verpflichteter ∧
    gelegenheit83a .betreibenderGlaeubiger = Taetigkeit81.einvernahme82c .betreibenderGlaeubiger ∧
    gelegenheit83a .sonstige = Taetigkeit81.einvernahme82c .anderer ∧ gelegenheit83a .verpflichteter = .besteht ∧
    gelegenheit83a .sonstige = .nichtGeregelt := by
  decide

/-- **§ 83b Abs 2 mit § 65 Abs 1:** Eine aufgeforderte Person, die keine Einwendungen erhoben hat, kann die Entscheidung über die Rechnung nicht anfechten (für jede Sicht, beide Lesarten des Personenkreises und des Umfangs und alle übrigen Wertungen). -/
theorem rekurs83b_ohne_einwendungen (s : Sicht5b) (kreis : Kreis83b) (l : Lesart83b) (a b r : Wertung) :
    rekurs83b s kreis l .rechnung .aufgefordert .ja a b r = .ausgeschlossen := by
  cases s <;> cases kreis <;> cases l <;> cases a <;> cases b <;> cases r <;> rfl

/-- **§ 83b Abs 2 mit § 83a Satz 3:** Wer nach § 83a (Lesart des Wortlauts) als anerkennend gilt, dem steht der Rekurs gegen die Entscheidung über die Rechnung nicht zu, wenn man die fehlenden Einwendungen wie dort rechnet: mit derselben Frist und ohne die verspäteten (`Saeumnis55a.fristVersaeumt56`; für alle Eingaben, Sichten und Lesarten). -/
theorem rekurs83b_nach_83a (s : Sicht5b) (kreis : Kreis83b) (l : Lesart83b) (k : Fristkalender) (p : Person83a) (z : KalenderTag)
    (tage : Nat) (e : Option KalenderTag) (ang : Bool) (heute : KalenderTag) (a b r : Wertung)
    (h : anerkennung83a .wortlaut k p (some z) tage e ang heute = some .besteht) :
    (Saeumnis55a.fristVersaeumt56 .verfahren k z tage e heute).map (fun w => rekurs83b s kreis l .rechnung .aufgefordert w a b r) =
      some .ausgeschlossen := by
  cases p with
  | sonstige => simp [anerkennung83a] at h
  | verpflichteter | betreibenderGlaeubiger =>
    simp only [anerkennung83a] at h
    cases hf : Saeumnis55a.fristVersaeumt56 .verfahren k z tage e heute with
    | none => simp [hf] at h
    | some w =>
      rw [hf] at h
      cases w with
      | ja => exact congrArg some (rekurs83b_ohne_einwendungen s kreis l a b r)
      | nein => simp [folgeWenn] at h
      | offen => simp [folgeWenn] at h

/-- **§ 83b Abs 2 und § 82c (Wortlautsicht des § 65, nichts sonst ausgeschlossen):** Aufgefordert und ohne Einwendungen: gegen die Rechnung kein Rekurs, gegen die gemeinsam gefällte Entscheidung über die Entlohnung je nach Lesart (`offen`); mit Einwendungen Rekurs zulässig, ist das offen, offen. Der Verwalter und andere ohne Einwendungen: nach der Lesart der Aufgeforderten zulässig, nach dem Wortlaut nicht (`offen`), beim Teil über die Entlohnung nur nach dem Wortlaut und der Lesart der ganzen Entscheidung nicht (`offen`); mit Einwendungen zulässig. -/
theorem rekurs83b_beispiele :
    rekursBeide83b .wortlaut .rechnung .aufgefordert .ja .nein .ja .ja = .ausgeschlossen ∧
    rekurs83b .wortlaut .aufgeforderte .nurRechnung .entlohnung .aufgefordert .ja .nein .ja .ja = .besteht ∧
    rekurs83b .wortlaut .aufgeforderte .ganzeEntscheidung .entlohnung .aufgefordert .ja .nein .ja .ja = .ausgeschlossen ∧
    rekursBeide83b .wortlaut .entlohnung .aufgefordert .ja .nein .ja .ja = .offen ∧
    rekursBeide83b .wortlaut .rechnung .aufgefordert .nein .nein .ja .ja = .besteht ∧
    rekursBeide83b .wortlaut .rechnung .aufgefordert .offen .nein .ja .ja = .offen ∧
    rekurs83b .wortlaut .aufgeforderte .nurRechnung .rechnung .verwalter .ja .nein .ja .ja = .besteht ∧
    rekurs83b .wortlaut .jedePerson .nurRechnung .rechnung .verwalter .ja .nein .ja .ja = .ausgeschlossen ∧
    rekurs83b .wortlaut .jedePerson .ganzeEntscheidung .entlohnung .verwalter .ja .nein .ja .ja = .ausgeschlossen ∧
    rekurs83b .wortlaut .jedePerson .nurRechnung .entlohnung .verwalter .ja .nein .ja .ja = .besteht ∧
    rekursBeide83b .wortlaut .rechnung .verwalter .ja .nein .ja .ja = .offen ∧
    rekursBeide83b .wortlaut .rechnung .verwalter .nein .nein .ja .ja = .besteht ∧
    rekursBeide83b .wortlaut .entlohnung .verwalter .ja .nein .ja .ja = .offen ∧
    rekurs83b .wortlaut .jedePerson .nurRechnung .rechnung .sonstiger .ja .nein .ja .ja = .ausgeschlossen ∧
    rekursBeide83b .wortlaut .entlohnung .sonstiger .nein .nein .ja .ja = .besteht := by
  decide

/-- **§ 83b Abs 2 mit § 83a (Aufforderung am 4. Mai 2026 zugestellt, Frist 14 Tage, Entscheidung am 1. Juni):** Einwendungen erst am 20. Mai zählen nicht: wie die Anerkennung nach § 83a ist der Rekurs gegen die Rechnung ausgeschlossen. Einwendungen am 10. Mai: der Rekurs ist zulässig. -/
theorem rekurs83b_verspaetet :
    (Saeumnis55a.fristVersaeumt56 .verfahren kalender2026 (kt 2026 5 4) 14 (some (kt 2026 5 20)) (kt 2026 6 1)).map
      (fun w => rekursBeide83b .wortlaut .rechnung .aufgefordert w .nein .ja .ja) = some .ausgeschlossen ∧
    (Saeumnis55a.fristVersaeumt56 .verfahren kalender2026 (kt 2026 5 4) 14 (some (kt 2026 5 10)) (kt 2026 6 1)).map
      (fun w => rekursBeide83b .wortlaut .rechnung .aufgefordert w .nein .ja .ja) = some .besteht := by
  decide

/-- **§ 83b Abs 1:** Ohne Bedenken ist zu genehmigen; mit Bedenken sagt Satz 1 nichts; offen bleibt offen. Aufträge in der Entscheidung kann das Gericht erteilen; außerhalb der Entscheidung trägt die Weisung nach § 84 Abs 1 Satz 2. -/
theorem genehmigung83b_beispiele :
    genehmigung83b .nein = .besteht ∧ genehmigung83b .ja = .nichtGeregelt ∧ genehmigung83b .offen = .offen ∧
    auftrag83b true = .besteht ∧ auftrag83b false = .nichtGeregelt ∧ mittel84 .weisung .nein = .besteht := by
  decide

/-- **§ 83c Abs 1 mit § 83 und § 84 Abs 2 (Bestellung am 10. April 2025, Lesart der Bestellung, keine Rechnung):** Am 16. Mai 2026 ist der Verwalter säumig: das Gericht hat ihn zu verhalten (Pflicht nach § 83c) und kann ihn durch Geldstrafen anhalten (Befugnis nach § 84 Abs 2); am 15. Mai ist beides offen, am 14. nicht geregelt. -/
theorem verhalten83c_mit_83 :
    (saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) false none (.rechnungsjahr 0) none .ja (kt 2026 5 16)).map verhalten83c = some .besteht ∧
    (saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) false none (.rechnungsjahr 0) none .ja (kt 2026 5 16)).map geldstrafe84 = some .besteht ∧
    (saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) false none (.rechnungsjahr 0) none .ja (kt 2026 5 15)).map verhalten83c = some .nichtGeregelt ∧
    (saeumig83 kalender2026 .bestellung verwalterApril (kt 2025 4 14) false none (.rechnungsjahr 0) none .ja (kt 2026 5 14)).map verhalten83c =
      some .nichtGeregelt := by
  decide

/-- **§ 83c Abs 1:** Geldstrafen stehen stets zur Verfügung; Abzüge und Zurückhaltung nur, wenn eine Entlohnung zugesprochen ist. -/
theorem mittel83c_beispiele :
    mittel83c .geldstrafe none = .besteht ∧ mittel83c .abzug none = .nichtGeregelt ∧
    mittel83c .zurueckhaltung (some ⟨50000, 10000, 0⟩) = .besteht ∧ mittel83c .abzug (some ⟨1, 0, 0⟩) = .besteht ∧ mittel83c .abzug (some ⟨0, 0, 2000⟩) = .nichtGeregelt := by
  decide

/-- **§ 83c Abs 2 Satz 1 mit § 82 Abs 1:** Einrechnung und Exekution bringen zusammen den ganzen Ersatz herein; Exekution ist nur nötig, soweit die Summe, auf die eingerechnet wird (`summe83c`), den Ersatz nicht deckt (für alle Eingaben und beide Lesarten). -/
theorem hereinbringung83c_vollstaendig (l : Lesart83c) (ersatz : Nat) (a : Taetigkeit81.Anspruch82) :
    einrechnung83c l ersatz a + exekution83c l ersatz a = ersatz ∧ (exekution83c l ersatz a = 0 ↔ ersatz ≤ summe83c l a) := by
  simp only [einrechnung83c, exekution83c]
  omega

/-- **§ 83c Abs 2 Satz 1 (beide Lesarten):** Mit Umsatzsteuer wird mindestens so viel eingerechnet wie ohne, höchstens um die Umsatzsteuer mehr; die Lesarten stimmen genau dann überein, wenn keine Umsatzsteuer zugesprochen ist oder Entlohnung und Barauslagen den Ersatz decken (für alle Eingaben). -/
theorem einrechnung83c_lesarten (ersatz : Nat) (a : Taetigkeit81.Anspruch82) :
    einrechnung83c .ohneUmsatzsteuer ersatz a ≤ einrechnung83c .mitUmsatzsteuer ersatz a ∧
    einrechnung83c .mitUmsatzsteuer ersatz a ≤ einrechnung83c .ohneUmsatzsteuer ersatz a + a.umsatzsteuer ∧
    (einrechnung83c .mitUmsatzsteuer ersatz a = einrechnung83c .ohneUmsatzsteuer ersatz a ↔
      a.umsatzsteuer = 0 ∨ ersatz ≤ a.entlohnung + a.barauslagen) := by
  simp only [einrechnung83c, summe83c, Taetigkeit81.Anspruch82.gesamt]
  omega

/-- **§ 83c Abs 2 (Ersatz 1 000 Euro, Entlohnung 600 Euro, Umsatzsteuer 120 Euro, Barauslagen 80 Euro):** Mit Umsatzsteuer 800 Euro durch Einrechnung und 200 Euro durch Exekution, ohne sie 680 und 320 Euro; ohne Anspruch alles durch Exekution. Von Amts wegen nur bei rechtskräftig auferlegtem Ersatz. -/
theorem hereinbringung83c_beispiele :
    einrechnung83c .mitUmsatzsteuer 100000 ⟨60000, 12000, 8000⟩ = 80000 ∧ exekution83c .mitUmsatzsteuer 100000 ⟨60000, 12000, 8000⟩ = 20000 ∧
    einrechnung83c .ohneUmsatzsteuer 100000 ⟨60000, 12000, 8000⟩ = 68000 ∧
    exekution83c .ohneUmsatzsteuer 100000 ⟨60000, 12000, 8000⟩ = 32000 ∧
    exekution83c .mitUmsatzsteuer 100000 ⟨0, 0, 0⟩ = 100000 ∧ vonAmtsWegen83c true = .besteht ∧ vonAmtsWegen83c false = .nichtGeregelt := by
  decide

/-- **§ 83c Abs 1, § 84 Abs 2 und § 220 ZPO:** Bis 2 000 Euro ist die Geldstrafe nach beiden Lesarten zulässig (für alle Beträge); darüber nur ohne Grenze, die Lesarten gehen auseinander (`offen`). Eine Grenze nennt die EO selbst bei der Ordnungsstrafe des § 86 Abs 2 (10 000 Euro, `Versteigerung84a.ordnungsstrafe86`), hier nicht; ein Betrag von null Cent ist keine Geldstrafe. -/
theorem hoehe84_lesarten (n : Nat) (h0 : 0 < n) (hn : n ≤ 200000) :
    hoeheBeide84 n = some .besteht ∧ hoeheBeide84 200001 = some .offen ∧ hoehe84 .ohneGrenze 200001 = some .besteht ∧
    hoehe84 .wie220 200001 = some .ausgeschlossen ∧ hoeheBeide84 0 = none := by
  have h1 : ¬ n = 0 := by omega
  refine ⟨?_, by decide, by decide, by decide, by decide⟩
  simp [hoeheBeide84, hoehe84, h1, Kosten74.sinngemaess78, Kosten74.anwendung78, folgeWenn,
    ZPO.Strafen220.ordnungsstrafeZulaessig, ZPO.Strafen220.ordnungsstrafeHoechstbetragCent, hn, beide5b]
  rfl

/-- **§ 84 Abs 2 mit § 87a:** Erstellt der Verwalter den Verteilungsentwurf nicht, kann das Gericht ihn durch Geldstrafen anhalten, in dringenden Fällen einen besonderen Verwalter bestellen, auf seine Kosten und Gefahr; hat er ihn erstellt, sagt Abs 2 nichts. Den Zwangsverwalter trifft § 87a nicht (`Versteigerung84a.pflicht87a`): dann ‚nicht geregelt‘. -/
theorem obliegenheit84_mit_87a :
    geldstrafe84 (obliegenheit84 (Versteigerung84a.pflicht87a .verwalter .verteilungsentwurf false false) .nein) = .besteht ∧
    besondererVerwalter84 (obliegenheit84 (Versteigerung84a.pflicht87a .verwalter .verteilungsentwurf false false) .nein) .ja = .besteht ∧
    besondererVerwalter84 (obliegenheit84 (Versteigerung84a.pflicht87a .verwalter .verteilungsentwurf false false) .nein) .nein =
      .nichtGeregelt ∧
    kostenGefahr84 true = .besteht ∧ kostenGefahr84 false = .nichtGeregelt ∧
    geldstrafe84 (obliegenheit84 (Versteigerung84a.pflicht87a .verwalter .verteilungsentwurf false false) .ja) = .nichtGeregelt ∧
    geldstrafe84 (obliegenheit84 (Versteigerung84a.pflicht87a .zwangsverwalter .verteilungsentwurf false false) .nein) = .nichtGeregelt ∧
    geldstrafe84 (obliegenheit84 (some .offen) .nein) = .offen ∧ geldstrafe84 (obliegenheit84 none .nein) = .nichtGeregelt := by
  decide

/-- **§ 84 Abs 3 und § 80c Abs 3:** Vor der Entscheidung über eine Beschwerde ist der Verwalter stets einzuvernehmen, vor der über einen Enthebungsantrag ‚sofern dies rechtzeitig möglich ist‘: Beide Regeln stimmen für jeden Antragsteller genau dann überein, wenn die rechtzeitige Einvernehmung möglich ist (für alle Wertungen). -/
theorem einvernehmung84_gegen_80c (a : Verwalter79.Antragsteller80c) (w : Wertung) :
    Verwalter79.einvernehmung80c (some a) .verwalter w = einvernehmung84 .verwalter w ↔ w = .ja := by
  cases a <;> cases w <;> decide

/-- **§ 84 Abs 1 mit § 79 Abs 4:** Das Gericht überwacht den Verwalter, den Zwangsverwalter, soweit das Gesetz nichts anderes anordnet. Weisungen, Berichte und Einsicht kann es stets, Erhebungen, soweit erforderlich. -/
theorem ueberwachung84_beispiele :
    ueberwachung84 .verwalter .ja = .besteht ∧ ueberwachung84 .zwangsverwalter .nein = .besteht ∧
    ueberwachung84 .zwangsverwalter .ja = .nichtGeregelt ∧ ueberwachung84 .zwangsverwalter .offen = .offen ∧
    mittel84 .bericht .nein = .besteht ∧ mittel84 .einsicht .nein = .besteht ∧
    mittel84 .erhebung .ja = .besteht ∧ mittel84 .erhebung .nein = .nichtGeregelt := by
  decide

/-- **§ 84 Abs 3:** Über Beschwerden beteiligter Gläubiger, des Verpflichteten und von Miteigentümern ist zu entscheiden; andere nennt Abs 3 nicht. Einzuvernehmen sind der Verwalter und, wenn die Entscheidung für sie von Belang ist, andere. -/
theorem beschwerde84_beispiele :
    beschwerde84 .beteiligterGlaeubiger = .besteht ∧ beschwerde84 .verpflichteter = .besteht ∧
    beschwerde84 .miteigentuemer = .besteht ∧ beschwerde84 .sonstiger = .nichtGeregelt ∧
    einvernehmung84 .andere .ja = .besteht ∧ einvernehmung84 .andere .nein = .nichtGeregelt ∧
    einvernehmung84 .andere .offen = .offen := by
  decide

end AustrianLawLean.EO.Rechnungslegung83
