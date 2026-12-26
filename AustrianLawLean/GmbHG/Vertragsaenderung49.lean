import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.GmbHG.Gesellschafter
import AustrianLawLean.GmbHG.Generalversammlung34
import AustrianLawLean.GmbHG.Beschlussanfechtung41
import AustrianLawLean.GmbHG.Anmeldung9
import AustrianLawLean.GmbHG.Aufsichtsrat29
import AustrianLawLean.GmbHG.Aufsichtsrat30k

/-!
# Abänderungen des Gesellschaftsvertrages (§§ 49 bis 51 GmbHG)

Das Modul erfasst die Abänderung des Gesellschaftsvertrages: den Weg über den Beschluss der Gesellschafter und seine notarielle Beurkundung mit der Rechtsprechung zum Notariatsakt und zum Aufgriffsrecht (§ 49 Abs 1), die Wirkung erst mit der Eintragung (§ 49 Abs 2), die Mehrheiten von drei Vierteln, der einfachen Mehrheit und der Einstimmigkeit mit weiteren Erfordernissen des Vertrags (§ 50 Abs 1 bis 3), die Zustimmung der von einer Leistungsvermehrung oder Rechteverkürzung Betroffenen (§ 50 Abs 4 und 5) und die Anmeldung zum Firmenbuch mit Beilagen, Eintragung und Veröffentlichung (§ 51). Die Mehrheiten rechnen über `Generalversammlung34.angenommen39` mit Kreuzmultiplikation (`Gesellschafter.angenommen`), auf die Stimme gesichert. Wo Wortlaut und Rechtsprechung auseinandergehen, rechnet je eine Funktion mit `Sicht49` beide Sichten, die Zusammenfassung gibt dann `offen` (`beide49`). Abgeglichen werden `GmbHG.Gesellschafter`, `Beschlussanfechtung41`, `Aufsichtsrat29`, `Aufsichtsrat30k`, `Anmeldung9` und `FlexKapGG.Anteile`; die bestehenden Module bleiben unverändert.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 49 (`NOR12023048`), § 50 (`NOR12023049`), § 51 (`NOR40152070`).

Zitate:
* **§ 49 GmbHG:**
  * § 49 Abs 1 Satz 1: „Eine Abänderung des Gesellschaftsvertrages kann nur durch Beschluß der Gesellschafter erfolgen.“
  * § 49 Abs 1 Satz 2: „Der Beschluß muß notariell beurkundet werden.“
  * § 49 Abs 2: „Die Abänderung hat keine rechtliche Wirkung, bevor sie in das Firmenbuch eingetragen ist.“
* **§ 50 GmbHG:**
  * § 50 Abs 1 Satz 1: „Abänderungen des Gesellschaftsvertrages können nur mit einer Mehrheit von drei Vierteilen der abgegebenen Stimmen beschlossen werden.“
  * § 50 Abs 1 Satz 2: „Die Abänderung kann im Gesellschaftsvertrage an weitere Erfordernisse geknüpft sein.“
  * § 50 Abs 2: „Die Bestimmung, daß ein Aufsichtsrat zu bestellen sei, und die Herabsetzung der den Geschäftsführern oder den Mitgliedern des Aufsichtsrates nach dem Gesellschaftsvertrage zukommenden Entlohnung kann mit einfacher Stimmenmehrheit beschlossen werden.“
  * § 50 Abs 3: „Eine Abänderung des im Gesellschaftsvertrage bezeichneten Gegenstandes des Unternehmens bedarf eines einstimmigen Beschlusses, wenn im Gesellschaftsvertrage nichts anderes festgesetzt ist.“
  * § 50 Abs 4: „Eine Vermehrung der den Gesellschaftern nach dem Vertrage obliegenden Leistungen oder eine Verkürzung der einzelnen Gesellschaftern durch den Vertrag eingeräumten Rechte kann nur unter Zustimmung sämtlicher von der Vermehrung oder Verkürzung betroffenen Gesellschafter beschlossen werden.“
  * § 50 Abs 5: „Dies gilt insbesondere von Beschlüssen, durch welche Bestimmungen über das Maß, in dem Einzahlungen auf die Stammeinlagen zu leisten sind, in den Gesellschaftsvertrag aufgenommen oder die darüber in dem Gesellschaftsvertrage enthaltenen Bestimmungen abgeändert werden sollen.“
* **§ 51 GmbHG:**
  * § 51 Abs 1 Satz 1: „Jede Abänderung des Gesellschaftsvertrages ist von sämtlichen Geschäftsführern zum Firmenbuch anzumelden.“
  * § 51 Abs 1 Satz 2: „Der Anmeldung ist der notariell beurkundete Abänderungsbeschluß mit dem Nachweis des gültigen Zustandekommens anzuschließen.“
  * § 51 Abs 1 Satz 3: „Der Anmeldung ist weiters der vollständige Wortlaut des Gesellschaftsvertrags beizufügen; er muß mit der Beurkundung eines Notars versehen sein, daß die geänderten Bestimmungen des Gesellschaftsvertrags mit dem Beschluß über die Änderung des Gesellschaftsvertrags und die unveränderten Bestimmungen mit dem zuletzt zum Firmenbuch eingereichten vollständigen Wortlaut des Gesellschaftsvertrags übereinstimmen.“
  * § 51 Abs 2: „Auf die Anmeldung finden die § 11 und 12 mit der Maßgabe sinngemäß Anwendung, dass auch die Bekanntmachung im Amtsblatt zur Wiener Zeitung erforderlich ist.“
  * § 51 Abs 3: „Die Veröffentlichung von Beschlüssen, die eine Änderung der in früheren Bekanntmachungen verlautbarten Bestimmungen nicht enthalten, hat zu entfallen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 49 (13 Treffer), § 50 (33 Treffer), § 51 (8 Treffer). Bei §§ 49 und 50 sind nur die ersten zehn Treffer gelesen, bei § 51 alle. RW0001078 und RG0000049 sind Rechtssätze von Oberlandesgerichten (zweite Instanz). VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 49, OLG Wien (zweite Instanz, Kennung RW…; nicht OGH) **RW0001078** (`ECLI:AT:OLG0009:2023:RW0001078`, 6R273/23w; 2023-12-04): »Zur Zulässigkeit der Vereinbarung eines Abfindungsausschlusses für den Todesfall zwischen GmbH-Gesellschaftern im Gesellschaftsvertrag« Einordnung: Nur ein Titel zum Inhalt einer Satzungsbestimmung (Abfindungsausschluss); nicht modelliert.
* § 49, OGH **RS0049494** (`ECLI:AT:OGH0002:1984:RS0049494`, 1Ob676/84 (1Ob677/84); 6Ob35/14m; 6Ob207/15g; 2016-02-23): »Formmängel der notariellen Beurkundung einer Erhöhung des Stammkapitals einer GmbH und des Notariatsaktes über die Übernahmserklärung heilen jedem gegenüber durch die rechtskräftige Eintragung ins Handelsregister.« Einordnung: Heilung von Formmängeln bei der Kapitalerhöhung durch die Eintragung; gerechnet im Modul `Kapitalerhoehung52` (`Kapitalerhoehung52.heilung52`), nicht hier.
* § 49, OGH **RS0060409** (`ECLI:AT:OGH0002:1994:RS0060409`, 6Ob31/94; 6Ob4/15d; 2015-04-27): »Die rückwirkende Abänderung einer die Übertragbarkeit und Vererblichkeit der Geschäftsanteile betreffenden Bestimmung des Gesellschaftsvertrages bedarf jedenfalls der Zustimmung aller hievon betroffenen Gesellschafter.« Einordnung: Zustimmung aller Betroffenen nach § 50 Abs 4 (`zustimmungNach50`, `Eingriff50.rueckwirkendUebertragbarkeit`); Spannung unten.
* § 49, OGH **RS0060426** (`ECLI:AT:OGH0002:1995:RS0060426`, 6Ob24/94; 6Ob184/05k; 6Ob235/12w; 2012-12-19): »Ein Satzungsänderungsbeschluss auf Änderung des Geschäftsjahres ist nach Ablauf eines Geschäftsjahres im Sinne der nicht geänderten Satzung nicht im Rückbezug auf das abgelaufene Geschäftsjahr in das Firmenbuch eintragbar.« Einordnung: Kein Rückbezug auf ein abgelaufenes Geschäftsjahr (`rueckbezugGeschaeftsjahr49`, `rueckbezug49_grenze`).
* § 49, OLG Graz (zweite Instanz, Kennung RG…; nicht OGH) **RG0000049** (`ECLI:AT:OLG0639:2007:RG0000049`, 4R28/07f; 2007-03-29): »Liegen die Beschlussfassung der Generalversammlung einer GmbH auf Änderung des Stichtages für den Jahresabschluss und auf Einschub eines Rumpfgeschäftsjahres und die Anmeldung der Eintragung dieser Änderung zum Firmenbuch vor dem geänderten Stichtag und erfolgte die antragsgemäße Eintragung in das Firmenbuch erst nach dem geänderten Stichtag, so kann das Firmenbuchgericht die Eintragung der (späteren) Anmeldung des Jahresabschlusses für das Rumpfgeschäftsjahr in das Firmenbuch nicht verweigern.« Einordnung: Rumpfgeschäftsjahr trotz Eintragung nach dem Stichtag (`rumpfgeschaeftsjahr49`); Spannung unten.
* § 49, OGH **RS0060406** (`ECLI:AT:OGH0002:1969:RS0060406`, 5Ob337/68; 6Ob23/99x; 1999-05-20): »Der Notariatsakt ersetzt die vom Gesetz vorgeschriebene notarielle Beurkundung, sofern sämtliche Gesellschafter gleichzeitig vor dem Notar erscheinen und dort einstimmig ihren Willen im Sinne des zu fassenden Beschlusses erklären.« Einordnung: Notariatsakt statt Beurkundung (`formBeschlussNach49`); Spannung unten.
* § 49, OGH **RS0112048** (`ECLI:AT:OGH0002:1999:RS0112048`, 6Ob23/99x; 1999-05-20): »Wenn nur die Mehrheitsgesellschafter einer Gesellschaft mbH mit der in der Satzung vorgesehenen Mehrheit eine Satzungsänderung (hier über Zustimmungsrechte der Gesellschafter bei der Veräußerung von Geschäftsanteilen) beschließen und den darüber errichteten Notariatsakt fertigen, kann die Satzungsänderung im Firmenbuch mangels notarieller Beurkundung gemäß § 49 Abs1 GmbHG nicht eingetragen werden. Ein Notariatsakt könnte die fehlende Beurkundung nur dann ersetzen, wenn alle Gesellschafter ihren Willen vor dem Notar einstimmig erklären.« Einordnung: Notariatsakt nur der Mehrheit ersetzt die Beurkundung nicht (`formBeschlussNach49`, `form49_wortlaut_und_rechtsprechung`).
* § 49, OGH **RS0111739** (`ECLI:AT:OGH0002:1999:RS0111739`, 6Ob241/98d; 6Ob23/99x; 1999-05-20): »Die Satzungsänderung einer Gesellschaft mbH, mit der ein Aufgriffsrecht Satzungsbestandteil werden soll, bedarf der Notariatsaktsform. Die notarielle Beurkundung reicht nicht aus. Der Formmangel kann nicht durch einseitige Gesellschaftererklärungen, sondern nur durch einen formgerechten Generalversammlungsbeschluß saniert werden.« Einordnung: Aufgriffsrecht nur im Notariatsakt (`formBeschlussNach49`); einseitige Erklärungen als anderer Weg (`weg49`, `Weg49.andererWeg`); Spannung unten.
* § 49, OGH **RS0112182** (`ECLI:AT:OGH0002:1999:RS0112182`, 6Ob86/99m; 6Ob169/98s; 1999-05-20): »1. Die §§ 49 ff GmbHG haben Beschlußfassungen der Gesellschaft im Auge, die die im Gesellschaftsvertrag festgelegte Verfassung der Gesellschaft nicht nur materiell, sondern auch formell abändern. 2. Ein von der Gesellschaft mit beschränkter Haftung als Organgesellschaft geschlossener Ergebnisabführungsvertrag bedarf zu seiner Wirksamkeit der Beschlußfassung der Gesellschafter in Form notarieller Beurkundung, nicht aber auch der Eintragung ins Firmenbuch. 3. Der Ergebnisabführungsvertrag überlagert die Satzung, derogiert sie sohin materiell. Einer formellen Anpassung der durch den Vertrag geänderten Bestimmungen bedarf es nicht.« Einordnung: Ergebnisabführungsvertrag ohne Eintragung wirksam (`wirkung49`, `ergebnisabfuehrung49_ohne_eintragung`); Spannung unten.
* § 49, OGH **RS0112183** (`ECLI:AT:OGH0002:1999:RS0112183`, 6Ob86/99m; 6Ob169/98s; 1999-05-20): »Der Ergebnisabführungsvertrag als Unternehmensvertrag ist in § 9 Abs 4 erster Satz KStG definiert als eine Vereinbarung, in der sich die Organgesellschaft verpflichtet, ihren ganzen Gewinn auf den Organträger zu übertragen, welcher sich seinerseits verpflichtet, den ganzen Verlust der Organgesellschaft zu übernehmen. Der Ergebnisabführungsvertrag ist demnach ein zweiseitiges Rechtsgeschäft, das ein Dauerschuldverhältnis begründet. Als solches kann er unbeschadet eines allenfalls vereinbarten ordentlichen Kündigungsrechts auch aus wichtigen Gründen jederzeit ohne Einhaltung einer Kündigungsfrist aufgekündigt werden.« Einordnung: Begriff und Kündigung des Ergebnisabführungsvertrags; nicht modelliert.
* § 50, OGH **RS0060086** (`ECLI:AT:OGH0002:1986:RS0060086`, 7Ob538/86; 6Ob501/91; 6Ob31/94; 6Ob39/21k; 6Ob38/21p; 2021-03-15): »§§ 41 f GmbHG stellen die Rechtssicherheit über die Belange einzelner Gesellschafter, die es unterlassen haben, fehlerhafte Beschlüsse rechtzeitig mit der Nichtigkeitsklage zu bekämpfen. Auch ein Beschluss, der ohne Zustimmung eines Gesellschafters gefasst wurde, obwohl dieser als betroffener Gesellschafter, wie im Fall des § 50 Abs 4 GmbHG, zustimmen hätte müssen, ist daher nicht schwebend unwirksam, sondern mit Nichtigkeitsklage zu bekämpfen. (Ausdrückliche Ablehnung von Gellis, Kommentar zum GmbHG 2.Auflage, 315; Kastner, Grundriss des Gesellschaftsrechtes 4.Auflage 313 f).« Einordnung: Folge der fehlenden Zustimmung (`folgeFehlenderZustimmung50`, `folge50_beispiele`); Spannung unten.
* § 50, OGH **RS0109698** (`ECLI:AT:OGH0002:1998:RS0109698`, 6Ob335/97a; 7Ob38/98h; 6Ob231/05x; 6Ob57/19d; 2019-05-23): »Aufgriffsrechte sind als korporative Satzungsbestandteile objektiv auszulegen.« Einordnung: Auslegung von Aufgriffsrechten; nicht modelliert.
* § 50, OGH **RS0131908** (`ECLI:AT:OGH0002:2017:RS0131908`, 6Ob104/17p; 2017-12-21): »Die Einführung einer Schiedsklausel in den Gesellschaftsvertrag einer Gesellschaft mit beschränkter Haftung bedarf der Zustimmung aller Gesellschafter.« Einordnung: Schiedsklausel nur mit allen Gesellschaftern (`zustimmungNach50`, `Eingriff50.schiedsklausel`); Spannung unten.
* § 50, OGH **RS0128294** (`ECLI:AT:OGH0002:2012:RS0128294`, 6Ob47/11x; 6Ob35/14m; 6Ob194/17y; 2017-11-21): »Die Nachschusspflicht oder ihre Erhöhung kann nicht durch nachträglichen Mehrheitsbeschluss der Gesellschafter eingeführt werden. Ihre Einführung oder Erhöhung setzt vielmehr einen einstimmigen Beschluss der Gesellschafter voraus, bildet sie doch einen Fall (Vermehrung der den Gesellschaftern nach dem Vertrag obliegenden Leistungen) des § 50 Abs 4 GmbHG.« Einordnung: Nachschusspflicht nur einstimmig (`zustimmungNach50`, `Eingriff50.nachschusspflicht`); Spannung unten.
* § 50, OGH **RS0109700** (`ECLI:AT:OGH0002:1998:RS0109700`, 6Ob335/97a; 7Ob38/98h; 6Ob76/17w; 2017-05-29): »Der Umwandlungsbeschluss kann nicht wegen Verletzung gesellschaftsrechtlicher Treuepflicht sondern nur wegen Rechtsmissbrauchs angefochten werden. Rechtsmissbrauch liegt nicht schon dann vor, wenn das Motiv für die Umwandlung der Ausschluss des Minderheitsgesellschafters war.« Einordnung: Anfechtung eines Umwandlungsbeschlusses (UmwG); nicht modelliert.
* § 50, OGH **RS0060052** (`ECLI:AT:OGH0002:1989:RS0060052`, 1Ob529/89; 4Ob229/07s; 6Ob143/16x; 2016-08-30): »Sonderrechte sind Vorrechte einzelner Gesellschafter vor den übrigen, die ihnen ohne ihre Zustimmung nicht entzogen werden können.« Einordnung: Entzug von Sonderrechten als Rechteverkürzung nach Abs 4 (`zustimmungNach50`, `Eingriff50.rechteverkuerzung`); bestätigt den Wortlaut.
* § 50, OGH **RS0059665** (`ECLI:AT:OGH0002:1989:RS0059665`, 1Ob529/89; 6Ob99/11v; 2011-06-16): »Ist einem Gesellschafter die Geschäftsführung kraft Sonderrechtes eingeräumt, ist seine Abberufung nur mittels Klage aus wichtigen Gründen (§§ 117, 127 HGB) möglich.« Einordnung: Abberufung des Geschäftsführers mit Sonderrecht (§ 16 GmbHG); nicht modelliert.
* § 50, OGH **RS0059546** (`ECLI:AT:OGH0002:1955:RS0059546`, 3Ob134/55; 6Ob8/74; 7Ob538/86; 5Ob626/88; 6Ob99/11v; 2011-06-16): »Zur Anfechtung eines Gesellschaftsbeschlusses, wodurch gesellschaftsvertragliche Sonderrechte eines Gesellschafters (Geschäftsführung) entzogen wurden.« Einordnung: Nur ein Titel; die Anfechtung rechnet `Beschlussanfechtung41`, die Folge `folgeFehlenderZustimmung50`; nicht eigens modelliert.
* § 50, OGH **RS0109701** (`ECLI:AT:OGH0002:1998:RS0109701`, 6Ob335/97a; 7Ob38/98h; 6Ob27/99k; 6Ob317/00m; 6Ob235/07p; 6Ob236/07k; 6Ob267/08w; 2008-12-17): »Die sich an der errichteten Kommanditgesellschaft beteiligenden Gesellschafter müssen Kommanditeinlagen übernehmen, die dem Ausmaß ihrer Stammeinlagen in der übertragenden Gesellschaft mit beschränkter Haftung entsprechen. Es muss nicht nur das Verhältnis (der Prozentsatz) sondern auch die Höhe der Einlagen gleich bleiben. Dies ergibt sich aus Gründen des Gläubigerschutzes und aus den Rechnungslegungsvorschriften des Handelsgesetzbuches.« Einordnung: Umwandlung in eine KG (UmwG); nicht modelliert.
* § 50, OGH **RS0109702** (`ECLI:AT:OGH0002:1998:RS0109702`, 6Ob335/97a; 7Ob38/98h; 6Ob27/99k; 1999-05-20): »Der ausgeschlossene Minderheitsgesellschafter kann die Verletzung zwingender Umwandlungsvorschriften (der Beteiligungsvorschrift des § 5 Abs 1 UmwG idgF; des § 7 Abs 1 UmwG alt) mit Anfechtungsklage nach § 41 GmbHG bekämpfen.« Einordnung: Anfechtung bei der Umwandlung (UmwG); nicht modelliert.
* § 51, OGH **RS0005933** (`ECLI:AT:OGH0002:1979:RS0005933`, 6Ob14/78; 6Ob17/91; 6Ob193/97v; 6Ob330/98t; 6Ob33/20a; 6Ob77/25d; 2026-04-22): »Der Geschäftsführer einer Gesellschaft mbH, der gemäß § 51 GmbHG die Abänderung des Gesellschaftsvertrages zum Handelsregister anmeldet, kann in dieser Eigenschaft auch im eigenen Namen gegen den Beschluß des Registergerichtes Rekurs erheben. Die hiezu von ihm erteilte Vollmacht muß er daher nicht firmenmäßig zeichnen.« Einordnung: Rekurs im Firmenbuchverfahren; nicht modelliert.
* § 51, OGH **RS0126529** (`ECLI:AT:OGH0002:2010:RS0126529`, 6Ob166/10w; 2010-12-17): »Die Vorlage einer separaten Urkunde gemäß § 39 Abs 3 PSG, § 51 Abs 1 GmbHG, § 148 Abs 1 AktG ist nicht erforderlich, wenn ohnehin mittels Notariatsakts die einzutragende Stiftungsurkunde beziehungsweise Satzung der Gesellschaft völlig neu gefasst wurde.« Einordnung: Keine eigene Urkunde nach Satz 3 bei völliger Neufassung (`fehlendeBeilagen51`, `beilagen51_beispiele`); Spannung unten.
* § 51, OGH **RS0107898** (`ECLI:AT:OGH0002:1997:RS0107898`, 6Ob193/97v; 6Ob184/05k; 2006-01-26): »Die Fixierung des Bilanzstichtages und damit des Geschäftsjahres ist fakultativer Bestandteil der Satzung und obliegt den Gesellschaftern und nicht den Geschäftsführern. Die Änderung eines einmal festgelegten Bilanzstichtages erfordert einen Gesellschafterbeschluß. Auf die Eintragung im Firmenbuch sind die Regeln über die Satzungsänderung anzuwenden.« Einordnung: Bilanzstichtag nur durch Gesellschafterbeschluss (`weg49`, `weg49_beispiele`); bestätigt den Wortlaut.
* § 51, OGH **RS0117477** (`ECLI:AT:OGH0002:2003:RS0117477`, 6Ob145/02w; 2003-02-20): »Zur Anmeldung einer während des Konkurses der Gesellschaft erfolgten Firmenänderung ist nur der Masseverwalter legitimiert.« Einordnung: Anmeldung durch den Masseverwalter (`anmelder51`, `anmelder51_beispiele`); Spannung unten.
* § 51, OGH **RS0108944** (`ECLI:AT:OGH0002:1997:RS0108944`, 6Ob321/97t; 1997-11-24): »Die gesetzliche Fiktion, daß Notare, die die zu einer Eintragung erforderliche Erklärung beurkundet oder beglaubigt haben, als ermächtigt gelten, im Namen des zur Anmeldung Verpflichteten die Eintragung zu beantragen, stellt eine reine Verfahrensvorschrift dar. § 23 FBG beseitigt Zweifelsfälle über die Bevollmächtigung für das Anmeldungsverfahren im Firmenbuch und stellt die Legitimation für Zustellungen und Rechtsmittel durch den Notar klar. Eine Derogation der materiellrechtlichen Bestimmungen, daß eine Anmeldung zum Firmenbuch auf Eintragung einer Änderung des Gesellschaftsvertrages der Beglaubigung der Unterschriften sämtlicher Geschäftsführer bedarf, ist dadurch nicht erfolgt.« Einordnung: Unterschrift sämtlicher Geschäftsführer (`anmeldung51`, `anmeldung51_beispiele`); die Notarvollmacht nach § 23 FBG ist nicht modelliert; Spannung unten.
* § 51, OGH **RS0107897** (`ECLI:AT:OGH0002:1997:RS0107897`, 6Ob193/97v; 1997-07-17): »Wenn die Satzung einer Gesellschaft mit beschränkter Haftung keine Bestimmung über das Geschäftsjahr enthält, kann vom Willen der Gesellschafter ausgegangen werden, daß das Geschäftsjahr mit dem Kalenderjahr übereinstimmt.« Einordnung: Auslegung der Satzung zum Geschäftsjahr; nicht modelliert (der letzte Tag des Geschäftsjahres ist Eingabe von `rueckbezugGeschaeftsjahr49`).
* § 51, OGH **RS0107899** (`ECLI:AT:OGH0002:1997:RS0107899`, 6Ob193/97v; 1997-07-17): »Die Eintragung des Bilanzstichtages im Firmenbuch schon vor der Einreichung des Jahresabschlusses ist im Gesetz nicht ausdrücklich vorgesehen, jedenfalls aber zulässig und zweckmäßig.« Einordnung: Zeitpunkt der Eintragung des Bilanzstichtags; nicht modelliert.
* § 51, OGH **RS0058987** (`ECLI:AT:OGH0002:1958:RS0058987`, 2Ob24/58; 6Ob646/80; 1980-06-25): »Verweigert einer der Geschäftsführer einer GmbH die Unterfertigung einer gemäß § 51 GmbHG vorgeschriebenen Anmeldung, kann er im Zwangsverfahren (§§ 14 HGB, 132 ff FGG) durch Ordnungsstrafen dazu angehalten werden hiedurch wird die daneben bestehende Möglichkeit des Klageweges nicht ausgeschlossen. (Entgegen JBl 1917,418, wo nur der ordentliche Rechtsweg für zulässig erklärt wurde!).« Einordnung: Durchsetzung der Anmeldepflicht (Zwangsstrafen, Klage); nicht modelliert.

## Spannungen

### Der Notariatsakt aller Gesellschafter ersetzt die Beurkundung, der nur der Mehrheit nicht
**Art:** Ergänzung

**Wortlaut:** § 49 Abs 1 Satz 2 GmbHG: „Der Beschluß muß notariell beurkundet werden.“ (`NOR12023048`)

**Rechtsprechung:** OGH RS0060406, Entscheidungen von 1969 und 1999: »Der Notariatsakt ersetzt die vom Gesetz vorgeschriebene notarielle Beurkundung, sofern sämtliche Gesellschafter gleichzeitig vor dem Notar erscheinen und dort einstimmig ihren Willen im Sinne des zu fassenden Beschlusses erklären.« OGH RS0112048, Entscheidung von 1999: »Ein Notariatsakt könnte die fehlende Beurkundung nur dann ersetzen, wenn alle Gesellschafter ihren Willen vor dem Notar einstimmig erklären.«

**Modell:** `formBeschlussNach49` gibt für den Notariatsakt nach dem Wortlaut `offen` (der Text nennt nur die Beurkundung), nach der Rechtsprechung ‚nicht geregelt‘ mit allen Gesellschaftern und `ausgeschlossen` ohne sie; `formBeschluss49` fasst beide zu `offen` zusammen (`form49_wortlaut_und_rechtsprechung`).

### Ein Aufgriffsrecht verlangt den Notariatsakt, die Beurkundung reicht nicht
**Art:** Einschränkung

**Wortlaut:** § 49 Abs 1 Satz 2 GmbHG: „Der Beschluß muß notariell beurkundet werden.“ (`NOR12023048`)

**Rechtsprechung:** OGH RS0111739, Entscheidungen von 1998 und 1999: »Die Satzungsänderung einer Gesellschaft mbH, mit der ein Aufgriffsrecht Satzungsbestandteil werden soll, bedarf der Notariatsaktsform. Die notarielle Beurkundung reicht nicht aus.«

**Modell:** Für ein Aufgriffsrecht gibt `formBeschlussNach49` bei bloßer Beurkundung nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `ausgeschlossen`; `beschlossen49_beispiele` zeigt die Zusammenfassung `offen`.

### Der Ergebnisabführungsvertrag wirkt ohne Eintragung
**Art:** Einschränkung

**Wortlaut:** § 49 Abs 2 GmbHG: „Die Abänderung hat keine rechtliche Wirkung, bevor sie in das Firmenbuch eingetragen ist.“ (`NOR12023048`)

**Rechtsprechung:** OGH RS0112182, Entscheidungen von 1999: »Ein von der Gesellschaft mit beschränkter Haftung als Organgesellschaft geschlossener Ergebnisabführungsvertrag bedarf zu seiner Wirksamkeit der Beschlußfassung der Gesellschafter in Form notarieller Beurkundung, nicht aber auch der Eintragung ins Firmenbuch.«

**Modell:** `wirkung49` folgt beim Ergebnisabführungsvertrag dem Rechtssatz: Die Eintragung ist für alle Eingaben unerheblich (`ergebnisabfuehrung49_ohne_eintragung`), nötig ist der notariell beurkundete Beschluss; bei der formellen Abänderung gilt Abs 2 (`keine_wirkung_vor_eintragung49`).

### Jahresabschluss für ein Rumpfgeschäftsjahr trotz Eintragung nach dem Stichtag
**Art:** Gerichte

**Wortlaut:** § 49 Abs 2 GmbHG: „Die Abänderung hat keine rechtliche Wirkung, bevor sie in das Firmenbuch eingetragen ist.“ (`NOR12023048`)

**Rechtsprechung:** OLG Graz RG0000049 (zweite Instanz, nicht OGH), Entscheidung vom 29. 3. 2007: »so kann das Firmenbuchgericht die Eintragung der (späteren) Anmeldung des Jahresabschlusses für das Rumpfgeschäftsjahr in das Firmenbuch nicht verweigern.«

**Modell:** `rumpfgeschaeftsjahr49` rechnet beide Sichten: Beschluss am 1. 10., Anmeldung am 15. 11., neuer Stichtag 30. 11., Eintragung am 10. 12. 2026 gibt nach dem Wortlaut `ausgeschlossen`, nach dem Oberlandesgericht `besteht` (`rumpf49_wortlaut_und_rechtsprechung`). Ein Rechtssatz des OGH dazu ist unter den gelesenen Treffern nicht.

### Die Nachschusspflicht verlangt einen einstimmigen Beschluss
**Art:** Ergänzung

**Wortlaut:** § 50 Abs 4 GmbHG: „Eine Vermehrung der den Gesellschaftern nach dem Vertrage obliegenden Leistungen oder eine Verkürzung der einzelnen Gesellschaftern durch den Vertrag eingeräumten Rechte kann nur unter Zustimmung sämtlicher von der Vermehrung oder Verkürzung betroffenen Gesellschafter beschlossen werden.“ (`NOR12023049`)

**Rechtsprechung:** OGH RS0128294, Entscheidungen von 2011 bis 2017: »Ihre Einführung oder Erhöhung setzt vielmehr einen einstimmigen Beschluss der Gesellschafter voraus, bildet sie doch einen Fall (Vermehrung der den Gesellschaftern nach dem Vertrag obliegenden Leistungen) des § 50 Abs 4 GmbHG.«

**Modell:** `zustimmungNach50` verlangt für `Eingriff50.nachschusspflicht` nach dem Wortlaut die Zustimmung der Betroffenen, nach der Rechtsprechung die aller Gesellschafter; stimmen alle Betroffenen, aber nicht alle Gesellschafter zu, gibt `zustimmung50` `offen` (`zustimmung50_beispiele`). Ob die Nachschusspflicht stets alle trifft, ist offen gelassen (Eingabe `betroffene`).

### Die Schiedsklausel verlangt die Zustimmung aller Gesellschafter
**Art:** Ergänzung

**Wortlaut:** § 50 Abs 4 GmbHG: „… kann nur unter Zustimmung sämtlicher von der Vermehrung oder Verkürzung betroffenen Gesellschafter beschlossen werden.“ (`NOR12023049`)

**Rechtsprechung:** OGH RS0131908, Entscheidung von 2017: »Die Einführung einer Schiedsklausel in den Gesellschaftsvertrag einer Gesellschaft mit beschränkter Haftung bedarf der Zustimmung aller Gesellschafter.«

**Modell:** Nach dem Wortlaut ist offen, ob die Schiedsklausel Rechte verkürzt (`offen`, solange nicht alle Betroffenen zustimmen); nach der Rechtsprechung ist die Zustimmung aller Gesellschafter notwendige Bedingung (`zustimmungNach50`, `zustimmung50_beispiele`).

### Die rückwirkende Änderung der Übertragbarkeit verlangt die Zustimmung aller Betroffenen
**Art:** Ergänzung

**Wortlaut:** § 50 Abs 4 GmbHG: „… eine Verkürzung der einzelnen Gesellschaftern durch den Vertrag eingeräumten Rechte kann nur unter Zustimmung sämtlicher von der Vermehrung oder Verkürzung betroffenen Gesellschafter beschlossen werden.“ (`NOR12023049`)

**Rechtsprechung:** OGH RS0060409, Entscheidungen von 1994 und 2015: »Die rückwirkende Abänderung einer die Übertragbarkeit und Vererblichkeit der Geschäftsanteile betreffenden Bestimmung des Gesellschaftsvertrages bedarf jedenfalls der Zustimmung aller hievon betroffenen Gesellschafter.«

**Modell:** `zustimmungNach50` gibt für `Eingriff50.rueckwirkendUebertragbarkeit` ohne die Zustimmung aller Betroffenen nach dem Wortlaut `offen`, nach der Rechtsprechung `ausgeschlossen`.

### Der Beschluss ohne Zustimmung des Betroffenen ist anfechtbar, nicht schwebend unwirksam
**Art:** Ergänzung

**Wortlaut:** § 50 Abs 4 GmbHG: „… kann nur unter Zustimmung sämtlicher von der Vermehrung oder Verkürzung betroffenen Gesellschafter beschlossen werden.“ (`NOR12023049`)

**Rechtsprechung:** OGH RS0060086, Entscheidungen von 1986 bis 2021: »Auch ein Beschluss, der ohne Zustimmung eines Gesellschafters gefasst wurde, obwohl dieser als betroffener Gesellschafter, wie im Fall des § 50 Abs 4 GmbHG, zustimmen hätte müssen, ist daher nicht schwebend unwirksam, sondern mit Nichtigkeitsklage zu bekämpfen.«

**Modell:** `folgeFehlenderZustimmung50` gibt nach dem Wortlaut `Folge50.nichtGeregelt`, nach der Rechtsprechung `Folge50.anfechtbar` (`folge50_beispiele`); die Frist der Klage rechnet `Beschlussanfechtung41`.

### Die Anmeldung ohne die Unterschrift aller Geschäftsführer genügt nicht
**Art:** Ergänzung

**Wortlaut:** § 51 Abs 1 Satz 1 GmbHG: „Jede Abänderung des Gesellschaftsvertrages ist von sämtlichen Geschäftsführern zum Firmenbuch anzumelden.“ (`NOR40152070`)

**Rechtsprechung:** OGH RS0108944, Entscheidung von 1997: »Eine Derogation der materiellrechtlichen Bestimmungen, daß eine Anmeldung zum Firmenbuch auf Eintragung einer Änderung des Gesellschaftsvertrages der Beglaubigung der Unterschriften sämtlicher Geschäftsführer bedarf, ist dadurch nicht erfolgt.«

**Modell:** `anmeldung51` gibt bei zwei von drei Geschäftsführern nach dem Wortlaut `offen` (§ 51 nennt anders als § 9 Abs 1 kein ‚nur‘ und keine Folge), nach der Rechtsprechung `ausgeschlossen` wie `Anmeldung9.eintragungAufGrundDerAnmeldung9` (`anmeldung51_wie_9`, `anmeldung51_abweichung_9`).

### Im Konkurs meldet die Firmenänderung nur der Masseverwalter an
**Art:** Einschränkung

**Wortlaut:** § 51 Abs 1 Satz 1 GmbHG: „Jede Abänderung des Gesellschaftsvertrages ist von sämtlichen Geschäftsführern zum Firmenbuch anzumelden.“ (`NOR40152070`)

**Rechtsprechung:** OGH RS0117477, Entscheidung von 2003: »Zur Anmeldung einer während des Konkurses der Gesellschaft erfolgten Firmenänderung ist nur der Masseverwalter legitimiert.«

**Modell:** `anmelder51` gibt bei einer Firmenänderung im Konkurs nach dem Wortlaut den Geschäftsführern `besteht`, nach der Rechtsprechung `ausgeschlossen` und dem Masseverwalter `besteht` (`anmelder51_beispiele`).

### Bei völliger Neufassung keine eigene Urkunde über den Wortlaut
**Art:** Einschränkung

**Wortlaut:** § 51 Abs 1 Satz 3 GmbHG: „Der Anmeldung ist weiters der vollständige Wortlaut des Gesellschaftsvertrags beizufügen; er muß mit der Beurkundung eines Notars versehen sein, …“ (`NOR40152070`)

**Rechtsprechung:** OGH RS0126529, Entscheidung von 2010: »Die Vorlage einer separaten Urkunde gemäß § 39 Abs 3 PSG, § 51 Abs 1 GmbHG, § 148 Abs 1 AktG ist nicht erforderlich, wenn ohnehin mittels Notariatsakts die einzutragende Stiftungsurkunde beziehungsweise Satzung der Gesellschaft völlig neu gefasst wurde.«

**Modell:** `fehlendeBeilagen51` nennt nach dem Wortlaut den Wortlaut und die Bescheinigung des Notars als fehlend, nach der Rechtsprechung bei völliger Neufassung nicht; der beurkundete Beschluss fehlt in beiden (`beilagen51_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚wenn im Gesellschaftsvertrage nichts anderes festgesetzt ist‘ (§ 50 Abs 3):** Ob der Vertrag für den Unternehmensgegenstand jede Mehrheit festsetzen kann oder nur bis hinab zu den drei Vierteln des Abs 1, sagt der Text nicht; `erforderlicheMehrheitNach50` rechnet beide Lesarten (`Lesart50`), `mehrheitErreicht50` gibt bei Abweichung `offen` (`abs3_50_lesarten`: 60 zu 40 bei vertraglicher einfacher Mehrheit).
* **‚der abgegebenen Stimmen‘ (§ 50 Abs 1 Satz 1):** Ob Enthaltungen mitzählen, lässt § 39 Abs 1 offen; gerechnet wird über `Generalversammlung34.angenommen39`, das bei Abweichung `offen` gibt (`mehrheit50_grenze`: 302 zu 100 mit einer Enthaltung).
* **Notariatsakt (§ 49 Abs 1 Satz 2):** Ob ein Notariatsakt eine notarielle Beurkundung des Beschlusses ist, sagt der Text nicht (nach dem Wortlaut `offen`; zur Rechtsprechung oben).
* **Folge des fehlenden ‚sämtlichen‘ (§ 51 Abs 1 Satz 1):** Anders als § 9 Abs 1 (‚nur … von sämtlichen‘) nennt § 51 keine Folge für die Eintragung; nach dem Wortlaut allein `offen`.
* **Amtsblatt (§ 51 Abs 2):** Die Maßgabe verlangt die Bekanntmachung im Amtsblatt zur Wiener Zeitung, die § 12 bei der Gründung nicht mehr kennt; `veroeffentlichung51` folgt dem Text (`veroeffentlichung51_abweichung_12`). Zum Ort der Verlautbarung siehe ‚Kundmachung auf EVI‘.
* **‚sinngemäß‘ § 11 (§ 51 Abs 2):** Eingetragen werden die geänderten Angaben des § 11, nicht alle neu (`fehlendeAngaben51`, Annahme).

## Befunde

Das Modul `Vertragsaenderung49` bildet §§ 49 bis 51 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Weg und Form (`weg49_beispiele`, `form49_wortlaut_und_rechtsprechung`, `andere_form49`):** Nur der Beschluss der Gesellschafter; eine andere Form als Beurkundung oder Notariatsakt ist in jeder Sicht ausgeschlossen.
* **Wirkung (`wirkung49_grenze`, `keine_wirkung_vor_eintragung49`, `ergebnisabfuehrung49_ohne_eintragung`, `rueckbezug49_grenze`, `rumpf49_wortlaut_und_rechtsprechung`):** Wirkung ab dem Tag der Eintragung, am Vortag nicht; Beschluss über das Geschäftsjahr am letzten Tag noch ohne Ausschluss des Rückbezugs, am nächsten Tag ausgeschlossen.
* **Mehrheit auf die Stimme (`mehrheit50_grenze`, `abs2_50_grenze`, `abs3_50_lesarten`, `abs2_leichter50`):** 300 zu 100 erreicht drei Viertel, 299 zu 100 und 300 zu 101 nicht; einfache Mehrheit bei 101 zu 100, nicht bei 100 zu 100; wer drei Viertel hat, hat für alle Stimmen auch die Befugnis nach Abs 2.
* **Abgleich mit `GmbHG.Gesellschafter`, `Beschlussanfechtung41` und `Aufsichtsrat30k` (`mehrheit50_wie_gesellschafter`, `mehrheit50_wie_anfechtung41`, `herabsetzung50_wie_31`, `aufsichtsrat50_mit_29`):** Für alle Stimmen ohne Enthaltung gleich: drei Viertel wie `Gesellschafter.angenommen`, Anfechtbarkeit nach § 41 Abs 1 Z 2 genau bei fehlender Mehrheit, Herabsetzung der Aufsichtsratsvergütung wie `Aufsichtsrat30k.herabsetzung31`.
* **Abweichung vom Kommentar in `GmbHG.Gesellschafter` (`abs4_nicht_einstimmig50`):** Dort steht für § 50 Abs 4 die Einstimmigkeit; nach dem Wortlaut genügen drei Viertel mit der Zustimmung aller Betroffenen (4 zu 1 Stimmen).
* **Zustimmung der Betroffenen (`zustimmung50_beispiele`, `abs4_ohne_alle_betroffenen50`, `zustimmung50_ohne_betroffene`, `folge50_beispiele`, `weitere50_beispiele`):** Fehlt ein Betroffener, ausgeschlossen, für alle Zahlen; § 9 Abs 5 FlexKapGG verlangt ebenso die Zustimmung aller Betroffenen (`FlexKapGG.Anteile` rechnet nur, ob sie nötig ist). Unmögliche Zahlen `none`, auch ein Eingriff ohne Betroffene.
* **Zusammen (`beschlossen49_beispiele`):** Muster 75 zu 25 ‚nicht geregelt‘, 74 zu 25 ausgeschlossen, Abs 2 mit einfacher Mehrheit `besteht`.
* **Anmeldung und Veröffentlichung (`anmeldung51_beispiele`, `anmeldung51_wie_9`, `anmeldung51_abweichung_9`, `anmelder51_beispiele`, `beilagen51_beispiele`, `angaben51_beispiele`, `veroeffentlichung51_abweichung_12`, `bestimmungen51_beispiele`):** In der Sicht der Rechtsprechung für alle Zahlen wie § 9 Abs 1; das Amtsblatt ist anders als bei der Gründung erforderlich; Abs 3 lässt die Veröffentlichung entfallen.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis gegeben = `besteht`, ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss); ‚nur‘, ‚muß‘ und ‚bedarf‘ sind notwendige Bedingungen (`notwendigeBedingung`), § 50 Abs 2 ist eine Befugnis. ‚ist anzuschließen‘, ‚ist beizufügen‘ (§ 51 Abs 1) sind Ordnungsvorschriften: Die Listen fehlender Beilagen sind kein Ausschlussgrund.
* Stimmen werden gezählt (Gewichtung nach § 39 Abs 2 ist Eingabe); Mehrheiten als Kreuzmultiplikation in `Gesellschafter.angenommen`, ohne Rundung.
* Wo Wortlaut und Rechtsprechung auseinandergehen, gibt die Zusammenfassung `offen` (`beide49`, `zustimmung50`, `formBeschluss49`); die Einzelsicht bleibt abrufbar.
* `zusammen49`: ein feststehendes `ausgeschlossen` schlägt `offen`, `offen` schlägt die übrigen; `besteht` nur, wenn die Befugnis nach § 50 Abs 2 besteht.
* Unmögliche Eingaben (mehr Zustimmende als Gesellschafter oder Betroffene, kein Geschäftsführer, Anmeldung vor dem Beschluss) geben `none`.

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, ohne `musterBeschluss49`, Verzeichnis `~/scratch/mut/gmbhg/Vertragsaenderung49`): 112 Mutanten, 78 gültig, 73 getötet, 5 überlebt, 34 ungültig (Fehler in einer Definition).

* **Nachlauf nach dem Review (`-j 2`, `~/scratch/mut/gmbhg-p3/review`):** `--def zustimmungNach50`: 12 Mutanten, 7 gültig, alle getötet, 5 ungültig.

* **Überlebende (5), alle gleichwertig:** In `formBeschluss49` dreimal die Argumente `alleGleichzeitigEinstimmig` und `aufgriffsrecht` der Sicht des Wortlauts negiert oder vertauscht (`formBeschlussNach49` liest sie in dieser Sicht nicht), einmal `alleGleichzeitigEinstimmig` der Sicht der Rechtsprechung negiert (das Argument zählt nur beim Notariatsakt, und dort gibt der Wortlaut `offen`, die Zusammenfassung also immer `offen`); in `zustimmung50` sind die Argumente von `beide49` vertauscht (`beide49` ist symmetrisch).
* **Sätze ohne brechenden Mutanten (4 von 30):** `weg49_beispiele`, `andere_form49`, `ergebnisabfuehrung49_ohne_eintragung`, `abs4_ohne_alle_betroffenen50`; sie töten die Handmutanten unten.
* **Definitionen ohne gültigen Werkzeug-Mutanten:** `weg49`. Fünf Handmutanten (Kopien unter `~/scratch/gmbhg/tmp-vertragsaenderung49/hand`), alle getötet: `weg49` (Geschäftsführer ‚nicht geregelt‘; Beschluss `besteht`), `formBeschlussNach49` (andere Form nach dem Wortlaut `offen`), `wirkung49` (Ergebnisabführungsvertrag nur mit Eintragung), `zustimmungNach50` (Rechteverkürzung ‚nicht geregelt‘).
* **Definitionen ohne Killer:** keine.

## Kundmachung auf EVI

**Heute:** § 6 Abs 1 Satz 1 WZEVI-Gesetz (`NOR40252952`): „Die in Bundesgesetzen angeordneten Verlautbarungen in der Wiener Zeitung oder im Amtsblatt zur Wiener Zeitung haben anstelle dieses Mediums auf EVI zu erfolgen.“ (seit 1. Juli 2023, § 12 Abs 1 und 2, `NOR40269681`). EVI ist die Elektronische Verlautbarungs- und Informationsplattform des Bundes. Die Maßgabe des § 51 Abs 2 verlangt die Verlautbarung deshalb heute auf EVI; die Konstruktoren und Sätze heißen weiter nach dem Gesetzeswortlaut ‚Amtsblatt‘.

## Nicht modelliert

Nicht abgebildet sind der Inhalt einzelner Satzungsbestimmungen (Abfindungsausschluss RW0001078, Auslegung von Aufgriffsrechten RS0109698, Geschäftsjahr nach dem Kalenderjahr RS0107897), Begriff und Kündigung des Ergebnisabführungsvertrags (RS0112183), die Umwandlung nach dem UmwG (RS0109700, RS0109701, RS0109702), die Abberufung des Geschäftsführers mit Sonderrecht (RS0059665, RS0059546), das Firmenbuchverfahren mit Rekurs, Notarvollmacht nach § 23 FBG, Zeitpunkt der Eintragung des Bilanzstichtags und Zwangsstrafen (RS0005933, RS0108944 insoweit, RS0107899, RS0058987). Die Heilung von Formmängeln durch die Eintragung (RS0049494) rechnet `Kapitalerhoehung52`.

Alle Stellen der §§ 49 bis 51 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49 bis 51 GmbHG, OGH RS0060406, RS0112048, RS0111739, RS0112182, RS0128294, RS0131908, RS0060409, RS0060086, RS0108944, RS0117477, RS0126529 | `form49_wortlaut_und_rechtsprechung`, `mehrheit50_grenze`, `mehrheit50_wie_gesellschafter`, `abs4_nicht_einstimmig50`, `zustimmung50_beispiele`, `rumpf49_wortlaut_und_rechtsprechung`, `anmeldung51_wie_9`, `veroeffentlichung51_abweichung_12`

namespace AustrianLawLean.GmbHG.Vertragsaenderung49

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung kombiniere)
open AustrianLawLean.GmbHG.Gesellschafter (Mehrheit)

/-- Welche Sicht gerechnet wird: der Wortlaut oder die Rechtsprechung (keine Voreinstellung). -/
inductive Sicht49 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Zwei Ausgänge der beiden Sichten zusammen: gleich, dann dieser; sonst `offen`.
    * Keine Stelle des Gesetzes; Baustein. -/
def beide49 (w r : Ausgang) : Ausgang :=
  if w = r then w else .offen

/-! ## Beschluss, Form und Wirkung (§ 49) -/

/-- Auf welchem Weg der Gesellschaftsvertrag geändert werden soll. -/
inductive Weg49 where
  /-- Durch Beschluss der Gesellschafter. -/
  | beschlussDerGesellschafter
  /-- Durch die Geschäftsführer (etwa die Festlegung des Bilanzstichtags, OGH RS0107898). -/
  | geschaeftsfuehrer
  /-- Auf einem anderen Weg (etwa einseitige Erklärungen einzelner Gesellschafter, OGH RS0111739). -/
  | andererWeg
  deriving DecidableEq, Repr

/-- **§ 49 Abs 1 Satz 1:** Eine Abänderung des Gesellschaftsvertrages kann ‚nur durch Beschluß der Gesellschafter‘ erfolgen. Notwendige Bedingung: auf einem anderen Weg (Geschäftsführer, einseitige Erklärungen) `ausgeschlossen`; durch Beschluss ‚nicht geregelt‘ (daraus allein folgt die Abänderung nicht: Mehrheit, Form und Eintragung nach §§ 49 bis 51). OGH RS0107898 bestätigt das für den Bilanzstichtag (»Die Änderung eines einmal festgelegten Bilanzstichtages erfordert einen Gesellschafterbeschluß.«).
    * @key p49/abs1/satz1 -/
def weg49 (w : Weg49) : Ausgang :=
  match w with
  | .beschlussDerGesellschafter => .nichtGeregelt
  | .geschaeftsfuehrer | .andererWeg => .ausgeschlossen

/-- Wie der Beschluss festgehalten ist. -/
inductive Beurkundung49 where
  /-- Notarielle Beurkundung des Beschlusses (Protokoll des Notars). -/
  | notarielleBeurkundung
  /-- Ein Notariatsakt, in dem Gesellschafter ihren Willen erklären. -/
  | notariatsakt
  /-- Jede andere Form (schriftlich, mündlich, Protokoll ohne Notar). -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 49 Abs 1 Satz 2 (eine Sicht):** Der Beschluss muss notariell beurkundet werden; notwendige Bedingung (‚muß‘, ohne Beurkundung keine Abänderung, § 51 Abs 1 Satz 2 verlangt den beurkundeten Beschluss für die Anmeldung). Nach dem **Wortlaut**: notarielle Beurkundung ‚nicht geregelt‘ (erfüllt), andere Form `ausgeschlossen`; ob ein Notariatsakt die Beurkundung des Beschlusses ist, sagt der Text nicht (`offen`). Nach der **Rechtsprechung**: Der Notariatsakt ersetzt die Beurkundung nur, wenn sämtliche Gesellschafter gleichzeitig vor dem Notar erscheinen und einstimmig ihren Willen erklären (OGH RS0060406, RS0112048), sonst `ausgeschlossen`; eine Satzungsänderung, mit der ein Aufgriffsrecht Satzungsbestandteil werden soll, bedarf der Notariatsaktsform, die notarielle Beurkundung reicht nicht (OGH RS0111739).
    * @key p49/abs1/satz2 -/
def formBeschlussNach49 (s : Sicht49) (f : Beurkundung49) (alleGleichzeitigEinstimmig aufgriffsrecht : Bool) : Ausgang :=
  match s, f with
  | _, .andere => .ausgeschlossen
  | .wortlaut, .notarielleBeurkundung => .nichtGeregelt
  | .wortlaut, .notariatsakt => .offen
  | .rechtsprechung, .notarielleBeurkundung => if aufgriffsrecht then .ausgeschlossen else .nichtGeregelt
  | .rechtsprechung, .notariatsakt => if alleGleichzeitigEinstimmig then .nichtGeregelt else .ausgeschlossen

/-- **§ 49 Abs 1 Satz 2 (beide Sichten):** Gleich nach Wortlaut und Rechtsprechung: dieser Ausgang; sonst `offen` (`beide49`).
    * @key p49/abs1/satz2 -/
def formBeschluss49 (f : Beurkundung49) (alleGleichzeitigEinstimmig aufgriffsrecht : Bool) : Ausgang :=
  beide49 (formBeschlussNach49 .wortlaut f alleGleichzeitigEinstimmig aufgriffsrecht)
    (formBeschlussNach49 .rechtsprechung f alleGleichzeitigEinstimmig aufgriffsrecht)

/-- Was der Beschluss ändert. -/
inductive Aenderung49 where
  /-- Eine Änderung des Gesellschaftsvertrags selbst (formell). -/
  | formelleAenderung
  /-- Ein Ergebnisabführungsvertrag der Gesellschaft als Organgesellschaft (OGH RS0112182: überlagert die Satzung nur materiell). -/
  | ergebnisabfuehrungsvertrag
  deriving DecidableEq, Repr

/-- **§ 49 Abs 2:** Die Abänderung hat keine rechtliche Wirkung, bevor sie in das Firmenbuch eingetragen ist. Hat die Abänderung am Tag `tag` Wirkung? Ohne Eintragung oder vor dem Tag der Eintragung `ausgeschlossen`; ab dem Tag der Eintragung ‚nicht geregelt‘ (notwendige Bedingung: die Wirkung folgt nicht schon aus der Eintragung, sondern verlangt den gültigen Beschluss). Für den Ergebnisabführungsvertrag gilt nach OGH RS0112182 anderes: Er bedarf »zu seiner Wirksamkeit der Beschlußfassung der Gesellschafter in Form notarieller Beurkundung, nicht aber auch der Eintragung ins Firmenbuch«: ohne notariell beurkundeten Beschluss `ausgeschlossen`, mit ihm ‚nicht geregelt‘, die Eintragung ist unerheblich (Satz `ergebnisabfuehrung49_ohne_eintragung`).
    * @key p49/abs2 -/
def wirkung49 (a : Aenderung49) (beschlussNotariellBeurkundet : Bool) (eintragung : Option Datum) (tag : Datum) : Ausgang :=
  match a with
  | .formelleAenderung =>
    match eintragung with
    | none => .ausgeschlossen
    | some e => if tag.toTag < e.toTag then .ausgeschlossen else .nichtGeregelt
  | .ergebnisabfuehrungsvertrag => notwendigeBedingung (Wertung.ofBool beschlussNotariellBeurkundet)

/-- **OGH RS0060426 (zu § 49):** »Ein Satzungsänderungsbeschluss auf Änderung des Geschäftsjahres ist nach Ablauf eines Geschäftsjahres im Sinne der nicht geänderten Satzung nicht im Rückbezug auf das abgelaufene Geschäftsjahr in das Firmenbuch eintragbar.« Ist die Änderung mit Rückbezug auf das abgelaufene Geschäftsjahr eintragbar? `ausgeschlossen`, wenn der Beschluss nach dem letzten Tag dieses Geschäftsjahres (nach der nicht geänderten Satzung) gefasst ist; sonst sagt der Rechtssatz nichts (‚nicht geregelt‘). Ohne Rückbezug ‚nicht geregelt‘.
    * @key p49/abs2 -/
def rueckbezugGeschaeftsjahr49 (rueckbezug : Bool) (letzterTagDesGeschaeftsjahres beschluss : Datum) : Ausgang :=
  if rueckbezug && decide (letzterTagDesGeschaeftsjahres.toTag < beschluss.toTag) then .ausgeschlossen else .nichtGeregelt

/-- **§ 49 Abs 2 und OLG RG0000049 (zweite Instanz):** Kann die Anmeldung des Jahresabschlusses für ein durch Satzungsänderung eingeschobenes Rumpfgeschäftsjahr eingetragen werden, wenn der geänderte Stichtag vor der Eintragung der Änderung liegt? Nach dem **Wortlaut** des § 49 Abs 2 hat die Änderung vor ihrer Eintragung keine Wirkung: Ein Stichtag vor dem Tag der Eintragung kann kein Geschäftsjahr beendet haben (`ausgeschlossen`); liegt die Eintragung spätestens am Stichtag, sagt Abs 2 nichts (‚nicht geregelt‘). Nach dem Rechtssatz des Oberlandesgerichts (RG0000049) kann das Firmenbuchgericht die Eintragung »nicht verweigern«, wenn Beschluss und Anmeldung der Änderung vor dem geänderten Stichtag liegen und erst die Eintragung danach erfolgt (`besteht`); sonst sagt er nichts. Anmeldung vor dem Beschluss oder Eintragung vor der Anmeldung: unmögliche Eingabe (`none`).
    * @key p49/abs2 -/
def rumpfgeschaeftsjahr49 (s : Sicht49) (beschluss anmeldung neuerStichtag eintragung : Datum) : Option Ausgang :=
  if anmeldung.toTag < beschluss.toTag ∨ eintragung.toTag < anmeldung.toTag then none
  else match s with
    | .wortlaut => some (if neuerStichtag.toTag < eintragung.toTag then .ausgeschlossen else .nichtGeregelt)
    | .rechtsprechung =>
        some (if anmeldung.toTag < neuerStichtag.toTag ∧ neuerStichtag.toTag < eintragung.toTag then .besteht else .nichtGeregelt)

/-! ## Mehrheiten (§ 50 Abs 1 bis 3) -/

/-- Der Gegenstand der Abänderung, soweit § 50 Abs 2 und 3 ihn eigens nennt. -/
inductive Gegenstand50 where
  /-- Jede andere Abänderung (Abs 1). -/
  | sonstige
  /-- Abs 2: die Bestimmung, dass ein Aufsichtsrat zu bestellen sei. -/
  | bestellungAufsichtsrat
  /-- Abs 2: die Herabsetzung der den Geschäftsführern oder den Mitgliedern des Aufsichtsrates nach dem Gesellschaftsvertrag zukommenden Entlohnung. -/
  | herabsetzungEntlohnung
  /-- Abs 3: die Abänderung des im Gesellschaftsvertrag bezeichneten Gegenstandes des Unternehmens. -/
  | unternehmensgegenstand
  deriving DecidableEq, Repr

/-- Lesart, wenn der Gesellschaftsvertrag für die Änderung des Unternehmensgegenstandes nach Abs 3 ‚anderes festgesetzt‘ hat (keine Voreinstellung). -/
inductive Lesart50 where
  /-- Die Festsetzung gilt, wie sie ist, auch eine einfache Mehrheit (Abs 3 als eigene Regel). -/
  | festsetzungGilt
  /-- Die Festsetzung gilt nur bis zur Grenze des Abs 1 (mindestens drei Viertel). -/
  | grenzeAbs1
  deriving DecidableEq, Repr

/-- **§ 50 Abs 1 bis 3 (eine Lesart):** Die erforderliche Mehrheit (`Gesellschafter.Mehrheit`): drei Viertel der abgegebenen Stimmen (Abs 1 Satz 1); einfache Stimmenmehrheit für die Bestimmung, dass ein Aufsichtsrat zu bestellen sei, und für die Herabsetzung der Entlohnung (Abs 2); Einstimmigkeit für den Unternehmensgegenstand, ‚wenn im Gesellschaftsvertrage nichts anderes festgesetzt ist‘ (Abs 3; `vertragAbs3` ist die Festsetzung, `none`: keine). Eine einfache Mehrheit für den Unternehmensgegenstand gilt nach `Lesart50.grenzeAbs1` nur als drei Viertel.
    * @key p50/abs1/satz1
    * @key p50/abs2
    * @key p50/abs3 -/
def erforderlicheMehrheitNach50 (l : Lesart50) (g : Gegenstand50) (vertragAbs3 : Option Mehrheit) : Mehrheit :=
  match g with
  | .sonstige => .dreiViertel
  | .bestellungAufsichtsrat | .herabsetzungEntlohnung => .einfach
  | .unternehmensgegenstand =>
    match vertragAbs3 with
    | none => .einstimmig
    | some m => match l with
      | .festsetzungGilt => m
      | .grenzeAbs1 => if m = .einfach then .dreiViertel else m

/-- **§ 50 Abs 1 bis 3, Mehrheit erreicht?** In der Versammlung mit `ja`, `nein` und `enthaltungen` Stimmen, gerechnet mit `Generalversammlung34.angenommen39` (‚der abgegebenen Stimmen‘, Enthaltungen als offene Lesart des § 39 Abs 1, Kreuzmultiplikation in `Gesellschafter.angenommen`). Hängt die Mehrheit an der Lesart zu Abs 3 und gehen die beiden Ergebnisse auseinander: `offen`.
    * @key p50/abs1/satz1
    * @key p50/abs2
    * @key p50/abs3 -/
def mehrheitErreicht50 (g : Gegenstand50) (vertragAbs3 : Option Mehrheit) (ja nein enthaltungen : Nat) : Wertung :=
  let x := Generalversammlung34.angenommen39 (erforderlicheMehrheitNach50 .festsetzungGilt g vertragAbs3) ja nein enthaltungen
  let y := Generalversammlung34.angenommen39 (erforderlicheMehrheitNach50 .grenzeAbs1 g vertragAbs3) ja nein enthaltungen
  if x = y then x else .offen

/-- **§ 50 Abs 1 bis 3 (Rechtsfolge der Mehrheit):** Abs 1 (‚können nur mit … beschlossen werden‘) und Abs 3 (‚bedarf‘) sind notwendige Bedingungen: ohne die Mehrheit `ausgeschlossen`, mit ihr ‚nicht geregelt‘. Abs 2 (‚kann mit einfacher Stimmenmehrheit beschlossen werden‘) ist eine Befugnis: mit der einfachen Mehrheit `besteht`, ohne sie `ausgeschlossen` (wie `Aufsichtsrat30k.herabsetzung31`). `offen` bei offener Mehrheit.
    * @key p50/abs1/satz1
    * @key p50/abs2
    * @key p50/abs3 -/
def mehrheit50 (g : Gegenstand50) (vertragAbs3 : Option Mehrheit) (ja nein enthaltungen : Nat) : Ausgang :=
  let w := mehrheitErreicht50 g vertragAbs3 ja nein enthaltungen
  match g with
  | .bestellungAufsichtsrat | .herabsetzungEntlohnung =>
    match w with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen
  | .sonstige | .unternehmensgegenstand => notwendigeBedingung w

/-- **§ 50 Abs 1 Satz 2:** Die Abänderung kann im Gesellschaftsvertrag an weitere Erfordernisse geknüpft sein (etwa eine höhere Mehrheit). Hat der Vertrag sie daran geknüpft, sind sie notwendige Bedingung (Wertung, ob sie erfüllt sind); sonst ‚nicht geregelt‘.
    * @key p50/abs1/satz2 -/
def weitereErfordernisse50 (vertragKnuepftAnWeitere : Bool) (weitereErfuellt : Wertung) : Ausgang :=
  if vertragKnuepftAnWeitere then notwendigeBedingung weitereErfuellt else .nichtGeregelt

/-! ## Zustimmung der Betroffenen (§ 50 Abs 4 und 5) -/

/-- Ob und wie die Abänderung in die Stellung einzelner Gesellschafter eingreift. -/
inductive Eingriff50 where
  /-- Kein Eingriff nach Abs 4. -/
  | keiner
  /-- Abs 4: Vermehrung der den Gesellschaftern nach dem Vertrag obliegenden Leistungen. -/
  | leistungsvermehrung
  /-- Abs 4: Verkürzung der einzelnen Gesellschaftern durch den Vertrag eingeräumten Rechte (auch Sonderrechte, OGH RS0060052). -/
  | rechteverkuerzung
  /-- Abs 5: Bestimmungen über das Maß, in dem Einzahlungen auf die Stammeinlagen zu leisten sind, werden aufgenommen oder geändert. -/
  | einzahlungsmass
  /-- Die Einführung oder Erhöhung einer Nachschusspflicht (OGH RS0128294). -/
  | nachschusspflicht
  /-- Die Einführung einer Schiedsklausel (OGH RS0131908). -/
  | schiedsklausel
  /-- Die rückwirkende Abänderung einer Bestimmung über Übertragbarkeit und Vererblichkeit der Geschäftsanteile (OGH RS0060409). -/
  | rueckwirkendUebertragbarkeit
  deriving DecidableEq, Repr

/-- **§ 50 Abs 4 und 5 (eine Sicht):** Eine Vermehrung der Leistungen oder eine Verkürzung der einzelnen Gesellschaftern eingeräumten Rechte kann ‚nur unter Zustimmung sämtlicher von der Vermehrung oder Verkürzung betroffenen Gesellschafter beschlossen werden‘; Abs 5: ‚insbesondere‘ bei Bestimmungen über das Maß der Einzahlungen. Notwendige Bedingung: fehlt die Zustimmung eines Betroffenen, `ausgeschlossen`; stimmen alle Betroffenen zu, ‚nicht geregelt‘. Nach dem **Wortlaut** zählt die Nachschusspflicht als Vermehrung der Leistungen; ob eine Schiedsklausel oder die rückwirkende Änderung der Übertragbarkeit Rechte verkürzt, sagt der Text nicht (`offen`, solange nicht alle Betroffenen zustimmen). Nach der **Rechtsprechung** setzt die Nachschusspflicht einen einstimmigen Beschluss voraus (OGH RS0128294: alle Gesellschafter), ebenso die Schiedsklausel die Zustimmung aller Gesellschafter (OGH RS0131908); die rückwirkende Änderung der Übertragbarkeit die aller Betroffenen (OGH RS0060409). Unmöglich (`none`): mehr Betroffene als Gesellschafter, mehr zustimmende als Betroffene bzw. Gesellschafter, oder mehr zustimmende Betroffene als zustimmende Gesellschafter; ebenso ein Eingriff (nicht `keiner`) ohne einen einzigen Betroffenen (`betroffene = 0`), denn ein Eingriff trifft mindestens einen Gesellschafter.
    * @key p50/abs4
    * @key p50/abs5 -/
def zustimmungNach50 (s : Sicht49) (e : Eingriff50) (gesellschafter zustimmendeGesellschafter betroffene zustimmendeBetroffene : Nat) :
    Option Ausgang :=
  if gesellschafter < betroffene ∨ gesellschafter < zustimmendeGesellschafter ∨ betroffene < zustimmendeBetroffene
      ∨ zustimmendeGesellschafter < zustimmendeBetroffene ∨ (e ≠ .keiner ∧ betroffene = 0) then none
  else
    let alleBetroffenen := Wertung.ofBool (decide (zustimmendeBetroffene = betroffene))
    let alleGesellschafter := Wertung.ofBool (decide (zustimmendeGesellschafter = gesellschafter))
    some (match e, s with
      | .keiner, _ => .nichtGeregelt
      | .leistungsvermehrung, _ | .rechteverkuerzung, _ | .einzahlungsmass, _ => notwendigeBedingung alleBetroffenen
      | .nachschusspflicht, .wortlaut => notwendigeBedingung alleBetroffenen
      | .nachschusspflicht, .rechtsprechung => notwendigeBedingung alleGesellschafter
      | .schiedsklausel, .wortlaut | .rueckwirkendUebertragbarkeit, .wortlaut =>
          if zustimmendeBetroffene = betroffene then .nichtGeregelt else .offen
      | .schiedsklausel, .rechtsprechung => notwendigeBedingung alleGesellschafter
      | .rueckwirkendUebertragbarkeit, .rechtsprechung => notwendigeBedingung alleBetroffenen)

/-- **§ 50 Abs 4 und 5 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p50/abs4
    * @key p50/abs5 -/
def zustimmung50 (e : Eingriff50) (gesellschafter zustimmendeGesellschafter betroffene zustimmendeBetroffene : Nat) : Option Ausgang :=
  match zustimmungNach50 .wortlaut e gesellschafter zustimmendeGesellschafter betroffene zustimmendeBetroffene,
      zustimmungNach50 .rechtsprechung e gesellschafter zustimmendeGesellschafter betroffene zustimmendeBetroffene with
  | some w, some r => some (beide49 w r)
  | _, _ => none

/-- Die Folge eines Beschlusses, dem die Zustimmung eines Betroffenen nach § 50 Abs 4 fehlt. -/
inductive Folge50 where
  /-- Schwebend unwirksam bis zur Zustimmung. -/
  | schwebendUnwirksam
  /-- Wirksam, aber mit Nichtigkeitsklage nach § 41 anfechtbar. -/
  | anfechtbar
  /-- Der Text sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 50 Abs 4, Folge der fehlenden Zustimmung:** Der Wortlaut nennt keine Folge (‚nicht geregelt‘). Nach OGH RS0060086 ist auch ein Beschluss, der ohne Zustimmung eines Betroffenen gefasst wurde, »nicht schwebend unwirksam, sondern mit Nichtigkeitsklage zu bekämpfen« (`Folge50.anfechtbar`, also mit der Klage nach § 41 und ihrer Frist, `Beschlussanfechtung41.klageRechtzeitig41`). Ohne fehlende Zustimmung: `none`.
    * @key p50/abs4 -/
def folgeFehlenderZustimmung50 (s : Sicht49) (zustimmungFehlt : Bool) : Option Folge50 :=
  if !zustimmungFehlt then none
  else match s with
    | .wortlaut => some .nichtGeregelt
    | .rechtsprechung => some .anfechtbar

/-- Alle Erfordernisse eines Abänderungsbeschlusses nach §§ 49 und 50 zusammen: feststehend `ausgeschlossen` schlägt `offen`, `offen` schlägt die übrigen; sonst `besteht`, wenn die Befugnis nach § 50 Abs 2 `besteht`, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Baustein. -/
def zusammen49 (mehrheit : Ausgang) (uebrige : List Ausgang) : Ausgang :=
  let k := (mehrheit :: uebrige).foldr kombiniere .nichtGeregelt
  if k = .nichtGeregelt ∧ mehrheit = .besteht then .besteht else k

/-- Die Tatsachen eines Abänderungsbeschlusses (ohne Voreinstellung). -/
structure Beschluss49 where
  /-- Der Weg der Abänderung (§ 49 Abs 1 Satz 1). -/
  weg : Weg49
  /-- Die Form des Beschlusses (§ 49 Abs 1 Satz 2). -/
  form : Beurkundung49
  /-- Bei einem Notariatsakt: sämtliche Gesellschafter gleichzeitig vor dem Notar, einstimmig (OGH RS0060406). -/
  alleGleichzeitigEinstimmig : Bool
  /-- Ein Aufgriffsrecht soll Satzungsbestandteil werden (OGH RS0111739). -/
  aufgriffsrecht : Bool
  /-- Der Gegenstand nach § 50 Abs 2 und 3. -/
  gegenstand : Gegenstand50
  /-- Die Festsetzung des Vertrags nach § 50 Abs 3 (`none`: keine). -/
  vertragAbs3 : Option Mehrheit
  /-- Ja-Stimmen. -/
  ja : Nat
  /-- Nein-Stimmen. -/
  nein : Nat
  /-- Enthaltungen. -/
  enthaltungen : Nat
  /-- Der Vertrag knüpft die Abänderung an weitere Erfordernisse (§ 50 Abs 1 Satz 2). -/
  vertragKnuepftAnWeitere : Bool
  /-- Diese Erfordernisse sind erfüllt (Wertung). -/
  weitereErfuellt : Wertung
  /-- Der Eingriff nach § 50 Abs 4 und 5. -/
  eingriff : Eingriff50
  /-- Zahl der Gesellschafter. -/
  gesellschafter : Nat
  /-- Zahl der Gesellschafter, die zustimmen. -/
  zustimmendeGesellschafter : Nat
  /-- Zahl der vom Eingriff betroffenen Gesellschafter. -/
  betroffene : Nat
  /-- Zahl der Betroffenen, die zustimmen. -/
  zustimmendeBetroffene : Nat
  deriving DecidableEq, Repr

/-- **§§ 49 Abs 1, 50 Abs 1 bis 5:** Ist die Abänderung beschlossen? Weg (`weg49`), Form (`formBeschluss49`), Mehrheit (`mehrheit50`), weitere Erfordernisse (`weitereErfordernisse50`) und Zustimmung der Betroffenen (`zustimmung50`), zusammengeführt mit `zusammen49`. Unmögliche Zahlen: `none`. Die Wirkung tritt erst mit der Eintragung ein (`wirkung49`).
    * @key p49/abs1/satz1
    * @key p49/abs1/satz2
    * @key p50/abs1/satz1
    * @key p50/abs1/satz2
    * @key p50/abs4 -/
def beschlossen49 (b : Beschluss49) : Option Ausgang :=
  (zustimmung50 b.eingriff b.gesellschafter b.zustimmendeGesellschafter b.betroffene b.zustimmendeBetroffene).map fun z =>
    zusammen49 (mehrheit50 b.gegenstand b.vertragAbs3 b.ja b.nein b.enthaltungen)
      [weg49 b.weg, formBeschluss49 b.form b.alleGleichzeitigEinstimmig b.aufgriffsrecht,
       weitereErfordernisse50 b.vertragKnuepftAnWeitere b.weitereErfuellt, z]

/-! ## Anmeldung und Veröffentlichung (§ 51) -/

/-- **§ 51 Abs 1 Satz 1:** Jede Abänderung des Gesellschaftsvertrages ist von sämtlichen Geschäftsführern zum Firmenbuch anzumelden. Genügt die Anmeldung, die `unterzeichnende` von `geschaeftsfuehrer` Geschäftsführern (mit beglaubigter Unterschrift) gezeichnet haben? Haben alle gezeichnet: ‚nicht geregelt‘ (daraus allein folgt die Eintragung nicht). Haben nicht alle gezeichnet: Der **Wortlaut** verlangt sämtliche, nennt aber keine Folge für die Eintragung (`offen`); nach OGH RS0108944 bedarf die Anmeldung einer Änderung des Gesellschaftsvertrages »der Beglaubigung der Unterschriften sämtlicher Geschäftsführer« (`ausgeschlossen`, wie § 9 Abs 1: `Anmeldung9.eintragungAufGrundDerAnmeldung9`). Kein Geschäftsführer oder mehr Zeichnende als Geschäftsführer: `none`.
    * @key p51/abs1/satz1 -/
def anmeldung51 (s : Sicht49) (geschaeftsfuehrer unterzeichnende : Nat) : Option Ausgang :=
  if geschaeftsfuehrer = 0 ∨ geschaeftsfuehrer < unterzeichnende then none
  else if unterzeichnende = geschaeftsfuehrer then some .nichtGeregelt
  else match s with
    | .wortlaut => some .offen
    | .rechtsprechung => some .ausgeschlossen

/-- Wer die Abänderung anmeldet. -/
inductive Anmelder51 where
  | geschaeftsfuehrer
  | masseverwalter
  deriving DecidableEq, Repr

/-- **§ 51 Abs 1 Satz 1 und OGH RS0117477:** Ist die Person zur Anmeldung befugt (und verpflichtet)? Nach dem Wortlaut die Geschäftsführer (`besteht`), über den Masseverwalter sagt § 51 nichts. Nach dem Rechtssatz ist zur Anmeldung einer während des Konkurses erfolgten Firmenänderung »nur der Masseverwalter legitimiert«: dann der Masseverwalter `besteht`, die Geschäftsführer `ausgeschlossen`; außerhalb dieses Falls wie der Wortlaut.
    * @key p51/abs1/satz1 -/
def anmelder51 (s : Sicht49) (firmenaenderungImKonkurs : Bool) (a : Anmelder51) : Ausgang :=
  match s, firmenaenderungImKonkurs, a with
  | .rechtsprechung, true, .masseverwalter => .besteht
  | .rechtsprechung, true, .geschaeftsfuehrer => .ausgeschlossen
  | _, _, .geschaeftsfuehrer => .besteht
  | _, _, .masseverwalter => .nichtGeregelt

/-- Eine Beilage der Anmeldung nach § 51 Abs 1 Satz 2 und 3. -/
inductive Beilage51 where
  /-- Satz 2: der notariell beurkundete Abänderungsbeschluss. -/
  | beurkundeterBeschluss
  /-- Satz 2: der Nachweis des gültigen Zustandekommens. -/
  | nachweisDesZustandekommens
  /-- Satz 3: der vollständige Wortlaut des Gesellschaftsvertrags. -/
  | vollstaendigerWortlaut
  /-- Satz 3: die Beurkundung des Notars über die Übereinstimmung des Wortlauts. -/
  | notarbescheinigung
  deriving DecidableEq, Repr

/-- Welche Beilagen der Anmeldung angeschlossen sind (Tatsachen ohne Voreinstellung). -/
structure Beilagen51 where
  beurkundeterBeschluss : Bool
  nachweisDesZustandekommens : Bool
  vollstaendigerWortlaut : Bool
  notarbescheinigung : Bool
  /-- Die Satzung ist mittels Notariatsakts völlig neu gefasst (OGH RS0126529). -/
  voelligNeuGefasst : Bool
  deriving DecidableEq, Repr

/-- **§ 51 Abs 1 Satz 2 und 3:** Die fehlenden Beilagen: der notariell beurkundete Beschluss mit dem Nachweis des gültigen Zustandekommens (Satz 2), der vollständige Wortlaut mit der Beurkundung des Notars über die Übereinstimmung (Satz 3). ‚Ist anzuschließen‘ und ‚ist beizufügen‘ sind Ordnungsvorschriften ohne genannte Rechtsfolge: Die Liste ist kein Ausschlussgrund. Nach OGH RS0126529 ist die Vorlage einer separaten Urkunde »nicht erforderlich, wenn ohnehin mittels Notariatsakts die einzutragende Stiftungsurkunde beziehungsweise Satzung der Gesellschaft völlig neu gefasst wurde«: In der Sicht der Rechtsprechung fehlen dann Wortlaut und Bescheinigung nicht.
    * @key p51/abs1/satz2
    * @key p51/abs1/satz3 -/
def fehlendeBeilagen51 (s : Sicht49) (b : Beilagen51) : List Beilage51 :=
  let satz3Entfaellt := s = .rechtsprechung && b.voelligNeuGefasst
  (if b.beurkundeterBeschluss then [] else [.beurkundeterBeschluss]) ++
  (if b.nachweisDesZustandekommens then [] else [.nachweisDesZustandekommens]) ++
  (if b.vollstaendigerWortlaut || satz3Entfaellt then [] else [.vollstaendigerWortlaut]) ++
  (if b.notarbescheinigung || satz3Entfaellt then [] else [.notarbescheinigung])

/-- **§ 51 Abs 2 mit § 11 (sinngemäß):** Die Eintragung einer Abänderung trägt die nach § 11 einzutragenden Angaben, die die Abänderung betrifft (sinngemäß: nicht alle Angaben neu, sondern die geänderten; Annahme). Die fehlenden: jede geänderte Angabe, die nicht eingetragen ist, in der Reihenfolge der Änderung.
    * @key p51/abs2 -/
def fehlendeAngaben51 (geaendert eingetragen : List Anmeldung9.Angabe11) : List Anmeldung9.Angabe11 :=
  geaendert.filter (fun a => !eingetragen.contains a)

/-- **§ 51 Abs 2 mit § 12 und Abs 3:** Wie wird die Eintragung der Abänderung veröffentlicht? Nach § 12 Satz 1 nach § 10 UGB (`besteht`), aber ‚mit der Maßgabe, dass auch die Bekanntmachung im Amtsblatt zur Wiener Zeitung erforderlich ist‘ (`besteht`, anders als bei der Gründung: `Anmeldung9.veroeffentlichung12`). Nach Abs 3 ‚hat zu entfallen‘ die Veröffentlichung von Beschlüssen, die keine Änderung der in früheren Bekanntmachungen verlautbarten Bestimmungen enthalten: dann `ausgeschlossen` auf beiden Wegen.
    * @key p51/abs2
    * @key p51/abs3 -/
def veroeffentlichung51 (aendertVerlautbarteBestimmungen : Bool) (v : Anmeldung9.Veroeffentlichung12) : Ausgang :=
  if !aendertVerlautbarteBestimmungen then .ausgeschlossen
  else match v with
    | .nachParagraph10UGB => .besteht
    | .amtsblattZurWienerZeitung => .besteht

/-- **§ 51 Abs 2 mit § 12 Satz 2 (sinngemäß):** In die Veröffentlichung gehören gegebenenfalls die geänderten Bestimmungen über die Art der Bekanntmachungen (Z 1) und nach § 6 Abs 4 (Z 2): gerechnet mit `Anmeldung9.fehlendeBestimmungen12` für die geänderten Bestimmungen; entfällt die Veröffentlichung nach Abs 3, fehlt nichts.
    * @key p51/abs2
    * @key p51/abs3 -/
def fehlendeBestimmungen51 (aendertVerlautbarteBestimmungen : Bool) (v : Anmeldung9.Veroeffentlichungsinhalt12) : List Anmeldung9.Bestimmung12 :=
  if aendertVerlautbarteBestimmungen then Anmeldung9.fehlendeBestimmungen12 v else []

/-! ## Sätze zu § 49 -/

/-- § 49 Abs 1 Satz 1: Nur der Beschluss der Gesellschafter; die Geschäftsführer können den Bilanzstichtag nicht ändern (RS0107898). -/
theorem weg49_beispiele :
    weg49 .beschlussDerGesellschafter = .nichtGeregelt ∧ weg49 .geschaeftsfuehrer = .ausgeschlossen ∧
    weg49 .andererWeg = .ausgeschlossen := by decide

/-- § 49 Abs 1 Satz 2, Wortlaut und Rechtsprechung: Der Notariatsakt aller Gesellschafter ersetzt die Beurkundung, der nur der Mehrheit nicht (RS0112048); beim Aufgriffsrecht reicht die Beurkundung nicht (RS0111739); eine andere Form nie. Beide Sichten zusammen geben `offen`, wo sie auseinandergehen. -/
theorem form49_wortlaut_und_rechtsprechung :
    formBeschlussNach49 .wortlaut .notarielleBeurkundung false false = .nichtGeregelt ∧
    formBeschlussNach49 .wortlaut .notarielleBeurkundung false true = .nichtGeregelt ∧
    formBeschlussNach49 .rechtsprechung .notarielleBeurkundung false true = .ausgeschlossen ∧
    formBeschlussNach49 .rechtsprechung .notarielleBeurkundung true false = .nichtGeregelt ∧
    formBeschlussNach49 .wortlaut .notariatsakt true false = .offen ∧
    formBeschlussNach49 .rechtsprechung .notariatsakt true true = .nichtGeregelt ∧
    formBeschlussNach49 .rechtsprechung .notariatsakt false false = .ausgeschlossen ∧
    formBeschluss49 .notarielleBeurkundung false false = .nichtGeregelt ∧
    formBeschluss49 .notarielleBeurkundung false true = .offen ∧
    formBeschluss49 .notariatsakt false false = .offen ∧
    formBeschluss49 .andere true false = .ausgeschlossen := by decide

/-- § 49 Abs 1 Satz 2: Eine andere Form als Beurkundung oder Notariatsakt ist in jeder Sicht und für alle übrigen Eingaben ausgeschlossen. -/
theorem andere_form49 (s : Sicht49) (a b : Bool) : formBeschlussNach49 s .andere a b = .ausgeschlossen := by
  cases s <;> rfl

/-- § 49 Abs 2: Wirkung erst am Tag der Eintragung (am Vortag `ausgeschlossen`, am Tag selbst ‚nicht geregelt‘), ohne Eintragung nie. -/
theorem wirkung49_grenze :
    wirkung49 .formelleAenderung true (some ⟨2026, 12, 9⟩) ⟨2026, 12, 8⟩ = .ausgeschlossen ∧
    wirkung49 .formelleAenderung true (some ⟨2026, 12, 9⟩) ⟨2026, 12, 9⟩ = .nichtGeregelt ∧
    wirkung49 .formelleAenderung true none ⟨2030, 1, 1⟩ = .ausgeschlossen ∧
    wirkung49 .ergebnisabfuehrungsvertrag true none ⟨2026, 12, 8⟩ = .nichtGeregelt ∧
    wirkung49 .ergebnisabfuehrungsvertrag false (some ⟨2026, 12, 1⟩) ⟨2026, 12, 8⟩ = .ausgeschlossen := by decide

/-- OGH RS0112182: Beim Ergebnisabführungsvertrag ist die Eintragung für alle Eingaben unerheblich. -/
theorem ergebnisabfuehrung49_ohne_eintragung (b : Bool) (e e' : Option Datum) (t t' : Datum) :
    wirkung49 .ergebnisabfuehrungsvertrag b e t = wirkung49 .ergebnisabfuehrungsvertrag b e' t' := rfl

/-- § 49 Abs 2: Vor der Eintragung hat eine formelle Abänderung an keinem Tag Wirkung (für alle Tage). -/
theorem keine_wirkung_vor_eintragung49 (b : Bool) (e t : Datum) (h : t.toTag < e.toTag) :
    wirkung49 .formelleAenderung b (some e) t = .ausgeschlossen := by
  simp [wirkung49, h]

/-- Kein Rückbezug nach Ablauf des Geschäftsjahres (`rueckbezugGeschaeftsjahr49`): Geschäftsjahr bis 31. 12. 2026; Beschluss am 31. 12. noch nicht nach Ablauf (‚nicht geregelt‘), am 1. 1. 2027 schon (`ausgeschlossen`); ohne Rückbezug ‚nicht geregelt‘. -/
theorem rueckbezug49_grenze :
    rueckbezugGeschaeftsjahr49 true ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = .nichtGeregelt ∧
    rueckbezugGeschaeftsjahr49 true ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ = .ausgeschlossen ∧
    rueckbezugGeschaeftsjahr49 false ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ = .nichtGeregelt := by decide

/-- § 49 Abs 2 gegen RG0000049: Beschluss am 1. 10., Anmeldung am 15. 11., neuer Stichtag 30. 11., Eintragung am 10. 12. 2026: nach dem Wortlaut `ausgeschlossen`, nach dem Oberlandesgericht `besteht`. Anmeldung erst am Stichtag: Rechtsprechung ‚nicht geregelt‘. Eintragung am Stichtag: beide ‚nicht geregelt‘. Unmögliche Reihenfolgen: `none`. -/
theorem rumpf49_wortlaut_und_rechtsprechung :
    rumpfgeschaeftsjahr49 .wortlaut ⟨2026, 10, 1⟩ ⟨2026, 11, 15⟩ ⟨2026, 11, 30⟩ ⟨2026, 12, 10⟩ = some .ausgeschlossen ∧
    rumpfgeschaeftsjahr49 .rechtsprechung ⟨2026, 10, 1⟩ ⟨2026, 11, 15⟩ ⟨2026, 11, 30⟩ ⟨2026, 12, 10⟩ = some .besteht ∧
    rumpfgeschaeftsjahr49 .rechtsprechung ⟨2026, 10, 1⟩ ⟨2026, 11, 30⟩ ⟨2026, 11, 30⟩ ⟨2026, 12, 10⟩ = some .nichtGeregelt ∧
    rumpfgeschaeftsjahr49 .rechtsprechung ⟨2026, 10, 1⟩ ⟨2026, 11, 29⟩ ⟨2026, 11, 30⟩ ⟨2026, 12, 10⟩ = some .besteht ∧
    rumpfgeschaeftsjahr49 .wortlaut ⟨2026, 10, 1⟩ ⟨2026, 11, 15⟩ ⟨2026, 11, 30⟩ ⟨2026, 11, 30⟩ = some .nichtGeregelt ∧
    rumpfgeschaeftsjahr49 .rechtsprechung ⟨2026, 10, 1⟩ ⟨2026, 11, 15⟩ ⟨2026, 11, 30⟩ ⟨2026, 11, 30⟩ = some .nichtGeregelt ∧
    rumpfgeschaeftsjahr49 .wortlaut ⟨2026, 10, 1⟩ ⟨2026, 11, 15⟩ ⟨2026, 11, 30⟩ ⟨2026, 12, 1⟩ = some .ausgeschlossen ∧
    rumpfgeschaeftsjahr49 .wortlaut ⟨2026, 10, 2⟩ ⟨2026, 10, 1⟩ ⟨2026, 11, 30⟩ ⟨2026, 12, 10⟩ = none ∧
    rumpfgeschaeftsjahr49 .rechtsprechung ⟨2026, 10, 1⟩ ⟨2026, 11, 15⟩ ⟨2026, 11, 30⟩ ⟨2026, 11, 14⟩ = none ∧
    rumpfgeschaeftsjahr49 .wortlaut ⟨2026, 10, 1⟩ ⟨2026, 10, 1⟩ ⟨2026, 11, 30⟩ ⟨2026, 10, 1⟩ = some .nichtGeregelt := by decide

/-! ## Sätze zu § 50 -/

/-- **Grenze (§ 50 Abs 1, auf die Stimme):** 300 zu 100 sind genau drei Viertel (‚nicht geregelt‘), 299 zu 100 nicht (`ausgeschlossen`), 300 zu 101 nicht; ohne Ja-Stimme nie. Mit Enthaltungen hängt es an der Lesart des § 39 Abs 1 (`offen`). -/
theorem mehrheit50_grenze :
    mehrheit50 .sonstige none 300 100 0 = .nichtGeregelt ∧ mehrheit50 .sonstige none 299 100 0 = .ausgeschlossen ∧
    mehrheit50 .sonstige none 300 101 0 = .ausgeschlossen ∧ mehrheit50 .sonstige none 0 0 0 = .ausgeschlossen ∧
    mehrheit50 .sonstige none 3 1 0 = .nichtGeregelt ∧ mehrheit50 .sonstige none 300 100 1 = .offen ∧
    mehrheit50 .sonstige none 303 100 1 = .nichtGeregelt ∧ mehrheit50 .sonstige none 302 100 1 = .offen ∧ mehrheit50 .sonstige none 2 1 1 = .ausgeschlossen := by decide

/-- **Grenze (§ 50 Abs 2):** einfache Mehrheit: 101 zu 100 `besteht`, 100 zu 100 `ausgeschlossen`; für dieselben Stimmen reicht es bei einer sonstigen Abänderung nicht. -/
theorem abs2_50_grenze :
    mehrheit50 .bestellungAufsichtsrat none 101 100 0 = .besteht ∧ mehrheit50 .bestellungAufsichtsrat none 100 100 0 = .ausgeschlossen ∧
    mehrheit50 .herabsetzungEntlohnung none 101 100 0 = .besteht ∧ mehrheit50 .herabsetzungEntlohnung none 100 100 0 = .ausgeschlossen ∧
    mehrheit50 .herabsetzungEntlohnung none 101 100 5 = .offen ∧ mehrheit50 .sonstige none 101 100 0 = .ausgeschlossen := by decide

/-- **§ 50 Abs 3 mit beiden Lesarten:** Ohne Festsetzung einstimmig (100 zu 0 ‚nicht geregelt‘, 100 zu 1 `ausgeschlossen`); setzt der Vertrag drei Viertel fest, wie Abs 1; setzt er die einfache Mehrheit fest, gehen die Lesarten bei 60 zu 40 auseinander (`offen`), bei 75 zu 25 nicht. -/
theorem abs3_50_lesarten :
    mehrheit50 .unternehmensgegenstand none 100 0 0 = .nichtGeregelt ∧
    mehrheit50 .unternehmensgegenstand none 100 1 0 = .ausgeschlossen ∧
    mehrheit50 .unternehmensgegenstand (some .dreiViertel) 75 25 0 = .nichtGeregelt ∧
    mehrheit50 .unternehmensgegenstand (some .dreiViertel) 74 25 0 = .ausgeschlossen ∧
    mehrheit50 .unternehmensgegenstand (some .einfach) 60 40 0 = .offen ∧
    mehrheit50 .unternehmensgegenstand (some .einfach) 75 25 0 = .nichtGeregelt ∧
    mehrheit50 .unternehmensgegenstand (some .einfach) 50 50 0 = .ausgeschlossen ∧
    erforderlicheMehrheitNach50 .festsetzungGilt .unternehmensgegenstand (some .einfach) = .einfach ∧
    erforderlicheMehrheitNach50 .grenzeAbs1 .unternehmensgegenstand (some .einfach) = .dreiViertel ∧
    erforderlicheMehrheitNach50 .grenzeAbs1 .unternehmensgegenstand (some .einstimmig) = .einstimmig ∧
    erforderlicheMehrheitNach50 .grenzeAbs1 .sonstige (some .einfach) = .dreiViertel := by decide

/-- **Abgleich mit `GmbHG.Gesellschafter` (§ 50 Abs 1, für alle Stimmen ohne Enthaltung):** Die Mehrheit nach Abs 1 ist erreicht genau dann, wenn `Gesellschafter.angenommen` mit drei Vierteln es ist. -/
theorem mehrheit50_wie_gesellschafter (ja nein : Nat) :
    (mehrheit50 .sonstige none ja nein 0 = .nichtGeregelt ↔ Gesellschafter.angenommen .dreiViertel ja nein = true) ∧
    (mehrheit50 .sonstige none ja nein 0 = .ausgeschlossen ↔ Gesellschafter.angenommen .dreiViertel ja nein = false) := by
  cases h : Gesellschafter.angenommen .dreiViertel ja nein <;>
    simp [mehrheit50, mehrheitErreicht50, erforderlicheMehrheitNach50, Generalversammlung34.angenommen39,
      Generalversammlung34.angenommenNach39, h, Wertung.ofBool, notwendigeBedingung]

/-- **Abgleich mit `Beschlussanfechtung41` (§ 41 Abs 1 Z 2 mit § 50 Abs 1, für alle Stimmen ohne Enthaltung):** Ein vertragswidriger Beschluss bei eingehaltenen übrigen Abänderungsvorschriften ist genau dann anfechtbar (`Beschlussanfechtung41.vertragswidrig41` `ja`), wenn die Mehrheit nach § 50 Abs 1 fehlt (`mehrheit50` `ausgeschlossen`). -/
theorem mehrheit50_wie_anfechtung41 (ja nein : Nat) :
    mehrheit50 .sonstige none ja nein 0 = .ausgeschlossen ↔ Beschlussanfechtung41.vertragswidrig41 .ja ja nein .ja = .ja := by
  cases h : Gesellschafter.angenommen .dreiViertel ja nein <;>
    simp [mehrheit50, mehrheitErreicht50, erforderlicheMehrheitNach50, Generalversammlung34.angenommen39,
      Generalversammlung34.angenommenNach39, h, Wertung.ofBool, notwendigeBedingung, Beschlussanfechtung41.vertragswidrig41,
      Wertung.und, Wertung.nicht]

/-- **Abgleich mit `Aufsichtsrat30k` (§ 50 Abs 2 und § 31 Abs 1 Satz 2, für alle Stimmen ohne Enthaltung):** Die Herabsetzung der im Vertrag festgesetzten Vergütung des Aufsichtsrats geht in beiden Modulen gleich aus. -/
theorem herabsetzung50_wie_31 (ja nein : Nat) :
    mehrheit50 .herabsetzungEntlohnung none ja nein 0 = Aufsichtsrat30k.herabsetzung31 true true ja nein := by
  cases h : Gesellschafter.angenommen .einfach ja nein <;>
    simp [mehrheit50, mehrheitErreicht50, erforderlicheMehrheitNach50, Generalversammlung34.angenommen39,
      Generalversammlung34.angenommenNach39, h, Wertung.ofBool, Aufsichtsrat30k.herabsetzung31]

/-- § 50 Abs 2 mit § 29 Abs 6 (`Aufsichtsrat29.vertraglicherAufsichtsrat29`): 101 zu 100 Stimmen reichen, um die Bestellung eines Aufsichtsrats in den Vertrag aufzunehmen; ohne gesetzliche Pflicht ist er dann nach § 29 Abs 6 vorgesehen. -/
theorem aufsichtsrat50_mit_29 :
    mehrheit50 .bestellungAufsichtsrat none 101 100 0 = .besteht ∧
    Aufsichtsrat29.vertraglicherAufsichtsrat29 .ausgeschlossen true = .besteht ∧
    Aufsichtsrat29.vertraglicherAufsichtsrat29 .nichtGeregelt true = .besteht := by decide

/-- § 50 Abs 2 ist leichter als Abs 1: Wo die Mehrheit für eine sonstige Abänderung erreicht ist, ist für alle Stimmen auch die Befugnis nach Abs 2 gegeben. -/
theorem abs2_leichter50 (ja nein e : Nat) (h : mehrheit50 .sonstige none ja nein e = .nichtGeregelt) :
    mehrheit50 .herabsetzungEntlohnung none ja nein e = .besteht := by
  simp only [mehrheit50, mehrheitErreicht50, erforderlicheMehrheitNach50, Generalversammlung34.angenommen39,
    Generalversammlung34.angenommenNach39] at *
  cases h1 : Gesellschafter.angenommen .dreiViertel ja nein <;>
    cases h2 : Gesellschafter.angenommen .dreiViertel ja (nein + e) <;>
    simp [h1, h2, Wertung.ofBool, notwendigeBedingung] at h ⊢
  simp [Gesellschafter.dreiviertel_impliziert_einfach _ _ h1, Gesellschafter.dreiviertel_impliziert_einfach _ _ h2]

/-- § 50 Abs 1 Satz 2: weitere Erfordernisse des Vertrags als notwendige Bedingung. -/
theorem weitere50_beispiele :
    weitereErfordernisse50 true .ja = .nichtGeregelt ∧ weitereErfordernisse50 true .nein = .ausgeschlossen ∧
    weitereErfordernisse50 true .offen = .offen ∧ weitereErfordernisse50 false .nein = .nichtGeregelt := by decide

/-- § 50 Abs 4 und 5: Zwei von drei Betroffenen stimmen zu: `ausgeschlossen`; alle drei: ‚nicht geregelt‘, auch wenn ein nicht betroffener Gesellschafter dagegen ist. Nachschusspflicht nach dem Wortlaut wie Abs 4, nach RS0128294 alle Gesellschafter; Schiedsklausel nach dem Wortlaut `offen`, nach RS0131908 alle Gesellschafter. Unmögliche Zahlen: `none`. -/
theorem zustimmung50_beispiele :
    zustimmungNach50 .wortlaut .leistungsvermehrung 5 4 3 2 = some .ausgeschlossen ∧
    zustimmungNach50 .wortlaut .leistungsvermehrung 5 4 3 3 = some .nichtGeregelt ∧
    zustimmungNach50 .rechtsprechung .einzahlungsmass 5 3 3 3 = some .nichtGeregelt ∧
    zustimmungNach50 .wortlaut .rechteverkuerzung 5 3 1 0 = some .ausgeschlossen ∧
    zustimmungNach50 .wortlaut .nachschusspflicht 5 4 5 4 = some .ausgeschlossen ∧
    zustimmungNach50 .wortlaut .nachschusspflicht 5 4 3 3 = some .nichtGeregelt ∧
    zustimmungNach50 .rechtsprechung .nachschusspflicht 5 4 3 3 = some .ausgeschlossen ∧
    zustimmungNach50 .rechtsprechung .nachschusspflicht 5 5 3 3 = some .nichtGeregelt ∧
    zustimmungNach50 .wortlaut .schiedsklausel 5 4 2 1 = some .offen ∧
    zustimmungNach50 .wortlaut .schiedsklausel 5 4 2 2 = some .nichtGeregelt ∧
    zustimmungNach50 .rechtsprechung .schiedsklausel 5 4 2 2 = some .ausgeschlossen ∧
    zustimmungNach50 .rechtsprechung .schiedsklausel 5 5 2 2 = some .nichtGeregelt ∧
    zustimmungNach50 .wortlaut .rueckwirkendUebertragbarkeit 5 4 2 1 = some .offen ∧
    zustimmungNach50 .rechtsprechung .rueckwirkendUebertragbarkeit 5 4 2 1 = some .ausgeschlossen ∧
    zustimmungNach50 .rechtsprechung .rueckwirkendUebertragbarkeit 5 2 2 2 = some .nichtGeregelt ∧
    zustimmungNach50 .wortlaut .keiner 5 0 0 0 = some .nichtGeregelt ∧
    zustimmungNach50 .wortlaut .leistungsvermehrung 3 3 4 3 = none ∧
    zustimmungNach50 .wortlaut .leistungsvermehrung 3 4 3 3 = none ∧
    zustimmungNach50 .wortlaut .leistungsvermehrung 5 4 3 4 = none ∧
    zustimmungNach50 .wortlaut .leistungsvermehrung 5 2 3 3 = none ∧
    zustimmung50 .nachschusspflicht 5 4 3 3 = some .offen ∧
    zustimmung50 .leistungsvermehrung 5 4 3 3 = some .nichtGeregelt ∧
    zustimmung50 .schiedsklausel 5 4 2 1 = some .offen ∧
    zustimmung50 .leistungsvermehrung 5 4 3 4 = none := by decide

/-- **Abweichung von `GmbHG.Gesellschafter`:** Dessen Kommentar nennt für § 50 Abs 4 die Einstimmigkeit (`Gesellschafter.Mehrheit.einstimmig`). Nach dem Wortlaut genügen drei Viertel mit der Zustimmung aller Betroffenen: Bei 4 zu 1 Stimmen mit Zustimmung aller drei Betroffenen ist die Abänderung nicht ausgeschlossen, einstimmig ist sie nicht. -/
theorem abs4_nicht_einstimmig50 :
    mehrheit50 .sonstige none 4 1 0 = .nichtGeregelt ∧
    zustimmungNach50 .wortlaut .leistungsvermehrung 5 4 3 3 = some .nichtGeregelt ∧
    Gesellschafter.angenommen .einstimmig 4 1 = false := by decide

/-- **§ 50 Abs 4, fehlende Zustimmung (für alle Zahlen):** Fehlt bei der Verkürzung von Rechten die Zustimmung auch nur eines Betroffenen, ist der Beschluss nach dem Wortlaut ausgeschlossen. § 9 Abs 5 FlexKapGG verlangt für die Änderung der Rechte der Unternehmenswert-Beteiligten ebenso die Zustimmung aller Betroffenen; `FlexKapGG.Anteile` rechnet dort nur, ob die Zustimmung nötig ist, nicht wer zugestimmt hat, darum hier kein Rechenvergleich. -/
theorem abs4_ohne_alle_betroffenen50 (g zg b zb : Nat) (h : zustimmungNach50 .wortlaut .rechteverkuerzung g zg b zb ≠ none) (hz : zb < b) :
    zustimmungNach50 .wortlaut .rechteverkuerzung g zg b zb = some .ausgeschlossen := by
  revert h
  simp only [zustimmungNach50]
  split
  · simp
  · intro _
    have : zb ≠ b := by omega
    simp [this, Wertung.ofBool, notwendigeBedingung]

/-- OGH RS0060086: Fehlt die Zustimmung, ist der Beschluss nach der Rechtsprechung anfechtbar, nach dem Wortlaut ungeregelt; ohne fehlende Zustimmung `none`. -/
theorem folge50_beispiele :
    folgeFehlenderZustimmung50 .rechtsprechung true = some .anfechtbar ∧
    folgeFehlenderZustimmung50 .wortlaut true = some .nichtGeregelt ∧
    folgeFehlenderZustimmung50 .rechtsprechung false = none := by decide

/-- Ein Muster: sonstige Abänderung, notariell beurkundet, 75 zu 25 Stimmen, ohne weitere Erfordernisse und ohne Eingriff, fünf Gesellschafter. -/
def musterBeschluss49 : Beschluss49 :=
  ⟨.beschlussDerGesellschafter, .notarielleBeurkundung, false, false, .sonstige, none, 75, 25, 0, false, .offen, .keiner, 5, 4, 0, 0⟩

/-- §§ 49 und 50 zusammen: Das Muster ist ‚nicht geregelt‘ (alle notwendigen Bedingungen erfüllt); 74 zu 25 `ausgeschlossen`; ohne Beurkundung `ausgeschlossen`; Aufgriffsrecht durch bloße Beurkundung `offen` (Wortlaut gegen RS0111739); Abs 2 mit einfacher Mehrheit `besteht`; durch die Geschäftsführer `ausgeschlossen`; fehlende Zustimmung eines Betroffenen `ausgeschlossen`; unmögliche Zahlen `none`. -/
theorem beschlossen49_beispiele :
    beschlossen49 musterBeschluss49 = some .nichtGeregelt ∧
    beschlossen49 { musterBeschluss49 with ja := 74 } = some .ausgeschlossen ∧
    beschlossen49 { musterBeschluss49 with form := .andere } = some .ausgeschlossen ∧
    beschlossen49 { musterBeschluss49 with aufgriffsrecht := true } = some .offen ∧
    beschlossen49 { musterBeschluss49 with gegenstand := .herabsetzungEntlohnung, ja := 51, nein := 49 } = some .besteht ∧
    beschlossen49 { musterBeschluss49 with gegenstand := .herabsetzungEntlohnung, ja := 51, nein := 49, form := .andere } = some .ausgeschlossen ∧
    beschlossen49 { musterBeschluss49 with weg := .geschaeftsfuehrer } = some .ausgeschlossen ∧
    beschlossen49 { musterBeschluss49 with vertragKnuepftAnWeitere := true } = some .offen ∧
    beschlossen49 { musterBeschluss49 with eingriff := .leistungsvermehrung, betroffene := 2, zustimmendeBetroffene := 1 } = some .ausgeschlossen ∧
    beschlossen49 { musterBeschluss49 with eingriff := .leistungsvermehrung, betroffene := 2, zustimmendeBetroffene := 2 } = some .nichtGeregelt ∧
    beschlossen49 { musterBeschluss49 with betroffene := 6 } = none := by decide

/-! ## Sätze zu § 51 -/

/-- § 51 Abs 1 Satz 1: Zwei von drei Geschäftsführern: nach dem Wortlaut `offen`, nach RS0108944 `ausgeschlossen`; alle drei ‚nicht geregelt‘; unmögliche Zahlen `none`. -/
theorem anmeldung51_beispiele :
    anmeldung51 .wortlaut 3 2 = some .offen ∧ anmeldung51 .rechtsprechung 3 2 = some .ausgeschlossen ∧
    anmeldung51 .wortlaut 3 3 = some .nichtGeregelt ∧ anmeldung51 .rechtsprechung 3 3 = some .nichtGeregelt ∧
    anmeldung51 .rechtsprechung 0 0 = none ∧ anmeldung51 .wortlaut 2 3 = none := by decide

/-- **Abgleich mit `Anmeldung9` (§ 9 Abs 1, für alle Zahlen):** In der Sicht der Rechtsprechung (RS0108944) geht die Anmeldung der Abänderung aus wie die der Gesellschaft nach § 9 Abs 1; nach dem Wortlaut weicht § 51 ab, weil ihm das ‚nur‘ des § 9 fehlt. -/
theorem anmeldung51_wie_9 (n u : Nat) (h0 : 0 < n) (hu : u ≤ n) :
    anmeldung51 .rechtsprechung n u = some (Anmeldung9.eintragungAufGrundDerAnmeldung9 n u) := by
  unfold anmeldung51 Anmeldung9.eintragungAufGrundDerAnmeldung9
  by_cases hn : u = n
  · subst hn; simp; omega
  · have : ¬ n ≤ u := by omega
    simp [hn, this]; omega

/-- Abweichung § 51 Wortlaut gegen § 9 Abs 1: zwei von drei Geschäftsführern. -/
theorem anmeldung51_abweichung_9 :
    anmeldung51 .wortlaut 3 2 = some .offen ∧ Anmeldung9.eintragungAufGrundDerAnmeldung9 3 2 = .ausgeschlossen := by decide

/-- RS0117477: Firmenänderung im Konkurs nur durch den Masseverwalter; sonst die Geschäftsführer. -/
theorem anmelder51_beispiele :
    anmelder51 .rechtsprechung true .masseverwalter = .besteht ∧ anmelder51 .rechtsprechung true .geschaeftsfuehrer = .ausgeschlossen ∧
    anmelder51 .rechtsprechung false .geschaeftsfuehrer = .besteht ∧ anmelder51 .rechtsprechung false .masseverwalter = .nichtGeregelt ∧
    anmelder51 .wortlaut true .geschaeftsfuehrer = .besteht ∧ anmelder51 .wortlaut true .masseverwalter = .nichtGeregelt := by decide

/-- § 51 Abs 1 Satz 2 und 3: Jede Beilage fehlt für sich; bei völliger Neufassung nach RS0126529 nicht Wortlaut und Bescheinigung, wohl aber der Beschluss. -/
theorem beilagen51_beispiele :
    fehlendeBeilagen51 .wortlaut ⟨true, true, true, true, false⟩ = [] ∧
    fehlendeBeilagen51 .wortlaut ⟨false, true, true, true, false⟩ = [.beurkundeterBeschluss] ∧
    fehlendeBeilagen51 .wortlaut ⟨true, false, true, true, false⟩ = [.nachweisDesZustandekommens] ∧
    fehlendeBeilagen51 .wortlaut ⟨true, true, false, true, false⟩ = [.vollstaendigerWortlaut] ∧
    fehlendeBeilagen51 .wortlaut ⟨true, true, true, false, false⟩ = [.notarbescheinigung] ∧
    fehlendeBeilagen51 .wortlaut ⟨true, true, false, false, true⟩ = [.vollstaendigerWortlaut, .notarbescheinigung] ∧
    fehlendeBeilagen51 .rechtsprechung ⟨true, true, false, false, true⟩ = [] ∧
    fehlendeBeilagen51 .rechtsprechung ⟨false, true, false, false, true⟩ = [.beurkundeterBeschluss] ∧
    fehlendeBeilagen51 .rechtsprechung ⟨true, true, false, true, false⟩ = [.vollstaendigerWortlaut] := by decide

/-- § 51 Abs 2 mit § 11: Geänderte Firma und Sitz, eingetragen nur die Firma: es fehlt der Sitz. -/
theorem angaben51_beispiele :
    fehlendeAngaben51 [.firma, .sitz] [.firma] = [.sitz] ∧ fehlendeAngaben51 [.firma] [.firma, .sitz] = [] ∧
    fehlendeAngaben51 [.stammkapital] [] = [.stammkapital] := by decide

/-- **Abweichung von § 12 (`Anmeldung9.veroeffentlichung12`):** Bei der Gründung ist die Bekanntmachung im Amtsblatt zur Wiener Zeitung ausgeschlossen, bei der Abänderung nach § 51 Abs 2 erforderlich; die Veröffentlichung nach § 10 UGB in beiden; entfällt nach Abs 3, wenn nichts Verlautbartes geändert wird. -/
theorem veroeffentlichung51_abweichung_12 :
    veroeffentlichung51 true .amtsblattZurWienerZeitung = .besteht ∧
    Anmeldung9.veroeffentlichung12 .amtsblattZurWienerZeitung = .ausgeschlossen ∧
    veroeffentlichung51 true .nachParagraph10UGB = Anmeldung9.veroeffentlichung12 .nachParagraph10UGB ∧
    veroeffentlichung51 false .nachParagraph10UGB = .ausgeschlossen ∧
    veroeffentlichung51 false .amtsblattZurWienerZeitung = .ausgeschlossen := by decide

/-- § 51 Abs 2 und 3 mit § 12 Satz 2: Fehlt die geänderte Bestimmung über die Bekanntmachungen in der Veröffentlichung, fehlt sie; entfällt die Veröffentlichung, fehlt nichts. -/
theorem bestimmungen51_beispiele :
    fehlendeBestimmungen51 true ⟨true, false, false, false⟩ = [.artDerBekanntmachungen] ∧
    fehlendeBestimmungen51 false ⟨true, false, false, false⟩ = [] ∧
    fehlendeBestimmungen51 true ⟨false, false, true, false⟩ = [.bestimmungenNachParagraph6Abs4] := by decide

/-- **§ 50 Abs 4, unmögliche Eingabe:** Ein Eingriff ohne einen einzigen Betroffenen gibt `none` (nach dem Review; vorher zählte er als ‚alle Betroffenen stimmen zu‘). Ohne Eingriff bleibt es ‚nicht geregelt‘. -/
theorem zustimmung50_ohne_betroffene :
    zustimmungNach50 .wortlaut .rechteverkuerzung 5 3 0 0 = none ∧
    zustimmungNach50 .rechtsprechung .nachschusspflicht 5 5 0 0 = none ∧
    zustimmung50 .schiedsklausel 5 5 0 0 = none ∧
    zustimmungNach50 .wortlaut .keiner 5 3 0 0 = some .nichtGeregelt ∧
    zustimmungNach50 .wortlaut .rechteverkuerzung 5 3 1 1 = some .nichtGeregelt := by decide

end AustrianLawLean.GmbHG.Vertragsaenderung49
