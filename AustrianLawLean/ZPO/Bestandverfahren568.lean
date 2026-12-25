import AustrianLawLean.ZPO.Aufkuendigung560
import AustrianLawLean.ZPO.Wechselmandat555
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Bestandverfahren: Afterbestandnehmer, stillschweigende Erneuerung, Einwendungen und Urteil (§§ 568 bis 572 ZPO)

Das Modul erfasst die Wirkung von Aufkündigungen, Aufträgen und Entscheidungen gegen den Afterbestandnehmer (§ 568), die stillschweigende Erneuerung eines durch Zeitablauf erlöschenden Bestandvertrags (§ 569), die Unverlängerbarkeit der Fristen der §§ 560 bis 569 (§ 570), das Verfahren über Einwendungen (§ 571) und den Inhalt des erledigenden Urteils (§ 572). Die Aufkündigung und der Übergabsauftrag stehen im Modul `Aufkuendigung560`. Bausteine: `folgeWenn`, `ausschlussWenn` und `notwendigeBedingung` (`Revisionszulaessigkeit502`) und `Regel` (`Grundlagen.Fristende`).

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 568 (`NOR12020714`), § 569 (`NOR12020715`), § 570 (`NOR12020716`), § 571 (`NOR40030274`), § 572 (`NOR40105066`).

Zitate:
* **§ 568 ZPO:**
  * § 568 Satz 1: „Alle gegen den Bestandnehmer erwirkten Aufkündigungen, Aufträge, Entscheidungen und Verfügungen, welche das Bestehen oder die Auflösung eines Bestandvertrages über einen der im §.“
  * § 568 Satz 2: „560 bezeichneten Gegenstände betreffen, sind auch gegen den Afterbestandnehmer wirksam und vollstreckbar, sofern nicht ein zwischen dem Afterbestandnehmer und dem Bestandgeber bestehendes Rechtsverhältnis entgegensteht.“
* **§ 569 ZPO:**
  * § 569: „Bestandverträge, welche durch den Ablauf der Zeit erlöschen, ohne dass es behufs Auflösung des Vertrages oder Verhinderung seiner stillschweigenden Erneuerung einer Aufkündigung bedarf, sind dadurch, daß der Bestandnehmer fortfährt, den Bestandgegenstand zu gebrauchen oder zu benützen, und der Bestandgeber es dabei bewenden lässt, nur dann als stillschweigend erneuert anzusehen, wenn binnen vierzehn Tagen nach Ablauf der Bestandzeit, oder bei Verträgen, welche ursprünglich auf kürzere Zeit als auf einen Monat geschlossen wurden, binnen einer der Hälfte der ursprünglich bedungenen Zeit gleichkommenden Frist nach Ablauf des Vertrages weder von dem Bestandgeber eine Klage auf Zurückstellung, noch von dem Bestandnehmer auf Zurücknahme des Bestandgegenstandes erhoben wird.“
* **§ 570 ZPO:**
  * § 570 Satz 1: „Die in den §§.“
  * § 570 Satz 2: „560 bis 569 festgesetzten Fristen können nicht verlängert werden.“
* **§ 571 ZPO:**
  * § 571 Abs 1 Satz 1: „Über rechtzeitig erhobene Einwendungen ist eine vorbereitende Tagsatzung anzuberaumen.“
  * § 571 Abs 1 Satz 2: „Bei der Anberaumung der ersten und der etwa folgenden Tagsatzungen, sowie bei der Bestimmung von Fristen ist auf die Dringlichkeit der Bestandsachen besonders Bedacht zu nehmen.“
  * § 571 Abs 2: „Die Partei, von welcher die Kündigung oder die Aufforderung zur Zurückstellung oder zur Zurücknahme des Bestandgegenstandes ausging, ist als Kläger anzusehen.“
  * § 571 Abs 3: „Verspätet angebrachte Einwendungen wider die Aufkündigung eines Bestandvertrages oder gegen den gerichtlichen Auftrag zur Übergabe oder Übernahme eines Bestandgegenstandes sind von amtswegen ohne Verhandlung zurückzuweisen.“
  * § 571 Abs 4: „Bleibt eine der Parteien nach rechtzeitig erhobenen Einwendungen von einer Tagsatzung aus, bevor sie sich durch mündliches Vorbringen zur Hauptsache in den Streit eingelassen hat, so ist auf Antrag der erschienenen Partei ein Versäumungsurteil nach § 396 zu fällen.“
* **§ 572 ZPO:**
  * § 572 Satz 1: „In dem das Verfahren über Einwendungen erledigenden Urtheile ist auszusprechen, ob und inwieweit und – bei Behauptung verspäteter Zustellung – zu welchem Termin die Aufkündigung oder der nach §.“
  * § 572 Satz 2: „567 erlassene Auftrag als wirksam erkannt oder aufgehoben wird, sowie ob und wann der Beklagte verpflichtet ist, den Bestandgegenstand zu übergeben oder zu übernehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 568 (22 Treffer), § 569 (22 Treffer), § 570 (2 Treffer), § 571 (30 Treffer), § 572 (38 Treffer). Je Paragraph höchstens zehn Rechtssätze gelesen, die übrigen Treffer nicht (die gelesenen sind nur ein Ausschnitt). Nicht abgefragt: VwGH und VfGH. Sehr alte Rechtssätze (letzte Entscheidung vor 1990) sind in den Einordnungen mit dem Jahr genannt; wo ein Rechtssatz im Modell eine Wirkung hat, steht die Eingabe `rechtssatzGiltHeute` ohne Voreinstellung (§ 571: RS0044946; § 572: RS0110246). Rechtssätze im Wortlaut:
* § 568, OGH **RS0000907** (`ECLI:AT:OGH0002:1971:RS0000907`, 1Ob42/71; 7Ob152/71; 1Ob570/80 (1Ob571/80); 4Ob503/81; 3Ob134/82; 3Ob136/83; 3Ob87/85; 3Ob58/86; 3Ob29/89; 5Ob33/02t; 3Ob32/04h; 3Ob77/22b; 1Ob240/22h; 3Ob87/25b; 2025-09-24): »Nach ständiger Rechtsprechung umfaßt der Räumungsvollzug alle Personen, die Rechte an dem zu räumenden Bestandgegenstand lediglich vom Verpflichteten ableiten. Gleiches gilt für andere Räumungsverpflichtungen. Nur solche Personen fallen nicht unter § 568 ZPO, die selbständige Rechte auf Grund eines zwischen ihnen und der betreibenden Partei bestehenden direkten Rechtsverhältnissen haben. Aber auch ihnen steht nur die Möglichkeit offen, dem Räumungsvollzug mit einer Widerspruchsklage nach § 37 EO zu begegnen.« Einordnung: Der Räumungsvollzug umfasst alle Personen, die Rechte lediglich vom Verpflichteten ableiten; selbständig Berechtigte fallen nicht unter § 568 (Entscheidungen von 1971 bis 2025); modelliert in `wirkungGegenAfterbestandnehmer568` mit den Lesarten `Lesart568.wortlaut` und `Lesart568.rechtsprechung`, siehe Spannungen.
* § 568, OGH **RS0000352** (`ECLI:AT:OGH0002:1957:RS0000352`, 1Ob792/54; 5Ob163/66; 6Ob674/94; 7Ob2052/96g; 8Ob300/98w; 8Ob53/03g; 1Ob21/25g; 2025-02-25): »Die Bestimmung des § 568 ZPO hat im Einklang mit § 349 Abs 1 EO lediglich eine erweiterte Möglichkeit des Exekutionsvollzuges gegen dritte Personen geschaffen, die ihr Benützungsrecht vom Verpflichteten ableiten. Trotz dieser Norm trifft auch bei Vorhandensein eines Untermieters die Räumungspflicht immer nur den Hauptmieter, die Exekution kann daher nur gegen diesen als den nach Inhalt des Titels Verpflichteten bewilligt werden.« Einordnung: § 568 schafft im Einklang mit § 349 Abs 1 EO eine erweiterte Möglichkeit des Exekutionsvollzugs gegen Dritte; die Räumungspflicht trifft aber nur den Hauptmieter (Entscheidungen von 1957 bis 2025); Exekutionsrecht, nicht modelliert.
* § 568, OGH **RS0020641** (`ECLI:AT:OGH0002:1991:RS0020641`, 6Ob524/91; 8Ob546/91; 4Ob535/94; 8Ob300/98w; 4Ob50/99b; 3Ob33/99w; 3Ob278/04k; 8Ob60/09w; 7Ob125/11z; 3Ob163/15i; 6Ob57/22h; 6Ob40/22h; 2022-04-06): »Der Wegfall oder auch die nachträglich festgestellte Ungültigkeit des Bestandrechtes des Hauptmieters, welche diesen zur Räumung verpflichten, bilden keinen Kündigungsgrund gegenüber dem Untermieter. Dieser behält vielmehr, auch wenn der Hauptmieter zur Räumung verpflichtet ist, bis zu dessen tatsächlicher Entfernung ihm gegenüber auf Grund des mit ihm bestehenden Vertragsverhältnisses weiterhin das Recht, im Bestandobjekt belassen zu werden, hat aber insolange auch seine vertragliche Verpflichtung zur Zahlung des Untermietzinses zu erfüllen.« Einordnung: Der Wegfall oder die nachträglich festgestellte Ungültigkeit des Bestandrechts des Hauptmieters ist kein Kündigungsgrund gegenüber dem Untermieter (Entscheidungen von 1991 bis 2022); materielles Bestandrecht, nicht modelliert.
* § 568, OGH **RS0044968** (`ECLI:AT:OGH0002:1933:RS0044968`, 2Ob960/33; 3Ob183/02m; 1Ob9/04m; 3Ob163/15i; 3Ob71/21v; 2021-05-20): »Die Vorschrift des § 568 ZPO ist auch im Falle eines zwischen dem Hauseigentümer und dem Hauptmieter geschlossenen gerichtlichen Räumungsvergleiches anwendbar.« Einordnung: § 568 ist auch auf einen gerichtlichen Räumungsvergleich zwischen Hauseigentümer und Hauptmieter anwendbar (Entscheidungen von 1933 bis 2021); Einordnung, Teil der Eingabe `gegenBestandnehmerErwirkt`.
* § 568, OGH **RS0041437** (`ECLI:AT:OGH0002:1931:RS0041437`, 3Ob548/31; 7Ob14/56; 6Ob15/61; 5Ob90/68; 5Ob2/69; 5Ob251/69; 8Ob40/70; 1Ob213/72; 5Ob320/74; 5Ob242/75; 7Ob24/76; 3Ob547/76; 5Ob599/76; 1Ob632/79; 8Ob635/85; 1Ob541/93; 1Ob545/95; 1Ob2123/96d; 6Ob163/98h; 3Ob150/98z; 6Ob3/02p; 2002-04-18): »Tatbestandwirkungen des Urteiles.« Einordnung: Tatbestandswirkungen des Urteils (Entscheidungen von 1931 bis 2002; der Rechtssatz besteht nur aus diesem Stichwort); nicht modelliert.
* § 568, OGH **RS0020665** (`ECLI:AT:OGH0002:1956:RS0020665`, 3Ob419/56; 8Ob546/91; 8Ob300/98w; 1999-05-18): »Die Kündigung des Hauptmieters stellt keinen Kündigungsgrund hinsichtlich des Untermietverhältnisses dar, weil dieses durch die Exmittierung des Hauptmieters bzw die Exekutionsführung gegen den Untermieter mit allen schuldrechtlichen Wirkungen von selbst erlischt. Dagegen behält der Untermieter, auch wenn der Hauptmieter gekündigt wurde, bis zu seiner Exmittierung auf Grund des mit dem Hauptmieter bestehenden Vertragsverhältnisses weiterhin das Recht, im Bestandobjekt belassen zu werden.« Einordnung: Die Kündigung des Hauptmieters ist kein Kündigungsgrund gegenüber dem Untermieter; dieser behält bis zur Exmittierung sein Recht (Entscheidungen von 1956 bis 1999); materielles Bestandrecht, nicht modelliert.
* § 568, OGH **RS0018042** (`ECLI:AT:OGH0002:1965:RS0018042`, 3Ob156/65; 3Ob86/70; 2Ob509/94; 1994-03-03): »Eine Scheinkündigung würde nicht nur dann vorliegen, wenn der Kündigungsgrund fingiert wäre, sondern müßte allgemein dann angenommen werden, wenn die Auflösung des Bestandvertrages nicht dem wahren Parteiwillen entspricht, so wenn trotz Vorliegens eines Auflösungsgrundes die Fortsetzung des Mietverhältnisses mit dem Hauptmieter vereinbart oder in Aussicht genommen ist und der Auflösungsgrund einverständlich nur deshalb geltend gemacht wurde, um einen Benützer aus der Wohnung zu bringen, der sein Benützungsrecht vom Hauptmieter ableitet.« Einordnung: Eine Scheinkündigung liegt vor, wenn die Auflösung des Bestandvertrags nicht dem wahren Parteiwillen entspricht (Entscheidungen von 1965 bis 1994); materielles Bestandrecht, nicht modelliert.
* § 568, OGH **RS0044971** (`ECLI:AT:OGH0002:1987:RS0044971`, 6Ob657/87; 1987-10-08): »§ 568 ZPO ist nicht anzuwenden, wenn sich die Räumungsexekution gegen den Untermieter richtet, der sein Recht vom Wohnungseigentumsbewerber nach Übergabe der Wohnung ableitet.« Einordnung: § 568 ist nicht anzuwenden, wenn sich die Räumungsexekution gegen einen Untermieter richtet, der sein Recht vom Wohnungseigentumsbewerber ableitet (einzige Entscheidung 1987); Teil der Eingabe `selbstaendigBerechtigte` in `wirkungGegenAfterbestandnehmer568`.
* § 568, OGH **RS0000911** (`ECLI:AT:OGH0002:1985:RS0000911`, 3Ob87/85; 1985-12-18): »Der Anspruch auf Erfüllung des Vermächtnisses durch Einräumung der Mietrechte an einer Wohnung ist ein selbständiges Recht, das ein Exszindierungsbegehren rechtfertigt.« Einordnung: Der Anspruch auf Erfüllung des Vermächtnisses durch Einräumung von Mietrechten ist ein selbständiges Recht, das ein Exszindierungsbegehren rechtfertigt (einzige Entscheidung 1985); Exszindierung, nicht modelliert.
* § 568, OGH **RS0044949** (`ECLI:AT:OGH0002:1957:RS0044949`, 3Ob64/57; 3Ob120/64; 7Ob821/76; 5Ob683/82; 3Ob136/83; 1983-12-14): »Obwohl § 568 ZPO nur vom Afterbestandnehmer spricht, so umfaßt der Räumungsvollzug doch alle Personen, die Rechte lediglich vom Verpflichteten ableiten.« Einordnung: Obwohl § 568 nur vom Afterbestandnehmer spricht, umfasst der Räumungsvollzug alle Personen, die Rechte lediglich vom Verpflichteten ableiten (Entscheidungen von 1957 bis 1983); modelliert als `Lesart568.rechtsprechung`, siehe Spannungen.
* § 569, OGH **RS0020790** (`ECLI:AT:OGH0002:1979:RS0020790`, 4Ob513/79; 1Ob508/82; 6Ob541/85; 3Ob532/87; 2Ob516/87; 1Ob698/89; 7Ob563/90; 3Ob571/91; 3Ob523/92; 1Ob42/92; 3Ob116/92; 2Ob527/94; 4Ob601/95; 4Ob2194/96t; 7Ob149/98g; 5Ob97/99x; 4Ob110/99a; 5Ob56/04b; 9Ob16/05a; 5Ob13/07h; 6Ob198/08y; 1Ob223/08p; 2Ob108/10m; 2Ob196/11d; 6Ob31/15z; 7Ob104/18x; 4Ob190/20z; 3Ob150/25t; 2025-10-28): »Die in den § 1114 ABGB, § 569 ZPO aufgestellte Vermutung ist insbesondere dann als widerlegt anzusehen, wenn der betreffende Vertragspartner seinen Willen, eine stillschweigende Erneuerung des Vertrages zu verhindern, durch unverzügliche, nach außen erkennbare Erklärungen und Handlungen so deutlich zum Ausdruck gebracht hat, dass bei objektiver Würdigung kein Zweifel an seiner ernstlichen Ablehnung einer solchen Vertragserneuerung aufkommen kann.« Einordnung: Die Vermutung des § 1114 ABGB und des § 569 ist widerlegt, wenn der Vertragspartner seinen Willen, die stillschweigende Erneuerung zu verhindern, deutlich und unverzüglich zum Ausdruck gebracht hat (Entscheidungen von 1979 bis 2025); im Doc-Kommentar von `stillschweigendeErneuerung569` genannt, nicht modelliert.
* § 569, OGH **RS0032945** (`ECLI:AT:OGH0002:1992:RS0032945`, 6Ob504/92; 3Ob523/92; 1Ob42/92; 8Ob1662/93; 2Ob527/94; 6Ob643/94; 7Ob1666/94; 5Ob1559/95; 4Ob601/95; 4Ob2158/96y; 4Ob2194/96t; 5Ob17/98f; 1Ob286/98k; 5Ob97/99x; 6Ob189/04v; 5Ob13/07h; 6Ob198/08y; 2Ob196/11d; 6Ob79/13f; 5Ob3/14y; 6Ob31/15z; 7Ob104/18x; 3Ob143/25p; 2025-10-28): »Auch eine vor dem Endtermin eines Zeitmietvertrages abgegebene eindeutige Erklärung des Bestandgebers, das Bestandverhältnis nicht fortsetzen zu wollen, schließt ein "Bewendenlassen" im Sinne des § 1114 ABGB aus. Eine solche eindeutige Erklärung liegt nicht nur in einer Verfahrenshandlung nach § 567 ZPO, sondern kann auch außergerichtlich erfolgen. Sie ist aber nur dann beachtlich, wenn sie im unmittelbaren zeitlichen Zusammenhang mit dem Endtermin abgegeben wird (in casu: zehn Tage vor dem Endtermin).« Einordnung: Auch eine vor dem Endtermin abgegebene eindeutige Erklärung des Bestandgebers, nicht fortzusetzen, schließt ein Bewendenlassen aus, wenn sie im unmittelbaren zeitlichen Zusammenhang mit dem Endtermin abgegeben wird (Entscheidungen von 1992 bis 2025); Frage des § 1114 ABGB, nicht modelliert.
* § 569, OGH **RS0020804** (`ECLI:AT:OGH0002:1994:RS0020804`, 2Ob527/94; 4Ob601/95; 7Ob85/99x; 9Ob84/04z; 5Ob13/07h; 6Ob198/08y; 1Ob223/08p; 2Ob108/10m; 2Ob196/11d; 6Ob31/15z; 7Ob104/18x; 4Ob190/20z; 4Ob205/22h; 5Ob225/24k; 2025-06-03): »Aus dem zur Annahme der Ablehnung der Vertragsverlängerung zu wertenden Verhalten des Bestandgebers muss für den Bestandnehmer unzweifelhaft zum Ausdruck kommen, dass der Bestandgeber die Fortsetzung des Vertrages über einen bestimmten Termin hinaus nicht will. In diesem Zusammenhang kann es daher von Bedeutung sein, zu welchem Zeitpunkt die Ablehnungserklärung des Bestandgebers abgegeben wurde. Maßgeblich ist, ob aus dem gesamten Verhalten erkennbar ist, dass an einer Vertragsverlängerung nichts gelegen ist.« Einordnung: Aus dem Verhalten des Bestandgebers muss für den Bestandnehmer unzweifelhaft hervorgehen, dass der Bestandgeber die Fortsetzung nicht will (Entscheidungen von 1994 bis 2025); Frage des § 1114 ABGB, nicht modelliert.
* § 569, OGH **RS0033050** (`ECLI:AT:OGH0002:1994:RS0033050`, 2Ob527/94; 6Ob643/94; 7Ob149/98g; 9Ob84/04z; 6Ob198/08y; 1Ob223/08p; 4Ob190/20z; 4Ob205/22h; 5Ob225/24k; 2025-06-03): »Durch ein eindeutiges Verhalten des Bestandgebers, aus welchem für den Bestandnehmer in unzweideutiger Weise zum Ausdruck kommt, dass der Bestandgeber nicht gewillt sei, das Bestandverhältnis fortzusetzen, wird die in § 1114 ABGB enthaltene Vermutung des Fortsetzungswillens entkräftet. Für das Vorliegen der eindeutigen Ablehnung ist der Bestandgeber beweispflichtig.« Einordnung: Ein eindeutiges Verhalten des Bestandgebers entkräftet die Vermutung des Fortsetzungswillens; der Bestandgeber ist beweispflichtig (Entscheidungen von 1994 bis 2025); Beweislast, nicht modelliert.
* § 569, OGH **RS0020764** (`ECLI:AT:OGH0002:1952:RS0020764`, 1Ob787/52; 2Ob138/53; 7Ob239/55; 5Ob168/73; 5Ob571/77; 1Ob508/82; 6Ob772/81; 6Ob541/85; 8Ob519/87; 2Ob516/87; 1Ob698/89; 7Ob563/90; 3Ob570/91; 3Ob523/92; 1Ob42/92; 4Ob601/95; 1Ob412/97p; 7Ob149/98g; 6Ob189/04v; 6Ob198/08y; 5Ob212/10b; 2Ob196/11d; 4Ob190/20z; 4Ob205/22h; 2022-12-20): »Die Erneuerung des Bestandvertrages kann auch anders als durch Räumungsklage verhindert werden.« Einordnung: Die Erneuerung des Bestandvertrags kann auch anders als durch Räumungsklage verhindert werden (Entscheidungen von 1952 bis 2022); Einordnung zu `stillschweigendeErneuerung569`, nicht modelliert.
* § 569, OGH **RS0030289** (`ECLI:AT:OGH0002:1991:RS0030289`, 3Ob570/91; 8Ob1583/92; 5Ob1564/92; 1Ob569/94; 5Ob2085/96w; 5Ob208/10i; 2Ob196/11d; 3Ob219/13x; 1Ob237/13d; 10Ob88/18s; 6Ob124/20h; 5Ob150/21a; 2Ob15/22b; 2022-06-27): »Der Zweck der für Zeitmietverträge im Sinne des MRG vorgeschriebenen Schriftform liegt zum einen in einer Warnfunktion und Aufklärungsfunktion für den Mieter, aber zum andern auch in der Erleichterung und Sicherung des Beweises für die Befristung (Böhm, JBl 1987,660). Beide Zwecke werden bei einer Zulassung nicht schriftlicher Verlängerungen weitgehend verfehlt.« Einordnung: Zweck der Schriftform bei Zeitmietverträgen nach dem MRG; nicht schriftliche Verlängerungen verfehlen ihn (Entscheidungen von 1991 bis 2022); Schriftform nach MRG, nicht modelliert.
* § 569, OGH **RS0032952** (`ECLI:AT:OGH0002:1992:RS0032952`, 3Ob523/92; 1Ob42/92; 3Ob116/92; 6Ob643/94; 4Ob601/95; 6Ob189/04v; 6Ob198/08y; 2Ob196/11d; 5Ob3/14y; 7Ob104/18x; 2018-11-21): »Einer in einem unmittelbaren zeitlichen Zusammenhang mit dem Ablauf der Bestandzeit eines befristeten Mietverhältnisses dem Mieter zugegangenen Willensäußerung des Vermieters, jede Erneuerung des Vertrages oder Verlängerung in ein unbefristetes Mietverhältnis abzulehnen, kommt ein der Annahme einer stillschweigenden Erneuerung des Vertrages entgegenstehender Erklärungswert zu, auch wenn die eindeutige ausdrückliche Ablehnung dem Mieter nicht gerade in der an die Bestanddauer anschließenden Zeit von vierzehn Tagen zugegangen ist, sondern wenige Tage zuvor.« Einordnung: Auch eine wenige Tage vor dem Ende der Bestandzeit zugegangene ausdrückliche Ablehnung der Erneuerung steht einer stillschweigenden Erneuerung entgegen (Entscheidungen von 1992 bis 2018); Frage des § 1114 ABGB, nicht modelliert.
* § 569, OGH **RS0116946** (`ECLI:AT:OGH0002:2002:RS0116946`, 3Ob308/01t; 6Ob198/08y; 2Ob108/10m; 2Ob196/11d; 2011-12-22): »In § 1114 ABGB und § 569 ZPO wird ein Verhalten als Willenserklärung (des Vermieters) mit einem bestimmten Inhalt (Fortsetzung des Mietverhältnisses) gedeutet. Bei derartigen normierten Willenserklärungen müssen die Voraussetzungen für den Abschluss eines Rechtsgeschäfts, u.a. die Geschäftsfähigkeit des (nicht) Erklärenden gegeben sein.« Einordnung: Das Verhalten nach § 1114 ABGB und § 569 wird als Willenserklärung gedeutet; es setzt die Geschäftsfähigkeit des (nicht) Erklärenden voraus (Entscheidungen von 2002 bis 2011); Geschäftsfähigkeit, nicht modelliert.
* § 569, OGH **RS0020836** (`ECLI:AT:OGH0002:1993:RS0020836`, 5Ob1512/93; 3Ob179/07f; 2Ob108/10m; 2Ob196/11d; 2011-12-22): »Die in § 1114 ABGB und § 569 ZPO umschriebene Verhaltensweisen haben nur die Wirkung einer schlüssigen Willensübereinstimmung über die Vertragsverlängerung. Die Fristbestimmung des § 569 ZPO ist daher eindeutig dem materiellen Recht zuzuordnen.« Einordnung: Die Verhaltensweisen haben nur die Wirkung einer schlüssigen Willensübereinstimmung; die Fristbestimmung des § 569 ist dem materiellen Recht zuzuordnen (Entscheidungen von 1993 bis 2011); Einordnung der Frist als materiellrechtlich; der Rechtssatz nennt weder § 903 ABGB noch den Samstag; `erneuerungsfristEnde569` rechnet sie als materielle Frist (siehe Annahmen und Satz `erneuerung569_samstagsende`).
* § 569, OGH **RS0014381** (`ECLI:AT:OGH0002:1987:RS0014381`, 5Ob599/87; 1Ob628/88; 3Ob570/91; 3Ob523/92; 5Ob1564/91; 6Ob327/97z; 1Ob412/97p; 3Ob308/01t; 3Ob2/06z; 2Ob196/11d; 2011-12-22): »Eine stillschweigende (konkludente) Erneuerung des (befristeten) Mietvertrages genügt dem in den Fällen des § 29 Abs 1 Z 3 MRG festgelegten Schriftformerfordernis nicht (so schon 3 Ob 532/87; gegenteilig 6 Ob541/85).« Einordnung: Eine stillschweigende Erneuerung des befristeten Mietvertrags genügt dem Schriftformerfordernis des § 29 Abs 1 Z 3 MRG nicht (Entscheidungen von 1987 bis 2011); Schriftform nach MRG, nicht modelliert.
* § 570, OGH **RS0081661** (`ECLI:AT:OGH0002:1995:RS0081661`, 5Ob549/95; 6Ob206/97f; 3Ob24/98w; 1Ob217/98p; 1Ob284/99t; 3Ob156/01i; 9ObA102/04x; 2Ob9/10b; 1Ob133/14m; 2014-10-22): »Zufolge der Bindung der kündigenden Partei an die Fristen und Termine des § 560 ZPO, die auch prozessuale Notfristen sind (§ 570 ZPO), kommt eine Verbesserung von Inhaltsmerkmalen der Rechtsgestaltungserklärung regelmäßig nicht in Betracht, soferne es sich nicht um bloß unwesentliche Fehler handelt, die auch einer klareren und deutlicheren Fassung des Urteilsspruches durch das Gericht zugänglich wären (Hier: Keine Verbesserung, wenn in der Aufkündigung lediglich vorgebracht wird, die Beklagte sei Mieterin eines KFZ-Abstellplatzes in der der klagenden Partei gehörigen "Großgarage").« Einordnung: Die Fristen und Termine des § 560 sind Notfristen (§ 570); eine Verbesserung von Inhaltsmerkmalen kommt regelmäßig nicht in Betracht, außer bei unwesentlichen Fehlern (Entscheidungen von 1995 bis 2014); im Doc-Kommentar von `verlaengerungDerFrist570` genannt.
* § 570, OGH **RS0044899** (`ECLI:AT:OGH0002:1962:RS0044899`, 8Ob193/62; 1962-06-15): »Eine entgegen den Vorschriften der §§ 562, 570 ZPO erfolgte Festsetzung der Frist für die Erhebung von Einwendungen gegen eine Aufkündigung in einem drei bzw acht Tagen übersteigenden Ausmaß ist unwirksam. Einwendungen, die später als nach drei bzw acht Tagen eingebracht wurden, sind als verspätet zu behandeln, auch wenn sie innerhalb der im Gerichtsbeschluß unrichtig länger angegebenen Einwendungsfrist erstattet wurden.« Einordnung: Eine Festsetzung der Einwendungsfrist über drei beziehungsweise acht Tage hinaus ist unwirksam (einzige Entscheidung 1962); die geltende Frist beträgt vier Wochen, siehe Spannungen.
* § 571, OGH **RS0044915** (`ECLI:AT:OGH0002:1994:RS0044915`, 1Ob569/94; 7Ob85/99x; 7Ob215/01w; 7Ob109/05p; 1Ob127/06t; 1Ob22/08d; 1Ob223/17a; 4Ob100/18m; 4Ob60/19f; 3Ob218/20k; 2Ob237/22z; 2023-01-17): »Der Übergabsauftrag erfüllt - beim Bestandvertrag auf bestimmte Dauer - verfahrensrechtlich die gleiche Funktion wie die gerichtliche Kündigung.« Einordnung: Der Übergabsauftrag erfüllt bei befristeten Verträgen die gleiche Funktion wie die gerichtliche Kündigung (Entscheidungen von 1994 bis 2023); modelliert in `rolleDerPartei571` (Klägerrolle auch beim Übergabsauftrag).
* § 571, OGH **RS0131950** (`ECLI:AT:OGH0002:2018:RS0131950`, 1Ob223/17a; 2018-01-30): »§ 14 KSchG ist auch im Verfahren über einen Übergabsauftrag anzuwenden, weil eine gerichtliche Aufkündigung gemäß § 571 Abs 2 ZPO in ihrer Funktion einer Klage gleichgestellt ist.« Einordnung: § 14 KSchG ist auch im Verfahren über einen Übergabsauftrag anzuwenden, weil die gerichtliche Aufkündigung nach § 571 Abs 2 einer Klage gleichgestellt ist (einzige Entscheidung 2018); im Doc-Kommentar von `rolleDerPartei571` genannt.
* § 571, OGH **RS0041352** (`ECLI:AT:OGH0002:1987:RS0041352`, 1Ob615/87; 7Ob631/94; 1Ob69/17d; 2017-05-24): »Kündigungen zu verschiedenen Terminen sind nicht ident im Sinne des § 411 ZPO. Die Aufhebung einer für einen bestimmten Termin ausgesprochenen Kündigung steht daher einer selbst auf dieselben Kündigungsgründe gestützten Aufkündigung zu einem anderen Termin nicht mit Rechtskraftwirkung entgegen (MietSlg 4110; RZ 1937,400; ZBl 1931/84 mit zustimmender Glosse von Petschek).« Einordnung: Kündigungen zu verschiedenen Terminen sind nicht ident im Sinne des § 411; die Aufhebung der einen steht einer Aufkündigung zu einem anderen Termin nicht mit Rechtskraftwirkung entgegen (Entscheidungen von 1987 bis 2017); modelliert in `rechtskraftFuerAnderenTermin572`.
* § 571, OGH **RS0039681** (`ECLI:AT:OGH0002:1953:RS0039681`, 1Ob284/53; 7Ob333/35; 8Ob580/88; 7Ob2149/96x; 3Ob174/10z; 8Ob102/16g; 2017-03-28): »Nach Erhebung von Einwendungen kann eine Kündigung unter Vorbehalt der Wiedereinbringung zum gleichen Termin ohne Zustimmung des Beklagten nicht mehr zurückgezogen werden.« Einordnung: Nach Erhebung von Einwendungen kann eine Kündigung unter Vorbehalt der Wiedereinbringung zum gleichen Termin ohne Zustimmung des Beklagten nicht mehr zurückgezogen werden (Entscheidungen von 1953 bis 2017); modelliert in `einseitigeZuruecknahme571`.
* § 571, OGH **RS0036834** (`ECLI:AT:OGH0002:1967:RS0036834`, 1Ob111/67; 1Ob176/68; 6Ob96/72; 8Ob71/14w; 2014-10-30): »Der Rechtsstreit über eine gerichtliche Aufkündigung wird nicht erst mit der Erhebung von Einwendungen durch den Aufgekündigten, sondern schon mit der Zustellung der Kündigung anhängig.« Einordnung: Der Rechtsstreit über eine gerichtliche Aufkündigung wird schon mit der Zustellung der Kündigung anhängig (Entscheidungen von 1967 bis 2014); im Doc-Kommentar von `rolleDerPartei571` genannt.
* § 571, OGH **RS0129782** (`ECLI:AT:OGH0002:2014:RS0129782`, 8Ob71/14w; 2014-10-30): »Der unter Berufung auf seine Eintrittsberechtigung gemäß § 14 Abs 3 MRG einschreitende (einfache) Nebenintervenient kann auch dann Einwendungen gegen die Aufkündigung erheben, wenn der Aufgekündigte selbst keine Einwendungen erhoben hat.« Einordnung: Der Nebenintervenient mit Eintrittsberechtigung nach § 14 Abs 3 MRG kann auch Einwendungen erheben, wenn der Aufgekündigte selbst keine erhoben hat (einzige Entscheidung 2014); Nebenintervention, nicht modelliert.
* § 571, OGH **RS0041540** (`ECLI:AT:OGH0002:1979:RS0041540`, 6Ob568/79 (6Ob608/79); 1Ob89/06d; 2Ob232/08v; 10Ob52/14s; 2014-10-21): »Der gerichtliche Beschluss über eine Aufkündigung wird der Rechtskraft teilhaftig.« Einordnung: Der gerichtliche Beschluss über eine Aufkündigung wird der Rechtskraft teilhaftig (Entscheidungen von 1979 bis 2014); Rechtskraftwirkung, nicht modelliert.
* § 571, OGH **RS0044874** (`ECLI:AT:OGH0002:1979:RS0044874`, 6Ob568/79 (6Ob608/79); 2Ob232/08v; 2009-06-25): »Verhandlung und Entscheidung über das Begehren einer gerichtlichen Aufkündigung auf Grund verspätet erhobener Einwendungen verstoßen gegen die Rechtskraft des über die Aufkündigung gefassten Beschlusses. Das ist in jeder Lage des Verfahren von amtswegen wahrzunehmen.« Einordnung: Verhandlung und Entscheidung über die Aufkündigung auf Grund verspätet erhobener Einwendungen verstoßen gegen die Rechtskraft des Beschlusses; von Amts wegen wahrzunehmen (Entscheidungen von 1979 bis 2009); Rechtskraftwirkung, nicht modelliert.
* § 571, OGH **RS0044898** (`ECLI:AT:OGH0002:1962:RS0044898`, 8Ob212/62; 2Ob232/08v; 2009-06-25): »Der Beschluss, dass die Einwendungen als rechtzeitig angebracht angenommen werden, ist keiner formellen Rechtskraft fähig. Kommt das Gericht im Laufe des Verfahrens zu der Feststellung, dass die Einwendungen verspätet angebracht wurden, dann ist, wenn bereits das Verfahren über die Einwendungen eingeleitet war, mit Urteil zu entscheiden.« Einordnung: Der Beschluss, dass Einwendungen als rechtzeitig angenommen werden, ist keiner formellen Rechtskraft fähig; stellt das Gericht Verspätung fest, entscheidet es mit Urteil (Entscheidungen von 1962 bis 2009); im Doc-Kommentar von `zurueckweisungVerspaeteterEinwendungen571` genannt.
* § 571, OGH **RS0044946** (`ECLI:AT:OGH0002:1926:RS0044946`, 3Ob711/26; 3Ob78/49; 7Ob2149/96x; 1996-07-17): »Nach der Zustellung kann die gerichtliche Aufkündigung eines Bestandgegenstandes nicht mehr einseitig zurückgenommen werden.« Einordnung: Nach der Zustellung kann die gerichtliche Aufkündigung nicht mehr einseitig zurückgenommen werden (Entscheidungen von 1926 bis 1996); modelliert in `einseitigeZuruecknahme571` mit der Eingabe `rechtssatzGiltHeute`.
* § 572, OGH **RS0044752** (`ECLI:AT:OGH0002:1953:RS0044752`, 3Ob266/53; 1Ob169/59; 3Ob221/58; 5Ob416/58; 6Ob2/64; 6Ob211/65; 6Ob326/66; 2Ob347/67; 6Ob300/68; 5Ob80/71; 5Ob65/71; 1Ob232/69; 6Ob123/74; 1Ob300/75; 5Ob619/76; 1Ob700/76; 5Ob616/78 (5Ob617/78); 6Ob710/78; 1Ob738/80; 6Ob723/82; 2Ob523/83; 1Ob764/83; 3Ob550/85; 8Ob597/85; 1Ob602/94; 7Ob631/94; 4Ob262/98b; 10Ob143/99y; 10Ob22/00h; 4Ob63/19x; 5Ob5/24g; 4Ob180/25m; 5Ob82/26h; 2026-07-14): »Grundsätzlich ist im Kündigungsstreit, in dem über die Wirksamkeit einer Rechtshandlung, nämlich der Aufkündigung, entschieden wird, der Zeitpunkt der Aufkündigung, daß heißt ihrer Zustellung, maßgebend. Eine Durchbrechung dieses Grundsatzes wurde von der Rechtsprechung nur ausnahmsweise anerkannt, wenn - wie insbesondere bei Wegfall des Kündigungsgrundes des Eigenbedarfes - die Durchführung des Grundsatzes des § 572 ZPO offenbar zu unbilligen Entscheidungen führen würde.« Einordnung: Im Kündigungsstreit ist grundsätzlich der Zeitpunkt der Zustellung maßgebend, Durchbrechungen sind nur ausnahmsweise anerkannt (Entscheidungen von 1953 bis 2026); modelliert in `massgeblicherZeitpunkt572`.
* § 572, OGH **RS0020941** (`ECLI:AT:OGH0002:1975:RS0020941`, 6Ob28/75 (6Ob29/75; 6Ob30/75; 6Ob49/75); 8Ob516/77; 6Ob639/93 (6Ob640/93); 6Ob1525/95 (6Ob1526/95); 1Ob127/06t; 10Ob46/19s; 3Ob64/21i; 7Ob21/23y; 2023-05-16): »Eine Kündigung ist dann für rechtsunwirksam zu erklären, wenn eine dasselbe Bestandverhältnis betreffende, zu einem früheren Kündigungstermin eingebrachte Kündigung bereits für rechtswirksam erklärt worden ist. In einem solchen Fall ist das Bestandverhältnis durch diese Kündigung aufgelöst. Es fehlt daher denknotwendigerweise an der Möglichkeit, das Bestandverhältnis zu einem späteren Termin noch einmal aufzulösen (RZ 1937, 237 = MietSlg 13396; MietSlg 4111).« Einordnung: Eine Kündigung ist für rechtsunwirksam zu erklären, wenn eine zu einem früheren Termin eingebrachte Kündigung desselben Bestandverhältnisses schon für rechtswirksam erklärt wurde (Entscheidungen von 1975 bis 2023); modelliert in `spaetereKuendigungUnwirksam572`.
* § 572, OGH **RS0044763** (`ECLI:AT:OGH0002:1974:RS0044763`, 4Ob591/74; 1Ob208/08g; 5Ob219/22z; 2023-01-19): »Wird eine gerichtliche Aufkündigung für rechtswirksam erkannt, dann endet das Bestandverhältnis immer mit dem gemäß § 562 Abs 1 ZPO in der Kündigung anzugebenden Zeitpunkt, gleichgültig, ob das die Kündigung für rechtswirksam erklärende Urteil des Gerichtes vor oder nach diesem Zeitpunkt ergeht.« Einordnung: Wird die Aufkündigung für rechtswirksam erkannt, endet das Bestandverhältnis mit dem angegebenen Zeitpunkt, gleichgültig, wann das Urteil ergeht (Entscheidungen von 1974 bis 2023); modelliert in `endeDesBestandverhaeltnisses572`.
* § 572, OGH **RS0044917** (`ECLI:AT:OGH0002:1965:RS0044917`, 6Ob27/65; 4Ob591/74; 1Ob208/08g; 5Ob219/22z; 2023-01-19): »Ein Mietverhältnis endet mit dem Kündigungstermin, wenn die für diesen Termin ausgesprochene Kündigung für rechtswirksam erklärt wurde. Daran ändert nichts, dass das Urteil, mit dem diese Rechtswirksamerklärung erfolgte, erst nach Ablauf des Kündigungstermins erging, da damit doch die Kündigung vom Zeitpunkt ihrer Anbringung an für rechtswirksam erkannt wurde (vgl MietSlg 2699). Die Bestimmungen des § 38 Abs 2 MG über das Aufrechtbleiben der Rechte und Pflichten aus dem Mietverhältnis setzen, sofern nicht die Weiterbenützung mit Zustimmung des Vermieters erfolgt, die Bewilligung der Verlängerung der Räumungsfrist durch das Gericht, sei es bereits in dem Urteil (§ 38 Abs 1 MG), sei es über einen später fristgerecht eingebrachten Antrag (§§ 39, 40 Abs 1 und 2 MG) voraus.« Einordnung: Ein Mietverhältnis endet mit dem Kündigungstermin, wenn die Kündigung für rechtswirksam erklärt wurde, auch wenn das Urteil erst nach dem Termin ergeht (Entscheidungen von 1965 bis 2023); modelliert in `endeDesBestandverhaeltnisses572`.
* § 572, OGH **RS0041238** (`ECLI:AT:OGH0002:1954:RS0041238`, 3Ob829/53; 3Ob230/55; 1Ob294/56; 7Ob653/80; 3Ob505/84; 1Ob545/95; 7Ob229/11v; 1Ob212/13b; 1Ob69/17d; 6Ob58/18z; 2018-05-24): »Die Entscheidung, die über eine für einen anderen Termin erfolgte Kündigung ergangen ist, schafft für eine spätere Aufkündigung keine materielle Rechtskraft, da in den beiden Verfahren der Gegenstand der Entscheidung nicht der gleiche ist.« Einordnung: Die Entscheidung über eine Kündigung zu einem anderen Termin schafft für eine spätere Aufkündigung keine materielle Rechtskraft (Entscheidungen von 1954 bis 2018); modelliert in `rechtskraftFuerAnderenTermin572`.
* § 572, OGH **RS0044892** (`ECLI:AT:OGH0002:1951:RS0044892`, 1Ob171/51; 3Ob525/52; 3Ob228/54; 8Ob16/64; 6Ob136/63; 6Ob245/64; 5Ob187/64; 1Ob181/65; 6Ob219/66; 8Ob226/67; 7Ob4/69; 6Ob231/69; 5Ob285/69; 6Ob320/70; 6Ob123/74; 4Ob588/74; 5Ob619/76; 3Ob657/77; 7Ob711/79; 7Ob753/83; 3Ob550/85; 1Ob602/94; 7Ob2067/96p; 1Ob208/08g; 4Ob231/10i; 10Ob10/16t; 2016-03-15): »Grundsätzlich ist die Zulässigkeit einer Kündigung nach dem Zeitpunkt ihrer Zustellung zu beurteilen. Ausnahmsweise ist jedoch auf die Verhältnisse bei Schluss der Verhandlung erster Instanz Rücksicht zu nehmen, wenn dies im Interesse des Mieters erforderlich ist, um eine offenbar unbillige Entscheidung zu vermeiden. Dies gilt insbesondere auch für den Kündigungsgrund des § 19 Abs 2 Z 10 MG (Verurteilung zu 5 Jahren Kerker).« Einordnung: Die Zulässigkeit einer Kündigung ist nach dem Zeitpunkt der Zustellung zu beurteilen, ausnahmsweise nach dem Schluss der Verhandlung erster Instanz, wenn dies zur Vermeidung einer offenbar unbilligen Entscheidung erforderlich ist (Entscheidungen von 1951 bis 2016); modelliert in `massgeblicherZeitpunkt572`.
* § 572, OGH **RS0041554** (`ECLI:AT:OGH0002:1988:RS0041554`, 3Ob581/87; 9ObA89/11w; 2011-07-27): »Ist in den Entscheidungen der Vorinstanzen der nach § 572 letzter Halbsatz ZPO erforderliche Ausspruch unterblieben, so berichtigt der OGH den unvollständigen Urteilsspruch durch die entsprechende Ergänzung.« Einordnung: Ist der nach § 572 letzter Halbsatz erforderliche Ausspruch unterblieben, ergänzt ihn der OGH (Entscheidungen von 1988 bis 2011); im Doc-Kommentar von `urteilsinhaltVollstaendig572` genannt.
* § 572, OGH **RS0044794** (`ECLI:AT:OGH0002:1986:RS0044794`, 3Ob608/86; 4Ob25/97y; 1Ob284/99t; 3Ob71/05w; 2005-04-27): »Trotz unterbliebener Zurückweisung ist die verspätete Anbringung der Aufkündigung wahrnehmbar, wenn über rechtzeitig angebrachte Einwendungen das Verfahren nach den §§ 571 f ZPO eingeleitet wurde. In einem solchen Fall hat das Gericht die Verspätung auf Antrag, aber auch ohne eine solche ausdrückliche Einwendung von Amts wegen wahrzunehmen und die Aufkündigung nach § 572 ZPO mit Urteil aufzuheben; eine ausdrückliche Einwendung ist dann nicht notwendig, wenn sich die Umstände, aus denen sich die verspätete Anbringung der Aufkündigung ergibt, zB bereits aus dem unbestritten gebliebenen Vorbringen in der Aufkündigung ergeben.« Einordnung: Die verspätete Anbringung ist trotz unterbliebener Zurückweisung von Amts wegen wahrzunehmen und die Aufkündigung nach § 572 mit Urteil aufzuheben (Entscheidungen von 1986 bis 2005); im Modul `Aufkuendigung560` zu `zurueckweisungNachFristbeginn563` genannt, hier nicht modelliert.
* § 572, OGH **RS0044884** (`ECLI:AT:OGH0002:1952:RS0044884`, 2Ob439/52; 3Ob308/56; 1Ob434/57; 1Ob359/61; 7Ob245/64; 5Ob341/65 (5Ob351/65); 6Ob320/70; 1Ob575/82; 8Ob647/93; 1Ob299/98x; 6Ob9/02w; 2002-09-12): »Während die Angabe des Kündigungstermines in der Aufkündigung als rechtsgeschäftliche Erklärung einer Korrektur durch das Gericht im Urteil nicht zugänglich ist, kann bei der Entscheidung über den in der Kündigung enthaltenen Räumungsantrag ein verfehlter Räumungstermin (wenn der Fehler in den Einwendungen gerügt wurde) berichtigt werden. Die im § 560 Z 2 ZPO erwähnte besondere Ortsgewohnheit kommt in erster Linie nur für den Räumungstermin in Betracht, während als Kündigungstermin das Ende der Zinsperiode anzunehmen oder doch als stillschweigend vereinbart anzusehen ist.« Einordnung: Die Angabe des Kündigungstermins in der Aufkündigung ist einer Korrektur durch das Gericht nicht zugänglich; ein verfehlter Räumungstermin kann berichtigt werden (Entscheidungen von 1952 bis 2002); Berichtigung des Urteilsspruchs, nicht modelliert.
* § 572, OGH **RS0035291** (`ECLI:AT:OGH0002:1936:RS0035291`, 3Ob1071/36; 8Ob218/66; 7Ob296/01g; 2001-12-19): »Der Mangel der Vertretungsbefugnis im Zeitpunkte der Kündigung kann bis zum Schluß der Verhandlung behoben werden. (Nachträgliche Abgabe und Annahme der Erbserklärung desjenigen, der als Vertreter der kündigenden Verlassenschaft einschreitet).« Einordnung: Der Mangel der Vertretungsbefugnis im Zeitpunkt der Kündigung kann bis zum Schluss der Verhandlung behoben werden (Entscheidungen von 1936 bis 2001); Vertretungsmangel, nicht modelliert.

## Spannungen

### Personenkreis des § 568: nur der Afterbestandnehmer?
**Art:** Ergänzung

**Wortlaut:** § 568 Satz 2 ZPO: „sind auch gegen den Afterbestandnehmer wirksam und vollstreckbar, sofern nicht ein zwischen dem Afterbestandnehmer und dem Bestandgeber bestehendes Rechtsverhältnis entgegensteht.“ (`NOR12020714`).

**Rechtsprechung:** OGH RS0044949, Entscheidungen von 1957 bis 1983: »Obwohl § 568 ZPO nur vom Afterbestandnehmer spricht, so umfaßt der Räumungsvollzug doch alle Personen, die Rechte lediglich vom Verpflichteten ableiten.« OGH RS0000907, Entscheidungen von 1971 bis 2025: »Nach ständiger Rechtsprechung umfaßt der Räumungsvollzug alle Personen, die Rechte an dem zu räumenden Bestandgegenstand lediglich vom Verpflichteten ableiten. Gleiches gilt für andere Räumungsverpflichtungen. Nur solche Personen fallen nicht unter § 568 ZPO, die selbständige Rechte auf Grund eines zwischen ihnen und der betreibenden Partei bestehenden direkten Rechtsverhältnissen haben. Aber auch ihnen steht nur die Möglichkeit offen, dem Räumungsvollzug mit einer Widerspruchsklage nach § 37 EO zu begegnen.«

**Modell:** Der Text nennt nur den Afterbestandnehmer; die Rechtsprechung erfasst alle Personen, die ihre Rechte lediglich vom Verpflichteten ableiten, und nimmt selbständig Berechtigte aus. `wirkungGegenAfterbestandnehmer568` rechnet beide Lesarten (`Lesart568.wortlaut`, `Lesart568.rechtsprechung`); der Satz `afterbestandnehmer568_beispiele` zeigt den Unterschied.

### Dauer der Einwendungsfrist: drei beziehungsweise acht Tage oder vier Wochen?
**Art:** Höchstgericht

**Wortlaut:** § 562 Abs 1 Satz 3 ZPO: „Zur Anbringung der Einwendungen ist eine Frist von vier Wochen zu bestimmen.“ (`NOR12039902`); § 570 Satz 2 ZPO: „560 bis 569 festgesetzten Fristen können nicht verlängert werden.“ (`NOR12020716`).

**Rechtsprechung:** OGH RS0044899, eine Entscheidung von 1962: »Eine entgegen den Vorschriften der §§ 562, 570 ZPO erfolgte Festsetzung der Frist für die Erhebung von Einwendungen gegen eine Aufkündigung in einem drei bzw acht Tagen übersteigenden Ausmaß ist unwirksam. Einwendungen, die später als nach drei bzw acht Tagen eingebracht wurden, sind als verspätet zu behandeln, auch wenn sie innerhalb der im Gerichtsbeschluß unrichtig länger angegebenen Einwendungsfrist erstattet wurden.«

**Modell:** Der Rechtssatz nennt Einwendungsfristen von drei beziehungsweise acht Tagen; der geltende Text nennt vier Wochen. Belegt ist nur das Auseinandergehen von Rechtssatz und geltendem Wortlaut; dass es auf einer früheren Fassung des § 562 beruht, ist eine Vermutung (die Fassungsgeschichte wurde nicht geprüft), deshalb steht hier nicht ‚Novelle‘. Das Modell folgt dem Text (`einwendungsfristEnde562` im Modul `Aufkuendigung560`, Satz `uebergabeauftrag567_beispiele` im Modul `Aufkuendigung560`); der Rechtssatz hat keine Wirkung im Modell. Die Unverlängerbarkeit rechnet `verlaengerungDerFrist570` (Satz `verfahren570_571_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Wenn der Bestandgeber es dabei bewenden lässt‘ (§ 569):** Nach OGH RS0020790 (2025), RS0020804 (2025), RS0033050 (2025), RS0032945 (2025) und RS0032952 (2018) wird die Vermutung durch eine eindeutige, unverzügliche Erklärung des Bestandgebers widerlegt; der Text nennt das nicht. Das Modell rechnet nur die Fortsetzung des Gebrauchs und die fehlende Klage (`stillschweigendeErneuerung569`).
* **‚Ob und inwieweit‘ (§ 572 Satz 1):** Der Text sagt nicht, welcher Zeitpunkt für die Beurteilung maßgebend ist; OGH RS0044752 (2026) und RS0044892 (2016) nennen die Zustellung, ausnahmsweise den Schluss der Verhandlung erster Instanz. `massgeblicherZeitpunkt572` rechnet beides, die Ausnahme als Eingabe.


## Befunde

Das Modul `Bestandverfahren568` bildet §§ 568 bis 572 in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Afterbestandnehmer (`afterbestandnehmer568_beispiele`):** Die Wirkung gegen den Afterbestandnehmer besteht, wenn kein entgegenstehendes Rechtsverhältnis vorliegt; selbständig Berechtigte sind nach beiden Lesarten ausgeschlossen, andere abgeleitet Berechtigte nur nach der Rechtsprechung erfasst.
* **Erneuerung und Fristen (`erneuerung569_beispiele`, `erneuerung569_samstagsende`, `verfahren570_571_beispiele`):** ‚Nur dann‘ (§ 569) ist eine notwendige Bedingung: Eine Klage in der Frist schließt die Erneuerung aus, fehlt sie, folgt daraus allein nichts; die Fristen der §§ 560 bis 569 sind unverlängerbar.
* **Verfahren über Einwendungen (`verfahren570_571_beispiele`):** Die vorbereitende Tagsatzung folgt aus rechtzeitigen Einwendungen; verspätete Einwendungen werden zurückgewiesen; das Versäumungsurteil setzt vier Voraussetzungen voraus.
* **Urteil (`urteil572_beispiele`):** Der Ausspruch ist nur vollständig, wenn alle Teile vorhanden sind; die Kündigung wirkt auf den Kündigungstermin; eine Entscheidung für einen anderen Termin hat keine Rechtskraftwirkung.


**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss). „Nur dann“ (§ 569) ist eine notwendige Bedingung; „sofern nicht“ (§ 568) schließt bei entgegenstehendem Rechtsverhältnis aus.
* Die Voraussetzungen sind Wertungen ohne Voreinstellung; die Frist des § 569 (14 Tage nach Ablauf der Bestandzeit) rechnet als materielle Frist; der Fristbeginn ist der Tag nach Ablauf der Bestandzeit, eine Annahme, die der Text nicht sagt.
* Die Frist des § 569 ist eine materielle Frist, ihr Ende rückt nach § 903 Satz 3 ABGB (`NOR12018627`) mit Art 5 EuFrÜb (`NOR12010626`, `Regel.zivilrecht`). Die Einordnung ist gesichert: RS0020836 und OGH 3 Ob 179/07f (27. 2. 2008, `JJT_20080227_OGH0002_0030OB00179_07F0000_000`: »unbestritten«). Für den **Sonntag** ist die Verschiebung entschieden: OGH 6 Ob 575/94 (19. 5. 1994, `JJT_19940519_OGH0002_0060OB00575_9400000_000`) wendet § 903 Satz 3 ABGB auf diese Frist an, die Klage am Montag war rechtzeitig. Für **Samstag und Feiertag** ist sie eine Folgerung aus dem Grundsatz in OGH 7 Ob 157/07z (materielle Fristen, Art 5 EuFrÜb); am **Karfreitag** ist das Ende `offen` (siehe `Grundlagen.Fristende`). § 126 Abs 2 ZPO gälte nur für eine prozessuale Frist (`erneuerungsfristEndeNach569` mit `Regel.zpo126`) und führt nur am Karfreitag zu einem anderen Ergebnis (Satz `erneuerung569_samstagsende`).
* **Zeitlicher Bereich:** Gerechnet wird nach geltendem Recht; Fristenden vor dem 1. 1. 2012 sind nicht geprüft. Bis dahin verschob § 126 Abs 2 ZPO nach seinem Wortlaut nur ein Ende an einem Sonntag oder Feiertag; die heutige Fassung (`NOR40138482`) gilt seit 1. 1. 2012.
* Die Rechtssätze RS0044946 (letzte Entscheidung 1996) und RS0110246 (eine Entscheidung 1998) sind als Eingabe `rechtssatzGiltHeute` ohne Voreinstellung geführt.
* Die Dauer der Einwendungsfrist (§ 562 Abs 1 Satz 3, § 567 Abs 1) steht im Modul `Aufkuendigung560`.


## Mutationstest

`tools/mutiere.py` (ohne Musterlagen und Beispiele, `-j 2`, mit `timeout`, Verzeichnis `~/scratch/mut/z15/`) und Handmutanten (je Definition ohne gültigen Werkzeug-Mutanten; `.ausgeschlossen`, `.nichtGeregelt`, `.besteht` zyklisch vertauscht, `folgeWenn`, `ausschlussWenn` und `notwendigeBedingung` gegeneinander getauscht, Zahlen und Vergleiche verschoben, Wahrheitswerte vertauscht): 64 Mutanten, 57 gültig, 54 getötet, 3 überlebt, 7 ungültig. Alle 3 Überlebenden sind gleichwertig: Operandentausch in den Summanden von `tagesfristEnde` (`erneuerungsfristEnde569`, zweimal) und in der kommutativen `Wertung.und` (`urteilsinhaltVollstaendig572`).

**Nachlauf nach dem Review (19. Dezember 2026, Befund 1, `tools/mutiere.py` mit `--def erneuerungsfristEndeNach569 --def erneuerungsfristEnde569`, Verzeichnis `~/scratch/mut/z15-fix/`):** 27 Mutanten, 23 gültig, 23 getötet, 0 überlebt, 4 ungültig; der Satz `erneuerung569_samstagsende` bricht die Mutanten, die den Rahmen vertauschen oder den Samstag fest verschieben.

**Nach der Umstellung auf die materielle Frist (22. Dezember 2026, `-j 1`, Issue #1176; die übrigen Zahlen sind der Stand davor):** `erneuerungsfristEndeNach569`, `erneuerungsfristEnde569`: 22 Mutanten, 19 gültig, alle getötet, 3 ungültig.

Definitionen ohne gültigen Werkzeug-Mutanten (`vorbereitendeTagsatzung571`, `zurueckweisungVerspaeteterEinwendungen571`): 7 Handmutanten, alle gültig und getötet. Alle 4 Sätze brechen Mutanten.

## Nicht modelliert

Nicht abgebildet sind das materielle Bestandrecht der Untermiete und der Kündigung (RS0020641, RS0020665, RS0018042), die Exekution (RS0000352, RS0000911), die Fragen des § 1114 ABGB zum Bewendenlassen (RS0020790, RS0032945, RS0020804, RS0033050, RS0032952) und die Schriftform nach dem MRG (RS0030289, RS0014381).
* @nicht-modelliert p571/abs1/satz2: Anweisung an das Gericht, bei der Anberaumung der Tagsatzungen und der Fristbestimmung auf die Dringlichkeit der Bestandsachen Bedacht zu nehmen; eine Ermessensanweisung ohne bestimmte Rechtsfolge.

**Frühjahr 2020:** Die Zeit vom 22. März bis 30. April 2020 wird nach § 2 1. COVID-19-JuBG nicht eingerechnet (`Grundlagen.HemmungFruehjahr2020`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 568 bis 572 ZPO, OGH RS0000907, RS0044949, RS0020790, RS0081661, RS0044915, RS0131950, RS0041352, RS0039681, RS0036834, RS0044898, RS0044946, RS0044752, RS0020941, RS0044763, RS0044917, RS0041238, RS0044892, RS0041554 | `afterbestandnehmer568_beispiele`, `erneuerung569_beispiele`, `verfahren570_571_beispiele`, `urteil572_beispiele`

namespace AustrianLawLean.ZPO.Bestandverfahren568

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn notwendigeBedingung folgeWenn)

/-! ## Verhältnis zum Afterbestandnehmer (§ 568) -/

/-- Wer von der Wirkung der gegen den Bestandnehmer erwirkten Entscheidungen betroffen sein soll: der Afterbestandnehmer (so der Wortlaut), eine andere Person, die ihre Rechte am Bestandgegenstand lediglich vom Verpflichteten ableitet, oder eine Person mit selbständigen Rechten auf Grund eines Rechtsverhältnisses zur betreibenden Partei. -/
inductive Person568 where
  | afterbestandnehmer
  | andereAbgeleiteteBerechtigte
  | selbstaendigBerechtigte
  deriving DecidableEq, Repr

/-- Die Lesart des betroffenen Personenkreises: nur der Afterbestandnehmer (Wortlaut) oder, nach der Rechtsprechung (OGH RS0044949, RS0000907), alle Personen, die Rechte lediglich vom Verpflichteten ableiten. -/
inductive Lesart568 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 568 Satz 1 und 2:** Alle gegen den Bestandnehmer erwirkten Aufkündigungen, Aufträge, Entscheidungen und Verfügungen, die das Bestehen oder die Auflösung eines Bestandvertrags über einen der in § 560 bezeichneten Gegenstände betreffen, sind auch gegen den Afterbestandnehmer wirksam und vollstreckbar, sofern nicht ein zwischen dem Afterbestandnehmer und dem Bestandgeber bestehendes Rechtsverhältnis entgegensteht: `besteht`, wenn die Entscheidung gegen den Bestandnehmer erwirkt wurde, einen Gegenstand des § 560 betrifft, die Person erfasst ist (Wortlaut: der Afterbestandnehmer; Rechtsprechung: auch andere abgeleitet Berechtigte) und kein Rechtsverhältnis entgegensteht (`nein`); `ausgeschlossen`, wenn ein Rechtsverhältnis entgegensteht (‚sofern nicht‘) oder die Person selbständige Rechte gegen die betreibende Partei hat (OGH RS0000907: nur noch die Widerspruchsklage nach § 37 EO); ‚nicht geregelt‘, wenn eine andere Voraussetzung fehlt; `offen`, wenn das Rechtsverhältnis offen ist.
    * @key p568/t1/satz1
    * @key p568/t1/satz2 -/
def wirkungGegenAfterbestandnehmer568 (l : Lesart568) (p : Person568) (gegenBestandnehmerErwirkt gegenstandNachParagraph560 : Bool)
    (rechtsverhaeltnisZumBestandgeberEntgegen : Wertung) : Ausgang :=
  if !(gegenBestandnehmerErwirkt && gegenstandNachParagraph560) then .nichtGeregelt
  else match p with
    | .selbstaendigBerechtigte => .ausgeschlossen
    | .andereAbgeleiteteBerechtigte =>
        (match l with
          | .wortlaut => .nichtGeregelt
          | .rechtsprechung =>
              (match rechtsverhaeltnisZumBestandgeberEntgegen with
                | .ja => .ausgeschlossen
                | .nein => .besteht
                | .offen => .offen))
    | .afterbestandnehmer =>
        (match rechtsverhaeltnisZumBestandgeberEntgegen with
          | .ja => .ausgeschlossen
          | .nein => .besteht
          | .offen => .offen)

/-! ## Stillschweigende Erneuerung (§ 569) -/

/-- **§ 569 (Frist, ein Rahmen):** Das Ende der Frist, binnen der eine Klage auf Zurückstellung oder Zurücknahme des Bestandgegenstandes zu erheben ist, nach dem Rahmen `r` der Verschiebung: vierzehn Tage nach Ablauf der Bestandzeit, bei Verträgen, die ursprünglich auf kürzere Zeit als einen Monat geschlossen wurden, die Hälfte der ursprünglich bedungenen Zeit (in Tagen). Bei ungerader Zahl von Tagen sagt der Text nicht, ob auf- oder abgerundet wird: `Ende.aus` der beiden Enden, `offen` dazwischen, wenn sie sich unterscheiden. Der Rahmen ist ein Parameter, weil der Text keinen nennt; `erneuerungsfristEnde569` setzt ihn.
    * @key p569/t1 -/
def erneuerungsfristEndeNach569 (r : Regel) (k : Fristkalender) (ablaufDerBestandzeit : Tag) (kuerzerAlsEinMonat : Bool) (dauerInTagen : Nat) : Ende :=
  if kuerzerAlsEinMonat then
    let e1 := AustrianLawLean.Grundlagen.HemmungFruehjahr2020.ende r k ablaufDerBestandzeit (ablaufDerBestandzeit + dauerInTagen / 2)
    let e2 := AustrianLawLean.Grundlagen.HemmungFruehjahr2020.ende r k ablaufDerBestandzeit (ablaufDerBestandzeit + (dauerInTagen + 1) / 2)
    Ende.aus (min e1.frueh e2.frueh) (max e1.spaet e2.spaet)
  else AustrianLawLean.Grundlagen.HemmungFruehjahr2020.ende r k ablaufDerBestandzeit (ablaufDerBestandzeit + 14)

/-- **§ 569 (Frist):** Das Ende der Frist als materielle Frist (`Regel.zivilrecht`: § 903 Satz 3 ABGB, Art 5 EuFrÜb): Samstag, Sonntag und Feiertag rücken auf den nächsten Werktag (OGH 6 Ob 575/94 für den Sonntag, sonst Folgerung), am Karfreitag ist das Ende `offen`. `offen` ist es außerdem, wenn die halbe Zeit bei ungerader Zahl von Tagen je nach Rundung an verschiedenen Tagen endet.
    * @key p569/t1 -/
def erneuerungsfristEnde569 (k : Fristkalender) (ablaufDerBestandzeit : Tag) (kuerzerAlsEinMonat : Bool) (dauerInTagen : Nat) : Ende :=
  erneuerungsfristEndeNach569 .zivilrecht k ablaufDerBestandzeit kuerzerAlsEinMonat dauerInTagen

/-- **§ 569:** Bestandverträge, die durch Zeitablauf erlöschen, ohne dass es einer Aufkündigung bedarf, sind dadurch, dass der Bestandnehmer fortfährt, den Gegenstand zu gebrauchen, und der Bestandgeber es dabei bewenden lässt, nur dann als stillschweigend erneuert anzusehen, wenn binnen der Frist weder vom Bestandgeber eine Klage auf Zurückstellung noch vom Bestandnehmer auf Zurücknahme erhoben wird: ‚nur dann‘ nennt eine notwendige Bedingung: Wird in der Frist eine Klage erhoben (`keineKlageInDerFrist = nein`), ist die Erneuerung `ausgeschlossen`; fehlt eine Klage, ist daraus allein nichts geregelt (‚nicht geregelt‘); `offen` bei offener Wertung. Ohne Fortsetzung des Gebrauchs und Bewendenlassen gilt der Paragraph nicht (‚nicht geregelt‘). Die Vermutung ist widerlegt, wenn der Bestandgeber seinen Willen, eine Erneuerung zu verhindern, deutlich und unverzüglich ausdrückt (OGH RS0020790; nicht modelliert).
    * @key p569/t1 -/
def stillschweigendeErneuerung569 (gebrauchFortgesetzt bestandgeberLaesstBewenden : Bool) (keineKlageInDerFrist : Wertung) : Ausgang :=
  if gebrauchFortgesetzt && bestandgeberLaesstBewenden then notwendigeBedingung keineKlageInDerFrist else .nichtGeregelt

/-! ## Fristen in Bestandsachen (§ 570) -/

/-- **§ 570 Satz 1 und 2:** Die in den §§ 560 bis 569 festgesetzten Fristen können nicht verlängert werden: `ausgeschlossen` ist die Verlängerung einer in den §§ 560 bis 569 festgesetzten Frist; sonst ‚nicht geregelt‘. Diese Fristen sind prozessuale Notfristen, sodass die Verbesserung von Inhaltsmerkmalen der Aufkündigung regelmäßig nicht in Betracht kommt, soweit es nicht bloß unwesentliche Fehler sind (OGH RS0081661, Entscheidungen von 1995 bis 2014).
    * @key p570/t1/satz1
    * @key p570/t1/satz2 -/
def verlaengerungDerFrist570 (fristNachParagraph560Bis569 : Bool) : Ausgang :=
  if fristNachParagraph560Bis569 then .ausgeschlossen else .nichtGeregelt

/-! ## Verfahren über Einwendungen (§ 571) -/

/-- **§ 571 Abs 1 Satz 1:** Über rechtzeitig erhobene Einwendungen ist eine vorbereitende Tagsatzung anzuberaumen: `besteht`, wenn die Einwendungen rechtzeitig erhoben sind; ‚nicht geregelt‘ sonst; `offen` bei offener Rechtzeitigkeit.
    * @key p571/abs1/satz1 -/
def vorbereitendeTagsatzung571 (einwendungenRechtzeitig : Ausgang) : Ausgang :=
  match einwendungenRechtzeitig with
  | .besteht => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-- Die Rolle der Partei im Verfahren über die Einwendungen. -/
inductive Rolle571 where
  | klaeger
  | andere
  deriving DecidableEq, Repr

/-- **§ 571 Abs 2:** Die Partei, von der die Kündigung oder die Aufforderung zur Zurückstellung oder zur Zurücknahme des Bestandgegenstandes ausging, ist als Kläger anzusehen: `klaeger` für diese Partei; für die andere nur ‚nicht geregelt‘ (`andere`: der Text nennt ihre Rolle nicht). Die Aufkündigung ist in ihrer Funktion einer Klage gleichgestellt (OGH RS0131950, RS0044915; Rechtsstreit schon mit der Zustellung anhängig, RS0036834).
    * @key p571/abs2 -/
def rolleDerPartei571 (kuendigungOderAufforderungGingVonIhrAus : Bool) : Rolle571 :=
  if kuendigungOderAufforderungGingVonIhrAus then .klaeger else .andere

/-- **§ 571 Abs 3:** Verspätet angebrachte Einwendungen wider die Aufkündigung eines Bestandvertrags oder gegen den gerichtlichen Auftrag zur Übergabe oder Übernahme sind von Amts wegen ohne Verhandlung zurückzuweisen: `besteht` (die Zurückweisung ist geboten), wenn die Einwendungen feststehend verspätet sind; ‚nicht geregelt‘ bei `nein`; `offen` bei `offen`. Ein Beschluss, dass die Einwendungen als rechtzeitig angenommen werden, ist keiner formellen Rechtskraft fähig; stellt das Gericht später die Verspätung fest, ist, wenn schon das Verfahren über die Einwendungen eingeleitet war, mit Urteil zu entscheiden (OGH RS0044898).
    * @key p571/abs3 -/
def zurueckweisungVerspaeteterEinwendungen571 (verspaetet : Wertung) : Ausgang :=
  folgeWenn verspaetet

/-- **§ 571 Abs 4:** Bleibt eine der Parteien nach rechtzeitig erhobenen Einwendungen von einer Tagsatzung aus, bevor sie sich durch mündliches Vorbringen zur Hauptsache in den Streit eingelassen hat, ist auf Antrag der erschienenen Partei ein Versäumungsurteil nach § 396 zu fällen: `besteht`, wenn alle Voraussetzungen vorliegen; sonst ‚nicht geregelt‘.
    * @key p571/abs4 -/
def versaeumungsurteil571 (einwendungenRechtzeitig parteiAusgeblieben nochNichtEingelassen antragDerErschienenen : Bool) : Ausgang :=
  if einwendungenRechtzeitig && parteiAusgeblieben && nochNichtEingelassen && antragDerErschienenen then .besteht else .nichtGeregelt

/-- Nach der Zustellung kann die gerichtliche Aufkündigung eines Bestandgegenstandes nicht mehr einseitig zurückgenommen werden (OGH RS0044946, Entscheidungen von 1926 bis 1996); nach Erhebung von Einwendungen kann eine Kündigung unter Vorbehalt der Wiedereinbringung zum gleichen Termin ohne Zustimmung des Beklagten nicht mehr zurückgezogen werden (RS0039681, 1953 bis 2017): `ausgeschlossen` ist die einseitige Zurücknahme nach der Zustellung; sonst ‚nicht geregelt‘. Der Rechtssatz RS0044946 ist sehr alt (Eingabe `rechtssatzGiltHeute` ohne Voreinstellung).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 571. -/
def einseitigeZuruecknahme571 (aufkuendigungZugestellt : Bool) (rechtssatzGiltHeute : Wertung) : Ausgang :=
  if aufkuendigungZugestellt then ausschlussWenn rechtssatzGiltHeute else .nichtGeregelt

/-! ## Das erledigende Urteil (§ 572) -/

/-- Der Inhalt des Urteils, das das Verfahren über die Einwendungen erledigt (§ 572), je Merkmal als Wertung ohne Voreinstellung. -/
structure Urteilsinhalt572 where
  /-- Ausspruch, ob und inwieweit die Aufkündigung oder der Auftrag nach § 567 als wirksam erkannt oder aufgehoben wird. -/
  wirksamkeitAusgesprochen : Wertung
  /-- Bei Behauptung verspäteter Zustellung: Ausspruch, zu welchem Termin die Aufkündigung wirksam ist. -/
  terminBeiVerspaetungAusgesprochen : Wertung
  /-- Ausspruch, ob und wann der Beklagte verpflichtet ist, den Bestandgegenstand zu übergeben oder zu übernehmen. -/
  uebergabepflichtAusgesprochen : Wertung

/-- **§ 572 Satz 1 und 2:** In dem das Verfahren über Einwendungen erledigenden Urteil ist auszusprechen, ob und inwieweit und, bei Behauptung verspäteter Zustellung, zu welchem Termin die Aufkündigung oder der Auftrag nach § 567 als wirksam erkannt oder aufgehoben wird, sowie ob und wann der Beklagte verpflichtet ist, den Bestandgegenstand zu übergeben oder zu übernehmen: ‚ist auszusprechen‘ nennt notwendige Bestandteile: `ausgeschlossen` (der Spruch ist unvollständig), wenn einer fehlt (der Termin nur, wenn Verspätung behauptet wird); sonst ‚nicht geregelt‘; `offen`, wenn einer offen ist und keiner fehlt. Fehlt der Ausspruch in den Vorentscheidungen, ergänzt der OGH den Spruch (RS0041554).
    * @key p572/t1/satz1
    * @key p572/t1/satz2 -/
def urteilsinhaltVollstaendig572 (verspaetungBehauptet : Bool) (i : Urteilsinhalt572) : Ausgang :=
  notwendigeBedingung
    (Wertung.und i.wirksamkeitAusgesprochen
      (Wertung.und (if verspaetungBehauptet then i.terminBeiVerspaetungAusgesprochen else .ja) i.uebergabepflichtAusgesprochen))

/-- Ein Beispiel für die Sätze (keine Voreinstellung der Eingabe): alle Aussprüche vorhanden. -/
def urteilsinhaltMuster : Urteilsinhalt572 :=
  { wirksamkeitAusgesprochen := .ja, terminBeiVerspaetungAusgesprochen := .ja, uebergabepflichtAusgesprochen := .ja }

/-- Wird eine gerichtliche Aufkündigung für rechtswirksam erkannt, endet das Bestandverhältnis immer mit dem in der Kündigung angegebenen Zeitpunkt, gleichgültig, ob das Urteil vor oder nach diesem Zeitpunkt ergeht (OGH RS0044763, RS0044917): Das Ende des Bestandverhältnisses ist der Kündigungstermin (`some`), wenn die Aufkündigung wirksam erkannt ist; sonst `none`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 572. -/
def endeDesBestandverhaeltnisses572 (aufkuendigungWirksamErkannt : Bool) (kuendigungstermin : Datum) : Option Datum :=
  if aufkuendigungWirksamErkannt then some kuendigungstermin else none

/-- Für die Zulässigkeit einer Kündigung ist grundsätzlich der Zeitpunkt der Zustellung maßgebend; ausnahmsweise ist auf die Verhältnisse bei Schluss der Verhandlung erster Instanz Rücksicht zu nehmen, wenn dies im Interesse des Mieters erforderlich ist, um eine offenbar unbillige Entscheidung zu vermeiden (OGH RS0044752, RS0044892, Entscheidungen von 1951 bis 2026): der maßgebende Zeitpunkt (`some`); `none`, wenn die Ausnahme offen ist.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 572. -/
def massgeblicherZeitpunkt572 (zustellung schlussDerVerhandlungErsterInstanz : Tag) (ausnahmeWegenOffenbarUnbilligerEntscheidung : Wertung) : Option Tag :=
  match ausnahmeWegenOffenbarUnbilligerEntscheidung with
  | .ja => some schlussDerVerhandlungErsterInstanz
  | .nein => some zustellung
  | .offen => none

/-- Nach Erlassung eines Übernahmsauftrags kann die Aufkündigung nicht mehr wegen Verspätung zurückgewiesen werden; der Übernahmsauftrag kann nach § 572 nur nach mündlicher Verhandlung auf Grund von Einwendungen durch Urteil aufgehoben werden (OGH RS0110246, eine Entscheidung von 1998; Geltung heute nicht geprüft, Eingabe `rechtssatzGiltHeute` ohne Voreinstellung): `ausgeschlossen` ist die Zurückweisung wegen Verspätung nach Erlassung des Auftrags.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 563 und § 572. -/
def zurueckweisungWegenVerspaetungNachAuftrag572 (uebernahmsauftragErlassen : Bool) (rechtssatzGiltHeute : Wertung) : Ausgang :=
  if uebernahmsauftragErlassen then ausschlussWenn rechtssatzGiltHeute else .nichtGeregelt

/-- Die Entscheidung über eine für einen anderen Termin erfolgte Kündigung schafft für eine spätere Aufkündigung keine materielle Rechtskraft, weil der Gegenstand der Entscheidung nicht der gleiche ist (OGH RS0041238, RS0041352); wurde aber eine zu einem früheren Termin eingebrachte Kündigung für rechtswirksam erklärt, ist die spätere für rechtsunwirksam zu erklären, weil das Bestandverhältnis schon aufgelöst ist (RS0020941): `ausgeschlossen` ist die Rechtskraftwirkung bei anderem Termin; ‚nicht geregelt‘ beim gleichen Termin.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 571 und § 572. -/
def rechtskraftFuerAnderenTermin572 (gleicherTermin : Bool) : Ausgang :=
  if gleicherTermin then .nichtGeregelt else .ausgeschlossen

/-- Die spätere Kündigung ist rechtsunwirksam, wenn eine zu einem früheren Termin eingebrachte Kündigung desselben Bestandverhältnisses schon für rechtswirksam erklärt wurde (OGH RS0020941): `besteht` (die Rechtsunwirksamkeit), wenn dies der Fall ist; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 572. -/
def spaetereKuendigungUnwirksam572 (fruehereKuendigungWirksamErklaert : Bool) : Ausgang :=
  if fruehereKuendigungWirksamErklaert then .besteht else .nichtGeregelt

/-! ## Sätze -/

theorem afterbestandnehmer568_beispiele :
    wirkungGegenAfterbestandnehmer568 .wortlaut .afterbestandnehmer true true .nein = .besteht ∧
    wirkungGegenAfterbestandnehmer568 .wortlaut .afterbestandnehmer true true .ja = .ausgeschlossen ∧
    wirkungGegenAfterbestandnehmer568 .wortlaut .afterbestandnehmer true true .offen = .offen ∧
    wirkungGegenAfterbestandnehmer568 .wortlaut .afterbestandnehmer false true .nein = .nichtGeregelt ∧
    wirkungGegenAfterbestandnehmer568 .wortlaut .afterbestandnehmer true false .nein = .nichtGeregelt ∧
    wirkungGegenAfterbestandnehmer568 .wortlaut .selbstaendigBerechtigte true true .nein = .ausgeschlossen ∧
    wirkungGegenAfterbestandnehmer568 .rechtsprechung .selbstaendigBerechtigte true true .nein = .ausgeschlossen ∧
    wirkungGegenAfterbestandnehmer568 .wortlaut .andereAbgeleiteteBerechtigte true true .nein = .nichtGeregelt ∧
    wirkungGegenAfterbestandnehmer568 .rechtsprechung .andereAbgeleiteteBerechtigte true true .nein = .besteht ∧
    wirkungGegenAfterbestandnehmer568 .rechtsprechung .andereAbgeleiteteBerechtigte true true .ja = .ausgeschlossen ∧
    wirkungGegenAfterbestandnehmer568 .rechtsprechung .andereAbgeleiteteBerechtigte true true .offen = .offen ∧
    wirkungGegenAfterbestandnehmer568 .rechtsprechung .andereAbgeleiteteBerechtigte false true .nein = .nichtGeregelt := by decide

/-- § 569: Bei vierzehn Tagen nach Ablauf am Freitag, 27. 11. 2026, endet die Klagefrist am 11. 12. 2026. Bei einem Vertrag auf zehn Tage (kürzer als ein Monat) ist die Hälfte fünf Tage: Ablauf am 2. 12. 2026, Ende am 7. 12. 2026; bei neun Tagen fällt das Ende bei Abrundung (vier Tage) auf den Sonntag, 6. 12., und rückt auf den 7. 12., bei Aufrundung (fünf Tage) auf den 7. 12.: beide gleich. Bei Ablauf am 14. 12. 2026 und neun Tagen ist das Ende bei vier Tagen der 18. 12., bei fünf Tagen der Samstag, 19. 12., also der 21. 12.: `offen` dazwischen. -/
theorem erneuerung569_beispiele :
    erneuerungsfristEnde569 kalender2026 (tagNr 2026 11 27) false 0 = .am (tagNr 2026 12 11) ∧
    erneuerungsfristEnde569 kalender2026 (tagNr 2026 12 2) true 10 = .am (tagNr 2026 12 7) ∧
    erneuerungsfristEnde569 kalender2026 (tagNr 2026 12 2) true 9 = .am (tagNr 2026 12 7) ∧
    erneuerungsfristEnde569 kalender2026 (tagNr 2026 12 14) true 9 = .offen (tagNr 2026 12 18) (tagNr 2026 12 21) ∧
    stillschweigendeErneuerung569 true true .nein = .ausgeschlossen ∧ stillschweigendeErneuerung569 true true .ja = .nichtGeregelt ∧
    stillschweigendeErneuerung569 true true .offen = .offen ∧ stillschweigendeErneuerung569 false true .nein = .nichtGeregelt ∧
    stillschweigendeErneuerung569 true false .nein = .nichtGeregelt := by decide

theorem verfahren570_571_beispiele :
    verlaengerungDerFrist570 true = .ausgeschlossen ∧ verlaengerungDerFrist570 false = .nichtGeregelt ∧
    vorbereitendeTagsatzung571 .besteht = .besteht ∧ vorbereitendeTagsatzung571 .offen = .offen ∧
    vorbereitendeTagsatzung571 .ausgeschlossen = .nichtGeregelt ∧ vorbereitendeTagsatzung571 .nichtGeregelt = .nichtGeregelt ∧
    rolleDerPartei571 true = .klaeger ∧ rolleDerPartei571 false = .andere ∧
    zurueckweisungVerspaeteterEinwendungen571 .ja = .besteht ∧ zurueckweisungVerspaeteterEinwendungen571 .nein = .nichtGeregelt ∧
    zurueckweisungVerspaeteterEinwendungen571 .offen = .offen ∧
    versaeumungsurteil571 true true true true = .besteht ∧ versaeumungsurteil571 false true true true = .nichtGeregelt ∧
    versaeumungsurteil571 true false true true = .nichtGeregelt ∧ versaeumungsurteil571 true true false true = .nichtGeregelt ∧
    versaeumungsurteil571 true true true false = .nichtGeregelt ∧
    einseitigeZuruecknahme571 true .ja = .ausgeschlossen ∧ einseitigeZuruecknahme571 true .nein = .nichtGeregelt ∧
    einseitigeZuruecknahme571 true .offen = .offen ∧ einseitigeZuruecknahme571 false .ja = .nichtGeregelt := by decide

/-- § 569, Ende an einem freien Tag. Ablauf der Bestandzeit am Samstag, 14. 11. 2026: Das rechnerische Ende, Samstag, 28. 11., rückt auf Montag, 30. 11.; eine Klage am Montag ist rechtzeitig, am Dienstag nicht mehr. Ablauf am Sonntag, 15. 11.: Ende am Sonntag, 29. 11., ebenso Montag, 30. 11. Ablauf am Freitag, 4. 12.: Ende am Freitag, 18. 12., keine Verschiebung. Ablauf am Freitag, 20. 3.: Ende am Karfreitag, 3. 4., `offen` bis Dienstag, 7. 4.; nur hier weicht § 126 Abs 2 ZPO ab (fest der 7. 4.). -/
theorem erneuerung569_samstagsende :
    erneuerungsfristEnde569 kalender2026 (tagNr 2026 11 14) false 0 = .am (tagNr 2026 11 30) ∧
    erneuerungsfristEndeNach569 .zpo126 kalender2026 (tagNr 2026 11 14) false 0 = .am (tagNr 2026 11 30) ∧
    (erneuerungsfristEnde569 kalender2026 (tagNr 2026 11 14) false 0).rechtzeitig (tagNr 2026 11 30) = .ja ∧
    (erneuerungsfristEnde569 kalender2026 (tagNr 2026 11 14) false 0).rechtzeitig (tagNr 2026 12 1) = .nein ∧
    erneuerungsfristEnde569 kalender2026 (tagNr 2026 11 15) false 0 = .am (tagNr 2026 11 30) ∧
    erneuerungsfristEnde569 kalender2026 (tagNr 2026 12 4) false 0 = .am (tagNr 2026 12 18) ∧
    erneuerungsfristEnde569 kalender2026 (tagNr 2026 3 20) false 0 = .offen (tagNr 2026 4 3) (tagNr 2026 4 7) ∧
    erneuerungsfristEndeNach569 .zpo126 kalender2026 (tagNr 2026 3 20) false 0 = .am (tagNr 2026 4 7) := by decide

theorem urteil572_beispiele :
    urteilsinhaltVollstaendig572 true urteilsinhaltMuster = .nichtGeregelt ∧
    urteilsinhaltVollstaendig572 false urteilsinhaltMuster = .nichtGeregelt ∧
    urteilsinhaltVollstaendig572 true { urteilsinhaltMuster with wirksamkeitAusgesprochen := .nein } = .ausgeschlossen ∧
    urteilsinhaltVollstaendig572 true { urteilsinhaltMuster with terminBeiVerspaetungAusgesprochen := .nein } = .ausgeschlossen ∧
    urteilsinhaltVollstaendig572 false { urteilsinhaltMuster with terminBeiVerspaetungAusgesprochen := .nein } = .nichtGeregelt ∧
    urteilsinhaltVollstaendig572 true { urteilsinhaltMuster with uebergabepflichtAusgesprochen := .nein } = .ausgeschlossen ∧
    urteilsinhaltVollstaendig572 true { urteilsinhaltMuster with uebergabepflichtAusgesprochen := .offen } = .offen ∧
    urteilsinhaltVollstaendig572 true { urteilsinhaltMuster with uebergabepflichtAusgesprochen := .offen, wirksamkeitAusgesprochen := .nein } = .ausgeschlossen ∧
    endeDesBestandverhaeltnisses572 true ⟨2026, 12, 31⟩ = some ⟨2026, 12, 31⟩ ∧ endeDesBestandverhaeltnisses572 false ⟨2026, 12, 31⟩ = none ∧
    massgeblicherZeitpunkt572 (tagNr 2026 3 1) (tagNr 2026 9 1) .nein = some (tagNr 2026 3 1) ∧
    massgeblicherZeitpunkt572 (tagNr 2026 3 1) (tagNr 2026 9 1) .ja = some (tagNr 2026 9 1) ∧
    massgeblicherZeitpunkt572 (tagNr 2026 3 1) (tagNr 2026 9 1) .offen = none ∧
    zurueckweisungWegenVerspaetungNachAuftrag572 true .ja = .ausgeschlossen ∧ zurueckweisungWegenVerspaetungNachAuftrag572 true .nein = .nichtGeregelt ∧
    zurueckweisungWegenVerspaetungNachAuftrag572 true .offen = .offen ∧ zurueckweisungWegenVerspaetungNachAuftrag572 false .ja = .nichtGeregelt ∧
    rechtskraftFuerAnderenTermin572 false = .ausgeschlossen ∧ rechtskraftFuerAnderenTermin572 true = .nichtGeregelt ∧
    spaetereKuendigungUnwirksam572 true = .besteht ∧ spaetereKuendigungUnwirksam572 false = .nichtGeregelt := by decide

/-- Frühjahr 2020: Ablauf der Bestandzeit am 6. März, die 14 Tage enden am 20. März. Ablauf am 9. März: 40 Tage länger, Samstag, 2. Mai, also 4. Mai. -/
example :
    erneuerungsfristEndeNach569 AustrianLawLean.Grundlagen.Fristende.Regel.zpo126 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 3 6) false 0 = .am (AustrianLawLean.AVG.Fristen.tagNr 2020 3 20) ∧
    erneuerungsfristEndeNach569 AustrianLawLean.Grundlagen.Fristende.Regel.zpo126 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 3 9) false 0 = .am (AustrianLawLean.AVG.Fristen.tagNr 2020 5 4) := by decide +kernel

end AustrianLawLean.ZPO.Bestandverfahren568