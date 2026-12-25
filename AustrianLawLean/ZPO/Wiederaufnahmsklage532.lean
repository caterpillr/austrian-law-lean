import AustrianLawLean.ZPO.NichtigkeitWiederaufnahme529
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Wiederaufnahme: Beweise, Zuständigkeit, Klagefrist und Klageinhalt (§§ 531 bis 536 ZPO)

Das Modul erfasst die Wiederaufnahme zur Ausführung ausgeschlossener Beweise (§ 531), die Zuständigkeit für die Nichtigkeits- und die Wiederaufnahmsklage (§ 532), die entsprechende Anwendung der Vorschriften des ersten bis vierten Teils samt Anwaltspflicht und Streitwert (§ 533), die Notfrist von vier Wochen mit ihren fünf Fristbeginnen und die Zehnjahresgrenze (§ 534), die Klage bei einem höheren Gericht (§ 535) und den Inhalt der Klage (§ 536). Die Gründe stehen im Modul `NichtigkeitWiederaufnahme529`, die Vorprüfung und die Verhandlung im Modul `Wiederaufnahmsverfahren537`. Bausteine: `folgeWenn`, `ausschlussWenn` und `notwendigeBedingung` (`Revisionszulaessigkeit502`), `tagesfristEnde` (`Bevollmaechtigte34`) und die Fristregeln der Grundlagen.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 531 (`NOR12020677`), § 532 (`NOR12020678`), § 533 (`NOR12020679`), § 534 (`NOR12020680`), § 535 (`NOR12020681`), § 536 (`NOR12020682`).

Zitate:
* **§ 531 ZPO:**
  * § 531 Satz 1: „Die Wiederaufnahme kann auch zur Ausführung der im Sinne des §.“
  * § 531 Satz 2: „279 Absatz 2 von der Verhandlung ausgeschlossenen Beweise bewilligt werden, wenn die Benützung dieser Beweise im früheren Verfahren offenbar eine der Partei günstigere Entscheidung zur Folge gehabt haben würde.“
* **§ 532 ZPO:**
  * § 532 Abs 1 Satz 1: „Für die Nichtigkeitsklage und für die nach §.“
  * § 532 Abs 1 Satz 2: „530, Z 4, erhobene Wiederaufnahmsklage ist das Gericht, von welchem die durch die Klage angefochtene Entscheidung gefällt wurde, wenn aber in der Klage mehrere in demselben Rechtsstreite von Gerichten verschiedener Instanzen gefällte Entscheidungen angefochten werden, das höchste unter diesen Gerichten ausschließlich zuständig.“
  * § 532 Abs 2 Satz 1: „In allen übrigen Fällen (§§.“
  * § 532 Abs 2 Satz 2: „530, Z 1 bis 3, 5, 6 und 7, und 531) muss die Wiederaufnahmeklage beim Processgerichte erster Instanz, wenn aber nur eine in höherer Instanz erlassene Entscheidung von dem geltend gemachten Anfechtungsgrunde betroffen wird, bei dem bezüglichen Gerichte höherer Instanz angebracht werden.“
* **§ 533 ZPO:**
  * § 533: „Auf die Erhebung der Nichtigkeits- und Wiederaufnahmsklage und auf das weitere Verfahren finden, soweit sich nicht aus den nachfolgenden Bestimmungen Abweichungen ergeben, die im ersten bis vierten Theile dieses Gesetzes enthaltenen Vorschriften entsprechend Anwendung.“
* **§ 534 ZPO:**
  * § 534 Abs 1: „Die Klage ist binnen der Notfrist von vier Wochen zu erheben.“
  * § 534 Abs 2 Satz 1: „Diese Frist ist zu berechnen:“
  * § 534 Abs 2 Z 1 Satz 1: „im Falle des §.“
  * § 534 Abs 2 Z 1 Satz 2: „529, Z 1, von dem Tage, an welchem die Partei von dem Ausschließungsgrunde Kenntnis erhalten hat, oder wenn dies vor Eintritt der Rechtskraft der angefochtenen Entscheidung geschehen, vom letzteren Tage;“
  * § 534 Abs 2 Z 2 Satz 1: „im Falle des §.“
  * § 534 Abs 2 Z 2 Satz 2: „529, Z 2, von dem Tage, an welchem die Entscheidung der Partei, und wenn diese nicht processfähig ist, dem gesetzlichen Vertreter derselben zugestellt wurde, jedoch gleichfalls nicht vor eingetretener Rechtskraft der angefochtenen Entscheidung;“
  * § 534 Abs 2 Z 3 Satz 1: „in den Fällen des §.“
  * § 534 Abs 2 Z 3 Satz 2: „530 Z 1 bis 5 von dem Tage, an welchem das strafgerichtliche Urtheil oder der die Einstellung eines strafgerichtlichen Verfahrens aussprechende Beschluss in Rechtskraft erwachsen ist;“
  * § 534 Abs 2 Z 4 Satz 1: „im Falle des §.“
  * § 534 Abs 2 Z 4 Satz 2: „530, Z 6 und 7, von dem Tage, an welchem die Partei imstande war, die rechtskräftige Entscheidung zu benützen oder die ihr bekannt gewordenen Thatsachen und Beweismittel bei Gericht vorzubringen;“
  * § 534 Abs 2 Z 5 Satz 1: „im Falle des §.“
  * § 534 Abs 2 Z 5 Satz 2: „531 von der Zustellung der Entscheidung erster Instanz.“
  * § 534 Abs 3: „Nach Ablauf von zehn Jahren nach dem Eintritte der Rechtskraft der Entscheidung kann die Klage, mit Ausnahme des in Z 2 erwähnten Falles, nicht mehr erhoben werden.“
* **§ 535 ZPO:**
  * § 535: „Wird die Klage nicht bei dem Gerichte erhoben, welches in dem früheren Verfahren in erster Instanz erkannt hat, sondern bei einem höheren Gerichte, welches nach den für das Verfahren vor demselben geltenden Bestimmungen die Hauptsache spruchreif zu machen vermag, so sind in Ansehung der mündlichen Verhandlung, der Beweisführung und der Mittheilung der über die Klage gefällten Entscheidung an die erste Instanz, sowie in Ansehung der Anfechtbarkeit der Entscheidung diejenigen Bestimmungen maßgebend, welche für das höhere Gericht als Rechtsmittelinstanz maßgebend wären.“
* **§ 536 ZPO:**
  * § 536 Satz 1: „Die Klage muss insbesondere enthalten:“
  * § 536 Z 1: „die Bezeichnung der angefochtenen Entscheidung;“
  * § 536 Z 2: „die Bezeichnung des gesetzlichen Anfechtungsgrundes (Nichtigkeits-, Wiederaufnahmsgrund);“
  * § 536 Z 3: „die Angabe der Umstände, aus welchen sich die Einhaltung der gesetzlichen Frist für die Klage ergibt, und die Bezeichnung der hiefür vorhandenen Beweismittel;“
  * § 536 Z 4: „die Angabe der für die Beurtheilung der Zuständigkeit wesentlichen Umstände;“
  * § 536 Z 5: „die Erklärung, inwieweit die Beseitigung der angefochtenen Entscheidung, und welche andere Entscheidung in der Hauptsache beantragt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 531 (5 Treffer), § 532 (35 Treffer), § 533 (21 Treffer), § 534 (65 Treffer), § 535 (18 Treffer), § 536 (12 Treffer). Je Paragraph höchstens zehn Rechtssätze gelesen, die übrigen Treffer nicht (die gelesenen sind nur ein Ausschnitt). Nicht abgefragt: VwGH und VfGH. Gelesen und gestrichen, weil ohne Bezug zur Vorschrift: RS0042385 (Bindung des Revisionsgerichts an die Bewertung des Streitgegenstands durch das Berufungsgericht (§ 500 Abs 2), nicht zu § 533); RS0044518 (Revisionsrekurs gegen die Bestätigung der Zurückweisung einer Klagebeantwortung als verspätet, nicht zu § 533). Mehrere Rechtssätze sind sehr alt (letzte Entscheidung vor 1990: RS0044926 aus 1927, RS0044476 aus 1963, RS0048363 aus 1952, RS0044606 aus 1959, RS0044599 aus 1957, RS0040421 aus 1974); das Modell setzt keinen davon gegen den Wortlaut. Rechtssätze im Wortlaut:
* § 531, OGH **RS0044452** (`ECLI:AT:OGH0002:1971:RS0044452`, 7Ob137/71; 8Ob250/72; 4Ob598/73; 1Ob179/75; 2Ob565/89; 1989-08-30): »Die blutserologische und die anthropologisch - erbbiologische Untersuchung stellen zwei verschiedene Beweismittel dar, weshalb die Beurteilung ihrer Zulässigkeit im Wiederaufnahmsverfahren unterschiedlich ausfallen kann; weil das eine Beweismittel zulässig ist, muß es nicht auch das andere sein und umgekehrt. Sofern aber im Einzelfall für eine anthropologisch - erbbiologische Untersuchung auch eine Blutgruppenuntersuchung nach dem neuesten Stand der forensischen Serologie unerläßlich ist, bleibt die nach §§ 531, 534 Abs 2 Z 5 ZPO ausgeschlossene Blutuntersuchung als Teil der anthropologisch - erbbiologischen Untersuchung dennoch zulässig.« Einordnung: Betrifft die Zulässigkeit der blutserologischen und der anthropologisch-erbbiologischen Untersuchung als Beweismittel im Wiederaufnahmsverfahren (Abstammungsverfahren, Einzelfall); nicht modelliert.
* § 531, OGH **RS0040421** (`ECLI:AT:OGH0002:1974:RS0040421`, 2Ob218/74; 1974-09-19): »Die Berücksichtigung präkludierter Beweise kann nur nach § 531 ZPO erreicht werden.« Einordnung: Präkludierte Beweise können nur über § 531 berücksichtigt werden (letzte Entscheidung 1974); Abgrenzung zu § 530 Abs 1 Z 7, nicht eigens modelliert.
* § 531, OGH **RS0044476** (`ECLI:AT:OGH0002:1963:RS0044476`, 8Ob101/63; 1963-04-30): »Wurde die erbbiologisch - anthropologische Untersuchung in einem früheren Verfahren bereits einmal durchgeführt, kann - abgesehen von besonderen Umständen - auf sie als neues Beweismittel bloß unter Hinweis auf weitere Ausbildung der Ähnlichkeitsmerkmale ein Wiederaufnahmebegehren nicht gestützt werden. Ist es bloß mangels Erlages des Sachverständigen - Kostenvorschusses nicht zu dieser Beweisaufnahme gekommen, ist die Wiederaufnahme auch im Rahmen des § 531 ZPO unter Einhaltung der Frist des § 534 Abs 2 Z 5 ZPO möglich.« Einordnung: Eine schon durchgeführte erbbiologische Untersuchung trägt als neues Beweismittel nur unter besonderen Umständen eine Wiederaufnahme (Entscheidung 1963); Abstammungsverfahren, nicht modelliert.
* § 531, OGH **RS0048363** (`ECLI:AT:OGH0002:1952:RS0048363`, 3Ob623/52; 1952-10-08): »Wenn im Vorprozeß der Blutgruppenbeweis mangels Erlages eines Kostenvorschusses präkludiert war, kann doch wegen neu angebotener Beweise für einen Mehrverkehr die Wiederaufnahme bewilligt werden (die Kenntnis des Mehrverkehrs hätte zu einer anderen Entscheidung im Vaterschaftsprozeß führen können, weil das Gericht vielleicht auch ohne Kostenvorschuß den Sachverständigenbeweis von Amts wegen durchgeführt hätte).« Einordnung: Wiederaufnahme wegen neu angebotener Beweise für einen Mehrverkehr, obwohl der Blutgruppenbeweis mangels Kostenvorschusses präkludiert war (Entscheidung 1952); Einzelfall, nicht modelliert.
* § 531, OGH **RS0044926** (`ECLI:AT:OGH0002:1927:RS0044926`, 2Ob225/27; 1927-03-31): »Ob der Ausschluß des Beweises auf ein Verschulden des Wiederaufnahmsklägers zurückzuführen ist, ist für die Zulässigkeit der Wideraufnahmsklage nach § 531 ZPO nicht wesentlich.« Einordnung: Ein Verschulden am Ausschluss des Beweises ist für die Zulässigkeit nach § 531 nicht wesentlich (Entscheidung 1927); bestätigt den Wortlaut, modelliert als wirkungsloser Parameter in `wiederaufnahmeAusgeschlossenerBeweise531` (Satz `verschulden531_unerheblich`).
* § 532, OGH **RS0134499** (`ECLI:AT:OGH0002:2023:RS0134499`, 5Ob140/23h; 2023-08-29): »Der Beschluss des Obersten Gerichtshofs auf Zurückweisung einer außerordentlichen Revision gemäß § 508a Abs 2 ZPO mangels der Voraussetzungen des § 502 Abs 1 ZPO beendet das Verfahren abschließend. Damit ist gemäß § 532 ZPO die Zuständigkeit des Obersten Gerichtshofs zur Entscheidung über eine in diesem Verfahren erhobene Nichtigkeitsklage gegeben, weil mit dieser auch seine „Endentscheidung“ bekämpft wird.« Einordnung: Die Zurückweisung einer außerordentlichen Revision nach § 508a Abs 2 mangels § 502 Abs 1 beendet das Verfahren abschließend; der Oberste Gerichtshof ist für die Nichtigkeitsklage zuständig; modelliert in `oghZustaendig532`; zur Abgrenzung von RS0108897 siehe Spannungen.
* § 532, OGH **RS0108897** (`ECLI:AT:OGH0002:1997:RS0108897`, 6Ob263/97p; 2Ob6/03a; 5Ob208/06h; 8Ob89/11p; 10Ob12/12f; 8Nc15/18z; 10Ob28/22y; 5Ob140/23h; 2023-08-29): »Hat der Oberste Gerichtshof nur ein außerordentliches Rechtsmittel als unzulässig zurückgewiesen, ist er im Sinne des § 532 ZPO nicht zur Entscheidung über eine Nichtigkeitsklage zuständig, weil auch seit der Novelle BGBl 1979/140 nur Endentscheidungen, mit denen abschließend über das Rechtsschutzbegehren abgesprochen wird mit Nichtigkeitsklage angefochten werden können.« Einordnung: Hat der Oberste Gerichtshof nur ein außerordentliches Rechtsmittel als unzulässig zurückgewiesen, ist er nicht zuständig (letzte Entscheidung 2023); modelliert in `oghZustaendig532`; zur Abgrenzung von RS0134499 siehe Spannungen.
* § 532, OGH **RS0121427** (`ECLI:AT:OGH0002:2006:RS0121427`, 7Ob83/06s; 3Ob196/12p; 4Ob68/14z; 4Ob240/16x; 10Ob28/22y; 2022-11-22): »Für eine Wiederaufnahmsklage, die infolge Geltendmachung strafbarer Handlungen des Erstrichters (§ 530 Abs 1 Z 4 ZPO) gemäß § 532 Abs 1 ZPO beim Obersten Gerichtshof einzubringen ist, besteht gemäß § 27 Abs 1 ZPO iVm § 533 ZPO absolute Anwaltspflicht.« Einordnung: Absolute Anwaltspflicht bei der Wiederaufnahmsklage nach § 530 Abs 1 Z 4 beim Obersten Gerichtshof (§ 27 Abs 1 ZPO mit § 533); modelliert in `absoluteAnwaltspflicht533`.
* § 532, OGH **RS0041882** (`ECLI:AT:OGH0002:1993:RS0041882`, 8Ob599/92; 3Ob2414/96p; 3Ob108/98y; 3Ob136/98s; 9Ob169/98p; 3Ob232/98h; 10ObS363/98z; 9Ob74/99v; 6Ob316/98h; 9Ob184/00z; 1Ob170/00g; 10N505/01; 8Ob240/00b; 2Ob225/03g; 3Ob194/07m; 10ObS173/08a; 4Ob5/12g; 8Nc1/13h; 5Ob107/14t; 1Ob73/16s; 10Ob28/22y; 10Ob28/22y; 2022-11-22): »Auch für Wiederaufnahmsklagen gilt - in Abkehr von SZ 44/145 ua - der allgemeine Grundsatz (§ 474 Abs 1 ZPO), dass das angerufene unzuständige Gericht das in Form einer Klage zuführende Rechtsmittel im weiteren Sinn (=Wiederaufnahmsklage) nicht zurückweisen darf, sondern an das zuständige Gericht amtswegig überweisen muss (so Fasching nunmehr in LuHB 2.Auflage Rz 2076).« Einordnung: Das angerufene unzuständige Gericht muss die Wiederaufnahmsklage von Amts wegen überweisen, nicht zurückweisen; modelliert in `ueberweisungVonAmtswegen532` und `zurueckweisungWegenUnzustaendigkeit532`.
* § 532, OGH **RS0044559** (`ECLI:AT:OGH0002:1976:RS0044559`, 4Ob505/76; 8Ob544/78; 7Ob716/78; 6Ob530/80; 1Ob541/83 (1Ob542/83); 5Ob595/83; 8Ob551/83; 4Ob305/84; 8Ob519/84; 9ObA159/88; 3Ob2414/96p; 9Ob169/98p; 10ObS363/98z; 6Ob316/98h; 9ObA223/99f; 10ObS286/01h; 8Ob107/09g; 4Ob5/12g; 1Ob73/16s; 10Ob28/22y; 2022-07-28): »Gemäß § 532 Abs 2 ZPO ist eine auf § 530 Abs 1 Z 7 ZPO gestützte Wiederaufnahmsklage immer bei derjenigen Tatsacheninstanz des Vorprozesses einzubringen, welche die von dem Anfechtungsgrund betroffenen Feststellungen getroffen hatte.« Einordnung: Die auf § 530 Abs 1 Z 7 gestützte Klage ist bei der Tatsacheninstanz einzubringen, die die betroffenen Feststellungen getroffen hat; in `zustaendigNachAbs2` ist ‚betroffen‘ die Eingabe der Ebenen.
* § 532, OGH **RS0044571** (`ECLI:AT:OGH0002:1952:RS0044571`, 1Ob18/52; 4Ob59/52; 1Ob777/52; 3Ob798/52; 3Ob127/54; 4Ob22/55; 7Ob220/56; 1Ob182/57; 5Ob15/59; 1Ob270/70; 1Ob225/71; 4Ob324/74; 4Ob579/75; 7Ob716/78; 6Ob530/80; 7Ob787/81; 8Ob519/84; 9ObA312/88 (9ObA313/88); 2Ob92/95; 6Ob2159/96k; 9Ob169/98p; 9ObA223/99f; 6Ob189/16m; 5Ob215/16b; 9Ob45/22s; 2022-07-14): »Für die Frage, ob zur Entscheidung über eine Wiederaufnahmsklage das Berufungsgericht zuständig ist, ist allein maßgebend, ob es abweichend vom Erstgericht zu einer anderen Sachverhaltsfeststellung gelangte. Ob diese sich auf ein zulässiges oder unzulässiges Abgehen von der erstrichterlichen Beweiswürdigung, auf eine Beweiswiederholung oder eine Richtigstellung einer Aktenwidrigkeit stützt, ist bedeutungslos.« Einordnung: Das Berufungsgericht ist nur zuständig, wenn es abweichend vom Erstgericht Feststellungen traf, gleich auf welchem Weg; in `zustaendigNachAbs2` ist ‚betroffen‘ die Eingabe der Ebenen.
* § 532, OGH **RS0044317** (`ECLI:AT:OGH0002:1983:RS0044317`, 8Ob551/83; 2Ob147/97z; 10ObS363/98z; 3Ob196/12p; 8Nc15/18z; 2018-08-28): »Die Zuständigkeit des OGH zur Entscheidung über eine Nichtigkeitsklage ist im Sinne der Vorschrift des § 532 ZPO zu bejahen, wenn er im Vorprozeß eine Endentscheidung gefällt hat, die (auch) mit der vorliegenden Nichtigkeitsklage bekämpft wird (unter Ablehnung der Meinung Faschings Kommentar IV 523, eine Klageführung beim Höchstgericht komme nur in Frage, wenn sich der Nichtigkeitsgrund des § 529 Abs 1 Z 1 ZPO beim Höchstgericht ereignet habe oder der Nichtigkeitsgrund des § 529 Abs 1 Z 2 ZPO auch noch im Verfahren dritter Instanz aufgetreten und geheilt geblieben sei).« Einordnung: Zuständig ist der Oberste Gerichtshof, wenn er im Vorprozess eine Endentscheidung gefällt hat, die mit der Klage bekämpft wird; modelliert in `oghZustaendig532`.
* § 532, OGH **RS0044561** (`ECLI:AT:OGH0002:1987:RS0044561`, 6Ob579/86; 4Ob274/01z; 4Ob92/17h; 2017-05-30): »Die in der Bestimmung des § 532 Abs 2 ZPO beinhaltete Komponente der funktionellen Zuständigkeit steht einer Heilung der Unzuständigkeit gemäß § 104 Abs 3 JN entgegen.« Einordnung: Die funktionelle Zuständigkeit des Abs 2 steht der Heilung der Unzuständigkeit nach § 104 Abs 3 JN entgegen; modelliert in `heilungDurchEinlassung532`.
* § 532, OGH **RS0044566** (`ECLI:AT:OGH0002:1971:RS0044566`, 1Ob225/71; 4Ob579/75; 1Ob541/83 (1Ob542/83); 9Ob169/98p; 6Ob189/16m; 2016-09-27): »Hat das Berufungsgericht nach Beweiswiederholung die maßgeblichen Feststellungen des Erstgerichtes übernommen, ist zur Verhandlung und Entscheidung über die Wiederaufnahmsklage das Erstgericht zuständig.« Einordnung: Hat das Berufungsgericht nach Beweiswiederholung die maßgeblichen Feststellungen des Erstgerichts übernommen, ist das Erstgericht zuständig; in `zustaendigNachAbs2` ist ‚betroffen‘ die Eingabe der Ebenen.
* § 532, OGH **RS0110052** (`ECLI:AT:OGH0002:1998:RS0110052`, 5Nd505/98; 10ObS110/13v; 2013-09-12): »Die Delegierung des Verfahrens über eine Wiederaufnahmsklage von dem nach § 532 Abs 2 ZPO zuständigen Prozessgericht erster Instanz an ein anderes Gericht aus Gründen der Zweckmäßigkeit (§ 31 JN) kommt erst in Betracht, wenn feststeht, dass es zu einer kontradiktorischen Auseinandersetzung kommt. Dazu muss bereits das Vorprüfungsverfahren nach § 538 ZPO abgeschlossen sein.« Einordnung: Delegierung nach § 31 JN erst nach abgeschlossenem Vorprüfungsverfahren; modelliert in `delegierungMoeglich532`.
* § 533, OGH **RS0045877** (`ECLI:AT:OGH0002:1953:RS0045877`, Prä223/53; 3Ob555/53; 3Ob28/53; 3Ob717/53; 3Ob45/54; 1Ob781/55; 1Ob89/56; 4Ob104/58; 3Ob44/64; 4Ob121/64; 4Ob8/67; 7Ob123/66; 4Ob573/71; 4Ob23/73; 7Ob74/75; 1Ob555/78; 5Ob603/79; 2Ob62/80; 4Ob369/81; 1Ob778/82; 6Ob713/82; 6Ob544/84; 5Ob305/87 (5Ob306/87); 7Ob721/88; 7Ob567/89; 6Ob614/92; 3Ob528/93; 3Ob528/94; 3Ob190/00p; 6Ob189/16m; 5Ob215/16b; 4Ob240/16x; 4Ob29/22a; 6Ob17/24d; 10Ob4/25y; 7Ob133/26y; 2026-09-17): »Rechtsmittel gegen die im Verfahren über eine Nichtigkeitsklage oder Wiederaufnahmsklage ergehenden Entscheidungen sind bei dem Gerichte einzubringen, das im Vorprozeß in erster Instanz eingeschritten ist, auch wenn das Berufungsgericht des Vorprozesses in erster Instanz entscheidet.« Einordnung: Rechtsmittel im Verfahren über die Klage sind bei dem Gericht einzubringen, das im Vorprozess in erster Instanz eingeschritten ist (auch zu § 535); betrifft die Einbringungsstelle, nicht modelliert.
* § 533, OGH **RS0116279** (`ECLI:AT:OGH0002:2002:RS0116279`, 4Ob80/02x; 7Ob210/01k; 3Ob1/03y; 1Ob13/03y; 8Ob23/04x; 7Ob196/05g; 2Ob23/06f; 3Ob233/07x; 2Ob184/08k; 8Ob75/09a; 4Ob83/12b; 10ObS69/12p; 8Ob85/12a; 8ObA19/14y; 1Ob128/14a; 4Ob93/16d; 7Ob55/22x; 8Ob87/22k; 10ObS82/22i; 10ObS56/23t; 5Ob56/26k; 1Ob90/26f; 2026-06-24): »Der Rechtsmittelzug kann bei Wiederaufnahmsklagen nicht anders gestaltet sein als bei den Entscheidungen, gegen die sich die Wiederaufnahmsklage richtet. Daraus folgt, dass zwar die Ausnahmebestimmung des § 528 Abs 2 Z 2 letzter Halbsatz ZPO - entgegen RZ 1993/64 - auch für die Bestätigung der Zurückweisung von Wiederaufnahmsklagen gegen eine Formalentscheidung zulässig sein kann (so jedenfalls, wenn sich die Wiederaufnahmsklage gegen die Zurückweisung einer Klage wendet), dass aber dann, wenn die angestrebte oder bekämpfte Sachentscheidung im Fall ihrer Bestätigung nicht an den Obersten Gerichtshof herangetragen werden könnte, das Gleiche auch für die dagegen gerichtete Wiederaufnahmsklage gelten muss.« Einordnung: Der Rechtsmittelzug bei Wiederaufnahmsklagen folgt dem der angefochtenen Entscheidung, mit der Ausnahme des § 528 Abs 2 Z 2 letzter Halbsatz; Rechtsmittelzug, nicht modelliert.
* § 533, OGH **RS0042409** (`ECLI:AT:OGH0002:1928:RS0042409`, 1Ob1329/27; 7Ob22/74; 8Ob36/81; 4Ob548/83; 4Ob502/84; 8Ob607/86; 8Ob533/93; 8Ob610/93; 4Ob552/94; 1Ob592/94; 2Ob543/95 (2Ob544/95); 8ObA2353/96d; 7Ob210/01k; 9Ob130/04i; 3Ob264/04a; 6Ob349/04y; 6Ob192/05m; 7Ob15/06s; 2Ob23/06f; 7Ob93/07p; 4Ob77/07p; 2Ob184/08k; 5Ob148/10s; 5Ob141/10m; 2Ob170/10d; 1Ob128/14a; 6Ob139/14f; 1Ob15/15k; 1Ob3/15w; 4Ob93/16d; 3Ob99/16d; 9Ob49/19z; 3Ob61/20x; 8Ob87/22k; 1Ob38/24f; 1Ob144/25w; 3Ob5/26w; 5Ob56/26k; 2026-05-19): »Der Wert des Streitgegenstandes im Wiederaufnahmsprozess kann grundsätzlich kein höherer sein als der des Hauptprozesses.« Einordnung: Der Wert des Streitgegenstands im Wiederaufnahmsprozess kann grundsätzlich nicht höher sein als der des Hauptprozesses; modelliert in `streitwertHoehe533` (‚grundsätzlich‘: die Ausnahme ist eine Eingabe).
* § 533, OGH **RS0042445** (`ECLI:AT:OGH0002:1961:RS0042445`, 6Ob449/61; 6Ob572/82; 4Ob399/82; 1Ob600/84; 7Ob663/87; 4Ob578/89; 1Ob531/90; 9ObA235/91; 8Ob533/93; 1Ob624/93; 6Ob558/94; 8Ob525/94; 2Ob543/95 (2Ob544/95); 2Ob80/98y; 1Ob141/98m; 8Ob239/98z (8Ob241/98v); 7Ob352/98k; 7Ob210/01k; 9Ob130/04i; 3Ob264/04a; 6Ob349/04y; 6Ob192/05m; 7Ob15/06s; 2Ob23/06f; 7Ob93/07p; 4Ob77/07p; 2Ob184/08k; 10Ob106/08y; 5Ob148/10s; 5Ob141/10m; 2Ob170/10d; 10Ob101/11t; 5Ob254/12g; 5Ob27/13a; 1Ob128/14a; 6Ob139/14f; 2Ob163/15g; 3Ob99/16d; 1Ob229/18k; 9Ob49/19z; 8Ob87/22k; 1Ob38/24f; 1Ob144/25w; 3Ob5/26w; 5Ob56/26k; 2026-05-19): »Keine selbständige Streitbewertung bei Rechtsmittelklagen. Der Streitgegenstand der Wiederaufnahmsklage ist denknotwendig derselbe wie im Hauptprozess (SZ 10/350, AnwBl 1929,114).« Einordnung: Keine selbständige Streitbewertung; der Streitgegenstand der Wiederaufnahmsklage ist derselbe wie im Hauptprozess; modelliert in `streitwertHoehe533`.
* § 533, OGH **RS0120215** (`ECLI:AT:OGH0002:2005:RS0120215`, 6Ob349/04y; 7Ob93/07p; 8Ob1/10w; 3Ob99/16d; 3Ob61/20x; 1Ob144/25w; 2025-09-30): »Richtet sich die Wiederaufnahmsklage nur gegen einen Teil der Entscheidung im wiederaufzunehmenden Verfahren, ist Streitgegenstand des Wiederaufnahmeverfahrens nur dieser von der Wiederaufnahmsklage betroffene Teil.« Einordnung: Bei einer nur gegen einen Teil gerichteten Klage ist Streitgegenstand nur dieser Teil; im Modell ist der Wert die Eingabe `wertWiederaufnahme`; nicht eigens modelliert.
* § 533, OGH **RS0044552** (`ECLI:AT:OGH0002:1955:RS0044552`, 2Ob556/55; 1Ob89/56; 3Ob41/58; 4Ob104/58; 4Ob121/64; 4Ob8/67; 7Ob123/66; 4Ob573/71; 7Ob74/75; 1Ob555/78; 5Ob603/79; 2Ob62/80; 7Ob721/88; 4Ob369/81; 1Ob778/82; 6Ob713/82; 5Ob305/87 (5Ob306/87); 6Ob614/92; 6Ob189/16m; 4Ob29/22a; 6Ob17/24d; 2024-02-21): »Das Judikat Nr 58 neu findet auch dann Anwendung, wenn das Berufungsgericht seine Entscheidung über die Nichtigkeitsklage oder Wiederaufnahmsklage den Parteien nicht im Wege des Erstgerichtes, sondern unmittelbar zugestellt hat.« Einordnung: Das Judikat Nr 58 neu gilt auch bei unmittelbarer Zustellung der Entscheidung des Berufungsgerichts (auch zu § 535); Rechtsmittelverfahren, nicht modelliert.
* § 533, OGH **RS0044087** (`ECLI:AT:OGH0002:1991:RS0044087`, 9Ob709/91; 10Ob1635/95; 1Ob2228/96w; 7Ob268/98g; 5Ob1/99d; 2Ob214/99f; 6Ob178/01x; 6Ob286/01d; 7Ob210/01k; 6Ob76/03z; 2Ob23/06f; 4Ob91/07x; 5Ob85/13f; 8Ob87/22k; 10ObS82/22i; 2023-01-17): »Der Ausnahmefall "es sei denn, daß die Klage ohne Sachentscheidung aus formellen Gründen zurückgewiesen worden ist" bezieht sich nur auf Klagen, mit denen eine Sachentscheidung angestrebt (oder bekämpft) wird, nicht aber auf Klagen, mit denen eine bloße Formalentscheidung (hier: Abweisung einer Wiedereinsetzung) bekämpft wird.« Einordnung: Der Ausnahmefall des § 528 Abs 2 Z 2 letzter Halbsatz bezieht sich nur auf Klagen, mit denen eine Sachentscheidung angestrebt oder bekämpft wird; Rechtsmittelzug, nicht modelliert.
* § 534, OGH **RS0111662** (`ECLI:AT:OGH0002:1999:RS0111662`, 1Ob4/99s; 9Ob3/04p; 3Ob298/03z; 3Ob186/04f; 3Ob72/08x; 17Ob31/08w; 9Ob19/10z; 2Ob88/13z; 10ObS117/15a; 1Ob121/16z; 1Ob232/21f; 10ObS82/22i; 6Ob59/24f; 6Ob169/25h; 6Ob136/25f; 2026-05-26): »Die Wiederaufnahmeklage ist im Vorprüfungsverfahren nicht erst bei erwiesener Verspätung, sondern schon mangels Glaubhaftmachung ihrer Rechtzeitigkeit zurückzuweisen, weil dem Gesetz die Vermutung der Rechtzeitigkeit einer Wiederaufnahmeklage fremd ist.« Einordnung: Zurückweisung schon mangels Glaubhaftmachung der Rechtzeitigkeit im Vorprüfungsverfahren; modelliert im Modul `Wiederaufnahmsverfahren537` (`zurueckweisungMangelsGlaubhaftmachung538`).
* § 534, OGH **RS0044578** (`ECLI:AT:OGH0002:1950:RS0044578`, 2Ob449/50; 4Ob71/81; 8Ob529/90; 9ObA13/95; 3Ob2360/96x; 3Ob2237/96h; 8ObA133/97k; 4Ob25/00f; 8Ob50/16k; 6Ob136/25f; 2026-05-26): »Die Fristen des § 534 ZPO sind Präklusivfristen prozessualer und nicht materiellrechtlicher Natur, auf welche die Bestimmungen des Fristengesetzes keine Anwendung finden.« Einordnung: Die Fristen des § 534 sind prozessuale Präklusivfristen, nicht materiellrechtlich; `klagefristEnde534` rechnet nach den Regeln der ZPO (`tagesfristEnde`).
* § 534, OGH **RS0153176** (`ECLI:AT:OGH0002:2026:RS0153176`, 6Ob136/25f; 2026-05-26): »Die gesetzlichen Bestimmungen über die Wiederaufnahme gehen von der Kenntnis des Wiederaufnahmsklägers vom wiederaufzunehmenden Verfahren aus. Regelungen über Abhilfemöglichkeiten in Fällen, in denen eine solche Kenntnis nicht oder nicht mehr vorliegt, enthält das Gesetz an anderer Stelle. Diese Umstände bleiben daher in der Regel ohne Einfluss auf den Beginn und den Lauf bzw Ablauf der Frist des § 534 Abs 1 und Abs 2 Z 4 ZPO.« Einordnung: Fehlende Kenntnis vom wiederaufzunehmenden Verfahren hat in der Regel keinen Einfluss auf Beginn und Lauf der Frist (Entscheidung 2026); Kenntnis ist Eingabe der Tage in `Anfang534`.
* § 534, OGH **RS0044581** (`ECLI:AT:OGH0002:1977:RS0044581`, 7Ob589/77; 3Ob612/79; 3Ob148/14g; 2Ob207/15b; 6Ob136/25f; 2026-05-26): »Die Frist des § 534 Abs 1 ZPO ist nicht von dem Bestehen eines Verdachtes, sondern von der Kenntnis einer Tatsache an zu berechnen.« Einordnung: Die Frist ist von der Kenntnis einer Tatsache an zu berechnen, nicht vom Verdacht; die Kenntnis ist Eingabe der Tage in `Anfang534`.
* § 534, OGH **RS0044635** (`ECLI:AT:OGH0002:1978:RS0044635`, 7Ob730/78; 3Ob612/79; 4Ob157/85 (4Ob158/85); 6Ob66/97t; 4Ob25/00f; 9ObA7/00w; 10ObS371/01h; 9Ob3/04p; 8ObA28/04g; 2Ob292/05p; 3Ob173/06x; 3Ob72/08x; 5Ob239/08w; 9Ob19/10z; 5Ob148/10s; 4Ob123/13m; 3Ob148/14g; 8Ob74/14m; 2Ob207/15b; 1Ob121/16z; 4Ob139/17w; 10ObS45/18t; 4Ob32/18m; 7Ob55/22x; 8Ob34/22s; 10ObS82/22i; 6Ob59/24f; 3Ob5/26w; 6Ob136/25f; 2026-05-26): »Die Frist des § 534 Abs 2 Z 4 ZPO nimmt ihren Anfang erst dann, wenn der Wiederaufnahmskläger die neuen Beweismittel so weit kennt, dass er ihre Eignung für ein allfälliges Verfahren auch prüfen kann.« Einordnung: Die Frist der Z 4 beginnt erst, wenn der Kläger die neuen Beweismittel so weit kennt, dass er ihre Eignung prüfen kann; im Modell der Tag `imstande` in `Anfang534.z4NeueUmstaende`.
* § 534, OGH **RS0044646** (`ECLI:AT:OGH0002:1978:RS0044646`, 7Ob730/78; 6Ob66/97t; 9ObA7/00w; 8ObA28/04g; 5Ob239/08w; 8Ob74/14m; 2Ob207/15b; 4Ob32/18m; 6Ob136/25f; 2026-05-26): »Die bloße Kenntnis des Vorhandenseins einer Urkunde, die allenfalls zugunsten des eigenen Standpunktes sprechen könnte, verpflichtet noch nicht zur Erhebung einer Wiederaufnahmsklage bei sonstiger Verfristung.« Einordnung: Die bloße Kenntnis des Vorhandenseins einer Urkunde verpflichtet noch nicht zur Klage bei sonstiger Verfristung; im Modell der Tag `imstande`.
* § 534, OGH **RS0036498** (`ECLI:AT:OGH0002:1995:RS0036498`, 9ObA13/95; 10ObS371/01h; 6Ob204/15s; 6Ob136/25f; 2026-05-26): »Gegen die Versäumung der Fristen des § 534 ZPO steht grundsätzlich die Wiedereinsetzung in den vorigen Stand offen.« Einordnung: Gegen die Versäumung der Fristen des § 534 steht grundsätzlich die Wiedereinsetzung offen; die Wiedereinsetzung ist nicht Teil dieses Moduls (siehe `DiagrammWiedereinsetzung`).
* § 534, OGH **RS0044626** (`ECLI:AT:OGH0002:1990:RS0044626`, 9ObA82/90 (9ObA83/90); 3Ob148/14g; 8Ob74/14m; 2Ob207/15b; 6Ob136/25f; 2026-05-26): »Aus dem Fehlen einer dem § 530 Abs 2 ZPO entsprechenden Bestimmung im Zusammenhang mit der auf Kenntnis und nicht auf Kennen können abstellenden Vorschrift des § 534 Abs 2 Z 4 ZPO folgt, daß der Wiederaufnahmskläger nicht verpflichtet ist, nach Schluß der mündlichen Verhandlung im Vorprozeß weitere Nachforschungen schon bei Vorliegen vager, eine Wiederaufnahmsklage für sich nicht rechtfertigender Anhaltspunkte für das Vorliegen eines Wiederaufnahmsgrundes anzustellen. (Hier: polizeiliche Vernehmung im Rahmen eines durch einen anderen Prozeßbeteiligten initiierten Verfahrens gegen einen Zeugen wegen falscher Aussage).« Einordnung: Der Kläger ist nach Schluss der mündlichen Verhandlung im Vorprozess nicht zu weiteren Nachforschungen bei vagen Anhaltspunkten verpflichtet; im Modell der Tag `imstande`.
* § 534, OGH **RS0044572** (`ECLI:AT:OGH0002:1990:RS0044572`, 9ObA82/90 (9ObA83/90); 8Ob74/14m; 2Ob207/15b; 6Ob136/25f; 2026-05-26): »Die strafbare Handlung kann, unabhängig von einer Verurteilung, binnen vier Wochen ab dem Zeitpunkt, an dem die Partei sichere Kenntnis von der Straftat (ihrer Beweisbarkeit) erlangt, unter dem Wiederaufnahmsgrund des § 530 Abs 1 Z 7 ZPO geltend gemacht werden. Der Fristenlauf nach § 534 ZPO Abs 2 Z 4 ZPO beginnt erst, wenn die Partei so weit Kenntnis von der strafbaren Handlung und den dafür vorliegenden Beweisen erlangt, dass sie die Wiederaufnahmsklage mit Aussicht auf Erfolg einbringen kann. Ein Verschulden im Sinn des § 530 Abs 2 ZPO ist nur soweit beachtlich, als es die Geltendmachung der Tatsache oder des Beweismittels im Vorprozess verhinderte. Danach ist - für den Beginn der Frist des § 534 Abs 2 Z 4 ZPO - nur die tatsächliche Kenntnis der Partei maßgeblich.« Einordnung: Die strafbare Handlung kann unabhängig von einer Verurteilung binnen vier Wochen ab sicherer Kenntnis unter § 530 Abs 1 Z 7 geltend gemacht werden; Lesart in `wiederaufnahmeZ7NebenStrafbarerHandlung539` (Modul `Wiederaufnahmsverfahren537`), siehe dort die Spannungen.
* § 534, OGH **RS0044648** (`ECLI:AT:OGH0002:1964:RS0044648`, 1Ob51/64; 4Ob70/75; 1Ob61/07p; 10Ob15/09t; 2Ob207/15b; 4Ob206/25k; 2026-04-27): »Im Fall des § 534 Abs 2 Z 4 ZPO beginnt die Frist für die Wiederaufnahmsklage frühestens mit dem Tag zu laufen, an dem das für den Wiederaufnahmskläger ungünstige Urteil im Vorprozess zugestellt wird.« Einordnung: Die Frist der Z 4 beginnt frühestens mit der Zustellung des ungünstigen Urteils im Vorprozess; Lesart `Lesart534.rechtsprechung`, siehe Spannungen.
* § 535, OGH **RS0044597** (`ECLI:AT:OGH0002:1983:RS0044597`, 5Ob595/83; 3Ob91/10v; 2Ob121/13b; 6Ob189/16m; 5Ob215/16b; 4Ob240/16x; 10Ob4/25y; 3Ob84/26p; 7Ob133/26y; 2026-09-17): »Gegen den Beschluss auf Zurückweisung einer beim Gericht zweiter Instanz eingebrachten Wiederaufnahmsklage ist der Rekurs an den OGH zulässig.« Einordnung: Gegen die Zurückweisung einer beim Gericht zweiter Instanz eingebrachten Klage ist der Rekurs an den Obersten Gerichtshof zulässig; modelliert in `rekursAnOghGegenZurueckweisung535` (auch zu § 538).
* § 535, OGH **RS0044544** (`ECLI:AT:OGH0002:1994:RS0044544`, 8Ob610/93; 8Ob526/94; 8Ob529/94; 1Ob592/94; 8Ob525/94; 4Ob285/99m; 2Ob6/26k; 2026-01-20): »Im Wiederaufnahmeverfahren über eine Besitzstörungsklage ist der Revisionsrekurs gemäß § 528 Abs 2 Z 6 ZPO auch dann jedenfalls unzulässig, wenn das Gericht zweiter Instanz funktionell erstinstanzlich tätig wurde.« Einordnung: Im Wiederaufnahmeverfahren über eine Besitzstörungsklage ist der Revisionsrekurs nach § 528 Abs 2 Z 6 auch bei funktionell erstinstanzlicher Tätigkeit des Gerichts zweiter Instanz unzulässig; modelliert als Fall von `rekursbeschraenkungenGelten535`.
* § 535, OGH **RS0043965** (`ECLI:AT:OGH0002:1991:RS0043965`, 5Ob546/91; 2Ob514/93 (2Ob515/93); 8Ob26/93; 8Ob610/93; 6Ob604/94; 7Ob582/94; 1Ob578/94 (1Ob1606/94); 6Ob506/94 (6Ob507/94-6Ob519/94); 8Ob526/94; 8Ob529/94; 6Ob662/94; 1Ob601/94; 8Ob525/94; 7Ob580/95; 2Ob91/95; 1Ob604/95; 1Ob634/95; 6Ob15/99w (6Fs502/99); 6Ob316/98h; 2Ob344/98x; 3Ob176/99z; 4Ob285/99m; 1Ob273/99z; 7Ob262/00f; 6Ob219/01a; 2Ob204/01s; 7Ob198/01w; 9Ob256/01i; 5Ob234/01z; 2Ob202/02y; 2Ob243/03d; 7Ob100/05i; 1Ob197/09s; 9Ob65/11s; 3Ob70/12h; 3Ob218/13z; 3Ob133/15b; 3Ob134/15z; 1Ob202/16m; 4Ob240/16x; 1Ob206/17a; 6Ob22/25s; 6Ob21/25v; 2025-02-18): »Gemäß § 535 ZPO sind für die Anfechtbarkeit von Entscheidungen, die ein höheres Gericht im Zuge eines bei ihm anhängigen Wiederaufnahmsverfahrens fällt, diejenigen Bestimmungen maßgebend, welche für dieses Gericht als Rechtsmittelinstanz maßgebend wären. Es gelten daher die Rekursbeschränkungen der §§ 519 und 528 ZPO, insbesondere der Ausschluss einer Anrufung des OGH in Angelegenheiten der Verfahrenshilfe.« Einordnung: Für die Anfechtbarkeit gelten die Bestimmungen, die für das höhere Gericht als Rechtsmittelinstanz maßgebend wären, einschließlich der Rekursbeschränkungen der §§ 519 und 528; modelliert in `rekursbeschraenkungenGelten535`.
* § 535, OGH **RS0044587** (`ECLI:AT:OGH0002:1949:RS0044587`, 3Ob12/49; 2Ob505/49; 3Ob276/53; 3Ob493/54; 2Ob920/54; 1Ob508/78; 2Ob573/79; 5Ob595/83; 9ObA117/87 (9ObA118/87); 4Ob585/89 (4Ob586/89); 1Ob143/09z; 6Ob84/09k; 4Ob67/10x; 4Ob14/11d; 3Ob218/13z; 3Ob133/15b; 3Ob134/15z; 6Ob189/16m; 7Ob123/24z; 2024-10-23): »Zur Entscheidung über den Rekurs gegen die Zurückweisung einer Nichtigkeitsklage gemäß § 538 Abs 1 ZPO durch ein Gericht zweiter Instanz, das gemäß § 532 Abs 1 ZPO über die Nichtigkeitsklage in erster Instanz entschieden hat, ist der OGH zuständig.« Einordnung: Über den Rekurs gegen die Zurückweisung einer Nichtigkeitsklage nach § 538 Abs 1 durch ein Gericht zweiter Instanz, das nach § 532 Abs 1 in erster Instanz entschieden hat, entscheidet der Oberste Gerichtshof; modelliert in `rekursAnOghGegenZurueckweisung535`.
* § 535, OGH **RS0044932** (`ECLI:AT:OGH0002:1928:RS0044932`, 1Ob294/28; 4Ob23/73; 8Ob15/84; 7Ob721/87; 1Ob592/94; 2Ob202/02y; 6Ob192/05m; 5Ob254/12g; 6Ob189/16m; 2016-09-27): »Die Entscheidung des Berufungsgerichtes über eine gemäß § 535 ZPO bei ihm angebrachte Nichtigkeitsklage oder Wiederaufnahmsklage ist nur mit Revision anfechtbar; die Bestimmung des § 502 Abs 3 ZPO findet hier keine Anwendung.« Einordnung: Die Entscheidung des Berufungsgerichts über eine bei ihm angebrachte Klage ist nur mit Revision anfechtbar, § 502 Abs 3 gilt nicht; modelliert in `grenzenAbs3bis5Anwendbar535`.
* § 535, OGH **RS0042757** (`ECLI:AT:OGH0002:1978:RS0042757`, 4Ob516/78; 3Ob586/82; 8Ob15/84; 7Ob721/87; 2Ob202/02y; 9Ob113/03p; 6Ob192/05m; 1Ob197/09s; 5Ob254/12g; 2013-01-24): »Ein Urteil des Berufungsgerichtes über eine bei ihm unmittelbar eingebrachte Wiederaufnahmsklage ist nur mit Revision bekämpfbar und es sind, da die Entscheidung nicht in Ausübung seiner Funktion als die Richtigkeit einer Entscheidung überprüfendes Rechtsmittelgericht ergeht, sodaß eine bestätigende Entscheidung gar nicht vorliegen kann, die Bestimmungen des § 502 Abs 3 bis 5 ZPO über die Revisionszulässigkeit jedenfalls nicht anzuwenden.« Einordnung: Das Urteil des Berufungsgerichts über eine bei ihm eingebrachte Klage ist nur mit Revision bekämpfbar, § 502 Abs 3 bis 5 gelten nicht; modelliert in `grenzenAbs3bis5Anwendbar535`.
* § 535, OGH **RS0044584** (`ECLI:AT:OGH0002:1937:RS0044584`, 2Ob477/37; 5Ob766/82; 4Ob134/84; 5Ob305/87 (5Ob306/87); 9ObA184/87; 3Ob528/94; 6Ob506/94 (6Ob507/94 - 6Ob519/94); 1Ob601/94; 4Ob256/98w; 7Ob100/05i; 2005-05-25): »Die im § 535 ZPO für das Rechtsmittelverfahren gegen ein Urteil vorgesehenen Bestimmungen gelten sinngemäß auch für das Rechtsmittelverfahren gegen Beschlüsse des in der bezogenen Gesetzesstelle angeführten Gerichtes.« Einordnung: Die für das Rechtsmittelverfahren gegen ein Urteil vorgesehenen Bestimmungen des § 535 gelten sinngemäß für Beschlüsse; modelliert in `vorschriftenDesRechtsmittelgerichts535` und `rekursbeschraenkungenGelten535`.
* § 535, OGH **RS0044316** (`ECLI:AT:OGH0002:1984:RS0044316`, 4Ob134/84; 3Ob573/89; 8Ob26/93; 7Ob582/94; 3Ob559/94; 8Ob528/94; 6Ob662/94; 1Ob601/94; 2Ob344/98x; 3Ob138/00s; 7Ob262/00f; 9Ob256/01i; 5Ob234/01z; 7Ob100/05i; 2005-05-25): »Ist die Wiederaufnahmsklage richtigerweise beim Berufungsgericht des Vorprozesses eingebracht worden, dann unterliegt die Anfechtung der Beschlüsse dieses Gerichtes - und zwar mangels einer abweichenden Regelung auch im arbeitsgerichtlichen Verfahren, insbesonders auch den Rekursbeschränkungen des § 528 ZPO.« Einordnung: Bei richtiger Einbringung beim Berufungsgericht des Vorprozesses gelten für die Anfechtung seiner Beschlüsse die Rekursbeschränkungen des § 528, auch im arbeitsgerichtlichen Verfahren; modelliert in `rekursbeschraenkungenGelten535`.
* § 536, OGH **RS0044558** (`ECLI:AT:OGH0002:1973:RS0044558`, 5Ob140/73; 4Ob70/75; 4Ob505/76; 1Ob574/78; 8Ob558/82; 1Ob710/88 (1Ob711/88); 9ObA236/91; 1Ob512/92; 3Ob15/92; 6Ob593/92; 8Ob509/94; 6Ob558/94; 2Ob537/95 (2Ob538/95); 5Ob514/95; 7Ob589/94; 6Ob1662/95; 1Ob46/95; 6Ob2163/96y; 2Ob235/97s; 1Ob375/97x; 4Ob206/98t; 1Ob270/98g; 6Ob127/00w; 8Ob272/00h; 10Ob73/01k; 10Ob127/00z; 9ObA253/01y; 6Ob253/02b; 6Ob15/03d; 1Ob258/02a; 9Ob3/04p; 3Ob186/04f; 3Ob204/04b; 1Ob194/06w; 8Ob141/06b; 9Ob106/06p; 2Ob230/06x; 4Ob77/07p; 3Ob275/08z; 10Ob106/08y; 3Ob121/09d; 6Ob30/09v; 6Ob230/09f; 2Ob47/11t; 9Ob52/11d; 9Ob66/11p; 3Ob70/12h; 10Ob15/15a; 3Ob231/14p; 1Ob3/15w; 5Ob215/16b; 8ObA31/17t; 6Ob46/17h; 9ObA102/17s; 4Ob139/17w; 9Ob33/18w; 7Ob98/18i; 9ObA57/18z; 7Ob55/19t; 3Ob170/19z; 1Ob178/19m; 6Ob161/19y; 1Ob16/23v; 1Ob109/24x; 5Ob120/24v; 1Ob174/25g; 1Ob103/26t; 2026-08-27): »Eine Zurückweisung der Wiederaufnahmsklage wegen Verschuldens des Klägers im Sinne des § 530 Abs 2 ZPO ist nur dann möglich, wenn sich das Verschulden des Wiederaufnahmsklägers bereits aus den - als richtig angenommenen - Tatsachenbehauptungen der Klage ergibt oder wenn in der Klage jede Behauptung fehlt, dass die Geltendmachung des als Wiederaufnahmsgrund angeführten Beweismittels im Vorprozess ohne Verschulden unmöglich war.« Einordnung: Die Zurückweisung wegen Verschuldens nach § 530 Abs 2 ist nur möglich, wenn sich das Verschulden schon aus den als richtig angenommenen Behauptungen der Klage ergibt oder jede Behauptung fehlt (Modul `NichtigkeitWiederaufnahme529`); betrifft die Prüfung der Klage, hier nicht eigens modelliert.
* § 536, OGH **RS0044633** (`ECLI:AT:OGH0002:1957:RS0044633`, 7Ob263/57; 3Ob366/59; 5Ob226/61; 8Ob201/65; 6Ob178/71; 4Ob55/76; 3Ob587/78; 6Ob860/82; 8Ob558/82; 8Ob631/86; 2Ob674/87; 1Ob710/88 (1Ob711/88); 1Ob512/92; 3Ob15/92; 8Ob565/92; 7Ob1652/92; 6Ob558/94; 7Ob589/94; 1Ob46/95; 1Ob375/97x; 4Ob206/98t; 1Ob270/98g; 2Ob357/98h; 9ObA7/00w; 6Ob127/00w; 6Ob319/00f; 8ObA9/02k; 6Ob253/02b; 6Ob15/03d; 1Ob258/02a; 9Ob3/04p; 3Ob186/04f; 2Ob230/06x; 10Ob106/08y; 6Ob84/09k; 2Ob47/11t; 9Ob52/11d; 9Ob32/13s; 2Ob197/14f; 6Ob225/14b; 10Ob15/15a; 10Ob37/15m; 9ObA102/17s; 9Ob33/18w; 1Ob110/18k; 7Ob55/19t; 5Ob27/20m; 1Ob109/24x; 5Ob120/24v; 1Ob103/26t; 2026-08-27): »Der Wiederaufnahmskläger ist dafür beweispflichtig, dass er ohne sein Verschulden außerstande war, die neuen Tatsachen vor Schluss der Verhandlung, auf welche das Urteil erging, geltend zu machen.« Einordnung: Der Kläger ist beweispflichtig dafür, dass er ohne Verschulden außerstande war, die neuen Tatsachen früher geltend zu machen (Modul `NichtigkeitWiederaufnahme529`); Beweislast, nicht modelliert.
* § 536, OGH **RS0153182** (`ECLI:AT:OGH0002:2026:RS0153182`, 4Ob206/25k; 2026-04-27): »Die Wiederaufnahmsgründe hat der Kläger schon in der Klage hinreichend deutlich zu bezeichnen.« Einordnung: Die Wiederaufnahmsgründe sind schon in der Klage hinreichend deutlich zu bezeichnen (Entscheidung 2026); in die Eingabe `z2Anfechtungsgrund` eingerechnet.
* § 536, OGH **RS0036173** (`ECLI:AT:OGH0002:1985:RS0036173`, 4Ob521/85; 4Ob111/85; 1Ob545/86; 7Ob510/87; 7Ob729/87; 2Ob13/88; 7Ob1513/88; 8Ob16/88; 4Ob1009/88; 10ObS213/88; 3Ob53/90; 3Ob48/90; 3Ob103/90; 1Ob7/91; 6Ob527/92 (6Ob528/92); 1Ob595/94; 5Ob549/95; 1Ob2049/96x; 8ObA2308/96m; 2Ob2390/96a; 8Ob216/97s; 9ObA214/97d; 8Ob205/99a; 6Ob321/00z; 1Ob73/03x; 1Ob99/03w; 3Ob61/06a; 10ObS146/06b; 6Ob224/07w; 10ObS150/09w; 6Ob10/10d; 16Ok1/11; 2Ob174/12w; 10ObS55/16k; 1Ob26/18g; 18OCg1/18y; 4Ob190/18x; 18OCg1/20a; 18OCg2/20y; 18OCg3/20w; 10ObS112/20y; 18OCg1/22d; 18OCg2/21z; 10Ob28/22y; 18OCg2/22a; 18OCg1/25h; 18OCg2/25f; 18OCg2/26g; 10Ob26/26k; 2026-04-21): »Wohl lassen die §§ 84, 474 Abs 2 und 495 ZPO idF der ZVN 1983 auch eine Verbesserung einer Berufungsschrift zu, in der vorgeschriebenes Vorbringen fehlt. Inhaltliche Mängel eines Schriftsatzes im Sinne sachlich unrichtiger oder unschlüssiger Ausführungen sind jedoch auch nach dem neuen Recht nicht verbesserungsfähig. Der weitergehenden Ansicht von Konecny (Zur Erweiterung der Verbesserungsvorschriften, JBl 1984,13), der auch Unschlüssigkeiten für verbesserbar hält, kann nicht gefolgt werden.« Einordnung: Inhaltliche Mängel eines Schriftsatzes im Sinne sachlich unrichtiger oder unschlüssiger Ausführungen sind nicht verbesserungsfähig; modelliert in `verbesserungMoeglich536`.
* § 536, OGH **RS0106894** (`ECLI:AT:OGH0002:1996:RS0106894`, 6Ob2159/96k; 1Ob375/97x; 3Ob186/04f; 10Ob12/09a; 3Ob60/14s; 4Ob93/14a; 6Ob95/21w; 1Ob106/21a; 2021-06-23): »Ein Verschulden wegen Unterlassung entsprechender Behauptungen im Vorprozeß oder wegen Unterlassung der Namhaftmachung von Beweismitteln kann immer nur dann angenommen werden, wenn die Bedeutung der Tatsachen oder Beweismittel ohne weiteres erkennbar gewesen wäre.« Einordnung: Ein Verschulden wegen Unterlassung von Behauptungen oder Beweisanboten im Vorprozess liegt nur vor, wenn die Bedeutung ohne Weiteres erkennbar war; Verschulden nach § 530 Abs 2, nicht Teil dieses Moduls.
* § 536, OGH **RS0121347** (`ECLI:AT:OGH0002:2006:RS0121347`, 10ObS146/06b; 10ObS150/09w; 5Ob195/10b; 3Ob139/20t; 2020-11-02): »Aus dem bloßen Vorbringen unzulässiger Neuerungen in einem Rechtsmittelschriftsatz kann nicht auf ein unrichtigerweise nicht als solches gestelltes Begehren auf Wiederaufnahme des Verfahrens geschlossen werden. Das Vorbringen unzulässiger Neuerungen führt aber auch nicht zur Einleitung eines Verbesserungsverfahrens. Ganz generell hat die nicht gesetzmäßige Ausführung von Rechtsmitteln nicht die Einleitung eines Verbesserungsverfahrens zur Folge.« Einordnung: Aus bloßen unzulässigen Neuerungen im Rechtsmittelschriftsatz ist kein Wiederaufnahmebegehren zu erschließen; kein Verbesserungsverfahren; nicht modelliert.
* § 536, OGH **RS0044591** (`ECLI:AT:OGH0002:1983:RS0044591`, 6Ob860/82; 3Ob186/04f; 8Ob95/19g; 2019-10-25): »Wenn der Wiederaufnahmskläger eine Klagsänderung insoferne vornimmt als er sich auf nunmehr andere Beweismittel und Tatsachen stützt, ist er auch hinsichtlich dieser neuen Tatsachen behauptungspflichtig und beweispflichtig, dass es ohne sein Verschulden erst jetzt möglich gewesen ist, dieses neue Vorbringen zu erstatten und die neuen Beweismittel vorzulegen.« Einordnung: Bei einer Klagsänderung auf andere Beweismittel ist der Kläger auch für die neuen Tatsachen behauptungs- und beweispflichtig; Beweislast, nicht modelliert.
* § 536, OGH **RS0048354** (`ECLI:AT:OGH0002:1956:RS0048354`, 2Ob300/56; 6Ob58/05f; 2005-04-21): »Eine Protokollarklage, die fälschlich nicht als Wiederaufnahmsklage, sondern als neuerliche Feststellungsklage abgefaßt wurde, muss dennoch nach ihrem Inhalte als Wiederaufnahmsklage aufgefaßt und behandelt werden (außereheliche Vaterschaft durch Urteil rechtskräftig festgestellt; nunmehrige Klage erstrebt neuerliche Überprüfung unter Heranziehung der erbbiologischen Untersuchung).« Einordnung: Eine fälschlich als neue Feststellungsklage abgefasste Protokollarklage ist nach ihrem Inhalt als Wiederaufnahmsklage zu behandeln (Entscheidung 2005); Auslegung, nicht modelliert.
* § 536, OGH **RS0044606** (`ECLI:AT:OGH0002:1959:RS0044606`, 6Ob407/59; 1959-12-16): »Das Begehren der an das Berufungsgericht gerichteten Wiederaufnahmsklage, in der Hauptsache "das Klagebegehren abzuweisen" kann verbessert werden in "das abweisliche Ersturteil zu bestätigen".« Einordnung: Das Begehren, das Klagebegehren abzuweisen, kann auf die Bestätigung des abweislichen Ersturteils verbessert werden (Entscheidung 1959); modelliert als Fall von `verbesserungMoeglich536`.
* § 536, OGH **RS0044599** (`ECLI:AT:OGH0002:1957:RS0044599`, 7Ob553/57; 1957-12-11): »Analoge Anwendung der Bestimmungen der §§ 467 Z 3, 506 Z 2 ZPO über die Bezeichnung der Berufungsgründe und Revisionsgründe bei Wiederaufnahmsklagen ist möglich; es genügt daher deutliche Erkennbarkeit des geltendgemachten Anfechtungsgrundes, die ziffernmäßige Bezeichnung durch den Kläger ist nicht ausschlaggebend.« Einordnung: Bei der Bezeichnung des Anfechtungsgrundes genügt deutliche Erkennbarkeit, die ziffernmäßige Bezeichnung ist nicht ausschlaggebend (Analogie zu §§ 467 Z 3, 506 Z 2; Entscheidung 1957); modelliert in der Eingabe `z2Anfechtungsgrund`.

## Spannungen

### Die Frist nach § 534 Abs 2 Z 4 beginnt frühestens mit der Zustellung des ungünstigen Urteils im Vorprozess
**Art:** Ergänzung

**Wortlaut:** § 534 Abs 2 Z 4 ZPO: Die Frist ist im Falle des § 530 Z 6 und 7 zu berechnen „von dem Tage, an welchem die Partei imstande war, die rechtskräftige Entscheidung zu benützen oder die ihr bekannt gewordenen Thatsachen und Beweismittel bei Gericht vorzubringen“ (`NOR12020680`).

**Rechtsprechung:** OGH RS0044648, Entscheidungen von 1964 bis 2026: »Im Fall des § 534 Abs 2 Z 4 ZPO beginnt die Frist für die Wiederaufnahmsklage frühestens mit dem Tag zu laufen, an dem das für den Wiederaufnahmskläger ungünstige Urteil im Vorprozess zugestellt wird.«

**Modell:** Der Wortlaut nennt als Beginn den Tag, an dem die Partei imstande war; die Rechtsprechung setzt als frühesten Beginn die Zustellung des ungünstigen Urteils im Vorprozess. `fristbeginn534` rechnet beide Lesarten (`Lesart534.wortlaut`, `Lesart534.rechtsprechung`); der Satz `lesarten534_z4` zeigt den Unterschied: Wäre die Partei vor der Zustellung imstande gewesen, beginnt die Frist nach der Rechtsprechung erst mit der Zustellung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Mehrere Entscheidungen verschiedener Instanzen, die nach Abs 2 angefochten werden‘ (§ 532 Abs 2):** Der Text sagt nur für den Fall, dass nur eine höhere Entscheidung betroffen ist, bei welchem Gericht die Klage anzubringen ist; für mehrere höhere Entscheidungen ohne die erste Instanz sagt er nichts (`zustaendigNachAbs2` liefert `none`).
* **‚Entsprechend Anwendung‘ (§ 533):** Wie weit die Vorschriften des ersten bis vierten Teils angepasst anzuwenden sind, sagt der Text nicht; das Modell bildet nur die Verdrängung durch abweichende Bestimmungen ab (`anwendungDerVorschriften533`).
* **‚Nach Ablauf von zehn Jahren‘ (§ 534 Abs 3):** Ob eine Höchstfrist, die auf einen Samstag, Sonntag oder Feiertag fällt, nach § 126 Abs 2 ZPO verschoben wird, sagt der Text nicht; das Modell lässt das Ende `offen` zwischen dem rechnerischen und dem verschobenen Tag (`zehnJahresEnde534`).
* **‚Innerhalb der Frist erhoben‘ (§ 534 Abs 1):** Ob die Hemmung der Notfrist nach § 222 ZPO gilt, sagt § 534 nicht; die Rechnung enthält sie nicht (`klagefristEnde534`).
* **Zuständigkeit des Obersten Gerichtshofs bei Zurückweisung einer außerordentlichen Revision (§ 532 Abs 1):** OGH RS0134499 (2023) bejaht sie bei Zurückweisung nach § 508a Abs 2 mangels § 502 Abs 1, OGH RS0108897 (1997 bis 2023) verneint sie, wenn nur ein außerordentliches Rechtsmittel als unzulässig zurückgewiesen wurde; beide Rechtssätze nennen die Entscheidung 5 Ob 140/23h. Das Modell unterscheidet beide Fälle in `OghEntscheidung532`; welcher Fall vorliegt, ist Eingabe.


## Befunde

Das Modul `Wiederaufnahmsklage532` bildet §§ 531 bis 536 in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Ausgeschlossene Beweise (`ausgeschlossener_beweis531_beispiele`, `verschulden531_unerheblich`):** Die Wiederaufnahme besteht, wenn ein Beweis nach § 279 Abs 2 ausgeschlossen war und die günstigere Entscheidung offenbar ist; ein Verschulden am Ausschluss ist ohne Wirkung.
* **Zuständigkeit (`zustaendigkeit532_beispiele`, `zustaendigesGericht532_beispiele`, `rechtsprechung532_beispiele`, `delegierung532_beispiele`):** Abs 1 nimmt die höchste angefochtene Ebene, Abs 2 die erste Instanz, wenn sie betroffen ist, sonst die einzige betroffene höhere Ebene; die Rechtsprechung zum Obersten Gerichtshof, zur Überweisung, zur Heilung und zur Delegierung steht in eigenen Bausteinen.
* **Anwendung und Streitwert (`verweisung533_beispiele`, `streitwert533_beispiele`):** ‚Soweit sich nicht Abweichungen ergeben‘ ist die Eingabe; ein höherer Wert als im Hauptprozess ist ausgeschlossen, außer bei einer Ausnahme als Eingabe.
* **Klagefrist (`beginn534_beispiele`, `lesarten534_z4`, `klagefrist534_beispiele`, `zehnJahre534_beispiele`, `zusammen534_beispiele`):** Die fünf Fristbeginne, die Frist von 28 Tagen mit Verschiebung (Beispiel mit Feiertag), die Zehnjahresgrenze mit Ausnahme der Z 2 und dem offenen Ende, wenn der Jahrestag auf einen freien Tag fällt.
* **Befund:** Ob die Frühjahrspause 2020 auch die Zehnjahresgrenze verlängert hat, hat der Oberste Gerichtshof offengelassen: Wer nach dem rechnerischen Ende klagt, aber noch innerhalb der
  40 Tage, bekommt kein sicheres Ja oder Nein (`zehnJahre534_beispiele`).
* **Höheres Gericht (`hoeheresGericht535_beispiele`) und Klageinhalt (`klageinhalt536_beispiele`, `verbesserung536_beispiele`):** Die Bestimmungen des Rechtsmittelgerichts gelten, wenn die Klage beim höheren Gericht erhoben ist und es die Hauptsache spruchreif machen kann; die Klage muss alle fünf Angaben enthalten (notwendige Bedingung).


**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss). ‚Wenn‘ (§ 531, § 535) ist hinreichend formuliert und wird als solches gelesen; ‚muss insbesondere enthalten‘ (§ 536) und ‚nur‘ nennen notwendige Bedingungen: Fehlt eine, ist die Folge `ausgeschlossen`; sind sie erfüllt, folgt daraus allein nichts.
* Die Voraussetzungen sind Wertungen oder Tage der Eingabe ohne Voreinstellung; Beispielwerte stehen nur in `klageinhaltMuster` und in den Sätzen.
* Die Notfrist des § 534 Abs 1 ist eine Tagesfrist von 28 Tagen (vier Wochen) ab dem Beginn nach Abs 2; der Beginntag zählt nicht mit (§ 125 Abs 1 ZPO), das Ende verschiebt sich nach § 126 Abs 2 ZPO (`Bevollmaechtigte34.tagesfristEnde`).
* Die Zehnjahresgrenze ist eine Höchstfrist: Sie wird als Jahrestag mit Klemmregel am 29. Februar gerechnet; ob sie bei einem freien Tag verschoben wird, bleibt offen (`Ende.aus`). Ob § 2 1. COVID-19-JuBG eine Zehnjahresfrist hemmt, ist ebenfalls offen; das Modell
  hält das Ende zwischen dem rechnerischen und dem verlängerten Tag `offen`. OGH 4 Ob 199/22a Rz 22 (`ECLI:AT:OGH0002:2023:0040OB00199.22A.0131.000`) zu einer Zehnjahresfrist: »lässt sich den Materialien nicht ausdrücklich entnehmen«, »Diese Frage braucht hier jedoch nicht abschließend geklärt werden«.
* Die Zuständigkeit nach Abs 2 bei mehreren betroffenen höheren Entscheidungen ohne die erste Instanz ist nicht geregelt (`none`).
* Rechtssätze aus der Rechtsprechung zur Zuständigkeit des Obersten Gerichtshofs, zur Überweisung, zu den Rekursbeschränkungen und zum Streitwert sind eigene Bausteine ohne Stelle des Gesetzes.


## Mutationstest

`tools/mutiere.py` (ohne Musterlagen und Beispiele, `-j 2`, mit `timeout`, Verzeichnis `~/scratch/mut/z15/`) und Handmutanten (je Definition ohne gültigen Werkzeug-Mutanten; `.ausgeschlossen`, `.nichtGeregelt`, `.besteht` zyklisch vertauscht, `folgeWenn`, `ausschlussWenn` und `notwendigeBedingung` gegeneinander getauscht, Zahlen und Vergleiche verschoben, Wahrheitswerte vertauscht): 79 Mutanten, 65 gültig, 56 getötet, 9 überlebt, 14 ungültig (Fehler in einer Definition). Alle 9 Überlebenden sind gleichwertig: `Ebene532.rang` ändert nur die Zahl, nicht die Ordnung; `<` statt `≤` in `hoechstes532` und `fristbeginn534` (dreimal) liefert bei Gleichheit denselben Wert; Operandentausch in der kommutativen `Wertung.und` (`delegierungMoeglich532`, `klageinhaltVollstaendig536`) und in den Summanden von `tagesfristEnde` (`klagefristEnde534`); `karfreitagFrei` in `zehnJahresEnde534` ist für `Regel.zpo126` ohne Wirkung, weil der Karfreitag dort stets frei ist.

Im ersten Lauf überlebte zusätzlich der Austausch von `zustaendigNachAbs2` gegen `zustaendigNachAbs1` für den Fall des ausgeschlossenen Beweises in `zustaendigesGericht532`; der neue Fall in `zustaendigesGericht532_beispiele` tötet ihn.

Sätze ohne brechenden Mutanten: `verschulden531_unerheblich` (`rfl`-Satz zur Unerheblichkeit einer Eingabe) und `verbesserung536_beispiele` (die Definition `verbesserungMoeglich536` hat keinen gültigen Werkzeug-Mutanten). Definitionen ohne gültigen Mutanten (`folgeWenn`, `zustaendigNachAbs1`, `oghZustaendig532`, `zehnJahresgrenze534`, `verbesserungMoeglich536`): 20 Handmutanten, alle gültig und getötet.

## Nicht modelliert

Nicht abgebildet sind die Einzelheiten der Beweismittel im Abstammungsverfahren (RS0044452, RS0044476, RS0048363), die Beweislast für fehlendes Verschulden (RS0044633, RS0044591), die Einbringungsstelle und der Rechtsmittelzug im Verfahren über die Klage (RS0045877, RS0116279, RS0044552, RS0044087) und die Auslegung von Klagen nach ihrem Inhalt (RS0048354, RS0121347).

**Frühjahr 2020:** Die Zeit vom 22. März bis 30. April 2020 wird nach § 2 1. COVID-19-JuBG nicht eingerechnet (`Grundlagen.HemmungFruehjahr2020`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 531 bis 536 ZPO, OGH RS0044926, RS0134499, RS0108897, RS0121427, RS0041882, RS0044317, RS0044561, RS0110052, RS0042409, RS0042445, RS0044578, RS0044648, RS0044597, RS0044544, RS0043965, RS0044587, RS0044932, RS0042757, RS0044316, RS0036173, RS0044599 | `verschulden531_unerheblich`, `ausgeschlossener_beweis531_beispiele`, `zustaendigkeit532_beispiele`, `zustaendigesGericht532_beispiele`, `rechtsprechung532_beispiele`, `delegierung532_beispiele`, `verweisung533_beispiele`, `streitwert533_beispiele`, `beginn534_beispiele`, `lesarten534_z4`, `klagefrist534_beispiele`, `zehnJahre534_beispiele`, `zusammen534_beispiele`, `hoeheresGericht535_beispiele`, `klageinhalt536_beispiele`, `verbesserung536_beispiele`

namespace AustrianLawLean.ZPO.Wiederaufnahmsklage532

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn notwendigeBedingung folgeWenn)

/-! ## Wiederaufnahme zur Ausführung ausgeschlossener Beweise (§ 531) -/

/-- **§ 531 Satz 1 und 2:** Die Wiederaufnahme kann auch zur Ausführung der nach § 279 Abs 2 von der Verhandlung ausgeschlossenen Beweise bewilligt werden, wenn die Benützung dieser Beweise im früheren Verfahren offenbar eine der Partei günstigere Entscheidung zur Folge gehabt haben würde: `besteht` (Befugnis), wenn ein Beweis nach § 279 Abs 2 ausgeschlossen war und die günstigere Entscheidung offenbar ist; ‚nicht geregelt‘, wenn kein Beweis ausgeschlossen war oder die günstigere Entscheidung nicht offenbar ist (kein Umkehrschluss: die Voraussetzung ist hinreichend formuliert, ‚wenn‘); `offen`, wenn das ‚offenbar‘ eine offene Wertung ist. Ein Verschulden der Partei am Ausschluss des Beweises kommt im Wortlaut nicht vor (anders als in § 530 Abs 2) und ist für die Zulässigkeit unerheblich (OGH RS0044926, Entscheidung aus dem Jahr 1927, das bestätigt nur den Wortlaut); der Parameter `_verschuldenAmAusschluss` hat deshalb keine Wirkung, das beweist der Satz `verschulden531_unerheblich`.
    * @key p531/t1/satz1
    * @key p531/t1/satz2 -/
def wiederaufnahmeAusgeschlossenerBeweise531 (beweisNach279Abs2Ausgeschlossen : Bool) (benuetzungOffenbarGuenstiger : Wertung)
    (_verschuldenAmAusschluss : Bool) : Ausgang :=
  if beweisNach279Abs2Ausgeschlossen then folgeWenn benuetzungOffenbarGuenstiger else .nichtGeregelt

/-! ## Zuständigkeit (§ 532) -/

/-- Die Ebene eines Gerichts im früheren Verfahren: das Gericht erster Instanz, das Berufungsgericht und der Oberste Gerichtshof. -/
inductive Ebene532 where
  | ersteInstanz
  | berufungsgericht
  | oberstesGericht
  deriving DecidableEq, Repr

/-- Der Rang der Ebene (je höher, desto größer). -/
def Ebene532.rang : Ebene532 → Nat
  | .ersteInstanz => 0
  | .berufungsgericht => 1
  | .oberstesGericht => 2

/-- Das höchste Gericht unter mehreren; bei einer leeren Liste `none`. -/
def hoechstes532 : List Ebene532 → Option Ebene532
  | [] => none
  | e :: rest =>
    match hoechstes532 rest with
    | none => some e
    | some f => some (if e.rang < f.rang then f else e)

/-- Die Klagen, für die § 532 die Zuständigkeit regelt: die Nichtigkeitsklage, die Wiederaufnahmsklage nach § 530 Abs 1 Z 4, die Wiederaufnahmsklage nach den übrigen Ziffern des § 530 Abs 1 (Z 1 bis 3, 5, 6, 7) und die Wiederaufnahmsklage nach § 531. -/
inductive Klageart532 where
  | nichtigkeitsklage
  | wiederaufnahmeZ4
  | wiederaufnahmeUebrigeZiffern
  | wiederaufnahmeAusgeschlossenerBeweis
  deriving DecidableEq, Repr

/-- **§ 532 Abs 1 Satz 1 und 2:** Für die Nichtigkeitsklage und für die nach § 530 Abs 1 Z 4 erhobene Wiederaufnahmsklage ist das Gericht ausschließlich zuständig, von dem die angefochtene Entscheidung gefällt wurde, werden aber mehrere in demselben Rechtsstreit von Gerichten verschiedener Instanzen gefällte Entscheidungen angefochten, das höchste unter diesen Gerichten: Es ist die Ebene der höchsten angefochtenen Entscheidung; `none`, wenn keine Entscheidung angefochten wird (‚nicht geregelt‘).
    * @key p532/abs1/satz1
    * @key p532/abs1/satz2 -/
def zustaendigNachAbs1 (angefochten : List Ebene532) : Option Ebene532 :=
  hoechstes532 angefochten

/-- **§ 532 Abs 2 Satz 1 und 2:** In allen übrigen Fällen (§ 530 Abs 1 Z 1 bis 3, 5, 6 und 7 und § 531) muss die Klage beim Prozessgericht erster Instanz, wird aber nur eine in höherer Instanz erlassene Entscheidung von dem Anfechtungsgrund betroffen, bei dem Gericht dieser höheren Instanz angebracht werden: Ist die erste Instanz betroffen (auch neben einer höheren), ist es die erste Instanz; ist nur eine einzige höhere Entscheidung betroffen, deren Ebene; sonst (nichts betroffen oder mehrere höhere Entscheidungen ohne die erste) sagt der Wortlaut nichts (`none`, ‚nur eine‘ trifft nicht zu und es gibt keinen Satz für mehrere).
    * @key p532/abs2/satz1
    * @key p532/abs2/satz2 -/
def zustaendigNachAbs2 (betroffen : List Ebene532) : Option Ebene532 :=
  if betroffen.contains .ersteInstanz then some .ersteInstanz
  else
    match betroffen with
    | [e] => some e
    | _ => none

/-- Das Gericht, bei dem die Klage der Art `art` anzubringen ist: Abs 1 für die Nichtigkeitsklage und die Wiederaufnahme nach § 530 Abs 1 Z 4, Abs 2 für die übrigen Klagen.
    * Keine eigene Stelle: fasst `zustaendigNachAbs1` und `zustaendigNachAbs2` zusammen. -/
def zustaendigesGericht532 (art : Klageart532) (angefochtenOderBetroffen : List Ebene532) : Option Ebene532 :=
  match art with
  | .nichtigkeitsklage => zustaendigNachAbs1 angefochtenOderBetroffen
  | .wiederaufnahmeZ4 => zustaendigNachAbs1 angefochtenOderBetroffen
  | .wiederaufnahmeUebrigeZiffern => zustaendigNachAbs2 angefochtenOderBetroffen
  | .wiederaufnahmeAusgeschlossenerBeweis => zustaendigNachAbs2 angefochtenOderBetroffen

/-- Welche Entscheidung des Obersten Gerichtshofs im Vorprozess mit der Nichtigkeitsklage bekämpft wird: eine Sachentscheidung (Endentscheidung) in der dritten Instanz (OGH RS0044317), die Zurückweisung einer außerordentlichen Revision nach § 508a Abs 2 mangels der Voraussetzungen des § 502 Abs 1 (OGH RS0134499, die das Verfahren abschließend beendet) oder nur die Zurückweisung eines außerordentlichen Rechtsmittels als unzulässig (OGH RS0108897). -/
inductive OghEntscheidung532 where
  | endentscheidungInDerSache
  | zurueckweisungNach508aAbs2
  | nurAlsUnzulaessigZurueckgewiesen
  deriving DecidableEq, Repr

/-- Zuständigkeit des Obersten Gerichtshofs zur Entscheidung über die Nichtigkeitsklage nach seiner eigenen Entscheidung im Vorprozess: `besteht` bei einer Endentscheidung und bei der Zurückweisung nach § 508a Abs 2 mangels § 502 Abs 1 (RS0044317, RS0134499), `ausgeschlossen`, wenn er nur ein außerordentliches Rechtsmittel als unzulässig zurückgewiesen hat (RS0108897).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 532 Abs 1. -/
def oghZustaendig532 : OghEntscheidung532 → Ausgang
  | .endentscheidungInDerSache => .besteht
  | .zurueckweisungNach508aAbs2 => .besteht
  | .nurAlsUnzulaessigZurueckgewiesen => .ausgeschlossen

/-- Ein Gericht, das nach § 532 unzuständig ist, darf die Klage nicht zurückweisen, sondern muss sie von Amts wegen an das zuständige Gericht überweisen (OGH RS0041882, § 474 Abs 1 ZPO): `besteht` (Überweisung), wenn das angerufene Gericht unzuständig ist; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 532. -/
def ueberweisungVonAmtswegen532 (angerufenesGerichtUnzustaendig : Bool) : Ausgang :=
  if angerufenesGerichtUnzustaendig then .besteht else .nichtGeregelt

/-- Die Zurückweisung wegen Unzuständigkeit ist `ausgeschlossen`, wenn das angerufene Gericht unzuständig ist (statt der Zurückweisung gilt die Überweisung, `ueberweisungVonAmtswegen532`); sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 532. -/
def zurueckweisungWegenUnzustaendigkeit532 (angerufenesGerichtUnzustaendig : Bool) : Ausgang :=
  if angerufenesGerichtUnzustaendig then .ausgeschlossen else .nichtGeregelt

/-- Die funktionelle Zuständigkeit des § 532 Abs 2 steht einer Heilung der Unzuständigkeit nach § 104 Abs 3 JN entgegen (OGH RS0044561): `ausgeschlossen`, wenn die Unzuständigkeit die funktionelle Komponente betrifft; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 532 Abs 2. -/
def heilungDurchEinlassung532 (funktionelleKomponenteBetroffen : Bool) : Ausgang :=
  if funktionelleKomponenteBetroffen then .ausgeschlossen else .nichtGeregelt

/-- Die Delegierung des Verfahrens an ein anderes Gericht aus Zweckmäßigkeit (§ 31 JN) kommt erst in Betracht, wenn feststeht, dass es zu einer kontradiktorischen Auseinandersetzung kommt, wozu das Vorprüfungsverfahren nach § 538 abgeschlossen sein muss (OGH RS0110052): eine notwendige Bedingung (fehlt sie, `ausgeschlossen`; ist sie erfüllt, folgt daraus allein nichts).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 532 Abs 2. -/
def delegierungMoeglich532 (vorpruefungAbgeschlossen kontradiktorischeAuseinandersetzungFeststeht : Wertung) : Ausgang :=
  notwendigeBedingung (Wertung.und vorpruefungAbgeschlossen kontradiktorischeAuseinandersetzungFeststeht)

/-! ## Anwendung der ersten vier Teile, Anwaltspflicht und Streitwert (§ 533) -/

/-- **§ 533:** Auf die Erhebung der Nichtigkeits- und Wiederaufnahmsklage und das weitere Verfahren finden, soweit sich nicht aus den nachfolgenden Bestimmungen Abweichungen ergeben, die Vorschriften des ersten bis vierten Teils der ZPO entsprechend Anwendung: `besteht`, wenn keine Abweichung in den nachfolgenden Bestimmungen besteht, `ausgeschlossen`, wenn eine abweichende Bestimmung die einzelne Vorschrift verdrängt. ‚Entsprechend‘ lässt Anpassungen zu; die Reichweite der Anpassung ist nicht Teil des Modells.
    * @key p533/t1 -/
def anwendungDerVorschriften533 (abweichungInNachfolgendenBestimmungen : Bool) : Ausgang :=
  if abweichungInNachfolgendenBestimmungen then .ausgeschlossen else .besteht

/-- Für eine Wiederaufnahmsklage, die wegen Verhaltens des Erstrichters (§ 530 Abs 1 Z 4) beim Obersten Gerichtshof einzubringen ist, besteht gemäß § 27 Abs 1 ZPO in Verbindung mit § 533 absolute Anwaltspflicht (OGH RS0121427): `besteht`, wenn die Klage nach § 530 Abs 1 Z 4 beim Obersten Gerichtshof anzubringen ist; sonst ‚nicht geregelt‘ (die Frage wird hier nur für diesen Fall beantwortet).
    * Keine Stelle des Gesetzes; Rechtsprechung zu §§ 532, 533. -/
def absoluteAnwaltspflicht533 (z4KlageBeimOghAnzubringen : Bool) : Ausgang :=
  if z4KlageBeimOghAnzubringen then .besteht else .nichtGeregelt

/-- Der Wert des Streitgegenstands im Wiederaufnahmsprozess kann grundsätzlich kein höherer sein als der des Hauptprozesses; es gibt keine selbständige Streitbewertung (OGH RS0042409, RS0042445): Ein höherer Wert ist `ausgeschlossen`, soweit keine Ausnahme vorliegt; die Ausnahme ist eine Eingabe, weil ‚grundsätzlich‘ sie nicht benennt (`ja`: sie liegt vor, dann ‚nicht geregelt‘; `offen`: `offen`); bis zur Höhe des Hauptprozesses ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 533. -/
def streitwertHoehe533 (wertHauptprozess wertWiederaufnahme : Nat) (ausnahmeLiegtVor : Wertung) : Ausgang :=
  if wertWiederaufnahme ≤ wertHauptprozess then .nichtGeregelt
  else
    match ausnahmeLiegtVor with
    | .nein => .ausgeschlossen
    | .ja => .nichtGeregelt
    | .offen => .offen

/-! ## Klagefrist (§ 534) -/

/-- Der Beginn der vierwöchigen Frist je nach Klagegrund (§ 534 Abs 2 Z 1 bis 5): Z 1 (§ 529 Z 1): der Tag der Kenntnis vom Ausschließungsgrund, oder die Rechtskraft, wenn die Kenntnis vor ihr eintrat; Z 2 (§ 529 Z 2): der Tag der Zustellung der Entscheidung an die Partei (bei Prozessunfähigkeit an den gesetzlichen Vertreter), nicht vor der Rechtskraft; Z 3 (§ 530 Z 1 bis 5): die Rechtskraft des strafgerichtlichen Urteils oder des Einstellungsbeschlusses; Z 4 (§ 530 Z 6 und 7): der Tag, an dem die Partei imstande war, die Entscheidung zu benützen oder die Tatsachen und Beweismittel vorzubringen; Z 5 (§ 531): die Zustellung der Entscheidung erster Instanz. Jede Tagesangabe ist eine Eingabe. -/
inductive Anfang534 where
  | z1Ausschliessungsgrund (kenntnis rechtskraft : Tag)
  | z2Vertretung (zustellung rechtskraft : Tag)
  | z3Strafentscheidung (rechtskraftDerStrafentscheidung : Tag)
  | z4NeueUmstaende (imstande zustellungDerEntscheidungDesVorprozesses : Tag)
  | z5AusgeschlossenerBeweis (zustellungDerEntscheidungErsterInstanz : Tag)
  deriving DecidableEq, Repr

/-- Die Lesart bei § 534 Abs 2 Z 4: der Wortlaut allein (der Tag, an dem die Partei imstande war) oder der Wortlaut mit OGH RS0044648 (die Frist läuft frühestens mit der Zustellung des ungünstigen Urteils im Vorprozess; siehe Spannungen). -/
inductive Lesart534 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 534 Abs 2 Satz 1 bis Z 5 Satz 2:** Der Tag, von dem die vierwöchige Frist zu berechnen ist (der Beginn; der Tag selbst zählt nicht mit, § 125 Abs 1 ZPO).
    * @key p534/abs2/satz1
    * @key p534/abs2/z1/satz1
    * @key p534/abs2/z1/satz2
    * @key p534/abs2/z2/satz1
    * @key p534/abs2/z2/satz2
    * @key p534/abs2/z3/satz1
    * @key p534/abs2/z3/satz2
    * @key p534/abs2/z4/satz1
    * @key p534/abs2/z4/satz2
    * @key p534/abs2/z5/satz1
    * @key p534/abs2/z5/satz2 -/
def fristbeginn534 (l : Lesart534) : Anfang534 → Tag
  | .z1Ausschliessungsgrund kenntnis rechtskraft => if kenntnis < rechtskraft then rechtskraft else kenntnis
  | .z2Vertretung zustellung rechtskraft => if zustellung < rechtskraft then rechtskraft else zustellung
  | .z3Strafentscheidung rk => rk
  | .z4NeueUmstaende imstande zustellung =>
    match l with
    | .wortlaut => imstande
    | .rechtsprechung => if imstande < zustellung then zustellung else imstande
  | .z5AusgeschlossenerBeweis zustellung => zustellung

/-- **§ 534 Abs 1:** Die Klage ist binnen der Notfrist von vier Wochen (28 Tage) zu erheben: das Ende der Frist ab dem Beginn nach Abs 2; fällt es auf einen Samstag, Sonntag, Feiertag oder Karfreitag, rückt es auf den nächsten anderen Tag (`Bevollmaechtigte34.tagesfristEnde`, § 126 Abs 2 ZPO; die Fristen des § 534 sind prozessual, OGH RS0044578). Die Hemmung der Notfrist nach § 222 ZPO ist nicht eingerechnet.
    Nach § 2 1. COVID-19-JuBG zählen die Tage vom 22. März bis 30. April 2020 nicht mit; ob ein Ende, das rechnerisch vor dem 22. März liegt und erst nach der Verschiebung an oder nach diesem Tag, noch gehemmt wird, ist offen (`klagefristEnde534Eng`); hier steht die spätere Lesart.
    * @key p534/abs1
    * @key 20011087/p2/t1 -/
def klagefristEnde534 (k : Fristkalender) (l : Lesart534) (a : Anfang534) : Tag :=
  tagesfristEnde k (fristbeginn534 l a) (28 + AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit .zpo126 k false true (fristbeginn534 l a) (fristbeginn534 l a + 28))

/-- **§ 534 Abs 1 mit § 2 1. COVID-19-JuBG, engere Lesart:** wie `klagefristEnde534`, die nicht eingerechneten Tage aber nur, wenn die Frist schon rechnerisch am 22. März 2020 noch lief.
    * @key p534/abs1
    * @key 20011087/p2/t1 -/
def klagefristEnde534Eng (k : Fristkalender) (l : Lesart534) (a : Anfang534) : Tag :=
  tagesfristEnde k (fristbeginn534 l a) (28 + AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit .zpo126 k false false (fristbeginn534 l a) (fristbeginn534 l a + 28))

/-- Die Klage ist rechtzeitig nach Abs 1 und 2: `besteht`, wenn sie am Beginn der Frist oder später und bis zum Ende der Frist erhoben wird; `ausgeschlossen`, wenn sie nach dem Ende erhoben wird; vor dem Beginn der Frist ist die Rechtzeitigkeit nach dem Text nicht geregelt (‚nicht geregelt‘).
    * Keine eigene Stelle: Prüfung zu `klagefristEnde534`. -/
def klageRechtzeitigNachAbs1und2 (k : Fristkalender) (l : Lesart534) (a : Anfang534) (einbringung : Tag) : Ausgang :=
  if einbringung < fristbeginn534 l a then .nichtGeregelt
  else if einbringung ≤ klagefristEnde534Eng k l a then .besteht
  else if einbringung ≤ klagefristEnde534 k l a then .offen
  else .ausgeschlossen

/-- Das Ende der Zehnjahresgrenze des Abs 3: Der Tag der Rechtskraft zehn Jahre später (Jahrestag, Klemmregel am 29. Februar); fällt er auf einen freien Tag, ist offen, ob die Frist nach § 126 Abs 2 ZPO verschoben wird, denn die Höchstfrist ordnet das nicht an (siehe Annahmen). Reicht die Grenze in das Frühjahr 2020, ist außerdem offen, ob § 2 1. COVID-19-JuBG auch eine Zehnjahresfrist hemmt: OGH 4 Ob 199/22a lässt das in Rz 22 ausdrücklich offen. `Ende.offen` zwischen dem rechnerischen Ende und dem um die nicht eingerechneten Tage verlängerten (und verschobenen) Ende.
    * Keine eigene Stelle: Baustein zu Abs 3. -/
def zehnJahresEnde534 (k : Fristkalender) (rechtskraft : Tag) : Ende :=
  let rechnerisch := (Datum.plusJahre (Datum.ofTag rechtskraft) 10).toTag
  let weit := rechnerisch + AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit .zpo126 k false true rechtskraft rechnerisch
  Ende.aus rechnerisch (AustrianLawLean.Grundlagen.Fristende.Regel.zpo126.verschiebe k false weit)

/-- **§ 534 Abs 3:** Nach Ablauf von zehn Jahren nach dem Eintritt der Rechtskraft kann die Klage, mit Ausnahme des in Z 2 erwähnten Falles (Anfang `Anfang534.z2Vertretung`), nicht mehr erhoben werden: `ausgeschlossen` nach dem Ende der Zehnjahresgrenze (bei beiden Enden), `offen` zwischen den beiden Enden, sonst und im Fall der Z 2 ‚nicht geregelt‘.
    * @key p534/abs3 -/
def zehnJahresgrenze534 (k : Fristkalender) (a : Anfang534) (rechtskraft einbringung : Tag) : Ausgang :=
  match a with
  | .z2Vertretung _ _ => .nichtGeregelt
  | _ =>
    match (zehnJahresEnde534 k rechtskraft).rechtzeitig einbringung with
    | .ja => .nichtGeregelt
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- Die Klage ist nach Abs 1 bis 3 rechtzeitig: die Zehnjahresgrenze schlägt, wenn sie überschritten ist (`ausgeschlossen`) und bleibt `offen`, wenn offen ist, ob sie überschritten ist; sonst gilt das Ergebnis der Vierwochenfrist.
    * Keine eigene Stelle: fasst Abs 1 bis 3 zusammen. -/
def klageRechtzeitig534 (k : Fristkalender) (l : Lesart534) (a : Anfang534) (rechtskraft einbringung : Tag) : Ausgang :=
  match zehnJahresgrenze534 k a rechtskraft einbringung with
  | .ausgeschlossen => .ausgeschlossen
  | .offen =>
    match klageRechtzeitigNachAbs1und2 k l a einbringung with
    | .ausgeschlossen => .ausgeschlossen
    | _ => .offen
  | _ => klageRechtzeitigNachAbs1und2 k l a einbringung

/-! ## Klage bei einem höheren Gericht (§ 535) -/

/-- **§ 535:** Wird die Klage nicht bei dem Gericht erhoben, das im früheren Verfahren in erster Instanz erkannt hat, sondern bei einem höheren Gericht, das nach den für das Verfahren vor ihm geltenden Bestimmungen die Hauptsache spruchreif zu machen vermag, so sind für die mündliche Verhandlung, die Beweisführung, die Mitteilung der Entscheidung an die erste Instanz und die Anfechtbarkeit der Entscheidung die Bestimmungen maßgebend, die für das höhere Gericht als Rechtsmittelinstanz maßgebend wären: `besteht` bei beiden Voraussetzungen (Klage beim höheren Gericht und dieses kann die Hauptsache spruchreif machen), sonst ‚nicht geregelt‘, `offen` bei offener Wertung; die vier Gegenstände sind alle gleich geregelt.
    * @key p535/t1 -/
def vorschriftenDesRechtsmittelgerichts535 (klageBeiHoeheremGericht : Bool) (kannHauptsacheSpruchreifMachen : Wertung) : Ausgang :=
  if klageBeiHoeheremGericht then folgeWenn kannHauptsacheSpruchreifMachen else .nichtGeregelt

/-- Gegen die Zurückweisung einer beim Gericht zweiter Instanz eingebrachten Wiederaufnahmsklage ist der Rekurs an den Obersten Gerichtshof zulässig (OGH RS0044597, RS0044587; Entscheidung des Berufungsgerichts über eine bei ihm erhobene Klage in erster Instanz): `besteht`, wenn die Klage beim Gericht zweiter Instanz in erster Instanz erledigt wurde; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 535. -/
def rekursAnOghGegenZurueckweisung535 (zurueckweisungDurchBerufungsgerichtAlsErsteInstanz : Bool) : Ausgang :=
  if zurueckweisungDurchBerufungsgerichtAlsErsteInstanz then .besteht else .nichtGeregelt

/-- Das Urteil des Berufungsgerichts über eine bei ihm unmittelbar eingebrachte Klage ist nur mit Revision bekämpfbar; die Grenzen der Revisionszulässigkeit des § 502 Abs 3 bis 5 sind nicht anzuwenden, weil keine bestätigende Entscheidung vorliegen kann (OGH RS0044932, RS0042757): `ausgeschlossen` ist die Anwendung dieser Grenzen.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 535. -/
def grenzenAbs3bis5Anwendbar535 (urteilUeberBeimBerufungsgerichtErhobeneKlage : Bool) : Ausgang :=
  if urteilUeberBeimBerufungsgerichtErhobeneKlage then .ausgeschlossen else .nichtGeregelt

/-- Die Rekursbeschränkungen der §§ 519 und 528 ZPO gelten für Beschlüsse des höheren Gerichts im Wiederaufnahmsverfahren (OGH RS0043965, RS0044316), so der Ausschluss des Obersten Gerichtshofs in Angelegenheiten der Verfahrenshilfe und im Wiederaufnahmeverfahren über eine Besitzstörungsklage (RS0044544): `besteht`, wenn die Klage beim höheren Gericht zu Recht erhoben wurde; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 535. -/
def rekursbeschraenkungenGelten535 (klageBeimHoherenGerichtZuRechtErhoben : Bool) : Ausgang :=
  if klageBeimHoherenGerichtZuRechtErhoben then .besteht else .nichtGeregelt

/-! ## Inhalt der Klage (§ 536) -/

/-- Die fünf Angaben des § 536 Z 1 bis 5, je als Wertung ohne Voreinstellung (die Angabe fehlt `nein`, ist vorhanden `ja`, unentschieden `offen`). -/
structure Klageinhalt536 where
  /-- Z 1: die Bezeichnung der angefochtenen Entscheidung. -/
  z1Entscheidung : Wertung
  /-- Z 2: die Bezeichnung des gesetzlichen Anfechtungsgrundes (Nichtigkeits-, Wiederaufnahmsgrund); deutliche Erkennbarkeit genügt nach OGH RS0044599 (Analogie, 1957). -/
  z2Anfechtungsgrund : Wertung
  /-- Z 3: die Angabe der Umstände, aus denen sich die Einhaltung der Klagefrist ergibt, und der Beweismittel. -/
  z3Frist : Wertung
  /-- Z 4: die Angabe der für die Beurteilung der Zuständigkeit wesentlichen Umstände. -/
  z4Zustaendigkeit : Wertung
  /-- Z 5: die Erklärung, inwieweit die Entscheidung beseitigt und welche andere Entscheidung in der Hauptsache beantragt wird. -/
  z5Antrag : Wertung

/-- **§ 536 Satz 1 und Z 1 bis 5:** Die Klage muss insbesondere diese fünf Angaben enthalten: eine notwendige Bedingung (fehlt eine, `ausgeschlossen`, als Mangel der Klage; sind alle vorhanden, folgt daraus allein nichts, ‚nicht geregelt‘, weil ‚insbesondere‘ nicht abschließend ist); `offen`, wenn ein Mangel nicht feststeht und eine Angabe offen ist.
    * @key p536/t1/satz1
    * @key p536/z1
    * @key p536/z2
    * @key p536/z3
    * @key p536/z4
    * @key p536/z5 -/
def klageinhaltVollstaendig536 (i : Klageinhalt536) : Ausgang :=
  notwendigeBedingung
    (Wertung.und i.z1Entscheidung
      (Wertung.und i.z2Anfechtungsgrund (Wertung.und i.z3Frist (Wertung.und i.z4Zustaendigkeit i.z5Antrag))))

/-- Ein Beispiel für die Sätze (keine Voreinstellung der Eingabe): alle fünf Angaben vorhanden. -/
def klageinhaltMuster : Klageinhalt536 :=
  { z1Entscheidung := .ja, z2Anfechtungsgrund := .ja, z3Frist := .ja, z4Zustaendigkeit := .ja, z5Antrag := .ja }

/-- Inhaltliche Mängel (sachlich unrichtige oder unschlüssige Ausführungen) sind nicht verbesserungsfähig, das Fehlen vorgeschriebenen Vorbringens schon (OGH RS0036173, zu § 84 ZPO): `ausgeschlossen` ist die Verbesserung bei einem inhaltlichen Mangel, `besteht` beim Fehlen von Vorbringen.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 536. -/
inductive Mangel536 where
  | fehlendesVorbringen
  | inhaltlicherMangel
  deriving DecidableEq, Repr

/-- Die Verbesserung der Klage bei einem Mangel (OGH RS0036173). -/
def verbesserungMoeglich536 : Mangel536 → Ausgang
  | .fehlendesVorbringen => .besteht
  | .inhaltlicherMangel => .ausgeschlossen

/-! ## Sätze -/

/-- § 531: Das Verschulden am Ausschluss des Beweises ist unerheblich, der Beweis, dessen Benützung offenbar günstiger gewesen wäre, trägt die Wiederaufnahme. -/
theorem verschulden531_unerheblich (b : Bool) (w : Wertung) :
    wiederaufnahmeAusgeschlossenerBeweise531 b w true = wiederaufnahmeAusgeschlossenerBeweise531 b w false := rfl

theorem ausgeschlossener_beweis531_beispiele :
    wiederaufnahmeAusgeschlossenerBeweise531 true .ja false = .besteht ∧
    wiederaufnahmeAusgeschlossenerBeweise531 true .nein false = .nichtGeregelt ∧
    wiederaufnahmeAusgeschlossenerBeweise531 true .offen false = .offen ∧
    wiederaufnahmeAusgeschlossenerBeweise531 false .ja false = .nichtGeregelt := by decide

/-- § 532 Abs 1 und 2: Bei Entscheidungen mehrerer Instanzen gilt Abs 1 für das höchste Gericht (hier die dritte Instanz), Abs 2 für die übrigen Klagen die erste Instanz oder die einzige betroffene höhere Entscheidung. -/
theorem zustaendigkeit532_beispiele :
    zustaendigNachAbs1 [.ersteInstanz, .berufungsgericht, .oberstesGericht] = some .oberstesGericht ∧
    zustaendigNachAbs1 [.berufungsgericht, .ersteInstanz] = some .berufungsgericht ∧
    zustaendigNachAbs1 [.ersteInstanz] = some .ersteInstanz ∧
    zustaendigNachAbs1 [] = none ∧
    zustaendigNachAbs2 [.ersteInstanz] = some .ersteInstanz ∧
    zustaendigNachAbs2 [.ersteInstanz, .berufungsgericht] = some .ersteInstanz ∧
    zustaendigNachAbs2 [.berufungsgericht] = some .berufungsgericht ∧
    zustaendigNachAbs2 [.oberstesGericht] = some .oberstesGericht ∧
    zustaendigNachAbs2 [.berufungsgericht, .oberstesGericht] = none ∧
    zustaendigNachAbs2 [] = none := by decide

/-- Nichtigkeitsklage und Klage nach § 530 Abs 1 Z 4 gehen nach Abs 1, die übrigen nach Abs 2: dieselbe Lage ergibt ein anderes Gericht. -/
theorem zustaendigesGericht532_beispiele :
    zustaendigesGericht532 .nichtigkeitsklage [.ersteInstanz, .berufungsgericht] = some .berufungsgericht ∧
    zustaendigesGericht532 .wiederaufnahmeZ4 [.ersteInstanz, .berufungsgericht] = some .berufungsgericht ∧
    zustaendigesGericht532 .wiederaufnahmeUebrigeZiffern [.ersteInstanz, .berufungsgericht] = some .ersteInstanz ∧
    zustaendigesGericht532 .wiederaufnahmeAusgeschlossenerBeweis [.berufungsgericht] = some .berufungsgericht ∧
    zustaendigesGericht532 .wiederaufnahmeAusgeschlossenerBeweis [.ersteInstanz, .berufungsgericht] = some .ersteInstanz := by decide

theorem rechtsprechung532_beispiele :
    oghZustaendig532 .endentscheidungInDerSache = .besteht ∧
    oghZustaendig532 .zurueckweisungNach508aAbs2 = .besteht ∧
    oghZustaendig532 .nurAlsUnzulaessigZurueckgewiesen = .ausgeschlossen ∧
    ueberweisungVonAmtswegen532 true = .besteht ∧ ueberweisungVonAmtswegen532 false = .nichtGeregelt ∧
    zurueckweisungWegenUnzustaendigkeit532 true = .ausgeschlossen ∧ zurueckweisungWegenUnzustaendigkeit532 false = .nichtGeregelt ∧
    heilungDurchEinlassung532 true = .ausgeschlossen ∧ heilungDurchEinlassung532 false = .nichtGeregelt := by decide

/-- Die Delegierung ist eine notwendige Bedingung: ohne abgeschlossene Vorprüfung oder ohne feststehende kontradiktorische Auseinandersetzung ausgeschlossen. -/
theorem delegierung532_beispiele :
    delegierungMoeglich532 .nein .ja = .ausgeschlossen ∧ delegierungMoeglich532 .ja .nein = .ausgeschlossen ∧
    delegierungMoeglich532 .ja .ja = .nichtGeregelt ∧ delegierungMoeglich532 .ja .offen = .offen := by decide

theorem verweisung533_beispiele :
    anwendungDerVorschriften533 false = .besteht ∧ anwendungDerVorschriften533 true = .ausgeschlossen ∧
    absoluteAnwaltspflicht533 true = .besteht ∧ absoluteAnwaltspflicht533 false = .nichtGeregelt := by decide

/-- Streitwert: Genau der Wert des Hauptprozesses ist zulässig, ein Euro mehr ohne Ausnahme ausgeschlossen. -/
theorem streitwert533_beispiele :
    streitwertHoehe533 5000 5000 .nein = .nichtGeregelt ∧
    streitwertHoehe533 5000 5001 .nein = .ausgeschlossen ∧
    streitwertHoehe533 5000 5001 .ja = .nichtGeregelt ∧
    streitwertHoehe533 5000 5001 .offen = .offen ∧
    streitwertHoehe533 5000 4999 .nein = .nichtGeregelt := by decide

/-- § 534: Beginn je Grund. Z 1: Die Kenntnis vor der Rechtskraft zählt von der Rechtskraft, danach von der Kenntnis; Z 2 ebenso mit der Zustellung; Z 4: Wortlaut gegen Rechtsprechung (Zustellung nach dem Imstandesein). -/
theorem beginn534_beispiele :
    fristbeginn534 .wortlaut (.z1Ausschliessungsgrund (tagNr 2026 3 1) (tagNr 2026 4 1)) = tagNr 2026 4 1 ∧
    fristbeginn534 .wortlaut (.z1Ausschliessungsgrund (tagNr 2026 5 1) (tagNr 2026 4 1)) = tagNr 2026 5 1 ∧
    fristbeginn534 .wortlaut (.z1Ausschliessungsgrund (tagNr 2026 4 1) (tagNr 2026 4 1)) = tagNr 2026 4 1 ∧
    fristbeginn534 .wortlaut (.z2Vertretung (tagNr 2026 3 1) (tagNr 2026 4 1)) = tagNr 2026 4 1 ∧
    fristbeginn534 .wortlaut (.z2Vertretung (tagNr 2026 5 1) (tagNr 2026 4 1)) = tagNr 2026 5 1 ∧
    fristbeginn534 .wortlaut (.z3Strafentscheidung (tagNr 2026 6 1)) = tagNr 2026 6 1 ∧
    fristbeginn534 .wortlaut (.z5AusgeschlossenerBeweis (tagNr 2026 7 1)) = tagNr 2026 7 1 ∧
    fristbeginn534 .wortlaut (.z4NeueUmstaende (tagNr 2026 2 1) (tagNr 2026 3 1)) = tagNr 2026 2 1 ∧
    fristbeginn534 .rechtsprechung (.z4NeueUmstaende (tagNr 2026 2 1) (tagNr 2026 3 1)) = tagNr 2026 3 1 ∧
    fristbeginn534 .rechtsprechung (.z4NeueUmstaende (tagNr 2026 4 1) (tagNr 2026 3 1)) = tagNr 2026 4 1 := by decide

/-- Der Unterschied der Lesarten in Z 4: Imstande am 1. 2. 2026, Zustellung am 1. 3. 2026: nach dem Wortlaut ist die Klage am 1. 3. 2026 verspätet (Fristende 1. 3. 2026 ist ein Sonntag, also 2. 3. 2026), nach der Rechtsprechung rechtzeitig. -/
theorem lesarten534_z4 :
    klageRechtzeitigNachAbs1und2 kalender2026 .wortlaut (.z4NeueUmstaende (tagNr 2026 2 1) (tagNr 2026 3 1)) (tagNr 2026 3 20) = .ausgeschlossen ∧
    klageRechtzeitigNachAbs1und2 kalender2026 .rechtsprechung (.z4NeueUmstaende (tagNr 2026 2 1) (tagNr 2026 3 1)) (tagNr 2026 3 20) = .besteht := by decide

/-- Vierwochenfrist: Beginn am 2. 11. 2026 (Montag), 28 Tage später ist der 30. 11. 2026 (Montag): Ende am 30. 11., der 1. 12. ist verspätet. Beginn am 20. 11. 2026: 28 Tage später ist Freitag, 18. 12. 2026. Beginn am 27. 11. 2026: das rechnerische Ende, Freitag, 25. 12. (Feiertag), rückt auf Montag, 28. 12. 2026 (26. 12. Feiertag und Samstag, 27. 12. Sonntag). -/
theorem klagefrist534_beispiele :
    klagefristEnde534 kalender2026 .wortlaut (.z3Strafentscheidung (tagNr 2026 11 2)) = tagNr 2026 11 30 ∧
    klagefristEnde534 kalender2026 .wortlaut (.z3Strafentscheidung (tagNr 2026 11 20)) = tagNr 2026 12 18 ∧
    klagefristEnde534 kalender2026 .wortlaut (.z3Strafentscheidung (tagNr 2026 11 27)) = tagNr 2026 12 28 ∧
    klageRechtzeitigNachAbs1und2 kalender2026 .wortlaut (.z3Strafentscheidung (tagNr 2026 11 2)) (tagNr 2026 11 30) = .besteht ∧
    klageRechtzeitigNachAbs1und2 kalender2026 .wortlaut (.z3Strafentscheidung (tagNr 2026 11 2)) (tagNr 2026 12 1) = .ausgeschlossen ∧
    klageRechtzeitigNachAbs1und2 kalender2026 .wortlaut (.z3Strafentscheidung (tagNr 2026 11 2)) (tagNr 2026 11 2) = .besteht ∧
    klageRechtzeitigNachAbs1und2 kalender2026 .wortlaut (.z3Strafentscheidung (tagNr 2026 11 2)) (tagNr 2026 11 1) = .nichtGeregelt ∧
    klageRechtzeitigNachAbs1und2 kalender2026 .wortlaut (.z3Strafentscheidung (tagNr 2026 11 27)) (tagNr 2026 12 28) = .besteht ∧
    klageRechtzeitigNachAbs1und2 kalender2026 .wortlaut (.z3Strafentscheidung (tagNr 2026 11 27)) (tagNr 2026 12 29) = .ausgeschlossen := by decide

/-- Zehnjahresgrenze: Rechtskraft am 1. 3. 2010: rechnerisches Ende Sonntag, 1. 3. 2020, vor dem Inkrafttreten des 1. COVID-19-JuBG, verschoben nach § 126 Abs 2 ZPO auf den 2. 3.: am 1. 3. nicht
    ausgeschlossen, am 2. 3. offen, am 3. 3. ausgeschlossen. Rechtskraft am 1. 3. 2016: Die Grenze läuft im Frühjahr 2020, die 40 Tage vom 22. März bis 30. April 2020 sind nicht eingerechnet (§ 2
    1. COVID-19-JuBG), aber offen ist, ob sie eine Zehnjahresfrist hemmt (4 Ob 199/22a Rz 22): vom 2. 3. bis 10. 4. 2026 `offen`, ab 11. 4. ausgeschlossen. Für Z 2 gilt die Grenze nicht. -/
theorem zehnJahre534_beispiele :
    zehnJahresgrenze534 kalender2026 (.z3Strafentscheidung (tagNr 2010 3 1)) (tagNr 2010 3 1) (tagNr 2020 3 1) = .nichtGeregelt ∧
    zehnJahresgrenze534 kalender2026 (.z3Strafentscheidung (tagNr 2010 3 1)) (tagNr 2010 3 1) (tagNr 2020 3 2) = .offen ∧
    zehnJahresgrenze534 kalender2026 (.z3Strafentscheidung (tagNr 2010 3 1)) (tagNr 2010 3 1) (tagNr 2020 3 3) = .ausgeschlossen ∧
    zehnJahresgrenze534 kalender2026 (.z3Strafentscheidung (tagNr 2016 3 1)) (tagNr 2016 3 1) (tagNr 2026 3 1) = .nichtGeregelt ∧
    zehnJahresgrenze534 kalender2026 (.z3Strafentscheidung (tagNr 2016 3 1)) (tagNr 2016 3 1) (tagNr 2026 3 2) = .offen ∧
    zehnJahresgrenze534 kalender2026 (.z3Strafentscheidung (tagNr 2016 3 1)) (tagNr 2016 3 1) (tagNr 2026 4 10) = .offen ∧
    zehnJahresgrenze534 kalender2026 (.z3Strafentscheidung (tagNr 2016 3 1)) (tagNr 2016 3 1) (tagNr 2026 4 11) = .ausgeschlossen ∧
    zehnJahresgrenze534 kalender2026 (.z2Vertretung (tagNr 2026 3 3) (tagNr 2016 3 1)) (tagNr 2016 3 1) (tagNr 2026 4 11) = .nichtGeregelt := by decide

/-- Zusammen: Eine innerhalb der Vierwochenfrist erhobene Klage ist nach der Zehnjahresgrenze ausgeschlossen (Grenze schlägt), im Fall der Z 2 nicht; ist die Grenze offen, ist die verspätete Klage trotzdem ausgeschlossen und die rechtzeitige offen. -/
theorem zusammen534_beispiele :
    klageRechtzeitig534 kalender2026 .wortlaut (.z3Strafentscheidung (tagNr 2026 3 3)) (tagNr 2010 3 1) (tagNr 2026 3 3) = .ausgeschlossen ∧
    klageRechtzeitig534 kalender2026 .wortlaut (.z2Vertretung (tagNr 2026 3 3) (tagNr 2016 3 1)) (tagNr 2016 3 1) (tagNr 2026 3 3) = .besteht ∧
    klageRechtzeitig534 kalender2026 .wortlaut (.z3Strafentscheidung (tagNr 2020 2 10)) (tagNr 2010 3 1) (tagNr 2020 3 2) = .offen ∧
    klageRechtzeitig534 kalender2026 .wortlaut (.z3Strafentscheidung (tagNr 2025 1 2)) (tagNr 2016 3 1) (tagNr 2026 3 2) = .ausgeschlossen ∧
    klageRechtzeitig534 kalender2026 .wortlaut (.z3Strafentscheidung (tagNr 2026 1 5)) (tagNr 2025 1 1) (tagNr 2026 1 20) = .besteht := by decide

theorem hoeheresGericht535_beispiele :
    vorschriftenDesRechtsmittelgerichts535 true .ja = .besteht ∧
    vorschriftenDesRechtsmittelgerichts535 true .nein = .nichtGeregelt ∧
    vorschriftenDesRechtsmittelgerichts535 true .offen = .offen ∧
    vorschriftenDesRechtsmittelgerichts535 false .ja = .nichtGeregelt ∧
    rekursAnOghGegenZurueckweisung535 true = .besteht ∧ rekursAnOghGegenZurueckweisung535 false = .nichtGeregelt ∧
    grenzenAbs3bis5Anwendbar535 true = .ausgeschlossen ∧ grenzenAbs3bis5Anwendbar535 false = .nichtGeregelt ∧
    rekursbeschraenkungenGelten535 true = .besteht ∧ rekursbeschraenkungenGelten535 false = .nichtGeregelt := by decide

/-- § 536: Fehlt eine einzelne Angabe, ist die Klage mangelhaft (`ausgeschlossen`); sind alle vorhanden, ‚nicht geregelt‘; jede einzelne Ziffer wird geprüft. -/
theorem klageinhalt536_beispiele :
    klageinhaltVollstaendig536 klageinhaltMuster = .nichtGeregelt ∧
    klageinhaltVollstaendig536 { klageinhaltMuster with z1Entscheidung := .nein } = .ausgeschlossen ∧
    klageinhaltVollstaendig536 { klageinhaltMuster with z2Anfechtungsgrund := .nein } = .ausgeschlossen ∧
    klageinhaltVollstaendig536 { klageinhaltMuster with z3Frist := .nein } = .ausgeschlossen ∧
    klageinhaltVollstaendig536 { klageinhaltMuster with z4Zustaendigkeit := .nein } = .ausgeschlossen ∧
    klageinhaltVollstaendig536 { klageinhaltMuster with z5Antrag := .nein } = .ausgeschlossen ∧
    klageinhaltVollstaendig536 { klageinhaltMuster with z3Frist := .offen } = .offen ∧
    klageinhaltVollstaendig536 { klageinhaltMuster with z3Frist := .offen, z1Entscheidung := .nein } = .ausgeschlossen := by decide

theorem verbesserung536_beispiele :
    verbesserungMoeglich536 .fehlendesVorbringen = .besteht ∧ verbesserungMoeglich536 .inhaltlicherMangel = .ausgeschlossen := by decide

/-- Frühjahr 2020, Grenztage: Beginn 2. März (40 Tage länger, 11. Mai), Beginn 22. Februar (rechnerisches Ende Samstag, 21. März: zwischen 23. März und dem verlängerten Ende `offen`); Zehnjahresgrenze mit Ende am 21. März 2020. -/
example :
    klageRechtzeitigNachAbs1und2 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .wortlaut (.z3Strafentscheidung (AustrianLawLean.AVG.Fristen.tagNr 2020 3 2)) (AustrianLawLean.AVG.Fristen.tagNr 2020 5 11) = .besteht ∧
    klageRechtzeitigNachAbs1und2 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .wortlaut (.z3Strafentscheidung (AustrianLawLean.AVG.Fristen.tagNr 2020 3 2)) (AustrianLawLean.AVG.Fristen.tagNr 2020 5 12) = .ausgeschlossen ∧
    klageRechtzeitigNachAbs1und2 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .wortlaut (.z3Strafentscheidung (AustrianLawLean.AVG.Fristen.tagNr 2020 2 22)) (AustrianLawLean.AVG.Fristen.tagNr 2020 3 23) = .besteht ∧
    klageRechtzeitigNachAbs1und2 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .wortlaut (.z3Strafentscheidung (AustrianLawLean.AVG.Fristen.tagNr 2020 2 22)) (AustrianLawLean.AVG.Fristen.tagNr 2020 4 1) = .offen ∧
    klageRechtzeitigNachAbs1und2 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .wortlaut (.z3Strafentscheidung (AustrianLawLean.AVG.Fristen.tagNr 2020 2 22)) (AustrianLawLean.AVG.Fristen.tagNr 2020 4 30) = .offen ∧
    klageRechtzeitigNachAbs1und2 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .wortlaut (.z3Strafentscheidung (AustrianLawLean.AVG.Fristen.tagNr 2020 2 22)) (AustrianLawLean.AVG.Fristen.tagNr 2020 5 4) = .ausgeschlossen ∧
    zehnJahresgrenze534 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (.z3Strafentscheidung (AustrianLawLean.AVG.Fristen.tagNr 2010 3 21)) (AustrianLawLean.AVG.Fristen.tagNr 2010 3 21) (AustrianLawLean.AVG.Fristen.tagNr 2020 3 21) = .nichtGeregelt ∧
    zehnJahresgrenze534 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (.z3Strafentscheidung (AustrianLawLean.AVG.Fristen.tagNr 2010 3 21)) (AustrianLawLean.AVG.Fristen.tagNr 2010 3 21) (AustrianLawLean.AVG.Fristen.tagNr 2020 4 30) = .offen ∧
    zehnJahresgrenze534 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (.z3Strafentscheidung (AustrianLawLean.AVG.Fristen.tagNr 2010 3 21)) (AustrianLawLean.AVG.Fristen.tagNr 2010 3 21) (AustrianLawLean.AVG.Fristen.tagNr 2020 5 1) = .ausgeschlossen := by decide +kernel

/-- Frühjahr 2020: rechnerisches Ende am 22. März (Beginn 23. Februar, beide Lesarten länger) und am 20. März (Beginn 21. Februar, vor dem Inkrafttreten abgelaufen). -/
example :
    klageRechtzeitigNachAbs1und2 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .wortlaut (.z3Strafentscheidung (AustrianLawLean.AVG.Fristen.tagNr 2020 2 23)) (AustrianLawLean.AVG.Fristen.tagNr 2020 4 30) = .besteht ∧
    klageRechtzeitigNachAbs1und2 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .wortlaut (.z3Strafentscheidung (AustrianLawLean.AVG.Fristen.tagNr 2020 2 21)) (AustrianLawLean.AVG.Fristen.tagNr 2020 4 1) = .ausgeschlossen := by decide +kernel

end AustrianLawLean.ZPO.Wiederaufnahmsklage532