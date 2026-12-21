import AustrianLawLean.StPO.AnklageErhebung
import AustrianLawLean.StPO.VorbereitungHauptverhandlung
import AustrianLawLean.StPO.RechtsmittelBerechtigte

/-!
# Hauptverfahren vor dem Bezirksgericht (§§ 447, 450, 451, 455 bis 458 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 447 (`NOR40093559`), § 450 (`NOR40093562`), § 451 (`NOR40164038`), § 455 (`NOR40093565`), § 456 (`NOR40093566`), § 457 (`NOR40093567`), § 458 (`NOR40106021`).

Das Modul rechnet, **welche Vorschriften des Schöffenverfahrens im bezirksgerichtlichen Hauptverfahren gelten** (§ 447, § 458 Satz 2), **wie das Bezirksgericht seine Unzuständigkeit ausspricht** (§ 450: Beschluss vor der Anordnung der Hauptverhandlung, Urteil danach; Beschwerde), **den Strafantrag, die Einstellung und die sofortige Verhandlung** (§ 451), **die Vorbereitungsfrist, die Vertretung durch den Machthaber und das Erscheinen** (§ 455: drei statt acht Tage), **den Ausschluss der Öffentlichkeit in Privatanklagesachen** (§ 456), **die Wahrnehmung der Verteidigerrechte durch den Angeklagten** (§ 457) und **die Aussetzung der Urteilsfällung** (§ 458 Satz 1). Brücken: Die Angaben des Strafantrags rechnen über `AnklageErhebung.fehlendeBestandteile` (§ 211 Abs 1, `angaben_vollstaendig_gdw`); die Vorbereitungsfrist über `VorbereitungHauptverhandlung.mindestfristGewahrt` (§ 221 Abs 2 mit drei Tagen, `drei_statt_acht_tage`).

Zitate:
* **§ 447 StPO:**
  * § 447: „Für das Hauptverfahren vor dem Bezirksgericht gelten die Bestimmungen für das Verfahren vor dem Landesgericht als Schöffengericht, soweit im Folgenden nichts anderes bestimmt wird.“
* **§ 450 StPO:**
  * § 450 Satz 1: „Ist das Bezirksgericht der Ansicht, dass das Landesgericht zuständig sei, so hat es vor Anordnung der Hauptverhandlung seine sachliche Unzuständigkeit mit Beschluss auszusprechen.“
  * § 450 Satz 2: „Sobald die Entscheidung rechtswirksam geworden ist, hat der Ankläger die für die Fortführung des Verfahrens erforderlichen Anträge zu stellen.“
* **§ 451 StPO:**
  * § 451 Abs 1 Satz 1: „Der Strafantrag (§ 210 Abs. 1) hat die im § 211 Abs. 1 angeführten Angaben zu enthalten.“
  * § 451 Abs 1 Satz 2: „Im Antrag sind ferner die Beweismittel anzugeben, deren sich der Ankläger bedienen will.“
  * § 451 Abs 1 Satz 3: „Der Antrag ist in so vielen Ausfertigungen zu überreichen, daß jedem der Angeklagten eine Ausfertigung zugestellt und eine bei den Akten zurückbehalten werden kann; er ist dem Angeklagten unverzüglich zuzustellen.“
  * § 451 Abs 2: „Ist der Richter der Überzeugung, daß die dem Antrag zugrunde liegende Tat vom Gesetz nicht mit Strafe bedroht ist oder daß Umstände vorliegen, durch die die Strafbarkeit der Tat aufgehoben oder die Verfolgung wegen der Tat ausgeschlossen ist, so hat er das Verfahren mit Beschluß einzustellen.“
  * § 451 Abs 3 Satz 1: „Wird dem Richter zugleich der Angeklagte vorgeführt und gesteht er die ihm zur Last gelegte Tat oder erscheinen der Ankläger und der Angeklagte zugleich vor dem Richter, und sind alle Beweismittel für die Anklage und Verteidigung zur Hand, so kann der Richter mit Zustimmung des Angeklagten sogleich die Verhandlung vornehmen (§ 456) und das Urteil fällen.“
* **§ 455 StPO:**
  * § 455 Abs 1: „§ 221 ist mit der Maßgabe anzuwenden, dass an die Stelle einer Frist von acht Tagen eine solche von drei Tagen tritt, es sei denn, dass der Angeklagte auf eine Vorbereitungsfrist verzichtet.“
  * § 455 Abs 2 Satz 1: „Ist der Angeklagte nicht verhaftet, so kann er sich, wenn er nicht persönlich erscheinen will, bei der Verhandlung durch einen Verteidiger als Machthaber vertreten lassen.“
  * § 455 Abs 2 Satz 2: „Dem Gericht steht es jedoch auch in diesem Fall zu, den Angeklagten unter Androhung der vorgesehenen Zwangsfolgen zum persönlichen Erscheinen aufzufordern.“
  * § 455 Abs 3: „Lässt sich der Angeklagte durch einen Machthaber vertreten, so kommt diesem in der Hauptverhandlung die Stellung des Angeklagten zu.“
* **§ 456 StPO:**
  * § 456: „In Privatanklagesachen ist die Öffentlichkeit auch auszuschließen, wenn der Ankläger einem darauf gerichteten Antrag des Angeklagten nicht entgegen tritt.“
* **§ 457 StPO:**
  * § 457: „Hat der Angeklagte keinen Verteidiger, so nimmt er dessen Rechte im Hauptverfahren selbst wahr.“
* **§ 458 StPO:**
  * § 458 Satz 1: „Der Richter ist berechtigt, nach Schluss der Verhandlung die Fällung des Urteils bis auf den folgenden Tag auszusetzen.“
  * § 458 Satz 2: „Im Übrigen gelten jedoch auch für die Verhandlung vor dem Bezirksgericht die Bestimmungen des 14. Hauptstückes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph). Treffer: § 447: 22 (gelesen: 10), § 450: 14 (gelesen: 10), § 451: 35 (gelesen: 10), § 455: 12 (gelesen: 10), § 456: 0, § 457: 10, § 458: 33 (gelesen: 10). **Die weiteren Treffer sind nicht gelesen.** Nicht abgefragt: VwGH und VfGH.
* §§ 447 und 450, OGH **RS0098835** (`ECLI:AT:OGH0002:1973:RS0098835`, 10Os72/73; 14Os52/08s (14Os53/08p); 12Os61/09a (12Os62/09y; 12Os63/09w; 12Os142/09p); 12Os142/13v; 12Os34/23a; 2023-04-26): »Gelangt das Bezirksgericht erst in der Hauptverhandlung zur Ansicht, dass die Tat ein Vergehen begründe, hat es ein Unzuständigkeitsurteil zu fällen (SSt 28/22).« Gerechnet in `unzustaendigkeitsausspruch` (gelangt das Bezirksgericht erst in der Hauptverhandlung zur Ansicht, dass das Landesgericht zuständig ist, hat es ein Unzuständigkeitsurteil zu fällen; der Rechtssatz spricht noch vom Vergehen, Spannung unten).
* § 447, OGH **RS0098859** (`ECLI:AT:OGH0002:1954:RS0098859`, 5Os819/54 (5Os820/54); Os1136/27; 5Os193/28; 10Os32/64; 11Os140/74; 12Os112/77; 14Os146/07p; 2008-02-19): »Die Vorschriften der §§ 263 und 279 StPO gelten auch für das bezirksgerichtliche Verfahren.« Gerechnet in `schoeffengerichtVorschriftGilt` (§§ 263 und 279 gelten im bezirksgerichtlichen Verfahren, Einzelfall der Verweisung).
* § 447, OGH **RS0100284** (`ECLI:AT:OGH0002:1980:RS0100284`, 9Os69/80; 11Os162/94; 13Os107/05t; 2005-11-23): »§ 293 Abs 2 gilt im bezirksgerichtlichen Verfahren analog.« Gerechnet in `schoeffengerichtVorschriftGilt` (§ 293 Abs 2 gilt im bezirksgerichtlichen Verfahren analog, Einzelfall der Verweisung).
* § 447, OGH **RS0114033** (`ECLI:AT:OGH0002:2000:RS0114033`, 14Os76/00; 2000-08-29): »Auch im bezirksgerichtlichen Verfahren gilt gemäß § 447 zweiter Satz (§ 293 Abs 3) StPO das Verschlimmerungsverbot im zweiten Rechtsgang.« Gerechnet in `schoeffengerichtVorschriftGilt` (das Verschlimmerungsverbot im zweiten Rechtsgang gilt im bezirksgerichtlichen Verfahren, Einzelfall der Verweisung).
* § 447, OGH **RS0123475** (`ECLI:AT:OGH0002:2008:RS0123475`, 14Os26/08t (14Os27/08i); 11Os105/14x (11Os106/14v, 11Os107/14s, 11Os108/14p, 11Os109/14k, 11Os110/14g, 11Os111/14d, 11Os112/14a, 11Os113/14y); 13Os7/20h (13Os8/20f); 2020-02-26): »Die Ausfertigung der Urteilsurschrift mit unrichtigem Datum bewirkt ein - nicht die im § 260 Abs 1 Z 1 bis Z 3 und Abs 2 StPO erwähnten Punkte betreffendes - Formgebrechen, das der Vorsitzende (der Richter des Bezirksgerichts) allenfalls nach Anhörung der Beteiligten zu berichtigen hat (§ 270 Abs 3 erster Satz StPO iVm § 447 StPO).« Gerechnet in `schoeffengerichtVorschriftGilt` (die Berichtigung der Urteilsausfertigung nach § 270 Abs 3 gilt über § 447 im Verfahren vor dem Bezirksgericht, Einzelfall der Verweisung).
* § 447, OGH **RS0123476** (`ECLI:AT:OGH0002:2008:RS0123476`, 14Os26/08t (14Os27/08i); 13Os7/20h (13Os8/20f); 2020-02-26): »Die unrichtige Angabe des Tags der Hauptverhandlung im darüber aufgenommenen Protokoll betrifft einen erheblichen Umstand (§ 271 Abs 1 Z 1 StPO), den der Vorsitzende (der Richter des Bezirksgerichts) auch von sich aus zu berichtigen hat (§ 271 Abs 7 zweiter Satz StPO iVm § 447 StPO), wobei er den Parteien Gelegenheit zur Stellungnahme zu einer in Aussicht genommenen Berichtigung binnen angemessener Frist geben muss (§ 271 Abs 7 StPO iVm § 447 StPO).« Gerechnet in `schoeffengerichtVorschriftGilt` (die Berichtigung des Protokolls nach § 271 Abs 7 gilt über § 447, Einzelfall der Verweisung).
* § 450, OGH **RS0072997** (`ECLI:AT:OGH0002:1995:RS0072997`, 14Os181/94; 14Os52/08s (14Os53/08p); 2008-05-13): »Gemäß § 450 StPO hat das Bezirksgericht seine Unzuständigkeit mit Beschluss auszusprechen, gegen den dem Beschuldigten und dem Ankläger (Staatsanwalt, Privatankläger, Subsidiarankläger) die Beschwerde (§ 481 StPO) an den Gerichtshof I. Instanz zusteht. Durch die Bestimmung des § 450 StPO wird die auf einer ganz anderen rechtlichen Ebene liegende Möglichkeit, im Dienstaufsichtswege die Überprüfung von Anträgen des Bezirksanwaltes durch den Staatsanwalt zu veranlassen (§ 4 Abs 1 StAG, § 41 Abs 1 DVStAG), nicht berührt.« Gerechnet in `beschwerdeGegenUnzustaendigkeitsbeschluss` (die Beschwerde steht dem Beschuldigten und dem Ankläger zu; der Rechtssatz nennt noch den Gerichtshof erster Instanz, Spannung unten).
* §§ 450 und 451, OGH **RS0106263** (`ECLI:AT:OGH0002:1997:RS0106263`, 14Os161/96; 13Os196/97 (13Os197/97); 13Os170/98; 14Os52/08s (14Os53/08p); 12Os61/09a (12Os62/09y, 12Os63/09w, 12Os142/09p); 15Os112/22t (15Os113/22i); 2022-12-05): »Wenn ein Privatankläger beim Bezirksgericht Privatanklage wegen eines in die Gerichtshofzuständigkeit fallenden Offizialdeliktes erhebt, hat das Bezirksgericht gemäß § 450 StPO mit Beschluss seine sachliche Unzuständigkeit auszusprechen. Eine Verfahrenseinstellung nach § 451 Abs 2 StPO kommt in diesem Fall nicht in Betracht, weil eine dem Einstellungsgrund im kollegialen Gerichtshofverfahren (§ 213 Abs 1 Z 4 StPO) beziehungsweise im Einzelrichterverfahren (§ 485 Abs 1 Z 7 StPO) entsprechende Bestimmung, nämlich: "dass der nach dem Gesetz (zur Verfolgung) erforderliche Antrag eines hiezu Berechtigten fehle", in § 451 Abs 2 StPO nicht aufgenommen worden ist. Ein dennoch auf § 451 Abs 2 StPO gestützter "Einstellungsbeschluss" des Bezirksgerichtes ist ungeachtet seiner bloß falschen Bezeichnung als Unzuständigkeitsbeschluss nach § 450 StPO anzusehen, bewirkt als solcher nicht die in § 363 Z 2 StPO umschriebene Verfahrenskonstellation und steht daher einer nachfolgenden Anklageerhebung durch den Staatsanwalt nicht entgegen.« Gerechnet in `erledigungDerPrivatanklage` (bei Privatanklage wegen eines Offizialdelikts der Landesgerichtszuständigkeit hat das Bezirksgericht seine Unzuständigkeit mit Beschluss auszusprechen, eine Einstellung nach § 451 Abs 2 kommt nicht in Betracht).
* § 450, OGH **RS0108369** (`ECLI:AT:OGH0002:1997:RS0108369`, 15Os128/97; 12Os30/12x; 12Os80/13a; 14Os71/18z; 12Os48/22h; 12Os49/25k; 2025-06-11): »Widerspricht der Beschluss des Bezirksgerichtes auf Abtretung der Strafsache an den Gerichtshof erster Instanz dem Gesetz, so hat er sich zum Nachteil des Beschuldigten ausgewirkt (so schon SSt 35/58), sodass er ersatzlos aufzuheben und dem Bezirksgericht die Verfahrensfortführung aufzutragen ist.« Gerechnet in `aufhebungDesGesetzwidrigenBeschlusses` (ein dem Gesetz widersprechender Abtretungsbeschluss wirkt zum Nachteil des Beschuldigten und ist ersatzlos aufzuheben).
* § 450, OGH **RS0125314** (`ECLI:AT:OGH0002:2009:RS0125314`, 13Ns44/09p; 12Ns82/09v; 2009-11-26): »Nicht anders als bei der - seit BGBl I 2004/19 nun auch amtswegig zulässigen (§ 213 Abs 6 zweiter und dritter Satz StPO) - Prüfung der Anklage im kollegialgerichtlichen Verfahren nach Maßgabe der von § 212 StPO genannten Kriterien kommt es nach §§ 450, 485 StPO idF BGBl I 2007/93 zu (im Verfahren vor dem Bezirksgericht auf sachliche Unzuständigkeit eingeschränkten) beschlussförmigen Aussprüchen der Unzuständigkeit. Diejenigen von Bezirksgericht und Einzelrichter des Landesgerichts sind beim jeweils übergeordneten Gericht mit Beschwerde bekämpfbar. Das Rechtsmittel hat nur, aber immerhin im Verfahren vor dem Einzelrichter des Landesgerichts aufschiebende Wirkung (§§ 87 Abs 3, 485 Abs 1a [idF BGBl I 2009/40] StPO).« Gerechnet in `beschwerdeGegenUnzustaendigkeitsbeschluss` und `aufschiebendeWirkungDerBeschwerde` (der Unzuständigkeitsbeschluss ist mit Beschwerde bekämpfbar, die nur im Verfahren vor dem Einzelrichter des Landesgerichts aufschiebende Wirkung hat).
* § 450, OGH **RS0132703** (`ECLI:AT:OGH0002:2019:RS0132703`, 11Os78/19h (11Os86/19k); 13Os49/21m (13Os50/21h); 15Os96/21p; 14Os36/23k (14Os37/23g); 14Os95/23m; 12Os49/25k; 2025-06-11): »Nach Eintritt der - durch die Anordnung der Hauptverhandlung (§§ 450, 485 Abs 1 StPO; RIS-Justiz RS0132157) zum Ausdruck gebrachten - Rechtswirksamkeit des Strafantrags kommt ein beschlussförmiger Ausspruch der sachlichen Unzuständigkeit (§ 450 erster Satz StPO; § 485 Abs 1 Z 1 StPO) nicht mehr in Betracht.« Gerechnet in `unzustaendigkeitsausspruch` (nach der Anordnung der Hauptverhandlung kommt ein Beschluss auf sachliche Unzuständigkeit nicht mehr in Betracht).
* § 451, OGH **RS0074985** (`ECLI:AT:OGH0002:1980:RS0074985`, 13Os16/80; 14Os25/09x; 2009-05-12): »Sachverhaltsfeststellungen eines Beschlusses, womit ein Strafverfahren gemäß § 451 Abs 2 StPO (§ 42 StGB) eingestellt wird, sind keinesfalls Schulderkenntnisse im Sinne des § 270 Abs 2 Z 5 StPO.« Gerechnet in `einstellungsbeschlussAlsSchulderkenntnis` (Feststellungen im Einstellungsbeschluss sind keine Schulderkenntnisse im Sinn des § 270 Abs 2 Z 5).
* § 451, OGH **RS0091400** (`ECLI:AT:OGH0002:1987:RS0091400`, 14Os76/87; 14Ns59/24y; 2024-10-21): »Aus der systematischen Einordnung der Vorschrift des § 451 Abs 2 StPO folgt keineswegs deren ausschließliche Anwendbarkeit im bezirksgerichtlichen Vorverfahren, solange noch keine Hauptverhandlung stattgefunden hat. § 42 Abs 2 zweiter Halbsatz StGB gebietet bei Vorliegen der Voraussetzungen des § 42 Abs 1 StGB die Beendigung des Verfahrens in jeder Lage. So gesehen ermöglicht § 451 Abs 2 StPO die Einstellung des Verfahrens mit Beschluß, wenn sich das Bezirksgericht vom Vorliegen der Voraussetzungen des § 42 StGB außerhalb der Hauptverhandlung überzeugt, mag auch eine solche schon stattgefunden haben.« Gerechnet in `einstellungMitBeschluss` (die Einstellung nach § 42 StGB kann mit Beschluss erfolgen, wenn sich das Gericht außerhalb der Hauptverhandlung überzeugt, auch wenn eine solche schon stattgefunden hat).
* § 451, OGH **RS0096042** (`ECLI:AT:OGH0002:1994:RS0096042`, 11Os32/94; 12Os61/09a (12Os62/09y, 12Os63/09w, 12Os142/09p); 2009-09-24): »Schon die Anordnung und Durchführung der Hauptverhandlung (auch) wegen eines Offizialdelikts lediglich aufgrund des Antrags einer nur zur Privatanklage berechtigten Person verletzt das Gesetz in der Bestimmung des § 2 Abs 3 StPO.« Gerechnet in `verhandlungWegenOffizialdelikts` (die Hauptverhandlung wegen eines Offizialdelikts allein auf Antrag einer nur zur Privatanklage berechtigten Person verletzt das Gesetz).
* § 451, OGH **RS0111828** (`ECLI:AT:OGH0002:1999:RS0111828`, 14Os20/99; 15Os103/00 (15Os104/00; 15Os105/00; 15Os106/00; 15Os107/00; 15Os108/00; 15Os109/00); 14Os90/04; 15Os41/07d; 12Os129/06x; 11Os24/08a (11Os25/08y); 12Os90/08i (12Os110/08f); 14Os130/14w (14Os131/14t; 14Os132/14i; 14Os133/14m; 14Os134/14h; 14Os135/14f); 12Os64/15a (12Os65/15y; 12Os66/15w); 12Os27/17p (12Os42/17v); 11Os78/19h (11Os86/19k); 15Os33/20x (15Os34/20v; 15Os35/20s); 11Os72/21d; 15Os131/23p (15Os132/23k; 15Os133/23g); 2023-12-14): »Unzulässigkeit im Abwesenheitsverfahren. Verletzung des rechtlichen Gehörs. Wurde im Verfahren wegen Verletzung der Unterhaltspflicht der Bestrafungsantrag erst in der in Abwesenheit des Beschuldigten vorgenommenen Hauptverhandlung auf einen weiteren Deliktszeitraum ausgedehnt, so ist die Ausdehnung auch der Verhandlung und des Urteils darauf unzulässig, weil die Sonderbestimmungen des § 263 StPO über die Anklageausdehnung in der Hauptverhandlung nur dann zum Tragen kommen, wenn die Verhandlung in Gegenwart des Beschuldigten stattfindet (so schon SSt 17/116). Kommt hingegen in einer in Abwesenheit des Beschuldigten vorgenommenen Hauptverhandlung vor dem Bezirksgericht eine neue Tat hervor, so hat der Ankläger, wenn er sie verfolgen will, gemäß der allgemeinen Vorschrift des § 451 Abs 1 StPO einen schriftlichen Bestrafungsantrag nachzutragen. War somit schon die Anklageausdehnung zu Protokoll formell verfehlt, so war erst recht die Ausdehnung auch der Verhandlung und des Urteils darauf unzulässig, weil der Beschuldigte solcherart im Verfahren niemals Gelegenheit hatte, zum erweiterten Anklagevorwurf Stellung zu nehmen. Durch das insoweit gepflogene Verfahren und das darüber erlassene Urteil wurde daher das Gesetz in dem in §§ 451 Abs 1 letzter Satzteil, 454 und 459 StPO zum Ausdruck kommenden Grundsatz des rechtlichen Gehörs nach Art 6 MRK (nicht bloß in der Bestimmung des § 459 StPO) verletzt.« Gerechnet in `ausdehnungDesAntragsInAbwesenheit` (die Ausdehnung des Bestrafungsantrags in der Hauptverhandlung in Abwesenheit des Beschuldigten ist unzulässig).
* § 451, OGH **RS0120889** (`ECLI:AT:OGH0002:2006:RS0120889`, 13Os30/06w; 2006-06-14): »Unter den ‚sonst zur Aufrechterhaltung der Anklage erforderlichen Anträgen‘ iSd § 46 Abs 3 StPO sind nur solche nach §§ 112 Abs 2, 211, 261 Abs 2, 263 Abs 4 und 315 Abs 1 StPO zu verstehen. Aus einem Verstoß gegen die Formvorschrift des § 451 Abs 1 zweiter Satz StPO iVm § 207 Abs 2 Z 3 und Z 4 StPO ist die Vermutung des Verfolgungsrücktrittes des Privatanklägers gemäß § 46 Abs 3 StPO nicht abzuleiten.« Gerechnet in `vermutungDesRuecktritts` (aus einem Verstoß gegen die Formvorschrift der Beweismittelangabe ist die Vermutung des Verfolgungsrücktritts nicht abzuleiten).
* § 455, OGH **RS0060954** (`ECLI:AT:OGH0002:1994:RS0060954`, 15Os152/94; 14Os24/95; 1995-04-04): »Die Vorführung eines der Hauptverhandlung vor dem Bezirksgericht ferngebliebenen Beschuldigten, der weder unter Aufforderung zum persönlichen Erscheinen (§§ 455 Abs 2, 459 StPO) noch unter Androhung der Vorführung (§ 221 Abs 1 in Verbindung mit § 447 StPO) gehörig geladen worden war, verletzt diesen im Grundrecht auf persönliche Freiheit.« Gerechnet in `vorfuehrungDesFerngebliebenen` (die Vorführung des ferngebliebenen Beschuldigten setzt die Aufforderung zum persönlichen Erscheinen oder die Androhung der Vorführung voraus, sonst ausgeschlossen).
* § 455, OGH **RS0097931** (`ECLI:AT:OGH0002:1956:RS0097931`, 5Os459/56 (5Os460/56); 8Os297/59 (8Os298/59 - 8Os300/59); 9Os96/75; 12Os16/81; 1981-05-21): »Bescheinigt der Beschuldigte ein erhebliches, seinem Erscheinen bei der Hauptverhandlung entgegenstehendes Hindernis, so ist seinem Vertagungsantrag stattzugeben.« Gerechnet in `vertagungAufAntrag` (bei bescheinigtem erheblichem Hindernis ist dem Vertagungsantrag stattzugeben).
* § 455, OGH **RS0101694** (`ECLI:AT:OGH0002:1971:RS0101694`, 10Os232/71 (10Os233/71, 10Os234/71, 10Os235/71); 13Os134/96; 1996-09-18): »Der nur auf Grund der Spezialvollmacht des § 455 Abs 3 StPO in einer Hauptverhandlung zur Vertretung befugte Machthaber kann außerhalb der Hauptverhandlung weder Rechtsmittel ausführen noch auf diese verzichten.« Gerechnet in `machthaberBefugnis` (der Machthaber kann außerhalb der Hauptverhandlung weder Rechtsmittel ausführen noch darauf verzichten).
* § 455, OGH **RS0101696** (`ECLI:AT:OGH0002:1971:RS0101696`, 10Os232/71 (10Os233/71, 10Os234/71, 10Os235/71); 9Os36/76; 1976-04-28): »Das Gesetz räumt dem Beschuldigten nur ein, sich bei der Hauptverhandlung, nicht "im Verfahren" schlechthin vertreten zu lassen.« Gerechnet in `machthaberBefugnis` (die Vertretung ist nur bei der Hauptverhandlung eingeräumt, nicht im Verfahren schlechthin).
* § 455, OGH **RS0101697** (`ECLI:AT:OGH0002:1960:RS0101697`, 7Os71/60; 13Os134/96; 1996-09-18): »Die Durchführung der Hauptverhandlung kann in Abwesenheit des nicht gehörig vorgeladenen Beschuldigten auch dann nicht erfolgen, wenn er durch einen erschienenen Verteidiger vertreten ist, der aber nicht Machthaber im Sinne des § 455 Abs 3 StPO ist.« Gerechnet in `verhandlungInAbwesenheit` (die Hauptverhandlung in Abwesenheit des nicht gehörig vorgeladenen Beschuldigten ist auch bei einem erschienenen Verteidiger ausgeschlossen, der nicht Machthaber ist).
* § 455, OGH **RS0105877** (`ECLI:AT:OGH0002:1996:RS0105877`, 13Os134/96; 1996-09-18): »Ein Machthaber muß der Gerichtssprache mächtig sein. Eine Übersetzungshilfe ist hiefür in § 38a StPO nicht vorgesehen.« Gerechnet in `vertretungDurchMachthaber` (der Machthaber muss der Gerichtssprache mächtig sein, sonst ausgeschlossen).
* § 455, OGH **RS0105879** (`ECLI:AT:OGH0002:1996:RS0105879`, 13Os134/96; 11Os81/98; 1998-08-25): »Die §§ 79 Abs 1 und 3 sowie 454 StPO sehen die persönliche Vorladung des Beschuldigten zur Hauptverhandlung vor. Eine diesbezügliche mündliche Mitteilung an einen Machthaber erfüllt diese Voraussetzung nicht. Gemäß § 459 StPO ist die gehörige Vorladung des Beschuldigten unabdingbare Voraussetzung für die Durchführung der Hauptverhandlung in seiner Abwesenheit. Ohne Erfüllung dieser Bedingung darf auch bei Einschreiten eines Verteidigers oder Machthabers die Hauptverhandlung gegen den ausgebliebenen Beschuldigten nicht vorgenommen werden (SSt 19/157, 22/45 und 42/44).« Gerechnet in `verhandlungInAbwesenheit` (die gehörige Vorladung ist unabdingbare Voraussetzung der Hauptverhandlung in Abwesenheit, auch bei Einschreiten eines Verteidigers oder Machthabers; die Rechtssätze nennen §§ 79, 454 und 459 in früherer Fassung, Spannung unten).
* § 455, OGH **RS0113427** (`ECLI:AT:OGH0002:2000:RS0113427`, 13Os36/00; 13Os63/03; 2003-05-14): »Die nicht gesetzmäßige Vorladung des auf freiem Fuß befindlichen Angeklagten zum Gerichtstag zur öffentlichen Verhandlung über die Berufung, nämlich so, dass ihm wenigstens drei Tage zur Vorbereitung seiner Verteidigung frei bleiben, verletzt den Grundsatz des rechtlichen Gehörs. Die in der Äußerung zur Nichtigkeitsbeschwerde von der Verteidigerin mehrmals herausgestrichene Machthabervollmacht des Verteidigers (§ 41 Abs 4 MedienG, § 455 Abs 2 StPO) ändert daran nichts, weil sie nur zur Vertretung in der Hauptverhandlung, nicht aber zur Entgegennahme einer Vorladung zur Berufungsverhandlung berechtigt.« Gerechnet in `machthaberBefugnis` (die Machthabervollmacht berechtigt nur zur Vertretung in der Hauptverhandlung, nicht zur Entgegennahme der Ladung zur Berufungsverhandlung).

Gelesen und nicht übernommen:
* **§ 447:** RS0124396 (zum Rücktritt der Staatsanwaltschaft von der Anklage nach §§ 227 Abs 1, 447 in der alten Fassung: Rechtssatz zu früherer Fassung); RS0107447 (zur Angleichung der Ausfertigung nach der Berufungsentscheidung: Einzelfall); RS0073006 (zur Abwesenheit des Anklagevertreters nach §§ 447 Abs 1, 448 und dem StAG (Bezirksanwälte): Rechtssatz zu früherer Fassung).
* **§ 450:** RS0143685 (zum Maßstab der Überprüfung einer Unzuständigkeitsentscheidung (§§ 23, 292): keine Bedingung des § 450); RS0125311 (zum Verfahren vor dem Einzelrichter des Landesgerichts (§ 485) und zum Kompetenzkonflikt nach § 38: nicht Gegenstand); RS0101635 (zur Maßgeblichkeit des Anklagevorbringens für die sachliche Zuständigkeit: gerechnet im Modul `SachlicheZustaendigkeit`); RS0101633 (zum Senat des Untersuchungsrichters und des Dreirichtersenats (§ 13 Abs 3 in früherer Fassung): Rechtssatz zu früherer Fassung).
* **§ 451:** RS0091637 (zum fehlenden Anspruch auf Freispruch nach Z 3 statt Z 4 des § 259: Negativaussage ohne Bedingung); RS0091966 (zur Prozessökonomie bei § 42 StGB: Auslegungsgrundsatz ohne Bedingung); RS0100249 (zur Aufhebung einer Strafverfügung durch den Obersten Gerichtshof: Strafverfügung nicht im Paket).
* **§ 455:** RS0097792 (zur Beigebung eines Armenvertreters im Übertretungsverfahren: Rechtssatz zu früherer Fassung (§ 41)); RS0076135 (zu Sachen nach dem Umweltschutzgesetz und dem Machthaberverfahren: Einzelfall).
* **§ 457:** RS0119221 (zum Schlussvortrag des Verteidigers: keine Bedingung des § 457); RS0096432 (zur Durchführung der Hauptverhandlung in Abwesenheit des öffentlichen Anklägers: Rechtssatz zu § 457 in früherer Fassung (Anklägervortrag)); RS0096424 (zum Recht des Staatsanwalts auf Beteiligung nach § 31 zweiter Satz und § 457 in früherer Fassung); RS0096457 (zur Nichtigkeit bei Abwesenheit des Anklägers: Rechtssatz zu früherer Fassung); RS0107800 (zum Rechtspraktikanten als Bezirksanwalt (§ 4 Abs 3 StAG): Rechtssatz zu früherer Fassung); RS0096439 (der Rechtssatz nennt nur die Abwesenheit des öffentlichen Anklägers und eine Verschreibung des Termins: keine Aussage); RS0096429 (zur Anwesenheit des Anklägers bei der Urteilsverkündung und der Anmeldefrist nach § 466 Abs 2: andere Bestimmung); RS0096951 (zum Beginn der Hauptverhandlung und zum vermuteten Rücktritt des Privatanklägers nach § 46 Abs 3: Rechtssatz zu § 457 in früherer Fassung); RS0073016 (zur Abwesenheit des staatsanwaltschaftlichen Funktionärs: Rechtssatz zu früherer Fassung); RS0096965 (zur Erklärung des Privatanklägers, nicht verhandeln zu wollen (§ 46 Abs 3, nicht im Paket)).
* **§ 458:** RS0101784 (zur gekürzten Urteilsausfertigung nach § 458 Abs 2 und 3 in früherer Fassung: die Absätze bestehen nicht mehr); RS0101786 (zum Inhalt der gekürzten Ausfertigung nach § 458 Abs 3 in früherer Fassung: Rechtssatz zu früherer Fassung); RS0101750 (zum Protokolls- und Urteilsvermerk nach § 458 Abs 2 in früherer Fassung: Rechtssatz zu früherer Fassung); RS0106580 (zur gekürzten Ausfertigung bei mehreren Angeklagten nach § 458 Abs 2 in früherer Fassung: Rechtssatz zu früherer Fassung); RS0125032 (zur gekürzten Ausfertigung nach § 458 Abs 3 in früherer Fassung: Rechtssatz zu früherer Fassung); RS0100290 (zum Fehlen einer Voraussetzung des § 458 Abs 2 in früherer Fassung: Rechtssatz zu früherer Fassung); RS0101734 (zum Protokolls- und Urteilsvermerk: Rechtssatz zu § 458 in früherer Fassung); RS0123624 (zur gekürzten Ausfertigung nach § 458 Abs 3 in früherer Fassung: Rechtssatz zu früherer Fassung); RS0101752 (zum selbständigen Einziehungsverfahren nach dem Weingesetz und § 458 Abs 2 und 3 in früherer Fassung: Rechtssatz zu früherer Fassung).

## Spannungen

**Rechtssätze zu früherer Fassung (§ 457, § 458 Abs 2 und 3, Bezirksanwälte):** Viele Rechtssätze zu § 457 und § 458 stützen sich auf Fassungen, in denen § 457 den Vortrag der Anklage und § 458 weitere Absätze (gekürzte Ausfertigung, Protokolls- und Urteilsvermerk) enthielt; die geltende Fassung des § 457 hat einen Satz, die des § 458 zwei Sätze. Das Modell rechnet nur den geltenden Wortlaut und führt diese Rechtssätze als nicht übernommen.

**RS0098835 („Vergehen“):** Der Rechtssatz spricht von der Ansicht, dass die Tat ein Vergehen begründe; § 450 nennt die Zuständigkeit des Landesgerichts. Das Modell rechnet nach dem geltenden Wortlaut (Ansicht: das Landesgericht ist zuständig).

**RS0072997 („§ 481“):** Die Beschwerde gegen den Beschluss nach § 450 nennt der Rechtssatz noch nach § 481 an den Gerichtshof erster Instanz; RS0125314 (neuere Fassung) nennt das übergeordnete Gericht. Das Modell führt beide in einer Rechnung (`beschwerdeGegenUnzustaendigkeitsbeschluss`).

**RS0105879 und RS0101697 („§ 459“):** Die Rechtssätze nennen die gehörige Vorladung nach §§ 79, 454 und 459 in früherer Fassung als Voraussetzung der Abwesenheitsverhandlung; das Modell übernimmt den Satz als Voraussetzung (`verhandlungInAbwesenheit`), die geltende Voraussetzung der persönlich zugestellten Ladung steht in `VerfahrenGegenAbwesende`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚soweit im Folgenden nichts anderes bestimmt wird‘ (§ 447):** keine harte Grenze: hinreichend, die Wertung wirkt in jedem Zweig (`schoeffengerichtVorschriftGilt`, `vierzehntesHauptstueckGilt`).
* **‚an die Stelle einer Frist von acht Tagen eine solche von drei Tagen‘ (§ 455 Abs 1):** Die Frist von 14 Tagen bei längerer Hauptverhandlung (§ 221 Abs 4) bleibt (Lesart); der Verzicht auf die Vorbereitungsfrist ist eine Wertung (`vorbereitungsfristBleibt`).
* **‚mit Zustimmung des Angeklagten‘ (§ 451 Abs 3):** notwendige Bedingung: ohne Zustimmung ist die sofortige Verhandlung ausgeschlossen.
* **‚binnen eines Tages‘ (§ 458 Satz 1):** Die Aussetzung bis auf den folgenden Tag: Der Tag der Verhandlung oder der folgende Tag.
* **‚auch auszuschließen‘ (§ 456):** Die Gründe des § 229 bleiben; § 456 fügt einen Fall hinzu.

## Befunde

* **Verweisungen (`unzustaendigkeit_450_beispiele`, `sonstige_456_bis_458_beispiele`):** das Schöffenverfahren und das 14. Hauptstück, soweit nichts anderes bestimmt ist.
* **Unzuständigkeit (`unzustaendigkeit_450_beispiele`):** Beschluss vor, Urteil nach der Anordnung der Hauptverhandlung; Beschwerde ohne aufschiebende Wirkung beim Bezirksgericht; Privatanklage wegen Offizialdelikts.
* **Strafantrag und Einstellung (`strafantrag_451_beispiele`, `angaben_vollstaendig_gdw`):** Angaben des § 211 Abs 1; Ausfertigungen; Einstellung auch nach § 42 StGB; sofortige Verhandlung nur mit Zustimmung.
* **Vorbereitungsfrist und Machthaber (`machthaber_455_beispiele`, `drei_statt_acht_tage`):** drei Tage (14 im Fall des § 221 Abs 4); der Machthaber nur in der Hauptverhandlung; Abwesenheitsverhandlung nur bei gehöriger Vorladung.
* **§§ 456 bis 458 (`sonstige_456_bis_458_beispiele`):** Ausschluss der Öffentlichkeit, Selbstverteidigung, Aussetzung bis zum folgenden Tag.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur offen). Tage sind Nat-Tage des Fristkalenders (`Fristende.Fristkalender`).

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 71 Mutanten, 69 gültig, 65 getötet, 4 überlebt, 2 ungültig. Alle vier Überlebenden sind gleichwertig: in `fehlendeAngabenImStrafantrag` die Eingabe von `AnklageErhebung.fehlendeBestandteile` (sie betrifft nur Bestandteile, die der Filter auf die Angaben des § 211 Abs 1 entfernt), zweimal die Operanden von `Wertung.oder` in `einstellungMitBeschluss`, und Ereignis und Tage in `vorbereitungsfristBleibt` vertauscht (`Fristberechnung84.fristende` bildet zuerst die Summe). Keine Sätze ohne brechenden Mutanten (0 von 6); `fehlendeAngabenImStrafantrag` hat für das Werkzeug keinen Killer (gleichwertig). Für sieben Definitionen hat das Werkzeug keinen gültigen Mutanten (`schoeffengerichtVorschriftGilt`, `unzustaendigkeitsausspruch`, `beschwerdeGegenUnzustaendigkeitsbeschluss`, `aufhebungDesGesetzwidrigenBeschlusses`, `erledigungDerPrivatanklage`, `machthaberBefugnis`, `vertagungAufAntrag`); je ein Mutant von Hand wurde getötet. Siehe den Bericht zum Paket (`reviews/2026-12-21-stpo-paket-17.md`).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`) oder unten als nicht modelliert genannt. Nicht gerechnet: der Inhalt der Vorschriften des Schöffenverfahrens und des 14. Hauptstücks (Module zu §§ 220 ff), die Wirkung der Zustimmung und des Geständnisses im Einzelnen, die Unverzüglichkeit der Zustellung des Strafantrags (§ 451 Abs 1 Satz 3: kein Maß im Text).

* @nicht-modelliert p451/abs3/satz2: Anmerkung ohne Rechtsinhalt: Abs 4 aufgehoben durch BGBl I 93/2007 (§ 451 Abs 3 Satz 2: „…“)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 447 StPO, § 450 StPO, § 451 StPO, § 455 StPO, § 456 StPO, § 457 StPO, § 458 StPO, § 211 StPO, § 221 StPO, OGH RS0132703, RS0125314, RS0091400, RS0101694, RS0105877 | `unzustaendigkeit_450_beispiele`, `angaben_vollstaendig_gdw`, `strafantrag_451_beispiele`, `drei_statt_acht_tage`, `machthaber_455_beispiele`, `sonstige_456_bis_458_beispiele`

namespace AustrianLawLean.StPO.HauptverfahrenBezirksgericht

open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.AnklageErhebung (Anklageschrift Bestandteil fehlendeBestandteile)
open AustrianLawLean.StPO.RechtsmittelBerechtigte (Rechtsmittelwerber)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.VorbereitungHauptverhandlung (Zaehlung mindestfristEnde mindestfristGewahrt vorbereitungstage)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 447: Verweisung auf das Verfahren vor dem Schöffengericht -/

/-- § 447: Für das Hauptverfahren vor dem Bezirksgericht gelten die Bestimmungen für das Verfahren vor dem Landesgericht als Schöffengericht, „soweit im Folgenden nichts anderes bestimmt wird“. Eine Vorschrift des Schöffenverfahrens gilt (`besteht`), wenn das Folgende (§§ 450 bis 458) für sie nichts anderes bestimmt; bestimmt es anderes, ist sie nicht geregelt (`nichtGeregelt`); ob etwas anderes bestimmt ist, ist Eingabe.
    * @key p447/t1 -/
def schoeffengerichtVorschriftGilt (folgendesBestimmtAnderes : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.nicht folgendesBestimmtAnderes)

/-! ## § 450: Unzuständigkeit des Bezirksgerichts -/

/-- Der Zeitpunkt der Entscheidung des Bezirksgerichts über seine sachliche Unzuständigkeit. -/
inductive Unzustaendigkeitszeitpunkt where
  /-- Vor der Anordnung der Hauptverhandlung. -/
  | vorAnordnungDerHauptverhandlung
  /-- Nach der Anordnung der Hauptverhandlung. -/
  | nachAnordnungDerHauptverhandlung
  deriving DecidableEq, Repr

/-- Die Form des Ausspruchs der Unzuständigkeit. -/
inductive Unzustaendigkeitsform where
  /-- Ein Beschluss. -/
  | beschluss
  /-- Ein Urteil. -/
  | urteil
  deriving DecidableEq, Repr

/-- § 450 Satz 1 mit RS0132703 und RS0098835: Ist das Bezirksgericht der Ansicht, dass das Landesgericht zuständig sei, hat es vor Anordnung der Hauptverhandlung seine sachliche Unzuständigkeit mit Beschluss auszusprechen (`besteht`, wenn es dieser Ansicht ist). Nach der Anordnung der Hauptverhandlung kommt ein Beschluss nicht mehr in Betracht (RS0132703: ausgeschlossen); gelangt das Bezirksgericht erst in der Hauptverhandlung zu dieser Ansicht, hat es ein Unzuständigkeitsurteil zu fällen (RS0098835: `besteht`). Vor der Anordnung sagt § 450 über das Urteil nichts (`nichtGeregelt`). Die Ansicht ist eine Wertung (der Rechtssatz RS0098835 spricht noch vom Vergehen, Spannung im Modulkopf).
    * @key p450/t1/satz1 -/
def unzustaendigkeitsausspruch (z : Unzustaendigkeitszeitpunkt) (f : Unzustaendigkeitsform) (ansichtLandesgerichtZustaendig : Wertung) : Ausgang :=
  match z, f with
  | .vorAnordnungDerHauptverhandlung, .beschluss => vonWertungHinreichend ansichtLandesgerichtZustaendig
  | .nachAnordnungDerHauptverhandlung, .beschluss => .ausgeschlossen
  | .nachAnordnungDerHauptverhandlung, .urteil => vonWertungHinreichend ansichtLandesgerichtZustaendig
  | .vorAnordnungDerHauptverhandlung, .urteil => .nichtGeregelt

/-- § 450 Satz 2: Sobald die Entscheidung rechtswirksam geworden ist, hat der Ankläger die für die Fortführung des Verfahrens erforderlichen Anträge zu stellen (`besteht`); vorher sagt der Satz nichts.
    * @key p450/t1/satz2 -/
def antraegeDesAnklaegers (entscheidungRechtswirksam : Bool) : Ausgang :=
  if entscheidungRechtswirksam then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0072997, RS0125314) zu § 450: Gegen den Beschluss steht dem Beschuldigten und dem Ankläger (Staatsanwaltschaft, Privatankläger) die Beschwerde an das übergeordnete Gericht zu (`besteht`); für andere sagen die Rechtssätze nichts. RS0072997 nennt noch die Beschwerde nach § 481 an den Gerichtshof erster Instanz (Spannung im Modulkopf).
    * Rechtsprechung zu § 450. -/
def beschwerdeGegenUnzustaendigkeitsbeschluss (b : Rechtsmittelwerber) : Ausgang :=
  match b with
  | .angeklagter | .staatsanwaltschaft | .privatanklaeger => .besteht
  | _ => .nichtGeregelt

/-- Rechtsprechung (RS0125314) zu § 450: Das Rechtsmittel hat nur im Verfahren vor dem Einzelrichter des Landesgerichts aufschiebende Wirkung (`besteht`), im Verfahren vor dem Bezirksgericht nicht (ausgeschlossen).
    * Rechtsprechung zu § 450. -/
def aufschiebendeWirkungDerBeschwerde (imVerfahrenVorDemEinzelrichterDesLandesgerichts : Bool) : Ausgang :=
  if imVerfahrenVorDemEinzelrichterDesLandesgerichts then .besteht else .ausgeschlossen

/-- Rechtsprechung (RS0108369) zu § 450: Widerspricht der Beschluss des Bezirksgerichts auf Abtretung der Strafsache an den Gerichtshof erster Instanz dem Gesetz, hat er sich zum Nachteil des Beschuldigten ausgewirkt und ist ersatzlos aufzuheben, dem Bezirksgericht ist die Verfahrensfortführung aufzutragen (`besteht`).
    * Rechtsprechung zu § 450. -/
def aufhebungDesGesetzwidrigenBeschlusses (beschlussWidersprichtDemGesetz : Wertung) : Ausgang :=
  vonWertungHinreichend beschlussWidersprichtDemGesetz

/-- Wie das Bezirksgericht die Privatanklage wegen eines Offizialdelikts, das in die Zuständigkeit des Landesgerichts fällt, erledigt. -/
inductive ErledigungDerPrivatanklage where
  /-- Mit dem Beschluss nach § 450. -/
  | unzustaendigkeitsbeschluss
  /-- Mit der Einstellung nach § 451 Abs 2. -/
  | einstellungNachParagraph451Abs2
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0106263) zu § 450: Erhebt ein Privatankläger beim Bezirksgericht Privatanklage wegen eines in die Landesgerichtszuständigkeit fallenden Offizialdelikts, hat das Bezirksgericht mit Beschluss seine sachliche Unzuständigkeit auszusprechen (`besteht`); eine Einstellung nach § 451 Abs 2 kommt nicht in Betracht (ausgeschlossen).
    * Rechtsprechung zu § 450. -/
def erledigungDerPrivatanklage (offizialdeliktDerLandesgerichtszustaendigkeit : Wertung) (e : ErledigungDerPrivatanklage) : Ausgang :=
  match e with
  | .unzustaendigkeitsbeschluss => vonWertungHinreichend offizialdeliktDerLandesgerichtszustaendigkeit
  | .einstellungNachParagraph451Abs2 =>
    match offizialdeliktDerLandesgerichtszustaendigkeit with
    | .ja => .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Beispiele zu §§ 447 und 450: Die Verweisung (soweit nichts anderes bestimmt); der Unzuständigkeitsausspruch nach Zeitpunkt und Form; die Anträge; die Beschwerde und ihre aufschiebende Wirkung; die Aufhebung; die Privatanklage wegen eines Offizialdelikts. -/
theorem unzustaendigkeit_450_beispiele :
    schoeffengerichtVorschriftGilt .nein = .besteht ∧ schoeffengerichtVorschriftGilt .ja = .nichtGeregelt ∧ schoeffengerichtVorschriftGilt .offen = .offen ∧
    unzustaendigkeitsausspruch .vorAnordnungDerHauptverhandlung .beschluss .ja = .besteht ∧
    unzustaendigkeitsausspruch .vorAnordnungDerHauptverhandlung .beschluss .nein = .nichtGeregelt ∧
    unzustaendigkeitsausspruch .nachAnordnungDerHauptverhandlung .beschluss .ja = .ausgeschlossen ∧
    unzustaendigkeitsausspruch .nachAnordnungDerHauptverhandlung .urteil .ja = .besteht ∧
    unzustaendigkeitsausspruch .vorAnordnungDerHauptverhandlung .urteil .ja = .nichtGeregelt ∧
    unzustaendigkeitsausspruch .vorAnordnungDerHauptverhandlung .beschluss .offen = .offen ∧
    antraegeDesAnklaegers true = .besteht ∧ antraegeDesAnklaegers false = .nichtGeregelt ∧
    beschwerdeGegenUnzustaendigkeitsbeschluss .angeklagter = .besteht ∧ beschwerdeGegenUnzustaendigkeitsbeschluss .staatsanwaltschaft = .besteht ∧
    beschwerdeGegenUnzustaendigkeitsbeschluss .privatanklaeger = .besteht ∧ beschwerdeGegenUnzustaendigkeitsbeschluss .privatbeteiligter = .nichtGeregelt ∧
    aufschiebendeWirkungDerBeschwerde true = .besteht ∧ aufschiebendeWirkungDerBeschwerde false = .ausgeschlossen ∧
    aufhebungDesGesetzwidrigenBeschlusses .ja = .besteht ∧ aufhebungDesGesetzwidrigenBeschlusses .nein = .nichtGeregelt ∧
    erledigungDerPrivatanklage .ja .unzustaendigkeitsbeschluss = .besteht ∧ erledigungDerPrivatanklage .ja .einstellungNachParagraph451Abs2 = .ausgeschlossen ∧
    erledigungDerPrivatanklage .nein .einstellungNachParagraph451Abs2 = .nichtGeregelt ∧
    erledigungDerPrivatanklage .offen .einstellungNachParagraph451Abs2 = .offen := by decide

/-! ## § 451: Strafantrag, Einstellung und sofortige Verhandlung -/

/-- Die Bestandteile des Strafantrags, die § 451 Abs 1 Satz 1 aus § 211 Abs 1 übernimmt: die Angaben zur Person (Z 1), die Tat mit gesetzlicher Bezeichnung (Z 2) und die übrigen Strafgesetze (Z 3). -/
def angabenDesParagraph211Abs1 : List Bestandteil :=
  [Bestandteil.angabenZurPerson, .tatUndBezeichnung, .uebrigeStrafgesetze]

/-- § 451 Abs 1 Satz 1: Der Strafantrag hat die im § 211 Abs 1 angeführten Angaben zu enthalten. Welche davon dem Antrag fehlen, rechnet die Brücke zu `AnklageErhebung.fehlendeBestandteile` (nur die Angaben des Abs 1, nicht die Anträge und Beweise des Abs 2).
    * @key p451/abs1/satz1 -/
def fehlendeAngabenImStrafantrag (a : Anklageschrift) : List Bestandteil :=
  (fehlendeBestandteile a .nein).filter (fun b => b ∈ angabenDesParagraph211Abs1)

/-- Der Strafantrag enthält die Angaben des § 211 Abs 1 genau dann, wenn ihm keine davon fehlt. -/
theorem angaben_vollstaendig_gdw (a : Anklageschrift) :
    fehlendeAngabenImStrafantrag a = [] ↔
      (a.enthaelt .angabenZurPerson = true ∧ a.enthaelt .tatUndBezeichnung = true ∧ a.enthaelt .uebrigeStrafgesetze = true) := by
  unfold fehlendeAngabenImStrafantrag
  rw [List.filter_eq_nil_iff]
  simp only [fehlendeBestandteile, List.mem_filter, decide_eq_true_eq]
  constructor
  · intro h
    have key : ∀ x : Bestandteil, x ∈ angabenDesParagraph211Abs1 → a.enthaelt x = true := by
      intro x hx
      cases hc : a.enthaelt x with
      | true => rfl
      | false =>
        refine (h x ⟨?_, ?_⟩ hx).elim
        · cases x <;> simp_all [angabenDesParagraph211Abs1]
        · cases x <;> simp_all [AustrianLawLean.StPO.AnklageErhebung.pflichtbestandteil, angabenDesParagraph211Abs1]
    exact ⟨key _ (by simp [angabenDesParagraph211Abs1]), key _ (by simp [angabenDesParagraph211Abs1]), key _ (by simp [angabenDesParagraph211Abs1])⟩
  · rintro ⟨h1, h2, h3⟩ x ⟨hx, hp⟩ hm
    cases x <;> simp_all [AustrianLawLean.StPO.AnklageErhebung.pflichtbestandteil, angabenDesParagraph211Abs1]

/-- Die Ausfertigungen des Strafantrags nach § 451 Abs 1 Satz 3: Er ist in so vielen Ausfertigungen zu überreichen, dass jedem der Angeklagten eine Ausfertigung zugestellt und eine bei den Akten zurückbehalten werden kann: mindestens eine mehr als Angeklagte. Dass der Antrag dem Angeklagten „unverzüglich“ zuzustellen ist, rechnet das Modell nicht (kein Maß im Text).
    * @key p451/abs1/satz3 -/
def ausfertigungenGenuegen (angeklagte ausfertigungen : Nat) : Bool := decide (angeklagte + 1 ≤ ausfertigungen)

/-- Rechtsprechung (RS0120889) zu § 451 Abs 1 Satz 2: Aus einem Verstoß gegen die Formvorschrift (Angabe der Beweismittel) ist die Vermutung des Verfolgungsrücktritts des Privatanklägers nach § 46 Abs 3 nicht abzuleiten (ausgeschlossen).
    * @key p451/abs1/satz2 -/
def vermutungDesRuecktritts (verstossGegenDieAngabeDerBeweismittel : Bool) : Ausgang :=
  if verstossGegenDieAngabeDerBeweismittel then .ausgeschlossen else .nichtGeregelt

/-- § 451 Abs 2: Ist der Richter der Überzeugung, dass die Tat vom Gesetz nicht mit Strafe bedroht ist oder dass Umstände vorliegen, durch die die Strafbarkeit aufgehoben oder die Verfolgung wegen der Tat ausgeschlossen ist, hat er das Verfahren mit Beschluss einzustellen (`besteht`). Die Überzeugung ist eine Wertung. Mit RS0091400 gehört dazu auch die Einstellung wegen der Voraussetzungen des § 42 StGB, wenn sich das Gericht davon außerhalb der Hauptverhandlung überzeugt.
    * @key p451/abs2 -/
def einstellungMitBeschluss (tatNichtMitStrafeBedroht strafbarkeitAufgehobenOderVerfolgungAusgeschlossen voraussetzungenDesParagraph42 : Wertung)
    (ueberzeugtAusserhalbDerHauptverhandlung : Bool) : Ausgang :=
  let ausDemWortlaut := Wertung.oder tatNichtMitStrafeBedroht strafbarkeitAufgehobenOderVerfolgungAusgeschlossen
  let wegenParagraph42 := if ueberzeugtAusserhalbDerHauptverhandlung then voraussetzungenDesParagraph42 else Wertung.nein
  vonWertungHinreichend (Wertung.oder ausDemWortlaut wegenParagraph42)

/-- Rechtsprechung (RS0074985) zu § 451 Abs 2: Sachverhaltsfeststellungen eines Beschlusses, mit dem das Strafverfahren nach § 451 Abs 2 eingestellt wird, sind keinesfalls Schulderkenntnisse im Sinn des § 270 Abs 2 Z 5 (ausgeschlossen).
    * Rechtsprechung zu § 451. -/
def einstellungsbeschlussAlsSchulderkenntnis (beschlussNachParagraph451Abs2 : Bool) : Ausgang :=
  if beschlussNachParagraph451Abs2 then .ausgeschlossen else .nichtGeregelt

/-- § 451 Abs 3 Satz 1: Wird dem Richter zugleich der Angeklagte vorgeführt und gesteht er die Tat, oder erscheinen der Ankläger und der Angeklagte zugleich vor dem Richter, und sind alle Beweismittel zur Hand, kann der Richter „mit Zustimmung des Angeklagten“ sogleich die Verhandlung vornehmen und das Urteil fällen. Ohne die Zustimmung ist es ausgeschlossen; mit ihr besteht die Befugnis (`besteht`), wenn die übrigen Voraussetzungen vorliegen, sonst sagt der Satz nichts.
    * @key p451/abs3/satz1 -/
def sofortigeVerhandlung (vorgefuehrt gesteht erscheinenAnklaegerUndAngeklagterZugleich alleBeweismittelZurHand zustimmungDesAngeklagten : Bool) : Ausgang :=
  if !zustimmungDesAngeklagten then .ausgeschlossen
  else if ((vorgefuehrt && gesteht) || erscheinenAnklaegerUndAngeklagterZugleich) && alleBeweismittelZurHand then .besteht
  else .nichtGeregelt

/-- Rechtsprechung (RS0111828) zu § 451: Wird der Bestrafungsantrag erst in der in Abwesenheit des Beschuldigten vorgenommenen Hauptverhandlung ausgedehnt, ist die Ausdehnung der Verhandlung und des Urteils darauf unzulässig (ausgeschlossen), weil § 263 nur bei Anwesenheit des Beschuldigten zum Tragen kommt.
    * Rechtsprechung zu § 451. -/
def ausdehnungDesAntragsInAbwesenheit (angeklagterAnwesend : Bool) : Ausgang :=
  if angeklagterAnwesend then .nichtGeregelt else .ausgeschlossen

/-- Rechtsprechung (RS0096042) zu § 451: Die Anordnung und Durchführung der Hauptverhandlung auch wegen eines Offizialdelikts lediglich auf Grund des Antrags einer nur zur Privatanklage berechtigten Person verletzt § 2 Abs 3 (ausgeschlossen).
    * Rechtsprechung zu § 451. -/
def verhandlungWegenOffizialdelikts (nurAufAntragEinesNurZurPrivatanklageBerechtigten : Bool) : Ausgang :=
  if nurAufAntragEinesNurZurPrivatanklageBerechtigten then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 451: Die Angaben des Strafantrags (Brücke zu § 211), die Ausfertigungen, die Rücktrittsvermutung, die Einstellung (auch wegen § 42 StGB), die sofortige Verhandlung (Zustimmung notwendig), die Ausdehnung in Abwesenheit und die Offizialdelikte. -/
theorem strafantrag_451_beispiele :
    ausfertigungenGenuegen 1 2 = true ∧ ausfertigungenGenuegen 1 1 = false ∧ ausfertigungenGenuegen 3 4 = true ∧
    vermutungDesRuecktritts true = .ausgeschlossen ∧ vermutungDesRuecktritts false = .nichtGeregelt ∧
    einstellungMitBeschluss .ja .nein .nein false = .besteht ∧ einstellungMitBeschluss .nein .ja .nein false = .besteht ∧
    einstellungMitBeschluss .nein .nein .ja true = .besteht ∧ einstellungMitBeschluss .nein .nein .ja false = .nichtGeregelt ∧
    einstellungMitBeschluss .nein .nein .nein true = .nichtGeregelt ∧ einstellungMitBeschluss .offen .nein .nein false = .offen ∧
    einstellungsbeschlussAlsSchulderkenntnis true = .ausgeschlossen ∧ einstellungsbeschlussAlsSchulderkenntnis false = .nichtGeregelt ∧
    sofortigeVerhandlung true true false true true = .besteht ∧ sofortigeVerhandlung false false true true true = .besteht ∧
    sofortigeVerhandlung true true false true false = .ausgeschlossen ∧ sofortigeVerhandlung true false false true true = .nichtGeregelt ∧
    sofortigeVerhandlung true true false false true = .nichtGeregelt ∧
    ausdehnungDesAntragsInAbwesenheit false = .ausgeschlossen ∧ ausdehnungDesAntragsInAbwesenheit true = .nichtGeregelt ∧
    verhandlungWegenOffizialdelikts true = .ausgeschlossen ∧ verhandlungWegenOffizialdelikts false = .nichtGeregelt := by decide

/-! ## § 455: Vorbereitungsfrist, Machthaber und Erscheinen -/

/-- § 455 Abs 1: § 221 ist mit der Maßgabe anzuwenden, dass an die Stelle einer Frist von acht Tagen eine solche von drei Tagen tritt. Die Frist von 14 Tagen bei einer Hauptverhandlung von längerer Dauer (§ 221 Abs 4) bleibt (Lesart: die Maßgabe ersetzt nur die Frist von acht Tagen).
    * @key p455/abs1 -/
def vorbereitungstageBezirksgericht (fallDesAbs4 : Bool) : Nat := if fallDesAbs4 then 14 else 3

/-- § 455 Abs 1: Ob dem Angeklagten die Vorbereitungsfrist (drei Tage) von der Zustellung der Ladung bis zur Verhandlung bleibt, „es sei denn, dass der Angeklagte auf eine Vorbereitungsfrist verzichtet“: Ein Verzicht macht die Frist entbehrlich (`ja`); sonst entscheidet die Fristrechnung von `VorbereitungHauptverhandlung.mindestfristGewahrt` mit den Enden vor und nach der Verschiebung. Ob ein Verzicht vorliegt, ist eine Wertung.
    * @key p455/abs1 -/
def vorbereitungsfristBleibt (k : Fristkalender) (z : Zaehlung) (fallDesAbs4 : Bool) (verzichtAufVorbereitungsfrist : Wertung) (zustellung verhandlung : Tag) : Wertung :=
  Wertung.oder verzichtAufVorbereitungsfrist (mindestfristGewahrt z (mindestfristEnde k zustellung (vorbereitungstageBezirksgericht fallDesAbs4)) verhandlung)

/-- § 455 Abs 1 gegenüber § 221 Abs 2: Die Frist ist um fünf Tage kürzer als die Frist von acht Tagen (`VorbereitungHauptverhandlung.vorbereitungstage`); im Fall des Abs 4 (14 Tage) bleibt sie gleich. -/
theorem drei_statt_acht_tage (f : Bool) :
    (f = false → vorbereitungstageBezirksgericht f + 5 = vorbereitungstage f) ∧ (f = true → vorbereitungstageBezirksgericht f = vorbereitungstage f) := by
  cases f <;> simp [vorbereitungstageBezirksgericht, vorbereitungstage]

/-- Beispiele zur Vorbereitungsfrist des § 455 Abs 1 (Zustellung Montag, 7. Dezember 2026; drei Tage enden Donnerstag, 10. Dezember): Verhandlung am 11. Dezember wahrt die Frist, am 10. Dezember nicht (Zählung nach dem Fristende); der Verzicht macht sie entbehrlich; ein Verzicht, der nicht feststeht, lässt es offen; im Fall des Abs 4 genügen drei Tage nicht (14 Tage); fällt das Ende auf einen Sonntag (Zustellung 24. Dezember, Ende 27. Dezember, verschoben auf Montag, 28. Dezember), bleibt es für den 28. Dezember offen. -/
theorem vorbereitungsfrist_455_beispiele :
    vorbereitungsfristBleibt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende false .nein
      (AustrianLawLean.AVG.Fristen.tagNr 2026 12 7) (AustrianLawLean.AVG.Fristen.tagNr 2026 12 11) = .ja ∧
    vorbereitungsfristBleibt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende false .nein
      (AustrianLawLean.AVG.Fristen.tagNr 2026 12 7) (AustrianLawLean.AVG.Fristen.tagNr 2026 12 10) = .nein ∧
    vorbereitungsfristBleibt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende false .ja
      (AustrianLawLean.AVG.Fristen.tagNr 2026 12 7) (AustrianLawLean.AVG.Fristen.tagNr 2026 12 10) = .ja ∧
    vorbereitungsfristBleibt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende false .offen
      (AustrianLawLean.AVG.Fristen.tagNr 2026 12 7) (AustrianLawLean.AVG.Fristen.tagNr 2026 12 10) = .offen ∧
    vorbereitungsfristBleibt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende true .nein
      (AustrianLawLean.AVG.Fristen.tagNr 2026 12 7) (AustrianLawLean.AVG.Fristen.tagNr 2026 12 11) = .nein ∧
    vorbereitungsfristBleibt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende true .nein
      (AustrianLawLean.AVG.Fristen.tagNr 2026 12 7) (AustrianLawLean.AVG.Fristen.tagNr 2026 12 22) = .ja ∧
    vorbereitungsfristBleibt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende false .nein
      (AustrianLawLean.AVG.Fristen.tagNr 2026 12 24) (AustrianLawLean.AVG.Fristen.tagNr 2026 12 28) = .offen := by
  decide +kernel

/-- Handlungen eines Machthabers (§ 455 Abs 2 und 3 mit RS0101694, RS0101696, RS0113427). -/
inductive Machthaberhandlung where
  /-- Eine Handlung in der Hauptverhandlung. -/
  | inDerHauptverhandlung
  /-- Das Ausführen eines Rechtsmittels außerhalb der Hauptverhandlung. -/
  | rechtsmittelAusfuehren
  /-- Der Verzicht auf ein Rechtsmittel außerhalb der Hauptverhandlung. -/
  | rechtsmittelverzicht
  /-- Die Entgegennahme der Vorladung zur Berufungsverhandlung. -/
  | ladungZurBerufungsverhandlung
  /-- Eine andere Handlung außerhalb der Hauptverhandlung. -/
  | andere
  deriving DecidableEq, Repr

/-- § 455 Abs 3 mit RS0101694, RS0101696 und RS0113427: Lässt sich der Angeklagte durch einen Machthaber vertreten, kommt diesem in der Hauptverhandlung die Stellung des Angeklagten zu (`besteht`). Das Gesetz räumt dem Beschuldigten nur ein, sich bei der Hauptverhandlung, nicht im Verfahren schlechthin vertreten zu lassen: Ein Machthaber kann außerhalb der Hauptverhandlung weder ein Rechtsmittel ausführen noch darauf verzichten und die Vorladung zur Berufungsverhandlung nicht entgegennehmen (ausgeschlossen); für andere Handlungen sagt das Gesetz nichts.
    * @key p455/abs3 -/
def machthaberBefugnis (h : Machthaberhandlung) : Ausgang :=
  match h with
  | .inDerHauptverhandlung => .besteht
  | .rechtsmittelAusfuehren | .rechtsmittelverzicht | .ladungZurBerufungsverhandlung => .ausgeschlossen
  | .andere => .nichtGeregelt

/-- § 455 Abs 2 Satz 1: Ist der Angeklagte nicht verhaftet, kann er sich, wenn er nicht persönlich erscheinen will, bei der Verhandlung durch einen Verteidiger als Machthaber vertreten lassen. Für den nicht verhafteten Angeklagten besteht die Befugnis (`besteht`), für den verhafteten sagt der Satz nichts. Mit RS0105877 muss der Machthaber der Gerichtssprache mächtig sein: Ist er es nicht, ist die Vertretung ausgeschlossen.
    * @key p455/abs2/satz1 -/
def vertretungDurchMachthaber (verhaftet : Bool) (machthaberGerichtssprachenmaechtig : Wertung) : Ausgang :=
  match vonWertungNotwendig machthaberGerichtssprachenmaechtig with
  | .ausgeschlossen => .ausgeschlossen
  | .offen => .offen
  | _ => if verhaftet then .nichtGeregelt else .besteht

/-- § 455 Abs 2 Satz 2: Dem Gericht steht es auch bei der Vertretung durch einen Machthaber zu, den Angeklagten unter Androhung der Zwangsfolgen zum persönlichen Erscheinen aufzufordern (`besteht`, wenn der Angeklagte nicht verhaftet ist und sich vertreten lässt); sonst sagt der Satz nichts.
    * @key p455/abs2/satz2 -/
def aufforderungZumPersoenlichenErscheinen (verhaftet vertretenDurchMachthaber : Bool) : Ausgang :=
  if !verhaftet && vertretenDurchMachthaber then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0105879, RS0101697) zu § 455: Die gehörige Vorladung des Beschuldigten ist unabdingbare Voraussetzung für die Durchführung der Hauptverhandlung in seiner Abwesenheit; ohne sie darf auch bei Einschreiten eines Verteidigers oder Machthabers die Hauptverhandlung gegen den ausgebliebenen Beschuldigten nicht vorgenommen werden (ausgeschlossen). Die Rechtssätze nennen §§ 79, 454 und 459 in früherer Fassung (Spannung im Modulkopf); ist er gehörig vorgeladen, sagen sie nichts.
    * Rechtsprechung zu § 455. -/
def verhandlungInAbwesenheit (gehoerigVorgeladen : Bool) : Ausgang :=
  if gehoerigVorgeladen then .nichtGeregelt else .ausgeschlossen

/-- Rechtsprechung (RS0060954) zu § 455: Die Vorführung eines der Hauptverhandlung ferngebliebenen Beschuldigten, der weder unter Aufforderung zum persönlichen Erscheinen noch unter Androhung der Vorführung gehörig geladen war, verletzt ihn im Grundrecht auf persönliche Freiheit: Sie ist ohne eines von beiden ausgeschlossen, sonst sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 455. -/
def vorfuehrungDesFerngebliebenen (aufgefordertZumPersoenlichenErscheinen androhungDerVorfuehrung : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (aufgefordertZumPersoenlichenErscheinen || androhungDerVorfuehrung))

/-- Rechtsprechung (RS0097931) zu § 455: Bescheinigt der Beschuldigte ein erhebliches, seinem Erscheinen bei der Hauptverhandlung entgegenstehendes Hindernis, ist seinem Vertagungsantrag stattzugeben (`besteht`). Das Hindernis ist eine Wertung.
    * Rechtsprechung zu § 455. -/
def vertagungAufAntrag (erheblichesHindernisBescheinigt : Wertung) : Ausgang :=
  vonWertungHinreichend erheblichesHindernisBescheinigt

/-- Beispiele zu § 455: Die Frist (drei Tage, 14 Tage im Fall des Abs 4, Verzicht), der Machthaber, die Aufforderung, die Abwesenheitsverhandlung, die Vorführung und die Vertagung. -/
theorem machthaber_455_beispiele :
    vorbereitungstageBezirksgericht false = 3 ∧ vorbereitungstageBezirksgericht true = 14 ∧
    machthaberBefugnis .inDerHauptverhandlung = .besteht ∧ machthaberBefugnis .rechtsmittelAusfuehren = .ausgeschlossen ∧
    machthaberBefugnis .rechtsmittelverzicht = .ausgeschlossen ∧ machthaberBefugnis .ladungZurBerufungsverhandlung = .ausgeschlossen ∧
    machthaberBefugnis .andere = .nichtGeregelt ∧
    vertretungDurchMachthaber false .ja = .besteht ∧ vertretungDurchMachthaber true .ja = .nichtGeregelt ∧
    vertretungDurchMachthaber false .nein = .ausgeschlossen ∧ vertretungDurchMachthaber true .nein = .ausgeschlossen ∧
    vertretungDurchMachthaber false .offen = .offen ∧
    aufforderungZumPersoenlichenErscheinen false true = .besteht ∧ aufforderungZumPersoenlichenErscheinen true true = .nichtGeregelt ∧
    aufforderungZumPersoenlichenErscheinen false false = .nichtGeregelt ∧
    verhandlungInAbwesenheit false = .ausgeschlossen ∧ verhandlungInAbwesenheit true = .nichtGeregelt ∧
    vorfuehrungDesFerngebliebenen false false = .ausgeschlossen ∧ vorfuehrungDesFerngebliebenen true false = .nichtGeregelt ∧
    vorfuehrungDesFerngebliebenen false true = .nichtGeregelt ∧
    vertagungAufAntrag .ja = .besteht ∧ vertagungAufAntrag .nein = .nichtGeregelt := by decide

/-! ## §§ 456 bis 458 -/

/-- § 456: In Privatanklagesachen ist die Öffentlichkeit auch auszuschließen, wenn der Ankläger einem darauf gerichteten Antrag des Angeklagten nicht entgegentritt. In der Privatanklagesache mit Antrag des Angeklagten und ohne Entgegentreten des Anklägers besteht die Pflicht zum Ausschluss (`besteht`); sonst sagt § 456 nichts (die Gründe des § 229 bleiben, „auch“). Das Entgegentreten ist eine Wertung.
    * @key p456/t1 -/
def ausschlussDerOeffentlichkeit (privatanklagesache antragDesAngeklagten : Bool) (anklaegerTrittEntgegen : Wertung) : Ausgang :=
  if privatanklagesache && antragDesAngeklagten then vonWertungHinreichend (Wertung.nicht anklaegerTrittEntgegen) else .nichtGeregelt

/-- § 457: Hat der Angeklagte keinen Verteidiger, nimmt er dessen Rechte im Hauptverfahren selbst wahr (`besteht`); hat er einen Verteidiger, sagt § 457 nichts.
    * @key p457/t1 -/
def rechteDesVerteidigersSelbstWahrnehmen (angeklagterHatVerteidiger : Bool) : Ausgang :=
  if angeklagterHatVerteidiger then .nichtGeregelt else .besteht

/-- § 458 Satz 1: Der Richter ist berechtigt, nach Schluss der Verhandlung die Fällung des Urteils bis auf den folgenden Tag auszusetzen: Ist der Tag der Urteilsfällung der Tag des Verhandlungsschlusses oder der folgende Tag, besteht die Befugnis (`besteht`); für einen späteren Tag sagt der Satz nichts (`nichtGeregelt`). Der folgende Tag ist der Kalendertag nach dem Verhandlungsschluss, von Hand als Summe mit eins gerechnet: Es ist keine Frist, deren Ende der Fristkalender verschiebt, sondern eine Befugnis, die Urteilsfällung „auf den folgenden Tag“ auszusetzen; ob ein freier Tag an die Stelle tritt, sagt der Satz nicht.
    * @key p458/t1/satz1 -/
def urteilsaussetzung (verhandlungsschluss urteilstag : Tag) : Ausgang :=
  if verhandlungsschluss ≤ urteilstag && urteilstag ≤ verhandlungsschluss + 1 then .besteht else .nichtGeregelt

/-- § 458 Satz 2: Im Übrigen gelten auch für die Verhandlung vor dem Bezirksgericht die Bestimmungen des 14. Hauptstücks: Eine Vorschrift des 14. Hauptstücks gilt (`besteht`), soweit das Folgende (Satz 1 und §§ 447 bis 457) nichts anderes bestimmt; bestimmt es anderes, ist sie nicht geregelt; für andere Vorschriften sagt der Satz nichts.
    * @key p458/t1/satz2 -/
def vierzehntesHauptstueckGilt (vorschriftImVierzehntenHauptstueck : Bool) (folgendesBestimmtAnderes : Wertung) : Ausgang :=
  if vorschriftImVierzehntenHauptstueck then vonWertungHinreichend (Wertung.nicht folgendesBestimmtAnderes) else .nichtGeregelt

/-- Beispiele zu §§ 456 bis 458. -/
theorem sonstige_456_bis_458_beispiele :
    ausschlussDerOeffentlichkeit true true .nein = .besteht ∧ ausschlussDerOeffentlichkeit true true .ja = .nichtGeregelt ∧
    ausschlussDerOeffentlichkeit false true .nein = .nichtGeregelt ∧ ausschlussDerOeffentlichkeit true false .nein = .nichtGeregelt ∧
    ausschlussDerOeffentlichkeit true true .offen = .offen ∧
    rechteDesVerteidigersSelbstWahrnehmen false = .besteht ∧ rechteDesVerteidigersSelbstWahrnehmen true = .nichtGeregelt ∧
    urteilsaussetzung 10 10 = .besteht ∧ urteilsaussetzung 10 11 = .besteht ∧ urteilsaussetzung 10 12 = .nichtGeregelt ∧ urteilsaussetzung 10 9 = .nichtGeregelt ∧
    vierzehntesHauptstueckGilt true .nein = .besteht ∧ vierzehntesHauptstueckGilt true .ja = .nichtGeregelt ∧
    vierzehntesHauptstueckGilt false .nein = .nichtGeregelt ∧ vierzehntesHauptstueckGilt true .offen = .offen := by decide

end AustrianLawLean.StPO.HauptverfahrenBezirksgericht
