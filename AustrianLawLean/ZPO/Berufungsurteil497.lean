import AustrianLawLean.ZPO.Berufungsentscheidung490

/-!
# Urteil des Berufungsgerichts: Sachentscheidung, Bindung, Zurückverweisung, Aussprüche (§§ 497 bis 500a ZPO)

Das Modul erfasst das Urteil in der Sache (§ 497) mit der Bindung an die Berufungsanträge, die Grundlage der Entscheidung und die Bindung an die erstinstanzlichen Feststellungen (§ 498), die Zurückverweisung durch Beschluss und die Bindung an die rechtliche Beurteilung des Berufungsgerichts (§ 499), die Zustellung und die Aussprüche über Wert und Zulässigkeit der Revision (§ 500) sowie die Begründungserleichterung (§ 500a). Die Einleitung der neuen Verhandlung nach der Zurückverweisung führt auf `Berufungsverhandlung479.tagsatzungAnzuberaumen`, die Sachentscheidung statt der Zurückverweisung steht in `Berufungsentscheidung490`. Wo der Text schweigt, steht ‚nicht geregelt‘ (kein Umkehrschluss); wo er Wertungen braucht (‚erfordern‘, ‚nötigenfalls‘, ‚stichhältig‘, ‚zutreffend‘, ob die Revision jedenfalls unzulässig ist), sind sie Eingaben ohne Voreinstellung. Die Zulässigkeit der Revision (§ 502) liegt außerhalb dieses Pakets und geht nur als Eingabe ein.

Fassung: RIS, geltende Fassung vom 18. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 497 (`NOR12020640`), § 498 (`NOR40030270`), § 499 (`NOR40243676`), § 500 (`NOR40146967`), § 500a (`NOR12020643`).

Zitate:
* **§ 497 ZPO:**
  * § 497 Abs 1 Satz 1: „Sofern nicht die Bestimmungen der §§.“
  * § 497 Abs 1 Satz 2: „494, 495 und 496 zur Anwendung kommen, erkennt das Berufungsgericht durch Urtheil in der Sache selbst.“
  * § 497 Abs 2: „Seine Entscheidung hat alle einen zuerkannten oder aberkannten Anspruch betreffenden Streitpunkte zu umfassen, welche in Gemäßheit der Berufungsanträge eine Erörterung und Beurtheilung in zweiter Instanz erfordern.“
  * § 497 Abs 3: „Das erstrichterliche Urtheil darf nur soweit abgeändert werden, als eine Abänderung beantragt ist.“
* **§ 498 ZPO:**
  * § 498 Abs 1: „Das Berufungsgericht hat seiner Entscheidung die in den erstrichterlichen Processacten und im Urtheile der ersten Instanz festgestellten, durch die geltend gemachten Berufungsgründe nicht berührten Ergebnisse der Verhandlung und Beweisführung zugrunde zu legen, soweit dieselben nicht durch die Berufungsverhandlung selbst eine Berichtigung erfahren haben.“
  * § 498 Abs 2 Satz 1: „Welche Bedeutung dem Widerspruche beizumessen ist, der gegen einzelne Feststellungen eines Protokolles erster Instanz rechtzeitig erhoben wurde, hat das Berufungsgericht, nöthigenfalls nach mündlicher Verhandlung über die vom Widerspruche betroffenen Feststellungen und Angaben (§.“
  * § 498 Abs 2 Satz 2: „488), unter sorgfältiger Würdigung der Ergebnisse des Berufungsverfahrens und aller sonstigen Umstände zu beurtheilen.“
* **§ 499 ZPO:**
  * § 499 Abs 1 Satz 1: „Die Zurückverweisung der Rechtssache an das Processgericht erster Instanz geschieht in den Fällen der §§.“
  * § 499 Abs 1 Satz 2: „494 und 496 mittels Beschlusses.“
  * § 499 Abs 2: „Das Gericht, an welches eine Rechtssache infolge Beschlusses des Berufungsgerichtes zu gänzlicher oder theilweiser neuer Verhandlung oder Entscheidung oder zur Durchführung des Berufungsverfahrens gelangt, ist hiebei an die rechtliche Beurtheilung gebunden, von welcher das Berufungsgericht bei seinem Beschlusse ausgegangen ist.“
  * § 499 Abs 3 Satz 1: „In Bezug auf die Einleitung der neuen Verhandlung hat die Vorschrift des §.“
  * § 499 Abs 3 Satz 2: „479 zur Anwendung zu kommen.“
  * § 499 Abs 4: „Das Gleiche gilt, wenn das Berufungsgericht das Urtheil, durch welches eine Wiederaufnahmsklage als unzulässig erkannt wurde, abändert und die Verhandlung in erster Instanz auf die Frage der Zulässigkeit der Wiederaufnahme des Verfahrens beschränkt war.“
* **§ 500 ZPO:**
  * § 500 Abs 1: „Das Urteil oder der Beschluß des Berufungsgerichts, wodurch die Berufung erledigt wird, ist den Parteien stets in schriftlicher Ausfertigung zuzustellen.“
  * § 500 Abs 2 Satz 1: „Das Berufungsgericht hat in seinem Urteil auszusprechen,“
  * § 500 Abs 2 Z 1 Satz 1: „wenn der Entscheidungsgegenstand nicht ausschließlich in einem Geldbetrag besteht, ob der Wert des Entscheidungsgegenstandes insgesamt“
  * § 500 Abs 2 Z 1 lit a: „5 000 Euro übersteigt oder nicht;“
  * § 500 Abs 2 Z 1 lit b: „bei Übersteigen von 5 000 Euro auch 30 000 Euro übersteigt oder nicht;“
  * § 500 Abs 2 Z 2: „daß die Revision nach § 502 Abs. 2 jedenfalls unzulässig ist, falls dies - auch unter Bedachtnahme auf § 502 Abs. 4 und 5 - zutrifft;“
  * § 500 Abs 2 Z 3: „falls Z 2 nicht zutrifft, ob die ordentliche Revision nach § 502 Abs. 1 zulässig ist oder nicht.“
  * § 500 Abs 3 Satz 1: „Bei den Aussprüchen nach Abs. 2 Z 1 sind die §§ 54 Abs. 2, 55 Abs. 1 bis 3, 56 Abs. 3, 57, 58 JN sinngemäß anzuwenden.“
  * § 500 Abs 3 Satz 2: „Der Ausspruch nach Abs. 2 Z 2 bindet weder die Parteien noch die Gerichte.“
  * § 500 Abs 3 Satz 3: „Der Ausspruch nach Abs. 2 Z 3 ist kurz zu begründen.“
  * § 500 Abs 4 Satz 1: „Gegen die Aussprüche nach Abs. 2 Z 1 und 2 findet kein Rechtsmittel statt.“
  * § 500 Abs 4 Satz 2: „Die Unrichtigkeit eines Ausspruchs nach Abs. 2 Z 3 kann - außer in einem Antrag nach § 508 - nur in einer außerordentlichen Revision (§ 505 Abs. 4) beziehungsweise in der Beantwortung einer ordentlichen Revision (§§ 507, 507a) geltend gemacht werden.“
* **§ 500a ZPO:**
  * § 500a Satz 1: „In der Ausfertigung seiner Entscheidung kann das Berufungsgericht die Wiedergabe des Parteivorbringens und der tatsächlichen Entscheidungsgrundlagen auf das beschränken, was zum Verständnis seiner Rechtsausführungen erforderlich ist.“
  * § 500a Satz 2: „Soweit das Berufungsgericht die Rechtsmittelausführungen für nicht stichhältig, hingegen die damit bekämpften Entscheidungsgründe des angefochtenen Urteils für zutreffend erachtet, kann es sich unter Hinweis auf deren Richtigkeit mit einer kurzen Begründung seiner Beurteilung begnügen.“
  * § 500a Satz 3: „Der § 417a ist nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 18. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 497 (11 Treffer), § 498 (27 Treffer), § 499 (30 Treffer), § 500 (295 Treffer), § 500a (3 Treffer); je Paragraph höchstens zehn Rechtssätze gelesen, die übrigen Treffer nicht (bei § 500 sind die zehn gelesenen nur ein kleiner Ausschnitt von 295). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut (Kennungen `RS…` sind Rechtssätze des OGH):
* § 497, OGH **RS0042141** (`ECLI:AT:OGH0002:1993:RS0042141`, 10ObS74/93; 1993-04-27): »Auch wenn in der Berufung die Unterlassung des Zuspruches der Pensionsleistung in der bescheidmäßigen Höhe nicht gerügt wurde, muß das Berufungsgericht, wenn es der auf eine höhere Leistung gerichteten Berufung nicht Folge gibt, dem Kläger die Leistung in der bescheidmäßigen Höhe zuerkennen, sofern die Rechtsrüge gesetzmäßig ausgeführt wurde.« Einordnung: Betrifft die Leistung in bescheidmäßiger Höhe in Sozialrechtssachen; Sozialrechtssonderfall, nicht modelliert.
* § 497, OGH **RS0042129** (`ECLI:AT:OGH0002:1993:RS0042129`, 10ObS147/92; 1993-03-30): »Die Fassung der berufungsgerichtlichen Entscheidung ist daher so mangelhaft, daß ihre Überprüfung nicht mit Sicherheit vorgenommen werden kann.« Einordnung: Betrifft die Mangelhaftigkeit der Fassung einer Berufungsentscheidung und ihre Überprüfung in der Revision; Revisionsrecht, nicht modelliert.
* § 497, OGH **RS0041595** (`ECLI:AT:OGH0002:1956:RS0041595`, 2Ob4/56; 6Ob707/80; 1980-12-17): »Zur Teilanfechtung eines im Eheverfahren erflossenen Urteils. Auch im Eheverfahren ist das Berufungsgericht an den Berufungsantrag gebunden.« Einordnung: Die Bindung an den Berufungsantrag gilt auch im Eheverfahren; modelliert in `abaenderungssperreNachRechtsprechung`, das keine Verfahrensart als Eingabe hat.
* § 497, OGH **RS0041828** (`ECLI:AT:OGH0002:1975:RS0041828`, 5Ob140/75; 1975-11-04): »Gemäß § 463 Abs 1 ZPO gelten vorbehaltlich der abweichenden und ergänzenden Vorschriften der §§ 494 bis 500 ZPO für Form und Inhalt der Berufungsentscheidung insbesondere die Vorschriften über den Urteilsinhalt nach den §§ 404 bis 411 ZPO.« Einordnung: Verweist für Form und Inhalt der Berufungsentscheidung auf die Vorschriften über den Urteilsinhalt (§§ 404 bis 411); Inhaltsvorschriften des Urteils, nicht modelliert.
* § 497, OGH **RS0005698** (`ECLI:AT:OGH0002:1973:RS0005698`, 4Ob322/73; 1973-07-03): »Gemeinsame Ausfertigung des Berufungsurteils in der Hauptsache und der Rekursentscheidung über die EV ist zulässig, wenn eindeutig erkennbar und überprüfbar ist, welche Gründe für die Erledigung der Berufung und welche für die Erledigung des Rekurses maßgeblich waren (vgl JBl 1959,323).« Einordnung: Betrifft die gemeinsame Ausfertigung von Berufungsurteil und Rekursentscheidung über eine einstweilige Verfügung; Rekursrecht, nicht modelliert.
* § 497, OGH **RS0040805** (`ECLI:AT:OGH0002:1970:RS0040805`, 5Ob261/70; 1970-11-18): »Die Fällung eines Zwischenurteils dem Grunde nach durch das BerG stellt gegenüber dem Berufungsantrag des Beklagten, das der Klage stattgebende Ersturteil im Sinne der gänzlichen Klagsabweisung abzuändern, ein Minus dar.« Einordnung: Ein Zwischenurteil dem Grunde nach ist gegenüber dem Berufungsantrag auf gänzliche Klagsabweisung ein Minus; modelliert in `abaenderungssperreNachRechtsprechung` (`UmfangDerAenderung.minusZumAntrag`); siehe Spannungen.
* § 497, OGH **RS0041605** (`ECLI:AT:OGH0002:1969:RS0041605`, 5Ob290/69; 1969-11-12): »Durch den Berufungsantrag des Beklagten, das Urteil des Prozeßgerichtes im Sinne der Aufhebung der Aufkündigung abzuändern, ist auch eine Abänderung zu seinen Gunsten - daß nämlich an die Stelle einer Räumungsfrist von vierzehn Tagen eine solche nach Herstellung der erforderlichen Arbeiten für die abgesonderte Benützung des Mietgegenstandes im Sinne des § 22 Abs 3 MG tritt - als minus gedeckt.« Einordnung: Eine Abänderung zugunsten des Berufungswerbers, die im Antrag als Minus gedeckt ist (eine andere Räumungsfrist), ist zulässig; modelliert wie RS0040805 in `abaenderungssperreNachRechtsprechung`.
* § 497, OGH **RS0042144** (`ECLI:AT:OGH0002:1959:RS0042144`, 2Ob468/58; 6Ob196/68; 1968-09-11): »Das Berufungsgericht hat über die Berufung (oder über mehrere Berufungen) eine einheitliche Entscheidung zu treffen; in ihr sind die urteilsmäßigen und die beschlußmäßigen Aussprüche zusammenzufassen. - Der urteilsmäßige Inhalt bestimmt die Form des Gesamterkenntnisses« Einordnung: Es ergeht eine einheitliche Entscheidung, deren Form der urteilsmäßige Inhalt bestimmt; modelliert in `einheitlicheEntscheidungAlsUrteil`. Die Anfechtbarkeit des eingegliederten Beschlusses ist Rechtsmittelrecht und nicht modelliert.
* § 497, OGH **RS0039526** (`ECLI:AT:OGH0002:1965:RS0039526`, 7Ob33/65; 1965-03-31): »Der Berufungsantrag auf Abänderung im Sinne der Stattgebung des Räumungsbegehrens schließt den Antrag auf Abweisung des gegnerischen Zwischenantrages auf Feststellung des Bestehens eines Bestandverhältnisses in sich.« Einordnung: Betrifft die Auslegung eines Berufungsantrags im Räumungsverfahren mit Zwischenantrag auf Feststellung; Einzelfall der Antragsauslegung, nicht modelliert.
* § 497, OGH **RS0006324** (`ECLI:AT:OGH0002:1961:RS0006324`, 6Ob416/61; 1961-11-08): »Unzulässigkeit (Nichtigkeit) bedingter Entscheidungen.« Einordnung: Bedingte Entscheidungen sind unzulässig; modelliert in `bedingteEntscheidungZulaessig`. Die Rechtsfolge der Nichtigkeit ist nicht modelliert.
* § 498, OGH **RS0040118** (`ECLI:AT:OGH0002:1982:RS0040118`, 5Ob683/82; 2Ob174/83; 1Ob587/93; 2026-08-18): »Wenn das Erstgericht in seinen Feststellungen von einer Außerstreitstellung abweicht, kann dieser Verstoß gegen § 266 Abs 1 ZPO vom Berufungsgericht nur im Falle einer ausdrücklichen Rüge wahrgenommen werden. Wird hingegen nur der Berufungsgrund der unrichtigen rechtlichen Beurteilung geltend gemacht, so ist von den Tatsachenfeststellungen des Erstgerichtes auszugehen, und zwar auch insoweit, als ihnen von einer Partei zugestandene Tatsachen entgegenstehen.« Einordnung: Abweichungen von einer Außerstreitstellung nimmt das Berufungsgericht nur bei ausdrücklicher Rüge wahr (‚nur‘ als notwendige Bedingung: ohne Rüge ausgeschlossen, mit Rüge folgt daraus allein nichts); modelliert in `abweichungVonAusserstreitstellungWahrnehmbar`.
* § 498, OGH **RS0111996** (`ECLI:AT:OGH0002:1999:RS0111996`, 7Ob123/99k; 1Ob155/04g; 2Ob195/05y; 2026-08-18): »Zur Tatfrage gehört die Feststellung der den Sachverhalt bildenden Tatsachen einschließlich aller Schlußfolgerungen; zur Rechtsfrage gehört die Anwendung der entsprechenden Rechtsnorm samt der für ihre Anwendung notwendigerweise vorausgesetzten Erfahrungssätze (einschließlich der Denkgesetze) und allgemeinen Rechtsbegriffe sowie sämtliche rechtliche Schlußfolgerungen aus dem festgestellten Sachverhalt.« Einordnung: Grenzziehung zwischen Tatfrage und Rechtsfrage (Abgrenzungslehre), die § 498 Abs 1 voraussetzt; nicht modelliert.
* § 498, OGH **RS0118191** (`ECLI:AT:OGH0002:2003:RS0118191`, 10Ob30/03i; 5Ob225/09p; 8ObA37/12t; 2026-01-27): »Selbst dann, wenn das Berufungsgericht aus den erstgerichtlichen Feststellungen andere tatsächliche (und nicht nur andere rechtliche) Schlüsse zieht als das Erstgericht, wäre eine Beweiswiederholung oder Beweisergänzung in der Berufungsverhandlung nicht erforderlich.« Einordnung: Auch bei anderen tatsächlichen Schlüssen aus den erstgerichtlichen Feststellungen ist keine Beweiswiederholung erforderlich; modelliert in `beweiswiederholungErforderlich`.
* § 498, OGH **RS0042163** (`ECLI:AT:OGH0002:1974:RS0042163`, 8Ob59/74; 8Ob122/78; 8Ob291/79; 2026-01-27): »Die weder ausdrücklich noch mittelbar bekämpften erstgerichtlichen Feststellungen sind für das Berufungsgericht und Revisionsgericht bindend.« Einordnung: Weder ausdrücklich noch mittelbar bekämpfte Feststellungen binden; modelliert in `zugrundeZulegen` (`Beruehrung498.nichtBeruehrt`). Die Bindung des Revisionsgerichts ist nicht modelliert.
* § 498, OGH **RS0041570** (`ECLI:AT:OGH0002:1985:RS0041570`, 1Ob625/85; 1Ob705/86; 9ObA18/87; 2025-11-11): »Der Kläger, dem es gemäß § 483 Abs 3 ZPO auch im Berufungsverfahren gestattet ist, die Klage zurückzunehmen, kann umso eher von mehreren in erster Instanz geltend gemachten Rechtsgründen nur mehr einen im Berufungsverfahren aufrechterhalten. An eine solche Anfechtungsbeschränkung ist das Berufungsgericht gebunden.« Einordnung: Die Beschränkung der Anfechtung durch den Kläger auf einen von mehreren Rechtsgründen bindet das Berufungsgericht; modelliert in `bindungAnAnfechtungsbeschraenkung`.
* § 498, OGH **RS0110055** (`ECLI:AT:OGH0002:1998:RS0110055`, 3Ob300/97g; 5Ob201/99s; 10Ob18/04a; 2024-11-20): »Gibt ein Berufungsgericht die Feststellungen des Erstgerichtes unrichtig wieder, liegt eine Aktenwidrigkeit vor; sie ist dadurch zu bereinigen, dass der Oberste Gerichtshof seiner rechtlichen Beurteilung die Feststellungen des Erstgerichtes zugrundelegt.« Einordnung: Betrifft die Aktenwidrigkeit des Berufungsurteils und ihre Bereinigung durch den Obersten Gerichtshof; Revisionsrecht, nicht modelliert.
* § 498, OGH **RS0118759** (`ECLI:AT:OGH0002:2004:RS0118759`, 8ObA9/04p; 6Ob75/24h; 2024-06-18): »Die Beurteilung des Vorliegens einer schlüssigen Willenserklärung aufgrund konkret festgestellter Tatsachen ist der rechtlichen Beurteilung zuzurechnen.« Einordnung: Betrifft die Einordnung der Beurteilung einer schlüssigen Willenserklärung als Rechtsfrage; Abgrenzung der Tatfrage von der Rechtsfrage, nicht modelliert.
* § 498, OGH **RS0016453** (`ECLI:AT:OGH0002:1987:RS0016453`, 1Ob705/86; 7Ob215/05a; 5Ob139/06m; 2023-06-27): »Die in der Berufung nicht aufrechterhaltene Einwendung der Sittenwidrigkeit einer Vertragsbestimmung darf das Berufungsgericht nicht von Amts wegen aufgreifen.« Einordnung: Eine in der Berufung nicht aufrechterhaltene Einwendung der Sittenwidrigkeit darf nicht von Amts wegen aufgegriffen werden; modelliert in `vonAmtsWegenAufzugreifen`.
* § 498, OGH **RS0042151** (`ECLI:AT:OGH0002:1984:RS0042151`, 1Ob660/84; 7Ob658/85; 7Ob552/86; 2023-02-21): »Verletzt das Berufungsgericht den Grundsatz, dass es von den erstinstanzlichen Feststellungen in Wahrnehmung der Beweisrüge nur dann abgehen darf, wenn es alle zur Feststellung der rechtserheblichen Tatsachen erforderlichen Beweise, die das Erstgericht unmittelbar aufgenommen hat, selbst wiederholt oder das Protokoll über die Beweisaufnahme in erster Instanz unter der Voraussetzung des § 281a ZPO verlesen hat, so liegt darin eine erhebliche Verletzung einer Rechtsvorschrift des Verfahrensrechtes, die der Wahrung der Rechtssicherheit dient.« Einordnung: Das Berufungsgericht darf bei der Beweisrüge von den Feststellungen nur abgehen, wenn es die Beweise selbst wiederholt oder das Protokoll verlesen hat; modelliert in `abgehenVonFeststellungenInDerBeweisruege`. Die Folge einer Verletzung als Revisionsgrund ist nicht modelliert.
* § 498, OGH **RS0042155** (`ECLI:AT:OGH0002:1986:RS0042155`, 1Ob25/86; 4Ob527/87; 3Ob593/90; 2022-09-23): »Ist die Aktenwidrigkeit des Berufungsgerichtes, das erstinstanzliche Feststellungen wiedergab, zugleich auch ein Verstoß gegen den tragenden Verfahrensgrundsatz des § 498 Abs 1 ZPO, so ist diese Verletzung einer erheblichen Verfahrensvorschrift auch über außerordentliche Revision wahrzunehmen.« Einordnung: Betrifft die Wahrnehmung einer Aktenwidrigkeit über außerordentliche Revision; Revisionsrecht, nicht modelliert.
* § 499, OGH **RS0042031** (`ECLI:AT:OGH0002:1993:RS0042031`, 1Ob547/93 (1Ob548/93); 9ObA302/93; 10ObS14/94; 2026-07-31): »Die Beantwortung jener Fragen, die vom Rechtsmittelgericht, das die Aufhebung verfügt hat, auf der Grundlage des gegebenen Sachverhalts bereits abschließend entschieden wurden, kann aufgrund neuer Tatsachen nicht mehr in Zweifel gezogen werden.« Einordnung: Abschließend erledigte Streitpunkte können im fortgesetzten Verfahren nicht mehr aufgerollt werden; modelliert in `Berufungsentscheidung490.aufrollenImFortgesetztenVerfahren`, hier nicht wiederholt.
* § 499, OGH **RS0042271** (`ECLI:AT:OGH0002:1972:RS0042271`, 2Ob106/72 (2Ob107/72; 2Ob108/72); 1Ob179/99a; 2025-12-18): »Eine bloße Hilfsbegründung, die zur Begründung der Aufhebung nicht erforderlich ist, bindet das Erstgericht nicht.« Einordnung: Eine bloße Hilfsbegründung, die zur Aufhebung nicht erforderlich ist, bindet nicht; modelliert in `bindungNachRechtsprechung` (`Beurteilung499.hilfsbegruendung`); siehe Spannungen.
* § 499, OGH **RS0042173** (`ECLI:AT:OGH0002:1971:RS0042173`, 1Ob239/71; 1Ob77/73; 6Ob262/74; 2025-03-26): »Das Berufungsgericht ist zwar an seine in einem Aufhebungsbeschluss ausgesprochene Rechtsansicht gebunden« Einordnung: Das Berufungsgericht ist an seine Rechtsansicht im Aufhebungsbeschluss gebunden; modelliert in `bindungNachRechtsprechung` (`Adressat499.berufungsgericht`). Die Folge einer Abweichung (kein Revisionsgrund) ist Revisionsrecht und nicht modelliert.
* § 499, OGH **RS0042181** (`ECLI:AT:OGH0002:1968:RS0042181`, 3Ob41/68; 5Ob250/69; 5Ob16/70; 2025-03-26): »Auch das Berufungsgericht ist an seine, in einem Aufhebungsbeschluss enthaltene Rechtsansicht gebunden.« Einordnung: Wie RS0042173: Das Berufungsgericht ist an seine Rechtsansicht im Aufhebungsbeschluss gebunden; die Bedeutung einer Abweichung im Revisionsverfahren ist nicht modelliert.
* § 499, OGH **RS0041336** (`ECLI:AT:OGH0002:1994:RS0041336`, 3Ob512/94; 8Ob31/23a; 2024-12-05): »Weist das Erstgericht eine Klage wegen sachlicher Unzuständigkeit a limine zurück und behebt das Rekursgericht nicht nur diesen Beschluß, sondern prüft es gleichzeitig die Zulässigkeit des Rechtsweges und bejaht diese, so ist das Ergebnis dieser Prüfung für kein Gericht - auch nicht für es selbst und den OGH - bindend.« Einordnung: Betrifft die Prüfung des Rechtsweges durch das Rekursgericht bei einer Zurückweisung der Klage durch das Erstgericht, nicht den Aufhebungsbeschluss des Berufungsgerichts; nicht modelliert.
* § 499, OGH **RS0042279** (`ECLI:AT:OGH0002:1995:RS0042279`, 2Ob30/95; 1Ob2139/96g; 2Ob2337/96g; 2024-10-09): »Eine Bindung des Erstgerichts an die Rechtsmeinung des Berufungsgerichts im Sinn des § 499 Abs 2 ZPO besteht dann nicht, wenn der Oberste Gerichtshof die Rechtsansicht des Berufungsgerichts - auch ohne Zulassung des Rekurses gegen den Aufhebungsbeschluss (§ 519 Abs 1 Z 2 ZPO) - bereits anlässlich der Behandlung der (zulässigen) Revision gegen den abändernden Teil der Berufungsentscheidung überprüft und nicht gebilligt hat.« Einordnung: Das Erstgericht ist an die Rechtsmeinung des Berufungsgerichts nicht gebunden, wenn der Oberste Gerichtshof sie bereits überprüft und nicht gebilligt hat; modelliert in `bindungNachRechtsprechung` (Eingabe `oberstgerichtlichNichtGebilligt`); siehe Spannungen.
* § 499, OGH **RS0110248** (`ECLI:AT:OGH0002:1998:RS0110248`, 2Ob159/98s; 7Ob144/05k; 1Ob47/08f; 2023-09-20): »Die Bindung an eine in einem Aufhebungsbeschluss eines Rechtsmittelgerichts ausgeführte Rechtsansicht besteht nur insoweit, als diese Ausführungen für die Aufhebung maßgebend waren.« Einordnung: Die Bindung besteht nur, soweit die Ausführungen für die Aufhebung maßgebend waren; modelliert in `bindungNachRechtsprechung`; siehe Spannungen.
* § 499, OGH **RS0041854** (`ECLI:AT:OGH0002:1981:RS0041854`, 7Ob788/81; 1Ob574/84; 3Ob115/95; 2023-09-20): »Die Begründungspflicht des Berufungsgerichtes findet ihre teleologisch bestimmte Grenze in der Bindung an die Rechtsansicht des OGH gemäß § 511 Abs 1 ZPO.« Einordnung: Betrifft die Begründungspflicht bei der Bindung an die Rechtsansicht des Obersten Gerichtshofs nach § 511 Abs 1; Revisionsrecht, nicht modelliert.
* § 499, OGH **RS0119442** (`ECLI:AT:OGH0002:2004:RS0119442`, 1Ob204/03m; 3Ob90/11y; 5Ob48/20z; 2023-03-29): »In dem nach Aufhebung durch das zweitinstanzliche Gericht fortgesetzten Verfahren sind Revision und Revisionsgründe nicht deshalb beschränkt, weil ein Ausspruch über die Zulässigkeit des Rekurses an den Obersten Gerichtshof nicht beigefügt wurde.« Einordnung: Betrifft die Beschränkung von Revision und Revisionsgründen nach Aufhebung; Revisionsrecht, nicht modelliert. Zum Wegfall der Bindung des Erstgerichts siehe RS0042279.
* § 499, OGH **RS0042168** (`ECLI:AT:OGH0002:1966:RS0042168`, 6Ob287/65; 2Ob394/67; 5Ob16/70; 2022-05-18): »Die dritte Instanz ist an die Rechtsansicht eines unbekämpft gebliebenen Aufhebungsbeschlusses der zweiten Instanz nicht gebunden (Rkv 32/58 = EvBl 1958/291 und die dort zitierte Rechtsprechung).« Einordnung: Die dritte Instanz ist an die Rechtsansicht eines unbekämpft gebliebenen Aufhebungsbeschlusses nicht gebunden; modelliert in `bindungNachRechtsprechung` (`Adressat499.oberstesGericht`); siehe Spannungen.
* § 500, OGH **RS0002321** (`ECLI:AT:OGH0002:1983:RS0002321`, 3Ob157/83; 3Ob93/84; 3Ob106/84; 2026-10-28): »Die Bestimmung des § 528 ZPO ist eine "allgemeine" Bestimmung der ZPO über das Rechtsmittel des Rekurses und gilt daher gemäß § 78 EO auch im Exekutionsverfahren« Einordnung: Betrifft die Anwendung des § 528 im Exekutionsverfahren; Rekurs- und Exekutionsrecht, nicht modelliert.
* § 500, OGH **RS0042424** (`ECLI:AT:OGH0002:1993:RS0042424`, 1Ob596/93; 3Ob136/95; 2Ob2346/96f; 2026-10-22): »Der Ausspruch des Berufungsgerichts gemäß § 500 Abs 2 Z 2 ZPO, die Revision sei jedenfalls unzulässig, hat bloß belehrenden Charakter und bindet weder die Parteien noch die Gerichte; er hindert deshalb den Betroffenen nicht, dennoch dagegen Revision zu erheben, wenn er den Ausspruch des Berufungsgerichts für unrichtig hält« Einordnung: Der Ausspruch nach Abs 2 Z 2 bindet weder Parteien noch Gerichte und hindert die Revision nicht; modelliert in `bindungDesAusspruchsNachZ2` und `revisionTrotzAusspruchZ2`; siehe Spannungen.
* § 500, OGH **RS0042438** (`ECLI:AT:OGH0002:1983:RS0042438`, 1Ob752/83; 4Ob392/83; 3Ob156/83; 2026-10-22): »Auch wenn das Rekursgericht einen Rekurs als unzulässig zurückweist, hat es, wenn der Streitgegenstand nicht in einem Geldbetrag besteht, auszusprechen, ob der davon betroffene Wert des Streitgegenstandes fünfzehntausend Schilling bejahendenfalls ob er den Betrag von dreißigtausend Schilling übersteigt.« Einordnung: Betrifft die Aussprüche des Rekursgerichts bei Zurückweisung eines Rekurses; Rekursrecht, nicht modelliert.
* § 500, OGH **RS0041371** (`ECLI:AT:OGH0002:1983:RS0041371`, 6Ob742/83; 6Ob1511/83; 6Ob803/83; 2026-10-22): »In den Fällen in denen ein für die Beurteilung der Anfechtungszulässigkeit notwendiger Ausspruch in der anzufechtenden oder angefochtenen Entscheidung fehlt, hat das Gericht zweiter Instanz in sinngemäßer Anwendung des § 423 ZPO diesen nachzutragen.« Einordnung: Fehlt ein notwendiger Ausspruch, hat ihn das Gericht zweiter Instanz in sinngemäßer Anwendung des § 423 nachzutragen; modelliert in `fehlenderAusspruchNachzutragen`.
* § 500, OGH **RS0037899** (`ECLI:AT:OGH0002:1980:RS0037899`, 3Ob505/80; 1Ob688/82; 1Ob709/83; 2026-10-20): »Ein innerer tatsächlicher oder rechtlicher Zusammenhang besteht nicht, wenn jeder der mehreren Ansprüche ein ganz verschiedenes rechtliches und tatsächliches Schicksal haben kann; in einem solchen Fall ist jeder gesondert zu beurteilen, es findet also keine Zusammenrechnung statt.« Einordnung: Ohne inneren Zusammenhang findet keine Zusammenrechnung mehrerer Ansprüche statt; modelliert in `zusammenrechnungMehrererAnsprueche`.
* § 500, OGH **RS0109332** (`ECLI:AT:OGH0002:1998:RS0109332`, 1Ob11/98v; 6Ob296/98t; 5Ob122/08i; 2026-10-01): »Der Oberste Gerichtshof ist etwa dann nicht an eine Bewertung des Entscheidungsgegenstands gemäß § 500 Abs 2 Z 1 ZPO gebunden, wenn das Berufungsgericht eine offenbare Unterbewertung aussprach.« Einordnung: Der Oberste Gerichtshof ist bei einer offenbaren Unterbewertung nicht an die Bewertung gebunden; modelliert in `bewertungBindetOberstenGerichtshof`; siehe Spannungen.
* § 500, OGH **RS0042385** (`ECLI:AT:OGH0002:1927:RS0042385`, 1Ob526/27; 1Ob17/84; 1Ob1527/86; 2026-10-01): »An eine der Vorschrift des § 500 Abs 2 ZPO entsprechende Bewertung des Streitgegenstandes durch das Berufungsgericht ist das Revisionsgericht gebunden.« Einordnung: Der Oberste Gerichtshof ist an eine dem Abs 2 entsprechende Bewertung gebunden; modelliert in `bewertungBindetOberstenGerichtshof`; siehe Spannungen.
* § 500, OGH **RS0042410** (`ECLI:AT:OGH0002:1954:RS0042410`, 3Ob316/54 (3Ob317/54); 2Ob392/55; 2Ob517/55; 2026-10-01): »Unanfechtbarkeit der Bewertung durch das Berufungsgericht nach § 500 Abs 2 ZPO.« Einordnung: Die Bewertung durch das Berufungsgericht ist unanfechtbar; modelliert in `rechtsmittelGegenAusspruch`.
* § 500, OGH **RS0043252** (`ECLI:AT:OGH0002:1991:RS0043252`, 4Ob512/91; 1Ob624/91; 1Ob526/93; 2026-10-01): »Das Berufungsgericht ist an die Bewertung durch den Kläger (§ 56 Abs 2 JN) nicht gebunden.« Einordnung: Das Berufungsgericht ist an die Bewertung durch den Kläger nicht gebunden; modelliert in `bindungAnBewertungDesKlaegers`; siehe Spannungen.
* § 500, OGH **RS0118748** (`ECLI:AT:OGH0002:2004:RS0118748`, 4Ob61/04f (4Ob62/04b); 2Ob103/07x; 4Ob216/08f; 2026-10-01): »Das Berufungsgericht darf den Wert des Entscheidungsgegenstands - bezogen auf den objektiven Wert der Streitsache - weder übermäßig hoch noch übermäßig niedrig ansetzen; ist eine solche Fehlbewertung offenkundig, dann ist der Oberste Gerichtshof daran nicht gebunden.« Einordnung: Das Berufungsgericht darf den Wert weder übermäßig hoch noch übermäßig niedrig ansetzen; bei offenkundiger Fehlbewertung ist der Oberste Gerichtshof nicht gebunden; modelliert in `bewertungBindetOberstenGerichtshof`; siehe Spannungen.
* § 500a, OGH **RS0123827** (`ECLI:AT:OGH0002:2008:RS0123827`, 4Ob41/08w; 7Ob84/09t; 9Ob11/10y; 2023-03-06): »Ob den Anforderungen des § 500a ZPO genügt wurde, ist eine Frage des Einzelfalls, die vom Obersten Gerichtshof nur bei einer grob fehlerhaften Anwendung der dem Berufungsgericht eingeräumten Möglichkeit der Begründungserleichterung aufgegriffen werden kann.« Einordnung: Betrifft die Prüfung der Begründungserleichterung durch den Obersten Gerichtshof; Revisionsrecht, nicht modelliert.
* § 500a, OGH **RS0122301** (`ECLI:AT:OGH0002:2007:RS0122301`, 5Ob52/07v; 8ObA36/08i; 7Ob234/08z; 2023-03-06): »§ 500a ZPO beschränkt die Möglichkeit einer verkürzten Begründung nicht auf bestimmte Berufungsgründe. Es kann in geeigneten Fällen auch in Fragen der Beweiswürdigung mit dem Hinweis auf die zutreffenden Ausführungen des Erstgerichtes und einer kurzen Zusatzbegründung das Auslangen gefunden werden.« Einordnung: § 500a beschränkt die verkürzte Begründung nicht auf bestimmte Berufungsgründe; modelliert dadurch, dass `begnuegenMitKurzbegruendung` keinen Berufungsgrund als Eingabe hat.
* § 500a, OLG Innsbruck **RI0100008** (`ECLI:AT:OLG0819:2013:RI0100008`, 3R172/12m; 2013-01-07): »Im Zentrum der Firmenliberalisierung durch die Handelsrechtsreform 2005 (HaRÄG 2005, BGBl I 120/2005) stand die Neufassung des § 18 UGB.« Einordnung: Betrifft das Firmenrecht (§ 18 UGB) und hat keinen erkennbaren Bezug zu § 500a; vermutlich ein ungenauer Treffer des RIS, nicht modelliert.

## Spannungen

### Abänderung als Minus zum Berufungsantrag
**Art:** Ergänzung

**Wortlaut:** § 497 Abs 3 ZPO (`NOR12020640`): „Das erstrichterliche Urtheil darf nur soweit abgeändert werden, als eine Abänderung beantragt ist.“

**Rechtsprechung:** OGH RS0040805: »Die Fällung eines Zwischenurteils dem Grunde nach durch das BerG stellt gegenüber dem Berufungsantrag des Beklagten, das der Klage stattgebende Ersturteil im Sinne der gänzlichen Klagsabweisung abzuändern, ein Minus dar.«

**Modell:** `abaenderungssperreNachWortlaut` sagt zu einer Abänderung, die weniger als beantragt ausspricht, nichts (‚nicht geregelt‘); `abaenderungssperreNachRechtsprechung` nimmt das Minus als vom Antrag gedeckt auf (die Sperre greift nicht). Der Satz `abaenderungssperre_wortlaut_und_rechtsprechung` zeigt den Unterschied; RS0041605 bestätigt es für eine andere Räumungsfrist und RS0041595 für das Eheverfahren.

### Bindung nur an die tragenden Gründe des Aufhebungsbeschlusses
**Art:** Einschränkung

**Wortlaut:** § 499 Abs 2 ZPO (`NOR40243676`): „Das Gericht, an welches eine Rechtssache infolge Beschlusses des Berufungsgerichtes zu gänzlicher oder theilweiser neuer Verhandlung oder Entscheidung oder zur Durchführung des Berufungsverfahrens gelangt, ist hiebei an die rechtliche Beurtheilung gebunden, von welcher das Berufungsgericht bei seinem Beschlusse ausgegangen ist.“

**Rechtsprechung:** OGH RS0110248: »Die Bindung an eine in einem Aufhebungsbeschluss eines Rechtsmittelgerichts ausgeführte Rechtsansicht besteht nur insoweit, als diese Ausführungen für die Aufhebung maßgebend waren.«

**Modell:** `bindungNachWortlaut` bindet an die tragende Beurteilung und sagt zur bloßen Hilfsbegründung nichts (‚nicht geregelt‘); `bindungNachRechtsprechung` nimmt die Hilfsbegründung aus (RS0042271 sagt dasselbe). Der Satz `bindung499_wortlaut_und_rechtsprechung` zeigt den Unterschied.

### Keine Bindung des Revisionsgerichts und nach Ablehnung durch den Obersten Gerichtshof
**Art:** Höchstgericht

**Wortlaut:** § 499 Abs 2 ZPO (`NOR40243676`): „Das Gericht, an welches eine Rechtssache infolge Beschlusses des Berufungsgerichtes zu gänzlicher oder theilweiser neuer Verhandlung oder Entscheidung oder zur Durchführung des Berufungsverfahrens gelangt, ist hiebei an die rechtliche Beurtheilung gebunden, von welcher das Berufungsgericht bei seinem Beschlusse ausgegangen ist.“

**Rechtsprechung:** OGH RS0042168: »Die dritte Instanz ist an die Rechtsansicht eines unbekämpft gebliebenen Aufhebungsbeschlusses der zweiten Instanz nicht gebunden (Rkv 32/58 = EvBl 1958/291 und die dort zitierte Rechtsprechung).«

**Modell:** `bindungNachWortlaut` sagt zum Obersten Gerichtshof nichts (‚nicht geregelt‘); `bindungNachRechtsprechung` bindet ihn nicht (`ausgeschlossen`) und löst auch das Erstgericht, wenn der Oberste Gerichtshof die Rechtsansicht bereits überprüft und nicht gebilligt hat (RS0042279). Für das Berufungsgericht in diesem Fall sagt der Rechtssatz nichts (‚nicht geregelt‘).

### Revision trotz des Ausspruchs, die Revision sei jedenfalls unzulässig
**Art:** Ergänzung

**Wortlaut:** § 500 Abs 4 Satz 1 ZPO (`NOR40146967`): „Gegen die Aussprüche nach Abs. 2 Z 1 und 2 findet kein Rechtsmittel statt.“

**Rechtsprechung:** OGH RS0042424: »Der Ausspruch des Berufungsgerichts gemäß § 500 Abs 2 Z 2 ZPO, die Revision sei jedenfalls unzulässig, hat bloß belehrenden Charakter und bindet weder die Parteien noch die Gerichte; er hindert deshalb den Betroffenen nicht, dennoch dagegen Revision zu erheben, wenn er den Ausspruch des Berufungsgerichts für unrichtig hält«

**Modell:** `rechtsmittelGegenAusspruch` gibt für den Ausspruch nach Z 2 `ausgeschlossen` und sagt zur Revision gegen das Urteil nichts; `revisionTrotzAusspruchZ2` führt den Rechtssatz (`besteht`, wenn der Betroffene den Ausspruch für unrichtig hält). Der Satz `ausspruchZ2_wortlaut_und_rechtssatz` zeigt beides.

### Bindung des Obersten Gerichtshofs an die Bewertung, außer bei offenkundiger Fehlbewertung
**Art:** Einschränkung

**Wortlaut:** § 500 Abs 4 Satz 1 ZPO (`NOR40146967`): „Gegen die Aussprüche nach Abs. 2 Z 1 und 2 findet kein Rechtsmittel statt.“

**Rechtsprechung:** OGH RS0118748: »Das Berufungsgericht darf den Wert des Entscheidungsgegenstands - bezogen auf den objektiven Wert der Streitsache - weder übermäßig hoch noch übermäßig niedrig ansetzen; ist eine solche Fehlbewertung offenkundig, dann ist der Oberste Gerichtshof daran nicht gebunden.«

**Modell:** Der Text schließt ein Rechtsmittel gegen den Ausspruch aus (`rechtsmittelGegenAusspruch`), sagt aber nicht, ob der Oberste Gerichtshof an die Bewertung gebunden ist; `bewertungBindetOberstenGerichtshof` bindet ihn nach RS0042385 und löst ihn bei offenkundiger Fehlbewertung (RS0109332 spricht von offenbarer Unterbewertung). Ob die Fehlbewertung offenkundig ist, ist eine Eingabe ohne Voreinstellung.

### Keine Bindung an die Bewertung durch den Kläger
**Art:** Ergänzung

**Wortlaut:** § 500 Abs 3 Satz 1 ZPO (`NOR40146967`): „Bei den Aussprüchen nach Abs. 2 Z 1 sind die §§ 54 Abs. 2, 55 Abs. 1 bis 3, 56 Abs. 3, 57, 58 JN sinngemäß anzuwenden.“

**Rechtsprechung:** OGH RS0043252: »Das Berufungsgericht ist an die Bewertung durch den Kläger (§ 56 Abs 2 JN) nicht gebunden.«

**Modell:** Der Verweis nennt § 56 Abs 2 JN nicht und sagt zur Bindung an die Bewertung des Klägers nichts (‚nicht geregelt‘); `bindungAnBewertungDesKlaegers` führt den Rechtssatz (`ausgeschlossen`). Der Satz `bewertung500_beispiele` zeigt das.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Sofern nicht die Bestimmungen der §§ 494, 495 und 496 zur Anwendung kommen‘ (§ 497 Abs 1):** Was gilt, wenn eine davon zur Anwendung kommt, sagt § 497 nicht; das Modell sagt ‚nicht geregelt‘ (die Sachentscheidung statt der Zurückverweisung steht in § 496 Abs 3).
* **‚Erfordern‘ (§ 497 Abs 2):** Ob ein Streitpunkt nach den Berufungsanträgen eine Erörterung und Beurteilung in zweiter Instanz erfordert, ist eine Wertung; das Modell führt sie als Eingabe ohne Voreinstellung.
* **‚Berichtigung durch die Berufungsverhandlung‘ (§ 498 Abs 1):** Was als Berichtigung der erstinstanzlichen Ergebnisse gilt, sagt der Text nicht; das Modell führt sie als Eingabe.
* **‚Nötigenfalls‘ (§ 498 Abs 2 Satz 1):** Wann eine mündliche Verhandlung über die vom Widerspruch betroffenen Feststellungen nötig ist, sagt der Text nicht; das ist eine Eingabe ohne Voreinstellung.
* **Verweisung nach § 499 Abs 1 und § 479 (§ 499 Abs 3):** § 479 knüpft an die Verweisung nach § 478; Abs 3 ordnet die Anwendung für die Einleitung der neuen Verhandlung an. Das Modell setzt die Verweisung nach Abs 1 der nach § 478 gleich (Eingabe `zurueckverwiesenNach499Abs1` von `einleitungDerNeuenVerhandlung`).
* **‚Das Gleiche gilt‘ (§ 499 Abs 4):** Ob sich der Satz nur auf die Einleitung der neuen Verhandlung (Abs 3) oder auch auf Beschlussform und Bindung (Abs 1 und 2) bezieht, sagt der Text nicht; das Modell führt beide Lesarten (`LesartAbs4`) als Eingabe ohne Voreinstellung. Der Satz `wiederaufnahme499_lesarten` zeigt, was sie unterscheidet.
* **Zulässigkeit der Revision (§ 500 Abs 2 Z 2 und 3):** Ob die Revision jedenfalls unzulässig ist oder die ordentliche Revision zulässig ist, richtet sich nach § 502; das gehört nicht zu diesem Paket, das Modell führt es als Eingabe.
* **‚Kurz zu begründen‘ (§ 500 Abs 3 Satz 3):** Wie kurz, sagt der Text nicht; das Modell führt nur die Pflicht zur Begründung.
* **‚Stichhältig‘ und ‚zutreffend‘ (§ 500a Satz 2), ‚erforderlich‘ (§ 500a Satz 1):** Ob Rechtsmittelausführungen stichhältig und Entscheidungsgründe zutreffend sind und was zum Verständnis erforderlich ist, sind Wertungen; das Modell führt sie als Eingaben ohne Voreinstellung.

## Befunde

Das Modul `Berufungsurteil497` bildet §§ 497 bis 500a in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Urteil in der Sache (`urteil497_beispiele`, `streitpunkt497_beispiele`, `abaenderungssperre_wortlaut_und_rechtsprechung`, `entscheidungsform497_beispiele`):** Das Urteil in der Sache ergeht, wenn weder § 494 noch § 495 noch § 496 zur Anwendung kommt; abgeändert wird nur, soweit beantragt, ein Minus gilt als gedeckt.
* **Grundlage der Entscheidung (`bindung498_beispiele`, `anfechtung498_beispiele`, `widerspruch498_beispiele`):** Das Berufungsgericht legt unbekämpfte erstinstanzliche Ergebnisse zugrunde, soweit sie nicht in der Verhandlung berichtigt wurden; eine Abweichung von einer Außerstreitstellung nimmt es nur bei ausdrücklicher Rüge wahr; über den Widerspruch gegen das Protokoll entscheidet es, nötigenfalls nach mündlicher Verhandlung.
* **Zurückverweisung und Bindung (`zurueckverweisung499_beispiele`, `bindung499_wortlaut_und_rechtsprechung`, `bindung499_rechtsprechung_engt_ein`, `einleitung499_wie_479`, `wiederaufnahme499_lesarten`):** Die Zurückverweisung in den Fällen der §§ 494 und 496 ergeht durch Beschluss; das Gericht ist an die tragende rechtliche Beurteilung gebunden, nach der Rechtsprechung aber nicht an Hilfsbegründungen und nicht, wenn der Oberste Gerichtshof sie nicht gebilligt hat.
* **Aussprüche (`zustellung500_beispiele`, `wertstufen500_beispiele`, `ausspruch500_beispiele`, `bindungZ2_500_beispiele`, `rechtsmittel500_beispiele`, `ausspruchZ2_wortlaut_und_rechtssatz`, `bewertung500_beispiele`, `nachtrag500_beispiele`):** Das Urteil ist schriftlich zuzustellen; bei einem nicht in einem Geldbetrag bestehenden Gegenstand ist der Wert in den Stufen 5 000 und 30 000 Euro auszusprechen, dazu entweder die jedenfalls unzulässige Revision oder die Zulässigkeit der ordentlichen Revision.
* **Begründungserleichterung (`begruendung500a_beispiele`):** Das Berufungsgericht kann die Wiedergabe des Vorbringens beschränken und sich bei zutreffenden Gründen des Ersturteils mit kurzer Begründung begnügen; § 417a ist nicht anzuwenden.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss).
* Bei Sperren und Bindungen (Abänderungssperre, Bindung an die rechtliche Beurteilung) bedeutet `besteht`, dass die Sperre oder Bindung greift, und `ausgeschlossen`, dass sie nicht greift.
* ‚Nur wenn‘ nennt eine notwendige Bedingung: Fehlt sie, ist die Folge `ausgeschlossen`; ist sie erfüllt, bleibt es ‚nicht geregelt‘.
* Die Werte nach § 500 Abs 2 Z 1 gelten in ganzen Euro; Bruchteile eines Euro und die Bewertungsregeln der §§ 54 bis 58 JN sind nicht modelliert (der Verweis steht in `bewertungsvorschriftenAnzuwenden`).
* Die Rechtssätze zu § 500 (10 von 295) und § 499 (10 von 30) sind nur ein Ausschnitt; die Aussprüche und die Bindung sind nicht anhand der Gesamtrechtsprechung ausgelegt.
* Der Rechtssatz RS0042424 nennt die Revisionsgrenze von 50.000 S; der heutige Betrag ist nicht Teil des Modells.

## Mutationstest

`tools/mutiere.py` (-j 2): 76 Mutanten, 75 gültig, 74 getötet, 1 überlebt, 1 ungültig. Sätze ohne brechenden Mutanten (6 von 24): `abaenderungssperre_wortlaut_und_rechtsprechung`, `abaenderungssperre_rechtsprechung_engt_ein`, `zurueckverweisung499_beispiele`, `bindung499_rechtsprechung_engt_ein`, `bindungZ2_500_beispiele`, `rechtsmittel500_beispiele`. Definitionen ohne Killer: keine. Der eine Überlebende vertauscht die Argumente von `Wertung.und` (`begnuegenMitKurzbegruendung`): gleichwertig, weil `Wertung.und` kommutativ ist. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (ein Zweig geändert, `ausWertung` gegen `befugnis` getauscht, bei Parametern mit Unterstrich der Parameter wirksam gemacht) und von einem Satz des Moduls gebrochen: `abaenderungssperreNachWortlaut` und `abaenderungssperreNachRechtsprechung` (`abaenderungssperre_wortlaut_und_rechtsprechung`), `wuerdigungsgrundlage` (`widerspruch498_beispiele`), `zurueckverweisungDurchBeschluss` (`zurueckverweisung499_beispiele`), `bindungNachWortlaut` (`bindung499_wortlaut_und_rechtsprechung`, `bindung499_rechtsprechung_engt_ein`), `wertausspruchNachZ1` (`wertstufen500_beispiele`), `ausspruchJedenfallsUnzulaessig` und `ausspruchOrdentlicheRevision` (`ausspruch500_beispiele`), `bindungDesAusspruchsNachZ2` (`bindungZ2_500_beispiele`), `rechtsmittelGegenAusspruch` (`rechtsmittel500_beispiele`, `ausspruchZ2_wortlaut_und_rechtssatz`), `unrichtigkeitZ3GeltendZuMachen` (`rechtsmittel500_beispiele`), `bewertungBindetOberstenGerichtshof` (`bewertung500_beispiele`), `wiedergabeBeschraenkbar` (`begruendung500a_beispiele`). Damit sind alle sechs Sätze ohne brechenden Mutanten gebunden.

**Nachlauf nach dem Review (19. Dezember 2026, `tools/mutiere.py --def abweichungVonAusserstreitstellungWahrnehmbar`, `-j 2`):** Diese Definition wurde nach dem Review geändert (‚nur im Falle‘ als notwendige Bedingung: mit Rüge ‚nicht geregelt‘, ohne Rüge `ausgeschlossen`): 2 Mutanten, 2 gültig, 2 getötet, 0 überlebt, 0 ungültig.

## Nicht modelliert

Nicht abgebildet sind die Rechtssätze zur Revision, zum Rekurs und zum Exekutionsverfahren (RS0042129, RS0005698, RS0110055, RS0042155, RS0041854, RS0119442, RS0123827, RS0002321, RS0042438, RS0041336), der Sozialrechtssonderfall (RS0042141), der Urteilsinhalt und die Auslegung eines Antrags (RS0041828, RS0039526), die Abgrenzung der Tatfrage von der Rechtsfrage (RS0111996, RS0118759) und der Treffer zum Firmenrecht (RI0100008). Alle Stellen der §§ 497 bis 500a sind modelliert.


Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 497 bis 500a ZPO, OGH RS0040805, RS0041605, RS0042271, RS0110248, RS0042168, RS0042279, RS0042424, RS0042385, RS0118748, RS0043252, RS0041371, RS0037899, RS0122301 | `abaenderungssperre_wortlaut_und_rechtsprechung`, `bindung499_wortlaut_und_rechtsprechung`, `wiederaufnahme499_lesarten`, `ausspruchZ2_wortlaut_und_rechtssatz`, `wertstufen500_beispiele`, `begruendung500a_beispiele`

namespace AustrianLawLean.ZPO.Berufungsurteil497

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)

/-! ## Urteil in der Sache (§ 497) -/

/-- **§ 497 Abs 1 Satz 1 und 2:** Sofern nicht die §§ 494, 495 und 496 zur Anwendung kommen, erkennt das Berufungsgericht durch Urteil in der Sache selbst. `besteht`: Das Urteil in der Sache ergeht (keiner der drei Paragraphen kommt zur Anwendung); kommt einer davon zur Anwendung, regelt § 497 nichts (‚nicht geregelt‘; die Sachentscheidung statt der Zurückverweisung steht in § 496 Abs 3).
    * @key p497/abs1/satz1
    * @key p497/abs1/satz2 -/
def urteilInDerSache (kommt494Zur kommt495Zur kommt496Zur : Bool) : Ausgang :=
  if kommt494Zur || kommt495Zur || kommt496Zur then .nichtGeregelt else .besteht

/-- **§ 497 Abs 2:** Die Entscheidung hat alle Streitpunkte zu umfassen, die einen zuerkannten oder aberkannten Anspruch betreffen und nach den Berufungsanträgen eine Erörterung und Beurteilung in zweiter Instanz erfordern. `besteht`: Der Streitpunkt ist zu umfassen (Anspruch betroffen, Erörterung erforderlich); ob die Erörterung erforderlich ist, ist eine Wertung ohne Voreinstellung; betrifft der Streitpunkt keinen zuerkannten oder aberkannten Anspruch, ist es ‚nicht geregelt‘.
    * @key p497/abs2 -/
def streitpunktZuUmfassen (betrifftZuerkanntenOderAberkanntenAnspruch : Bool)
    (erfordertErorterungNachBerufungsantraegen : Wertung) : Ausgang :=
  if betrifftZuerkanntenOderAberkanntenAnspruch then Ausgang.ausWertung erfordertErorterungNachBerufungsantraegen
  else .nichtGeregelt

/-- Das Verhältnis einer Abänderung zum Berufungsantrag. -/
inductive UmfangDerAenderung where
  /-- Die Abänderung geht über den Berufungsantrag hinaus. -/
  | ueberDenAntragHinaus
  /-- Die Abänderung spricht weniger aus, als beantragt ist (ein Minus zum Antrag). -/
  | minusZumAntrag
  /-- Die Abänderung hält sich im beantragten Umfang. -/
  | vomAntragGedeckt
  deriving DecidableEq, Repr

/-- **§ 497 Abs 3 (Wortlaut):** Das Urteil erster Instanz darf nur soweit abgeändert werden, als eine Abänderung beantragt ist. `besteht`: Die Sperre greift (Abänderung über den Antrag hinaus); `ausgeschlossen`: Sie greift nicht (die Abänderung ist beantragt); zu einem Minus sagt der Text nichts (‚nicht geregelt‘).
    * @key p497/abs3 -/
def abaenderungssperreNachWortlaut (u : UmfangDerAenderung) : Ausgang :=
  match u with
  | .ueberDenAntragHinaus => .besteht
  | .minusZumAntrag => .nichtGeregelt
  | .vomAntragGedeckt => .ausgeschlossen

/-- **§ 497 Abs 3 nach der Rechtsprechung** (OGH RS0040805, RS0041605; auch im Eheverfahren RS0041595): Ein Minus zum Berufungsantrag ist vom Antrag gedeckt, die Sperre greift dann nicht (`ausgeschlossen`); sonst wie nach dem Wortlaut.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 497 Abs 3. -/
def abaenderungssperreNachRechtsprechung (u : UmfangDerAenderung) : Ausgang :=
  match u with
  | .ueberDenAntragHinaus => .besteht
  | .minusZumAntrag => .ausgeschlossen
  | .vomAntragGedeckt => .ausgeschlossen

/-- Die einheitliche Entscheidung über die Berufung ergeht als Urteil, wenn sie einen urteilsmäßigen Ausspruch enthält (OGH RS0042144): `besteht`, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 497. -/
def einheitlicheEntscheidungAlsUrteil (urteilsmaessigerAusspruchVorhanden : Bool) : Ausgang :=
  if urteilsmaessigerAusspruchVorhanden then .besteht else .nichtGeregelt

/-- Bedingte Entscheidungen sind unzulässig (OGH RS0006324): `ausgeschlossen` für eine bedingte Entscheidung, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 497. -/
def bedingteEntscheidungZulaessig (entscheidungIstBedingt : Bool) : Ausgang :=
  if entscheidungIstBedingt then .ausgeschlossen else .nichtGeregelt

/-! ## Grundlage der Entscheidung (§ 498) -/

/-- Das Verhältnis einer erstinstanzlichen Feststellung zu den Berufungsgründen. -/
inductive Beruehrung498 where
  /-- Weder ausdrücklich noch mittelbar bekämpft (OGH RS0042163). -/
  | nichtBeruehrt
  /-- Ausdrücklich bekämpft. -/
  | ausdruecklichBekaempft
  /-- Mittelbar bekämpft. -/
  | mittelbarBekaempft
  deriving DecidableEq, Repr

/-- **§ 498 Abs 1:** Das Berufungsgericht hat seiner Entscheidung die in den erstrichterlichen Prozessakten und im Urteil festgestellten, durch die geltend gemachten Berufungsgründe nicht berührten Ergebnisse zugrunde zu legen, soweit sie nicht durch die Berufungsverhandlung selbst eine Berichtigung erfahren haben. `besteht`: zugrunde zu legen (nicht berührt, nicht berichtigt); `ausgeschlossen`: nicht mehr, wenn die Berufungsverhandlung sie berichtigt hat; berührte Feststellungen und solche, die nicht festgestellt sind, regelt der Satz nicht (‚nicht geregelt‘).
    * @key p498/abs1 -/
def zugrundeZulegen (festgestelltInErsterInstanz : Bool) (b : Beruehrung498)
    (berichtigtInBerufungsverhandlung : Bool) : Ausgang :=
  if !festgestelltInErsterInstanz then .nichtGeregelt
  else match b with
    | .nichtBeruehrt => if berichtigtInBerufungsverhandlung then .ausgeschlossen else .besteht
    | .ausdruecklichBekaempft => .nichtGeregelt
    | .mittelbarBekaempft => .nichtGeregelt

/-- Die Abweichung des Erstgerichts von einer Außerstreitstellung (§ 266 Abs 1) nimmt das Berufungsgericht nur im Falle ausdrücklicher Rüge wahr (OGH RS0040118): ‚nur im Falle‘ nennt eine notwendige Bedingung. Ohne ausdrückliche Rüge ist die Wahrnehmung `ausgeschlossen` (bei bloßer Rechtsrüge ist von den Feststellungen auszugehen); mit ausdrücklicher Rüge folgt daraus allein keine Wahrnehmungspflicht (‚nicht geregelt‘).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 498 Abs 1. -/
def abweichungVonAusserstreitstellungWahrnehmbar (ausdruecklichGeruegt : Bool) : Ausgang :=
  if ausdruecklichGeruegt then .nichtGeregelt else .ausgeschlossen

/-- Zieht das Berufungsgericht aus den erstgerichtlichen Feststellungen andere tatsächliche Schlüsse, ist keine Beweiswiederholung oder Beweisergänzung erforderlich (OGH RS0118191): `ausgeschlossen` (keine Pflicht), sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 498 Abs 1. -/
def beweiswiederholungErforderlich (ziehtAndereTatsaechlicheSchluesse : Bool) : Ausgang :=
  if ziehtAndereTatsaechlicheSchluesse then .ausgeschlossen else .nichtGeregelt

/-- Beschränkt der Kläger seine Anfechtung auf einen von mehreren Rechtsgründen, ist das Berufungsgericht daran gebunden (OGH RS0041570): `besteht` (die Bindung greift), sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 498. -/
def bindungAnAnfechtungsbeschraenkung (klaegerBeschraenktAufEinenRechtsgrund : Bool) : Ausgang :=
  if klaegerBeschraenktAufEinenRechtsgrund then .besteht else .nichtGeregelt

/-- Eine in der Berufung nicht aufrechterhaltene Einwendung der Sittenwidrigkeit darf das Berufungsgericht nicht von Amts wegen aufgreifen (OGH RS0016453): `ausgeschlossen`, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 498. -/
def vonAmtsWegenAufzugreifen (sittenwidrigkeitInBerufungNichtAufrechterhalten : Bool) : Ausgang :=
  if sittenwidrigkeitInBerufungNichtAufrechterhalten then .ausgeschlossen else .nichtGeregelt

/-- Das Berufungsgericht darf von den erstinstanzlichen Feststellungen in Wahrnehmung der Beweisrüge nur abgehen, wenn es alle erforderlichen Beweise selbst wiederholt oder das Protokoll unter der Voraussetzung des § 281a verlesen hat (OGH RS0042151): Fehlt beides, ist das Abgehen `ausgeschlossen`; ist eines gegeben, bleibt es ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 498. -/
def abgehenVonFeststellungenInDerBeweisruege (beweiseSelbstWiederholt protokollNach281aVerlesen : Bool) : Ausgang :=
  if beweiseSelbstWiederholt || protokollNach281aVerlesen then .nichtGeregelt else .ausgeschlossen

/-- **§ 498 Abs 2 Satz 1:** Welche Bedeutung dem rechtzeitig erhobenen Widerspruch gegen einzelne Feststellungen eines Protokolls erster Instanz beizumessen ist, hat das Berufungsgericht, nötigenfalls nach mündlicher Verhandlung über die betroffenen Feststellungen und Angaben, zu beurteilen. `besteht`: Das Berufungsgericht hat zu beurteilen (Widerspruch rechtzeitig erhoben); ohne rechtzeitigen Widerspruch ‚nicht geregelt‘.
    * @key p498/abs2/satz1 -/
def bedeutungDesWiderspruchsZuBeurteilen (widerspruchRechtzeitigErhoben : Bool) : Ausgang :=
  if widerspruchRechtzeitigErhoben then .besteht else .nichtGeregelt

/-- **§ 498 Abs 2 Satz 1 (mündliche Verhandlung):** Die Beurteilung des Widerspruchs erfolgt nötigenfalls nach mündlicher Verhandlung über die betroffenen Feststellungen. `besteht`, wenn die Verhandlung nötig ist (Wertung ohne Voreinstellung), sonst ‚nicht geregelt‘; ohne rechtzeitigen Widerspruch ‚nicht geregelt‘.
    * @key p498/abs2/satz1 -/
def muendlicheVerhandlungUeberWiderspruch (widerspruchRechtzeitigErhoben : Bool) (verhandlungNoetig : Wertung) : Ausgang :=
  if widerspruchRechtzeitigErhoben then Ausgang.ausWertung verhandlungNoetig else .nichtGeregelt

/-- Die Grundlagen der Würdigung des Widerspruchs. -/
inductive Wuerdigungsgrundlage498 where
  /-- Die Ergebnisse des Berufungsverfahrens. -/
  | ergebnisseDesBerufungsverfahrens
  /-- Alle sonstigen Umstände. -/
  | sonstigeUmstaende
  /-- Allein der Inhalt des Protokolls. -/
  | nurProtokollinhalt
  deriving DecidableEq, Repr

/-- **§ 498 Abs 2 Satz 2:** Die Beurteilung (§ 488) erfolgt unter sorgfältiger Würdigung der Ergebnisse des Berufungsverfahrens und aller sonstigen Umstände: `besteht` für beide Grundlagen; die Würdigung allein nach dem Protokollinhalt nennt der Text nicht (‚nicht geregelt‘).
    * @key p498/abs2/satz2 -/
def wuerdigungsgrundlage (g : Wuerdigungsgrundlage498) : Ausgang :=
  match g with
  | .ergebnisseDesBerufungsverfahrens => .besteht
  | .sonstigeUmstaende => .besteht
  | .nurProtokollinhalt => .nichtGeregelt

/-! ## Zurückverweisung und Bindung (§ 499) -/

/-- Die Fälle der Zurückverweisung. -/
inductive Fall499 where
  /-- Zurückverweisung nach § 494. -/
  | fall494
  /-- Zurückverweisung nach § 496. -/
  | fall496
  /-- Ein anderer Fall. -/
  | andererFall
  deriving DecidableEq, Repr

/-- **§ 499 Abs 1 Satz 1 und 2:** Die Zurückverweisung der Rechtssache an das Gericht erster Instanz geschieht in den Fällen der §§ 494 und 496 mittels Beschlusses: `besteht` für beide Fälle, bei anderen Fällen ‚nicht geregelt‘.
    * @key p499/abs1/satz1
    * @key p499/abs1/satz2 -/
def zurueckverweisungDurchBeschluss (f : Fall499) : Ausgang :=
  match f with
  | .fall494 => .besteht
  | .fall496 => .besteht
  | .andererFall => .nichtGeregelt

/-- Das Gericht, dem gegenüber sich die Frage der Bindung stellt. -/
inductive Adressat499 where
  /-- Das Gericht erster Instanz. -/
  | erstgericht
  /-- Das Berufungsgericht, an das die Sache zur Durchführung des Berufungsverfahrens gelangt. -/
  | berufungsgericht
  /-- Der Oberste Gerichtshof als dritte Instanz. -/
  | oberstesGericht
  deriving DecidableEq, Repr

/-- Die rechtliche Beurteilung im Aufhebungsbeschluss. -/
inductive Beurteilung499 where
  /-- Die für die Aufhebung maßgebende Beurteilung. -/
  | tragendeBeurteilung
  /-- Eine bloße Hilfsbegründung, die zur Aufhebung nicht erforderlich ist. -/
  | hilfsbegruendung
  deriving DecidableEq, Repr

/-- **§ 499 Abs 2 (Wortlaut):** Das Gericht, an das die Rechtssache gelangt, ist an die rechtliche Beurteilung gebunden, von der das Berufungsgericht bei seinem Beschluss ausgegangen ist. `besteht`: Die Bindung greift (Erstgericht oder Berufungsgericht, tragende Beurteilung); zum Obersten Gerichtshof und zur bloßen Hilfsbegründung sagt der Text nichts (‚nicht geregelt‘).
    * @key p499/abs2 -/
def bindungNachWortlaut (a : Adressat499) (b : Beurteilung499) : Ausgang :=
  match a, b with
  | .oberstesGericht, _ => .nichtGeregelt
  | _, .hilfsbegruendung => .nichtGeregelt
  | .erstgericht, .tragendeBeurteilung => .besteht
  | .berufungsgericht, .tragendeBeurteilung => .besteht

/-- **§ 499 Abs 2 nach der Rechtsprechung** (OGH RS0110248, RS0042271, RS0042168, RS0042279, RS0042173): Der Oberste Gerichtshof ist nicht gebunden, eine bloße Hilfsbegründung bindet nicht; das Erstgericht ist nicht gebunden, wenn der Oberste Gerichtshof die Rechtsansicht bereits überprüft und nicht gebilligt hat (`oberstgerichtlichNichtGebilligt`); für das Berufungsgericht sagt der Rechtssatz in diesem Fall nichts (‚nicht geregelt‘). Sonst bindet die tragende Beurteilung.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 499 Abs 2. -/
def bindungNachRechtsprechung (a : Adressat499) (b : Beurteilung499) (oberstgerichtlichNichtGebilligt : Bool) : Ausgang :=
  match a, b with
  | .oberstesGericht, _ => .ausgeschlossen
  | _, .hilfsbegruendung => .ausgeschlossen
  | .erstgericht, .tragendeBeurteilung => if oberstgerichtlichNichtGebilligt then .ausgeschlossen else .besteht
  | .berufungsgericht, .tragendeBeurteilung => if oberstgerichtlichNichtGebilligt then .nichtGeregelt else .besteht

/-- **§ 499 Abs 3 Satz 1 und 2:** Für die Einleitung der neuen Verhandlung nach der Zurückverweisung gilt § 479: Das Ergebnis ist das von `Berufungsverhandlung479.tagsatzungAnzuberaumen`, wobei die Zurückverweisung nach Abs 1 der Verweisung nach § 478 gleichgesetzt wird. Ohne Zurückverweisung ‚nicht geregelt‘.
    * @key p499/abs3/satz1
    * @key p499/abs3/satz2 -/
def einleitungDerNeuenVerhandlung (zurueckverwiesenNach499Abs1 rechtskraftvorbehalt rechtskraftEingetreten : Bool) : Ausgang :=
  if zurueckverwiesenNach499Abs1 then
    Berufungsverhandlung479.tagsatzungAnzuberaumen true rechtskraftvorbehalt rechtskraftEingetreten
  else .nichtGeregelt

/-- Die Lesarten von ‚Das Gleiche gilt‘ in Abs 4. -/
inductive LesartAbs4 where
  /-- Der Satz bezieht sich nur auf die Einleitung der neuen Verhandlung nach § 479 (Abs 3). -/
  | nurEinleitungNach479
  /-- Der Satz bezieht sich auf alle Wirkungen der Abs 1 bis 3 (Beschlussform, Bindung, Einleitung). -/
  | wirkungenWieAbs1Bis3
  deriving DecidableEq, Repr

/-- Die Wirkungen der Zurückverweisung nach Abs 1 bis 3. -/
inductive Wirkung499 where
  /-- Die Zurückverweisung ergeht durch Beschluss (Abs 1). -/
  | beschlussform
  /-- Das Gericht ist an die rechtliche Beurteilung gebunden (Abs 2). -/
  | bindung
  /-- Für die Einleitung der neuen Verhandlung gilt § 479 (Abs 3). -/
  | einleitungNach479
  deriving DecidableEq, Repr

/-- **§ 499 Abs 4:** Das Gleiche gilt, wenn das Berufungsgericht das Urteil, durch das eine Wiederaufnahmsklage als unzulässig erkannt wurde, abändert und die Verhandlung in erster Instanz auf die Frage der Zulässigkeit der Wiederaufnahme beschränkt war. `besteht`: Die Wirkung gilt (beide Voraussetzungen erfüllt, nach der gewählten Lesart); fehlt eine Voraussetzung oder erfasst die Lesart die Wirkung nicht, ist es ‚nicht geregelt‘.
    * @key p499/abs4 -/
def gleichesBeiWiederaufnahmsklage (urteilUeberUnzulaessigkeitAbgeaendert verhandlungErsterInstanzBeschraenkt : Bool)
    (l : LesartAbs4) (w : Wirkung499) : Ausgang :=
  if !(urteilUeberUnzulaessigkeitAbgeaendert && verhandlungErsterInstanzBeschraenkt) then .nichtGeregelt
  else match l, w with
    | .nurEinleitungNach479, .einleitungNach479 => .besteht
    | .nurEinleitungNach479, .beschlussform => .nichtGeregelt
    | .nurEinleitungNach479, .bindung => .nichtGeregelt
    | .wirkungenWieAbs1Bis3, _ => .besteht

/-! ## Zustellung und Aussprüche (§ 500) -/

/-- **§ 500 Abs 1:** Das Urteil oder der Beschluss des Berufungsgerichts, wodurch die Berufung erledigt wird, ist den Parteien stets in schriftlicher Ausfertigung zuzustellen: `besteht`, wenn die Entscheidung die Berufung erledigt, sonst ‚nicht geregelt‘.
    * @key p500/abs1 -/
def zustellungInSchriftlicherAusfertigung (erledigtDieBerufung : Bool) : Ausgang :=
  if erledigtDieBerufung then .besteht else .nichtGeregelt

/-- **§ 500 Abs 2 Satz 1:** Das Berufungsgericht hat die Aussprüche in seinem Urteil zu treffen: `besteht` für ein Urteil, sonst ‚nicht geregelt‘.
    * @key p500/abs2/satz1 -/
def ausspruchImUrteil (entscheidungIstUrteil : Bool) : Ausgang :=
  if entscheidungIstUrteil then .besteht else .nichtGeregelt

/-- Der Entscheidungsgegenstand nach § 500 Abs 2 Z 1. -/
inductive Entscheidungsgegenstand where
  /-- Er besteht ausschließlich in einem Geldbetrag. -/
  | ausschliesslichGeldbetrag
  /-- Er besteht nicht ausschließlich in einem Geldbetrag. -/
  | andererGegenstand
  deriving DecidableEq, Repr

/-- **§ 500 Abs 2 Z 1 Satz 1:** Besteht der Entscheidungsgegenstand nicht ausschließlich in einem Geldbetrag, ist der Wert auszusprechen: `besteht`; bei einem reinen Geldbetrag regelt die Bestimmung nichts (‚nicht geregelt‘).
    * @key p500/abs2/z1/satz1 -/
def wertausspruchNachZ1 (g : Entscheidungsgegenstand) : Ausgang :=
  match g with
  | .andererGegenstand => .besteht
  | .ausschliesslichGeldbetrag => .nichtGeregelt

/-- Die Wertstufen des Ausspruchs. -/
inductive Wertstufe where
  /-- Der Wert übersteigt 5 000 Euro nicht. -/
  | hoechstens5000
  /-- Der Wert übersteigt 5 000 Euro, aber nicht 30 000 Euro. -/
  | ueber5000Bis30000
  /-- Der Wert übersteigt 30 000 Euro. -/
  | ueber30000
  deriving DecidableEq, Repr

/-- **§ 500 Abs 2 Z 1 lit a und b:** Der Wert (in ganzen Euro) übersteigt 5 000 Euro oder nicht, bei Übersteigen auch 30 000 Euro oder nicht: Die Stufe ist der richtige Inhalt des Ausspruchs.
    * @key p500/abs2/z1/lita
    * @key p500/abs2/z1/litb -/
def wertstufe (wertInEuro : Nat) : Wertstufe :=
  if wertInEuro > 30000 then .ueber30000
  else if wertInEuro > 5000 then .ueber5000Bis30000
  else .hoechstens5000

/-- **§ 500 Abs 2 Z 1 lit b (Pflicht):** Der Ausspruch über 30 000 Euro ist nur bei Übersteigen von 5 000 Euro zu treffen: `besteht` darüber, sonst `ausgeschlossen` (‚bei Übersteigen von 5 000 Euro auch‘).
    * @key p500/abs2/z1/litb -/
def ausspruchUeber30000Noetig (wertInEuro : Nat) : Ausgang :=
  if wertInEuro > 5000 then .besteht else .ausgeschlossen

/-- **§ 500 Abs 2 Z 2:** Auszusprechen ist, dass die Revision nach § 502 Abs 2 jedenfalls unzulässig ist, falls dies — auch unter Bedachtnahme auf § 502 Abs 4 und 5 — zutrifft. `besteht`: Der Ausspruch ist zu treffen (trifft zu); ob die Revision jedenfalls unzulässig ist, bestimmt § 502 und geht als Wertung ohne Voreinstellung ein; sonst ‚nicht geregelt‘.
    * @key p500/abs2/z2 -/
def ausspruchJedenfallsUnzulaessig (revisionJedenfallsUnzulaessig : Wertung) : Ausgang :=
  Ausgang.ausWertung revisionJedenfallsUnzulaessig

/-- **§ 500 Abs 2 Z 3:** Falls Z 2 nicht zutrifft, ist auszusprechen, ob die ordentliche Revision nach § 502 Abs 1 zulässig ist oder nicht. `besteht`: Der Ausspruch ist zu treffen (Z 2 trifft nicht zu); `ausgeschlossen`: Z 2 trifft zu, ein Ausspruch nach Z 3 ist nicht vorgesehen (‚falls‘); die Wertung zu Z 2 hat keine Voreinstellung.
    * @key p500/abs2/z3 -/
def ausspruchOrdentlicheRevision (z2Trifft : Wertung) : Ausgang :=
  befugnis (Wertung.nicht z2Trifft)

/-- **§ 500 Abs 3 Satz 1:** Bei den Aussprüchen nach Abs 2 Z 1 sind die §§ 54 Abs 2, 55 Abs 1 bis 3, 56 Abs 3, 57 und 58 JN sinngemäß anzuwenden: `besteht` für den Ausspruch nach Z 1, sonst ‚nicht geregelt‘. Der Inhalt der Bewertungsvorschriften ist nicht modelliert.
    * @key p500/abs3/satz1 -/
def bewertungsvorschriftenAnzuwenden (istAusspruchNachAbs2Z1 : Bool) : Ausgang :=
  if istAusspruchNachAbs2Z1 then .besteht else .nichtGeregelt

/-- Das Berufungsgericht ist an die Bewertung durch den Kläger (§ 56 Abs 2 JN) nicht gebunden (OGH RS0043252): `ausgeschlossen`, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 500 Abs 3 Satz 1. -/
def bindungAnBewertungDesKlaegers (bewertetDurchKlaeger : Bool) : Ausgang :=
  if bewertetDurchKlaeger then .ausgeschlossen else .nichtGeregelt

/-- Ohne inneren Zusammenhang, wenn jeder Anspruch ein ganz verschiedenes Schicksal haben kann, findet keine Zusammenrechnung statt (OGH RS0037899): `ausgeschlossen`, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 500 Abs 3 Satz 1. -/
def zusammenrechnungMehrererAnsprueche (jederAnspruchGanzVerschiedenesSchicksal : Bool) : Ausgang :=
  if jederAnspruchGanzVerschiedenesSchicksal then .ausgeschlossen else .nichtGeregelt

/-- Betroffene, denen gegenüber der Ausspruch nach Z 2 wirken könnte. -/
inductive Betroffener500 where
  /-- Eine Partei. -/
  | partei
  /-- Ein Gericht. -/
  | gericht
  /-- Eine andere Stelle. -/
  | andereStelle
  deriving DecidableEq, Repr

/-- **§ 500 Abs 3 Satz 2:** Der Ausspruch nach Abs 2 Z 2 bindet weder die Parteien noch die Gerichte: `ausgeschlossen` (bindet nicht) für Parteien und Gerichte, für andere Stellen ‚nicht geregelt‘.
    * @key p500/abs3/satz2 -/
def bindungDesAusspruchsNachZ2 (b : Betroffener500) : Ausgang :=
  match b with
  | .partei => .ausgeschlossen
  | .gericht => .ausgeschlossen
  | .andereStelle => .nichtGeregelt

/-- **§ 500 Abs 3 Satz 3:** Der Ausspruch nach Abs 2 Z 3 ist kurz zu begründen: `besteht` für den Ausspruch nach Z 3, sonst ‚nicht geregelt‘.
    * @key p500/abs3/satz3 -/
def begruendungDesAusspruchsZ3 (istAusspruchNachZ3 : Bool) : Ausgang :=
  if istAusspruchNachZ3 then .besteht else .nichtGeregelt

/-- Die Aussprüche nach § 500 Abs 2. -/
inductive Ausspruchsart500 where
  /-- Der Wertausspruch (Z 1). -/
  | z1
  /-- Der Ausspruch, die Revision sei jedenfalls unzulässig (Z 2). -/
  | z2
  /-- Der Ausspruch über die ordentliche Revision (Z 3). -/
  | z3
  deriving DecidableEq, Repr

/-- **§ 500 Abs 4 Satz 1:** Gegen die Aussprüche nach Abs 2 Z 1 und 2 findet kein Rechtsmittel statt (auch OGH RS0042410 zur Bewertung): `ausgeschlossen` für Z 1 und Z 2; für Z 3 regelt Satz 2 (‚nicht geregelt‘ hier).
    * @key p500/abs4/satz1 -/
def rechtsmittelGegenAusspruch (a : Ausspruchsart500) : Ausgang :=
  match a with
  | .z1 => .ausgeschlossen
  | .z2 => .ausgeschlossen
  | .z3 => .nichtGeregelt

/-- Der Rechtsbehelf, in dem die Unrichtigkeit eines Ausspruchs nach Z 3 geltend gemacht wird. -/
inductive Behelf500 where
  /-- Ein Antrag nach § 508. -/
  | antragNach508
  /-- Eine außerordentliche Revision (§ 505 Abs 4). -/
  | ausserordentlicheRevision
  /-- Die Beantwortung einer ordentlichen Revision (§§ 507, 507a). -/
  | beantwortungOrdentlicheRevision
  /-- Ein anderer Rechtsbehelf. -/
  | andererBehelf
  deriving DecidableEq, Repr

/-- **§ 500 Abs 4 Satz 2:** Die Unrichtigkeit eines Ausspruchs nach Abs 2 Z 3 kann außer in einem Antrag nach § 508 nur in einer außerordentlichen Revision beziehungsweise in der Beantwortung einer ordentlichen Revision geltend gemacht werden: `besteht` für die drei genannten Rechtsbehelfe, für jeden anderen `ausgeschlossen` (‚nur‘).
    * @key p500/abs4/satz2 -/
def unrichtigkeitZ3GeltendZuMachen (b : Behelf500) : Ausgang :=
  match b with
  | .antragNach508 => .besteht
  | .ausserordentlicheRevision => .besteht
  | .beantwortungOrdentlicheRevision => .besteht
  | .andererBehelf => .ausgeschlossen

/-- Hält der Betroffene den Ausspruch nach Z 2 für unrichtig, hindert ihn der Ausspruch nicht, dennoch Revision zu erheben (OGH RS0042424): `besteht`, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 500 Abs 3 Satz 2 und Abs 4 Satz 1. -/
def revisionTrotzAusspruchZ2 (haeltAusspruchFuerUnrichtig : Bool) : Ausgang :=
  if haeltAusspruchFuerUnrichtig then .besteht else .nichtGeregelt

/-- Der Oberste Gerichtshof ist an die Bewertung durch das Berufungsgericht gebunden (OGH RS0042385), außer bei offenkundiger Fehlbewertung (RS0118748, RS0109332): `besteht` (gebunden), wenn die Fehlbewertung nicht offenkundig ist, `ausgeschlossen` bei offenkundiger Fehlbewertung; ob sie offenkundig ist, ist eine Wertung ohne Voreinstellung.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 500 Abs 2 Z 1 und Abs 4 Satz 1. -/
def bewertungBindetOberstenGerichtshof (offenkundigeFehlbewertung : Wertung) : Ausgang :=
  match offenkundigeFehlbewertung with
  | .nein => .besteht
  | .ja => .ausgeschlossen
  | .offen => .offen

/-- Fehlt ein für die Beurteilung der Anfechtbarkeit notwendiger Ausspruch, hat ihn das Gericht zweiter Instanz in sinngemäßer Anwendung des § 420 (bis 23. Dezember 2026 § 423) nachzutragen (OGH RS0041371): `besteht`, wenn er fehlt, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 500 Abs 2. -/
def fehlenderAusspruchNachzutragen (notwendigerAusspruchFehlt : Bool) : Ausgang :=
  if notwendigerAusspruchFehlt then .besteht else .nichtGeregelt

/-! ## Begründungserleichterung (§ 500a) -/

/-- **§ 500a Satz 1:** In der Ausfertigung seiner Entscheidung kann das Berufungsgericht die Wiedergabe des Parteivorbringens und der tatsächlichen Entscheidungsgrundlagen auf das beschränken, was zum Verständnis seiner Rechtsausführungen erforderlich ist. `besteht`: Der nicht erforderliche Teil darf weggelassen werden (Befugnis); `ausgeschlossen`: Der Teil ist zum Verständnis erforderlich; ob das so ist, ist eine Wertung ohne Voreinstellung.
    * @key p500a/t1/satz1 -/
def wiedergabeBeschraenkbar (teilFuerVerstaendnisDerRechtsausfuehrungenNichtErforderlich : Wertung) : Ausgang :=
  befugnis teilFuerVerstaendnisDerRechtsausfuehrungenNichtErforderlich

/-- **§ 500a Satz 2:** Soweit das Berufungsgericht die Rechtsmittelausführungen für nicht stichhältig, hingegen die damit bekämpften Entscheidungsgründe des angefochtenen Urteils für zutreffend erachtet, kann es sich unter Hinweis auf deren Richtigkeit mit einer kurzen Begründung begnügen. `besteht`: Beides trifft zu (Befugnis); `ausgeschlossen`, wenn eines nicht zutrifft; Wertungen ohne Voreinstellung. Einen Berufungsgrund nennt die Bestimmung nicht (OGH RS0122301), deshalb hat die Definition keinen als Eingabe.
    * @key p500a/t1/satz2 -/
def begnuegenMitKurzbegruendung (rechtsmittelausfuehrungenNichtStichhaltig entscheidungsgruendeZutreffend : Wertung) : Ausgang :=
  befugnis (Wertung.und rechtsmittelausfuehrungenNichtStichhaltig entscheidungsgruendeZutreffend)

/-- **§ 500a Satz 3:** Der § 417a ist nicht anzuwenden: `ausgeschlossen` für die Entscheidung des Berufungsgerichts, sonst ‚nicht geregelt‘.
    * @key p500a/t1/satz3 -/
def paragraph417aAnwendbar (istEntscheidungDesBerufungsgerichts : Bool) : Ausgang :=
  if istEntscheidungDesBerufungsgerichts then .ausgeschlossen else .nichtGeregelt

/-! ## Sätze -/

/-- Das Urteil in der Sache ergeht, wenn keiner der §§ 494 bis 496 zur Anwendung kommt; sonst regelt § 497 nichts. -/
theorem urteil497_beispiele :
    urteilInDerSache false false false = .besteht ∧
    urteilInDerSache true false false = .nichtGeregelt ∧
    urteilInDerSache false true false = .nichtGeregelt ∧
    urteilInDerSache false false true = .nichtGeregelt := by decide

/-- Der Streitpunkt ist zu umfassen, wenn er einen zuerkannten oder aberkannten Anspruch betrifft und nach den Berufungsanträgen eine Erörterung erfordert; die Wertung bleibt offen, wenn sie offen ist. -/
theorem streitpunkt497_beispiele :
    streitpunktZuUmfassen true .ja = .besteht ∧
    streitpunktZuUmfassen true .nein = .nichtGeregelt ∧
    streitpunktZuUmfassen true .offen = .offen ∧
    streitpunktZuUmfassen false .ja = .nichtGeregelt := by decide

/-- Der Wortlaut sagt zum Minus nichts (‚nicht geregelt‘); nach der Rechtsprechung ist es vom Antrag gedeckt. -/
theorem abaenderungssperre_wortlaut_und_rechtsprechung :
    abaenderungssperreNachWortlaut .ueberDenAntragHinaus = .besteht ∧
    abaenderungssperreNachWortlaut .vomAntragGedeckt = .ausgeschlossen ∧
    abaenderungssperreNachWortlaut .minusZumAntrag = .nichtGeregelt ∧
    abaenderungssperreNachRechtsprechung .minusZumAntrag = .ausgeschlossen ∧
    abaenderungssperreNachRechtsprechung .ueberDenAntragHinaus = .besteht ∧
    abaenderungssperreNachRechtsprechung .vomAntragGedeckt = .ausgeschlossen := by decide

/-- Die Rechtsprechung greift in die Sperre nur zugunsten der Abänderung ein: Greift die Sperre nach der Rechtsprechung, greift sie auch nach dem Wortlaut. -/
theorem abaenderungssperre_rechtsprechung_engt_ein (u : UmfangDerAenderung)
    (h : abaenderungssperreNachRechtsprechung u = .besteht) :
    abaenderungssperreNachWortlaut u = .besteht := by
  cases u <;> simp_all [abaenderungssperreNachRechtsprechung, abaenderungssperreNachWortlaut]

/-- Die einheitliche Entscheidung ergeht als Urteil, wenn sie einen urteilsmäßigen Ausspruch enthält; bedingte Entscheidungen sind unzulässig. -/
theorem entscheidungsform497_beispiele :
    einheitlicheEntscheidungAlsUrteil true = .besteht ∧ einheitlicheEntscheidungAlsUrteil false = .nichtGeregelt ∧
    bedingteEntscheidungZulaessig true = .ausgeschlossen ∧ bedingteEntscheidungZulaessig false = .nichtGeregelt := by decide

/-- Unberührte, nicht berichtigte erstinstanzliche Feststellungen sind zugrunde zu legen; berichtigte nicht mehr; bekämpfte regelt der Satz nicht. -/
theorem bindung498_beispiele :
    zugrundeZulegen true .nichtBeruehrt false = .besteht ∧
    zugrundeZulegen true .nichtBeruehrt true = .ausgeschlossen ∧
    zugrundeZulegen true .ausdruecklichBekaempft false = .nichtGeregelt ∧
    zugrundeZulegen true .mittelbarBekaempft false = .nichtGeregelt ∧
    zugrundeZulegen false .nichtBeruehrt false = .nichtGeregelt := by decide

theorem anfechtung498_beispiele :
    abweichungVonAusserstreitstellungWahrnehmbar true = .nichtGeregelt ∧
    abweichungVonAusserstreitstellungWahrnehmbar false = .ausgeschlossen ∧
    beweiswiederholungErforderlich true = .ausgeschlossen ∧ beweiswiederholungErforderlich false = .nichtGeregelt ∧
    bindungAnAnfechtungsbeschraenkung true = .besteht ∧ bindungAnAnfechtungsbeschraenkung false = .nichtGeregelt ∧
    vonAmtsWegenAufzugreifen true = .ausgeschlossen ∧ vonAmtsWegenAufzugreifen false = .nichtGeregelt ∧
    abgehenVonFeststellungenInDerBeweisruege false false = .ausgeschlossen ∧
    abgehenVonFeststellungenInDerBeweisruege true false = .nichtGeregelt ∧
    abgehenVonFeststellungenInDerBeweisruege false true = .nichtGeregelt := by decide

/-- Der rechtzeitige Widerspruch ist zu beurteilen, nötigenfalls nach mündlicher Verhandlung; Grundlage sind die Ergebnisse des Berufungsverfahrens und alle sonstigen Umstände. -/
theorem widerspruch498_beispiele :
    bedeutungDesWiderspruchsZuBeurteilen true = .besteht ∧ bedeutungDesWiderspruchsZuBeurteilen false = .nichtGeregelt ∧
    muendlicheVerhandlungUeberWiderspruch true .ja = .besteht ∧
    muendlicheVerhandlungUeberWiderspruch true .nein = .nichtGeregelt ∧
    muendlicheVerhandlungUeberWiderspruch true .offen = .offen ∧
    muendlicheVerhandlungUeberWiderspruch false .ja = .nichtGeregelt ∧
    wuerdigungsgrundlage .ergebnisseDesBerufungsverfahrens = .besteht ∧
    wuerdigungsgrundlage .sonstigeUmstaende = .besteht ∧
    wuerdigungsgrundlage .nurProtokollinhalt = .nichtGeregelt := by decide

/-- Die Zurückverweisung in den Fällen der §§ 494 und 496 ergeht durch Beschluss. -/
theorem zurueckverweisung499_beispiele :
    zurueckverweisungDurchBeschluss .fall494 = .besteht ∧ zurueckverweisungDurchBeschluss .fall496 = .besteht ∧
    zurueckverweisungDurchBeschluss .andererFall = .nichtGeregelt := by decide

/-- Der Wortlaut bindet an die tragende Beurteilung und sagt zu Hilfsbegründung und Oberstem Gerichtshof nichts; die Rechtsprechung nimmt beide aus der Bindung aus und löst das Erstgericht, wenn der Oberste Gerichtshof die Rechtsansicht nicht gebilligt hat. -/
theorem bindung499_wortlaut_und_rechtsprechung :
    bindungNachWortlaut .erstgericht .tragendeBeurteilung = .besteht ∧
    bindungNachWortlaut .berufungsgericht .tragendeBeurteilung = .besteht ∧
    bindungNachWortlaut .erstgericht .hilfsbegruendung = .nichtGeregelt ∧
    bindungNachWortlaut .oberstesGericht .tragendeBeurteilung = .nichtGeregelt ∧
    bindungNachRechtsprechung .erstgericht .hilfsbegruendung false = .ausgeschlossen ∧
    bindungNachRechtsprechung .oberstesGericht .tragendeBeurteilung false = .ausgeschlossen ∧
    bindungNachRechtsprechung .erstgericht .tragendeBeurteilung false = .besteht ∧
    bindungNachRechtsprechung .erstgericht .tragendeBeurteilung true = .ausgeschlossen ∧
    bindungNachRechtsprechung .berufungsgericht .tragendeBeurteilung false = .besteht ∧
    bindungNachRechtsprechung .berufungsgericht .tragendeBeurteilung true = .nichtGeregelt := by decide

/-- Wo die Rechtsprechung bindet, bindet auch der Wortlaut: Die Rechtsprechung nimmt Fälle aus der Bindung aus und fügt keine hinzu. -/
theorem bindung499_rechtsprechung_engt_ein (a : Adressat499) (b : Beurteilung499) (n : Bool)
    (h : bindungNachRechtsprechung a b n = .besteht) :
    bindungNachWortlaut a b = .besteht := by
  cases a <;> cases b <;> cases n <;> simp_all [bindungNachRechtsprechung, bindungNachWortlaut]

/-- Für die Einleitung der neuen Verhandlung nach der Zurückverweisung gilt § 479. -/
theorem einleitung499_wie_479 (vorbehalt eingetreten : Bool) :
    einleitungDerNeuenVerhandlung true vorbehalt eingetreten =
      Berufungsverhandlung479.tagsatzungAnzuberaumen true vorbehalt eingetreten := rfl

theorem einleitung499_beispiele :
    einleitungDerNeuenVerhandlung true false false = .besteht ∧
    einleitungDerNeuenVerhandlung true true false = .ausgeschlossen ∧
    einleitungDerNeuenVerhandlung true true true = .besteht ∧
    einleitungDerNeuenVerhandlung false false false = .nichtGeregelt := by decide

/-- Die Lesarten von ‚Das Gleiche gilt‘ unterscheiden sich bei Beschlussform und Bindung: Nach der engen Lesart bleibt es dort ‚nicht geregelt‘, nach der weiten gilt es. Fehlt eine Voraussetzung des Abs 4, regelt er nichts. -/
theorem wiederaufnahme499_lesarten :
    gleichesBeiWiederaufnahmsklage true true .nurEinleitungNach479 .einleitungNach479 = .besteht ∧
    gleichesBeiWiederaufnahmsklage true true .nurEinleitungNach479 .beschlussform = .nichtGeregelt ∧
    gleichesBeiWiederaufnahmsklage true true .nurEinleitungNach479 .bindung = .nichtGeregelt ∧
    gleichesBeiWiederaufnahmsklage true true .wirkungenWieAbs1Bis3 .beschlussform = .besteht ∧
    gleichesBeiWiederaufnahmsklage true true .wirkungenWieAbs1Bis3 .bindung = .besteht ∧
    gleichesBeiWiederaufnahmsklage true true .wirkungenWieAbs1Bis3 .einleitungNach479 = .besteht ∧
    gleichesBeiWiederaufnahmsklage false true .wirkungenWieAbs1Bis3 .bindung = .nichtGeregelt ∧
    gleichesBeiWiederaufnahmsklage true false .wirkungenWieAbs1Bis3 .bindung = .nichtGeregelt := by decide

theorem zustellung500_beispiele :
    zustellungInSchriftlicherAusfertigung true = .besteht ∧ zustellungInSchriftlicherAusfertigung false = .nichtGeregelt ∧
    ausspruchImUrteil true = .besteht ∧ ausspruchImUrteil false = .nichtGeregelt := by decide

/-- Die Wertstufen an den Grenzen 5 000 und 30 000 Euro: Der Wert muss die Grenze übersteigen. Der Ausspruch über 30 000 Euro ist nur über 5 000 Euro zu treffen. -/
theorem wertstufen500_beispiele :
    wertstufe 5000 = .hoechstens5000 ∧ wertstufe 5001 = .ueber5000Bis30000 ∧
    wertstufe 30000 = .ueber5000Bis30000 ∧ wertstufe 30001 = .ueber30000 ∧
    ausspruchUeber30000Noetig 5000 = .ausgeschlossen ∧ ausspruchUeber30000Noetig 5001 = .besteht ∧
    wertausspruchNachZ1 .andererGegenstand = .besteht ∧ wertausspruchNachZ1 .ausschliesslichGeldbetrag = .nichtGeregelt := by decide

/-- Der Ausspruch über 30 000 Euro ist genau dann zu treffen, wenn die Stufe nicht „höchstens 5 000“ ist. -/
theorem ausspruchUeber30000_genau_ueber5000 (w : Nat) :
    ausspruchUeber30000Noetig w = .besteht ↔ wertstufe w ≠ .hoechstens5000 := by
  unfold ausspruchUeber30000Noetig wertstufe
  split <;> split <;> simp_all <;> omega

theorem ausspruch500_beispiele :
    ausspruchJedenfallsUnzulaessig .ja = .besteht ∧ ausspruchJedenfallsUnzulaessig .nein = .nichtGeregelt ∧
    ausspruchJedenfallsUnzulaessig .offen = .offen ∧
    ausspruchOrdentlicheRevision .nein = .besteht ∧ ausspruchOrdentlicheRevision .ja = .ausgeschlossen ∧
    ausspruchOrdentlicheRevision .offen = .offen ∧
    begruendungDesAusspruchsZ3 true = .besteht ∧ begruendungDesAusspruchsZ3 false = .nichtGeregelt := by decide

/-- Der Ausspruch nach Z 2 bindet weder Parteien noch Gerichte. -/
theorem bindungZ2_500_beispiele :
    bindungDesAusspruchsNachZ2 .partei = .ausgeschlossen ∧ bindungDesAusspruchsNachZ2 .gericht = .ausgeschlossen ∧
    bindungDesAusspruchsNachZ2 .andereStelle = .nichtGeregelt := by decide

/-- Gegen die Aussprüche nach Z 1 und 2 gibt es kein Rechtsmittel; die Unrichtigkeit des Ausspruchs nach Z 3 ist nur in den genannten Rechtsbehelfen geltend zu machen. -/
theorem rechtsmittel500_beispiele :
    rechtsmittelGegenAusspruch .z1 = .ausgeschlossen ∧ rechtsmittelGegenAusspruch .z2 = .ausgeschlossen ∧
    rechtsmittelGegenAusspruch .z3 = .nichtGeregelt ∧
    unrichtigkeitZ3GeltendZuMachen .antragNach508 = .besteht ∧
    unrichtigkeitZ3GeltendZuMachen .ausserordentlicheRevision = .besteht ∧
    unrichtigkeitZ3GeltendZuMachen .beantwortungOrdentlicheRevision = .besteht ∧
    unrichtigkeitZ3GeltendZuMachen .andererBehelf = .ausgeschlossen := by decide

/-- Gegen den Ausspruch nach Z 2 gibt es kein Rechtsmittel; die Revision gegen das Urteil ist dennoch möglich, wenn der Betroffene den Ausspruch für unrichtig hält. -/
theorem ausspruchZ2_wortlaut_und_rechtssatz :
    rechtsmittelGegenAusspruch .z2 = .ausgeschlossen ∧
    revisionTrotzAusspruchZ2 true = .besteht ∧ revisionTrotzAusspruchZ2 false = .nichtGeregelt := by decide

theorem bewertung500_beispiele :
    bewertungsvorschriftenAnzuwenden true = .besteht ∧ bewertungsvorschriftenAnzuwenden false = .nichtGeregelt ∧
    bindungAnBewertungDesKlaegers true = .ausgeschlossen ∧ bindungAnBewertungDesKlaegers false = .nichtGeregelt ∧
    zusammenrechnungMehrererAnsprueche true = .ausgeschlossen ∧ zusammenrechnungMehrererAnsprueche false = .nichtGeregelt ∧
    bewertungBindetOberstenGerichtshof .nein = .besteht ∧ bewertungBindetOberstenGerichtshof .ja = .ausgeschlossen ∧
    bewertungBindetOberstenGerichtshof .offen = .offen := by decide

theorem nachtrag500_beispiele :
    fehlenderAusspruchNachzutragen true = .besteht ∧ fehlenderAusspruchNachzutragen false = .nichtGeregelt := by decide

/-- Die Begründungserleichterung: Wiedergabe beschränkbar bei nicht erforderlichem Teil, Kurzbegründung bei nicht stichhaltigen Rechtsmittelausführungen und zutreffenden Gründen; § 417a gilt nicht. -/
theorem begruendung500a_beispiele :
    wiedergabeBeschraenkbar .ja = .besteht ∧ wiedergabeBeschraenkbar .nein = .ausgeschlossen ∧
    wiedergabeBeschraenkbar .offen = .offen ∧
    begnuegenMitKurzbegruendung .ja .ja = .besteht ∧
    begnuegenMitKurzbegruendung .ja .nein = .ausgeschlossen ∧
    begnuegenMitKurzbegruendung .nein .ja = .ausgeschlossen ∧
    begnuegenMitKurzbegruendung .ja .offen = .offen ∧
    paragraph417aAnwendbar true = .ausgeschlossen ∧ paragraph417aAnwendbar false = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.Berufungsurteil497
