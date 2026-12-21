import AustrianLawLean.StPO.AntragEinstellung
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StGB.Widerruf

/-!
# III. Widerruf einer bedingten Nachsicht (§§ 494a, 494b, 495, 496 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 494a (`NOR40250161`), § 494b (`NOR12030831`), § 495 (`NOR40250162`), § 496 (`NOR40235965`).

Das Modul rechnet, **welchen Ausspruch das erkennende Gericht bei einer Verurteilung wegen einer Tat vor Ablauf der Probezeit trifft** (§ 494a Abs 1: Unterbleiben des nachträglichen Strafausspruchs, Absehen vom Widerruf, nachträglicher Strafausspruch, Widerruf; Brücken zu `StGB.Widerruf.widerruf` für die Strafe und `StGB.Widerruf.widerruf54` für die Unterbringung), **welches Gericht den Widerruf aussprechen darf** (Abs 2: Grenzen für den Einzelrichter des Landesgerichts und das Bezirksgericht, Vorbehalt), **wen es hören muss und wann es davon absehen kann** (Abs 3), **in welcher Form entschieden wird** (Abs 4), **was zugleich mit dem Absehen vom Widerruf angeordnet werden kann** (Abs 6, Brücke zu `StGB.Widerruf.verlaengerungAbs3`) und **wen es zu verständigen hat** (Abs 7); ferner **die Widerrufspräklusion** (§ 494b), **welches Gericht außerhalb des § 494a über den Widerruf entscheidet und wen es hört** (§ 495: Abs 1 das Gericht der ersten Instanz, Abs 2 das Gericht des zuletzt rechtskräftigen Urteils bei nachträglicher Verurteilung, Abs 3 Anhörung) und **die Festnahme und Vorführung zur Mahnung** (§ 496: Haftfrist ein Monat, höchstens drei Monate). Brücken: `StGB.Widerruf.widerruf` (§ 53 StGB) und `StGB.Widerruf.widerruf54` (§ 54 StGB: Unterbringung und bedingte Entlassung aus der Anstalt) für die Widerrufsvoraussetzungen und `StGB.Widerruf.verlaengerungAbs3` für die Probezeitgrenzen. Die Fristen des § 496 rechnen über `AntragEinstellung.endeMitOderOhneVerschiebung`. Nicht gerechnet: die Voraussetzungen der §§ 15 und 16 JGG im Einzelnen (Eingaben) und der Inhalt der Weisungen.

Zitate:
* **§ 494a StPO:**
  * § 494a Abs 1 Satz 1: „Wird jemand wegen einer strafbaren Handlung verurteilt, die er vor Ablauf der Probezeit nach einem Schuldspruch unter Vorbehalt der Strafe, einer bedingten Nachsicht oder bedingten Entlassung begangen hat, so hat das erkennende Gericht nach den folgenden Bestimmungen vorzugehen:“
  * § 494a Abs 1 Z 1: „Liegen die Voraussetzungen für ein Unterbleiben des nachträglichen Ausspruches der Strafe (§§ 15, 16 JGG) vor, so ist auszusprechen, daß die neue Verurteilung für einen solchen Ausspruch keinen Anlaß bildet.“
  * § 494a Abs 1 Z 2: „Liegen die Voraussetzungen für das Absehen vom Widerruf einer bedingten Nachsicht oder bedingten Entlassung vor, so ist auszusprechen, daß von einem Widerruf aus Anlaß der neuen Verurteilung abgesehen wird.“
  * § 494a Abs 1 Z 3: „Liegen die Voraussetzungen für einen nachträglichen Ausspruch der Strafe (§§ 15, 16 JGG) vor, so ist die Strafe in einem Ausspruch so zu bemessen, wie wenn die Verurteilung wegen beider strafbarer Handlungen gemeinsam erfolgt wäre; im übrigen ist auszusprechen, daß in dem Verfahren, in dem der Schuldspruch unter Vorbehalt der Strafe ergangen ist, ein nachträglicher Strafausspruch nicht mehr in Betracht kommt.“
  * § 494a Abs 1 Z 4: „Liegen die Voraussetzungen für den Widerruf einer bedingten Nachsicht oder bedingten Entlassung vor, so ist der Widerruf auszusprechen.“
  * § 494a Abs 2 Satz 1: „Ein Ausspruch nach Abs. 1 Z. 4 steht dem Einzelrichter beim Landesgericht nur bei Strafen und Strafresten zu, die das Ausmaß von je fünf Jahren nicht übersteigen, und dem Bezirksgericht nur bei Strafen und Strafresten, die das Ausmaß von je einem Jahr nicht übersteigen.“
  * § 494a Abs 2 Satz 2: „Der Widerruf einer bedingten Entlassung aus einer Unterbringung nach § 21 Abs. 1 oder 2 StGB oder einer lebenslangen Freiheitsstrafe ist dem Landesgericht als Schöffen- oder Geschworenengericht vorbehalten.“
  * § 494a Abs 2 Satz 3: „Soweit das erkennende Gericht sonach eine Entscheidung nach Abs. 1 Z. 4 nicht treffen darf, hat es auszusprechen, daß die Entscheidung über den Widerruf dem Gericht vorbehalten bleibt, dem sonst die Entscheidung zukäme.“
  * § 494a Abs 3 Satz 1: „Vor der Entscheidung hat das Gericht den Ankläger, den Angeklagten und den Bewährungshelfer zu hören und Einsicht in die Akten über die frühere Verurteilung zu nehmen.“
  * § 494a Abs 3 Satz 2: „Von der Anhörung des Angeklagten kann abgesehen werden, wenn das Urteil in seiner Abwesenheit gefällt wird und ein Ausspruch nach Abs. 1 Z. 1 oder 2 erfolgt.“
  * § 494a Abs 3 Satz 3: „Von der Anhörung des Bewährungshelfers kann abgesehen werden, wenn das Gericht einen nachträglichen Strafausspruch oder einen Widerruf nicht in Betracht zieht.“
  * § 494a Abs 3 Satz 4: „Anstelle der Einsicht in die Akten kann sich das Gericht mit der Einsicht in eine Abschrift des früheren Urteils begnügen, wenn dieses eine ausreichende Grundlage für die Entscheidung nach Abs. 1 darzustellen vermag.“
  * § 494a Abs 4 Satz 1: „Die Entscheidungen nach Abs. 1 mit Ausnahme des Strafausspruches nach Z. 3 erster Satz sowie der Vorbehalt nach Abs. 2 ergehen mit Beschluß.“
  * § 494a Abs 4 Satz 2: „Der Beschluß ist gemeinsam mit dem Urteil zu verkünden und auszufertigen.“
  * § 494a Abs 4 Satz 3: „Der Beschluß und sein Unterbleiben können mit Beschwerde angefochten werden.“
  * § 494a Abs 6: „In einem Beschluß, mit dem vom Widerruf einer bedingten Nachsicht oder bedingten Entlassung abgesehen wird, kann das erkennende Gericht auch die Probezeit verlängern; zugleich mit einem Ausspruch nach Abs. 1 Z 1 oder 2 können auch Weisungen erteilt, die Bewährungshilfe angeordnet und familien- oder jugendwohlfahrtsrechtliche Verfügungen getroffen werden (§§ 53 Abs. 3, 54 Abs. 2 StGB, 15 Abs. 2 JGG).“
  * § 494a Abs 7: „Das erkennende Gericht hat unverzüglich alle Gerichte zu verständigen, deren Vorentscheidungen von einer Entscheidung nach den vorstehenden Bestimmungen betroffen sind.“
* **§ 494b StPO:**
  * § 494b: „Hat das erkennende Gericht bei der Urteilsfällung einen Ausspruch nach § 494a Abs. 1 Z 3 oder 4 zu Unrecht unterlassen oder im Fall eines Ausspruches nach § 494a Abs. 1 Z 2 die Probezeit nicht verlängert und hat der Ankläger das Unterbleiben einer solchen Entscheidung nicht angefochten, so darf ein nachträglicher Ausspruch der Strafe, ein Widerruf der bedingten Nachsicht oder Entlassung oder eine Verlängerung der Probezeit aus Anlaß der neuen Verurteilung nicht mehr erfolgen, sofern die frühere Verurteilung oder die bedingte Entlassung aktenkundig war.“
* **§ 495 StPO:**
  * § 495 Abs 1: „Außer in den Fällen des § 494a entscheidet über den Widerruf der bedingten Nachsicht einer Strafe oder eines Strafteiles, der Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher oder einer Rechtsfolge das Gericht in nichtöffentlicher Sitzung mit Beschluß, das in jenem Verfahren, in dem die bedingte Nachsicht ausgesprochen worden ist, in erster Instanz erkannt hat.“
  * § 495 Abs 2: „Die Beschlußfassung über einen Widerruf bei nachträglicher Verurteilung (§ 55 StGB) obliegt unter Gerichten gleicher Ordnung jenem, dessen Urteil eine bedingte Nachsicht enthält und zuletzt rechtskräftig wurde; unter Gerichten verschiedener Ordnung entscheidet jenes höherer Ordnung, dessen Urteil eine bedingte Nachsicht enthält und zuletzt rechtskräftig wurde.“
  * § 495 Abs 3 Satz 1: „Vor der Entscheidung hat das Gericht den Ankläger, den Verurteilten und den Bewährungshelfer zu hören und eine Strafregisterauskunft einzuholen.“
  * § 495 Abs 3 Satz 2: „Von der Anhörung des Verurteilten kann abgesehen werden, wenn sich erweist, daß sie ohne unverhältnismäßigen Aufwand nicht durchführbar ist.“
* **§ 496 StPO:**
  * § 496 Abs 1 Satz 1: „Wenn auf Grund bestimmter Tatsachen anzunehmen ist, dass die bedingte Nachsicht einer Strafe oder eines Strafteils widerrufen werde, und der Verurteilte aus diesem Grund flüchten werde (§ 173 Abs. 2 Z 1 und Abs. 3), ist seine Festnahme zulässig, zu der die Kriminalpolizei von sich aus berechtigt ist, wenn wegen Gefahr im Verzug eine Anordnung der Staatsanwaltschaft nicht rechtzeitig eingeholt werden kann.“
  * § 496 Abs 1 Satz 2: „Für das weitere Verfahren gelten die im 9. Hauptstück enthaltenen Bestimmungen sinngemäß mit der Maßgabe, dass die Haftfrist einen Monat beträgt.“
  * § 496 Abs 1 Satz 3: „Über drei Monate hinaus darf die Haft in keinem Fall aufrecht erhalten werden.“
  * § 496 Abs 2 Satz 1: „Wenn auf Grund bestimmter Tatsachen anzunehmen ist, dass ein Verurteilter, der unter gerichtlicher Aufsicht nach § 52a oder § 52b StGB steht, ihm erteilte Weisungen nicht befolgt oder sich dem Einfluss des Bewährungshelfers entzieht, ist die Vorführung des Verurteilten zur sofortigen Erteilung einer förmlichen Mahnung zulässig.“
  * § 496 Abs 2 Satz 2: „Zur Vorführung ist die Kriminalpolizei von sich aus berechtigt, wenn wegen Gefahr im Verzug eine Anordnung des Gerichts nicht rechtzeitig eingeholt werden kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph, RIS-Pause 1 s). Treffer: § 494a: 106 (gelesen: 10), § 494b: 6 (gelesen: 6), § 495: 27 (gelesen: 10), § 496: 3 (gelesen: 3). **Die weiteren Treffer zu § 494a (96) und § 495 (17) sind nicht gelesen.** Nicht abgefragt: VwGH und VfGH.
* §§ 494a, 494b und 495, OGH **RS0101961** (`ECLI:AT:OGH0002:1989:RS0101961`, 12Os25/89; 12Os141/89 (12Os142/89); 14Os33/90 (14Os34/90); 12Os41/91 (12Os42/91); 11Os70/94; 11Os140/97 (11Os141/97); 11Os95/98; 12Os159/98; 14Os20/99; 15Os138/99; 12Os126/03 (12Os127/03; 12Os128/03; 12Os129/03); 14Os34/05i; 13Os118/05k; 15Os45/06s; 13Os106/06x; 13Os109/07i (13Os110/07m); 11Os53/09t (11Os54/09i; 11Os55/09m; 11Os56/09h; 11Os57/09f); 12Os16/19y (12Os17/19w; 12Os18/19t; 12Os19/19i); 15Os145/21v; 14Os30/22a; 11Os54/23k (11Os55/23g; 11Os56/23d; 11Os57/23a); 14Os51/24t; 12Os114/24t; 2024-11-19): »Von der Anhörung des Angeklagten darf das Gericht nur bei Fällung eines Abwesenheitsurteils dann absehen, wenn nach § 494a Abs 1 Z 1 oder 2 StPO kein Widerruf erfolgt. Ist das Gericht zur Anhörung nicht in der Lage und fällt es ein Abwesenheitsurteil, dann kommt die Entscheidung dem sonst nach § 495 Abs 1 StPO zuständigen Gericht zu. Einen förmlichen Vorbehaltsbeschluss nach § 494a Abs 2, letzter Satz, StPO hat das erkennende Gericht allerdings nur im Fall seiner sachlichen Unzuständigkeit zu fassen. Wäre es hingegen sachlich für einen Widerrufsbeschluss zuständig, so hat es davon nach Fällung des Abwesenheitsurteils ohne Vorbehaltsbeschluss Abstand zu nehmen, wobei diesfalls die Bestimmung des § 494b StPO einen Widerruf durch das sonst zuständige Gericht nicht ausschließt.« Gerechnet in `absehenVomAngeklagten` (Abwesenheitsurteil: Absehen von der Anhörung des Angeklagten nur bei Z 1 oder Z 2) und `vorbehaltsausspruch` (Vorbehaltsbeschluss nur bei sachlicher Unzuständigkeit; sonst kein Vorbehalt).
* §§ 494a und 495, OGH **RS0101952** (`ECLI:AT:OGH0002:1992:RS0101952`, 15Os161/91 (15Os162/91); 14Os20/99; 15Os138/99; 13Os106/06x; 12Os29/16f; 2016-05-12): »Gemäß § 494a Abs 3 erster Satz StPO ist das Gericht im Widerrufsverfahren (ua) zum Parteiengehör verpflichtet. Wird ein solches Verfahren in Abwesenheit des Angeklagten durchgeführt (§ 459 StPO), kann gemäß § 494a Abs 3 zweiter Satz StPO von der Anhörung des Angeklagten abgesehen werden, wenn ein Ausspruch nach § 494a Abs 1 Z 1 oder Z 2 StPO erfolgt. Aber auch im Falle der Z 3 leg cit erweist sich - sofern die Durchführung eines derartigen Verfahrens nicht ohnedies unzulässig ist (§ 32 Abs 2 JGG) - die Anhörung des Angeklagten in einem gemäß § 459 StPO durchgeführten Verfahren entbehrlich, weil die Z 3 der Sache nach - ähnlich der Bestimmung des § 40 StGB - lediglich eine Strafbemessungsvorschrift darstellt. Hingegen darf ohne Anhörung des Angeklagten und damit im Abwesenheitsverfahren eine Entscheidung gemäß der Z 4 des § 494a Abs 1 StPO durch das Gericht, das über die in der Probezeit begangene neue Straftat erkennt, nicht erfolgen. Vielmehr ist in einem solchen Fall das Gericht, das die bedingt nachgesehene Sanktion ausgesprochen hat, zu deren Widerruf zuständig (§ 495 Abs 1 StPO).« Gerechnet in `absehenVomAngeklagten` (Z 3 im Abwesenheitsverfahren: Lesart, ob die Anhörung entbehrlich ist; steht gegen RS0101961, Spannung unten).
* § 494a, OGH **RS0110296** (`ECLI:AT:OGH0002:1998:RS0110296`, 11Os79/98 (11Os80/98); 14Os51/24t; 2024-07-31): »Analog zu der für das Abwesenheitsurteil in § 494 a Abs 3 zweiter Satz StPO ausdrücklich eingeräumten Möglichkeit kann auch im Fall eines Ausspruches nach Abs 1 Z 1 oder Z 2 des § 494 a StPO in einer Strafverfügung von der Anhörung des Beschuldigten abgesehen werden. Dem Gesetz ist weder aus der Bestimmung des § 494 a Abs 3 StPO noch aus der - gleichfalls nur Widerrufsentscheidungen betreffenden - Bestimmung des § 495 Abs 3 StPO zu entnehmen, daß einer Entscheidung nach § 53 Abs 2 StGB (oder § 15 Abs 2 JGG) eine Anhörung des Angeklagten (und gegebenenfalls seines Bewährungshelfers) voranzugehen hat. Vielmehr ergibt sich aus der Zusammenschau der Abs 5 und 6 (aF: 6 und 7) des § 494 a StPO, daß eine Beschlußfassung auf Verlängerung der Probezeit sowohl in einem Abwesenheitsurteil als auch in einer (im Regelfall ohne vorheriger Anhörung des Beschuldigten ergehenden) Strafverfügung zulässig ist.« Gerechnet in `absehenVomAngeklagten` (Strafverfügung: bei Z 1 oder Z 2 kann analog von der Anhörung abgesehen werden).
* §§ 494a und 495, OGH **RS0111829** (`ECLI:AT:OGH0002:1999:RS0111829`, 14Os20/99; 15Os138/99; 12Os103/00 (12Os104/00; 12Os105/00); 12Os126/03 (12Os127/03; 12Os128/03; 12Os129/03); 12Os99/05h; 13Os106/06x; 13Os109/07i (13Os110/07m); 11Os177/10d; 12Os142/12t (12Os143/12i; 12Os144/12m; 12Os145/12h; 12Os146/12f; 12Os147/12b); 14Os150/13k (14Os151/13g; 14Os152/13d); 11Os9/18k (11Os11/18d); 14Os86/18f (14Os87/18b; 14Os88/18z; 14Os89/18x); 12Os16/19y (12Os17/19w; 12Os18/19t; 12Os19/19i); 15Os18/21t (15Os19/21i; 15Os20/21m); 11Os54/23k (11Os55/23g; 11Os56/23d; 11Os57/23a); 2023-06-13): »Kein Widerruf ohne Anhörung des Angeklagten. Diesfalls keine Vorbehaltsentscheidung. Voraussetzung einer Widerrufsentscheidung nach § 494a Abs 1 Z 4 StPO ist unter anderem die Anhörung des Angeklagten. Ist diese nicht möglich, weil das Urteil in seiner Abwesenheit gefällt wird, so bedarf es nicht des Ausspruches, dass die Entscheidung über den Widerruf dem Gericht vorbehalten bleibt, dem sonst die Entscheidung zukäme. Die bezügliche Anordnung des § 494a Abs 2 letzter Satz StPO ist ausdrücklich nur auf die Fälle des ersten und zweiten Satzes dieser Gesetzesstelle beschränkt und eine zu Analogie Anlass gebende planwidrige Regelungslücke liegt ersichtlich (arg "sonach") nicht vor. Die Entscheidungskompetenz geht vielmehr ex lege auf das in § 495 Abs 1 StPO bezeichnete Gericht über, ohne dass es einer Vorbehaltsentscheidung bedarf (SSt 60/17, EvBl 1992/130; gegenteilig: RZ 1999/14, 11 Os 70/94).« Gerechnet in `absehenVomAngeklagten` (Z 4 im Abwesenheitsverfahren ohne Anhörung ausgeschlossen) und `vorbehaltsausspruch` (kein Vorbehaltsbeschluss, wenn die Anhörung nicht möglich ist und das Gericht zuständig wäre).
* § 494a, OGH **RS0126528** (`ECLI:AT:OGH0002:2011:RS0126528`, 15Os178/10f; 14Os125/16p; 14Os44/19f; 11Os102/20i; 13Os26/22f; 12Os133/22h; 14Os21/23d; 13Os102/23h; 15Os43/24y; 11Os7/25a; 13Os9/25k; 13Os117/25t; 13Os140/25z; 13Os34/26p; 13Os63/26b; 2026-10-21): »Andere als die in § 494a StPO genannten, in Zusammenhang mit einem Urteil ergehende Beschlüsse (so etwa jene nach § 494 StPO über die Erteilung von Weisungen oder die Anordnung der Bewährungshilfe) sind nicht gemeinsam mit dem Urteil, sondern erforderlichenfalls (§ 86 Abs 3 StPO) gesondert auszufertigen.« Gerechnet in `gemeinsamMitUrteil` (andere Beschlüsse als die des § 494a, etwa nach § 494 über Weisungen oder Bewährungshilfe, sind nicht gemeinsam mit dem Urteil auszufertigen).
* § 494a, OGH **RS0100547** (`ECLI:AT:OGH0002:1990:RS0100547`, 15Os47/90; 15Os69/89; 15Os14/97; 14Os96/05g; 14Os129/22k (14Os130/22g; 14Os131/22d; 14Os132/22a); 14Os41/24x; 11Os113/24p; 13Os31/26x; 2026-05-27): »Das Verschlimmerungsverbot erstreckt sich auch auf (mit aufgehobene) Beschlüsse nach § 494a StPO.« Gerechnet in `verschlimmerungsverbotGilt` (das Verschlimmerungsverbot erstreckt sich auch auf mit aufgehobene Beschlüsse nach § 494a).
* § 494a, OGH **RS0100194** (`ECLI:AT:OGH0002:1988:RS0100194`, 15Os71/88 (15Os77/88); 15Os93/88; 15Os16/89 (15Os17/89); 11Os27/89 (11Os28/89); 11Os52/89; 15Os39/89 (15Os40/89); 12Os51/89 (12Os52/89); 11Os77/89 (11Os78/89); 16Os28/89 (16Os29/89); 13Os107/89 (13Os108/89); 15Os106/89; 14Os115/89 (14Os116/89); 11Os107/89 (11Os113/89); 11Os125/89; 16Os41/89; 15Os136/89 (15Os137/89); 11Os120/89 (11Os121/89); 13Os25/90 (13Os26/90); 12Os40/90 (12Os41/90); 13Os11/90 (13Os12/90; 13Os13/90); 12Os32/90 (12Os33/90); 15Os69/89; 15Os37/90 (15Os38/90); 13Os24/90; 13Os49/90 (13Os50/90); 14Os84/90; 11Os70/90 (11Os71/90); 13Os121/90; 12Os9/91 (12Os10/91); 11Os2/91; 13Os60/91 (13Os61/91); 11Os63/91 (11Os64/91); 11Os82/91; 16Os41/91 (16Os42/91); 15Os84/91 (15Os85/91); 12Os76/91 (12Os77/91); 13Os70/91; 14Os119/91 (14Os120/91); 15Os151/91; 11Os18/92 (11Os19/92); 12Os27/92; 16Os17/92 (16Os18/92); 11Os37/92; 11Os110/92 (11Os111/92); 13Os103/92; 12Os125/92; 15Os138/92; 13Os136/92 (13Os137/92); 11Os149/92 (11Os150/92); 11Os41/93 (11Os42/93); 15Os68/93 (15Os69/93); 15Os66/93; 11Os115/93 (11Os116/93); 15Os75/93 (15Os76/93); 13Os147/93; 14Os26/94 (14Os29/94); 14Os59/94; 14Os187/94; 15Os164/94 (15Os165/94); 13Os47/95 (13Os50/95); 13Os69/95; 15Os123/95; 15Os14/97; 13Os140/09a; 15Os130/11y (15Os131/11w); 13Os4/14h; 15Os36/15f (15Os37/15b); 12Os165/15d; 12Os30/16b; 12Os58/16w; 13Os43/16x (13Os44/16v; 13Os45/16s; 13Os46/16p); 14Os11/18a (14Os99/18t); 12Os85/19w; 15Os100/19y; 14Os98/19x; 14Os33/20i; 15Os106/20g; 13Os13/21t; 15Os145/21v; 14Os28/22g; 12Os120/23y; 15Os120/23w; 14Os81/24d; 13Os112/24f; 13Os88/25b (13Os89/25z); 14Os107/25d; 15Os100/25g; 2026-01-20): »Mit dem Schuldspruch sind auch darauf gegründete Widerrufsbeschlüsse aufzuheben.« Gerechnet in `mitAufgehobenBeiSchuldspruch` (mit dem Schuldspruch sind auch die darauf gegründeten Widerrufsbeschlüsse aufzuheben).
* § 494a, OGH **RS0101886** (`ECLI:AT:OGH0002:1991:RS0101886`, 12Os46/91; 15Os132/92 (15Os133/92; 15Os134/92; 15Os135/92; 15Os136/92; 15Os137/92; 15Os138/92; 15Os139/92; 15Os140/92; 15Os141/92; 15Os142/92; 15Os143/92; 15Os144/92; 15Os146/92); 12Os125/92; 15Os96/93 (15Os97/93); 13Os140/09a; 13Os17/11s; 15Os130/11y (15Os131/11w); 13Os2/12m; 11Os32/12h; 13Os65/12a; 13Os140/12f; 15Os29/13y; 14Os142/13h; 13Os112/12p (13Os133/12a); 14Os165/13s; 12Os109/14t (12Os166/14z; 12Os167/14x); 13Os138/15s; 13Os43/16x (13Os44/16v; 13Os45/16s; 13Os46/16p); 12Os85/19w; 15Os18/21t (15Os19/21i; 15Os20/21m); 14Os129/22k (14Os130/22g; 14Os131/22d; 14Os132/22a); 11Os54/23k (11Os55/23g; 11Os56/23d; 11Os57/23a); 14Os41/24x; 14Os54/24h; 14Os47/24d; 12Os139/24v; 12Os22/25i; 12Os18/26b; 2026-08-05): »Das Konzept der "Gesamtregelung" der Straffrage bringt es mit sich, dass eine abschließende Regelung dieser Art auch noch durch das Rechtsmittelgericht erfolgen kann: deshalb sind die in ihrem rechtlichen Bestand von der Rechtskraft des Urteils abhängigen "bedingten" Beschlüsse nach § 494a StPO auch ohne diesbezügliche Beschwerde im Rahmen einer Rechtsmittelentscheidung über den Strafausspruch zu prüfen.« Gerechnet in `pruefungDurchRechtsmittelgericht` (die bedingten Beschlüsse nach § 494a sind auch ohne Beschwerde im Rahmen der Rechtsmittelentscheidung über den Strafausspruch zu prüfen; Lesart gegen RS0101859, Spannung unten).
* § 494a, OGH **RS0101859** (`ECLI:AT:OGH0002:1988:RS0101859`, 15Os30/88 (15Os31/88); 13Os33/88; 11Os114/88; 14Os106/88; 15Os96/88 (15Os97/88); 11Os147/88 (11Os154/88); 11Os77/89 (11Os78/89); 11Os63/91 (11Os64/91); 15Os132/92 (15Os133/92; 15Os134/92; 15Os135/92; 15Os136/92; 15Os137/92; 15Os138/92; 15Os139/92; 15Os140/92; 15Os141/92; 15Os142/92; 15Os143/92; 15Os144/92; 15Os146/92); 12Os125/92; 12Os174/95 (12Os175/95); 12Os18/26b; 2026-08-05): »Nur dann, wenn einem bereits in erster Instanz ergangenen, unangefochten gebliebenen (positiven oder negativen) Beschluß über den Widerruf einer bedingten Strafnachsicht oder einer bedingten Entlassung (§ 494 a Abs 1 Z 2 oder 4 StPO) in dem die neuerliche Verurteilung betreffenden Rechtsmittelverfahren durch eine Änderung des Strafausspruchs der Boden entzogen wird, sodaß jener Beschluß immerhin mittelbar Gegenstand der Rechtsmittelentscheidung ist, kann das Rechtsmittelgericht im Sinn der mit §§ 494 a, 494 b StPO angestrebten "Gesamtregelung" der Straffrage hinsichtlich aller in Betracht kommenden Urteile so vorgehen, als ob auch er unmittelbar angefochten wäre, und - bei (eine Verfahrenserneuerung in erster Instanz erübrigendem) Vorliegen der prozessualen Voraussetzungen (§ 494 a Abs 3 StPO) sowie unter Beachtung des Verschlimmerungsverbotes - in diesem Rahmen (ungeachtet des Unterbleibens einer Anfechtung) sogleich auch darüber entscheiden, ob er nichtsdestoweniger aufrechterhalten oder abgeändert wird.« Gerechnet in `pruefungDurchRechtsmittelgericht` (nur wenn dem unangefochtenen Beschluss durch Änderung des Strafausspruchs der Boden entzogen wird).
* § 494a, OGH **RS0101911** (`ECLI:AT:OGH0002:1988:RS0101911`, 14Os162/88 (14Os163/88); 12Os131/90 (12Os132/90); 14Os117/90 (14Os118/90); 15Os76/91; 14Os64/92; 15Os96/93 (15Os97/93); 14Os70/95 (14Os71/95); 12Os150/96 (12Os151/96); 13Os199/96; 14Os7/97; 12Os11/97; 12Os34/97 (12Os35/97); 14Os51/97; 14Os97/97 (14Os98/97; 14Os99/97); 11Os140/97 (11Os141/97); 15Os95/98 (15Os96/98); 12Os78/98; 14Os133/98; 11Os30/03 (11Os31/03); 13Os116/03; 12Os126/03 (12Os127/03; 12Os128/03; 12Os129/03); 11Os68/05t; 11Os81/07g (11Os82/07d; 11Os83/07a; 11Os84/07y); 12Os98/12x; 15Os3/13z (15Os4/13x; 15Os5/13v); 11Os16/13g (11Os17/13d); 15Os64/22h; 11Os75/25a (11Os76/25y; 11Os77/25w); 13Os88/25b (13Os89/25z); 2025-10-15): »Der Widerrufsbeschluss ist (schon) ab seiner Verkündung insoweit mit einer Bindungswirkung ausgestattet, als weder das erkennende Gericht noch ein anderes Gericht ohne vorangegangene prozessordnungsgemäße Kassation dieses Beschlusses über den Entscheidungsgegenstand neuerlich absprechen darf; auf die Rechtskraft des Beschlusses kommt es dabei nicht an.« Gerechnet in `neuerlicheEntscheidungZulaessig` (der Widerrufsbeschluss bindet schon ab seiner Verkündung, auf die Rechtskraft kommt es nicht an).
* § 494b, OGH **RS0101830** (`ECLI:AT:OGH0002:1988:RS0101830`, 15Os30/88 (15Os31/88); 1988-03-01): »Die in § 494 b StPO normierte Widerrufspräklusion wird in Fällen, in denen die frühere Verurteilung oder bedingte Entlassung erst im Rechtsmittelverfahren aktenkundig wird, nicht aktuell.« Gerechnet in `praeklusion` (die Präklusion wird nicht aktuell, wenn die frühere Verurteilung erst im Rechtsmittelverfahren aktenkundig wird).
* § 494b, OGH **RS0101833** (`ECLI:AT:OGH0002:1989:RS0101833`, 14Os29/89; 15Os143/07d; 2008-01-21): »Das Gesetz unterscheidet nicht, ob das Gericht aus unrichtiger Rechtsansicht oder aus bloßem Übersehen einer (aktenkundigen) offenen bedingten Nachsicht den Widerruf unterlassen hat. Ein ausdrücklicher, indes rechtsirriger Vorbehalt des Widerrufs schließt daher die "Verschweigung" nicht aus.« Gerechnet in `praeklusion` (der Grund der Unterlassung, Rechtsirrtum oder Übersehen, ist kein Merkmal der Präklusion; es gibt dafür keine Eingabe).
* § 494b, OGH **RS0122488** (`ECLI:AT:OGH0002:2007:RS0122488`, 11Os81/07g (11Os82/07d, 11Os83/07a, 11Os84/07y); 2007-08-21): »Wurde die Probezeit bereits in einem, wenngleich noch nicht rechtskräftigen Beschluss auf die Höchstfrist des § 53 Abs 3 StGB verlängert, so führt das - infolge der Bindungswirkung eines solchen Beschlusses (vgl RIS-Justiz RS0101911) rechtsrichtige - Unterlassen einer (neuerlichen) Verlängerung der Probezeit (für den Fall der Beseitigung des bindenden Verlängerungsbeschlusses) nicht zu der von § 494b StPO angeordneten Präklusion.« Gerechnet in `praeklusion` (rechtsrichtig unterlassene Verlängerung der schon auf die Höchstfrist verlängerten Probezeit führt nicht zur Präklusion).
* §§ 494a und 495, OGH **RS0111521** (`ECLI:AT:OGH0002:1999:RS0111521`, 14Os184/98; 15Os86/03; 14Os124/04; 13Os143/04; 13Os73/05t; 13Os134/05p; 13Os4/06x; 13Os16/06m; 14Os96/05g; 13Os19/06b; 14Os106/06d (14Os107/06a); 13Os107/06v (13Os108/06s; 13Os109/06p; 13Os110/06k); 15Os9/06x; 12Os23/07k; 11Os4/07h; 11Os81/07g (11Os82/07d; 11Os83/07a; 11Os84/07y); 13Os103/07g; 14Os166/07d; 11Os1/08v; 13Os93/08p (13Os94/08k); 13Os91/08v; 15Os141/08m; 13Os127/08p; 12Os24/08h; 13Os3/09d; 11Os6/09f; 11Os81/10m; 13Os88/10f; 11Os55/11i; 14Os75/11b (14Os76/11z; 14Os77/11x); 13Os57/11y (13Os58/11w); 13Os62/12k; 14Os131/13s; 15Os104/13b; 15Os140/13x; 15Os35/15h; 14Os38/15t (14Os39/15i; 14Os40/15m); 11Os136/15g; 11Os73/15t; 14Os106/17w; 11Os137/20m; 15Os46/23p; 13OS87/23b; 12Os65/25p (12Os66/25k); 13Os76/25p; 11Os139/25p; 21Ds8/25a; 13Os56/26y; 2026-06-24): »Die Zuständigkeit zur Entscheidung über den Widerruf bei nachträglicher Verurteilung (§ 55 StGB) richtet sich nach § 495 Abs 2 StPO und nicht nach § 494a StPO (entgegen EvBl 1990/166).« Gerechnet in `anwendbareRegelung` (bei nachträglicher Verurteilung nach § 55 StGB gilt § 495 Abs 2, nicht § 494a).
* § 495, OGH **RS0126349** (`ECLI:AT:OGH0002:2010:RS0126349`, 12Os26/10f; 12Os178/11k; 12Os8/13p; 15Os175/13v; 2014-01-22): »Ist der nach § 53 Abs 1 zweiter Satz StGB gebotene gemeinsame Widerruf durch das hiezu nach § 494a StPO an sich berufene Gericht aus verfahrenstechnischen Gründen nicht möglich, ist zur Widerrufsentscheidung jenes Gericht zuständig, das in erster Instanz erkannt hat.« Gerechnet in `anwendbareRegelung` (ist der gemeinsame Widerruf durch das Gericht nach § 494a aus verfahrenstechnischen Gründen nicht möglich, entscheidet das Gericht der ersten Instanz).
* §§ 495 und 496, OGH **RS0107406** (`ECLI:AT:OGH0002:1997:RS0107406`, 14Os57/97; 13Os31/04; 13Os88/17s (13Os89/17p; 13Os90; 17k; 13Os91/17g; 13Os92/17d; 13Os93/17a); 14Os88/23g; 2023-09-06): »Der III. Abschnitt des XXVIII. Hauptstückes der Strafprozeßordnung bezieht sich nur auf eine von einem österreichischen Gericht gewährte bedingte Nachsicht. Ein Beschluß, vom Widerruf einer von einem ausländischen Gericht gewährten bedingten Strafnachsicht abzusehen und die Probezeit zu verlängern, verletzt daher das Gesetz in diesen Bestimmungen und - im Verhältnis zu den Vertragsstaaten - auch in Art 15 des Europäischen Übereinkommens über die Überwachung bedingt verurteilter oder bedingt entlassener Personen (BGBl 1980/248).« Gerechnet in `abschnittAnwendbar` (der Abschnitt gilt nur für die von einem österreichischen Gericht gewährte bedingte Nachsicht).
* § 495, OGH **RS0101849** (`ECLI:AT:OGH0002:1987:RS0101849`, 11Os166/87; 12Os85/88; 14Os181/88 (14Os182/88); 13Os128/15w; 13Os90/19p; 11Os70/23p; 11Os117/23z; 13Os147/25d (13Os148/25a); 2026-03-18): »§ 495 Abs 3 StPO verpflichtet das Gericht im Widerrufsverfahren auch dann vor seiner Entscheidung zum Parteiengehör, wenn vom Widerruf der Bedingten Strafnachsicht Abstand genommen und bloß die Probezeit verlängert wird. Bei aktenkundiger Kenntnis der inländischen Wohnadresse des Verurteilten darf dessen Anhörung nicht unterbleiben.« Gerechnet in `anhoerungErforderlich495` (Anhörung auch bei bloßer Verlängerung der Probezeit; bei aktenkundiger inländischer Wohnadresse darf die Anhörung des Verurteilten nicht unterbleiben).
* § 495, OGH **RS0117251** (`ECLI:AT:OGH0002:2003:RS0117251`, 11Os163/02; 13Os147/25d (13Os148/25a); 2026-03-18): »Dem Gebot der Anhörung des Verurteilten ist schon durch dessen bloße Vorladung entsprochen (NRSp1992/277).« Gerechnet in `anhoerungErfuellt` (durch die bloße Vorladung ist dem Gebot der Anhörung entsprochen).
* § 495, OGH **RS0130530** (`ECLI:AT:OGH0002:2016:RS0130530`, 15Os136/15m (15Os137/15h, 15Os138/15f, 15Os139/15b); 2016-01-13): »Das Recht auf Achtung der Unschuldsvermutung wird verletzt, wenn der Widerruf einer bedingten Strafnachsicht damit begründet wird, dass das Gericht Gewissheit darüber erlangt hat, dass der Verurteilte eine neue strafbare Handlung während der Probezeit begangen hat, noch bevor dieser hiefür rechtskräftig verurteilt worden ist.« Gerechnet in `begruendungDesWiderrufs` (Verletzung der Unschuldsvermutung, wenn der Widerruf mit der Gewissheit über die neue Tat vor deren rechtskräftiger Verurteilung begründet wird).

Gelesen und nicht übernommen:
* **§ 494a:** RS0101959 (nach Aufhebung des Strafausspruchs bestätigt der OGH den Widerrufsbeschluss von Amts wegen: Ablauf im Rechtsmittelgericht, kein Rechenschritt), RS0127459 (Verhältnis von § 498 Abs 3 zu § 498 Abs 2 zweiter Satz bei Nichtigkeitsbeschwerde oder Berufung: Rechtsmittelverfahren, nicht Gegenstand dieses Moduls), RS0100454 (der OGH hebt den gesetzwidrigen Beschluss des unzuständigen Gerichts auf, das die bedingte Entlassung für endgültig erklärt hat: Einzelfall zu § 498).
* **§ 494b:** RW0000127 (OLG Wien, ein Gericht ohne Akt oder Abschrift des früheren Urteils fasst keinen Beschluss: Fall der Akteneinsicht, bei den Einsichtsregeln des § 494a Abs 3 Satz 4 nur als Einzelfall berührt, nicht übernommen), RS0101835 (Verstoß gegen die Widerrufspräklusion: Rechtssatz ohne Rechenregel).
* **§ 495:** RS0101851 (Wiederholung des Wortlauts von § 495 Abs 3 Satz 2: kein eigener Inhalt, im Text gerechnet).
* **§ 496:** RS0088489 (aus 1978: Anhörung des Bewährungshelfers auch bei Probezeitverlängerung; zu einer früheren Fassung der Bestimmung, nicht geprüft, ob der Rechtssatz zur geltenden Fassung gilt), RS0101851 (wie zu § 495).

## Spannungen

**RS0101961 und RS0101952 (Anhörung beim Abwesenheitsurteil, Z 3):** § 494a Abs 3 Satz 2 erlaubt das Absehen von der Anhörung des Angeklagten bei einem Abwesenheitsurteil nur im Fall der Z 1 oder 2. RS0101961 (zuletzt 2024) sagt, das Gericht dürfe nur dann absehen, wenn nach Z 1 oder 2 kein Widerruf erfolgt. RS0101952 (zuletzt 2016) hält die Anhörung auch im Fall der Z 3 für entbehrlich, weil die Z 3 der Sache nach nur eine Strafbemessungsvorschrift sei. Beide Rechtssätze sind OGH-Rechtssätze; das Modell führt die Lesart als Eingabe (Voreinstellung offen) und gibt bei Z 3 im Abwesenheitsurteil das Ergebnis offen, solange sie offen ist (`absehenVomAngeklagten`).

**RS0101886 und RS0101859 (Prüfung bedingter Beschlüsse im Rechtsmittelverfahren):** RS0101886 sagt, die bedingten Beschlüsse nach § 494a seien im Rahmen einer Rechtsmittelentscheidung über den Strafausspruch auch ohne Beschwerde zu prüfen. RS0101859 sagt, das Rechtsmittelgericht könne „nur dann“ so vorgehen, wenn dem unangefochtenen Beschluss durch eine Änderung des Strafausspruchs der Boden entzogen wird. Entzogen der Boden: beide stimmen überein. Wird der Strafausspruch nur überprüft, ohne dass der Boden entzogen wird: die Rechtssätze führen zu verschiedenen Ergebnissen; das Modell gibt dort offen (`pruefungDurchRechtsmittelgericht`).

**§ 494a Abs 3 Satz 1 bis 3 und § 495 Abs 3 (Anhörung vor Verlängerung der Probezeit):** RS0110296 (zur Strafverfügung) sagt, dem Gesetz sei weder aus § 494a Abs 3 noch aus § 495 Abs 3 eine Anhörung vor der Verlängerung der Probezeit nach § 53 Abs 2 StGB zu entnehmen; RS0101849 sagt zu § 495 Abs 3, bei bloßer Verlängerung der Probezeit sei die Anhörung nötig. Die Rechtssätze betreffen verschiedene Bestimmungen (§ 494a, Strafverfügung, Z 1 und 2; § 495 außerhalb des § 494a); das Modell rechnet jede Aussage in ihrem Bereich (`absehenVomAngeklagten`, `anhoerungErforderlich495`) und führt keinen Widerspruch.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Voraussetzungen für das Absehen vom Widerruf‘ (§ 494a Abs 1 Z 2):** Der Text nennt sie nicht. Das Modell führt sie als Lesart (Eingabe der Lage, Voreinstellung offen); liest der Aufrufer sie als Gegenstück des Widerrufs (die Voraussetzungen des Widerrufs nach § 53 StGB, bei der Unterbringung nach § 54 StGB, sind nicht erfüllt), schließen Z 2 und Z 4 einander aus (`z2_und_z4_nie_zugleich`); mit einer anderen Eingabe können beide zugleich zutreffen (`ausspruch_beispiele`).
* **‚Voraussetzungen für den Widerruf‘ bei der Unterbringung (§ 494a Abs 1 Z 2 und 4):** Der Text nennt neben der bedingten Nachsicht und der bedingten Entlassung nicht ausdrücklich die Unterbringung; § 494a Abs 2 Satz 2 nennt die bedingte Entlassung aus einer Unterbringung nach § 21 StGB, § 495 Abs 1 die Nachsicht der Unterbringung. Das Modell rechnet für die Unterbringung die Voraussetzungen des § 54 StGB (zusätzlich Gefährlichkeit, bei der Entwöhnungsanstalt nicht aussichtslos) über `StGB.Widerruf.widerruf54`.
* **Z 1 und Z 3 gleichzeitig (§ 494a Abs 1):** Beide Ziffern knüpfen an die Voraussetzungen der §§ 15 und 16 JGG an; der Text sagt nicht, was bei gleichzeitigem Vorliegen beider Voraussetzungen gilt; das Modell führt beide Ergebnisse, jedes aus seiner Eingabe.
* **‚zu Unrecht‘ (§ 494b):** Es steht nach dem Wortlaut beim Ausspruch nach Z 3 oder 4; ob es auch für die unterbliebene Verlängerung bei Z 2 gilt, sagt der Text nicht; das Modell führt es für beide, weil RS0122488 die rechtsrichtig unterlassene Verlängerung von der Präklusion ausnimmt.
* **‚jenes höherer Ordnung‘ (§ 495 Abs 2):** Sind mehrere Gerichte höherer Ordnung beteiligt, nennt der Text nur das Gericht, dessen Urteil zuletzt rechtskräftig wurde; das Modell wählt unter den Gerichten der höchsten Ordnung das mit der spätesten Rechtskraft und gibt bei gleichem Tag offen.
* **‚Haftfrist einen Monat‘ und ‚über drei Monate hinaus‘ (§ 496 Abs 1):** Der Text nennt beide ‚Frist‘ (Haftfrist) und ‚in keinem Fall‘; ob § 84 Abs 1 Z 5 sie verschiebt, sagt er nicht; das Modell führt beide Enden (`endeMitOderOhneVerschiebung`).
* **‚unverzüglich‘ (§ 494a Abs 7):** kein Maß im Text.

## Befunde

* **Ausspruch (`z2_und_z4_nie_zugleich`, `ausspruch_beispiele`):** Bei einer Tat vor Ablauf der Probezeit nach einem Vorbehalt der Strafe sind Z 1 und Z 3 möglich, nach einer bedingten Nachsicht oder Entlassung Z 2 oder Z 4, je nach `StGB.Widerruf.widerruf` (Strafe) oder `StGB.Widerruf.widerruf54` (Unterbringung); der Widerruf nach Z 4 setzt die Anhörung des Angeklagten voraus (RS0111829); bei der Lesart ‚Absehen ist das Gegenstück des Widerrufs‘ treffen Z 2 und Z 4 nie zugleich zu.
* **Zuständigkeit (`befugnis_beispiele`):** Der Einzelrichter des Landesgerichts darf den Widerruf nur bei Strafen und Strafresten bis 60 Monate aussprechen, das Bezirksgericht bis 12 Monate; der Widerruf aus lebenslanger Strafe oder Unterbringung nach § 21 StGB bleibt dem Schöffen- oder Geschworenengericht; darüber hinaus ist der Vorbehalt auszusprechen; wo das Gericht entscheiden darf, ist er ausgeschlossen.
* **Anhörung (`anhoerung_beispiele`):** Der Ankläger ist stets zu hören; der Angeklagte beim Abwesenheitsurteil nur bei Z 1 oder 2 nicht; der Bewährungshelfer nicht, wenn weder Strafausspruch noch Widerruf in Betracht gezogen wird.
* **Form (`form_beispiele`):** Die Aussprüche außer dem Strafausspruch nach Z 3 erster Satz und der Vorbehalt ergehen mit Beschluss, gemeinsam mit dem Urteil; andere Beschlüsse nicht gemeinsam.
* **Präklusion (`praeklusion_beispiele`):** Unterbleibt ein gebotener Ausspruch, den der Ankläger nicht anfocht, und war die frühere Verurteilung bei der Urteilsfällung aktenkundig, ist der spätere Widerruf ausgeschlossen.
* **Zuständigkeit nach § 495 (`zustaendigkeit_495_beispiele`):** Bei nachträglicher Verurteilung entscheidet das Gericht höherer Ordnung, dessen Urteil zuletzt rechtskräftig wurde.
* **Haft (`haft_496_beispiele`):** Die Haftfrist endet einen Monat nach dem Beginn, die Höchstdauer nach drei Monaten, bei Samstag, Sonntag oder Feiertag offen zwischen dem Tag und dem nächsten Werktag.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur offen). Gerichte sind Nummern, Tage Nat-Tage des Fristkalenders (`Fristende.Fristkalender`); der Beginn der Haft ist der Tag der Festnahme (der Text nennt keinen).

## Mutationstest
Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, nach dem Fix der Review-Befunde): 105 Mutanten, 90 gültig, 87 getötet, 3 überlebt, 15 ungültig. Alle drei Überlebenden sind gleichwertig: die Operanden von `Wertung.und` in `praeklusion` und in `festnahmeZulaessig` vertauscht (kommutativ) und die Zahl der obersten Stufe in `rang` (nur die Ordnung zählt, `rang_steigt` prüft sie für alle drei Paare). Sätze ohne brechenden Mutanten im Lauf (2 von 10): `z2_und_z4_nie_zugleich`, `anhoerung_beispiele`. Für vier Definitionen hat das Werkzeug keinen gültigen Mutanten (`absehenVomAngeklagten`, `anhoerungErforderlich`, `einsichtGenuegt`, `weisungenMoeglich`). Die Beispieleingaben `beispielLage494a`, `beispielAnlassMitWiderruf` und `beispielAnlassOhneWiderruf` sind nicht mutiert; der Zweig des Schuldspruchs unter Vorbehalt in `widerrufsgrund494a` ist durch `widerrufsgrund_beispiele` gebunden (er war im ersten Lauf ohne Killer). Handmutanten des ersten Laufs sind nach dem Fix nicht wiederholt; das Werkzeug deckt die neu gerechneten Zweige ab. Nicht gezielt geprüft: die Beispielsätze selbst und gleichzeitig verdeckte Fehler.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`) oder unten genannt. Nicht gerechnet: die Voraussetzungen der §§ 15 und 16 JGG im Einzelnen, der Inhalt der Weisungen und der Bewährungshilfe, das Verfahren der Haft nach dem 9. Hauptstück im Einzelnen.

* @nicht-modelliert p494a/abs4/satz4: Anmerkung des RIS ohne Rechtsinhalt (Abs. 5 aufgehoben durch BGBl. I Nr. 55/1999).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 494a, 494b, 495, 496 StPO, OGH RS0101961, RS0101952, RS0111829, RS0126528, RS0101830, RS0111521, RS0101849 | `z2_und_z4_nie_zugleich`, `befugnis_beispiele`, `anhoerung_beispiele`, `praeklusion_beispiele`, `zustaendigkeit_495_beispiele`, `haft_496_beispiele`

namespace AustrianLawLean.StPO.WiderrufBedingteNachsicht

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender Ende)
open AustrianLawLean.StGB.Widerruf (Anlass Massnahme widerruf widerruf54 verlaengerungAbs3)
open AustrianLawLean.StPO.AntragEinstellung (endeMitOderOhneVerschiebung vonWertungVerbot)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 494a: Entscheidung des erkennenden Gerichts -/

/-- Die frühere Sanktion, deren Probezeit die neue Tat vorausging (§ 494a Abs 1 Satz 1). -/
inductive Vorsanktion where
  /-- Schuldspruch unter Vorbehalt der Strafe. -/
  | schuldspruchUnterVorbehalt
  /-- Bedingte Nachsicht einer Strafe (§ 53 StGB). -/
  | bedingteNachsicht
  /-- Bedingte Entlassung aus einer Freiheitsstrafe (§ 53 StGB). -/
  | bedingteEntlassung
  /-- Bedingte Nachsicht der Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher oder bedingte Entlassung aus einer Anstalt nach §§ 21 bis 23 StGB (§ 54 StGB), mit der Art der Maßnahme. -/
  | unterbringung (m : Massnahme)
  deriving DecidableEq, Repr

/-- § 494a Abs 1 Satz 1: Wird jemand wegen einer strafbaren Handlung verurteilt, die er vor Ablauf der Probezeit nach einem Schuldspruch unter Vorbehalt der Strafe, einer bedingten Nachsicht oder bedingten Entlassung begangen hat, so hat das erkennende Gericht nach den folgenden Bestimmungen vorzugehen: Die beiden Voraussetzungen zusammen sind hinreichend (besteht); fehlt eine, sagt der Satz nichts (nicht geregelt).
    @key p494a/abs1/satz1 -/
def vorgehenNach494a (verurteilt tatVorAblaufDerProbezeit : Bool) : Ausgang :=
  if verurteilt && tatVorAblaufDerProbezeit then .besteht else .nichtGeregelt

/-- Die Aussprüche des erkennenden Gerichts nach § 494a Abs 1 Z 1 bis 4. -/
inductive Ausspruch where
  /-- Z 1: Die neue Verurteilung bildet für einen nachträglichen Ausspruch der Strafe keinen Anlass. -/
  | z1Unterbleiben
  /-- Z 2: Von einem Widerruf aus Anlass der neuen Verurteilung wird abgesehen. -/
  | z2Absehen
  /-- Z 3: Nachträglicher Ausspruch der Strafe. -/
  | z3Strafausspruch
  /-- Z 4: Widerruf der bedingten Nachsicht oder bedingten Entlassung. -/
  | z4Widerruf
  deriving DecidableEq, Repr

/-- Die Eingaben zu § 494a Abs 1: die frühere Sanktion, die Voraussetzungen der §§ 15 und 16 JGG für das Unterbleiben und für den nachträglichen Ausspruch der Strafe (Wertungen), der Anlass des Widerrufs nach § 53 StGB, die Voraussetzungen des Absehens vom Widerruf (Lesart), bei der Unterbringung die Gefährlichkeit und die Aussichtslosigkeit der Behandlung (§ 54 StGB) und die Anhörung des Angeklagten (RS0111829). -/
structure Lage494a where
  /-- Die frühere Sanktion. -/
  vorsanktion : Vorsanktion
  /-- Voraussetzungen für ein Unterbleiben des nachträglichen Ausspruchs der Strafe (§§ 15, 16 JGG; Wertung). -/
  unterbleibenVoraussetzungen : Wertung
  /-- Voraussetzungen für einen nachträglichen Ausspruch der Strafe (§§ 15, 16 JGG; Wertung). -/
  nachtraeglichVoraussetzungen : Wertung
  /-- Die Eingaben des Widerrufs nach § 53 StGB. -/
  widerrufsanlass : Anlass
  /-- Z 2: Die Voraussetzungen für das Absehen vom Widerruf liegen vor (Wertung; der Text nennt sie nicht: Lesart. Liest der Aufrufer sie als Gegenstück des Widerrufs, gibt er das Gegenteil von `WiderrufBedingteNachsicht.widerrufsgrund494a` ein). -/
  absehenVoraussetzungen : Wertung
  /-- § 54 Abs 1 StGB (nur bei der Unterbringung): Die Gefährlichkeit, gegen die sich die vorbeugende Maßnahme richtet, besteht noch (Wertung). -/
  gefaehrlichkeitBesteht : Wertung
  /-- § 54 Abs 6 StGB (nur bei der bedingten Entlassung aus der Anstalt nach § 22 StGB): Die Fortsetzung der Behandlung scheint von vornherein aussichtslos (Wertung). -/
  behandlungAussichtslos : Wertung
  /-- RS0111829: Der Angeklagte wurde vor der Entscheidung gehört. -/
  angeklagterAngehoert : Bool
  deriving Repr

/-- Die Voraussetzungen des Widerrufs nach der früheren Sanktion (§ 494a Abs 1 Z 4): bei der bedingten Nachsicht und Entlassung aus einer Strafe nach § 53 StGB (Brücke `StGB.Widerruf.widerruf`), bei der Unterbringung nach § 54 StGB (Brücke `StGB.Widerruf.widerruf54`, die die Voraussetzungen des § 53 mit der Gefährlichkeit und der Aussichtslosigkeit der Behandlung verbindet); beim Schuldspruch unter Vorbehalt der Strafe gibt es keinen Widerruf (nein). -/
def widerrufsgrund494a (l : Lage494a) : Wertung :=
  match l.vorsanktion with
  | .schuldspruchUnterVorbehalt => .nein
  | .bedingteNachsicht | .bedingteEntlassung => widerruf l.widerrufsanlass
  | .unterbringung m => widerruf54 m (widerruf l.widerrufsanlass) l.gefaehrlichkeitBesteht l.behandlungAussichtslos

/-- § 494a Abs 1 Z 1 bis 4: Liegen die Voraussetzungen vor, ist der jeweilige Ausspruch zu treffen (hinreichend). Z 1 und Z 3 betreffen den Schuldspruch unter Vorbehalt der Strafe. Z 2 und Z 4 betreffen die bedingte Nachsicht oder Entlassung, auch aus der Unterbringung: Z 4 (Widerruf) besteht, wenn die Voraussetzungen des Widerrufs vorliegen (`widerrufsgrund494a`: § 53 StGB über `StGB.Widerruf.widerruf`, bei der Unterbringung § 54 StGB über `StGB.Widerruf.widerruf54`) und der Angeklagte gehört wurde; ohne die Anhörung ist Z 4 ausgeschlossen (RS0111829: ‚Kein Widerruf ohne Anhörung des Angeklagten‘, notwendige Bedingung). Z 2 (Absehen) besteht, wenn die Voraussetzungen des Absehens vorliegen (Lesart, Eingabe der Lage, siehe Spannungen). Beim Schuldspruch unter Vorbehalt sagt der Text zu Z 2 und Z 4 nichts, bei der bedingten Nachsicht, Entlassung und Unterbringung zu Z 1 und Z 3 nichts (nicht geregelt).
    @key p494a/abs1/z1, p494a/abs1/z2, p494a/abs1/z3, p494a/abs1/z4 -/
def ausspruchNach494a (l : Lage494a) (a : Ausspruch) : Ausgang :=
  match a, l.vorsanktion with
  | .z1Unterbleiben, .schuldspruchUnterVorbehalt => vonWertungHinreichend l.unterbleibenVoraussetzungen
  | .z3Strafausspruch, .schuldspruchUnterVorbehalt => vonWertungHinreichend l.nachtraeglichVoraussetzungen
  | .z2Absehen, .schuldspruchUnterVorbehalt => .nichtGeregelt
  | .z4Widerruf, .schuldspruchUnterVorbehalt => .nichtGeregelt
  | .z2Absehen, _ => vonWertungHinreichend l.absehenVoraussetzungen
  | .z4Widerruf, _ => if l.angeklagterAngehoert then vonWertungHinreichend (widerrufsgrund494a l) else .ausgeschlossen
  | _, _ => .nichtGeregelt

/-- Liest der Aufrufer das Absehen vom Widerruf als Gegenstück des Widerrufs (die Eingabe der Voraussetzungen des Absehens ist das Gegenteil von `widerrufsgrund494a`), treffen Z 2 und Z 4 nie zugleich zu. Bei einer anderen Eingabe ist das nicht gesagt (`ausspruch_beispiele`). -/
theorem z2_und_z4_nie_zugleich (l : Lage494a) (h : l.absehenVoraussetzungen = Wertung.nicht (widerrufsgrund494a l)) :
    ¬ (ausspruchNach494a l .z2Absehen = .besteht ∧ ausspruchNach494a l .z4Widerruf = .besteht) := by
  unfold ausspruchNach494a
  cases hv : l.vorsanktion <;> cases hw : widerrufsgrund494a l <;> cases hb : l.angeklagterAngehoert <;>
    simp [vonWertungHinreichend, Wertung.nicht, h, hb, widerrufsgrund494a, hv] at * <;> simp_all

/-- Die Höchstgrenze für einen Ausspruch nach Abs 1 Z 4 in Monaten (Abs 2 Satz 1): Einzelrichter beim Landesgericht fünf Jahre, Bezirksgericht ein Jahr; das Schöffen- und das Geschworenengericht haben im Satz 1 keine Grenze. -/
def grenzeMonate (g : Hauptverfahrensgericht) : Option Nat :=
  match g with
  | .bezirksgericht => some 12
  | .landesgerichtEinzelrichter => some 60
  | .schoeffengericht => none
  | .geschworenengericht => none

/-- § 494a Abs 2 Satz 1 und 2: Ein Ausspruch nach Abs 1 Z 4 steht dem Einzelrichter beim Landesgericht nur bei Strafen und Strafresten zu, die das Ausmaß von je fünf Jahren nicht übersteigen, und dem Bezirksgericht nur bei solchen, die je ein Jahr nicht übersteigen („nur“: notwendige Bedingung, ein Überschreiten schließt aus); der Widerruf einer bedingten Entlassung aus einer Unterbringung nach § 21 Abs 1 oder 2 StGB oder einer lebenslangen Freiheitsstrafe ist dem Landesgericht als Schöffen- oder Geschworenengericht vorbehalten (für Bezirksgericht und Einzelrichter ausgeschlossen, für Schöffen- und Geschworenengericht besteht die Befugnis). Die Befugnis des Gerichts sagt nichts über die Anhörung des Angeklagten: Ohne Anhörung ist der Widerruf nach RS0111829 ausgeschlossen, das rechnet `ausspruchNach494a` (Z 4) und für den Vorbehalt `vorbehaltsausspruch`.
    @key p494a/abs2/satz1, p494a/abs2/satz2 -/
def widerrufsbefugnis (g : Hauptverfahrensgericht) (strafenUndRestMonate : List Nat) (vorbehaltenNachSatz2 : Bool) : Ausgang :=
  let ueberGrenze :=
    match grenzeMonate g with
    | some m => strafenUndRestMonate.any (fun n => decide (m < n))
    | none => false
  if ueberGrenze || (vorbehaltenNachSatz2 && (grenzeMonate g).isSome) then .ausgeschlossen
  else if vorbehaltenNachSatz2 then .besteht
  else .nichtGeregelt

/-- § 494a Abs 2 Satz 3: Soweit das erkennende Gericht sonach eine Entscheidung nach Abs 1 Z 4 nicht treffen darf (die Befugnis ist ausgeschlossen), hat es auszusprechen, dass die Entscheidung über den Widerruf dem Gericht vorbehalten bleibt, dem sonst die Entscheidung zukäme („soweit“: Der Vorbehalt besteht nur, wo das Gericht nicht entscheiden darf; darf es entscheiden, ist er ausgeschlossen, RS0101961). Rechtsprechung (RS0101961, RS0111829): Ist die Anhörung des Angeklagten nicht möglich (Abwesenheitsurteil) und das Gericht sachlich zuständig, ist der Vorbehaltsbeschluss ausgeschlossen; die Entscheidung geht auf das Gericht des § 495 Abs 1 über. Steht die Befugnis nicht fest (nicht geregelt), sagt der Satz nichts; ist sie offen, ist es auch der Vorbehalt.
    @key p494a/abs2/satz3 -/
def vorbehaltsausspruch (befugnis : Ausgang) (anhoerungUnmoeglich : Bool) : Ausgang :=
  match befugnis with
  | .ausgeschlossen => .besteht
  | .besteht => .ausgeschlossen
  | .offen => .offen
  | .nichtGeregelt => if anhoerungUnmoeglich then .ausgeschlossen else .nichtGeregelt

/-- Die Art der Entscheidung, in der das Gericht die Aussprüche trifft. -/
inductive Urteilsart where
  /-- Urteil nach Hauptverhandlung in Anwesenheit des Angeklagten. -/
  | anwesenheit
  /-- Abwesenheitsurteil (§ 459). -/
  | abwesenheitsurteil
  /-- Strafverfügung. -/
  | strafverfuegung
  deriving DecidableEq, Repr

/-- § 494a Abs 3 Satz 2: Von der Anhörung des Angeklagten kann abgesehen werden, wenn das Urteil in seiner Abwesenheit gefällt wird und ein Ausspruch nach Abs 1 Z 1 oder 2 erfolgt (besteht). Rechtsprechung: Bei Z 4 im Abwesenheitsurteil ist das Absehen ausgeschlossen (RS0101961, RS0111829); bei Z 3 gibt es zwei Lesarten (RS0101952: entbehrlich; RS0101961: nur Z 1 oder 2), die Eingabe ist die Lesart ‚entbehrlich‘ (Wertung); bei der Strafverfügung ist das Absehen bei Z 1 oder 2 analog zulässig (RS0110296).
    @key p494a/abs3/satz2 -/
def absehenVomAngeklagten (u : Urteilsart) (a : Ausspruch) (z3Entbehrlich : Wertung) : Ausgang :=
  match u, a with
  | .abwesenheitsurteil, .z1Unterbleiben => .besteht
  | .abwesenheitsurteil, .z2Absehen => .besteht
  | .abwesenheitsurteil, .z3Strafausspruch => vonWertungAusloesend z3Entbehrlich
  | .abwesenheitsurteil, .z4Widerruf => .ausgeschlossen
  | .strafverfuegung, .z1Unterbleiben => .besteht
  | .strafverfuegung, .z2Absehen => .besteht
  | _, _ => .nichtGeregelt

/-- Wer vor der Entscheidung zu hören ist (§ 494a Abs 3 Satz 1). -/
inductive Anzuhoerender where
  | anklaeger
  | angeklagter
  | bewaehrungshelfer
  deriving DecidableEq, Repr

/-- § 494a Abs 3 Satz 1 und 3: Vor der Entscheidung hat das Gericht den Ankläger, den Angeklagten und den Bewährungshelfer zu hören (die Anhörung ist erforderlich: besteht); entfällt die Pflicht, weil nach Satz 2 oder Satz 3 abgesehen werden kann, ist sie nicht erforderlich (ausgeschlossen). Satz 3: Von der Anhörung des Bewährungshelfers kann abgesehen werden, wenn das Gericht einen nachträglichen Strafausspruch oder einen Widerruf nicht in Betracht zieht.
    @key p494a/abs3/satz1, p494a/abs3/satz3 -/
def anhoerungErforderlich (p : Anzuhoerender) (u : Urteilsart) (a : Ausspruch) (z3Entbehrlich strafausspruchOderWiderrufInBetracht : Wertung) : Ausgang :=
  match p with
  | .anklaeger => .besteht
  | .angeklagter =>
    match absehenVomAngeklagten u a z3Entbehrlich with
    | .besteht => .ausgeschlossen
    | .offen => .offen
    | _ => .besteht
  | .bewaehrungshelfer =>
    match Wertung.nicht strafausspruchOderWiderrufInBetracht with
    | .ja => .ausgeschlossen
    | .offen => .offen
    | .nein => .besteht

/-- Was das Gericht einsieht (§ 494a Abs 3 Satz 1 und 4). -/
inductive Einsicht where
  /-- Die Akten über die frühere Verurteilung. -/
  | akten
  /-- Eine Abschrift des früheren Urteils. -/
  | abschriftDesUrteils
  deriving DecidableEq, Repr

/-- § 494a Abs 3 Satz 1 und 4: Das Gericht hat Einsicht in die Akten über die frühere Verurteilung zu nehmen (besteht); anstelle der Akten kann es sich mit der Einsicht in eine Abschrift des früheren Urteils begnügen, wenn dieses eine ausreichende Grundlage für die Entscheidung darstellen kann (Wertung, hinreichend).
    @key p494a/abs3/satz4 -/
def einsichtGenuegt (e : Einsicht) (abschriftAlsGrundlageAusreichend : Wertung) : Ausgang :=
  match e with
  | .akten => .besteht
  | .abschriftDesUrteils => vonWertungHinreichend abschriftAlsGrundlageAusreichend

/-- Die Entscheidungen im Zusammenhang mit dem Urteil (§ 494a Abs 4). -/
inductive Entscheidung where
  /-- Ausspruch nach Abs 1 Z 1. -/
  | z1Ausspruch
  /-- Ausspruch nach Abs 1 Z 2 (Absehen vom Widerruf). -/
  | z2Ausspruch
  /-- Strafausspruch nach Abs 1 Z 3 erster Satz. -/
  | z3Strafausspruch
  /-- Ausspruch nach Abs 1 Z 3 zweiter Halbsatz (kein nachträglicher Strafausspruch mehr). -/
  | z3Feststellung
  /-- Widerruf nach Abs 1 Z 4. -/
  | z4Widerruf
  /-- Vorbehalt nach Abs 2. -/
  | vorbehalt
  /-- Ein anderer Beschluss im Zusammenhang mit dem Urteil (etwa nach § 494 über Weisungen). -/
  | andererBeschluss
  deriving DecidableEq, Repr

/-- Die Entscheidungen des § 494a, die mit Beschluss ergehen. -/
def istBeschluss494a (e : Entscheidung) : Bool :=
  match e with
  | .z1Ausspruch | .z2Ausspruch | .z3Feststellung | .z4Widerruf | .vorbehalt => true
  | .z3Strafausspruch | .andererBeschluss => false

/-- § 494a Abs 4 Satz 1: Die Entscheidungen nach Abs 1 mit Ausnahme des Strafausspruches nach Z 3 erster Satz sowie der Vorbehalt nach Abs 2 ergehen mit Beschluss (besteht); für den Strafausspruch und für andere Beschlüsse sagt der Satz nichts.
    @key p494a/abs4/satz1 -/
def ergehtMitBeschluss (e : Entscheidung) : Ausgang :=
  if istBeschluss494a e then .besteht else .nichtGeregelt

/-- § 494a Abs 4 Satz 2: Der Beschluss ist gemeinsam mit dem Urteil zu verkünden und auszufertigen (besteht). Rechtsprechung (RS0126528): Andere in Zusammenhang mit einem Urteil ergehende Beschlüsse sind nicht gemeinsam mit dem Urteil auszufertigen (ausgeschlossen).
    @key p494a/abs4/satz2 -/
def gemeinsamMitUrteil (e : Entscheidung) : Ausgang :=
  match e with
  | .andererBeschluss => .ausgeschlossen
  | _ => if istBeschluss494a e then .besteht else .nichtGeregelt

/-- § 494a Abs 4 Satz 3: Der Beschluss und sein Unterbleiben können mit Beschwerde angefochten werden (besteht, für die Beschlüsse nach Satz 1).
    @key p494a/abs4/satz3 -/
def beschwerdeGegenBeschluss (e : Entscheidung) : Ausgang :=
  if istBeschluss494a e then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0100547) zu § 494a: Das Verschlimmerungsverbot erstreckt sich auch auf mit aufgehobene Beschlüsse nach § 494a (besteht für die Beschlüsse, wenn sie mit aufgehoben wurden).
    * Rechtsprechung zu § 494a. -/
def verschlimmerungsverbotGilt (e : Entscheidung) (mitAufgehoben : Bool) : Ausgang :=
  if istBeschluss494a e && mitAufgehoben then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0100194) zu § 494a: Mit dem Schuldspruch sind auch die darauf gegründeten Widerrufsbeschlüsse (Z 2 und Z 4, bejahend oder verneinend) aufzuheben.
    * Rechtsprechung zu § 494a. -/
def mitAufgehobenBeiSchuldspruch (e : Entscheidung) (schuldspruchAufgehoben : Bool) : Ausgang :=
  match e with
  | .z2Ausspruch | .z4Widerruf => if schuldspruchAufgehoben then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-- Rechtsprechung (RS0101886, RS0101859) zu § 494a: Ist der Strafausspruch Gegenstand des Rechtsmittels und wird dem unangefochtenen Beschluss durch dessen Änderung der Boden entzogen, prüft das Rechtsmittelgericht den bedingten Beschluss auch ohne Beschwerde (besteht, beide Rechtssätze stimmen überein); wird der Boden nicht entzogen, führen die beiden Rechtssätze zu verschiedenen Ergebnissen (offen); ist der Strafausspruch nicht Gegenstand des Rechtsmittels, sagen sie nichts.
    * Rechtsprechung zu § 494a. -/
def pruefungDurchRechtsmittelgericht (strafausspruchAngefochten bodenEntzogen : Bool) : Ausgang :=
  if strafausspruchAngefochten then (if bodenEntzogen then .besteht else .offen) else .nichtGeregelt

/-- Rechtsprechung (RS0101911) zu § 494a: Der Widerrufsbeschluss bindet ab seiner Verkündung: Ein neuerlicher Ausspruch über den Entscheidungsgegenstand ist ohne Kassation ausgeschlossen; auf die Rechtskraft kommt es nicht an.
    * Rechtsprechung zu § 494a. -/
def neuerlicheEntscheidungZulaessig (verkuendet kassiert : Bool) : Ausgang :=
  if verkuendet && !kassiert then .ausgeschlossen else .nichtGeregelt

/-- § 494a Abs 6 Satz 1: In einem Beschluss, mit dem vom Widerruf abgesehen wird (Z 2), kann das erkennende Gericht auch die Probezeit verlängern: besteht, wenn die Verlängerung die Grenzen des § 53 Abs 3 StGB einhält (Brücke `StGB.Widerruf.verlaengerungAbs3`); bei einem anderen Ausspruch sagt der Satz nichts.
    @key p494a/abs6 -/
def probezeitverlaengerungMoeglich (a : Ausspruch) (lebenslang : Bool) (bisherMonate neuMonate : Nat) : Ausgang :=
  match a with
  | .z2Absehen => if verlaengerungAbs3 lebenslang bisherMonate neuMonate then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-- § 494a Abs 6 Satz 2 (nach dem Strichpunkt): Zugleich mit einem Ausspruch nach Abs 1 Z 1 oder 2 können auch Weisungen erteilt, die Bewährungshilfe angeordnet und familien- oder jugendwohlfahrtsrechtliche Verfügungen getroffen werden (besteht); bei Z 3 oder Z 4 sagt der Text nichts.
    @key p494a/abs6 -/
def weisungenMoeglich (a : Ausspruch) : Ausgang :=
  match a with
  | .z1Unterbleiben | .z2Absehen => .besteht
  | .z3Strafausspruch | .z4Widerruf => .nichtGeregelt

/-- § 494a Abs 7: Das erkennende Gericht hat unverzüglich alle Gerichte zu verständigen, deren Vorentscheidungen von einer Entscheidung nach den vorstehenden Bestimmungen betroffen sind: Ein Gericht ist zu verständigen (besteht), wenn eine seiner Vorentscheidungen betroffen ist (Wertung je Vorentscheidung, ja genügt); sonst sagt der Satz nichts. Die Vorentscheidungen sind Paare aus Gerichtsnummer und Betroffenheit.
    @key p494a/abs7 -/
def verstaendigungspflicht (vorentscheidungen : List (Nat × Wertung)) (gericht : Nat) : Ausgang :=
  vonWertungHinreichend
    (vorentscheidungen.foldl (fun acc v => if v.1 = gericht then Wertung.oder acc v.2 else acc) Wertung.nein)

/-- Ein Anlass, bei dem der Widerruf nach § 53 StGB zu bejahen ist (Verurteilung wegen einer Tat in der Probezeit, Vollzug geboten). -/
def beispielAnlassMitWiderruf : Anlass := ⟨true, .inProbezeit, .ja, false, .nein, .nein, .nein⟩

/-- Ein Anlass, bei dem der Widerruf zu verneinen ist (Vollzug nicht geboten). -/
def beispielAnlassOhneWiderruf : Anlass := ⟨true, .inProbezeit, .nein, false, .nein, .nein, .nein⟩

/-- Eine Lage für Beispiele: bedingte Nachsicht einer Strafe, Anlass mit Widerruf, Absehen nicht gegeben, Gefährlichkeit nicht gegeben, Behandlung nicht aussichtslos, Angeklagter gehört. -/
def beispielLage494a : Lage494a := ⟨.bedingteNachsicht, .nein, .nein, beispielAnlassMitWiderruf, .nein, .nein, .nein, true⟩

/-- Beispiele zu den Voraussetzungen des Widerrufs nach der früheren Sanktion (§ 494a Abs 1 Z 4): beim Schuldspruch unter Vorbehalt der Strafe kein Widerruf, bei der bedingten Nachsicht und Entlassung der Widerruf nach § 53 StGB, bei der Unterbringung zusätzlich Gefährlichkeit (§ 54 StGB). -/
theorem widerrufsgrund_beispiele :
    widerrufsgrund494a { beispielLage494a with vorsanktion := .schuldspruchUnterVorbehalt } = .nein ∧
    widerrufsgrund494a { beispielLage494a with vorsanktion := .schuldspruchUnterVorbehalt, widerrufsanlass := { beispielAnlassMitWiderruf with gebotenAbs1 := .offen } } = .nein ∧
    widerrufsgrund494a beispielLage494a = .ja ∧
    widerrufsgrund494a { beispielLage494a with vorsanktion := .bedingteEntlassung, widerrufsanlass := beispielAnlassOhneWiderruf } = .nein ∧
    widerrufsgrund494a { beispielLage494a with vorsanktion := .unterbringung .entlassung21, gefaehrlichkeitBesteht := .ja } = .ja ∧
    widerrufsgrund494a { beispielLage494a with vorsanktion := .unterbringung .entlassung21, gefaehrlichkeitBesteht := .nein } = .nein := by
  decide

/-- Beispiele zu § 494a Abs 1: Ausspruch nach Vorsanktion; Vorbehalt der Strafe führt zu Z 1 oder Z 3 nach der Eingabe, bedingte Nachsicht zu Z 2 oder Z 4 nach dem Widerruf; die Unterbringung rechnet nach § 54 StGB (Gefährlichkeit, Aussichtslosigkeit der Behandlung bei § 22 StGB); ohne Anhörung ist Z 4 ausgeschlossen; die Lesart des Absehens entscheidet Z 2, auch neben Z 4. -/
theorem ausspruch_beispiele :
    vorgehenNach494a true true = .besteht ∧ vorgehenNach494a true false = .nichtGeregelt ∧
    ausspruchNach494a { beispielLage494a with vorsanktion := .schuldspruchUnterVorbehalt, unterbleibenVoraussetzungen := .ja } .z1Unterbleiben = .besteht ∧
    ausspruchNach494a { beispielLage494a with vorsanktion := .schuldspruchUnterVorbehalt, nachtraeglichVoraussetzungen := .ja } .z3Strafausspruch = .besteht ∧
    ausspruchNach494a { beispielLage494a with vorsanktion := .schuldspruchUnterVorbehalt, unterbleibenVoraussetzungen := .ja } .z3Strafausspruch = .nichtGeregelt ∧
    ausspruchNach494a { beispielLage494a with vorsanktion := .schuldspruchUnterVorbehalt } .z4Widerruf = .nichtGeregelt ∧
    ausspruchNach494a { beispielLage494a with vorsanktion := .schuldspruchUnterVorbehalt, absehenVoraussetzungen := .ja } .z2Absehen = .nichtGeregelt ∧
    ausspruchNach494a beispielLage494a .z1Unterbleiben = .nichtGeregelt ∧
    ausspruchNach494a beispielLage494a .z4Widerruf = .besteht ∧
    ausspruchNach494a beispielLage494a .z2Absehen = .nichtGeregelt ∧
    ausspruchNach494a { beispielLage494a with angeklagterAngehoert := false } .z4Widerruf = .ausgeschlossen ∧
    ausspruchNach494a { beispielLage494a with vorsanktion := .bedingteEntlassung, widerrufsanlass := beispielAnlassOhneWiderruf, absehenVoraussetzungen := .ja } .z2Absehen = .besteht ∧
    ausspruchNach494a { beispielLage494a with vorsanktion := .bedingteEntlassung, widerrufsanlass := beispielAnlassOhneWiderruf } .z4Widerruf = .nichtGeregelt ∧
    ausspruchNach494a { beispielLage494a with vorsanktion := .bedingteEntlassung, widerrufsanlass := { beispielAnlassMitWiderruf with gebotenAbs1 := .offen } } .z4Widerruf = .offen ∧
    ausspruchNach494a { beispielLage494a with absehenVoraussetzungen := .ja } .z2Absehen = .besteht ∧
    ausspruchNach494a { beispielLage494a with absehenVoraussetzungen := .ja } .z4Widerruf = .besteht ∧
    ausspruchNach494a { beispielLage494a with absehenVoraussetzungen := .offen } .z2Absehen = .offen ∧
    ausspruchNach494a { beispielLage494a with vorsanktion := .unterbringung .entlassung21, gefaehrlichkeitBesteht := .ja } .z4Widerruf = .besteht ∧
    ausspruchNach494a { beispielLage494a with vorsanktion := .unterbringung .entlassung21, gefaehrlichkeitBesteht := .nein } .z4Widerruf = .nichtGeregelt ∧
    ausspruchNach494a { beispielLage494a with vorsanktion := .unterbringung .entlassung21, gefaehrlichkeitBesteht := .offen } .z4Widerruf = .offen ∧
    ausspruchNach494a { beispielLage494a with vorsanktion := .unterbringung .entlassung21, gefaehrlichkeitBesteht := .ja, angeklagterAngehoert := false } .z4Widerruf = .ausgeschlossen ∧
    ausspruchNach494a { beispielLage494a with vorsanktion := .unterbringung .entlassung22, gefaehrlichkeitBesteht := .ja, behandlungAussichtslos := .ja } .z4Widerruf = .nichtGeregelt ∧
    ausspruchNach494a { beispielLage494a with vorsanktion := .unterbringung .entlassung22, gefaehrlichkeitBesteht := .ja } .z4Widerruf = .besteht ∧
    ausspruchNach494a { beispielLage494a with vorsanktion := .unterbringung .nachsichtEntwoehnung, gefaehrlichkeitBesteht := .ja, behandlungAussichtslos := .ja } .z4Widerruf = .besteht ∧
    ausspruchNach494a { beispielLage494a with vorsanktion := .unterbringung .entlassung21, widerrufsanlass := beispielAnlassOhneWiderruf, gefaehrlichkeitBesteht := .ja } .z4Widerruf = .nichtGeregelt ∧
    ausspruchNach494a { beispielLage494a with vorsanktion := .unterbringung .entlassung23, absehenVoraussetzungen := .ja } .z2Absehen = .besteht ∧
    ausspruchNach494a { beispielLage494a with vorsanktion := .unterbringung .entlassung23 } .z1Unterbleiben = .nichtGeregelt := by
  decide

/-- Beispiele zu § 494a Abs 2: Der Einzelrichter darf bei 60 Monaten Strafe widerrufen, bei 61 nicht; das Bezirksgericht bei 12, nicht bei 13; das Schöffengericht unbegrenzt; der Widerruf aus lebenslanger Strafe bleibt dem Schöffen- oder Geschworenengericht, sonst ist der Vorbehalt auszusprechen, außer bei Abwesenheitsurteil ohne Anhörung. -/
theorem befugnis_beispiele :
    widerrufsbefugnis .landesgerichtEinzelrichter [60, 24] false = .nichtGeregelt ∧
    widerrufsbefugnis .landesgerichtEinzelrichter [61] false = .ausgeschlossen ∧
    widerrufsbefugnis .bezirksgericht [12] false = .nichtGeregelt ∧
    widerrufsbefugnis .bezirksgericht [6, 13] false = .ausgeschlossen ∧
    widerrufsbefugnis .schoeffengericht [600] false = .nichtGeregelt ∧
    widerrufsbefugnis .landesgerichtEinzelrichter [10] true = .ausgeschlossen ∧
    widerrufsbefugnis .schoeffengericht [10] true = .besteht ∧
    widerrufsbefugnis .geschworenengericht [10] true = .besteht ∧
    vorbehaltsausspruch .ausgeschlossen false = .besteht ∧ vorbehaltsausspruch .ausgeschlossen true = .besteht ∧
    vorbehaltsausspruch .nichtGeregelt true = .ausgeschlossen ∧ vorbehaltsausspruch .nichtGeregelt false = .nichtGeregelt ∧
    vorbehaltsausspruch .besteht false = .ausgeschlossen ∧ vorbehaltsausspruch .offen false = .offen := by
  decide

/-- Beispiele zu § 494a Abs 3: Der Ankläger ist immer zu hören; der Angeklagte beim Abwesenheitsurteil bei Z 1 und 2 nicht, bei Z 4 doch, bei Z 3 je nach Lesart (offen bleibt offen); bei der Strafverfügung mit Z 1 nicht; der Bewährungshelfer nicht, wenn weder Strafausspruch noch Widerruf in Betracht kommen. -/
theorem anhoerung_beispiele :
    anhoerungErforderlich .anklaeger .abwesenheitsurteil .z4Widerruf .offen .ja = .besteht ∧
    anhoerungErforderlich .angeklagter .abwesenheitsurteil .z1Unterbleiben .offen .ja = .ausgeschlossen ∧
    anhoerungErforderlich .angeklagter .abwesenheitsurteil .z2Absehen .offen .ja = .ausgeschlossen ∧
    anhoerungErforderlich .angeklagter .abwesenheitsurteil .z4Widerruf .ja .ja = .besteht ∧
    anhoerungErforderlich .angeklagter .abwesenheitsurteil .z3Strafausspruch .ja .ja = .ausgeschlossen ∧
    anhoerungErforderlich .angeklagter .abwesenheitsurteil .z3Strafausspruch .nein .ja = .besteht ∧
    anhoerungErforderlich .angeklagter .abwesenheitsurteil .z3Strafausspruch .offen .ja = .offen ∧
    anhoerungErforderlich .angeklagter .anwesenheit .z1Unterbleiben .ja .ja = .besteht ∧
    anhoerungErforderlich .angeklagter .strafverfuegung .z2Absehen .offen .ja = .ausgeschlossen ∧
    anhoerungErforderlich .angeklagter .strafverfuegung .z1Unterbleiben .offen .ja = .ausgeschlossen ∧
    anhoerungErforderlich .bewaehrungshelfer .anwesenheit .z2Absehen .offen .nein = .ausgeschlossen ∧
    anhoerungErforderlich .bewaehrungshelfer .anwesenheit .z4Widerruf .offen .ja = .besteht ∧
    anhoerungErforderlich .bewaehrungshelfer .anwesenheit .z4Widerruf .offen .offen = .offen ∧
    einsichtGenuegt .akten .nein = .besteht ∧ einsichtGenuegt .abschriftDesUrteils .ja = .besteht ∧
    einsichtGenuegt .abschriftDesUrteils .nein = .nichtGeregelt ∧ einsichtGenuegt .abschriftDesUrteils .offen = .offen := by
  decide

/-- Beispiele zu § 494a Abs 4, 6 und 7 und zur Rechtsprechung zu § 494a: Beschlussform, gemeinsame Ausfertigung, Beschwerde, Verschlimmerungsverbot, Aufhebung, Prüfung im Rechtsmittelverfahren, Bindung, Probezeitverlängerung, Weisungen, Verständigung. -/
theorem form_beispiele :
    ergehtMitBeschluss .z4Widerruf = .besteht ∧ ergehtMitBeschluss .vorbehalt = .besteht ∧
    ergehtMitBeschluss .z3Strafausspruch = .nichtGeregelt ∧
    gemeinsamMitUrteil .z2Ausspruch = .besteht ∧ gemeinsamMitUrteil .andererBeschluss = .ausgeschlossen ∧
    gemeinsamMitUrteil .z3Strafausspruch = .nichtGeregelt ∧
    beschwerdeGegenBeschluss .z4Widerruf = .besteht ∧ beschwerdeGegenBeschluss .andererBeschluss = .nichtGeregelt ∧
    verschlimmerungsverbotGilt .z4Widerruf true = .besteht ∧ verschlimmerungsverbotGilt .z4Widerruf false = .nichtGeregelt ∧
    mitAufgehobenBeiSchuldspruch .z2Ausspruch true = .besteht ∧ mitAufgehobenBeiSchuldspruch .z1Ausspruch true = .nichtGeregelt ∧
    pruefungDurchRechtsmittelgericht true true = .besteht ∧ pruefungDurchRechtsmittelgericht true false = .offen ∧
    pruefungDurchRechtsmittelgericht false true = .nichtGeregelt ∧
    neuerlicheEntscheidungZulaessig true false = .ausgeschlossen ∧ neuerlicheEntscheidungZulaessig true true = .nichtGeregelt ∧
    probezeitverlaengerungMoeglich .z2Absehen false 36 60 = .besteht ∧ probezeitverlaengerungMoeglich .z2Absehen false 36 61 = .nichtGeregelt ∧
    probezeitverlaengerungMoeglich .z2Absehen true 60 180 = .besteht ∧ probezeitverlaengerungMoeglich .z4Widerruf false 36 60 = .nichtGeregelt ∧
    weisungenMoeglich .z1Unterbleiben = .besteht ∧ weisungenMoeglich .z2Absehen = .besteht ∧
    weisungenMoeglich .z3Strafausspruch = .nichtGeregelt ∧ weisungenMoeglich .z4Widerruf = .nichtGeregelt ∧
    verstaendigungspflicht [(1, .ja), (2, .nein), (1, .nein)] 1 = .besteht ∧
    verstaendigungspflicht [(1, .ja), (2, .nein)] 2 = .nichtGeregelt ∧
    verstaendigungspflicht [(1, .offen), (2, .nein)] 1 = .offen ∧ verstaendigungspflicht [] 3 = .nichtGeregelt := by
  decide

/-! ## § 494b: Widerrufspräklusion -/

/-- Was das erkennende Gericht bei der Urteilsfällung unterlassen hat (§ 494b). -/
inductive Unterlassung where
  /-- Einen Ausspruch nach § 494a Abs 1 Z 3 oder 4 (zu Unrecht). -/
  | z3oderZ4
  /-- Bei einem Ausspruch nach Z 2 die Probezeit nicht verlängert. -/
  | z2ohneVerlaengerung
  deriving DecidableEq, Repr

/-- Wann die frühere Verurteilung oder bedingte Entlassung aktenkundig wurde (§ 494b). -/
inductive Aktenkundigkeit where
  /-- Schon bei der Urteilsfällung. -/
  | beiUrteilsfaellung
  /-- Erst im Rechtsmittelverfahren (RS0101830). -/
  | erstImRechtsmittelverfahren
  /-- Nicht. -/
  | nie
  deriving DecidableEq, Repr

/-- § 494b: Hat das erkennende Gericht bei der Urteilsfällung einen Ausspruch nach § 494a Abs 1 Z 3 oder 4 zu Unrecht unterlassen oder im Fall eines Ausspruches nach Z 2 die Probezeit nicht verlängert und hat der Ankläger das Unterbleiben einer solchen Entscheidung nicht angefochten, so darf ein nachträglicher Ausspruch der Strafe, ein Widerruf oder eine Verlängerung der Probezeit aus Anlass der neuen Verurteilung nicht mehr erfolgen, sofern die frühere Verurteilung oder die bedingte Entlassung aktenkundig war. Die Präklusion (ausgeschlossen) hat vier Voraussetzungen, die alle zutreffen müssen: ein Unterlassen zu Unrecht (Wertung), keine Anfechtung durch den Ankläger, Aktenkundigkeit bei der Urteilsfällung (nicht erst im Rechtsmittelverfahren, RS0101830) und, wenn nur die Probezeitverlängerung unterblieb, dass die Verlängerung noch möglich war (RS0122488); fehlt eine, sagt die Bestimmung nichts (nicht geregelt).
    @key p494b/t1 -/
def praeklusion (u : Unterlassung) (zuUnrecht : Wertung) (anklaegerHatAngefochten : Bool) (a : Aktenkundigkeit)
    (verlaengerungNochMoeglich : Bool) : Ausgang :=
  let voraussetzungenVorhanden :=
    !anklaegerHatAngefochten && decide (a = .beiUrteilsfaellung) &&
      (match u with | .z3oderZ4 => true | .z2ohneVerlaengerung => verlaengerungNochMoeglich)
  vonWertungVerbot (Wertung.und zuUnrecht (Wertung.ofBool voraussetzungenVorhanden))

/-- Beispiele zu § 494b: Die Präklusion greift nur bei allen Voraussetzungen; erst im Rechtsmittelverfahren aktenkundig, vom Ankläger angefochten oder rechtsrichtig unterlassene Verlängerung führen nicht zur Präklusion; ist das Unterlassen zu Unrecht offen, bleibt es offen. -/
theorem praeklusion_beispiele :
    praeklusion .z3oderZ4 .ja false .beiUrteilsfaellung false = .ausgeschlossen ∧
    praeklusion .z3oderZ4 .ja true .beiUrteilsfaellung false = .nichtGeregelt ∧
    praeklusion .z3oderZ4 .ja false .erstImRechtsmittelverfahren false = .nichtGeregelt ∧
    praeklusion .z3oderZ4 .ja false .nie false = .nichtGeregelt ∧
    praeklusion .z3oderZ4 .nein false .beiUrteilsfaellung false = .nichtGeregelt ∧
    praeklusion .z3oderZ4 .offen false .beiUrteilsfaellung false = .offen ∧
    praeklusion .z2ohneVerlaengerung .ja false .beiUrteilsfaellung true = .ausgeschlossen ∧
    praeklusion .z2ohneVerlaengerung .ja false .beiUrteilsfaellung false = .nichtGeregelt := by
  decide

/-! ## § 495: Zuständigkeit und Anhörung außerhalb des § 494a -/

/-- Die Fälle, in denen über den Widerruf zu entscheiden ist. -/
inductive Widerrufsfall where
  /-- Eine neue Verurteilung wegen einer Tat vor Ablauf der Probezeit (§ 494a Abs 1 Satz 1). -/
  | neueTatInProbezeit
  /-- Nachträgliche Verurteilung nach § 55 StGB. -/
  | nachtraeglicheVerurteilung55
  /-- Ein sonstiger Widerruf. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Regelung, nach der das zuständige Gericht bestimmt wird. -/
inductive Regelung where
  /-- Das erkennende Gericht nach § 494a. -/
  | para494a
  /-- Das Gericht der ersten Instanz, das die bedingte Nachsicht aussprach (§ 495 Abs 1). -/
  | para495Abs1
  /-- Das Gericht des zuletzt rechtskräftigen Urteils (§ 495 Abs 2). -/
  | para495Abs2
  deriving DecidableEq, Repr

/-- § 495 Abs 1 und Rechtsprechung: Außer in den Fällen des § 494a entscheidet das Gericht der ersten Instanz (Abs 1); bei nachträglicher Verurteilung nach § 55 StGB gilt § 495 Abs 2 und nicht § 494a (RS0111521); ist der Widerruf durch das Gericht nach § 494a aus verfahrenstechnischen Gründen nicht möglich, entscheidet das Gericht der ersten Instanz (RS0126349, RS0101961).
    * Rechtsprechung zu §§ 494a und 495. -/
def anwendbareRegelung (f : Widerrufsfall) (nach494aMoeglich : Bool) : Regelung :=
  match f with
  | .neueTatInProbezeit => if nach494aMoeglich then .para494a else .para495Abs1
  | .nachtraeglicheVerurteilung55 => .para495Abs2
  | .sonstiger => .para495Abs1

/-- § 495 Abs 1: Außer in den Fällen des § 494a entscheidet über den Widerruf der bedingten Nachsicht einer Strafe oder eines Strafteiles, der Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher oder einer Rechtsfolge das Gericht in nichtöffentlicher Sitzung mit Beschluss, das in jenem Verfahren, in dem die bedingte Nachsicht ausgesprochen worden ist, in erster Instanz erkannt hat (die Gerichte sind Nummern): Besteht für dieses Gericht, wenn Abs 1 gilt; für andere Gerichte sagt der Absatz nichts.
    @key p495/abs1 -/
def zustaendigNachAbs1 (r : Regelung) (erstinstanzGericht gericht : Nat) : Ausgang :=
  match r with
  | .para495Abs1 => if gericht = erstinstanzGericht then .besteht else .nichtGeregelt
  | .para494a | .para495Abs2 => .nichtGeregelt

/-- Ein Urteil mit bedingter Nachsicht: das Gericht, seine Stufe und der Tag der Rechtskraft. -/
structure Nachsichtsurteil where
  /-- Gerichtsnummer. -/
  gericht : Nat
  /-- Die Stufe des Gerichts. -/
  stufe : Gerichtsstufe
  /-- Tag der Rechtskraft des Urteils. -/
  rechtskraft : Tag
  deriving DecidableEq, Repr

/-- Die Ordnung der Gerichte für § 495 Abs 2. -/
def rang : Gerichtsstufe → Nat
  | .bezirksgericht => 0
  | .landesgericht => 1
  | .oberlandesgericht => 2
  | .obersterGerichtshof => 3

/-- Die Ordnung steigt mit jeder Stufe: Bezirksgericht, Landesgericht, Oberlandesgericht, Oberster Gerichtshof. -/
theorem rang_steigt :
    rang .bezirksgericht < rang .landesgericht ∧ rang .landesgericht < rang .oberlandesgericht ∧
    rang .oberlandesgericht < rang .obersterGerichtshof := by
  decide

/-- § 495 Abs 2: Die Beschlussfassung über einen Widerruf bei nachträglicher Verurteilung (§ 55 StGB) obliegt unter Gerichten gleicher Ordnung jenem, dessen Urteil eine bedingte Nachsicht enthält und zuletzt rechtskräftig wurde; unter Gerichten verschiedener Ordnung entscheidet jenes höherer Ordnung, dessen Urteil zuletzt rechtskräftig wurde. Das Modell nimmt unter den beteiligten Urteilen die höchste Ordnung und darunter die späteste Rechtskraft; ein Urteil niedrigerer Ordnung oder früherer Rechtskraft ist ausgeschlossen, bei gleichem Tag in verschiedenen Gerichten offen.
    @key p495/abs2 -/
def zustaendigNachAbs2 (r : Regelung) (alle : List Nachsichtsurteil) (u : Nachsichtsurteil) : Ausgang :=
  match r with
  | .para495Abs2 =>
    let hoechste := alle.foldl (fun m x => max m (rang x.stufe)) 0
    if rang u.stufe < hoechste then .ausgeschlossen
    else
      let gleicheOrdnung := alle.filter (fun x => rang x.stufe = hoechste)
      if gleicheOrdnung.any (fun x => u.rechtskraft < x.rechtskraft) then .ausgeschlossen
      else if gleicheOrdnung.any (fun x => decide (x.rechtskraft = u.rechtskraft) && decide (x.gericht ≠ u.gericht)) then .offen
      else .besteht
  | .para494a | .para495Abs1 => .nichtGeregelt

/-- Rechtsprechung (RS0107406) zu §§ 495 und 496: Der Abschnitt über den Widerruf gilt nur für die von einem österreichischen Gericht gewährte bedingte Nachsicht (notwendige Bedingung: bei ausländischer Nachsicht ausgeschlossen).
    * Rechtsprechung zu §§ 495 und 496. -/
def abschnittAnwendbar (oesterreichischesGericht : Bool) : Ausgang :=
  if oesterreichischesGericht then .nichtGeregelt else .ausgeschlossen

/-- Die Pflichten vor der Entscheidung nach § 495 Abs 3 Satz 1. -/
inductive Pflicht495 where
  | anhoerungAnklaeger
  | anhoerungVerurteilter
  | anhoerungBewaehrungshelfer
  | strafregisterauskunft
  deriving DecidableEq, Repr

/-- § 495 Abs 3 Satz 1 und 2: Vor der Entscheidung hat das Gericht den Ankläger, den Verurteilten und den Bewährungshelfer zu hören und eine Strafregisterauskunft einzuholen (besteht); von der Anhörung des Verurteilten kann abgesehen werden, wenn sich erweist, dass sie ohne unverhältnismäßigen Aufwand nicht durchführbar ist (Wertung: ja heißt die Pflicht entfällt, ausgeschlossen). Rechtsprechung (RS0101849): Bei aktenkundiger inländischer Wohnadresse darf die Anhörung nicht unterbleiben (besteht); die Pflicht gilt auch, wenn bloß die Probezeit verlängert wird.
    @key p495/abs3/satz1, p495/abs3/satz2 -/
def anhoerungErforderlich495 (p : Pflicht495) (unverhaeltnismaessigerAufwand : Wertung) (inlaendischeAdresseAktenkundig : Bool) : Ausgang :=
  match p with
  | .anhoerungVerurteilter =>
    if inlaendischeAdresseAktenkundig then .besteht
    else
      match unverhaeltnismaessigerAufwand with
      | .ja => .ausgeschlossen
      | .nein => .besteht
      | .offen => .offen
  | .anhoerungAnklaeger | .anhoerungBewaehrungshelfer | .strafregisterauskunft => .besteht

/-- Rechtsprechung (RS0117251) zu § 495: Dem Gebot der Anhörung des Verurteilten ist schon durch dessen bloße Vorladung entsprochen (besteht, wenn vorgeladen oder gehört).
    * Rechtsprechung zu § 495. -/
def anhoerungErfuellt (vorgeladen tatsaechlichGehoert : Bool) : Ausgang :=
  if vorgeladen || tatsaechlichGehoert then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0130530) zu § 495: Das Recht auf Achtung der Unschuldsvermutung wird verletzt, wenn der Widerruf damit begründet wird, dass das Gericht Gewissheit über eine neue strafbare Handlung in der Probezeit erlangt hat, bevor der Verurteilte dafür rechtskräftig verurteilt worden ist (ausgeschlossen).
    * Rechtsprechung zu § 495. -/
def begruendungDesWiderrufs (mitGewissheitUeberNeueTat neueTatRechtskraeftigVerurteilt : Bool) : Ausgang :=
  if mitGewissheitUeberNeueTat && !neueTatRechtskraeftigVerurteilt then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 495: Regelung nach Fall, Zuständigkeit nach Abs 1 und 2, Anhörung, Vorladung, Begründung. -/
theorem zustaendigkeit_495_beispiele :
    anwendbareRegelung .neueTatInProbezeit true = .para494a ∧ anwendbareRegelung .neueTatInProbezeit false = .para495Abs1 ∧
    anwendbareRegelung .nachtraeglicheVerurteilung55 true = .para495Abs2 ∧ anwendbareRegelung .sonstiger true = .para495Abs1 ∧
    zustaendigNachAbs1 .para495Abs1 7 7 = .besteht ∧ zustaendigNachAbs1 .para495Abs1 7 8 = .nichtGeregelt ∧
    zustaendigNachAbs1 .para494a 7 7 = .nichtGeregelt ∧
    zustaendigNachAbs2 .para495Abs2 [⟨1, .bezirksgericht, 100⟩, ⟨2, .landesgericht, 50⟩] ⟨2, .landesgericht, 50⟩ = .besteht ∧
    zustaendigNachAbs2 .para495Abs2 [⟨1, .bezirksgericht, 100⟩, ⟨2, .landesgericht, 50⟩] ⟨1, .bezirksgericht, 100⟩ = .ausgeschlossen ∧
    zustaendigNachAbs2 .para495Abs2 [⟨1, .bezirksgericht, 100⟩, ⟨3, .bezirksgericht, 120⟩] ⟨3, .bezirksgericht, 120⟩ = .besteht ∧
    zustaendigNachAbs2 .para495Abs2 [⟨1, .bezirksgericht, 100⟩, ⟨3, .bezirksgericht, 120⟩] ⟨1, .bezirksgericht, 100⟩ = .ausgeschlossen ∧
    zustaendigNachAbs2 .para495Abs2 [⟨1, .bezirksgericht, 100⟩, ⟨3, .bezirksgericht, 100⟩] ⟨1, .bezirksgericht, 100⟩ = .offen ∧
    zustaendigNachAbs2 .para495Abs1 [⟨1, .bezirksgericht, 100⟩] ⟨1, .bezirksgericht, 100⟩ = .nichtGeregelt ∧
    abschnittAnwendbar true = .nichtGeregelt ∧ abschnittAnwendbar false = .ausgeschlossen ∧
    anhoerungErforderlich495 .anhoerungAnklaeger .ja false = .besteht ∧
    anhoerungErforderlich495 .anhoerungVerurteilter .ja false = .ausgeschlossen ∧
    anhoerungErforderlich495 .anhoerungVerurteilter .ja true = .besteht ∧
    anhoerungErforderlich495 .anhoerungVerurteilter .nein false = .besteht ∧
    anhoerungErforderlich495 .anhoerungVerurteilter .offen false = .offen ∧
    anhoerungErforderlich495 .strafregisterauskunft .ja false = .besteht ∧
    anhoerungErfuellt true false = .besteht ∧ anhoerungErfuellt false false = .nichtGeregelt ∧
    begruendungDesWiderrufs true false = .ausgeschlossen ∧ begruendungDesWiderrufs true true = .nichtGeregelt := by
  decide

/-! ## § 496: Festnahme und Vorführung -/

/-- § 496 Abs 1 Satz 1 (zweiter Halbsatz) und Abs 2 Satz 2: Zur zulässigen Festnahme (Abs 1, Eingabe: das Ergebnis von `festnahmeZulaessig`) oder Vorführung (Abs 2, Eingabe: das Ergebnis von `vorfuehrungZulaessig`) ist die Kriminalpolizei von sich aus berechtigt, wenn wegen Gefahr im Verzug eine Anordnung der Staatsanwaltschaft (Abs 1) oder des Gerichts (Abs 2) nicht rechtzeitig eingeholt werden kann. Hinreichend: Ist die Maßnahme zulässig (besteht) und kann die Anordnung nicht rechtzeitig eingeholt werden, besteht die Berechtigung; ist die Zulässigkeit offen, ist es auch die Berechtigung; sonst sagt der Satz nichts (nicht geregelt).
    @key p496/abs1/satz1, p496/abs2/satz2 -/
def kriminalpolizeiBerechtigt (massnahmeZulaessig : Ausgang) (anordnungWegenGefahrImVerzugNichtRechtzeitigEinholbar : Bool) : Ausgang :=
  match massnahmeZulaessig with
  | .besteht => if anordnungWegenGefahrImVerzugNichtRechtzeitigEinholbar then .besteht else .nichtGeregelt
  | .offen => if anordnungWegenGefahrImVerzugNichtRechtzeitigEinholbar then .offen else .nichtGeregelt
  | .ausgeschlossen | .nichtGeregelt => .nichtGeregelt

/-- § 496 Abs 1 Satz 1: Wenn auf Grund bestimmter Tatsachen anzunehmen ist, dass die bedingte Nachsicht widerrufen werde, und der Verurteilte aus diesem Grund flüchten werde (§ 173 Abs 2 Z 1 und Abs 3), ist seine Festnahme zulässig (besteht, beide Annahmen als Wertungen); fehlt eine, sagt der Satz nichts. Die Berechtigung der Kriminalpolizei von sich aus rechnet `kriminalpolizeiBerechtigt` mit diesem Ergebnis.
    @key p496/abs1/satz1 -/
def festnahmeZulaessig (widerrufAnzunehmen fluchtAnzunehmen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und widerrufAnzunehmen fluchtAnzunehmen)

/-- § 496 Abs 1 Satz 2: Die Haftfrist beträgt einen Monat (für das weitere Verfahren gelten die Bestimmungen des 9. Hauptstücks sinngemäß): Das Ende der Haftfrist, ein Monat ab dem Beginn der Haft (`Datum.plusMonate`; ob § 84 Abs 1 Z 5 die Frist verschiebt, sagt der Text nicht: das Ergebnis führt beide Enden).
    @key p496/abs1/satz2 -/
def haftfristEnde496 (k : Fristkalender) (beginn : { d : Datum // d.gueltig = true }) : Ende :=
  endeMitOderOhneVerschiebung k (beginn.val.plusMonate 1).toTag

/-- § 496 Abs 1 Satz 3: Über drei Monate hinaus darf die Haft in keinem Fall aufrecht erhalten werden: Das Ende der Höchstdauer, drei Monate ab dem Beginn der Haft (`Datum.plusMonate`; beide Enden wie bei der Haftfrist), und das Ergebnis am Tag heute: nach dem spätesten Ende ausgeschlossen, zwischen den beiden Enden offen, davor nicht geregelt.
    @key p496/abs1/satz3 -/
def haftUeberHoechstdauer (k : Fristkalender) (beginn : { d : Datum // d.gueltig = true }) (heute : Tag) : Ausgang :=
  vonWertungVerbot
    (Wertung.nicht ((endeMitOderOhneVerschiebung k (beginn.val.plusMonate 3).toTag).rechtzeitig heute))

/-- § 496 Abs 2 Satz 1: Wenn auf Grund bestimmter Tatsachen anzunehmen ist, dass ein Verurteilter, der unter gerichtlicher Aufsicht nach § 52a oder § 52b StGB steht, ihm erteilte Weisungen nicht befolgt oder sich dem Einfluss des Bewährungshelfers entzieht, ist die Vorführung zur sofortigen Erteilung einer förmlichen Mahnung zulässig (hinreichend: besteht bei Aufsicht und Annahme); ohne die gerichtliche Aufsicht oder ohne die Annahme sagt der Satz nichts (nicht geregelt: der Text hat kein ‚nur‘); ist die Annahme offen, ist es auch das Ergebnis. Die Berechtigung der Kriminalpolizei von sich aus rechnet `kriminalpolizeiBerechtigt`.
    @key p496/abs2/satz1 -/
def vorfuehrungZulaessig (unterAufsicht52a52b : Bool) (annahmeNichtbefolgungOderEntzug : Wertung) : Ausgang :=
  if unterAufsicht52a52b then vonWertungHinreichend annahmeNichtbefolgungOderEntzug else .nichtGeregelt

/-- Beispiele zu § 496: Festnahme und Vorführung; die Haftfrist von einem Monat und die Höchstdauer von drei Monaten, mit Verschiebung vom Samstag, 26. Dezember 2026, auf den Montag, 28. Dezember 2026 (offen, ob § 84 Abs 1 Z 5 sie verschiebt). -/
theorem haft_496_beispiele :
    festnahmeZulaessig .ja .ja = .besteht ∧ festnahmeZulaessig .ja .nein = .nichtGeregelt ∧ festnahmeZulaessig .ja .offen = .offen ∧
    kriminalpolizeiBerechtigt (festnahmeZulaessig .ja .ja) true = .besteht ∧ kriminalpolizeiBerechtigt (festnahmeZulaessig .ja .ja) false = .nichtGeregelt ∧
    kriminalpolizeiBerechtigt (festnahmeZulaessig .ja .nein) true = .nichtGeregelt ∧
    kriminalpolizeiBerechtigt (festnahmeZulaessig .ja .offen) true = .offen ∧ kriminalpolizeiBerechtigt (festnahmeZulaessig .ja .offen) false = .nichtGeregelt ∧
    kriminalpolizeiBerechtigt (vorfuehrungZulaessig true .ja) true = .besteht ∧ kriminalpolizeiBerechtigt (vorfuehrungZulaessig false .ja) true = .nichtGeregelt ∧
    kriminalpolizeiBerechtigt .ausgeschlossen true = .nichtGeregelt ∧
    vorfuehrungZulaessig true .ja = .besteht ∧ vorfuehrungZulaessig false .ja = .nichtGeregelt ∧ vorfuehrungZulaessig true .offen = .offen ∧
    vorfuehrungZulaessig true .nein = .nichtGeregelt ∧
    haftfristEnde496 (argKalender .offen) ⟨⟨2026, 11, 26⟩, by decide⟩ = .offen (tagNr 2026 12 26) (tagNr 2026 12 28) ∧
    haftfristEnde496 (argKalender .offen) ⟨⟨2026, 11, 24⟩, by decide⟩ = .am (tagNr 2026 12 24) ∧
    haftUeberHoechstdauer (argKalender .offen) ⟨⟨2026, 9, 26⟩, by decide⟩ (tagNr 2026 12 26) = .nichtGeregelt ∧
    haftUeberHoechstdauer (argKalender .offen) ⟨⟨2026, 9, 26⟩, by decide⟩ (tagNr 2026 12 27) = .offen ∧
    haftUeberHoechstdauer (argKalender .offen) ⟨⟨2026, 9, 26⟩, by decide⟩ (tagNr 2026 12 28) = .offen ∧
    haftUeberHoechstdauer (argKalender .offen) ⟨⟨2026, 9, 26⟩, by decide⟩ (tagNr 2026 12 29) = .ausgeschlossen := by
  decide +kernel

end AustrianLawLean.StPO.WiderrufBedingteNachsicht
