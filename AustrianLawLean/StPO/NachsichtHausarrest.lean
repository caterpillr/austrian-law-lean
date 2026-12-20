import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StGB.BedingteNachsicht
import AustrianLawLean.StVG.BedingteEntlassung

/-!
# Bedingte Nachsicht des Strafrests im Urteil und Hausarrest-Ausspruch (§§ 265, 265a, 265b, 265c, 266 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 265 (`NOR40093937`), § 265a (`NOR12030573`), § 265b (`NOR12030574`), § 265c (`NOR12030575`), § 266 (`NOR40164033`).

Das Modul rechnet, **wann das erkennende Gericht den Rest einer Freiheitsstrafe bedingt nachsieht, weil die zeitlichen Voraussetzungen der bedingten Entlassung schon im Zeitpunkt des Urteils vorliegen** (§ 265 Abs 1: Anrechnung von Vorhaft, Auslandsstrafe und verbüßtem Teil, Hälfte und mindestens drei Monate, Brücke zu `StVG.BedingteEntlassung`), **welches Gericht in welchem Zeitpunkt zuständig ist** (RS0116527, RS0126239, RG0000191) und **wann das Gericht im Urteil ausspricht, dass der elektronisch überwachte Hausarrest für einen bestimmten Zeitraum nicht in Betracht kommt** (§ 266: Voraussetzungen, Prognosemaßstab nach § 43 Abs 1 StGB, Höchstzeitraum nach § 46 Abs 1 StGB, Anfechtung mit Berufung, Aufhebung bei nachträglichen Umständen). Die §§ 265a, 265b und 265c sind aufgehoben.

Zitate:
* **§ 265 StPO:**
  * § 265 Abs 1 Satz 1: „Liegen die zeitlichen Voraussetzungen für die bedingte Entlassung aus einer Freiheitsstrafe infolge Anrechnung einer Vorhaft, einer im Ausland verbüßten Strafe oder des verbüßten Teils einer Freiheitsstrafe, auf die nach §§ 31, 40 StGB Bedacht zu nehmen ist, schon im Zeitpunkt des Urteils vor, so hat das Gericht dem Angeklagten den Rest der Strafe unter Bestimmung einer Probezeit mit Beschluss bedingt nachzusehen, wenn auch die übrigen im § 46 StGB genannten Voraussetzungen vorliegen.“
  * § 265 Abs 1 Satz 2: „Gleiches gilt, wenn die Voraussetzungen im Zeitpunkt der Entscheidung über die Nichtigkeitsbeschwerde oder Berufung vorliegen.“
  * § 265 Abs 2: „Für den Beschluß nach Abs. 1 und für das Verfahren nach einer solchen bedingten Entlassung gelten die Bestimmungen des 24. Hauptstückes dem Sinne nach.“
* **§ 265a StPO:**
  * § 265a: „(Aufgehoben; BGBl. Nr. 423/1974, Art. I Z. 82)“
* **§ 265b StPO:**
  * § 265b: „(Aufgehoben)“
* **§ 265c StPO:**
  * § 265c: „(Aufgehoben; BGBl. Nr. 423/1974, Art. I Z. 82)“
* **§ 266 StPO:**
  * § 266 Abs 1 Satz 1: „Das Gericht kann im Strafurteil aussprechen, dass eine Anhaltung im elektronisch überwachten Hausarrest (§ 156b StVG) für einen bestimmten, längstens für den im § 46 Abs. 1 StGB genannten Zeitraum nicht in Betracht kommt, wenn auf Grund bestimmter Tatsachen anzunehmen ist, dass eine solche Anhaltung nicht genügen werde, um den Verurteilten von weiteren strafbaren Handlungen abzuhalten, oder es ausnahmsweise der Vollstreckung der Strafe in der Anstalt bedarf, um der Begehung strafbarer Handlungen durch andere entgegenzuwirken.“
  * § 266 Abs 1 Satz 2: „§ 43 Abs. 1 letzter Satz StGB gilt dabei sinngemäß.“
  * § 266 Abs 1 Satz 3: „Dieser Ausspruch oder sein Unterbleiben bildet einen Teil des Ausspruchs über die Strafe und kann zugunsten und zum Nachteil des Angeklagten mit Berufung angefochten werden.“
  * § 266 Abs 2: „Wenn nachträglich Umstände eintreten oder bekannt werden, bei deren Vorliegen im Zeitpunkt des Urteils kein Ausspruch nach Abs. 1 gefällt worden wäre, so hat das Gericht diesen aufzuheben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 265: 55 Treffer, 10 gelesen; § 265a: 11 Treffer, 10 gelesen; § 265b: 0 Treffer (heißt nur: unter dieser Norm ist im RIS nichts verzeichnet); § 265c: 3 Treffer, alle gelesen; § 266: 15 Treffer, 10 gelesen. Nicht abgefragt: die übrigen 45 Treffer zu § 265, einer zu § 265a und 5 zu § 266, VwGH und VfGH.

* **OGH RS0116527** (`ECLI:AT:OGH0002:2002:RS0116527`, 11Os24/02; 14Os141/05z; 13Os9/10p; 15Os86/10a (15Os87/10y); 15Os78/12b; 15Os110/17s; 2017-09-19; zu § 265): »Treten die zeitlichen Voraussetzungen für eine bedingte Entlassung aus der Freiheitsstrafe auf Grund anzurechnender Vorhaften nach dem Urteil erster Instanz, aber noch vor der Einleitung des Strafvollzuges ein, dann ist zur Entscheidung über die bedingte Entlassung in analoger Anwendung des § 265 StPO das erkennende Gericht (gegebenenfalls in der Zusammensetzung gemäß § 13 Abs 3 StPO) zuständig. Andernfalls müsste der Verurteilte nur zur Ermöglichung des grundsätzlich dem Vollzugsgericht vorbehaltenen Ausspruchs seiner bedingten Entlassung die Strafe antreten.«
  Gerechnet in `zustaendigesGericht` und `nachsichtNachParagraph265` (treten die zeitlichen Voraussetzungen auf Grund anzurechnender Vorhaften nach dem Urteil erster Instanz, aber vor der Einleitung des Strafvollzugs ein, entscheidet in analoger Anwendung des § 265 das erkennende Gericht).
* **OGH RS0126239** (`ECLI:AT:OGH0002:2010:RS0126239`, 15Os86/10a (15Os87/10y); 2010-09-15; zu § 265): »Angesichts der klaren und überschneidungsfreien Kompetenzabgrenzung zwischen erkennendem Gericht bzw Rechtsmittelgericht nach § 265 Abs 1 StPO und Vollzugsgericht nach § 16 Abs 2 Z 12 StVG besteht für eine analoge Anwendung des § 265 Abs 1 StPO durch das Vollzugsgericht mangels Vorliegens einer planwidrigen Lücke keine gesetzliche Grundlage.«
  Gerechnet in `zustaendigesGericht` und `nachsichtNachParagraph265` (wegen der klaren Kompetenzabgrenzung zwischen erkennendem Gericht beziehungsweise Rechtsmittelgericht und Vollzugsgericht gibt es keine analoge Anwendung des § 265 Abs 1 durch das Vollzugsgericht).
* **OLG Graz RG0000191** (`ECLI:AT:OLG0639:2021:RG0000191`, 10Bs54/21y; 2021-03-09; zu § 265): »Bei fristgerechter (§ 284 StPO) Berufungsanmeldung ist mit der Erklärung des Angeklagten selbst, eine Freiheitsstrafe einstweilen antreten zu wollen (§ 294 Abs 1 zweiter Satz StPO) die weitere Haft als Strafhaft zu behandeln. Bedingte Entlassung durch das Vollzugsgericht kommt nicht in Betracht, weil deren Bezugspunkt die Rechtskraft des Strafausspruches (§ 260 Abs 1 Z 3 StPO) ist (ebenso Pieber in WK² StVG § 152 Rz 4, aA Drexler/Weger, StVG4 § 1 Rz 32, § 16 Rz 2).«
  Gerechnet in `bedingteEntlassungDurchVollzugsgericht` (Entscheidung des Oberlandesgerichts Graz: bei fristgerechter Berufungsanmeldung ist mit der Erklärung, die Freiheitsstrafe einstweilen antreten zu wollen, die weitere Haft Strafhaft, eine bedingte Entlassung durch das Vollzugsgericht kommt nicht in Betracht).
* **OGH RS0098777** (`ECLI:AT:OGH0002:1969:RS0098777`, 10Os25/67; 12Os37/83; 12Os1/08a (12Os2/08y); 13Os54/10f; 2010-08-19; zu § 265): »Bei der Beantwortung der Frage, ob es sich bei jener Tat, deren der Angeklagte in der Hauptverhandlung neu beschuldigt wird, um eine gegenüber der von der Anklageschrift erfassten strenger zu bestrafende Tat handelt, kommt es ausschließlich auf die abstrakte gesetzliche Strafdrohung an. Ob und inwieweit der für das frühere (den Gegenstand der schriftlichen Anklage bildende) Delikt vom Gesetz festgelegte Strafrahmen aus besonderen Gründen, etwa wegen der gebotenen Berücksichtigung einer in einem anderen Urteil ausgesprochenen Strafe gemäß dem § 265 StPO, im konkreten Fall nicht mehr voll ausgeschöpft werden kann, bleibt bei diesem Vergleich außer Betracht.«
  Gerechnet im Modul `UnzustaendigkeitAusdehnung` (Funktion `zustimmungDesAngeklagtenErforderlich`, § 263 Abs 1 Satz 2: Vergleich der Strafgesetze nach der abstrakten Strafdrohung, ohne Bedachtnahme nach der früheren Fassung des § 265).
* **OGH RS0090813** (`ECLI:AT:OGH0002:1949:RS0090813`, 1Os257/49; 5Os1150/53; 12Os50/66; 10Os121/67; 11Os161/71; 13Os52/72; 13Os84/72; 12Os179/72; 10Os51/74; 10Os98/75; 13Os110/75; 11Os1/76; 10Os156/76; 13Os165/76; 10Os56/77; 9Os149/80; 12Os62/81; 12Os47/81; 9Os149/81; 13Os175/82; 9Os116/83; 9Os84/84; 13Os106/84; 13Os160/84; 10Os1/85; 11Os78/85; 12Os135/85; 12Os38/86; 12Os110/86; 9Os114/86; 10Os55/87; 13Os61/87; 14Os90/88; 14Os190/88; 14Os154/89 (14Os155/89); 13Os86/91; 12Os44/92; 15Os29/93; 15Os90/93; 14Os26/94 (14Os29/94); 11Os83/94; 13Os141/94; 15Os191/94; 14Os22/95; 15Os6/95; 13Os41/97; 11Os49/97; 1Bkd1/95; 12Os31/03; 12Os46/03; 12Os131/04; 12Os60/04; 12Os92/05d; 15Os127/05y; 15Os10/06v; 11Os116/06b; 13Os74/07t; 1Bkd3/07; 13Os24/08s; 14Os92/08y (14Os93/08w); 13Os35/10m; 12Os190/10y; 13Os17/11s; 12Os115/14z; 13Os25/15y; 14Os41/15h; 13Os134/15b (13Os135/15z; 13Os136/15x); 26Os15/15y; 15Os129/17k (15Os130/17g); 13Os95/18x; 14Os85/23s; 13Os53/23b; 15Os45/25v; 12Os84/25g; 2025-09-17; zu § 265): »Unanwendbarkeit des § 265 StPO (nunmehr § 31 StGB), wenn ein Teil mehrerer strafbarer Handlungen vor, ein Teil davon nach Fällung des früher ergangenen Strafurteiles begangen wurde.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098577** (`ECLI:AT:OGH0002:1985:RS0098577`, 12Os87/85; 14Os72/18x; 2019-01-29; zu § 265): »Ein Verstoß gegen die Bestimmung des § 265 StPO (nF) bewirkt keine Überschreitung der Strafbefugnis.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0085988** (`ECLI:AT:OGH0002:1965:RS0085988`, 10Os5/64; 9Os8/66; 10Os10/69 (10Os11/69 -10Os13/69); 12Os103/68; 10Os240/71; 11Os18/75 (11Os19/75); 9Os137/76; 13Os39/81; 12Os191/80; 12Os15/82; 9Os31/84; 9Os98/85; 9Os161/85 (9Os162/85); 10Os46/86; 12Os158/87; 11Os63/94; 14Os108/95 (14Os109/95); 14Os123/95; 15Os85/96; 14Os6/02; 13Os101/16a; 12Os131/17g; 2018-06-21; zu § 265): »§ 22 Abs 1 FinStrG schreibt für den Fall der Realkonkurrenz von Finanzvergehen mit Straftaten anderer Art Kumulierungspflicht vor. § 21 Abs 3 FinStrG bezieht sich nur auf das Zusammentreffen zweier im Verhältnis der §§ 31, 40 StGB zueinander stehender Finanzvergehen. Selbst wenn daher bei zwei Urteilen, von denen eines wegen eines Nicht-Finanzvergehens, das zweite wegen eines Finanzvergehens erging, die Voraussetzungen der §§ 31, 40 StGB gegeben wären, kann die letztgenannte Gesetzesbestimmung nicht angewendet werden.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0121050** (`ECLI:AT:OGH0002:2006:RS0121050`, 13Os68/06h; 13Os57/07t; 15Os60/07y; 14Os74/08a; 15Os51/11f; 12Os4/16d; 11Os43/18k; 11Os96/24p; 2024-10-22; zu § 265): »Im Vorverfahren hat der Untersuchungsrichter das Vorliegen eines Entschlagungsrechtes nach § 152 Abs 1 und 2 StPO anhand der ihm vorliegenden Beweismittel zu prüfen. Ergibt sich daraus kein Hinweis auf ein Entschlagungsrecht, scheidet Nichtigkeit nach § 152 Abs 5 StPO aus. Bei Verlesung des Protokolls über die kontradiktorische Vernehmung in der Hauptverhandlung, beziehungsweise Vorführung deren Bild- und Tonaufnahme (§ 252 Abs 1 Z 2a StPO) kann eine Verletzung des § 152 Abs 5 StPO, gestützt auf § 281 Abs 1 Z 3 StPO, nicht erfolgreich gerügt werden, weil Z 3 ihrem Wortlaut nach nur auf Vorgänge in der Hauptverhandlung abstellt, der Zeuge aber in derselben nicht ausgesagt hat. Wenn sich der Beschwerdeführer gegen die Vorführung der Bild- und Tonaufnahme in der Hauptverhandlung nicht verwahrt und der Verlesung des Vernehmungsprotokolls sogar ausdrücklich zugestimmt hat, scheidet ein Erfolg der Verfahrensrüge unter dem Aspekt des § 281 Abs 1 Z 2 StPO von vornherein aus. Ebenso scheitert eine Urteilsanfechtung aus § 281 Abs 1 Z 3 StPO unter dem Gesichtspunkt fehlender Verlesungsermächtigung am ausdrücklichen Einverständnis des Beschwerdeführers mit dem Ersatz der unmittelbaren Abhörung des Zeugen durch dessen vor der Hauptverhandlung abgelegte Aussage.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0061308** (`ECLI:AT:OGH0002:1994:RS0061308`, 14Os30/94; 11Os103/94 (11Os104/94; 11Os105/94); 14Os45/00; 13Os81/01; 13Os109/02; 15Os160/02; 11Os92/03; 14Os156/03; 15Os34/04; 15Os117/04; 12Os16/06d; 12Os87/06w; 12Os130/06v; 11Os69/07t; 15Os27/08x; 14Os133/10f; 13Os31/23t; 2023-04-19; zu § 265): »Bei der Prüfung der Verhältnismäßigkeit der Untersuchungshaft in Bezug auf die zu erwartende (Freiheitsstrafe) Strafe ist die Möglichkeit einer bedingten Entlassung aus der Strafhaft zu berücksichtigen.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0055531** (`ECLI:AT:OGH0002:1957:RS0055531`, Bkd62/56; Bkd93/58; Ds57/50; Bkd64/75; Bkd83/80; Ds9/09; 2009-09-29; zu § 265): »Eine buchstäbliche Anwendung der Norm des § 265 StPO auf das anwaltschaftliche Disziplinarverfahren ist mangels bestimmter Strafsätze für die im § 2 DSt genannten Disziplinarvergehen nicht möglich; die Disziplinarbehörden sollen sich aber bei der Strafbemessung im Einzelfall unter den Voraussetzungen des § 265 StPO von der dieser Gesetzesstelle letztlich zugrunde liegenden Rechtsidee der Rücksichtnahme auf die Vorstrafe, um Nachteile zu beseitigen, die für den Beschuldigten mit einer Teilung des Verfahrens verbunden sein können, leiten lassen.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0091585** (`ECLI:AT:OGH0002:1951:RS0091585`, 5Os714/51; 5Os302/54; 9Os239/59; 12Os251/68; 10Os121/70; 10Os19/72; 11Os134/72; 9Os3/72; 12Os75/76; 12Os120/76; 12Os127/77; 12Os114/78; 13Os3/80; 12Os22/80; 13Os192/80; 11Os57/82; 9Os43/82; 9Os33/83; 9Os70/83; 9Os125/83; 9Os147/83; 9Os137/83; 13Os207/83; 9Os46/84; 12Os74/84; 10Os111/84; 9Os118/84; 12Os104/84; 13Os30/85; 12Os41/85; 9Os109/85; 12Os54/85; 13Os64/86; 9Os115/86; 12Os172/86; 12Os112/87; 14Os26/88; 15Os141/88; 13Os22/89; 11Os83/90; 15Os141/91; 15Os10/92; 14Os112/93; 11Os138/93; 11Os174/94; 11Os31/95 (11Os33/95; 11Os34/95; 11Os35/95); 11Os87/95; 11Os1/96 (11Os11/96); 14Os27/96; 11Os55/96 (11Os84/96); 13Os64/96; 11Os15/96; 13Os161/00; 12Os15/03; 11Os3/04; 12Os37/04; 13Os74/10x; 13Os88/11g; 13Os131/13g; 17Os29/14i; 17Os40/14g (17Os41/14d); 20Os6/15f; 14Os8/17h; 12Os8/17v; 22Ds3/19i; 25Ds1/20v; 14Os68/20m; 2Ds2/21y; 12Os29/23s; 23Ds9/23k; 23Ds9/25p; 2Ds3/26b; 2026-11-24; zu § 265a): »Ein Geständnis des Tatsächlichen stellt keinen Milderungsgrund dar.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0091357** (`ECLI:AT:OGH0002:1975:RS0091357`, 9Os1/75; 9Os139/74; 9Os111/74; 10Os174/75; 1976-02-24; zu § 265a): »Bei Beantwortung der Frage nach dem Vorliegen der gesetzlichen Erfordernisse für eine außerordentliche Milderung nach § 41 StGB ist kein strengerer Maßstab anzulegen als nach der bisherigen Praxis zu den Bestimmungen der §§ 54 und 266 StG sowie der §§ 265 a und 339 StPO.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0091166** (`ECLI:AT:OGH0002:1972:RS0091166`, 13Os41/72; 13Os28/72; 9Os69/72; 13Os79/72; 9Os1/75; 1975-02-19; zu § 265a): »Unter den wichtigsten Milderungsumständen (im Sinne des § 265 a StPO) sind nicht nur die in den §§ 46, 47 StG (nunmehr § 34 StGB) demonstrativ aufgezählten, sondern auch gleichwertige aus der Beschaffenheit des Täters oder der Tat abzuleitende Umstände zu verstehen, so insbesondere auch ein relativ geringer Unrechtsgehalt der Tat. Liegen solche Umstände vor, so ist das außerordentliche Milderungsrecht anzuwenden, wenn diese Milderungsgründe eine Strafe selbst im Ausmaß der Untergrenze des Strafsatzes als unverhältnismäßig hoch erscheinen lassen und ihnen nicht gleichwertige Erschwerungsumstände gegenüberstehen.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098589** (`ECLI:AT:OGH0002:1974:RS0098589`, 12Os170/73; 1974-01-22; zu § 265a): »Bei einem Angeklagten der als gefährlicher Krimineller vom Typ des Hangtäters ausgewiesen ist (zahlreiche einschlägige Vorstrafen, Vielzahl von Fakten, Straftaten in mehreren Ländern), muß die Resozialisierungsprognose äußerst ungünstig beurteilt werden. Bei ihm steht ein möglichst wirksamer Schutz der Allgemeinheit vor dem zu befürchtenden Rückfall gegenüber anderen Strafzwecken im Vordergrund, was die Anwendung des außerordentlicher Milderungsrechtes von vornherein ausschließt.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098593** (`ECLI:AT:OGH0002:1965:RS0098593`, 9Os32/65; 10Os153/72; 1972-11-14; zu § 265a): »Hat das Geschwornengericht die Strafe innerhalb des gesetzlichen Strafrahmens verhängt und kam es zu dieser Strafe durch unrichtige Anwendung des außerordentliches Milderungsrechtes, so ist der Nichtigkeitsgrund nach § 345 Abs 1 Z 13 StPO nicht gegeben.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098591** (`ECLI:AT:OGH0002:1972:RS0098591`, 13Os35/72; 1972-05-17; zu § 265a): »Eine (hier nur theoretische) Sorgepflicht stellt keinen Milderungsgrund im Sinne des § 265 a StPO dar.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098601** (`ECLI:AT:OGH0002:1972:RS0098601`, 13Os6/72; 1972-02-10; zu § 265a): »Obgleich das Strafgesetz Raub im Familienverhältnis - anders als etwa Familiendiebstahl (§ 463 StG) - nicht privilegiert, so muß doch im Rahmen der Strafzumessung in Betracht gezogen werden, daß die Grenzen zwischen mein und dein unter nächsten Angehörigen nicht so scharf gezogen sind wie sonst. So gesehen stellt sich der Umstand, daß der Angeklagte die Tat innerhalb der Familie, und zwar an seiner Ehefrau beging, als gewichtiger - unrechtsmindernder - Milderungsgrund dar.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098600** (`ECLI:AT:OGH0002:1970:RS0098600`, 11Os16/70; 1970-06-11; zu § 265a): »Anwendung des § 265 a StPO bei einem Angeklagten, den der Strafvollzug infolge seines Alters (circa sechzig Jahre) besonders hart triftt.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0088346** (`ECLI:AT:OGH0002:1953:RS0088346`, 5Os98/53; 5Os567/56; 8Os385/58; 8Os51/61; 8Os139/61; 8Os273/61; 5Os1128/31; 1961-10-27; zu § 265a): »Die Frage, ob im Einzelfalle bei einem straffälligen Jugendlichen das außerordentliche Milderungsrecht des § 54 StG oder die Bestimmungen des § 265 a StPO anzuwenden sind, ist danach zu beantworten, unter welches StG der Angeklagte fiele, wenn er nicht jugendlich wäre.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098602** (`ECLI:AT:OGH0002:1959:RS0098602`, 9Os163/58; 1959-01-27; zu § 265a): »Eine Verletzung der im § 265 a StPO in Ansehung der Strafdauer vorgesehenen Grenze des Milderungsrechtes liegt nur dann vor, wenn die früher zuerkannten Strafen und die neuerlich verhängte Strafe zusammen das im Gesetz vorgesehene Mindeststrafausmaß von sechs Monaten nicht erreichen. Wenn hiebei gemäß § 265 StPO auf zuvor verhängte Geldstrafen Rücksicht zu nehmen ist, sind bei der Prüfung, ob durch das neue Urteil die Grenzen des Milderungsrechtes überschritten wurden, die gemäß § 266 StPO ausgesprochenen Ersatzfreiheitsstrafen in Betracht zu ziehen.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098613** (`ECLI:AT:OGH0002:1972:RS0098613`, 9Os203/71; 1972-04-20; zu § 265c): »Bei den im § 265 c StPO angeführten Voraussetzungen der Strafumwandlung handelt es sich um erschöpfend aufgezählte Umstände.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098618** (`ECLI:AT:OGH0002:1965:RS0098618`, 9Os136/65; 1965-11-25; zu § 265c): »Die Versagung einer Strafumwandlung nach dem § 265 c StPO kann nie mit Nichtigkeitsbeschwerde, sondern immer nur mit Berufung angefochten werden. Über die Voraussetzungen für die Strafumwandlung nach der Z 3 dieser Gesetzesstelle.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098621** (`ECLI:AT:OGH0002:1960:RS0098621`, 8Os190/60; 1960-09-12; zu § 265c): »Dem Verführer kann das Anvertrautsein der Verführten nicht als besonders verlockende Gelegenheit zugebilligt werden.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0059313** (`ECLI:AT:OGH0002:1961:RS0059313`, 9Os380/61 (9Os381/61 - 9Os388/61); 15Os165/00; 2Ob177/06b; 2007-04-12; zu § 266): »Zur Uneinbringlichkeit der Geldstrafe als Voraussetzung des Vollzuges der Ersatzfreiheitsstrafe.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0102484** (`ECLI:AT:OGH0002:1996:RS0102484`, StPO § 266; 1996-09-13; zu § 266): »Übersicht der Entscheidungen zu § 266 StPO A Allgemeines B Einzelfälle«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098650** (`ECLI:AT:OGH0002:1957:RS0098650`, 5Os1166/56; Os539/27; 11Os156/68; 12Os54/78; 1978-10-05; zu § 266): »Die Erwägung einer allfälligen Uneinbringlichkeit darf das Gericht nicht davon abhalten, dem Gesetz entsprechend eine Geldstrafe zu verhängen. (Gegebenenfalls ist von der Bestimmung des § 260 lit a StG Gebrauch zu machen). Ansonsten wird der Strafausspruch aufgehoben.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0091541** (`ECLI:AT:OGH0002:1952:RS0091541`, 5Os1107/52 (5Os1108/52 - 5Os1110/52); 10Os73/61; 10Os98/67 (10Os99/67); 10Os170/73; 10Os66/74 (10Os91/74); 12Os19/75; 1975-02-18; zu § 266): »Wird der Vollzug der Freiheitsstrafe, nicht aber der Geldstrafe aufgeschoben, so ist die Verwahrungshaft und Untersuchungshaft auf die zunächst zu vollstreckende Strafe, das ist die Geldstrafe, anzurechnen, wobei für die Frage, in welchem Umfange die Anrechnung der Vorhaft auf die Geldstrafe zu erfolgen hat, die Höhe der nach § 266 StPO ausgesprochenen Ersatzfreiheitsstrafe maßgebend ist.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098622** (`ECLI:AT:OGH0002:1971:RS0098622`, 11Os191/71; 1971-11-15; zu § 266): »Abschöpfung der Einkommensspitze auf einen vergleichsweise geringen, dem Existenzminimum nahekommenden Betrag für die Dauer der tatschuldangemessenen Arreststrafe (Ersatzfreiheitsstrafe) bei der Strafumwandlung nach § 261 StG.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098658** (`ECLI:AT:OGH0002:1970:RS0098658`, 12Os306/69; 1970-01-21; zu § 266): »Das Verbot der reformatio in peius gilt auch für die vom Berufungsgericht verhängte Ersatzfreiheitsstrafe im Verhältnis zu der vom Erstgericht verhängten Freiheitsstrafe.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0071836** (`ECLI:AT:OGH0002:1954:RS0071836`, 5Os628/54; 12Os80/68; 1968-06-05; zu § 266): »Die Verhängung einer Ersatzfreiheitsstrafe für den Fall der Uneinbringlichkeit des für verfallen erklärten unzulässigen Entgelts (§ 4 Abs 1 PrTrG) entbehrt einer gesetzlichen Grundlage.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098662** (`ECLI:AT:OGH0002:1967:RS0098662`, 10Os98/67 (10Os99/67); 1967-05-09; zu § 266): »Bei Verurteilung zu einer Freiheitsstrafe und Geldstrafe ist die Verwahrungshaft und Untersuchungshaft auf beide Strafen anzurechnen. Werden allerdings nebeneinander eine Freiheitsstrafe und eine Geldstrafe unbedingt verhängt, so wirkt sich der Ausspruch über die Anrechnung der Verwahrungshaft und Untersuchungshaft primär auf die Freiheitsstrafe aus, die hiedurch im Umfange der anzurechnenden Haftzeit als verbüßt gilt. Wird aber der Vollzug der Freiheitsstrafe, nicht auch jener der im gleichen Urteil verhängten Geldstrafe bedingt aufgeschoben, so ist die Verwahrungshaft und Untersuchungshaft auf die zunächst zu vollstreckende Strafe, also auf die Geldstrafe, anzurechnen, wobei für die Beantwortung der Frage, in welchem Umfange die Anrechnung der Vorhaft auf die Geldstrafe zu erfolgen hat, die Höhe der nach § 266 StPO ausgesprochenen Ersatzfreiheitsstrafe maßgebend ist.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0055353** (`ECLI:AT:OGH0002:1964:RS0055353`, Bkd17/64; Bkd17/65; 1965-05-10; zu § 266): »Es ist im Disziplinarstatut nirgends festgelegt, daß für den Fall, daß eine verhängte Geldbuße uneinbringlich ist, über den Beschuldigten eine Ersatzstrafe verhängt werden könnte. Auch eine Analogie mit Bestimmungen der Strafprozeßordnung kommt hier nicht in Frage.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098674** (`ECLI:AT:OGH0002:1948:RS0098674`, 3Os36/48; 5Os1220/55; 8Os158/60; 1960-09-05; zu § 266): »Gegen eine auf Grund des Strafumwandlungsrechtes nach § 261 StG verhängte Geldstrafe ist eine Berufung zu Gunsten des Angeklagten wegen Herabsetzung dieser Geldstrafe nicht zulässig, es sei denn, daß die für den Fall der Uneinbringlichkeit der verhängten Geldstrafe nach § 266 StPO angedrohte Freiheitsstrafe die Hälfte des im Gesetze angedrohten Mindestmaßes dieser Freiheitsstrafe übersteigt (§ 283 Abs 1 StPO).«
  Gelesen und nicht übernommen, siehe unten.

Gelesen und nicht übernommen:
* RS0090813, RS0098577 und RS0085988 (OGH, zu § 265): Alle drei gehören zum früheren § 265 (Bedachtnahme auf frühere Strafen, heute § 31 StGB): Er sei nunmehr in § 31 StGB geregelt, ein Verstoß bewirke keine Überschreitung der Strafbefugnis, und für das Zusammentreffen von Finanzvergehen gelte § 21 Abs 3 FinStrG nur im Verhältnis der §§ 31, 40 StGB. Der heutige § 265 regelt die bedingte Nachsicht des Strafrests; die Rechtssätze zur älteren Fassung sind nicht übernommen.
* RS0121050 (OGH, zu § 265): Der Rechtssatz betrifft das Entschlagungsrecht nach § 152 und die Rüge der Verlesung des Vernehmungsprotokolls; ein Bezug zum Inhalt des heutigen § 265 ist im gelesenen Text nicht erkennbar.
* RS0061308 (OGH, zu § 265): Er sagt, dass bei der Prüfung der Verhältnismäßigkeit der Untersuchungshaft die Möglichkeit der bedingten Entlassung zu berücksichtigen ist; das ist eine Wertung in der Haftprüfung (§ 173) ohne Rechenregel zu § 265.
* RS0055531 (Disziplinarbehörde der Rechtsanwälte, zu § 265): Er betrifft das anwaltliche Disziplinarverfahren, in dem § 265 in der älteren Fassung nur dem Gedanken nach beachtet wird; kein Ablauf der Strafprozessordnung.
* RS0091585, RS0091357, RS0091166, RS0098589, RS0098593, RS0098591, RS0098601, RS0098600, RS0088346 und RS0098602 (zu § 265a): Alle zehn betreffen das bis 1974 geltende außerordentliche Milderungsrecht des § 265a (wichtigste Milderungsumstände, Hangtäter, Sorgepflicht, Alter) oder allgemein Milderungsgründe; der § 265a ist aufgehoben, die Fragen sind heute solche des § 41 StGB und des § 34 StGB. Die Rechtssätze zur älteren Fassung sind nicht übernommen.
* RS0098613, RS0098618 und RS0098621 (zu § 265c): Alle drei betreffen die bis 1974 geltende Strafumwandlung des § 265c (erschöpfende Aufzählung der Voraussetzungen, Anfechtung nur mit Berufung, Anvertrautsein); der Paragraph ist aufgehoben, die Rechtssätze zur älteren Fassung sind nicht übernommen.
* RS0059313, RS0102484, RS0098650, RS0091541, RS0098622, RS0098658, RS0071836, RS0098662, RS0055353 und RS0098674 (zu § 266): Alle zehn betreffen die frühere Fassung des § 266 (Ersatzfreiheitsstrafe bei Uneinbringlichkeit der Geldstrafe, Strafumwandlung nach dem früheren Recht, Anrechnung der Haft); der heutige § 266 betrifft den Hausarrest-Ausspruch. Die Rechtssätze zur älteren Fassung sind nicht übernommen. Zur Ersatzfreiheitsstrafe heute siehe `StGB.Ersatzfreiheitsstrafe`.

## Spannungen

Keine Spannung zwischen Gesetz und Rechtsprechung gefunden.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Zeitliche Voraussetzungen … infolge Anrechnung‘ in § 265 Abs 1 Satz 1:** Das Modell rechnet die zeitlichen Voraussetzungen als Hälfte der Strafe, mindestens drei Monate, mit der Summe aus Vorhaft, im Ausland verbüßter Strafe und verbüßtem Teil nach §§ 31, 40 StGB als angerechneter Zeit (`StVG.BedingteEntlassung.haelfteErreicht`, `dreiMonateTage`); den Beginn der Drei-Monats-Rechnung nimmt es als Eingabe.
* **‚Längstens für den im § 46 Abs 1 StGB genannten Zeitraum‘ in § 266 Abs 1 Satz 1:** Das Modell liest den Zeitraum als die Zeit bis zur Hälfte der Strafe, mindestens drei Monate (derselbe Zeitraum wie bei der bedingten Entlassung); ein längerer Zeitraum ist ausgeschlossen (Obergrenze).
* **‚Dem Sinne nach‘ in § 265 Abs 2:** Das Modell nimmt die sinngemäße Geltung des 24. Hauptstücks als Lesart-Eingabe (sinngemaessAnwendbar); das 24. Hauptstück selbst ist in diesem Paket nicht gerechnet.
* **‚§ 43 Abs. 1 letzter Satz StGB‘ in § 266 Abs 1 Satz 2:** § 43 Abs 1 StGB hat im Repo zwei Sätze; ‚letzter Satz‘ ist Satz 2 (die Gesichtspunkte Art der Tat, Person des Rechtsbrechers, Grad der Schuld, Vorleben, Verhalten nach der Tat). Das Modell liest die sinngemäße Geltung so, dass diese Gesichtspunkte in die beiden Wertungen des Satzes 1 eingehen, und rechnet den Maßstab über die gespiegelte Prognose von `StGB.BedingteNachsicht.nachsicht43` (`hausarrestAusschlussNachMassstab43`); ob der Verweis auch Satz 1 des § 43 Abs 1 (die Prognosefrage) mitmeint, sagt der Wortlaut nicht.
* **‚Oder‘ in § 266 Abs 1 Satz 1:** Das Modell liest die beiden Voraussetzungen (nicht genügende Abhaltung, Vollstreckung in der Anstalt) als gleichrangige Gründe, von denen jeder genügt.

## Befunde

* **Nachsicht im Urteil (`nachsicht_beispiele_265`):** Die Voraussetzungen liegen bei Hälfte und mindestens drei Monaten angerechneter Zeit vor; das erkennende Gericht und das Rechtsmittelgericht entscheiden, nicht das Vollzugsgericht; mit Berufungsanmeldung und Strafantritt kommt keine bedingte Entlassung in Betracht.
* **Hausarrest (`hausarrest_beispiele_266`):** Der Ausspruch ist möglich, wenn eine der Voraussetzungen vorliegt und der Zeitraum nicht über die Hälfte der Strafe (mindestens drei Monate) hinausgeht; nachträgliche Umstände heben ihn auf.
* **Maßstab und Anfechtung (`hausarrest_beispiele_266`):** Die Prognose nach § 43 StGB steht gespiegelt (genügt die Androhung und bedarf es nicht der Vollstreckung, fehlt jede Voraussetzung des Ausspruchs); die fünf Gesichtspunkte sind zu berücksichtigen; Ausspruch und Unterbleiben sind mit Berufung anfechtbar.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Das Modell rechnet nicht, ob die übrigen Voraussetzungen des § 46 StGB (Prognose) vorliegen.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026, nach dem Review): 27 Mutanten, 26 gültig, 24 getötet, 2 überlebt, 1 ungültig. Alle Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (kommutativ, auch mit ‚offen‘); sie sind gleichwertig. Der echte Überlebende des ersten Laufs (`≤` statt `<` bei der Drei-Monats-Grenze in `zeitlicheVoraussetzungenErreicht`) ist durch Beispiele an der Grenze (180 Tage Strafe, 90 und 89 Tage angerechnet) getötet. Definitionen ohne gültigen Mutanten: `nachsichtNachParagraph265`, `hauptstueck24Gilt`, `Prognosegesichtspunkt.beruecksichtigen`, `berufungGegenAusspruch` (Aufzählungen und `match`).

## Nicht modelliert

* @nicht-modelliert p265a/t1: Aufhebungsvermerk (BGBl. Nr. 423/1974, Art. I Z. 82) ohne Rechtsinhalt.
* @nicht-modelliert p265b/t1: Aufhebungsvermerk ohne Rechtsinhalt.
* @nicht-modelliert p265c/t1: Aufhebungsvermerk (BGBl. Nr. 423/1974, Art. I Z. 82) ohne Rechtsinhalt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 265, 265a, 265b, 265c, 266 StPO, OGH RS0116527, RS0126239, OLG Graz RG0000191 | `nachsicht_beispiele_265`, `hausarrest_beispiele_266`

namespace AustrianLawLean.StPO.NachsichtHausarrest

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StVG.BedingteEntlassung (haelfteErreicht dreiMonateTage)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 265: Bedingte Nachsicht des Strafrests im Urteil -/

/-- § 265 Abs 1 Satz 1 (Zeitliche Voraussetzungen): Die Hälfte der Strafe, mindestens aber drei Monate, sind infolge Anrechnung einer Vorhaft, einer im Ausland verbüßten Strafe oder des verbüßten Teils einer Freiheitsstrafe, auf die nach §§ 31, 40 StGB Bedacht zu nehmen ist, schon erreicht. Brücke zu `StVG.BedingteEntlassung.haelfteErreicht` und `dreiMonateTage`; der Beginn der Drei-Monats-Rechnung ist die Eingabe beginnDerAnrechnung.
    * @key p265/abs1/satz1 -/
def zeitlicheVoraussetzungenErreicht (gesamtTage vorhaftTage auslandsstrafeTage verbuessterTeilTage : Nat) (beginnDerAnrechnung : Datum) : Bool :=
  haelfteErreicht gesamtTage (vorhaftTage + auslandsstrafeTage + verbuessterTeilTage)
    && decide (dreiMonateTage beginnDerAnrechnung ≤ vorhaftTage + auslandsstrafeTage + verbuessterTeilTage)

/-- § 265 Abs 1 Satz 1: Liegen die zeitlichen Voraussetzungen der bedingten Entlassung schon im Zeitpunkt des Urteils vor, so hat das Gericht dem Angeklagten den Rest der Strafe unter Bestimmung einer Probezeit mit Beschluss bedingt nachzusehen, wenn auch die übrigen im § 46 StGB genannten Voraussetzungen vorliegen (hinreichende Bedingung: beide `ja`, dann `besteht`; sonst `nichtGeregelt`).
    * @key p265/abs1/satz1 -/
def bedingteNachsichtDesStrafrests (zeitlicheVoraussetzungenImUrteil uebrigeVoraussetzungenNachParagraph46 : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und zeitlicheVoraussetzungenImUrteil uebrigeVoraussetzungenNachParagraph46)

/-- Der Zeitpunkt, zu dem die zeitlichen Voraussetzungen der bedingten Entlassung vorliegen. -/
inductive Voraussetzungszeitpunkt where
  /-- Im Zeitpunkt des Urteils. -/
  | urteil
  /-- Im Zeitpunkt der Entscheidung über die Nichtigkeitsbeschwerde oder Berufung. -/
  | entscheidungUeberNichtigkeitsbeschwerdeOderBerufung
  /-- Nach dem Urteil erster Instanz, aber vor der Einleitung des Strafvollzugs. -/
  | nachUrteilVorBeginnDesStrafvollzugs
  /-- Nach dem Beginn des Strafvollzugs. -/
  | nachBeginnDesStrafvollzugs
  deriving DecidableEq, Repr

/-- Welches Gericht entscheidet. -/
inductive Entscheidungsgericht where
  | erkennendesGericht
  | rechtsmittelgericht
  | vollzugsgericht
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0116527, RS0126239) zu § 265 Abs 1: Im Zeitpunkt des Urteils entscheidet das erkennende Gericht, im Zeitpunkt der Entscheidung über die Nichtigkeitsbeschwerde oder Berufung das Rechtsmittelgericht (Abs 1 Satz 1 und 2); treten die zeitlichen Voraussetzungen nach dem Urteil erster Instanz, aber vor der Einleitung des Strafvollzugs ein, ist in analoger Anwendung des § 265 das erkennende Gericht zuständig; nach dem Beginn des Strafvollzugs entscheidet das Vollzugsgericht, das § 265 Abs 1 nicht analog anwendet.
    * Rechtsprechung zu § 265 Abs 1. -/
def zustaendigesGericht : Voraussetzungszeitpunkt → Entscheidungsgericht
  | .urteil | .nachUrteilVorBeginnDesStrafvollzugs => .erkennendesGericht
  | .entscheidungUeberNichtigkeitsbeschwerdeOderBerufung => .rechtsmittelgericht
  | .nachBeginnDesStrafvollzugs => .vollzugsgericht

/-- § 265 Abs 1 Satz 2 mit RS0116527 und RS0126239: Gleiches gilt, wenn die Voraussetzungen im Zeitpunkt der Entscheidung über die Nichtigkeitsbeschwerde oder Berufung vorliegen; ebenso (analog) vor der Einleitung des Strafvollzugs. Nach dem Beginn des Strafvollzugs wendet das Vollzugsgericht § 265 nicht analog an (`ausgeschlossen`). Sonst entspricht der Ausgang dem von `bedingteNachsichtDesStrafrests` (Eingabe voraussetzungen).
    * @key p265/abs1/satz2 -/
def nachsichtNachParagraph265 (z : Voraussetzungszeitpunkt) (voraussetzungen : Ausgang) : Ausgang :=
  match z with
  | .nachBeginnDesStrafvollzugs => .ausgeschlossen
  | _ => voraussetzungen

/-- Rechtsprechung (RG0000191, Oberlandesgericht Graz) zu § 265: Bei fristgerechter Berufungsanmeldung ist mit der Erklärung des Angeklagten selbst, eine Freiheitsstrafe einstweilen antreten zu wollen, die weitere Haft als Strafhaft zu behandeln; eine bedingte Entlassung durch das Vollzugsgericht kommt dann nicht in Betracht, weil ihr Bezugspunkt die Rechtskraft des Strafausspruchs ist (`ausgeschlossen`, wenn beides gegeben ist; sonst sagt der Rechtssatz nichts, `nichtGeregelt`).
    * Rechtsprechung zu § 265. -/
def bedingteEntlassungDurchVollzugsgericht (berufungFristgerechtAngemeldet angeklagterErklaertStrafantritt : Bool) : Ausgang :=
  if berufungFristgerechtAngemeldet && angeklagterErklaertStrafantritt then .ausgeschlossen else .nichtGeregelt

/-- Wofür § 265 Abs 2 die Bestimmungen des 24. Hauptstücks heranzieht. -/
inductive Gegenstand where
  /-- Der Beschluss nach Abs 1. -/
  | beschlussNachAbs1
  /-- Das Verfahren nach einer solchen bedingten Entlassung. -/
  | verfahrenNachDerBedingtenEntlassung
  /-- Etwas anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 265 Abs 2: Für den Beschluss nach Abs 1 und für das Verfahren nach einer solchen bedingten Entlassung gelten die Bestimmungen des 24. Hauptstücks dem Sinne nach. Die sinngemäße Geltung ist eine Lesart-Eingabe: Ist sie gegeben (`ja`), gelten die Bestimmungen (`besteht`) für die beiden genannten Gegenstände; für anderes sagt der Absatz nichts (`nichtGeregelt`).
    * @key p265/abs2 -/
def hauptstueck24Gilt (g : Gegenstand) (sinngemaessAnwendbar : Wertung) : Ausgang :=
  match g with
  | .anderes => .nichtGeregelt
  | _ => vonWertungHinreichend sinngemaessAnwendbar

/-- Beispiele zu § 265: 360 Tage Strafe, davon 200 Tage Vorhaft angerechnet (Beginn 1. Jänner 2026): Hälfte und drei Monate erreicht; mit nur 80 Tagen nicht; bei 100 Tagen Strafe und 60 angerechneten Tagen ist die Hälfte erreicht, aber nicht die drei Monate; die Zeiten addieren sich; die Zuständigkeit folgt dem Zeitpunkt; die Entlassung durch das Vollzugsgericht kommt bei Berufungsanmeldung mit Strafantritt nicht in Betracht. -/
theorem nachsicht_beispiele_265 :
    zeitlicheVoraussetzungenErreicht 360 200 0 0 ⟨2026, 1, 1⟩ = true ∧ zeitlicheVoraussetzungenErreicht 360 80 0 0 ⟨2026, 1, 1⟩ = false ∧
    zeitlicheVoraussetzungenErreicht 100 60 0 0 ⟨2026, 1, 1⟩ = false ∧
    zeitlicheVoraussetzungenErreicht 360 100 50 40 ⟨2026, 1, 1⟩ = true ∧ zeitlicheVoraussetzungenErreicht 360 100 30 40 ⟨2026, 1, 1⟩ = false ∧
    zeitlicheVoraussetzungenErreicht 180 90 0 0 ⟨2026, 1, 1⟩ = true ∧ zeitlicheVoraussetzungenErreicht 180 89 0 0 ⟨2026, 1, 1⟩ = false ∧
    zeitlicheVoraussetzungenErreicht 360 0 200 0 ⟨2026, 1, 1⟩ = true ∧ zeitlicheVoraussetzungenErreicht 360 0 0 200 ⟨2026, 1, 1⟩ = true ∧
    bedingteNachsichtDesStrafrests (Wertung.ofBool (zeitlicheVoraussetzungenErreicht 360 200 0 0 ⟨2026, 1, 1⟩)) .ja = .besteht ∧
    bedingteNachsichtDesStrafrests (Wertung.ofBool (zeitlicheVoraussetzungenErreicht 360 80 0 0 ⟨2026, 1, 1⟩)) .ja = .nichtGeregelt ∧
    bedingteNachsichtDesStrafrests .ja .nein = .nichtGeregelt ∧ bedingteNachsichtDesStrafrests .ja .offen = .offen ∧
    zustaendigesGericht .urteil = .erkennendesGericht ∧ zustaendigesGericht .entscheidungUeberNichtigkeitsbeschwerdeOderBerufung = .rechtsmittelgericht ∧
    zustaendigesGericht .nachUrteilVorBeginnDesStrafvollzugs = .erkennendesGericht ∧ zustaendigesGericht .nachBeginnDesStrafvollzugs = .vollzugsgericht ∧
    nachsichtNachParagraph265 .urteil .besteht = .besteht ∧ nachsichtNachParagraph265 .entscheidungUeberNichtigkeitsbeschwerdeOderBerufung .besteht = .besteht ∧
    nachsichtNachParagraph265 .nachUrteilVorBeginnDesStrafvollzugs .besteht = .besteht ∧ nachsichtNachParagraph265 .nachBeginnDesStrafvollzugs .besteht = .ausgeschlossen ∧
    nachsichtNachParagraph265 .urteil .nichtGeregelt = .nichtGeregelt ∧
    bedingteEntlassungDurchVollzugsgericht true true = .ausgeschlossen ∧ bedingteEntlassungDurchVollzugsgericht true false = .nichtGeregelt ∧
    bedingteEntlassungDurchVollzugsgericht false true = .nichtGeregelt ∧
    hauptstueck24Gilt .beschlussNachAbs1 .ja = .besteht ∧ hauptstueck24Gilt .verfahrenNachDerBedingtenEntlassung .ja = .besteht ∧
    hauptstueck24Gilt .beschlussNachAbs1 .nein = .nichtGeregelt ∧ hauptstueck24Gilt .anderes .ja = .nichtGeregelt ∧
    hauptstueck24Gilt .beschlussNachAbs1 .offen = .offen := by
  decide +kernel

/-! ## § 266: Ausspruch zum elektronisch überwachten Hausarrest -/

/-- Ob ein Zeitraum von zeitraumTage Tagen nicht länger ist als der im § 46 Abs 1 StGB genannte Zeitraum (die Zeit bis zur Hälfte der Strafe von gesamtTage Tagen, mindestens drei Monate ab beginn): Er ist es genau dann, wenn der Tag davor die beiden Schwellen von `StVG.BedingteEntlassung` noch nicht erreicht hat (die Rechnung ist monoton); ein Zeitraum von null Tagen ist stets zulässig.
    * @key p266/abs1/satz1 -/
def zeitraumImRahmen (gesamtTage zeitraumTage : Nat) (beginn : Datum) : Bool :=
  match zeitraumTage with
  | 0 => true
  | z + 1 => !(haelfteErreicht gesamtTage z && decide (dreiMonateTage beginn ≤ z))

/-- § 266 Abs 1 Satz 1: Das Gericht kann im Strafurteil aussprechen, dass eine Anhaltung im elektronisch überwachten Hausarrest für einen bestimmten, längstens für den im § 46 Abs 1 StGB genannten Zeitraum nicht in Betracht kommt, wenn auf Grund bestimmter Tatsachen anzunehmen ist, dass eine solche Anhaltung nicht genügen werde, um den Verurteilten von weiteren strafbaren Handlungen abzuhalten, oder es ausnahmsweise der Vollstreckung der Strafe in der Anstalt bedarf, um der Begehung strafbarer Handlungen durch andere entgegenzuwirken. Eine der beiden Voraussetzungen genügt (`besteht`; sonst `nichtGeregelt`); ein längerer Zeitraum ist ausgeschlossen (`ausgeschlossen`, Obergrenze). Die Eingabe zeitraumImRahmenDesParagraph46 ist das Ergebnis von `zeitraumImRahmen`.
    * @key p266/abs1/satz1 -/
def hausarrestAusschlussAusspruch (anhaltungGenuegtNichtZurAbhaltung anstaltsvollstreckungAusnahmsweiseNoetig : Wertung) (zeitraumImRahmenDesParagraph46 : Bool) : Ausgang :=
  if zeitraumImRahmenDesParagraph46 then vonWertungHinreichend (Wertung.oder anhaltungGenuegtNichtZurAbhaltung anstaltsvollstreckungAusnahmsweiseNoetig)
  else .ausgeschlossen

/-- Die Gesichtspunkte der Prognose nach § 43 Abs 1 Satz 2 StGB. -/
inductive Prognosegesichtspunkt where
  | artDerTat
  | personDesRechtsbrechers
  | gradDerSchuld
  | vorleben
  | verhaltenNachDerTat
  /-- Ein sonstiger Gesichtspunkt (der Katalog ist nicht abschließend). -/
  | anderer
  deriving DecidableEq, Repr

/-- § 266 Abs 1 Satz 2: Der Satz verweist auf den letzten Satz des § 43 Abs 1 StGB; das ist dort Satz 2, der die Gesichtspunkte der Prognose nennt (Art der Tat, Person des Rechtsbrechers, Grad der Schuld, Vorleben, Verhalten nach der Tat). Die Gesichtspunkte sind zu berücksichtigen (`besteht`); der Katalog ist nicht abschließend („insbesondere“), für einen anderen Gesichtspunkt sagt der Satz nichts (`nichtGeregelt`).
    * @key p266/abs1/satz2 -/
def Prognosegesichtspunkt.beruecksichtigen : Prognosegesichtspunkt → Ausgang
  | .artDerTat | .personDesRechtsbrechers | .gradDerSchuld | .vorleben | .verhaltenNachDerTat => .besteht
  | .anderer => .nichtGeregelt

/-- § 266 Abs 1 Satz 2: Der Maßstab des § 43 Abs 1 StGB gilt sinngemäß. Die Prognose der bedingten Nachsicht (`StGB.BedingteNachsicht.nachsicht43`: spezial = die Androhung genügt, general = es bedarf nicht der Vollstreckung) steht beim Hausarrest-Ausspruch gespiegelt: Die erste Voraussetzung des Satzes 1 (die Anhaltung genügt nicht) ist das Gegenteil von spezial, die zweite (es bedarf der Vollstreckung in der Anstalt) das Gegenteil von general. Die Gesichtspunkte des Satzes 2 gehen in diese beiden Wertungen ein. Das Ergebnis ist das von `hausarrestAusschlussAusspruch`.
    * @key p266/abs1/satz2 -/
def hausarrestAusschlussNachMassstab43 (anhaltungGenuegtZurAbhaltung vollstreckungInAnstaltUnnoetig : Wertung) (zeitraumImRahmenDesParagraph46 : Bool) : Ausgang :=
  hausarrestAusschlussAusspruch (Wertung.nicht anhaltungGenuegtZurAbhaltung) (Wertung.nicht vollstreckungInAnstaltUnnoetig) zeitraumImRahmenDesParagraph46

/-- Was an einem Hausarrest-Ausspruch angefochten wird. -/
inductive Anfechtungsgegenstand where
  /-- Der Ausspruch nach Abs 1 Satz 1. -/
  | ausspruch
  /-- Das Unterbleiben des Ausspruchs. -/
  | unterbleibenDesAusspruchs
  /-- Etwas anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 266 Abs 1 Satz 3: Der Ausspruch oder sein Unterbleiben bildet einen Teil des Ausspruchs über die Strafe und kann zugunsten und zum Nachteil des Angeklagten mit Berufung angefochten werden (`besteht` für den Ausspruch und sein Unterbleiben, gleich in welche Richtung; für anderes sagt der Satz nichts, `nichtGeregelt`).
    * @key p266/abs1/satz3 -/
def berufungGegenAusspruch : Anfechtungsgegenstand → Ausgang
  | .ausspruch | .unterbleibenDesAusspruchs => .besteht
  | .anderes => .nichtGeregelt

/-- § 266 Abs 2: Wenn nachträglich Umstände eintreten oder bekannt werden, bei deren Vorliegen im Zeitpunkt des Urteils kein Ausspruch nach Abs 1 gefällt worden wäre, so hat das Gericht diesen aufzuheben (hinreichende Bedingung: beide Wertungen `ja`, dann `besteht`; sonst `nichtGeregelt`; offen bleibt `offen`).
    * @key p266/abs2 -/
def ausspruchAufzuheben (umstaendeNachtraeglichEingetretenOderBekannt keinAusspruchWaereGefaellt : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und umstaendeNachtraeglichEingetretenOderBekannt keinAusspruchWaereGefaellt)

/-- Beispiele zu § 266: Bei 360 Tagen Strafe und Beginn 1. Jänner 2026 sind bis zu 180 Tage zulässig (Hälfte), 181 nicht; bei 100 Tagen sind es 90 Tage (drei Monate), 91 nicht; eine der beiden Voraussetzungen genügt, ein zu langer Zeitraum schließt den Ausspruch aus; der Maßstab des § 43 StGB spiegelt `nachsicht43` (genügt die Androhung und bedarf es nicht der Vollstreckung, fehlen beide Voraussetzungen); die Gesichtspunkte sind zu berücksichtigen; Ausspruch und Unterbleiben sind mit Berufung anfechtbar; nachträgliche Umstände heben ihn auf. -/
theorem hausarrest_beispiele_266 :
    zeitraumImRahmen 360 180 ⟨2026, 1, 1⟩ = true ∧ zeitraumImRahmen 360 181 ⟨2026, 1, 1⟩ = false ∧
    zeitraumImRahmen 100 90 ⟨2026, 1, 1⟩ = true ∧ zeitraumImRahmen 100 91 ⟨2026, 1, 1⟩ = false ∧
    zeitraumImRahmen 361 181 ⟨2026, 1, 1⟩ = true ∧ zeitraumImRahmen 361 182 ⟨2026, 1, 1⟩ = false ∧
    zeitraumImRahmen 360 0 ⟨2026, 1, 1⟩ = true ∧
    hausarrestAusschlussAusspruch .ja .nein true = .besteht ∧ hausarrestAusschlussAusspruch .nein .ja true = .besteht ∧
    hausarrestAusschlussAusspruch .nein .nein true = .nichtGeregelt ∧ hausarrestAusschlussAusspruch .nein .offen true = .offen ∧
    hausarrestAusschlussAusspruch .ja .ja false = .ausgeschlossen ∧
    hausarrestAusschlussAusspruch .ja .nein (zeitraumImRahmen 360 180 ⟨2026, 1, 1⟩) = .besteht ∧
    hausarrestAusschlussAusspruch .ja .nein (zeitraumImRahmen 360 181 ⟨2026, 1, 1⟩) = .ausgeschlossen ∧
    Prognosegesichtspunkt.beruecksichtigen .artDerTat = .besteht ∧ Prognosegesichtspunkt.beruecksichtigen .personDesRechtsbrechers = .besteht ∧
    Prognosegesichtspunkt.beruecksichtigen .gradDerSchuld = .besteht ∧ Prognosegesichtspunkt.beruecksichtigen .vorleben = .besteht ∧
    Prognosegesichtspunkt.beruecksichtigen .verhaltenNachDerTat = .besteht ∧ Prognosegesichtspunkt.beruecksichtigen .anderer = .nichtGeregelt ∧
    hausarrestAusschlussNachMassstab43 .nein .ja true = .besteht ∧ hausarrestAusschlussNachMassstab43 .ja .nein true = .besteht ∧
    hausarrestAusschlussNachMassstab43 .ja .ja true = .nichtGeregelt ∧ hausarrestAusschlussNachMassstab43 .ja .offen true = .offen ∧
    hausarrestAusschlussNachMassstab43 .nein .nein false = .ausgeschlossen ∧
    StGB.BedingteNachsicht.nachsicht43 6 false false .ja .ja = .ja ∧ StGB.BedingteNachsicht.nachsicht43 6 false false .nein .ja = .nein ∧
    berufungGegenAusspruch .ausspruch = .besteht ∧ berufungGegenAusspruch .unterbleibenDesAusspruchs = .besteht ∧ berufungGegenAusspruch .anderes = .nichtGeregelt ∧
    ausspruchAufzuheben .ja .ja = .besteht ∧ ausspruchAufzuheben .ja .nein = .nichtGeregelt ∧ ausspruchAufzuheben .nein .ja = .nichtGeregelt ∧
    ausspruchAufzuheben .ja .offen = .offen := by
  decide +kernel

end AustrianLawLean.StPO.NachsichtHausarrest
