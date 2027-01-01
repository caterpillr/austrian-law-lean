import AustrianLawLean.StPO.Kostenersatzpflicht
import AustrianLawLean.StPO.BeitragKostenAngeklagter
import AustrianLawLean.StPO.Beschluesse
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft

/-!
# Kosten der Verteidigung und Vertretung: wer sie zahlt, Pauschalbeitrag für den Verfahrenshilfeverteidiger, Bestimmung der Höhe (§§ 393 bis 395 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 393 (`NOR40229384`), § 394 (`NOR40093496`), § 395 (`NOR40229385`).

Das Modul rechnet, **wer die Kosten der Vertretung trägt** (§ 393 Abs 1: wer sich eines Vertreters bedient, in der Regel auch bei amtswegiger Beigabe; Abs 4: der Beschuldigte, Privatankläger, Privatbeteiligte
und Anzeiger, denen der Ersatz der Prozesskosten zur Last fällt, auch alle Kosten der Verteidigung und Vertretung; Abs 4a: der Privatankläger bei Ehrdelikten im Wege der Telekommunikation, wenn das Verfahren auf andere
Weise als durch Schuldspruch endet), **den Pauschalbeitrag zu den Kosten des Verfahrenshilfeverteidigers** (Abs 1a: Höchstbeträge nach § 393a), **die baren Auslagen des Verfahrenshilfeverteidigers** (Abs 2),
**die Vertreterkosten des auf den Zivilrechtsweg verwiesenen Privatbeteiligten** (Abs 5), **die Belohnung des Verteidigers** (§ 394: freies Übereinkommen) und **wie das Gericht die Höhe der zu ersetzenden Kosten
bestimmt** (§ 395: Antrag, Äußerung, Gebührenrechnung, Prüfung der Notwendigkeit, aufschiebende Wirkung der Beschwerde, amtswegig bestellter Verteidiger). Die Brücken führen zu `StPO.Kostenersatzpflicht` (wer die
Prozesskosten trägt, mit der Lücke bei Ehrdelikten), `StPO.BeitragKostenAngeklagter` (die Höchstbeträge des Pauschalbeitrags) und `StPO.Beschluesse` (aufschiebende Wirkung).

Zitate:
* **§ 393 StPO:**
  * § 393 Abs 1: „Wer sich im Strafverfahren eines Vertreters bedient, hat in der Regel auch die für diese Vertretung auflaufenden Kosten, und zwar selbst in dem Falle zu zahlen, wenn ihm ein solcher Vertreter von Amts wegen beigegeben wird.“
  * § 393 Abs 1a Satz 1: „Ein Angeklagter, dem ein Verteidiger nach § 61 Abs. 2 beigegeben wurde, hat einen Pauschalbeitrag zu dessen Kosten zu tragen, wenn ihm der Ersatz der Prozeßkosten überhaupt zur Last fällt und sein und seiner Familie, für deren Unterhalt er zu sorgen hat, zur einfachen Lebensführung notwendiger Unterhalt dadurch nicht beeinträchtigt wird.“
  * § 393 Abs 1a Satz 2: „Für die Bemessung dieses Pauschalbeitrages gelten die im § 393a Abs. 1 angeführten Grundsätze und die dort genannten Höchstbeträge.“
  * § 393 Abs 2 Satz 1: „Einem nach § 61 Abs. 2 beigegebenen Verteidiger sind, soweit nicht nach § 56 Abs. 2 vorzugehen ist, auf sein Verlangen die nötig gewesenen und wirklich bestrittenen baren Auslagen vom Bund zu vergüten.“
  * § 393 Abs 2 Satz 2: „Zu diesen Auslagen gehören auch die Kosten eines Dolmetschers, soweit dessen Beiziehung zu den Besprechungen zwischen dem Verteidiger und dem Beschuldigten notwendig war; solche Kosten sind bis zu dem Ausmaß zu vergüten, das sich in sinngemäßer Anwendung der Bestimmungen des Gebührenanspruchsgesetzes 1975 ergibt.“
  * § 393 Abs 4: „In den Fällen, in denen dem Beschuldigten, dem Privatankläger, dem Privatbeteiligten (§ 72) oder dem, der eine wissentlich falsche Anzeige gemacht hat, der Ersatz der Prozeßkosten überhaupt zur Last fällt, haben diese Personen auch alle Kosten der Verteidigung und der Vertretung zu ersetzen.“
  * § 393 Abs 4a: „Wird ein Strafverfahren wegen übler Nachrede (§ 111 StGB), Vorwurf einer schon abgetanen gerichtlich strafbaren Handlung (§ 113 StGB) oder Beleidigung (§ 115 StGB), die im Wege einer Telekommunikation oder unter Verwendung eines Computersystems begangen wurden, auf andere Weise als durch einen Schuldspruch beendigt, so hat im Haupt- und Rechtsmittelverfahren der Privatankläger dem Angeklagten alle Kosten der Verteidigung zu ersetzen, sofern nicht ohnedies eine Ersatzpflicht nach Abs. 4 vorliegt.“
  * § 393 Abs 5: „Soweit jedoch der Privatbeteiligte mit seinen privatrechtlichen Ansprüchen auf den Zivilrechtsweg verwiesen worden ist, bilden die zur zweckentsprechenden Geltendmachung seiner Ansprüche im Strafverfahren aufgewendeten Kosten seines Vertreters einen Teil der Kosten des zivilgerichtlichen Verfahrens, in dem über den Anspruch erkannt wird.“
* **§ 394 StPO:**
  * § 394: „Gebührt dem Verteidiger oder dem Vertreter gemäß § 73 eine Belohnung, so ist ihre Bestimmung sowohl in dem Falle, wenn sich der Beschuldigte, der Privatankläger oder der Privatbeteiligte selbst einen solchen wählte, als auch dann, wenn dem Angeklagten ein Verteidiger von Amts wegen beigegeben wurde, dem freien Übereinkommen zwischen dem Vertreter und dem Zahlungspflichtigen überlassen.“
* **§ 395 StPO:**
  * § 395 Abs 1 Satz 1: „Wird über die Höhe der gemäß § 393 Abs. 4 oder Abs. 4a zu ersetzenden Kosten keine Einigung erzielt, so hat das Gericht, das in erster Instanz entschieden hat, auf Antrag eines der Beteiligten die zu ersetzenden Kosten mit Beschluss zu bestimmen.“
  * § 395 Abs 1 Satz 2: „Vor der Bemessung der Gebühren ist dem Gegner des Antragstellers Gelegenheit zur Äußerung zu geben.“
  * § 395 Abs 1 Satz 3: „Wird der Antrag von der zum Ersatze der Kosten verurteilten Partei gestellt, so hat das Gericht dem Gegner aufzutragen, seine Gebührenrechnung binnen einer angemessenen Frist vorzulegen, widrigenfalls die Gebühren auf Grund der vom Antragsteller beigebrachten und sonst dem Gerichte zur Verfügung stehenden Behelfe bestimmt würden.“
  * § 395 Abs 2 Satz 1: „Bei der Bemessung der Gebühren ist auch zu prüfen, ob die vorgenommenen Vertretungshandlungen notwendig waren oder sonst nach der Beschaffenheit des Falles gerechtfertigt sind.“
  * § 395 Abs 2 Satz 2: „Die Kosten des Bemessungsverfahrens sind als Kosten des Strafverfahrens anzusehen.“
  * § 395 Abs 4: „Einer rechtzeitig eingebrachten Beschwerde gegen einen Beschluss gemäß Abs. 1 kommt aufschiebende Wirkung zu.“
  * § 395 Abs 5 Satz 1: „Die vorhergehenden Absätze sind auch anzuwenden, wenn zwischen dem von Amts wegen bestellten Verteidiger und dem von ihm vertretenen Angeklagten über die Entlohnung kein Übereinkommen erzielt wird.“
  * § 395 Abs 5 Satz 2: „Das Gericht hat die Entlohnung des von Amts wegen bestellten Verteidigers festzusetzen und dem Angeklagten die Zahlung aufzutragen.“
  * § 395 Abs 5 Satz 3: „Der rechtskräftige Beschluß ist vollstreckbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 393 Abs 4a tritt mit 31. Dezember 2026 außer Kraft (§ 514 Abs 46); § 393 ab 1. Jänner 2027 (`NOR40229389`) hat ihn nicht mehr, die übrigen Absätze sind gleich.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph). Treffer: § 393: 70 (gelesen: 10); § 394: 1 (gelesen); § 395: 41 (gelesen: 10). **Bei § 393 und § 395 sind die weiteren 60 und 31 Treffer nicht gelesen.** Nicht abgefragt: VwGH und VfGH.
* **OGH RS0131084** (`ECLI:AT:OGH0002:2016:RS0131084`, 15Os107/16y; 2016-11-16; zu § 393): »Die in § 393 Abs 4 StPO normierte Ersatzpflicht hinsichtlich der dem Angeklagten erwachsenen Kosten seiner Verteidigung umfasst nicht den Honoraranspruch eines diesem gemäß § 61 Abs 2 StPO beigegebenen Verfahrenshilfeverteidigers.« Gerechnet in `umfangDerVertretungskosten` (das Honorar des Verfahrenshilfeverteidigers fällt nicht unter Abs 4; der Weg ist der Pauschalbeitrag nach Abs 1a).
* **OGH RS0131530** (`ECLI:AT:OGH0002:2017:RS0131530`, 15Os36/17h (15Os37/17f); 2017-05-24; zu § 393): »Aus § 393 Abs 4 StPO ist kein Recht eines (sogar freigesprochenen) Angeklagten auf Ersatz seiner Verteidigerkosten durch einen verurteilten Mitangeklagten abzuleiten. Verfahrensbeteiligte, denen (nur) die Rechte eines Angeklagten und keine weitergehenden Rechte zukommen, haben in dieser Eigenschaft daher auch kein Recht auf Ersatz ihnen aufgelaufener Verteidigerkosten durch einen im selben Verfahren schuldig gesprochenen Angeklagten.« Gerechnet in `verteidigerkostenGegenMitangeklagten`.
* **OLG Linz RL0000246** (`ECLI:AT:OLG0459:2024:RL0000246`, 9Bs4/24p; 9Bs184/24h; 2024-09-09; Norm StPO § 393): »Abfragekosten für die Einsicht in den elektronisch geführten Akt resultieren aus einem mit einem privaten Unternehmen autonom vereinbarten Entgelt. Die Kosten können für jeden Rechtsanwalt, je nachdem welcher Übermittlungs- und Verrechnungsstelle er sich bedient, variieren oder gar nicht anfallen. Daher sind solche Abfragekosten ihrer Art nach keine ersatzfähigen Barauslagen iSd § 393 Abs 2 StPO, sondern vielmehr nicht gesondert zu ersetzender Kanzleiaufwand, den das Bundesministerium für Justiz der Österreichischen Rechtsanwaltskammer im Rahmen eines pauschalen Honorarsatzes für erbrachte Verfahrenshilfeleistungen jährlich vergütet.« Gerechnet in `barauslageDesVerfahrenshilfeverteidigers` (Abfragekosten für die Akteneinsicht sind Kanzleiaufwand; RL0000249 ist nur ein Stichwort, siehe unten). Altersvermerk: 2024.
* **OGH RS0035894** (`ECLI:AT:OGH0002:1972:RS0035894`, 7Ob183/72 (7Ob184/72); 7Ob156/74; 7Ob8/77; 6Ob556/77; 1Ob11/77; 6Ob211/16x; 2Ob153/19t; 2020-05-26; zu § 393): »Die einem auf den Zivilrechtsweg verwiesenen Privatbeteiligten im Strafverfahren aufgelaufenen Vertreterkosten bilden nur dann einen Teil der Kosten des Zivilverfahrens, wenn im letzteren über den Anspruch, nämlich den Hauptanspruch, erkannt wird. Wird noch vor Einleitung des Zivilverfahrens der Hauptanspruch durch Vergleich bereinigt, und geht es im Prozeß allein um die Kosten der Privatbeteiligung, so trifft die Einforderung einen selbständigen und nicht, wie sonst bei Verfahrenskosten, die mit einer Hauptforderung einhergehen, einen bloß akzessorischen Anspruch (1 Ob 175/66 = EvBl 1966/500) und kann folglich auch nicht auf §§ 41 ff ZPO gestützt werden. Es handelt sich daher auch nicht um einen nach der ZPO zu beurteilenden Kostenanspruch, sondern um einen Anspruch bürgerlichen Rechts (vgl Fasching II 303 Abs 2), wobei unter den gegebenen Umständen Schadenersatz als Rechtsgrund in Betracht kommt.« Gerechnet in `vertreterkostenTeilDesZivilverfahrens` (nur dann, wenn im Zivilverfahren über den Hauptanspruch erkannt wird).
* **OGH RS0035951** (`ECLI:AT:OGH0002:1981:RS0035951`, 8Ob244/80; 2Ob153/19t; 6Ob178/24f; 2025-06-04; zu § 393): »Besteht die Möglichkeit, den Anspruch auf Ersatz von Privatbeteiligtenkosten im Hauptverfahren über den zivilrechtlichen Anspruch zu verlangen (§ 54 Abs 2 ZPO), bleibt der akzessorische Charakter der Kostenforderung erhalten; solche Kosten können daher nicht in einem eigenen Verfahren begehrt werden (vgl Fasching II, 311, 312).« Gerechnet in `selbstaendigeKostenklage` (nicht im eigenen Verfahren, wenn im Hauptverfahren möglich).
* **OGH RS0045791** (`ECLI:AT:OGH0002:1966:RS0045791`, 7Ob377/65; 6Ob267/70; 7Ob183/72 (7Ob184/72); 1Ob184/74; 11Os161/88 (11Os162/88); 2Ob153/19t; 2020-05-26; zu § 393): »Befriedigt der im Strafverfahren Verurteilte den Anspruch vor Einbringung der Klage, so kann der Beschädigte die Kosten der Privatbeteiligung selbständig im Rechtsstreit geltend machen (SZ 15/12, VersR 1955,318 ua).« Gerechnet in `selbstaendigeKostenklage` (Befriedigung vor Einbringung der Klage: selbständig im Rechtsstreit).
* **OGH RS0035919** (`ECLI:AT:OGH0002:1974:RS0035919`, 6Ob147/74; 8Ob159/79; 1Ob591/80; 5Ob32/84; 5Ob334/98y; 8ObA73/03y; 9ObA133/12t; 15Os88/20k; 15Os153/24z (15Os154/24x; 15Os155/24v; 15Os156/24s); 2025-03-26; zu § 393): »Bei gemeinsamer Vertretung mehrerer Personen durch einen Rechtsanwalt ist die Frage des Kostenersatzes bei Obsiegen gegenüber nur einer von diesen Personen im allgemeinen auf Grund der Annahme zu lösen, dass die Personen den Rechtsanwalt nach Kopfteilen bezahlen und sie daher nach außen nur den jeweils entfallenden Kopfteil der gemeinsamen Kosten zu beziehen oder zu fordern haben (ZBl 1915/82, 5 Ob 110/73).« Gerechnet in `KostenVertretung.kopfteil` (gemeinsame Vertretung mehrerer Personen durch einen Rechtsanwalt: Kopfteile, im Allgemeinen).
* **OGH RS0000158** (`ECLI:AT:OGH0002:1991:RS0000158`, 12Os126/91; 15Os157/91; 15Os73/10i; 15Os124/23h; 2023-12-14; zu § 395): »Das Gericht hat nach § 395 Abs 1 StPO nicht etwa über die Kostenersatzpflicht im Grunde zu befinden - darüber wird anläßlich der Verfahrenseinstellung erkannt (§ 390 Abs 1 StPO) -, und auch nicht über die Möglichkeit eines Übereinkommens, sondern unter Beachtung der Grundsätze des Abs 2 und 3 des § 395 StPO ausschließlich über die Höhe der Kosten. Gerade darin liegt der gesetzliche Auftrag des § 395 StPO, der (unter Ausklammerung des Zivilgerichtes) zwecks Schaffung eines Exekutionstitels (§ 1 Z 8 EO) an das Strafgericht gerichtet ist.« Gerechnet in `gerichtBestimmtKosten` (das Gericht entscheidet nur über die Höhe, nicht über den Grund).
* **OGH RS0101521** (`ECLI:AT:OGH0002:1980:RS0101521`, 6Ob505/80; 1Ob640/94; 15Os124/23h; 2023-12-14; zu § 395): »Die Zuständigkeitsnorm des § 395 Abs 1 ist einschränkend in dem Sinn auszulegen, daß das im § 395 Abs 1 genannte Gericht zur Bestimmung über die Höhe der Verteidigungskosten oder Vertretungskosten nur unter der Voraussetzung eines vorausgegangenen strafgerichtlichen Ausspruches über den Grund der prozessualen Kostenersatzpflicht zuständig sein kann.« Gerechnet in `gerichtBestimmtKosten` (nur bei vorausgegangenem Ausspruch über den Grund der Kostenersatzpflicht).
* **OGH RS0122939** (`ECLI:AT:OGH0002:2007:RS0122939`, 12Os36/07x; 15Os140/18d; 2018-11-21; zu § 395): »Kostenersatz ist zu gewähren, wenn die Vertretungshandlung - gemessen am objektiven Maßstab einer zweckentsprechenden Rechtsverfolgung - notwendig war.« Gerechnet in `vertretungshandlungErsetzbar` (notwendig nach objektivem Maßstab: Kostenersatz zu gewähren).
* **OGH RS0101257** (`ECLI:AT:OGH0002:1951:RS0101257`, 5Os126/51; 1Os323/50; 5Os731/56; 13Os22/14f; 2014-06-05; zu § 395): »Eine Festsetzung der Kosten eines Privatbeteiligten im Rahmen eines Strafverfahrens ist nur dann statthaft, wenn das Strafgericht zumindest über einen Teil der geltend gemachten Ersatzansprüche im Adhäsionsverfahren erkannt hat, keinesfalls aber dann, wenn der Privatbeteiligte mit seinen gesamten Ersatzansprüchen auf den Zivilrechtsweg verwiesen wurde.« Gerechnet in `festsetzungPrivatbeteiligtenkosten` (nur bei teilweisem Erkennen im Adhäsionsverfahren).
* **OGH RS0134934** (`ECLI:AT:OGH0002:2024:RS0134934`, 15Os92/24d (15Os93/24a); 2024-10-09; zu § 395): »Schließt sich der Verletzte dem Strafverfahren gem § 117 Abs 4 erster Satz StGB als Nebenankläger an, wird dieses (auch) als ein solches über eine Privatanklage geführt, weshalb für die Entlohnung der Vertretung des Nebenanklägers Tarifpost 4 Abschnitt I RATG zur Anwendung kommt.« Gerechnet in `KostenVertretung.berechnungsgrundlage` (Nebenankläger: Tarifpost 4 Abschnitt I RATG).

Gelesen und nicht übernommen:
* **§ 393:** RL0000255 (OLG Linz, 2023; im Adhäsionsverfahren ein Zuspruch trotz Anerkenntnisses nur bei Verurteilung und Deckung im Schuldspruch: betrifft den Zuspruch privatrechtlicher Ansprüche nach § 366, nicht die Kosten der Vertretung; § 366 liegt in Paket 14), RS0101335 (OGH; die Entscheidung über die Kostenersatzpflicht ist obligatorisch: ohne eigene Rechenregel, gerechnet in `StPO.Kostenersatzpflicht` nur als Eingabe).
* **§ 393:** RL0000249 (OLG Linz, 2024; zu § 393): »Kein Barauslagenersatz für die Kosten eines Downloads des elektronischen Akts« nur ein Stichwort ohne Begründung und ohne Voraussetzung (die Abfragekosten der Akteneinsicht, RL0000246, sind mit Begründung gerechnet); nicht übernommen. Altersvermerk: 2024, zu den Kosten des elektronischen Akts.
* **§ 395:** RS0101502 (OGH, 1982; zu § 395): »Heranziehung der Autonomen Honorar-Richtlinien als Berechnungsgrundlage für die Angemessenheit der beanspruchten Entlohnung.« nur ein Stichwort: Der Rechtssatz nennt keine Voraussetzung und keinen Umfang (er sagt auch nicht, dass für jeden anderen Fall die Honorar-Richtlinien gelten), daher keine Rechenregel; nicht übernommen. Altersvermerk: 1982.
* **§ 394:** RS0101447 (OGH, 1925; Kostenbestimmung durch das Strafgericht nur bei Bestellung eines amtswegigen Verteidigers, Unzulässigkeit der Bestimmung einer Leistungsfrist: Altersvermerk, ein Rechtssatz zur Rechtslage von 1925; heute lässt § 395 Abs 1 die Bestimmung bei Ersatzpflicht nach § 393 Abs 4 und 4a zu).
* **§ 395:** RL0000255 und RS0101335 (siehe § 393), RS0132387 (OGH, 2018; Kosten eines Normenkontrollverfahrens sind Sonderkosten, die im Anlassverfahren nach dem dort anzuwendenden Prozessrecht zu berücksichtigen sind: Verfassungsprozessrecht), RS0126407 (OGH, 2010; ein Zuspruch einer Entschädigung nach Art 41 MRK gilt alle Kostenersatzansprüche bis zu diesem Zeitpunkt ab: Verfahren vor dem Europäischen Gerichtshof für Menschenrechte, kein Rechenschritt des § 395).

## Spannungen

### § 393 Abs 4a gegen § 390 Abs 1a: Kosten der Verteidigung bei Ehrdelikten im Wege der Telekommunikation
**Art:** Ergänzung

**Wortlaut:** § 393 Abs 4a: „Wird ein Strafverfahren wegen übler Nachrede (§ 111 StGB), Vorwurf einer schon abgetanen gerichtlich strafbaren Handlung (§ 113 StGB) oder Beleidigung (§ 115 StGB), die im Wege einer Telekommunikation oder unter Verwendung eines Computersystems begangen wurden, auf andere Weise als durch einen Schuldspruch beendigt, so hat im Haupt- und Rechtsmittelverfahren der Privatankläger dem Angeklagten alle Kosten der Verteidigung zu ersetzen, sofern nicht ohnedies eine Ersatzpflicht nach Abs. 4 vorliegt.“ Dagegen § 390 Abs 1a (zitiert in `StPO.Kostenersatzpflicht`): Der Privatankläger oder Antragsteller sei bei diesen Delikten nur dann zum Kostenersatz verpflichtet, wenn er den Vorwurf wissentlich falsch erhoben hat.

**Rechtsprechung:** Zur Frage liegt aus der abgefragten Auswahl kein Rechtssatz vor (§ 393: 10 von 70 gelesen). OGH RS0134255 (zu § 390: aus § 390 Abs 1a folge kein Anspruch auf Rückerstattung der Gerichtsgebühren) betrifft eine andere Frage.

**Modell:** Beide Bestimmungen sind Wortlaut, daher keine Auflösung durch Rechtsprechung. Das Modell liest Abs 4a als Sonderregel für die Kosten der Verteidigung (§ 381 Abs 1 Z 8): Der Privatankläger trägt sie bei Ehrdelikten im Wege der Telekommunikation und Beendigung auf andere Weise als durch Schuldspruch auch ohne wissentlich falschen Vorwurf; die übrigen Kosten des Strafverfahrens bleiben nach § 390 Abs 1a an die Wissentlichkeit gebunden (`StPO.Kostenersatzpflicht.kostentragung`). Der Satz `abs4a_schliesst_die_luecke` hält fest, dass beide Lesarten sich dadurch nicht widersprechen: Wo Abs 1a die Prozesskosten ausschließt, besteht die Pflicht nach Abs 4a.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Im § 393a Abs 1 angeführten Grundsätze und … Höchstbeträge‘ (Abs 1a Satz 2):** Die Höchstbeträge stehen heute in § 393a Abs 2, nicht in Abs 1; das Modell liest den Verweis auf Abs 2 (Annahme).
* **‚In der Regel‘ (Abs 1):** Wann die Regel nicht gilt, nennt der Text nicht; das Modell führt die Ausnahme als Wertung (Voreinstellung offen).
* **‚Überhaupt zur Last fällt‘ (Abs 4):** Ob das auch gilt, wenn der Ersatz der Prozesskosten ausgeschlossen ist, sagt der Text nicht; das Modell rechnet hinreichend (ist es erfüllt, ist die Pflicht gegeben; sonst nicht geregelt, kein Ausschluss).
* **‚Soweit nicht nach § 56 Abs 2 vorzugehen ist‘ (Abs 2 Satz 1):** Das Modell führt die Ausnahme als Tatsache und rechnet sie als Ausschluss der Vergütung nach Abs 2.
* **‚Notwendig oder sonst gerechtfertigt‘ (§ 395 Abs 2 Satz 1, RS0122939):** Ob eine Vertretungshandlung notwendig war, ist Wertung des Gerichts; der Satz ist ein Prüfauftrag ohne Rechtsfolge. Das Modell rechnet nach dem Rechtssatz hinreichend (`vertretungshandlungErsetzbar`: ‚ja‘ ergibt die Pflicht zum Ersatz, sonst nicht geregelt, kein Ausschluss; offen bleibt offen); die frühere Eingabe einer ‚sonstigen Rechtfertigung‘ ist entfallen, weil der Satz sie nicht zur Regel macht.
* **‚Im allgemeinen‘ (RS0035919, Kopfteile bei gemeinsamer Vertretung):** Die Teilung nach Kopfteilen ist eine Annahme des Einzelfalls (Wertung ‚ja‘); ohne sie rechnet `KostenVertretung.kopfteil` nichts (`none`), ebenso bei null Personen. Die Kopfteile übersteigen nie die Gesamtkosten (Satz `kopfteile_nie_ueber_gesamt`).
* **‚Auf Verlangen‘ (Abs 2 Satz 1):** Das Verlangen ist Voraussetzung der Vergütung; ohne Verlangen sagt der Text nichts (nicht geregelt).
* **‚Angemessene Frist‘ (§ 395 Abs 1 Satz 3):** Die Länge nennt der Text nicht; das Modell trägt nur, ob die Frist abgelaufen ist (Tatsache).

## Befunde

* **Wer zahlt (`vertretung_beispiele`):** Wer sich eines Vertreters bedient, zahlt in der Regel auch bei amtswegiger Beigabe; die Kosten der Verteidigung und Vertretung trägt, wem der Ersatz der Prozesskosten zur Last fällt; das Honorar des Verfahrenshilfeverteidigers nie nach Abs 4; der Mitangeklagte nie.
* **Pauschalbeitrag (`pauschalbeitrag_beispiele`):** Bei Ersatzpflicht und ungefährdetem Unterhalt mit den Höchstbeträgen des § 393a (30 000, 13 000, 5 000 Euro, Erhöhung bei längerer Dauer und extremem Umfang).
* **Bestimmung (`bestimmung_beispiele`):** Das Gericht bestimmt auf Antrag, wenn keine Einigung erzielt wird und der Grund ausgesprochen ist; die Beschwerde hat aufschiebende Wirkung; der amtswegige Verteidiger wie sonst.
* **Zivilrechtsweg (`zivilweg_beispiele`):** Die Vertreterkosten des Privatbeteiligten sind nur dann Teil der Kosten des Zivilverfahrens, wenn dort über den Hauptanspruch erkannt wird; eine Festsetzung im Strafverfahren nur bei teilweisem Erkennen im Adhäsionsverfahren.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Beträge sind Cent.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, Lauf nach den Änderungen aus dem Review): 75 Mutanten, 59 gültig, 58 getötet, 1 überlebt, 16 ungültig. Der Überlebende ist gleichwertig: In `pauschalbeitragVerfahrenshilfe` sind Operanden von `Wertung.und` vertauscht (kommutativ). Der tautologische Satz `grundlage_eindeutig` (jede Funktion ist eindeutig) ist durch `grundlage_nur_nach_antrag` ersetzt. Sätze ohne brechenden Mutanten: `honorar_verfahrenshilfe_nie_ersetzt`, `vertretungskosten_folgen_kostentragung` und `kein_kopfteil_ohne_annahme`; von Hand gebrochen (das Honorar ‚besteht‘; bei Kostentragung ‚nicht geregelt‘; bei offener Wertung ein Kopfteil), der Bau scheitert jeweils am Satz und an einem Beispiel. Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `vertretungskostenErsatz`, `umfangDerVertretungskosten`, `dolmetscherkostenZaehlen`, `vertretungshandlungErsetzbar`, `entlohnungFestzusetzen`.

## Nicht modelliert

* @nicht-modelliert p393/abs2/satz3: Anmerkung „(Anm.: Abs. 3 aufgehoben durch BGBl. I Nr. 93/2007)“ ohne Rechtsinhalt.
* @nicht-modelliert p395/abs2/satz3: Anmerkung „(Anm.: Abs. 3 aufgehoben durch BGBl. I Nr. 93/2007)“ ohne Rechtsinhalt.
* @nicht-modelliert p395/abs2/satz2: Einordnung der Kosten des Bemessungsverfahrens als Kosten des Strafverfahrens; der Satz nennt weder Voraussetzung noch Höhe noch Frist (die Folge ergibt sich aus den §§ 389 bis 391), ohne eigene Rechenregel.

Alle übrigen Stellen sind einer Definition oder einem Satz zugeordnet (`@key`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 393 bis 395 StPO, OGH RS0131084, RS0131530, RS0035894, RS0035951, RS0045791, RS0035919, RS0000158, RS0101521, RS0122939, RS0101257, RS0134934, OLG RL0000246 | `vertretung_beispiele`, `pauschalbeitrag_beispiele`, `bestimmung_beispiele`, `zivilweg_beispiele`, `abs4a_schliesst_die_luecke`, `abs4a_bis_ende_2026`, `bruecke_pauschalbeitrag_393a`, `pauschalbeitrag_nie_ueber_393a`, `kopfteile_nie_ueber_gesamt`, `kein_kopfteil_ohne_annahme`

namespace AustrianLawLean.StPO.KostenVertretung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht)
open AustrianLawLean.StPO.Kostenersatzpflicht (Person Lage kostentragung kostentragungAm ehrdeliktSonderregelGilt)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 393 Abs 1 und 4: Wer die Kosten der Vertretung trägt -/

/-- § 393 Abs 1: Wer sich im Strafverfahren eines Vertreters bedient, hat in der Regel auch die für diese Vertretung auflaufenden Kosten zu zahlen, und zwar selbst in dem Fall, dass ihm ein solcher Vertreter von Amts wegen beigegeben wird (die Art der Beigabe ändert nichts, daher gibt es dafür keine Eingabe). Hinreichend: Bedient sich jemand eines Vertreters und liegt keine Ausnahme von der Regel vor (Wertung), `besteht` die Pflicht; sonst `nichtGeregelt`.
    * @key p393/abs1 -/
def vertretungskostenSelbst (bedientSichEinesVertreters : Bool) (ausnahmeVonDerRegel : Wertung) : Ausgang :=
  if bedientSichEinesVertreters then vonWertungHinreichend (Wertung.nicht ausnahmeVonDerRegel) else .nichtGeregelt

/-- § 393 Abs 4: In den Fällen, in denen dem Beschuldigten (Angeklagten), dem Privatankläger, dem Privatbeteiligten oder dem, der eine wissentlich falsche Anzeige gemacht hat, der Ersatz der Prozesskosten überhaupt zur Last fällt, haben diese Personen auch alle Kosten der Verteidigung und der Vertretung zu ersetzen. Für den Bund und die Staatsanwaltschaft sagt die Bestimmung nichts. Fällt der Ersatz nicht zur Last, ist das nicht ausgeschlossen, sondern nicht geregelt.
    * @key p393/abs4 -/
def vertretungskostenErsatz (p : Person) (l : Lage) : Ausgang :=
  match p with
  | .bund | .staatsanwaltschaft => .nichtGeregelt
  | _ => match kostentragung p l with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt

/-- Welche Kosten der Vertretung gemeint sind. -/
inductive Vertretungskosten where
  /-- Die Kosten des gewählten Verteidigers oder Vertreters. -/
  | gewaehlterVerteidigerOderVertreter
  /-- Das Honorar eines nach § 61 Abs 2 beigegebenen Verfahrenshilfeverteidigers. -/
  | honorarDesVerfahrenshilfeverteidigers
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0131084) zu § 393 Abs 4: Die Ersatzpflicht hinsichtlich der dem Angeklagten erwachsenen Kosten seiner Verteidigung umfasst nicht den Honoraranspruch eines nach § 61 Abs 2 beigegebenen Verfahrenshilfeverteidigers (`ausgeschlossen`); sein Weg ist der Pauschalbeitrag nach Abs 1a.
    * Rechtsprechung zu § 393. -/
def umfangDerVertretungskosten : Vertretungskosten → Ausgang
  | .gewaehlterVerteidigerOderVertreter => .besteht
  | .honorarDesVerfahrenshilfeverteidigers => .ausgeschlossen

/-- Rechtsprechung (RS0131530) zu § 393 Abs 4: Aus Abs 4 ist kein Recht eines (auch freigesprochenen) Angeklagten auf Ersatz seiner Verteidigerkosten durch einen verurteilten Mitangeklagten abzuleiten; Verfahrensbeteiligte, denen nur die Rechte eines Angeklagten zukommen, haben in dieser Eigenschaft ebenfalls kein Recht auf Ersatz durch einen im selben Verfahren schuldig gesprochenen Angeklagten (je `ausgeschlossen`).
    * Rechtsprechung zu § 393. -/
def verteidigerkostenGegenMitangeklagten (nurRechteEinesAngeklagten : Bool) : Ausgang :=
  if nurRechteEinesAngeklagten then .ausgeschlossen else .nichtGeregelt

/-- § 393 Abs 4a: Wird ein Strafverfahren wegen übler Nachrede, Vorwurf einer schon abgetanen strafbaren Handlung oder Beleidigung, im Wege einer Telekommunikation oder unter Verwendung eines Computersystems begangen, auf andere Weise als durch einen Schuldspruch beendigt, hat im Haupt- und Rechtsmittelverfahren der Privatankläger dem Angeklagten alle Kosten der Verteidigung zu ersetzen, sofern nicht ohnedies eine Ersatzpflicht nach Abs 4 vorliegt (hinreichend: Ehrdelikt im Wege der Telekommunikation, Beendigung ohne Schuldspruch, Verfahren auf Begehren des Privatanklägers; sonst `nichtGeregelt`). Eine wissentlich falsche Erhebung verlangt die Bestimmung nicht.
    Vorfassung bis 31. Dezember 2026, im geltenden Text ohne Stelle. -/
def verteidigungskostenDesPrivatanklaegers (l : Lage) : Ausgang :=
  if l.ehrdeliktImWegeDerTelekommunikation && !l.schuldspruch && l.aufBegehrenDesPrivatanklaegers then .besteht else .nichtGeregelt

/-- § 393 Abs 4 an einem bestimmten Entscheidungstag: wie `vertretungskostenErsatz`, mit der Kostentragung dieses Tages (`StPO.Kostenersatzpflicht.kostentragungAm`, § 390 Abs 1a gilt nur bis Ende 2026). -/
def vertretungskostenErsatzAm (entscheidungstag : Tag) (verfahrenVor2027Begonnen : Bool) (p : Person) (l : Lage) : Ausgang :=
  match p with
  | .bund | .staatsanwaltschaft => .nichtGeregelt
  | _ => match kostentragungAm entscheidungstag verfahrenVor2027Begonnen p l with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt

/-- § 393 Abs 4a an einem bestimmten Entscheidungstag: Die Bestimmung tritt mit 31. Dezember 2026 außer Kraft (§ 514 Abs 46); danach sagt sie nichts mehr, für ein vorher begonnenes Verfahren ist offen, ob sie noch gilt (`StPO.Kostenersatzpflicht.ehrdeliktSonderregelGilt`).
    Vorfassung bis 31. Dezember 2026, im geltenden Text ohne Stelle. -/
def verteidigungskostenDesPrivatanklaegersAm (entscheidungstag : Tag) (verfahrenVor2027Begonnen : Bool) (l : Lage) : Ausgang :=
  match ehrdeliktSonderregelGilt entscheidungstag verfahrenVor2027Begonnen with
  | .ja => verteidigungskostenDesPrivatanklaegers l
  | .nein => .nichtGeregelt
  | .offen => if verteidigungskostenDesPrivatanklaegers l = .besteht then .offen else .nichtGeregelt

/-- Rechtsprechung (RS0035919) zu § 393: Bei gemeinsamer Vertretung mehrerer Personen durch einen Rechtsanwalt ist die Frage des Kostenersatzes bei Obsiegen gegenüber nur einer von ihnen „im allgemeinen“ auf Grund der Annahme zu lösen, dass die Personen den Rechtsanwalt nach Kopfteilen bezahlen. Ob die Annahme im Einzelfall gilt, ist Wertung (Eingabe): Nur bei `ja` ist der Kopfteil der auf die einzelne Person entfallende Anteil der gemeinsamen Kosten (Cent); bei `nein` und `offen` sagt der Rechtssatz nichts (`none`). Ohne Person (`personen = 0`) gibt es keinen Kopfteil (`none`). Annahme: Die Rundung abwärts bei nicht teilbaren Cent ist Sache des Modells, der Rechtssatz sagt dazu nichts. Der Rechtssatz stammt aus dem Zivilrecht (Kostenersatz bei gemeinsamer Vertretung); er wird hier nicht weiter angewandt, als sein Wortlaut reicht.
    * Rechtsprechung zu § 393. -/
def kopfteil (gemeinsameKostenCent personen : Nat) (annahmeGiltImEinzelfall : Wertung) : Option Nat :=
  if personen = 0 then none
  else match annahmeGiltImEinzelfall with
    | .ja => some (gemeinsameKostenCent / personen)
    | _ => none

/-! ## § 393 Abs 1a und 2: Verfahrenshilfeverteidiger -/

/-- § 393 Abs 1a Satz 1: Ein Angeklagter, dem ein Verteidiger nach § 61 Abs 2 beigegeben wurde, hat einen Pauschalbeitrag zu dessen Kosten zu tragen, wenn ihm der Ersatz der Prozesskosten überhaupt zur Last fällt und sein und seiner Familie zur einfachen Lebensführung notwendiger Unterhalt dadurch nicht beeinträchtigt wird (hinreichend; sind beide Voraussetzungen erfüllt, `besteht` die Pflicht; sonst `nichtGeregelt`, offen bleibt offen).
    * @key p393/abs1a/satz1 -/
def pauschalbeitragVerfahrenshilfe (prozesskostenFallenZurLast unterhaltBeeintraechtigt : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und prozesskostenFallenZurLast (Wertung.nicht unterhaltBeeintraechtigt))

/-- § 393 Abs 1a Satz 2: Für die Bemessung dieses Pauschalbeitrags gelten die in § 393a angeführten Grundsätze und die dort genannten Höchstbeträge (das Modell liest den Verweis auf Abs 2, Annahme). Die Höhe (`StPO.BeitragKostenAngeklagter.Beitragshoehe`) ist der bemessene Betrag, höchstens das Höchstmaß des Gerichts; hängt das Höchstmaß an einer offenen Wertung, ist es die Spanne (`offen`), kein gekappter Betrag. Es gibt eine Höhe nur, wenn die Pflicht nach Satz 1 `besteht`; sonst `none` (die Pflicht besteht nicht oder steht nicht fest).
    * @key p393/abs1a/satz2 -/
def pauschalbeitragHoehe (anspruch : Ausgang) (g : Hauptverfahrensgericht) (bemessen : Nat) (laengereDauerDerHauptverhandlung extremerUmfang : Wertung) :
    Option AustrianLawLean.StPO.BeitragKostenAngeklagter.Beitragshoehe :=
  if anspruch = .besteht then some (AustrianLawLean.StPO.BeitragKostenAngeklagter.beitragFestgesetzt g bemessen laengereDauerDerHauptverhandlung extremerUmfang) else none

/-- Die Auslagen, über die die Rechtsprechung zu § 393 Abs 2 entscheidet. -/
inductive Barauslage where
  /-- Die Abfragekosten für die Einsicht in den elektronisch geführten Akt (RL0000246). -/
  | abfrageDesElektronischenAkts
  /-- Eine andere bare Auslage. -/
  | andere
  deriving DecidableEq, Repr

/-- § 393 Abs 2 Satz 1 mit RL0000246: Einem nach § 61 Abs 2 beigegebenen Verteidiger sind, soweit nicht nach § 56 Abs 2 vorzugehen ist, auf sein Verlangen die nötig gewesenen und wirklich bestrittenen baren Auslagen vom Bund zu vergüten (hinreichend: Verlangen und die Wertung nötig gewesen und bestritten ergeben `besteht`; wird nach § 56 Abs 2 vorgegangen, `ausgeschlossen`; ohne Verlangen `nichtGeregelt`). Die Abfragekosten für die Einsicht in den elektronisch geführten Akt sind keine ersatzfähigen Barauslagen, sondern Kanzleiaufwand (`ausgeschlossen`, RL0000246 mit Begründung); zu den Kosten des Downloads sagt das Modell nichts (RL0000249 ist nur ein Stichwort).
    * @key p393/abs2/satz1 -/
def barauslageDesVerfahrenshilfeverteidigers (a : Barauslage) (verlangt nachParagraph56Abs2Vorzugehen : Bool) (noetigGewesenUndBestritten : Wertung) : Ausgang :=
  if a ≠ .andere || nachParagraph56Abs2Vorzugehen then .ausgeschlossen
  else if verlangt then vonWertungHinreichend noetigGewesenUndBestritten else .nichtGeregelt

/-- § 393 Abs 2 Satz 2: Zu diesen Auslagen gehören auch die Kosten eines Dolmetschers, soweit dessen Beiziehung zu den Besprechungen zwischen Verteidiger und Beschuldigtem notwendig war (Wertung, hinreichend); solche Kosten sind bis zu dem Ausmaß zu vergüten, das sich in sinngemäßer Anwendung des Gebührenanspruchsgesetzes 1975 ergibt (der Betrag: höchstens die aufgewendeten Kosten und höchstens die Gebühr nach dem Gebührenanspruchsgesetz, Cent).
    * @key p393/abs2/satz2 -/
def dolmetscherkostenZaehlen (beiziehungNotwendig : Wertung) : Ausgang := vonWertungHinreichend beiziehungNotwendig

/-- Der Betrag der Dolmetscherkosten, der zu vergüten ist (§ 393 Abs 2 Satz 2, zweiter Teil). -/
def dolmetscherkostenBetrag (aufgewendetCent gebuehrNachGebuehrenanspruchsgesetzCent : Nat) : Nat :=
  min aufgewendetCent gebuehrNachGebuehrenanspruchsgesetzCent

/-! ## § 393 Abs 5 und § 394: Zivilrechtsweg und Belohnung -/

/-- § 393 Abs 5 mit RS0035894: Soweit der Privatbeteiligte mit seinen privatrechtlichen Ansprüchen auf den Zivilrechtsweg verwiesen worden ist, bilden die zur zweckentsprechenden Geltendmachung im Strafverfahren aufgewendeten Kosten seines Vertreters einen Teil der Kosten des zivilgerichtlichen Verfahrens, in dem über den Anspruch erkannt wird. Nach dem Rechtssatz nur dann, wenn im Zivilverfahren über den Hauptanspruch erkannt wird (notwendig: wird nicht erkannt, `ausgeschlossen`); wurde nicht verwiesen, sagt Abs 5 nichts.
    * @key p393/abs5 -/
def vertreterkostenTeilDesZivilverfahrens (aufDenZivilrechtswegVerwiesen imZivilverfahrenUeberDenHauptanspruchErkannt : Bool) : Ausgang :=
  if !aufDenZivilrechtswegVerwiesen then .nichtGeregelt
  else if imZivilverfahrenUeberDenHauptanspruchErkannt then .besteht else .ausgeschlossen

/-- Rechtsprechung (RS0035951, RS0045791) zu § 393 Abs 5: Besteht die Möglichkeit, den Anspruch auf Ersatz von Privatbeteiligtenkosten im Hauptverfahren über den zivilrechtlichen Anspruch zu verlangen, können sie nicht in einem eigenen Verfahren begehrt werden (`ausgeschlossen`); befriedigt der Verurteilte den Anspruch vor Einbringung der Klage, kann der Beschädigte die Kosten selbständig im Rechtsstreit geltend machen (`besteht`).
    * Rechtsprechung zu § 393. -/
def selbstaendigeKostenklage (anspruchVorKlageBefriedigt hauptverfahrenMoeglich : Bool) : Ausgang :=
  if anspruchVorKlageBefriedigt then .besteht else if hauptverfahrenMoeglich then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0101257) zu § 395 Abs 1: Eine Festsetzung der Kosten eines Privatbeteiligten im Rahmen eines Strafverfahrens ist nur dann statthaft, wenn das Strafgericht zumindest über einen Teil der geltend gemachten Ersatzansprüche im Adhäsionsverfahren erkannt hat, keinesfalls aber dann, wenn der Privatbeteiligte mit seinen gesamten Ersatzansprüchen auf den Zivilrechtsweg verwiesen wurde (notwendige Bedingung; ist sie erfüllt, folgt die Festsetzung daraus allein nicht, `nichtGeregelt`).
    * Rechtsprechung zu § 395. -/
def festsetzungPrivatbeteiligtenkosten (imAdhaesionsverfahrenTeilweiseErkannt : Bool) : Ausgang :=
  if imAdhaesionsverfahrenTeilweiseErkannt then .nichtGeregelt else .ausgeschlossen

/-- § 394: Gebührt dem Verteidiger oder dem Vertreter nach § 73 eine Belohnung, ist ihre Bestimmung sowohl dann, wenn sich der Beschuldigte, der Privatankläger oder der Privatbeteiligte selbst einen solchen wählte, als auch dann, wenn dem Angeklagten ein Verteidiger von Amts wegen beigegeben wurde, dem freien Übereinkommen zwischen dem Vertreter und dem Zahlungspflichtigen überlassen (`besteht`: das Übereinkommen entscheidet; gebührt keine Belohnung, `nichtGeregelt`).
    * @key p394/t1 -/
def belohnungDurchUebereinkommen (belohnungGebuehrt : Bool) : Ausgang :=
  if belohnungGebuehrt then .besteht else .nichtGeregelt

/-! ## § 395: Bestimmung der Höhe durch das Gericht -/

/-- § 395 Abs 1 Satz 1 mit RS0000158 und RS0101521: Wird über die Höhe der gemäß § 393 Abs 4 oder 4a zu ersetzenden Kosten keine Einigung erzielt, hat das Gericht, das in erster Instanz entschieden hat, auf Antrag eines der Beteiligten die Kosten mit Beschluss zu bestimmen. Das Gericht entscheidet ausschließlich über die Höhe, nicht über den Grund; es ist nur zuständig, wenn ein strafgerichtlicher Ausspruch über den Grund der Kostenersatzpflicht vorausgegangen ist (notwendige Bedingung: fehlt er, `ausgeschlossen`). Sonst: keine Einigung und Antrag ergeben `besteht`, andernfalls `nichtGeregelt`.
    * @key p395/abs1/satz1 -/
def gerichtBestimmtKosten (einigungErzielt antragGestellt ausspruchUeberDenGrundLiegtVor : Bool) : Ausgang :=
  if !ausspruchUeberDenGrundLiegtVor then .ausgeschlossen
  else if !einigungErzielt && antragGestellt then .besteht else .nichtGeregelt

/-- § 395 Abs 1 Satz 2: Vor der Bemessung der Gebühren ist dem Gegner des Antragstellers Gelegenheit zur Äußerung zu geben (Pflicht, sobald die Bemessung ansteht).
    * @key p395/abs1/satz2 -/
def aeusserungsgelegenheit (bemessungSteht : Bool) : Ausgang := if bemessungSteht then .besteht else .nichtGeregelt

/-- Die Grundlage, auf der das Gericht die Gebühren bestimmt (§ 395 Abs 1 Satz 3). -/
inductive Bestimmungsgrundlage where
  /-- Die vom Gegner vorgelegte Gebührenrechnung. -/
  | gebuehrenrechnungDesGegners
  /-- Die vom Antragsteller beigebrachten und sonst dem Gericht zur Verfügung stehenden Behelfe. -/
  | behelfe
  deriving DecidableEq, Repr

/-- Ob und wann der Gegner die Gebührenrechnung vorgelegt hat (§ 395 Abs 1 Satz 3). -/
inductive Vorlage where
  /-- Binnen der gesetzten angemessenen Frist vorgelegt. -/
  | binnenFrist
  /-- Erst nach Ablauf der Frist vorgelegt. -/
  | verspaetet
  /-- Nicht vorgelegt. -/
  | keine
  deriving DecidableEq, Repr

/-- § 395 Abs 1 Satz 3: Wird der Antrag von der zum Ersatz der Kosten verurteilten Partei gestellt, hat das Gericht dem Gegner aufzutragen, seine Gebührenrechnung binnen einer angemessenen Frist vorzulegen, widrigenfalls die Gebühren auf Grund der vom Antragsteller beigebrachten und sonst dem Gericht zur Verfügung stehenden Behelfe bestimmt würden: Wurde die Rechnung binnen der Frist vorgelegt, ist sie die Grundlage; wurde sie verspätet oder gar nicht vorgelegt und ist die Frist abgelaufen, sind es die Behelfe („widrigenfalls“); läuft die Frist noch und fehlt die Rechnung, steht noch nichts fest (`none`). Ohne Antrag der verurteilten Partei sagt der Satz nichts (`none`).
    * @key p395/abs1/satz3 -/
def bestimmungsgrundlage (antragVonDerVerurteiltenPartei : Bool) (vorlage : Vorlage) (fristAbgelaufen : Bool) : Option Bestimmungsgrundlage :=
  if !antragVonDerVerurteiltenPartei then none
  else match vorlage with
    | .binnenFrist => some .gebuehrenrechnungDesGegners
    | .verspaetet => some .behelfe
    | .keine => if fristAbgelaufen then some .behelfe else none

/-- § 395 Abs 2 Satz 1 mit RS0122939: Bei der Bemessung der Gebühren ist auch zu prüfen, ob die vorgenommenen Vertretungshandlungen notwendig waren oder sonst nach der Beschaffenheit des Falles gerechtfertigt sind. Der Satz ist ein Prüfauftrag; er nennt keine Rechtsfolge. Der Rechtssatz sagt, dass Kostenersatz zu gewähren ist, wenn die Vertretungshandlung, gemessen am objektiven Maßstab einer zweckentsprechenden Rechtsverfolgung, notwendig war (hinreichend: `ja` ist `besteht`). Ist sie nicht notwendig, folgt daraus nichts (`nichtGeregelt`: ob sie sonst gerechtfertigt ist, trägt der Satz nicht als Regel, der Prüfauftrag ist kein Ausschluss); ist die Notwendigkeit offen, bleibt es `offen`.
    * @key p395/abs2/satz1 -/
def vertretungshandlungErsetzbar (notwendig : Wertung) : Ausgang := vonWertungHinreichend notwendig

/-- § 395 Abs 4: Einer rechtzeitig eingebrachten Beschwerde gegen einen Beschluss gemäß Abs 1 kommt aufschiebende Wirkung zu (§ 87 Abs 3: die Anordnung ist ausdrücklich); rechtzeitig und gegen einen solchen Beschluss: `besteht`, sonst `nichtGeregelt`.
    * @key p395/abs4 -/
def aufschiebendeWirkungDerBeschwerde (rechtzeitigEingebracht gegenBeschlussNachAbs1 : Bool) : Ausgang :=
  if rechtzeitigEingebracht && gegenBeschlussNachAbs1 then .besteht else .nichtGeregelt

/-- § 395 Abs 5 Satz 1: Die vorhergehenden Absätze sind auch anzuwenden, wenn zwischen dem von Amts wegen bestellten Verteidiger und dem von ihm vertretenen Angeklagten über die Entlohnung kein Übereinkommen erzielt wird (hinreichend: von Amts wegen bestellt und kein Übereinkommen ergeben `besteht`; sonst `nichtGeregelt`).
    * @key p395/abs5/satz1 -/
def bestimmungBeiAmtswegigemVerteidiger (vonAmtsWegenBestellt uebereinkommenErzielt : Bool) : Ausgang :=
  if vonAmtsWegenBestellt && !uebereinkommenErzielt then .besteht else .nichtGeregelt

/-- § 395 Abs 5 Satz 2: Das Gericht hat die Entlohnung des von Amts wegen bestellten Verteidigers festzusetzen und dem Angeklagten die Zahlung aufzutragen (Pflicht, sobald nach Satz 1 vorzugehen ist).
    * @key p395/abs5/satz2 -/
def entlohnungFestzusetzen (nachSatz1VorzugehenIst : Ausgang) : Ausgang :=
  if nachSatz1VorzugehenIst = .besteht then .besteht else if nachSatz1VorzugehenIst = .offen then .offen else .nichtGeregelt

/-- § 395 Abs 5 Satz 3: Der rechtskräftige Beschluss ist vollstreckbar (hinreichend).
    * @key p395/abs5/satz3 -/
def beschlussVollstreckbar (rechtskraeftig : Bool) : Ausgang := if rechtskraeftig then .besteht else .nichtGeregelt

/-- Die Berechnungsgrundlage der Entlohnung, die ein Rechtssatz festlegt. -/
inductive Berechnungsgrundlage where
  /-- Tarifpost 4 Abschnitt I des Rechtsanwaltstarifgesetzes (Privatanklage). -/
  | tarifpost4AbschnittI
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0134934) zu § 395: Schließt sich der Verletzte dem Strafverfahren nach § 117 Abs 4 erster Satz StGB als Nebenankläger an, wird das Verfahren auch als solches über eine Privatanklage geführt, weshalb für die Entlohnung seiner Vertretung Tarifpost 4 Abschnitt I RATG zur Anwendung kommt (`some`); für jeden anderen Fall sagt der Rechtssatz nichts (`none`; RS0101502 ist nur ein Stichwort, siehe Kopf).
    * Rechtsprechung zu § 395. -/
def berechnungsgrundlage (nebenanklaeger : Bool) : Option Berechnungsgrundlage :=
  if nebenanklaeger then some .tarifpost4AbschnittI else none

/-! ## Sätze -/

/-- Das Honorar des Verfahrenshilfeverteidigers fällt nie unter § 393 Abs 4 (RS0131084). -/
theorem honorar_verfahrenshilfe_nie_ersetzt : umfangDerVertretungskosten .honorarDesVerfahrenshilfeverteidigers = .ausgeschlossen := rfl

/-- Ein feststehender Pauschalbeitrag übersteigt in keinem Fall den Höchstbetrag mit Erhöhung nach § 393a (für jedes Gericht, jede Bemessung, jede Eingabe) und nie den bemessenen Betrag, und er ist nur bestimmt, wenn die Pflicht besteht. -/
theorem pauschalbeitrag_nie_ueber_393a (a : Ausgang) (g : Hauptverfahrensgericht) (b : Nat) (w1 w2 : Wertung) (n : Nat)
    (h : pauschalbeitragHoehe a g b w1 w2 = some (.betrag n)) :
    a = .besteht ∧ n ≤ AustrianLawLean.StPO.BeitragKostenAngeklagter.hoechstbetragCent g .doppelt ∧ n ≤ b := by
  unfold pauschalbeitragHoehe at h
  split at h
  · rename_i ha
    have h' : AustrianLawLean.StPO.BeitragKostenAngeklagter.beitragFestgesetzt g b w1 w2 = .betrag n := Option.some.inj h
    exact ⟨ha, (AustrianLawLean.StPO.BeitragKostenAngeklagter.beitrag393a_nie_ueber_hoechstmass g b w1 w2).1 n h'⟩
  · cases h

/-- Brücke zu `StPO.BeitragKostenAngeklagter`: Ein feststehender Pauschalbeitrag für den Verfahrenshilfeverteidiger über dem Grundbetrag des § 393a Abs 2 setzt voraus, dass dort die Erhöhung möglich ist (für jedes Gericht und jede Eingabe). -/
theorem bruecke_pauschalbeitrag_393a (a : Ausgang) (g : Hauptverfahrensgericht) (b : Nat) (w1 w2 : Wertung) (n : Nat)
    (h : pauschalbeitragHoehe a g b w1 w2 = some (.betrag n)) (hg : AustrianLawLean.StPO.BeitragKostenAngeklagter.grundHoechstbetragCent g < n) :
    AustrianLawLean.StPO.BeitragKostenAngeklagter.erhoehungMoeglich .eineinhalbfach w1 w2 = .besteht ∨
    AustrianLawLean.StPO.BeitragKostenAngeklagter.erhoehungMoeglich .doppelt w1 w2 = .besteht := by
  unfold pauschalbeitragHoehe at h
  split at h
  · have h' : AustrianLawLean.StPO.BeitragKostenAngeklagter.beitragFestgesetzt g b w1 w2 = .betrag n := Option.some.inj h
    exact AustrianLawLean.StPO.BeitragKostenAngeklagter.beitrag393a_ueber_grundbetrag_nur_mit_erhoehung g b w1 w2 n h' hg
  · cases h

/-- Brücke zu `StPO.Kostenersatzpflicht`: Wo § 390 Abs 1a dem Privatankläger bei einem Ehrdelikt im Wege der Telekommunikation die Prozesskosten erlässt (kein wissentlich falscher Vorwurf), bleibt ihm die Pflicht zum Ersatz der Verteidigungskosten nach Abs 4a, wenn das Verfahren ohne Schuldspruch auf sein Begehren endet. Die Lesart des Modells: Abs 4a ist die Sonderregel für die Kosten der Verteidigung. -/
theorem abs4a_schliesst_die_luecke (l : Lage) (h1 : l.ehrdeliktImWegeDerTelekommunikation = true) (h2 : l.schuldspruch = false)
    (h3 : l.aufBegehrenDesPrivatanklaegers = true) (h4 : l.vorwurfWissentlichFalsch = .nein) :
    kostentragung .privatanklaeger l = .ausgeschlossen ∧ verteidigungskostenDesPrivatanklaegers l = .besteht := by
  refine ⟨AustrianLawLean.StPO.Kostenersatzpflicht.privatanklaeger_ehrdelikt_ohne_wissentlichkeit l h1 h4, ?_⟩
  simp [verteidigungskostenDesPrivatanklaegers, h1, h2, h3]

/-- Brücke zu `StPO.Kostenersatzpflicht`: Die Pflicht zum Ersatz aller Kosten der Verteidigung nach Abs 4 folgt der Kostentragung der Prozesskosten: Wer die Prozesskosten trägt, trägt auch diese (für jede Person außer Bund und Staatsanwaltschaft und jede Lage). -/
theorem vertretungskosten_folgen_kostentragung (p : Person) (l : Lage) (hp : p ≠ .bund ∧ p ≠ .staatsanwaltschaft) (h : kostentragung p l = .besteht) :
    vertretungskostenErsatz p l = .besteht := by
  obtain ⟨h1, h2⟩ := hp
  cases p <;> simp_all [vertretungskostenErsatz]

/-- Die Kopfteile aller Personen zusammen übersteigen nie die gemeinsamen Kosten (für jede Anzahl und jede Wertung). -/
theorem kopfteile_nie_ueber_gesamt (k n : Nat) (w : Wertung) (t : Nat) (h : kopfteil k n w = some t) : n * t ≤ k := by
  unfold kopfteil at h
  split at h
  · cases h
  · cases w <;> simp at h
    subst h
    exact Nat.mul_div_le k n

/-- Ohne geltende Annahme (Wertung nicht `ja`) gibt es keinen Kopfteil (RS0035919: „im allgemeinen“), für jede Anzahl. -/
theorem kein_kopfteil_ohne_annahme (k n : Nat) (w : Wertung) (h : w ≠ .ja) : kopfteil k n w = none := by
  unfold kopfteil
  split
  · rfl
  · cases w <;> simp_all

/-- Der Betrag der Dolmetscherkosten übersteigt weder die aufgewendeten Kosten noch die Gebühr nach dem Gebührenanspruchsgesetz. -/
theorem dolmetscherkosten_nie_ueber_beiden (a g : Nat) : dolmetscherkostenBetrag a g ≤ a ∧ dolmetscherkostenBetrag a g ≤ g := by
  unfold dolmetscherkostenBetrag; omega

/-- Ist der Privatbeteiligte mit seinen gesamten Ansprüchen auf den Zivilrechtsweg verwiesen, wird im Strafverfahren nichts festgesetzt (RS0101257), und seine Vertreterkosten sind Teil der Kosten des Zivilverfahrens, in dem über den Anspruch erkannt wird (Abs 5): beides zugleich. -/
theorem zivilweg_alles_verwiesen :
    festsetzungPrivatbeteiligtenkosten false = .ausgeschlossen ∧ vertreterkostenTeilDesZivilverfahrens true true = .besteht := by
  decide

/-- Die Behelfe sind nur dann die Grundlage, wenn die verurteilte Partei den Antrag gestellt hat und die Rechnung verspätet oder (bei abgelaufener Frist) gar nicht vorgelegt wurde; die Rechnung des Gegners ist die Grundlage genau dann, wenn die verurteilte Partei beantragt und der Gegner binnen der Frist vorgelegt hat (für jede Eingabe; eine verspätete Rechnung ist keine Grundlage). -/
theorem grundlage_nur_nach_antrag (a : Bool) (v : Vorlage) (f : Bool) :
    (bestimmungsgrundlage a v f = some .behelfe → a = true ∧ (v = .verspaetet ∨ (v = .keine ∧ f = true))) ∧
    (bestimmungsgrundlage a v f = some .gebuehrenrechnungDesGegners ↔ a = true ∧ v = .binnenFrist) := by
  cases a <;> cases v <;> cases f <;> simp [bestimmungsgrundlage]

/-- § 393 Abs 4a gilt bis Ende 2026; ab 2027 hat der Privatankläger seine Kosten nur noch nach den allgemeinen Regeln zu tragen (Abs 4 mit § 390), für vorher begonnene Verfahren ist offen, was gilt. -/
theorem abs4a_bis_ende_2026 :
    let l : Lage := { schuldspruch := false, aufBegehrenDesPrivatanklaegers := true, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false,
                      ehrdeliktImWegeDerTelekommunikation := true, vorwurfWissentlichFalsch := .nein }
    verteidigungskostenDesPrivatanklaegersAm (tagNr 2026 12 31) false l = .besteht ∧ verteidigungskostenDesPrivatanklaegersAm (tagNr 2027 1 1) false l = .nichtGeregelt ∧
    verteidigungskostenDesPrivatanklaegersAm (tagNr 2027 1 1) true l = .offen ∧
    vertretungskostenErsatzAm (tagNr 2026 12 31) false .privatanklaeger l = .nichtGeregelt ∧ vertretungskostenErsatzAm (tagNr 2027 1 1) false .privatanklaeger l = .besteht ∧
    vertretungskostenErsatzAm (tagNr 2027 1 1) true .privatanklaeger l = .offen ∧ vertretungskostenErsatzAm (tagNr 2027 1 1) false .bund l = .nichtGeregelt := by
  decide +kernel

/-! ## Beispiele -/

/-- Beispiele zur Vertretung: Wer sich eines Vertreters bedient, zahlt in der Regel (keine Ausnahme `besteht`; Ausnahme `nichtGeregelt`; offen `offen`); ohne Vertreter nichts; Abs 4 für Angeklagte bei Schuldspruch, nicht für den Bund; das Honorar des Verfahrenshilfeverteidigers nie; der Mitangeklagte nie; Abs 4a nur bei Ehrdelikt im Wege der Telekommunikation ohne Schuldspruch auf Begehren des Privatanklägers; Kopfteile nur bei geltender Annahme und mindestens einer Person, abgerundet. -/
theorem vertretung_beispiele :
    vertretungskostenSelbst true .nein = .besteht ∧ vertretungskostenSelbst true .ja = .nichtGeregelt ∧ vertretungskostenSelbst true .offen = .offen ∧ vertretungskostenSelbst false .nein = .nichtGeregelt ∧
    vertretungskostenErsatz .angeklagter { schuldspruch := true, aufBegehrenDesPrivatanklaegers := false, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false } = .besteht ∧
    vertretungskostenErsatz .angeklagter { schuldspruch := false, aufBegehrenDesPrivatanklaegers := false, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false } = .nichtGeregelt ∧
    vertretungskostenErsatz .bund { schuldspruch := false, aufBegehrenDesPrivatanklaegers := false, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false, ausnahmeVonDerRegel := .nein } = .nichtGeregelt ∧
    vertretungskostenErsatz .privatanklaeger { schuldspruch := false, aufBegehrenDesPrivatanklaegers := true, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false } = .besteht ∧
    umfangDerVertretungskosten .gewaehlterVerteidigerOderVertreter = .besteht ∧ umfangDerVertretungskosten .honorarDesVerfahrenshilfeverteidigers = .ausgeschlossen ∧
    verteidigerkostenGegenMitangeklagten true = .ausgeschlossen ∧ verteidigerkostenGegenMitangeklagten false = .nichtGeregelt ∧
    verteidigungskostenDesPrivatanklaegers { schuldspruch := false, aufBegehrenDesPrivatanklaegers := true, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := true } = .besteht ∧
    verteidigungskostenDesPrivatanklaegers { schuldspruch := true, aufBegehrenDesPrivatanklaegers := true, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := true } = .nichtGeregelt ∧
    verteidigungskostenDesPrivatanklaegers { schuldspruch := false, aufBegehrenDesPrivatanklaegers := true, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false } = .nichtGeregelt ∧
    kopfteil 1000 3 .ja = some 333 ∧ kopfteil 999 3 .ja = some 333 ∧ kopfteil 1000 1 .ja = some 1000 ∧ kopfteil 1000 0 .ja = none ∧ kopfteil 1000 3 .nein = none ∧ kopfteil 1000 3 .offen = none := by
  decide

/-- Beispiele zum Pauschalbeitrag und den Auslagen: Bei Ersatzpflicht und ungefährdetem Unterhalt `besteht` die Pflicht; bei beeinträchtigtem Unterhalt oder ohne Ersatzpflicht nicht; die Höhe beim Bezirksgericht höchstens 5 000 Euro (500 000 Cent), mit Erhöhung höchstens 7 500 Euro, bei offener Erhöhung eine Spanne; Barauslagen auf Verlangen und bei Notwendigkeit, nicht bei der Abfrage des elektronischen Akts und nicht, wenn nach § 56 Abs 2 vorzugehen ist; die Dolmetscherkosten bis zur Gebühr. -/
theorem pauschalbeitrag_beispiele :
    pauschalbeitragVerfahrenshilfe .ja .nein = .besteht ∧ pauschalbeitragVerfahrenshilfe .ja .ja = .nichtGeregelt ∧ pauschalbeitragVerfahrenshilfe .nein .nein = .nichtGeregelt ∧
    pauschalbeitragVerfahrenshilfe .ja .offen = .offen ∧ pauschalbeitragVerfahrenshilfe .offen .nein = .offen ∧ pauschalbeitragVerfahrenshilfe .offen .ja = .nichtGeregelt ∧
    pauschalbeitragHoehe .besteht .bezirksgericht 600000 .nein .nein = some (.betrag 500000) ∧ pauschalbeitragHoehe .besteht .bezirksgericht 600000 .ja .nein = some (.betrag 600000) ∧
    pauschalbeitragHoehe .besteht .bezirksgericht 900000 .ja .nein = some (.betrag 750000) ∧ pauschalbeitragHoehe .nichtGeregelt .bezirksgericht 600000 .nein .nein = none ∧
    pauschalbeitragHoehe .besteht .bezirksgericht 600000 .offen .nein = some (.offen 500000 750000) ∧
    barauslageDesVerfahrenshilfeverteidigers .andere true false .ja = .besteht ∧ barauslageDesVerfahrenshilfeverteidigers .andere false false .ja = .nichtGeregelt ∧
    barauslageDesVerfahrenshilfeverteidigers .andere true false .nein = .nichtGeregelt ∧ barauslageDesVerfahrenshilfeverteidigers .andere true false .offen = .offen ∧
    barauslageDesVerfahrenshilfeverteidigers .andere true true .ja = .ausgeschlossen ∧
    barauslageDesVerfahrenshilfeverteidigers .abfrageDesElektronischenAkts true false .ja = .ausgeschlossen ∧
    dolmetscherkostenZaehlen .ja = .besteht ∧ dolmetscherkostenZaehlen .nein = .nichtGeregelt ∧ dolmetscherkostenZaehlen .offen = .offen ∧
    dolmetscherkostenBetrag 10000 8000 = 8000 ∧ dolmetscherkostenBetrag 7000 8000 = 7000 := by
  decide

/-- Beispiele zur Bestimmung: Das Gericht bestimmt bei Antrag ohne Einigung und vorausgegangenem Ausspruch über den Grund; ohne Ausspruch nie; mit Einigung oder ohne Antrag `nichtGeregelt`; die Grundlage der Bestimmung: binnen der Frist vorgelegte Rechnung, Behelfe bei verspäteter Vorlage oder nach Fristablauf ohne Vorlage, noch nichts bei laufender Frist oder ohne Antrag der verurteilten Partei; Prüfung der Notwendigkeit (nicht notwendig heißt nicht ausgeschlossen); aufschiebende Wirkung; amtswegiger Verteidiger; die Berechnungsgrundlage nur für den Nebenankläger. -/
theorem bestimmung_beispiele :
    gerichtBestimmtKosten false true true = .besteht ∧ gerichtBestimmtKosten false true false = .ausgeschlossen ∧ gerichtBestimmtKosten true true true = .nichtGeregelt ∧
    gerichtBestimmtKosten false false true = .nichtGeregelt ∧
    aeusserungsgelegenheit true = .besteht ∧ aeusserungsgelegenheit false = .nichtGeregelt ∧
    bestimmungsgrundlage true .binnenFrist false = some .gebuehrenrechnungDesGegners ∧ bestimmungsgrundlage true .keine true = some .behelfe ∧
    bestimmungsgrundlage true .verspaetet true = some .behelfe ∧ bestimmungsgrundlage true .binnenFrist true = some .gebuehrenrechnungDesGegners ∧
    bestimmungsgrundlage true .keine false = none ∧ bestimmungsgrundlage false .binnenFrist true = none ∧
    vertretungshandlungErsetzbar .ja = .besteht ∧ vertretungshandlungErsetzbar .nein = .nichtGeregelt ∧ vertretungshandlungErsetzbar .offen = .offen ∧
    aufschiebendeWirkungDerBeschwerde true true = .besteht ∧ aufschiebendeWirkungDerBeschwerde false true = .nichtGeregelt ∧ aufschiebendeWirkungDerBeschwerde true false = .nichtGeregelt ∧
    AustrianLawLean.StPO.Beschluesse.aufschiebendeWirkung .ja = .nichtGeregelt ∧
    bestimmungBeiAmtswegigemVerteidiger true false = .besteht ∧ bestimmungBeiAmtswegigemVerteidiger true true = .nichtGeregelt ∧ bestimmungBeiAmtswegigemVerteidiger false false = .nichtGeregelt ∧
    entlohnungFestzusetzen .besteht = .besteht ∧ entlohnungFestzusetzen .nichtGeregelt = .nichtGeregelt ∧ entlohnungFestzusetzen .offen = .offen ∧
    beschlussVollstreckbar true = .besteht ∧ beschlussVollstreckbar false = .nichtGeregelt ∧
    berechnungsgrundlage true = some .tarifpost4AbschnittI ∧ berechnungsgrundlage false = none ∧
    belohnungDurchUebereinkommen true = .besteht ∧ belohnungDurchUebereinkommen false = .nichtGeregelt := by
  decide

/-- Beispiele zum Zivilrechtsweg: Die Vertreterkosten sind Teil des Zivilverfahrens, in dem über den Hauptanspruch erkannt wird; wird nicht erkannt, `ausgeschlossen`; ohne Verweisung nichts geregelt; die selbständige Kostenklage nach Befriedigung vor Klage `besteht`, im Hauptverfahren Mögliches nie im eigenen Verfahren; die Festsetzung im Strafverfahren nur bei teilweisem Erkennen im Adhäsionsverfahren. -/
theorem zivilweg_beispiele :
    vertreterkostenTeilDesZivilverfahrens true true = .besteht ∧ vertreterkostenTeilDesZivilverfahrens true false = .ausgeschlossen ∧ vertreterkostenTeilDesZivilverfahrens false true = .nichtGeregelt ∧
    selbstaendigeKostenklage true false = .besteht ∧ selbstaendigeKostenklage false true = .ausgeschlossen ∧ selbstaendigeKostenklage false false = .nichtGeregelt ∧
    festsetzungPrivatbeteiligtenkosten true = .nichtGeregelt ∧ festsetzungPrivatbeteiligtenkosten false = .ausgeschlossen := by
  decide

end AustrianLawLean.StPO.KostenVertretung
