import AustrianLawLean.StPO.HauptverfahrenBezirksgericht
import AustrianLawLean.StPO.EinspruchAnklageschrift
import AustrianLawLean.StPO.EinspruchBezirksgericht
import AustrianLawLean.StPO.UnzustaendigkeitAusdehnung
import AustrianLawLean.StPO.Verteidiger

/-!
# Verfahren vor dem Landesgericht als Einzelrichter (§§ 483, 484, 485, 488, 490 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 483 (`NOR40093583`), § 484 (`NOR40093584`), § 485 (`NOR40189478`), § 488 (`NOR40106022`), § 490 (`NOR40138173`).

Das Modul rechnet, **was der Strafantrag vor dem Einzelrichter enthalten und wie er zugestellt werden muss** (§ 484), **wie der Einzelrichter den Strafantrag vor der Anordnung der Hauptverhandlung erledigt** (§ 485 Abs 1: Vorgehen nach § 450, Zurückweisung, Zurückweisung mit Einstellung, Anordnung der Hauptverhandlung; Abs 1a: aufschiebende Wirkung der Beschwerde der Staatsanwaltschaft; Abs 2: Dreimonatsfrist des Anklägers bei sonstigem Verlust des Verfolgungsrechts), **welche Bestimmungen im Hauptverfahren vor dem Einzelrichter gelten** (§ 488: Verweisung auf das Schöffenverfahren, Aufgaben des Einzelrichters, Selbstverteidigung, Unzuständigkeitsurteil) und **wer über die Wiederaufnahme entscheidet** (§ 490). § 483 ist aufgehoben. Brücken: Die Angaben des Strafantrags rechnen über `HauptverfahrenBezirksgericht.fehlendeAngabenImStrafantrag` (`strafantrag_vollstaendig_gdw`); die Zustellung an den Verhafteten wie § 213 Abs 3 über `EinspruchAnklageschrift.sogleichAuszufolgen` (`sinngemaess_wie_213`); die Gründe der Zurückweisung über `EinspruchAnklageschrift.Einspruchslage` und `EinspruchAnklageschrift.z2Verdacht`; der Unzuständigkeitsausspruch (Z 1) über `HauptverfahrenBezirksgericht.unzustaendigkeitsausspruch`; die Dreimonatsfrist über `UnzustaendigkeitAusdehnung.dreimonatsfristEnde` und `UnzustaendigkeitAusdehnung.verlustDesVerfolgungsrechts`; der Verteidigerzwang über `Verteidiger.notwendigeVerteidigung` (`verteidigerzwang_grenze`); die Verweisungen des § 488 Abs 1 und Abs 2 wie § 447 und § 457 (`schoeffenvorschrift_wie_447`, `selbstwahrnehmung_wie_457`).

Zitate:
* **§ 483 StPO:**
  * § 483 (aufgehoben): ‚(Anm.: aufgehoben durch BGBl. I Nr. 93/2007)‘
* **§ 484 StPO:**
  * § 484 Satz 1: „Der Strafantrag (§ 210 Abs. 1) hat die im § 211 Abs. 1 angeführten Angaben zu enthalten und jene Beweise zu bezeichnen, deren Aufnahme in der Hauptverhandlung beantragt wird.“
  * § 484 Satz 2: „Das Gericht hat den Strafantrag dem Angeklagten, gegebenenfalls samt einer Rechtsbelehrung gemäß § 50, insbesondere der Information, ob ein Fall notwendiger Verteidigung gegeben ist, unverzüglich zuzustellen.“
  * § 484 Satz 3: „§ 213 Abs. 3 gilt sinngemäß.“
* **§ 485 StPO:**
  * § 485 Abs 1 Satz 1: „Das Gericht hat den Strafantrag vor Anordnung der Hauptverhandlung zu prüfen und“
  * § 485 Abs 1 Z 1: „im Fall seiner örtlichen oder sachlichen Unzuständigkeit gemäß § 450 vorzugehen;“
  * § 485 Abs 1 Z 2: „in den Fällen des § 212 Z 3, 4 und 8 den Strafantrag mit Beschluss zurückzuweisen;“
  * § 485 Abs 1 Z 3: „in den Fällen des § 212 Z 1, 2 und 7 den Strafantrag mit Beschluss zurückzuweisen und das Verfahren einzustellen;“
  * § 485 Abs 1 Z 4: „im Übrigen jedoch die Hauptverhandlung nach den für das Verfahren vor dem Landesgericht als Schöffengericht geltenden Bestimmungen anzuordnen.“
  * § 485 Abs 1a: „Die Beschwerde der Staatsanwaltschaft gegen einen Beschluss nach Abs. 1 Z 1 oder Z 2 hat aufschiebende Wirkung.“
  * § 485 Abs 2: „Sobald ein Beschluss gemäß Abs. 1 Z 1 oder 2 rechtswirksam geworden ist, hat der Ankläger binnen dreier Monate bei sonstigem Verlust des Verfolgungsrechts die für die Fortführung des Verfahrens erforderlichen Anträge oder Anordnungen zu stellen.“
* **§ 488 StPO:**
  * § 488 Abs 1 Satz 1: „Für das Hauptverfahren vor dem Landesgericht als Einzelrichter und für Rechtsmittel gegen dessen Urteile gelten die Bestimmungen für das Verfahren vor dem Landesgericht als Schöffengericht, soweit im Folgenden nichts anderes bestimmt wird.“
  * § 488 Abs 1 Satz 2: „Der Einzelrichter erfüllt die Aufgaben des Vorsitzenden und des Schöffengerichts.“
  * § 488 Abs 2: „Hat der Angeklagte keinen Verteidiger, so nimmt er dessen Rechte im Hauptverfahren selbst wahr.“
  * § 488 Abs 3 Satz 1: „Ist das Landesgericht als Einzelrichter der Ansicht, dass das Landesgericht als Schöffen- oder Geschworenengericht zuständig ist, so hat es, nachdem die Beteiligten des Verfahrens zu den geänderten Umständen angehört wurden, mit Urteil seine Unzuständigkeit auszusprechen.“
  * § 488 Abs 3 Satz 2: „Sobald dieses Urteil rechtskräftig wurde, hat der Ankläger die zur Fortführung des Verfahrens erforderlichen Anträge zu stellen.“
* **§ 490 StPO:**
  * § 490 Satz 1: „Für die Wiederaufnahme und die Erneuerung des Strafverfahrens sowie für die Wiedereinsetzung in den vorigen Stand gelten die im 16. Hauptstück enthaltenen Bestimmungen.“
  * § 490 Satz 2: „In den Fällen der §§ 352 bis 356 entscheidet das Landesgericht als Einzelrichter über die Bewilligung der Wiederaufnahme.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph, RIS-Pause 1 s). Treffer: § 483: 5 (gelesen: 5), § 484: 4 (gelesen: 4), § 485: 31 (gelesen: 10), § 488: 17 (gelesen: 10), § 490: 4 (gelesen: 4). **Die weiteren Treffer zu § 485 (21) und § 488 (7) sind nicht gelesen.** Nicht abgefragt: VwGH und VfGH.
* §§ 450 und 485, OGH **RS0132703** (`ECLI:AT:OGH0002:2019:RS0132703`, 11Os78/19h (11Os86/19k); 13Os49/21m (13Os50/21h); 15Os96/21p; 14Os36/23k (14Os37/23g); 14Os95/23m; 12Os49/25k; 2025-06-11): »Nach Eintritt der - durch die Anordnung der Hauptverhandlung (§§ 450, 485 Abs 1 StPO; RIS-Justiz RS0132157) zum Ausdruck gebrachten - Rechtswirksamkeit des Strafantrags kommt ein beschlussförmiger Ausspruch der sachlichen Unzuständigkeit (§ 450 erster Satz StPO; § 485 Abs 1 Z 1 StPO) nicht mehr in Betracht.« Gerechnet in `erledigungNach485` (Z 1 nach der Anordnung der Hauptverhandlung ausgeschlossen, über `HauptverfahrenBezirksgericht.unzustaendigkeitsausspruch`).
* § 485, OGH **RS0129801** (`ECLI:AT:OGH0002:2014:RS0129801`, 12Ns77/14s; 14Ns14/17w; 14Ns27/17g; 1Ns55/17b; 11Os159/17t; 12Os34/23a; 14Ns84/23y; 11Ns57/24g; 11Ns34/24z; 14Ns59/24y; 12Ns76/24h; 14Ns30/25k; 12Ns58/25p; 15Ns58/26m; 2026-10-06): »Bezweifelt der Einzelrichter des Bezirksgerichts seine örtliche Zuständigkeit, so hat er mangels einer § 485 Abs 1 Z 1 StPO vergleichbaren Vorschrift seine Zuständigkeit nicht mittels anfechtbarem Beschluss abzulehnen, sondern das Verfahren in jeder Lage an das seiner Ansicht nach örtlich zuständige Gericht zu überweisen.« Gerechnet in `vorgehenBeiOertlicherUnzustaendigkeit` (der Einzelrichter des Bezirksgerichts überweist, ein anfechtbarer Beschluss ist ausgeschlossen).
* § 485, OGH **RS0129436** (`ECLI:AT:OGH0002:2014:RS0129436`, 15Os123/13x (15Os124/13v); 15Os124/23h; 2023-12-14): »Die Kostenersatzpflicht nach § 390 Abs 1 zweiter Satz StPO ist in der das Verfahren für die Instanz erliegenden Entscheidung aufzutragen. Dieser Auftrag ist daher notwendigerweise Bestandteil eines Einstellungsbeschlusses gemäß § 485 Abs 1 Z 3 StPO (hier: iVm § 41 Abs 5 MedienG) und nicht mit gesondertem Beschluss auszusprechen.« Gerechnet in `kostenersatzAuftrag` (der Kostenauftrag gehört in den Einstellungsbeschluss nach Z 3, nicht in einen gesonderten Beschluss).
* § 485, OGH **RS0133843** (`ECLI:AT:OGH0002:2021:RS0133843`, 11Os137/21p; 14Os135/25x (14Os137/25s); 2026-01-13): »Die analoge Anwendung des § 43 Abs 2 StPO auf einen Richter, der in derselben Sache einen (später vom Oberlandesgericht aufgehobenen) Beschluss nach § 485 Abs 1 Z 3 StPO gefasst hat, ist mangels planwidriger Unvollständigkeit der Normen über die Ausschließung ausgeschlossen.« Gerechnet in `ausschliessungNachParagraph43Abs2Analog` (keine analoge Ausschließung des Richters, der den später aufgehobenen Beschluss nach Z 3 gefasst hat).
* § 484, OLG Linz **RL0000140** (`ECLI:AT:OLG0459:2013:RL0000140`, 9Bs314/13k; 2013-12-04): »Da Anträge auf Einstellung des Verfahrens (§ 108 StPO) nach dem Einbringen der Anklage (Anklageschrift, Strafantrag) nicht mehr zulässig sind und bereits eingebrachte, bis dahin unerledigte Anträge gegenstandslos werden, ist nach Einbringen der Anklage über davor eingebrachte Einstellungsanträge nicht mehr zu entscheiden und danach eingebrachte sind als unzulässig zurückzuweisen. Daran ändert auch eine danach erfolgte Zurückweisung des Strafantrages nach § 485 StPO nichts.« Gerechnet in `einstellungsantragNachAnklage` (Anträge auf Einstellung nach § 108 nach dem Einbringen des Strafantrags: bereits eingebrachte gegenstandslos, später eingebrachte unzulässig).
* § 484, OGH **RS0097745** (`ECLI:AT:OGH0002:1992:RS0097745`, 12Os51/92; 13Os37/98; 13Os137/99; 13Os9/01; 14Os42/04; 15Os164/07t; 2008-01-21): »Die Anklage (Strafantrag) umfasst nur strafbares Verhalten bis zum Zeitpunkt der Anklageerhebung (Antragstellung). Künftige präsumtive Deliktsakte können nicht Gegenstand der Anklage sein.« Gerechnet in `gegenstandDerAnklage` (der Strafantrag umfasst nur Verhalten bis zur Antragstellung).
* § 488, OGH **RS0098800** (`ECLI:AT:OGH0002:1990:RS0098800`, 12Os46/90; 11Os112/12y (11Os130/12w); 12Os123/13z; 12Os142/13v; 12Os121/15h; 13Os49/21m (13Os50/21h); 2021-07-14): »Die einschlägigen Bestimmungen der Strafprozessordnung über das Unzuständigkeitsurteil (§§ 261 und 488 Z 6 StPO) und seine Bekämpfung (§ 281 Abs 1 Z 6 (mit darin enthaltener Zitierung des § 261), § 489 Abs 1; § 468 Abs 1 Z 4; § 475 Abs 3 StPO) zeigen, dass ein derartiges Formalurteil allein für den Ausspruch der Kompetenz eines Gerichtes höherer Organisationsstufe vorgesehen ist und daraus auf das Anklageprinzip zurückgehende Handlungspflichten des Anklägers erwachsen. Für andere gerichtliche Unzuständigkeitsentscheidungen kann die Urteilsform und die genannte Rechtsmittelregelung auch im Wege der Analogie nicht in Anspruch genommen werden, weil es an der Gleichartigkeit des Entscheidungsgegenstandes fehlt (hiezu RZ 1958,120 und RZ 1958,121).« Gerechnet in `unzustaendigkeitsentscheidungAlsUrteil` (die Urteilsform ist allein dem Ausspruch der Zuständigkeit eines Gerichts höherer Organisationsstufe vorbehalten).
* § 488, OGH **RS0098131** (`ECLI:AT:OGH0002:1992:RS0098131`, 11Os117/92; 11Os122/97; 11Os144/02; 14Os173/10p; 13Os71/14m; 13Os3/22y; 14Os78/25i (14Os79/25m; 14Os80/25h); 2025-07-24): »Ob gemäß dem § 41 Abs 4 StPO für die Hauptverhandlung vor dem Einzelrichter Verteidigerzwang besteht, hängt ausschließlich davon ab, ob die vom Anklagevorwurf umfaßte Tat mit mehr als dreijähriger Freiheitsstrafe bedroht ist. Ist dies der Fall, so bewirkt das Unterlassen der Zuziehung eines Verteidigers in der Hauptverhandlung auch dann absolute Urteilsnichtigkeit nach § 281 Abs 1 Z 1 a StPO, wenn der Schuldspruch schließlich nur wegen einer Tat erging, die nicht mit einer drei Jahre übersteigenden Freiheitsstrafe bedroht ist.« Gerechnet in `verteidigerzwang` und `nichtigkeitWegenFehlendemVerteidiger` (Rechtssatz zu § 41 Abs 4 in früherer Fassung, jetzt § 61 Abs 1 Z 5; ‚ausschließlich‘ nicht übernommen, Spannung unten).
* § 488, OGH **RS0098140** (`ECLI:AT:OGH0002:1990:RS0098140`, 13Os131/90; 12Os174/96; 11Os122/97; 11Os144/02; 2002-11-12): »Solange die dem Beschuldigten im (unverändert gebliebenen) Strafantrag (§ 483 StPO) zur Last gelegte Tat die Voraussetzungen des § 41 Abs 4 StPO erfüllt, besteht auch Verteidigerzwang. Daß die Strafdrohung allenfalls zB gemäß §§ 290 Abs 2, 293 StPO nicht (einmal bis zu drei Jahren) ausgeschöpft werden darf, ist dabei unentscheidend.« Gerechnet in `verteidigerzwang` (die Strafdrohung des Anklagevorwurfs entscheidet, auch wenn sie nicht ausgeschöpft werden darf; Rechtssatz zur früheren Fassung, wie RS0098131).
* § 490, OGH **RS0127711** (`ECLI:AT:OGH0002:2012:RS0127711`, 15Os27/12b; 2012-03-28): »Über einen Antrag auf Wiederaufnahme des Verfahrens entscheidet im Verfahren vor dem Einzelrichter des Landesgerichts der Einzelrichter.« Gerechnet in `gerichtFuerDieBewilligung490` (über den Antrag auf Wiederaufnahme entscheidet im Verfahren vor dem Einzelrichter des Landesgerichts der Einzelrichter).

Gelesen und nicht übernommen:
* **§ 483 (aufgehoben):** RS0096367 (Vernehmung im vereinfachten Verfahren), RS0098072 (rechtskräftige Anklageschrift als Strafantrag), RS0101913 und RS0101909 (Zulässigkeit des vereinfachten Verfahrens nach dem Strafgesetz von 1945), RS0098030 (Verteidiger im vereinfachten Verfahren): alle zu § 483 in früherer Fassung (‚vereinfachtes Verfahren‘, früheres Strafgesetz); der Paragraph ist aufgehoben (Anm.: aufgehoben durch BGBl. I Nr. 93/2007), eine Rechenregel gibt es nicht.
* **§ 484:** RS0097639 (Abweisung des Haftantrags als Ablehnung nach § 179 Abs 5, Beschwerde an den ‚Gerichtshof zweiter Instanz‘: Haftrecht in früherer Gliederung, gerechnet in den Modulen zur Haft), RS0108341 (Tätigkeit des Untersuchungsrichters nach Schließung der Voruntersuchung: Einrichtung der früheren Fassung).
* **§ 485:** RS0131309 (Bezugspunkt der Zuständigkeitsprüfung ist der Prozessgegenstand; die Subsumtion nimmt der Einzelrichter selbst vor: Grundsatz der Zuständigkeit, gerechnet im Modul `SachlicheZustaendigkeit`), RS0125311 (Kompetenzkonflikt nach § 38 nur mittelbar: Zuständigkeitsstreit, keine Bedingung des § 485), RS0123445 (Abtretung zur Verbindung nur im gleichen Verfahrensstadium: zu § 38 und § 28), RS0132698 (kein Anspruch aus Art 6 und Art 13 MRK auf Entscheidung ohne Hauptverhandlung: Aussage ohne Bedingung, ein Modell mit festem Ergebnis wäre keines), RL0000214 (Ansteckungsgefahr bei COVID-19: Einzelfall), RL0000193 (Verfolgungshandlung innerhalb der Dreimonatsfrist: Einzelfall zu § 261 Abs 1 und § 91 Abs 2).
* **§ 488:** RS0127071 (gekürzte Urteilsausfertigung bei vorbeugender Maßnahme mit Freiheitsentziehung unzulässig: Modul zur Ausfertigung des Urteils, § 270 Abs 4), RS0098099 (Austausch des Strafantrags gegen eine Anklageschrift nach Anordnung der Hauptverhandlung, ‚§ 488 Z 8‘ in früherer Gliederung), RS0130180 (Haftbeschlüsse nach einem Unzuständigkeitsurteil gelten für die restliche Dauer der Fristen des § 175 Abs 2: Haftrecht), RS0100290 (Verfahrenserneuerung bei fehlendem Geständnis nach § 458 Abs 2 in früherer Fassung), RS0115825 (Zuständigkeit der Ratskammer: Einrichtung der früheren Fassung), RS0111477 (Beweisergänzung nach ‚§ 488 Z 2‘ in früherer Gliederung), RS0096367 (wie zu § 483).
* **§ 490:** RS0067950 (Mediengesetz, Ratskammer, ‚§ 490 Abs 3‘ in früherer Fassung), RS0101827 (‚§ 490 Abs 2‘ in früherer Fassung: Zuständigkeit des Einzelrichters für den Widerruf nach § 495; der geltende § 490 hat keinen Abs 2, das Modul `WiderrufBedingteNachsicht` rechnet die Zuständigkeit nach § 495 selbst), RS0101086 (Voruntersuchung nach bewilligter Wiederaufnahme: Einrichtung der früheren Fassung).

## Spannungen

**RS0098131 und RS0098140 (Verteidigerzwang):** Beide Rechtssätze beziehen sich auf § 41 Abs 4 in früherer Fassung (jetzt § 61 Abs 1 Z 5, Modul `Verteidiger`) und sagen, der Verteidigerzwang hänge „ausschließlich“ von der Strafdrohung des Anklagevorwurfs ab. Der geltende § 61 Abs 1 kennt weitere Fälle (Haft, Unterbringung). Das Modell übernimmt nur die Aussage, dass der Anklagevorwurf, nicht der Schuldspruch und nicht die ausschöpfbare Strafe, die Strafdrohung bestimmt (`verteidigerzwang`, Eingabe: Höchststrafe des Anklagevorwurfs), und lässt die übrigen Gründe des § 61 aus `Verteidiger.notwendigeVerteidigung` wirken; das Wort ‚ausschließlich‘ ist nicht übernommen.

**§ 488 Abs 3 Satz 2 und § 261 Abs 2:** Satz 2 sagt, der Ankläger habe die Anträge zu stellen, nennt aber keine Frist. § 488 Abs 1 Satz 1 verweist auf das Schöffenverfahren, dessen § 261 Abs 2 eine Dreimonatsfrist bei sonstigem Verlust des Verfolgungsrechts kennt. Ob sie hier gilt, ist eine Lesart (Eingabe, Voreinstellung offen); die Pflicht des Satzes 2 rechnet `anklaegerAntraegePflicht`, den Verlust des Verfolgungsrechts nach der Lesart `verlustNach488Abs3`.

**§ 484 Satz 3 und § 213 Abs 3:** § 213 Abs 3 hat zwei Teile (Ausfolgung an den Verhafteten, Einspruchsfrist nach der letzten Zustellung). Im Strafantragsverfahren gibt es keinen Einspruch gegen den Strafantrag (der Einzelrichter prüft ihn nach § 485 von Amts wegen); der zweite Teil hat dort kein Gegenstück, das Modell rechnet nur den ersten.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚vor Anordnung der Hauptverhandlung‘ (§ 485 Abs 1):** Der Text bindet die Prüfung und die Pflichten der Z 1 bis 4 an den Zeitpunkt vor der Anordnung; danach sagt er nichts (nicht geregelt); nur für Z 1 besagt RS0132703 ausdrücklich ‚nicht mehr in Betracht‘.
* **Überschneidung der Fälle (§ 485 Abs 1 Z 2 und Z 3):** Der Text sagt nicht, was gilt, wenn sowohl ein Fall der Z 2 als auch ein Fall der Z 3 vorliegt; das Modell rechnet jede Erledigung einzeln (wie § 215 StPO).
* **‚im Übrigen‘ (Z 4):** Die Hauptverhandlung ist anzuordnen, wenn keiner der Fälle der Z 1 bis 3 vorliegt; ein einzelner feststehender Fall schließt das aus (nichtGeregelt).
* **‚soweit im Folgenden nichts anderes bestimmt wird‘ (§ 488 Abs 1):** keine harte Grenze, hinreichend; die Wertung wirkt in jedem Zweig.
* **‚nachdem die Beteiligten … angehört wurden‘ (§ 488 Abs 3 Satz 1):** Die Anhörung geht dem Urteil voraus; vor der Anhörung sagt der Satz über das Urteil nichts (nicht geregelt).
* **‚unverzüglich‘ (§ 484 Satz 2):** kein Maß im Text.
* **‚In den Fällen der §§ 352 bis 356‘ (§ 490 Satz 2):** Für andere Paragraphen nennt der Satz kein Gericht.

## Befunde

* **Strafantrag (`strafantrag_vollstaendig_gdw`, `zustellung_484_beispiele`):** Der Strafantrag ist vollständig, wenn die Angaben des § 211 Abs 1 nicht fehlen und die Beweise bezeichnet sind; zuzustellen ist der Strafantrag, eine Rechtsbelehrung nur bei Gebot; der Verhaftete bekommt ihn sogleich ausgefolgt (`sinngemaess_wie_213`).
* **Erledigung (`erledigung_485_beispiele`, `z1_nach_anordnung_ausgeschlossen`):** Vor der Anordnung der Hauptverhandlung: Zurückweisung bei den Fällen der Z 3, 4, 8 des § 212, Zurückweisung mit Einstellung bei Z 1, 2, 7, sonst Anordnung; nach der Anordnung ist ein Beschluss nach Z 1 ausgeschlossen.
* **Beschwerde und Frist (`verlust_485_beispiele`):** Die Beschwerde der Staatsanwaltschaft hat gegen Beschlüsse nach Z 1 und Z 2 aufschiebende Wirkung; die Dreimonatsfrist des Abs 2 endet (am 10. März 2027 bei Beginn am 10. Dezember 2026, offen zwischen dem 13. und 15. März 2027) mit dem Verlust des Verfolgungsrechts.
* **Hauptverfahren (`einzelrichter_488_beispiele`, `verteidigerzwang_grenze`):** Die Vorschriften des Schöffenverfahrens gelten, soweit nichts anderes bestimmt ist; der Einzelrichter erfüllt die Aufgaben des Vorsitzenden und des Schöffengerichts; ohne Verteidiger nimmt der Angeklagte dessen Rechte selbst wahr; Verteidigerzwang vor dem Einzelrichter gibt es bei mehr als 36 Monaten Strafdrohung des Anklagevorwurfs oder bei Haft oder Unterbringung (Eingaben); der Ankläger hat nach dem rechtskräftigen Unzuständigkeitsurteil die Anträge zu stellen (`anklaegerAntraegePflicht`), der Verlust des Verfolgungsrechts folgt der Lesart zur Dreimonatsfrist (`verlustNach488Abs3`).
* **Wiederaufnahme (`gericht_490_beispiele`):** Das 16. Hauptstück gilt; über die Bewilligung in den Fällen der §§ 352 bis 356 entscheidet der Einzelrichter des Landesgerichts.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur offen). Tage sind Nat-Tage des Fristkalenders (`Fristende.Fristkalender`); der Beginn der Dreimonatsfrist ist der Tag, an dem der Beschluss rechtswirksam wurde (der Text sagt „Sobald“).

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, nach dem Fix der Review-Befunde): 66 Mutanten, 50 gültig, 45 getötet, 5 überlebt, 16 ungültig. Alle fünf Überlebenden sind gleichwertig: viermal die Operanden von `Wertung.oder` in `erledigungNach485` vertauscht (kommutativ) und in `verteidigerzwang` die feste Eingabe ‚Urteil des Schöffen- oder Geschworenengerichts‘ der Verteidigerlage auf wahr statt falsch gesetzt (sie wirkt nur in der Stufe des Rechtsmittelverfahrens, nicht in der Hauptverhandlung). Sätze ohne brechenden Mutanten im Lauf (3 von 12): `z1_nach_anordnung_ausgeschlossen`, `schoeffenvorschrift_wie_447`, `hauptstueck_wie_480`. Für acht Definitionen hat das Werkzeug keinen gültigen Mutanten (`zuzustellen`, `pruefungspflicht`, `vorgehenBeiOertlicherUnzustaendigkeit`, `kostenersatzAuftrag`, `schoeffenvorschriftGilt`, `einzelrichterErfuelltAufgaben`, `unzustaendigkeitsentscheidungAlsUrteil`, `sechzehntesHauptstueckGilt490`). Handmutanten des ersten Laufs sind nach dem Fix nicht wiederholt; das Werkzeug deckt die neu gerechneten Zweige ab. Nicht gezielt geprüft: die Beispielsätze selbst und gleichzeitig verdeckte Fehler.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`) oder unten genannt. Nicht gerechnet: der Inhalt der Vorschriften des Schöffenverfahrens (Module zu §§ 220 ff), die Prüfung der Gründe des § 212 im Einzelnen (Modul `EinspruchAnklageschrift`), der Inhalt des 16. Hauptstücks (Modul `WiederaufnahmeGruende`).

* @nicht-modelliert p483/t1: Aufgehobener Paragraph: Anmerkung des RIS ohne Rechtsinhalt (aufgehoben durch BGBl. I Nr. 93/2007); in `stand/` mit `notiz`.
* @nicht-modelliert p488/abs3/satz3: Anmerkung des RIS ohne Rechtsinhalt (Abs. 4 aufgehoben durch BGBl. I Nr. 52/2009).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 483 bis 485, 488, 490 StPO, OGH RS0132703, RS0129801, RS0129436, RS0133843, RS0098800, RS0098131, RS0127711 | `strafantrag_vollstaendig_gdw`, `sinngemaess_wie_213`, `erledigung_485_beispiele`, `z1_nach_anordnung_ausgeschlossen`, `verlust_485_beispiele`, `verteidigerzwang_grenze`, `gericht_490_beispiele`

namespace AustrianLawLean.StPO.VerfahrenVorLandesgericht

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.StPO.AnklageErhebung (Anklageschrift Bestandteil)
open AustrianLawLean.StPO.EinspruchAnklageschrift (Einspruchslage keinGrund z2Verdacht sogleichAuszufolgen Empfaenger Zustellungsart)
open AustrianLawLean.StPO.EinspruchBezirksgericht (Verfahrensart480)
open AustrianLawLean.StPO.HauptverfahrenBezirksgericht (fehlendeAngabenImStrafantrag Unzustaendigkeitszeitpunkt Unzustaendigkeitsform unzustaendigkeitsausspruch)
open AustrianLawLean.StPO.RechtsmittelBerechtigte (Rechtsmittelwerber)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht)
open AustrianLawLean.StPO.UnzustaendigkeitAusdehnung (dreimonatsfristEnde verlustDesVerfolgungsrechts)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Verteidiger (Verteidigerlage Unterbringungsverfahren notwendigeVerteidigung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 484: Strafantrag und Zustellung -/

/-- § 484 Satz 1: Der Strafantrag hat die im § 211 Abs 1 angeführten Angaben zu enthalten und jene Beweise zu bezeichnen, deren Aufnahme in der Hauptverhandlung beantragt wird. Er ist vollständig, wenn ihm keine der Angaben des § 211 Abs 1 fehlt (Brücke zu `HauptverfahrenBezirksgericht.fehlendeAngabenImStrafantrag`) und die Beweise bezeichnet sind (Eingabe).
    * @key p484/t1/satz1 -/
def strafantragVollstaendig (a : Anklageschrift) (beweiseBezeichnet : Bool) : Bool :=
  (fehlendeAngabenImStrafantrag a).isEmpty && beweiseBezeichnet

/-- Der Strafantrag nach § 484 Satz 1 ist vollständig genau dann, wenn er die drei Angaben des § 211 Abs 1 Z 1 bis 3 (Person, Tat mit Bezeichnung, übrige Strafgesetze) enthält und die Beweise bezeichnet; die Brücke nutzt `HauptverfahrenBezirksgericht.angaben_vollstaendig_gdw`. -/
theorem strafantrag_vollstaendig_gdw (a : Anklageschrift) (b : Bool) :
    strafantragVollstaendig a b = true ↔
      ((a.enthaelt .angabenZurPerson = true ∧ a.enthaelt .tatUndBezeichnung = true ∧ a.enthaelt .uebrigeStrafgesetze = true) ∧ b = true) := by
  unfold strafantragVollstaendig
  rw [Bool.and_eq_true, List.isEmpty_iff, AustrianLawLean.StPO.HauptverfahrenBezirksgericht.angaben_vollstaendig_gdw]

/-- Was dem Angeklagten nach § 484 Satz 2 zuzustellen ist. -/
inductive Zustellstueck where
  /-- Der Strafantrag. -/
  | strafantrag
  /-- Eine Rechtsbelehrung gemäß § 50. -/
  | rechtsbelehrungNach50
  /-- Die Information, ob ein Fall notwendiger Verteidigung gegeben ist (Teil der Rechtsbelehrung). -/
  | informationUeberNotwendigeVerteidigung
  deriving DecidableEq, Repr

/-- § 484 Satz 2: Das Gericht hat den Strafantrag dem Angeklagten, „gegebenenfalls“ samt einer Rechtsbelehrung gemäß § 50, insbesondere der Information, ob ein Fall notwendiger Verteidigung gegeben ist, unverzüglich zuzustellen. Der Strafantrag ist zuzustellen (besteht); die Rechtsbelehrung und die Information (Teil der Rechtsbelehrung) sind beizugeben, wenn sie geboten ist (Eingabe; hinreichend, sonst nicht geregelt). ‚Unverzüglich‘ nennt kein Maß.
    * @key p484/t1/satz2 -/
def zuzustellen (s : Zustellstueck) (rechtsbelehrungGeboten : Wertung) : Ausgang :=
  match s with
  | .strafantrag => .besteht
  | .rechtsbelehrungNach50 | .informationUeberNotwendigeVerteidigung => vonWertungHinreichend rechtsbelehrungGeboten

/-- § 484 Satz 3: § 213 Abs 3 gilt sinngemäß: Befindet sich der Angeklagte zum Zeitpunkt des Einbringens des Strafantrags in Haft oder wird er zugleich verhaftet, so ist der Strafantrag sogleich ihm auszufolgen und seinem Verteidiger zuzustellen (Pflicht; andere Kombinationen nicht geregelt). Der zweite Teil des § 213 Abs 3 (Einspruchsfrist) hat im Strafantragsverfahren kein Gegenstück (Spannung im Kopf).
    * @key p484/t1/satz3 -/
def sinngemaess213Abs3 (inHaftOderZugleichVerhaftet : Bool) (e : Empfaenger) (a : Zustellungsart) : Ausgang :=
  if inHaftOderZugleichVerhaftet then
    match e, a with
    | .angeklagter, .ausfolgung => .besteht
    | .verteidiger, .zustellung => .besteht
    | _, _ => .nichtGeregelt
  else .nichtGeregelt

/-- Die Zustellung des Strafantrags an den Verhafteten rechnet wie die der Anklageschrift: § 484 Satz 3 und § 213 Abs 3 geben für alle Eingaben dasselbe Ergebnis. -/
theorem sinngemaess_wie_213 (h : Bool) (e : Empfaenger) (a : Zustellungsart) :
    sinngemaess213Abs3 h e a = sogleichAuszufolgen h e a := by
  cases h <;> cases e <;> cases a <;> rfl

/-- Rechtsprechung (RL0000140) zu § 484: Anträge auf Einstellung des Verfahrens (§ 108) sind nach dem Einbringen der Anklage (Strafantrag) nicht mehr zulässig; vorher eingebrachte, unerledigte Anträge werden gegenstandslos. Ist die Anklage eingebracht, ist über beide in der Sache nicht mehr zu entscheiden (ausgeschlossen); vorher sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 484. -/
def einstellungsantragNachAnklage (anklageEingebracht : Bool) : Ausgang :=
  if anklageEingebracht then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0097745) zu § 484: Der Strafantrag umfasst nur strafbares Verhalten bis zum Zeitpunkt der Antragstellung; künftige Deliktsakte können nicht Gegenstand sein: Eine Tat nach dem Tag der Antragstellung ist ausgeschlossen; sonst sagt der Rechtssatz nichts (nichtGeregelt, ‚nur‘ als notwendige Bedingung).
    * Rechtsprechung zu § 484. -/
def gegenstandDerAnklage (tatTag antragstag : Tag) : Ausgang :=
  if antragstag < tatTag then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 484: Der Strafantrag ist vollständig mit allen drei Angaben und Beweisen, sonst nicht; der Strafantrag ist immer zuzustellen, die Rechtsbelehrung nur bei Gebot; der Verhaftete bekommt ihn ausgefolgt; Einstellungsanträge nach der Anklage; Tat vor, am und nach dem Tag der Antragstellung. -/
theorem zustellung_484_beispiele :
    zuzustellen .strafantrag .nein = .besteht ∧ zuzustellen .rechtsbelehrungNach50 .ja = .besteht ∧
    zuzustellen .rechtsbelehrungNach50 .nein = .nichtGeregelt ∧ zuzustellen .rechtsbelehrungNach50 .offen = .offen ∧
    zuzustellen .informationUeberNotwendigeVerteidigung .ja = .besteht ∧ zuzustellen .informationUeberNotwendigeVerteidigung .nein = .nichtGeregelt ∧
    sinngemaess213Abs3 true .angeklagter .ausfolgung = .besteht ∧ sinngemaess213Abs3 true .verteidiger .zustellung = .besteht ∧
    sinngemaess213Abs3 true .angeklagter .zustellung = .nichtGeregelt ∧ sinngemaess213Abs3 false .angeklagter .ausfolgung = .nichtGeregelt ∧
    einstellungsantragNachAnklage true = .ausgeschlossen ∧ einstellungsantragNachAnklage false = .nichtGeregelt ∧
    gegenstandDerAnklage 10 9 = .ausgeschlossen ∧ gegenstandDerAnklage 10 10 = .nichtGeregelt ∧ gegenstandDerAnklage 10 11 = .nichtGeregelt := by
  decide

/-! ## § 485: Prüfung und Erledigung des Strafantrags -/

/-- Die Erledigungen des Strafantrags nach § 485 Abs 1 Z 1 bis 4. -/
inductive Erledigung485 where
  /-- Z 1: Vorgehen nach § 450 (Ausspruch der Unzuständigkeit). -/
  | vorgehenNach450
  /-- Z 2: Zurückweisung des Strafantrags mit Beschluss. -/
  | zurueckweisen
  /-- Z 3: Zurückweisung des Strafantrags mit Beschluss und Einstellung des Verfahrens. -/
  | zurueckweisenUndEinstellen
  /-- Z 4: Anordnung der Hauptverhandlung nach den Bestimmungen für das Schöffengericht. -/
  | hauptverhandlungAnordnen
  deriving DecidableEq, Repr

/-- § 485 Abs 1 Satz 1: Das Gericht hat den Strafantrag „vor Anordnung der Hauptverhandlung“ zu prüfen: vor der Anordnung besteht die Prüfungspflicht, danach sagt der Text nichts.
    * @key p485/abs1/satz1 -/
def pruefungspflicht (z : Unzustaendigkeitszeitpunkt) : Ausgang :=
  match z with
  | .vorAnordnungDerHauptverhandlung => .besteht
  | .nachAnordnungDerHauptverhandlung => .nichtGeregelt

/-- § 485 Abs 1 Z 1 bis 4: Vor der Anordnung der Hauptverhandlung hat das Gericht (Z 1) im Fall seiner örtlichen oder sachlichen Unzuständigkeit nach § 450 vorzugehen, (Z 2) in den Fällen des § 212 Z 3, 4 und 8 den Strafantrag mit Beschluss zurückzuweisen, (Z 3) in den Fällen des § 212 Z 1, 2 und 7 den Strafantrag mit Beschluss zurückzuweisen und das Verfahren einzustellen, (Z 4) im Übrigen die Hauptverhandlung anzuordnen. Pflichten, hinreichende Bedingungen (die Gründe sind Wertungen der Lage `Einspruchslage`; Z 2 und Z 3 überschneiden sich im Text ungeregelt, jede Erledigung wird einzeln gerechnet). Z 1 rechnet über `HauptverfahrenBezirksgericht.unzustaendigkeitsausspruch` (nach der Anordnung ist der Beschluss ausgeschlossen, RS0132703); Z 2 bis Z 4 sagen nach der Anordnung nichts (nichtGeregelt). Z 4 gilt „im Übrigen“: nur wenn kein Fall der Z 1 bis 3 vorliegt.
    * @key p485/abs1/z1
    * @key p485/abs1/z2
    * @key p485/abs1/z3
    * @key p485/abs1/z4 -/
def erledigungNach485 (z : Unzustaendigkeitszeitpunkt) (l : Einspruchslage) (e : Erledigung485) : Ausgang :=
  let z1 := Wertung.oder l.sachlichUnzustaendig l.oertlichUnzustaendig
  let z348 := Wertung.oder (Wertung.oder l.sachverhaltNichtSoWeitGeklaert l.wesentlicherFormmangel) l.zuUnrechtFortgesetzt
  let z127 := Wertung.oder (Wertung.oder l.rechtlicherGrundGegenVerurteilung (z2Verdacht l)) l.erforderlicherAntragFehlt
  match e with
  | .vorgehenNach450 => unzustaendigkeitsausspruch z .beschluss z1
  | .zurueckweisen =>
    (match z with
      | .vorAnordnungDerHauptverhandlung => vonWertungHinreichend z348
      | .nachAnordnungDerHauptverhandlung => .nichtGeregelt)
  | .zurueckweisenUndEinstellen =>
    (match z with
      | .vorAnordnungDerHauptverhandlung => vonWertungHinreichend z127
      | .nachAnordnungDerHauptverhandlung => .nichtGeregelt)
  | .hauptverhandlungAnordnen =>
    (match z with
      | .vorAnordnungDerHauptverhandlung => vonWertungHinreichend (Wertung.nicht (Wertung.oder (Wertung.oder z1 z348) z127))
      | .nachAnordnungDerHauptverhandlung => .nichtGeregelt)

/-- Nach der Anordnung der Hauptverhandlung kommt ein Beschluss über die Unzuständigkeit nach Z 1 nicht mehr in Betracht (RS0132703), welche Gründe auch vorliegen. -/
theorem z1_nach_anordnung_ausgeschlossen (l : Einspruchslage) :
    erledigungNach485 .nachAnordnungDerHauptverhandlung l .vorgehenNach450 = .ausgeschlossen := by
  simp [erledigungNach485, unzustaendigkeitsausspruch]

/-- § 485 Abs 1a: Die Beschwerde der Staatsanwaltschaft gegen einen Beschluss nach Abs 1 Z 1 oder Z 2 hat aufschiebende Wirkung (besteht); für die Beschwerde anderer und gegen die übrigen Beschlüsse sagt der Absatz nichts (nichtGeregelt).
    * @key p485/abs1a -/
def aufschiebendeWirkung485 (b : Rechtsmittelwerber) (e : Erledigung485) : Ausgang :=
  if b = .staatsanwaltschaft && (e = .vorgehenNach450 || e = .zurueckweisen) then .besteht else .nichtGeregelt

/-- § 485 Abs 2: Sobald ein Beschluss nach Abs 1 Z 1 oder 2 rechtswirksam geworden ist, hat der Ankläger „binnen dreier Monate bei sonstigem Verlust des Verfolgungsrechts“ die für die Fortführung erforderlichen Anträge oder Anordnungen zu stellen: Fehlt eine genügende Handlung und ist das Ende der Dreimonatsfrist (`UnzustaendigkeitAusdehnung.dreimonatsfristEnde`, Beginn: rechtswirksam, Verschiebung nach § 84 Abs 1 Z 5 offen) überschritten, besteht der Verlust; bei offenem Ende offen; mit genügender Handlung nichts geregelt. Für Beschlüsse nach Z 3 und Z 4 sagt der Absatz nichts.
    * @key p485/abs2 -/
def verlustNach485Abs2 (e : Erledigung485) (k : Fristkalender) (rechtswirksamAm : { d : Datum // d.gueltig = true }) (heute : Tag)
    (genuegendeHandlungInDerFrist : Bool) : Ausgang :=
  match e with
  | .vorgehenNach450 | .zurueckweisen => verlustDesVerfolgungsrechts (dreimonatsfristEnde k rechtswirksamAm) heute genuegendeHandlungInDerFrist
  | .zurueckweisenUndEinstellen | .hauptverhandlungAnordnen => .nichtGeregelt

/-- Wie der Einzelrichter bei Zweifeln an der örtlichen Zuständigkeit vorgeht. -/
inductive Vorgehen where
  /-- Mit anfechtbarem Beschluss die Zuständigkeit ablehnen. -/
  | anfechtbarerBeschluss
  /-- Das Verfahren in jeder Lage an das zuständige Gericht überweisen. -/
  | ueberweisung
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0129801) zu § 485: Bezweifelt der Einzelrichter des Bezirksgerichts seine örtliche Zuständigkeit, hat er mangels einer § 485 Abs 1 Z 1 vergleichbaren Vorschrift seine Zuständigkeit nicht mit anfechtbarem Beschluss abzulehnen (ausgeschlossen), sondern das Verfahren in jeder Lage an das seiner Ansicht nach zuständige Gericht zu überweisen (besteht). Für den Einzelrichter des Landesgerichts gibt § 485 Abs 1 Z 1 den Beschluss (besteht); andere Gerichte nicht geregelt.
    * Rechtsprechung zu § 485. -/
def vorgehenBeiOertlicherUnzustaendigkeit (g : Hauptverfahrensgericht) (bezweifeltOertlicheZustaendigkeit : Wertung) (v : Vorgehen) : Ausgang :=
  match g, v with
  | .bezirksgericht, .anfechtbarerBeschluss => (match bezweifeltOertlicheZustaendigkeit with | .ja => .ausgeschlossen | .nein => .nichtGeregelt | .offen => .offen)
  | .bezirksgericht, .ueberweisung => vonWertungHinreichend bezweifeltOertlicheZustaendigkeit
  | .landesgerichtEinzelrichter, .anfechtbarerBeschluss => vonWertungHinreichend bezweifeltOertlicheZustaendigkeit
  | _, _ => .nichtGeregelt

/-- Wo der Kostenauftrag des § 390 Abs 1 Satz 2 steht. -/
inductive Kostenauftrag where
  /-- Im Einstellungsbeschluss selbst. -/
  | imEinstellungsbeschluss
  /-- In einem gesonderten Beschluss. -/
  | gesondert
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0129436) zu § 485 Abs 1 Z 3: Die Kostenersatzpflicht nach § 390 Abs 1 Satz 2 ist in der das Verfahren für die Instanz erledigenden Entscheidung aufzutragen: Beim Beschluss nach Z 3 gehört der Auftrag in den Einstellungsbeschluss (besteht, wenn die Pflicht besteht) und nicht in einen gesonderten Beschluss (ausgeschlossen); bei den anderen Erledigungen sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 485. -/
def kostenersatzAuftrag (e : Erledigung485) (kostenersatzpflichtBesteht : Wertung) (f : Kostenauftrag) : Ausgang :=
  match e, f with
  | .zurueckweisenUndEinstellen, .imEinstellungsbeschluss => vonWertungHinreichend kostenersatzpflichtBesteht
  | .zurueckweisenUndEinstellen, .gesondert => (match kostenersatzpflichtBesteht with | .ja => .ausgeschlossen | .nein => .nichtGeregelt | .offen => .offen)
  | _, _ => .nichtGeregelt

/-- Rechtsprechung (RS0133843) zu § 485 Abs 1 Z 3: Die analoge Anwendung des § 43 Abs 2 auf einen Richter, der in derselben Sache einen später vom Oberlandesgericht aufgehobenen Beschluss nach Z 3 gefasst hat, ist ausgeschlossen (mangels planwidriger Unvollständigkeit der Normen über die Ausschließung); sonst sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 485. -/
def ausschliessungNachParagraph43Abs2Analog (richterHatAufgehobenenBeschlussNachZ3Gefasst : Bool) : Ausgang :=
  if richterHatAufgehobenenBeschlussNachZ3Gefasst then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 485: Z 1 bis 4 vor und nach der Anordnung (Grund nach Grund); die aufschiebende Wirkung; die Zuständigkeitszweifel des Bezirksgerichts; der Kostenauftrag; die Ausschließung. -/
theorem erledigung_485_beispiele :
    pruefungspflicht .vorAnordnungDerHauptverhandlung = .besteht ∧ pruefungspflicht .nachAnordnungDerHauptverhandlung = .nichtGeregelt ∧
    erledigungNach485 .vorAnordnungDerHauptverhandlung keinGrund .hauptverhandlungAnordnen = .besteht ∧
    erledigungNach485 .vorAnordnungDerHauptverhandlung keinGrund .vorgehenNach450 = .nichtGeregelt ∧
    erledigungNach485 .vorAnordnungDerHauptverhandlung { keinGrund with oertlichUnzustaendig := .ja } .vorgehenNach450 = .besteht ∧
    erledigungNach485 .vorAnordnungDerHauptverhandlung { keinGrund with sachlichUnzustaendig := .ja } .hauptverhandlungAnordnen = .nichtGeregelt ∧
    erledigungNach485 .vorAnordnungDerHauptverhandlung { keinGrund with wesentlicherFormmangel := .ja } .zurueckweisen = .besteht ∧
    erledigungNach485 .vorAnordnungDerHauptverhandlung { keinGrund with zuUnrechtFortgesetzt := .ja } .zurueckweisen = .besteht ∧
    erledigungNach485 .vorAnordnungDerHauptverhandlung { keinGrund with sachverhaltNichtSoWeitGeklaert := .ja } .zurueckweisen = .besteht ∧
    erledigungNach485 .vorAnordnungDerHauptverhandlung { keinGrund with erforderlicherAntragFehlt := .ja } .zurueckweisenUndEinstellen = .besteht ∧
    erledigungNach485 .vorAnordnungDerHauptverhandlung { keinGrund with rechtlicherGrundGegenVerurteilung := .ja } .zurueckweisenUndEinstellen = .besteht ∧
    erledigungNach485 .vorAnordnungDerHauptverhandlung { keinGrund with rechtlicherGrundGegenVerurteilung := .ja } .zurueckweisen = .nichtGeregelt ∧
    erledigungNach485 .vorAnordnungDerHauptverhandlung { keinGrund with wesentlicherFormmangel := .offen } .hauptverhandlungAnordnen = .offen ∧
    erledigungNach485 .nachAnordnungDerHauptverhandlung keinGrund .hauptverhandlungAnordnen = .nichtGeregelt ∧
    erledigungNach485 .nachAnordnungDerHauptverhandlung { keinGrund with wesentlicherFormmangel := .ja } .zurueckweisen = .nichtGeregelt ∧
    erledigungNach485 .nachAnordnungDerHauptverhandlung { keinGrund with erforderlicherAntragFehlt := .ja } .zurueckweisenUndEinstellen = .nichtGeregelt ∧
    aufschiebendeWirkung485 .staatsanwaltschaft .vorgehenNach450 = .besteht ∧ aufschiebendeWirkung485 .staatsanwaltschaft .zurueckweisen = .besteht ∧
    aufschiebendeWirkung485 .staatsanwaltschaft .zurueckweisenUndEinstellen = .nichtGeregelt ∧ aufschiebendeWirkung485 .angeklagter .zurueckweisen = .nichtGeregelt ∧
    vorgehenBeiOertlicherUnzustaendigkeit .bezirksgericht .ja .anfechtbarerBeschluss = .ausgeschlossen ∧
    vorgehenBeiOertlicherUnzustaendigkeit .bezirksgericht .ja .ueberweisung = .besteht ∧
    vorgehenBeiOertlicherUnzustaendigkeit .bezirksgericht .nein .ueberweisung = .nichtGeregelt ∧
    vorgehenBeiOertlicherUnzustaendigkeit .bezirksgericht .offen .anfechtbarerBeschluss = .offen ∧
    vorgehenBeiOertlicherUnzustaendigkeit .landesgerichtEinzelrichter .ja .anfechtbarerBeschluss = .besteht ∧
    vorgehenBeiOertlicherUnzustaendigkeit .landesgerichtEinzelrichter .ja .ueberweisung = .nichtGeregelt ∧
    vorgehenBeiOertlicherUnzustaendigkeit .schoeffengericht .ja .ueberweisung = .nichtGeregelt ∧
    kostenersatzAuftrag .zurueckweisenUndEinstellen .ja .imEinstellungsbeschluss = .besteht ∧
    kostenersatzAuftrag .zurueckweisenUndEinstellen .ja .gesondert = .ausgeschlossen ∧
    kostenersatzAuftrag .zurueckweisenUndEinstellen .nein .gesondert = .nichtGeregelt ∧
    kostenersatzAuftrag .zurueckweisenUndEinstellen .offen .imEinstellungsbeschluss = .offen ∧
    kostenersatzAuftrag .zurueckweisen .ja .imEinstellungsbeschluss = .nichtGeregelt ∧
    ausschliessungNachParagraph43Abs2Analog true = .ausgeschlossen ∧ ausschliessungNachParagraph43Abs2Analog false = .nichtGeregelt := by
  decide

/-- Beispiele zur Dreimonatsfrist des Abs 2 (Beschluss rechtswirksam am 10. Dezember 2026, Fristende 10. März 2027, ein Werktag): Am 11. März 2027 ohne genügende Handlung ist das Verfolgungsrecht verloren, am 10. März nicht; mit Handlung nie; ein Beschluss nach Z 3 löst die Frist nicht aus. Beginnt die Frist am 13. Dezember 2026 (das Ende 13. März 2027 ist ein Samstag), bleibt es zwischen dem 13. und 15. März 2027 offen, am 16. März ist der Verlust sicher. -/
theorem verlust_485_beispiele :
    verlustNach485Abs2 .zurueckweisen (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2027 3 11) false = .besteht ∧
    verlustNach485Abs2 .vorgehenNach450 (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2027 3 11) false = .besteht ∧
    verlustNach485Abs2 .zurueckweisen (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2027 3 10) false = .nichtGeregelt ∧
    verlustNach485Abs2 .zurueckweisen (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2027 3 11) true = .nichtGeregelt ∧
    verlustNach485Abs2 .zurueckweisenUndEinstellen (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2027 3 11) false = .nichtGeregelt ∧
    verlustNach485Abs2 .hauptverhandlungAnordnen (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2027 3 11) false = .nichtGeregelt ∧
    verlustNach485Abs2 .zurueckweisen (argKalender .offen) ⟨⟨2026, 12, 13⟩, by decide⟩ (tagNr 2027 3 14) false = .offen ∧
    verlustNach485Abs2 .zurueckweisen (argKalender .offen) ⟨⟨2026, 12, 13⟩, by decide⟩ (tagNr 2027 3 16) false = .besteht := by
  decide +kernel

/-! ## § 488: Hauptverfahren vor dem Einzelrichter -/

/-- Worauf sich die Verweisung des § 488 Abs 1 Satz 1 bezieht. -/
inductive Gegenstand488 where
  /-- Das Hauptverfahren vor dem Landesgericht als Einzelrichter. -/
  | hauptverfahren
  /-- Die Rechtsmittel gegen dessen Urteile. -/
  | rechtsmittelGegenUrteile
  /-- Anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 488 Abs 1 Satz 1: Für das Hauptverfahren vor dem Einzelrichter und für Rechtsmittel gegen dessen Urteile gelten die Bestimmungen für das Verfahren vor dem Landesgericht als Schöffengericht, „soweit im Folgenden nichts anderes bestimmt wird“ (hinreichend: keine harte Grenze; die Wertung wirkt in beiden Zweigen); für anderes sagt der Satz nichts.
    * @key p488/abs1/satz1 -/
def schoeffenvorschriftGilt (g : Gegenstand488) (folgendesBestimmtAnderes : Wertung) : Ausgang :=
  match g with
  | .hauptverfahren | .rechtsmittelGegenUrteile => vonWertungHinreichend (Wertung.nicht folgendesBestimmtAnderes)
  | .anderes => .nichtGeregelt

/-- § 488 Abs 1 Satz 1 und § 447 verweisen gleich: Im Hauptverfahren vor dem Einzelrichter gilt dasselbe wie vor dem Bezirksgericht. -/
theorem schoeffenvorschrift_wie_447 (w : Wertung) :
    schoeffenvorschriftGilt .hauptverfahren w = AustrianLawLean.StPO.HauptverfahrenBezirksgericht.schoeffengerichtVorschriftGilt w := by
  cases w <;> rfl

/-- Die Aufgaben im Verfahren vor dem Schöffengericht. -/
inductive Aufgabentraeger where
  | vorsitzender
  | schoeffengericht
  | andere
  deriving DecidableEq, Repr

/-- § 488 Abs 1 Satz 2: Der Einzelrichter erfüllt die Aufgaben des Vorsitzenden und des Schöffengerichts (besteht); für die Aufgaben anderer sagt der Satz nichts.
    * @key p488/abs1/satz2 -/
def einzelrichterErfuelltAufgaben (a : Aufgabentraeger) : Ausgang :=
  match a with
  | .vorsitzender | .schoeffengericht => .besteht
  | .andere => .nichtGeregelt

/-- § 488 Abs 2: Hat der Angeklagte keinen Verteidiger, so nimmt er dessen Rechte im Hauptverfahren selbst wahr (besteht); sonst sagt der Absatz nichts.
    * @key p488/abs2 -/
def verteidigerrechteSelbstWahrnehmen (angeklagterHatVerteidiger : Bool) : Ausgang :=
  if angeklagterHatVerteidiger then .nichtGeregelt else .besteht

/-- § 488 Abs 2 und § 457 sagen dasselbe. -/
theorem selbstwahrnehmung_wie_457 (b : Bool) :
    verteidigerrechteSelbstWahrnehmen b = AustrianLawLean.StPO.HauptverfahrenBezirksgericht.rechteDesVerteidigersSelbstWahrnehmen b := by
  cases b <;> rfl

/-- Rechtsprechung (RS0098131, RS0098140; früheres § 41 Abs 4, jetzt § 61 Abs 1 Z 5) zu § 488: Verteidigerzwang vor dem Einzelrichter des Landesgerichts besteht nach der Strafdrohung der dem Angeklagten im Strafantrag zur Last gelegten Tat; dass die Strafdrohung nicht ausgeschöpft werden darf, ist unentscheidend. Die Eingabe ist deshalb die Höchststrafe des Anklagevorwurfs in Monaten (nicht die des Schuldspruchs); gerechnet wird über `Verteidiger.notwendigeVerteidigung`: Haft und Unterbringung sind Eingaben; fest ist die Stufe der Hauptverhandlung vor dem Einzelrichter des Landesgerichts, deshalb ist das Urteil des Schöffen- oder Geschworenengerichts (ein Merkmal des Rechtsmittelverfahrens) ohne Wirkung.
    * Rechtsprechung zu § 488. -/
def verteidigerzwang (inHaft : Bool) (unterbringung : Unterbringungsverfahren) (hoechststrafeDesAnklagevorwurfsMonate : Nat) (ausnahmeStgb : Bool) : Ausgang :=
  notwendigeVerteidigung
    { inHaft := inHaft, unterbringung := unterbringung, stufe := .hauptverhandlung, gericht := .landesgerichtEinzelrichter,
      hoechststrafeMonate := hoechststrafeDesAnklagevorwurfsMonate, ausnahmeStgb := ausnahmeStgb, urteilSchoeffenOderGeschworenengericht := false }

/-- Ohne Haft besteht Verteidigerzwang vor dem Einzelrichter genau dann, wenn die Strafdrohung des Anklagevorwurfs drei Jahre (36 Monate) übersteigt und kein Fall des § 129 Abs 2 Z 1 oder § 164 Abs 4 StGB vorliegt. -/
theorem verteidigerzwang_grenze (m : Nat) (a : Bool) :
    verteidigerzwang false .keine m a = .besteht ↔ (36 < m ∧ a = false) := by
  unfold verteidigerzwang notwendigeVerteidigung AustrianLawLean.StPO.Verteidiger.hauptverhandlungNotwendig
  cases a <;> simp

/-- Rechtsprechung (RS0098131) zu § 488 mit § 281 Abs 1 Z 1a: Besteht Verteidigerzwang und wird kein Verteidiger zugezogen, liegt absolute Urteilsnichtigkeit vor, auch wenn der Schuldspruch nur wegen einer Tat erging, die nicht mit mehr als drei Jahren bedroht ist (die Eingabe ist der Verteidigerzwang nach dem Anklagevorwurf, nicht nach dem Schuldspruch). Sonst sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 488. -/
def nichtigkeitWegenFehlendemVerteidiger (zwang : Ausgang) (verteidigerWaehrendDerGanzenHauptverhandlungVertreten : Bool) : Ausgang :=
  match zwang with
  | .besteht => if verteidigerWaehrendDerGanzenHauptverhandlungVertreten then .nichtGeregelt else .besteht
  | .offen => if verteidigerWaehrendDerGanzenHauptverhandlungVertreten then .nichtGeregelt else .offen
  | _ => .nichtGeregelt

/-- Der Rang des Gerichts, dessen Zuständigkeit ausgesprochen wird. -/
inductive Gerichtsrang where
  /-- Ein Gericht höherer Organisationsstufe. -/
  | hoeher
  /-- Ein Gericht gleicher oder niedrigerer Stufe. -/
  | gleichOderNiedriger
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0098800) zu § 488 Abs 3 Satz 1: Das Unzuständigkeitsurteil ist allein für den Ausspruch der Kompetenz eines Gerichts höherer Organisationsstufe vorgesehen (besteht); für andere Unzuständigkeitsentscheidungen kann die Urteilsform auch im Wege der Analogie nicht in Anspruch genommen werden (ausgeschlossen).
    * Rechtsprechung zu § 488. -/
def unzustaendigkeitsentscheidungAlsUrteil (r : Gerichtsrang) : Ausgang :=
  match r with
  | .hoeher => .besteht
  | .gleichOderNiedriger => .ausgeschlossen

/-- § 488 Abs 3 Satz 1: Ist das Landesgericht als Einzelrichter der Ansicht, dass das Landesgericht als Schöffen- oder Geschworenengericht zuständig ist, hat es, „nachdem die Beteiligten des Verfahrens zu den geänderten Umständen angehört wurden“, mit Urteil seine Unzuständigkeit auszusprechen: Die Pflicht besteht, wenn es dieser Ansicht ist (Wertung) und die Beteiligten angehört wurden; vor der Anhörung sagt der Satz über das Urteil nichts (nichtGeregelt).
    * @key p488/abs3/satz1 -/
def unzustaendigkeitsurteil (ansichtSchoeffenOderGeschworenengerichtZustaendig : Wertung) (beteiligteAngehoert : Bool) : Ausgang :=
  if beteiligteAngehoert then vonWertungHinreichend ansichtSchoeffenOderGeschworenengerichtZustaendig else .nichtGeregelt

/-- § 488 Abs 3 Satz 2: Sobald das Unzuständigkeitsurteil rechtskräftig wurde, hat der Ankläger die zur Fortführung des Verfahrens erforderlichen Anträge zu stellen: Die Pflicht besteht, wenn das Urteil rechtskräftig ist (hinreichend); vorher sagt der Satz nichts (nicht geregelt). Der Satz nennt keine Frist: den Verlust des Verfolgungsrechts rechnet `verlustNach488Abs3`.
    * @key p488/abs3/satz2 -/
def anklaegerAntraegePflicht (urteilRechtskraeftig : Bool) : Ausgang :=
  if urteilRechtskraeftig then .besteht else .nichtGeregelt

/-- § 488 Abs 3 Satz 2 (Frist): Der Satz nennt keine Frist; ob die Dreimonatsfrist des § 261 Abs 2 bei sonstigem Verlust des Verfolgungsrechts gilt (Verweisung des Abs 1 Satz 1), ist eine Lesart (Eingabe: ja heißt, sie gilt, dann rechnet `UnzustaendigkeitAusdehnung.verlustDesVerfolgungsrechts` über `UnzustaendigkeitAusdehnung.dreimonatsfristEnde` ab der Rechtskraft; nein heißt, es gibt keinen Verlust, nicht geregelt; offen heißt offen, wenn die Lesart einen Verlust ergäbe). Vor der Rechtskraft sagt der Satz nichts (nicht geregelt). Die Pflicht des Satzes selbst rechnet `anklaegerAntraegePflicht`.
    * @key p488/abs3/satz2 -/
def verlustNach488Abs3 (urteilRechtskraeftig : Bool) (frist261Abs2Gilt : Wertung) (k : Fristkalender)
    (rechtskraftAm : { d : Datum // d.gueltig = true }) (heute : Tag) (genuegendeHandlungInDerFrist : Bool) : Ausgang :=
  if urteilRechtskraeftig then
    (let verlust := verlustDesVerfolgungsrechts (dreimonatsfristEnde k rechtskraftAm) heute genuegendeHandlungInDerFrist
     match frist261Abs2Gilt with
     | .ja => verlust
     | .nein => .nichtGeregelt
     | .offen => if verlust = .nichtGeregelt then .nichtGeregelt else .offen)
  else .nichtGeregelt

/-- Beispiele zu § 488: Verweisung (beide Gegenstände, alle Wertungen); Aufgaben; Selbstwahrnehmung; Verteidigerzwang an der Grenze (36 und 37 Monate, mit Haft, mit Ausnahme); Nichtigkeit; Urteilsform; Unzuständigkeitsurteil; Pflicht des Anklägers nach dem rechtskräftigen Unzuständigkeitsurteil und Verlust des Verfolgungsrechts mit den Lesarten der Frist. -/
theorem einzelrichter_488_beispiele :
    schoeffenvorschriftGilt .hauptverfahren .nein = .besteht ∧ schoeffenvorschriftGilt .rechtsmittelGegenUrteile .nein = .besteht ∧
    schoeffenvorschriftGilt .hauptverfahren .ja = .nichtGeregelt ∧ schoeffenvorschriftGilt .hauptverfahren .offen = .offen ∧
    schoeffenvorschriftGilt .anderes .nein = .nichtGeregelt ∧
    einzelrichterErfuelltAufgaben .vorsitzender = .besteht ∧ einzelrichterErfuelltAufgaben .schoeffengericht = .besteht ∧
    einzelrichterErfuelltAufgaben .andere = .nichtGeregelt ∧
    verteidigerrechteSelbstWahrnehmen false = .besteht ∧ verteidigerrechteSelbstWahrnehmen true = .nichtGeregelt ∧
    verteidigerzwang false .keine 36 false = .nichtGeregelt ∧ verteidigerzwang false .keine 37 false = .besteht ∧
    verteidigerzwang false .keine 60 true = .nichtGeregelt ∧ verteidigerzwang true .keine 12 false = .besteht ∧
    verteidigerzwang false .forensischTherapeutischNach21 0 false = .besteht ∧ verteidigerzwang false .anstaltNach22Oder23 0 false = .besteht ∧
    nichtigkeitWegenFehlendemVerteidiger .besteht false = .besteht ∧ nichtigkeitWegenFehlendemVerteidiger .besteht true = .nichtGeregelt ∧
    nichtigkeitWegenFehlendemVerteidiger .offen false = .offen ∧ nichtigkeitWegenFehlendemVerteidiger .nichtGeregelt false = .nichtGeregelt ∧
    unzustaendigkeitsentscheidungAlsUrteil .hoeher = .besteht ∧ unzustaendigkeitsentscheidungAlsUrteil .gleichOderNiedriger = .ausgeschlossen ∧
    unzustaendigkeitsurteil .ja true = .besteht ∧ unzustaendigkeitsurteil .ja false = .nichtGeregelt ∧
    unzustaendigkeitsurteil .nein true = .nichtGeregelt ∧ unzustaendigkeitsurteil .offen true = .offen ∧
    anklaegerAntraegePflicht true = .besteht ∧ anklaegerAntraegePflicht false = .nichtGeregelt ∧
    verlustNach488Abs3 false .ja (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2027 3 11) false = .nichtGeregelt ∧
    verlustNach488Abs3 true .ja (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2027 3 11) false = .besteht ∧
    verlustNach488Abs3 true .nein (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2027 3 11) false = .nichtGeregelt ∧
    verlustNach488Abs3 true .offen (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2027 3 11) false = .offen ∧
    verlustNach488Abs3 true .offen (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2027 3 10) false = .nichtGeregelt ∧
    verlustNach488Abs3 true .ja (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2027 3 11) true = .nichtGeregelt := by
  decide +kernel

/-! ## § 490: Wiederaufnahme, Erneuerung, Wiedereinsetzung -/

/-- § 490 Satz 1: Für die Wiederaufnahme und die Erneuerung des Strafverfahrens sowie für die Wiedereinsetzung in den vorigen Stand gelten die im 16. Hauptstück enthaltenen Bestimmungen (besteht; ihr Inhalt ist hier nicht gerechnet); für andere Verfahren sagt der Satz nichts.
    * @key p490/t1/satz1 -/
def sechzehntesHauptstueckGilt490 (v : Verfahrensart480) : Ausgang :=
  match v with
  | .andere => .nichtGeregelt
  | _ => .besteht

/-- § 490 Satz 1 und § 480 Satz 1 verweisen gleich auf das 16. Hauptstück. -/
theorem hauptstueck_wie_480 (v : Verfahrensart480) :
    sechzehntesHauptstueckGilt490 v = AustrianLawLean.StPO.EinspruchBezirksgericht.sechzehntesHauptstueckGilt v := by
  cases v <;> rfl

/-- § 490 Satz 2 mit RS0127711: In den Fällen der §§ 352 bis 356 entscheidet das Landesgericht als Einzelrichter über die Bewilligung der Wiederaufnahme; für andere Paragraphen nennt der Satz kein Gericht (`none`).
    * @key p490/t1/satz2 -/
def gerichtFuerDieBewilligung490 (paragraph : Nat) : Option Gerichtsstufe :=
  if 352 ≤ paragraph && paragraph ≤ 356 then some .landesgericht else none

/-- Beispiele zu § 490: Das 16. Hauptstück für die drei Verfahren, nicht für andere; der Einzelrichter für §§ 352 bis 356 (beide Grenzen), nicht für §§ 351 und 357. -/
theorem gericht_490_beispiele :
    sechzehntesHauptstueckGilt490 .wiederaufnahme = .besteht ∧ sechzehntesHauptstueckGilt490 .erneuerung = .besteht ∧
    sechzehntesHauptstueckGilt490 .wiedereinsetzung = .besteht ∧ sechzehntesHauptstueckGilt490 .andere = .nichtGeregelt ∧
    gerichtFuerDieBewilligung490 352 = some .landesgericht ∧ gerichtFuerDieBewilligung490 356 = some .landesgericht ∧
    gerichtFuerDieBewilligung490 351 = none ∧ gerichtFuerDieBewilligung490 357 = none := by
  decide

end AustrianLawLean.StPO.VerfahrenVorLandesgericht
