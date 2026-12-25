import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Fristende an einem freien Tag: eine Regel für alle Module (Art 5 EuFrÜb, § 903 Satz 3 ABGB, § 33 Abs 2 AVG), Fristfunktion: Handlung, Zeitablauf, rückwärts

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Europäisches Übereinkommen über die Berechnung von Fristen
(EuFrÜb, BGBl. Nr. 254/1983, Gesetzesnummer 10000765): Art 1 (`NOR12010622`), Art 5 (`NOR12010626`), Art 11 (`NOR12010632`),
Erklärung und Notifikation Österreichs (`NOR40232557`). ABGB § 903 (`NOR12018627`). AVG § 33 (`NOR40254631`). ZPO § 126
(`NOR40138482`). ARG § 7 (`NOR40213419`). Dieses Modul ersetzt die Rechnungen, die jedes Modul bisher für sich hatte; es steht in
`Grundlagen`, weil die Frage (»Wohin rückt ein Fristende auf einem Samstag?«) in Zivil-, Handels- und Verwaltungsrecht dieselbe ist
(Paket G, Issues #835 und #832, Review `reviews/2026-12-11-pr831-tng-fristlage.md`).

Zitate:
* **Art 5 EuFrÜb:** „Samstage, Sonntage und gesetzliche Feiertage werden bei der Berechnung einer Frist mitgezählt. Fällt jedoch der
  dies ad quem einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, auf einen Samstag, Sonntag, gesetzlichen Feiertag oder
  einen Tag, der wie ein gesetzlicher Feiertag behandelt wird, so wird die Frist dahin verlängert, daß sie den nächstfolgenden
  Werktag einschließt.“
* **Art 1 Abs 1 EuFrÜb:** „Dieses Übereinkommen ist auf die Berechnung von Fristen auf dem Gebiet des Zivil-, Handels- und
  Verwaltungsrechts einschließlich des diese Gebiete betreffenden Verfahrensrechts anzuwenden, soweit diese Fristen festgesetzt
  worden sind a) durch Gesetz, von einem Gericht oder einer Verwaltungsbehörde“ (weiter b) Schiedsorgan, c) Parteien, wenn die
  Berechnungsart nicht vereinbart ist); „Das Übereinkommen ist jedoch nicht auf Fristen anzuwenden, die zurückberechnet werden.“
* **Art 11 EuFrÜb:** „Jede Vertragspartei hat bei der Hinterlegung ihrer Ratifikations-, Annahme- oder Beitrittsurkunde durch eine an
  den Generalsekretär des Europarats gerichtete Notifikation anzugeben, welche Tage in ihrem Hoheitsgebiet oder in einem Teil
  desselben gesetzliche Feiertage sind oder im Sinn des Artikels 5 wie solche behandelt werden. Jede Änderung bezüglich der in
  dieser Notifikation enthaltenen Angaben ist dem Generalsekretär des Europarats gleichfalls zu notifizieren.“
* **Erklärung Österreichs nach Art 1 Abs 2** (`NOR40232557`): „Die Anwendung des Artikels 3 Absatz 1 und des Artikels 5 auf Fristen in
  Angelegenheiten – der Wahlen zu den allgemeinen Vertretungskörpern und den gesetzlichen beruflichen Interessenvertretungen, und –
  der Volksabstimmungen und Volksbegehren wird ausgeschlossen.“ Dort steht auch die Notifikation: „Anläßlich der Hinterlegung der
  Ratifikationsurkunde wurden gemäß Art. 11 folgende Feiertage notifiziert: 1. Jänner 6. Jänner Karfreitag Ostermontag 1. Mai Christi
  Himmelfahrt Pfingstmontag Fronleichnam 15. August 26. Oktober 1. November 8. Dezember 25. Dezember 26. Dezember“.
* **§ 903 Satz 3 ABGB:** „Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag auf einen Sonntag oder
  anerkannten Feiertag, so tritt an dessen Stelle, vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag.“
* **§ 33 Abs 2 AVG:** „Fällt das Ende einer Frist auf einen Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember, so
  ist der nächste Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag der Frist anzusehen.“
* **§ 126 Abs 2 ZPO:** „Fällt das Ende einer Frist auf einen Samstag, Sonntag, Feiertag oder Karfreitag, so ist der nächste Tag, der
  nicht einer der vorgenannten Tage ist, als letzter Tag der Frist anzusehen.“
* **§ 7 Abs 2 ARG:** „Feiertage im Sinne dieses Bundesgesetzes sind: 1. Jänner (Neujahr), 6. Jänner (Heilige Drei Könige), Ostermontag,
  1. Mai (Staatsfeiertag), Christi Himmelfahrt, Pfingstmontag, Fronleichnam, 15. August (Mariä Himmelfahrt), 26. Oktober
  (Nationalfeiertag), 1. November (Allerheiligen), 8. Dezember (Mariä Empfängnis), 25. Dezember (Weihnachten), 26. Dezember
  (Stephanstag).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026 (`ris.py judikatur "Eur Fristenübk Art5"`, `"Eur Fristenübk Art1"`, `"Eur Fristenübk Art4"` und die Volltextsuche „Fristenübk“) und am 17./18. 12. 2026
(Volltextsuchen „EuFrÜb“, „Fristenübereinkommens“, „§ 903 dritter Satz ABGB“, „Verjährungsfrist Samstag“; Bericht `reviews/2026-12-18-fristende-verjaehrung-recherche.md`); alle Rechtssätze
und die unten genannten Entscheidungstexte im RIS selbst gelesen. **Für die Verjährungsfrist des ABGB und für materiellrechtliche Fristen, vor deren Ablauf eine Handlung (Klage,
Zugang einer Erklärung, Zahlung) vorzunehmen ist, gibt es ständige Rechtsprechung: Ein Fristende an einem Sonntag oder gesetzlichen Feiertag rückt auf den nächsten Werktag, nach
§ 903 Satz 3 ABGB (ausdehnend auch auf Verjährungsfristen) und nach Art 5 EuFrÜb.** Die frühere Aussage dieses Moduls, eine solche Entscheidung habe sich nicht gefunden, war überholt
(sie hatte 1 Ob 55/13i und die Linie seit 2 Ob 15/65 nicht gefunden).

* **OGH RS0017550** (`ECLI:AT:OGH0002:1965:RS0017550`, 2 Ob 15/65 bis 1 Ob 37/93; Norm ABGB § 903): »Die Bestimmung des § 903 letzter Satz ABGB ist ausdehnend auch auf
  Verjährungsfristen anzuwenden (abweichend von 3 Ob 348/58 = JBl 1959,101 = VersR 1960,115)«.
* **OGH 1 Ob 55/13i** (11. 4. 2013, Dokumentnummer `JJT_20130411_OGH0002_0010OB00055_13I0000_000`), Punkt 4, zur dreijährigen Verjährung des § 1489 ABGB (Ende am Sonntag, 19. 8. 2012,
  Klage am Montag, 20. 8. 2012: rechtzeitig): »Die Verjährungsfristen des bürgerlichen Rechts sind materiell-rechtliche Fristen.« Weiter: »Für alle materiell-rechtlichen Fristen des
  Privatrechts gilt nach § 903 dritter Satz ABGB, der also auch auf Verjährungsfristen Anwendung findet (4 Ob 546/92; 1 Ob 37/93, jeweils mwN), und Art 5 des Europäischen Übereinkommens
  über die Berechnung von Fristen, BGBl 1983/254 (EuFrÜb), das innerstaatlich unmittelbar wirksam ist, eine Ablaufhemmung.« Und: »Demnach wird eine Frist, vor deren Ablauf eine Handlung
  vorzunehmen ist und deren letzter Tag unter anderem auf einen Sonntag fällt, dahin verlängert, dass sie den nächstfolgenden Werktag einschließt«.
* **OGH 7 Ob 157/07z** (26. 9. 2007, `JJT_20070926_OGH0002_0070OB00157_07Z0000_000`): »Die Vorinstanzen haben nämlich übersehen, dass (ebenso wie nach § 126 Abs 2 ZPO
  im Bereich der verfahrensrechtlichen Fristen) auch für alle materiell-rechtlichen Fristen des Privatrechts nach § 903 Satz 3 ABGB und Art 5 des Europäischen Übereinkommens über die
  Berechnung von Fristen, BGBl 1983/254 (EuFrÜb), das innerstaatlich unmittelbar wirksam ist (Bollenberger in KBB² § 902 Rz 1) eine Ablaufhemmung gilt«; die Frist »deren letzter Tag auf
  einen Samstag, Sonntag gesetzlichen Feiertag oder einen Tag fällt, der wie ein gesetzlicher Feiertag behandelt wird«, werde »dahin verlängert, dass sie den nächstfolgenden Werktag
  einschließt«. Der entschiedene Fall betraf eine befristete einstweilige Verfügung (§ 382b Abs 4 EO) und ein Ende an einem Sonntag; den Samstag nennt der OGH im Grundsatz. Die Entscheidung
  steht als Beisatz bei zwei der unten genannten Rechtssätze.
* **OGH 1 Ob 41/99g** (27. 4. 1999, `JJT_19990427_OGH0002_0010OB00041_99G0000_000`), Verjährung (AHG) endet am Samstag, 28. 3. 1998 (damals Hemmungsgesetz BGBl Nr 37/1961): »Der 28. März 1998
  war aber ein Samstag, sodaß die Verjährungsfrist nicht schon an diesem Tag, sondern erst am nächstfolgenden Werktag, nämlich am Montag, dem 30. März 1998, ablaufen konnte«. Ältere
  Entscheidungen (7 Ob 596/87, 4 Ob 546/92, 1 Ob 37/93) tragen dieselbe Linie; RS0017546 (3 Ob 348/58) ist die überholte Gegenansicht (siehe `GlBG.Fristen`).
* **OLG Wien 16 R 83/24d** (30. 1. 2025, `JJT_20250130_OLG0009_01600R00083_24D0000_000`), Verjährung nach § 1489 ABGB, Ende am Samstag, 19. 3. 2022 (nach Aufhebung des Hemmungsgesetzes):
  »Fällt der letzte Tag der Frist (auch einer Verjährungsfrist: vgl RS0017550) auf einen Samstag, Sonntag oder anerkannten Feiertag so tritt gemäß § 903 3. Satz ABGB an dessen Stelle der
  nächstfolgende Werktag«, hier der 21. 3. 2022. Zweitinstanzlich; sie nennt den Samstag unter § 903, dessen Wortlaut ihn nicht nennt, und Art 5 nicht. **OLG Wien 8 Rs 110/25t** (27. 11. 2025,
  `JJT_20251127_OLG0009_0080RS00110_25T0000_000`, FamZeitbG, Ende am Samstag, 14. 10. 2023): Das EuFrÜb sei »unmittelbar innerstaatlich anzuwendendes Recht«, Art 5 Satz 2 verlängere die Frist auf den Montag.
  Eine **Entscheidung des OGH zum Samstag-Ende einer Verjährung nach 2012** fand sich nicht: Die Linie ruht auf 7 Ob 157/07z (Grundsatz mit Samstag), 1 Ob 55/13i (Sonntag, Art 5 neben § 903),
  8 Rs 110/25t (Samstag, Art 5) und 16 R 83/24d (Samstag, Verjährung). Das ist eine Annahme des Modells, nicht `offen`.
* **Erklärungen, Zahlungen, Zugang:** **OGH RS0017541** (`ECLI:AT:OGH0002:1933:RS0017541`, 1 Ob 783/33 bis 9 ObA 44/08y): »Fällt der für die Abgabe einer Erklärung bestimmte letzte Tag auf einen
  Sonntag oder Feiertag, so tritt an dessen Stelle der nächstfolgende Werktag.« **OGH RS0017537** (`ECLI:AT:OGH0002:1992:RS0017537`, 4 Ob 546/92 bis 9 ObA 149/15z): »§ 903 Satz 3 ABGB (in Verbindung mit Fristenablauf -
  HemmungsG BGBl 1961/37) bezieht sich gleichermaßen auf Erklärungsfristen und Erklärungstermine (materiellrechtlicher Art).« **OGH RS0122645** (`ECLI:AT:OGH0002:2007:RS0122645`, 7 Ob 157/07z, 6 Ob 277/07i,
  10 ObS 160/20g): »Zwar müssen Erklärungen innerhalb materiell-rechtlicher Fristen zugehen, sodass die Absendung im Gegensatz zu prozessualen Fristen nicht genügt.« Die Verschiebung ändert nur
  den letzten Tag; die Erklärung muss an ihm zugehen. Für eine Zahlung bis zu einem Termin: OLG Wien 15 R 157/24d (11. 2. 2025), Ende am Sonntag, 28. 2. 2021: Es »trat gemäß § 903 Satz 3 ABGB an die Stelle
  dieses für die Leistung bestimmten letzten Tages der nächstfolgende Werktag«.
* **Abbedingung und gesetzliche Abweichung** (`Regel.keine`): **OGH RS0017527** (`ECLI:AT:OGH0002:1992:RS0017527`, 4 Ob 546/92): »Daß eine von § 903 letzter Satz ABGB abweichende Parteiendisposition
  schon aus jeder datumsmäßigen Fixierung eines Endtermins herausgelesen werden könnte […] trifft so allgemein nicht zu. Allerdings sind auch konkludente gegenteilige Parteiendisposition
  möglich, welche nach der Art der jeweiligen rechtsgeschäftlichen Terminisierung an Hand der konkreten Umstände des Einzelfalles beurteilt werden müssen.« **OGH RS0028167** (`ECLI:AT:OGH0002:1975:RS0028167`, 4 Ob 18/75, 4 Ob 26/75,
  10 ObS 184/21p): »Nicht nur gegenteilige Vereinbarung, sondern auch das Gesetz - so die klare Absicht des Gesetzgebers der §§ 20, 40 AngG - kann etwas von der Bestimmung des § 903 Satz 3 ABGB Abweichendes bestimmen.«
  Eine datumsmäßig festgelegte Frist ist also **nicht ohne Weiteres abbedungen**; die Wahl von `Regel.keine` ist Auslegung im Einzelfall und Sache des Aufrufers. Zur Abweichung durch Gesetz sagt OLG Wien
  8 Rs 110/25t (zweitinstanzlich): »Das EuFrÜb derogiert gesetzliche Abweichungen und verdrängt damit regelungsgleiche Vorschriften«; das steht in Spannung zu RS0028167 (siehe „Spannungen“).
* **Reine Zeitablauf-Fristen:** Der Erläuternde Bericht zum Übereinkommen (ETS 76, Nr 30) nennt als Anwendungsfall die Handlung vor Ablauf (Klage zur Unterbrechung der Verjährung, Rechtsmittel, Zahlung von Steuern) und schließt Bestimmungen aus,
  die nur an den Zeitablauf Rechtsfolgen knüpfen; das trägt die Einordnung als Auslegungshilfe, der Bericht ist nicht verbindlich. Von der Rechtsprechung reicht weniger weit: **OGH 10 ObS 160/20g** (26. 2. 2021, Rn 17 f) wendet das Übereinkommen
  nicht auf eine Altersstufe an (Vollendung des 18. Lebensmonats; Punkt 8 des Berichts: keine ‚Frist‘ im Sinn der Konvention), und **OLG Wien 33 R 165/25i** (22. 1. 2026, zweitinstanzlich; Benutzungsschonfrist des Markenrechts, Punkt 3): »keine Frist im Sinne des Europäische Übereinkommens zur Fristenberechnung«,
  »innerhalb derer ein prozessualer oder materiell-rechtlicher Schritt vorzunehmen wäre«, sondern eine Zeitdauer). Eine Entscheidung, die Sperr-, Warte- oder Kündigungsfristen ausdrücklich als bloßen Zeitablauf von Art 5 ausnimmt, fand sich nicht: Diese Einordnung ist eine Folgerung aus Art 5 („vor deren Ablauf eine Handlung vorzunehmen ist“) und dem Bericht, also eine Annahme des Modells, die der Aufrufer mit der Wahl der Fristfunktion trifft.
  Das Modell rechnet solche Fristen mit `Fristfunktion.zeitablauf` ohne Verschiebung.
* **Zurückberechnete Fristen:** **OGH RS0116194** (`ECLI:AT:OGH0002:2001:RS0116194`, 5 Ob 137/01k): »Art 1 Abs 1 letzter Satz Eur Fristenübk nimmt ausdrücklich vom Anwendungsbereich des Eur Fristenübk jene Fristen aus, die
  zurückberechnet werden. Das bedeutet, dass für rückzurechnende materiellrechtliche Fristen des Privatrechts die Zivilkomputationsregeln der §§ 902 bis 904 ABGB gelten.« **OGH 10 ObS 90/20p** (1. 9. 2020,
  `JJT_20200901_OGH0002_010OBS00090_20P0000_000`, Rn 17 f, 25): § 903 Satz 3 normiere »eine Ablaufhemmung für materiell-rechtliche (vorwärtsberechnete) Fristen des Privatrechts«; bei der rückgerechneten Frist des
  § 5a Abs 2 KBGG sei »eine andere Interessenslage gegeben«. Ob § 903 Satz 3 spiegelbildlich anzuwenden ist (der vorangehende Werktag, so die Vorinstanzen und die überwiegende Lehre), ließ der OGH offen (Rn 25); Kolmasch
  (Zak 2014/452, nach den Zitaten der Entscheidung, nicht gelesen) lässt den freien Tag weder verlängernd noch verkürzend wirken. Das Modell hat dafür beide Lesarten: das rechnerische Ende und den vorangehenden Werktag,
  nie den **nächsten** Werktag (`Fristfunktion.rueckwaerts`; das ist die Konstruktion des Modells, belegt durch 10 ObS 90/20p und Art 1 Abs 1 letzter Satz, nicht durch einen Satz). Beim **Samstag** sind beide Lesarten gleich (§ 903 Satz 3 nennt den Samstag nicht; ohne Wirkung des freien Tages bleibt er auch): Das Ende bleibt dann der Samstag (`Ende.am`, `samstag_rueckwaerts`).
* **OGH RS0060996** (`ECLI:AT:OGH0002:1991:RS0060996`, 5 Ob 100/90 bis 5 Ob 135/18s; Normen GBG § 81 Abs 2, § 123 Abs 1, Eur Fristenübk Art 1 und Art 5): »Samstage, Sonntage und gesetzliche Feiertage werden zwar grundsätzlich bei der Berechnung der Frist mitgezählt. Fällt
  aber der letzte Tag einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, auf einen solchen Tag, so wird die Frist dahin verlängert,
  dass sie den nächstfolgenden Werktag einschließt.« Der Rechtssatz steht bei Normen des GBG (Rechtsmittelfrist im Grundbuchsverfahren).
* **OGH 6 Ob 138/18i** (31. 8. 2018, Rekursfrist nach dem AußStrG; Dokumentnummer `JJT_20180831_OGH0002_0060OB00138_18I0000_000`): Der OGH rechnet das Fristende zuerst nach § 126 Abs 2 ZPO (Christi Himmelfahrt, Donnerstag, 10. 5. 2018; Frist endet am Freitag) und fährt fort: »Nichts anderes ergibt eine Berechnung gemäß Art 5 des – unmittelbar anwendbaren ([…]), auch zivilverfahrensrechtliche Fristen
  erfassenden ([…]) – Europäischen Übereinkommens über die Berechnung von Fristen (BGBl 1983/254) iVm dessen Anlage 1, die Christi
  Himmelfahrt als einen von der Republik Österreich notifizierten Feiertag ausweist. Daher muss auf die allfällige Verdrängung
  regelungsgleicher nationaler Vorschriften durch das Übereinkommen (dies offen lassend 3 Ob 40/99z mwN) nicht eingegangen werden.« Die
  Klammern geben Literatur wieder (Aichberger-Beig, Bollenberger; nicht gelesen). Eine eigene Aussage des Gerichts zu Samstag, Sonntag oder
  Verjährung steht nicht darin.
* **OGH 3 Ob 40/99z** (24. 2. 1999, Berufungsfrist nach der ZPO bei Zustellung in den Sommergerichtsferien; `JJT_19990224_OGH0002_0030OB00040_99Z0000_000`): prüft Art 2 bis 4 des Übereinkommens (Fristbeginn, Fristende bei Wochenfristen) und sagt: »Es kann daher diesbezüglich offen bleiben, ob das
  Übereinkommen auch regelungsgleiche Vorschriften verdrängt«. Zu Art 5 steht dort nichts.
* **OGH 5 Ob 147/98y** (9. 6. 1998, Präklusivfrist des § 16 Abs 8 MRG; `JJT_19980609_OGH0002_0050OB00147_98Y0000_000`): Das Übereinkommen sei »insbesondere auf dem Gebiet des Zivilrechtes für die Berechnung von Fristen anzuwenden ist (Art 1 Abs 1), und zwar unmittelbar, unter Verdrängung entgegenstehender oder regelungsgleicher Vorschriften des innerstaatlichen Rechts«; die dreijährige Frist (der Anspruch „verjährt“ nach der
  Formulierung des Gerichts) ende nach Art 3 Abs 1 und Art 4 Abs 2 erst am Tag der gleichen Zahl im letzten Jahr. Das ist eine Entscheidung zu einer
  materiellrechtlichen Frist des Zivilrechts, aber zu Art 3 und 4, nicht zu Art 5: Das Ende (1. 3. 1997) war ein Samstag, das Gericht
  verschiebt es nicht, weil es nur darauf ankam, dass die Frist am 1. 3. 1997 noch nicht abgelaufen war; es sagt, § 902 Abs 2 und § 903 ABGB
  hätten zum selben Ergebnis geführt. Das spricht weder für noch gegen eine Verschiebung nach Art 5.
* **VwGH 14. 12. 1995, 95/18/0786** (`JWT_1995180786_19951214X00`): Bei einer materiell rechtlichen Frist komme »nicht die nur für
  verfahrensrechtliche Fristen geltende Bestimmung des § 33 Abs. 2 AVG, wohl aber Art. 5 des Europäischen Übereinkommens über die Berechnung
  von Fristen samt Erklärung der Republik Österreich« zur Anwendung. **OGH 1 Ob 9/03k** (25. 3. 2003, `JJT_20030325_OGH0002_0010OB00009_03K0000_000`,
  Punkt 4. 4.) folgt dem für die Verwaltungsrechtsfrist des § 6 Abs 3 AufG und nennt die Frage im bürgerlichen Recht bei der Fristrückrechnung
  „strittig“.
* **OGH RS0124840** (`ECLI:AT:OGH0002:2009:RS0124840`, 6 Ob 70/09a, 2 Ob 121/11z, 10 Ob 43/17x; Normen Art 1 Abs 1 lit c, Art 3 Abs 1, Art 4 Abs 2):
  Bei befristeten Mietverhältnissen besteht eine von Art 2 bis 4 abweichende, §§ 902 f ABGB entsprechende Übung (Monats- und Jahresfristen laufen bis
  zum Monatsletzten, 24:00 Uhr). Sie betrifft Fristbeginn und Fristlänge (Art 2 bis 4), nicht Art 5; das Modell rechnet das Ende nach dem Kalender wie die Quellen.
* **Rechtsprechung zu § 903 Satz 3 ABGB** (RS0017550, RS0017537, RS0017546, 4 Ob 546/92): siehe `ABGB.VerjaehrungHemmung` und `GlBG.Fristen`.

## Anwendung (Wortlaut und Rechtsprechung)

Art 1 Abs 1 nennt Fristen des „Zivil-, Handels- und Verwaltungsrechts“ und Fristen, die „durch Gesetz“ festgesetzt sind; Österreichs Erklärung
schließt nur Wahlen, Volksabstimmungen und Volksbegehren aus. Art 5 gilt für eine Frist, „vor deren Ablauf eine Handlung vorzunehmen ist“: das
trifft die Klage vor Ablauf der Verjährung, den Zugang einer Erklärung (Rücktritt, Kündigung, Widerspruch, Mahnung) und eine Zahlung oder Leistung bis zu einem Termin. Der OGH wendet auf diese Fristen
§ 903 Satz 3 ABGB und Art 5 an (1 Ob 55/13i, 7 Ob 157/07z, RS0017550; siehe „Rechtsprechung“). Darum ist im Zivilrecht die Voreinstellung der Modulregel
`Regel.zivilrecht` gleich `Regel.art5` und die Voreinstellung der Fristfunktion `Fristfunktion.zivilrecht`. **Ein Fristende auf einem Sonntag oder Feiertag ist bei Verjährungs-, Erklärungs- und
Zahlungsfristen nicht mehr als Lesart zu führen**; für den Samstag ist `art5` die Rechtsprechungslinie (Annahme, siehe „Rechtsprechung“). Wer § 903 Satz 3 ABGB nach seinem Wortlaut (nur Sonntag und
anerkannter Feiertag) oder § 33 Abs 2 AVG rechnen will, wählt die Regel ausdrücklich; die Sätze unten zeigen, wo sie sich unterscheiden. **Drei Fälle rücken nicht oder anders:** Hat der Zeitablauf allein die Rechtsfolge
(Sperre, Mindestdauer, Wartefrist, Laufzeit, Alter), rückt das Ende nicht (`Fristfunktion.zeitablauf`); bei einer zurückberechneten Frist („mindestens … vor“) gilt Art 5 nicht, und das Ende ist offen zwischen
dem rechnerischen Ende und dem **vorangehenden** Werktag (`Fristfunktion.rueckwaerts`), nie der nächste Werktag; bei Abbedingung oder gesetzlicher Abweichung rückt es nicht (`Regel.keine`).

## Spannungen

### Der Samstag verschiebt ein Fristende nach Art 5 des Übereinkommens, § 903 Satz 3 ABGB nennt ihn nicht
**Art:** Unionsrecht

**Wortlaut:** § 903 Satz 3 ABGB: „Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag auf einen Sonntag oder
anerkannten Feiertag, so tritt an dessen Stelle, vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag.“ (`NOR12018627`). Art 5
EuFrÜb: „Fällt jedoch der dies ad quem einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, auf einen Samstag, Sonntag, gesetzlichen
Feiertag oder einen Tag, der wie ein gesetzlicher Feiertag behandelt wird, so wird die Frist dahin verlängert, daß sie den nächstfolgenden
Werktag einschließt.“ (`NOR12010626`)

**Rechtsprechung:** OGH 7 Ob 157/07z (siehe oben): § 903 Satz 3 ABGB und Art 5 EuFrÜb nebeneinander, mit dem Samstag im Grundsatz; OGH 1 Ob 55/13i (Sonntag, beide Grundlagen); OLG Wien 8 Rs 110/25t (Samstag,
Art 5 Satz 2, Montag; die Beklagte hatte sich auf den Wortlaut des § 903 berufen) und OLG Wien 16 R 83/24d (Verjährung, Samstag, Ergebnis Montag, begründet mit § 903 allein). Im Grundbuchsverfahren wendet der OGH Art 5 an (RS0060996).
OGH 5 Ob 147/98y: das Übereinkommen gelte im Zivilrecht ‚unmittelbar, unter Verdrängung entgegenstehender oder regelungsgleicher Vorschriften des innerstaatlichen Rechts‘ (dort Art 3 und 4); OGH 3 Ob 40/99z und 6 Ob 138/18i lassen die Verdrängung
offen (6 Ob 138/18i: Art 5 liefert dort dasselbe Ergebnis wie § 126 Abs 2 ZPO); VwGH 95/18/0786 wendet Art 5 auf eine materiellrechtliche Frist des Verwaltungsrechts an. Das Fristenablauf-Hemmungsgesetz BGBl. Nr. 37/1961, das den Samstag und den Karfreitag erfasste, ist seit
31. 12. 2011 aufgehoben (BGBl. I Nr. 100/2011 Art 8 Abs 1 Z 2 und Abs 2 Z 2); RS0017537 stützt sich für den Samstag noch auf dieses Gesetz. Eine **OGH-Entscheidung, die den Samstag-Fall einer Verjährung nach 2012 ausdrücklich unter Art 5
verschiebt, fand sich nicht**; eine, die ihn verneint, ebenfalls nicht.

**Modell:** Die Regel `Regel.art5` schiebt ein Ende auf einem Samstag auf den nächsten Werktag, `Regel.abgb903` nicht
(`samstag_regeln_unterscheiden`); die Voreinstellung des Zivilrechts ist `Regel.art5` (Rechtsprechungslinie und Wortlaut von Art 1 und Art 5, siehe oben). Das Risiko, dass der OGH Art 5 für den Samstag-Fall einer Verjährung nicht anwendet,
ist klein, aber nicht ausgeschlossen: Es bleibt eine Annahme des Modells, die hier steht und keine `offen`-Wertung ist.

### Eine gesetzliche Abweichung von § 903 Satz 3 und die Verdrängung durch das Übereinkommen
**Art:** Gerichte

**Wortlaut:** § 903 Satz 3 ABGB: „[…] so tritt an dessen Stelle, vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag.“ (`NOR12018627`). Art 1 Abs 1 lit c EuFrÜb (`NOR12010622`): das Übereinkommen gilt für Fristen, die „von den Parteien“ festgesetzt sind, „wenn die Berechnungsart von ihnen nicht ausdrücklich oder stillschweigend vereinbart worden ist“.

**Rechtsprechung:** OGH RS0028167 (`ECLI:AT:OGH0002:1975:RS0028167`, 4 Ob 18/75, 4 Ob 26/75, 10 ObS 184/21p): »Nicht nur gegenteilige Vereinbarung, sondern auch das Gesetz - so die klare Absicht des Gesetzgebers der §§ 20, 40 AngG - kann etwas von der Bestimmung des § 903 Satz 3 ABGB Abweichendes bestimmen.«
Dagegen OLG Wien 8 Rs 110/25t (zweitinstanzlich, 27. 11. 2025): »Das EuFrÜb derogiert gesetzliche Abweichungen und verdrängt damit regelungsgleiche Vorschriften«. Eine Entscheidung, die beides zusammenführt (eine gesetzliche Abweichung von § 903 Satz 3, die auch die Verschiebung nach Art 5 ausschließt), fand sich nicht.

**Modell:** `Regel.keine` führt die Abweichung durch Vereinbarung (Art 1 Abs 1 lit c, RS0017527) und die durch Gesetz (RS0028167) als eine Regel ohne Verschiebung; ob eine bestimmte gesetzliche Abweichung neben Art 5 besteht, entscheidet der Aufrufer (Auslegung im Einzelfall); die Grundlage setzt nicht `Regel.keine` ein, wo das Gesetz schweigt.

### Der Karfreitag ist notifiziert, aber seit 2019 kein Feiertag nach dem ARG
**Art:** Novelle

**Wortlaut:** Notifikation Österreichs nach Art 11 EuFrÜb (`NOR40232557`): „folgende Feiertage notifiziert: 1. Jänner 6. Jänner Karfreitag
Ostermontag […]“. § 7 Abs 2 ARG zählt den Karfreitag nicht auf; die frühere Regel des Abs 3 ist durch BGBl. I Nr. 22/2019 Art 1 Z 2 aufgehoben
(Anmerkung im RIS, siehe `ARG.Feiertage`).

**Rechtsprechung:** keine zum Karfreitag als »wie ein gesetzlicher Feiertag behandelter Tag« nach Art 5. Das RIS-Dokument zur Notifikation nennt
keine Änderung der Angaben (Art 11 Satz 2 verlangt, jede Änderung zu notifizieren); ob eine Änderung notifiziert wurde, ist dem RIS-Text nicht zu
entnehmen. Ob die Notifikation für den Karfreitag weiter gilt, ist **offen** (Issue #832).

**Modell:** `Fristkalender.karfreitagNotifiziert` ist eine `Wertung` mit der Voreinstellung `offen`. Ein Fristende, das auf einen Karfreitag
fällt, ist bei `Regel.art5` dann `Ende.offen` (frühestens der Karfreitag selbst, spätestens der Werktag nach Ostermontag), sonst `Ende.am`
(`ende_offen_nur_am_karfreitag`, `karfreitag_ende_beispiele`). Für `Regel.avg33`, `Regel.bao108` und `Regel.zpo126` steht der Karfreitag im Wortlaut und ist nie offen.

## Befunde

* **Sechs Regeln, ein Kalender (`Regel`, `Fristkalender`):** `keine` (keine Verschiebung: Abbedingung oder gesetzliche Abweichung), `abgb903` (Sonntag, anerkannter Feiertag), `art5` (dazu Samstag und der
  notifizierte Karfreitag), `avg33` (Samstag, Sonntag, Feiertag, Karfreitag, seit 1. März 2013 auch der 24. Dezember), `bao108` (§ 108 Abs 3 BAO: wie `avg33`, der 24. Dezember aber ohne Stichtag, `heiligabend_bao108_ohne_stichtag`) und `zpo126` (wie `avg33` ohne 24. Dezember; die
  Regel, die `GlBG.Fristen` schon führte). Die Menge der freien Tage wird nach der Reihe größer
  (`ende_keine_le_abgb903`, `ende_abgb903_le_art5`, `ende_art5_le_avg33`): Kein Fristende rückt unter § 903 Satz 3 weniger weit als ohne Verschiebung, keines unter Art 5 weniger weit als unter § 903 Satz 3, und keines unter
  § 33 Abs 2 AVG weniger weit als unter Art 5.
* **Der 24. Dezember erst seit 1. März 2013 (`heiligabendAvgFreiAb`, `heiligabend_avg33_stichtag`):** § 82 Abs 20 Z 1 AVG setzt § 33 Abs 2 in der
  Fassung BGBl. I Nr. 33/2013 „mit Ablauf des Monats der Kundmachung dieses Bundesgesetzes“ in Kraft (Kundmachung 13. Februar 2013, `NOR40148217`).
  Davor nannte § 33 Abs 2 „Samstag, Sonntag, gesetzlichen Feiertag oder den Karfreitag“ (`NOR12063020`, `NOR40050265`, `NOR40095824`). Maßgebend ist im
  Modell der geprüfte Tag selbst, nicht das Ereignis, das die Frist auslöst: Eine eigene Übergangsregel für laufende Fristen nennt § 82 Abs 20 nicht
  (Annahme). Bis 2012 bleibt ein Fristende am 24. Dezember daher dort. Für Fristen der BAO gilt das nicht: § 108 Abs 3 BAO nennt den 24. Dezember
  schon in der Fassung ab 19. April 1980 (`NOR12043881`), siehe `Regel.bao108`.
* **Fristfunktion (`Fristfunktion.ende`, `fristfunktion_beispiele`):** Der Aufrufer sagt, ob bis zum Ende eine **Handlung** vorzunehmen ist (Verjährung, Klage, Zugang einer Erklärung, Zahlung: das Ende rückt nach der gewählten Regel,
  im Zivilrecht `Regel.zivilrecht`), ob nur der **Zeitablauf** wirkt (das Ende rückt nicht: `zeitablauf_ende`) oder ob die Frist **zurückberechnet** ist („mindestens … vor“: `rueckwaerts`). Rückwärts ist das Ende offen zwischen dem
  rechnerischen Ende und dem **vorangehenden** Werktag; der nächste Werktag ist keine Lesart des Modells (per Konstruktion, `rueckwaerts_spaet` ist nur die ausgewiesene Entfaltung; den Beleg liefern 10 ObS 90/20p und Art 1 Abs 1 letzter Satz EuFrÜb; `rueckwaerts_nie_spaeter`): Wer nach dem rechnerischen Ende handelt, ist verspätet
  (`rueckwaerts_nach_rechnerisch_verspaetet`), wer bis zum vorangehenden Werktag handelt, rechtzeitig (`rueckwaerts_bis_vorangehendem_werktag`). Der vorangehende Werktag liegt nie nach dem rechnerischen Ende, ist monoton und
  idempotent (`vorangehenderWerktag_le`, `vorangehenderWerktag_mono`, `vorangehenderWerktag_idempotent`). Fällt ein Ende auf einen Samstag, stimmen beide Lesarten überein: Es bleibt der Samstag (`samstag_rueckwaerts`).
  Fällt ein Ende auf den Karfreitag, ist es rückwärts nicht offen (kein Feiertag nach dem ARG; Art 5 gilt rückwärts nicht).
* **Samstag, Freitag, Sonntag, Montag (`ende_beispiele_dezember_2026`):** Ein Ende am Freitag, 4. 12. 2026 und am Montag, 7. 12. bleibt in allen
  Regeln; am Samstag, 5. 12. rückt es nur unter `abgb903` nicht (5. 12.), sonst auf Montag, 7. 12.; am Sonntag, 6. 12. rücken es alle auf Montag.
  Der Feiertag Dienstag, 8. 12. rückt in allen Regeln auf den 9. 12.; der 24. 12. 2026 (Donnerstag) nur unter `avg33` (auf Montag, 28. 12.).
* **Karfreitag (`karfreitag_ende_beispiele`, `ende_offen_nur_am_karfreitag`):** Der Karfreitag 2026 ist der 3. April, die Tage danach sind Samstag,
  Sonntag, Ostermontag (Feiertag) und dann Dienstag, 7. April. Bei offener Notifikation ergibt Art 5 für ein Ende am 3. April
  `Ende.offen` (3. April, 7. April); ist sie gegeben, den 7. April, ist sie nicht gegeben, den 3. April. Fällt das Ende nicht auf einen Karfreitag
  (und liegt in den 14 Tagen danach keiner), ändert die Wertung nichts: das Ergebnis ist dann `Ende.am`, also entschieden, auch bei offener
  Notifikation (Feststehend schlägt offen; `ende_ohne_karfreitag_fest`).
* **Verschiebung nie rückwärts, monoton, idempotent (`verschiebeP_nie_frueher`, `ende_frueh_nie_frueher`, `ende_mono`, `ende_idempotent`):**
  Das Fristende liegt nie vor dem rechnerischen Ende; ein späteres rechnerisches Ende führt nie zu einem früheren Fristende (Monotonie in der
  Frist); wer das verschobene Ende noch einmal verschiebt, bleibt dort, wenn der Tag kein freier Tag ist (Idempotenz, mit der Annahme, dass in
  14 Tagen ein Werktag liegt).
* **Offener Ausgang (`ende_monoton`, `ende_exakt`, `rechtzeitig_monoton`, `rechtzeitig_exakt`):** `Ende` hat die Schnittstelle `Verfeinerbar`:
  Entscheidet man die Notifikation des Karfreitags, verfeinert sich das Fristende; es ist offen genau dann, wenn zwei Entscheidungen verschieden
  ausgehen. Dasselbe gilt für die Rechtzeitigkeit (`Ende.rechtzeitig`): Ein Tag bis zum frühesten Ende ist `ja`, einer nach dem spätesten `nein`,
  dazwischen `offen`.
* **Kalender des ARG (`kalender2026_wie_arg`, `ende_kalender2026_eq_argKalender`):** Die Liste `kalender2026` aus `AVG.Fristen` besteht für 2026 und 2027 genau aus den Feiertagen des
  § 7 Abs 2 ARG (`ARG.Feiertage.feiertage`), dem Karfreitag (zwei Tage vor `ARG.Feiertage.osterTag`) und dem 24. Dezember. Für jedes rechnerische Ende in
  den Jahren 2026 und 2027 liefern `kalender2026Mit w` und `argKalender w` (und damit auch `kalender2026` und `argKalender .offen`) unter jeder Regel dasselbe
  Fristende; außerhalb von 2026/2027 enthält `kalender2026` keine gesetzlichen Feiertage mehr, dort ist `argKalender` zu verwenden (`ende_ausserhalb_der_liste`).

**Annahmen:** (1) Zeiten sind ganze Tage; Fristen laufen bis zum Ablauf des Endtags (Art 3 Abs 1, § 33 Abs 1 AVG). (2) Die Feiertage kommen aus dem
Kalender des Aufrufers (`AVG.Fristen.Kalender`: `freieTage` mit den Feiertagen, dem Karfreitag und dem 24. Dezember; `keineFeiertage` mit den
Tagen davon, die keine Feiertage sind); der Karfreitag selbst wird aus dem Osterdatum bestimmt (`istKarfreitag`). (3) Höchstens 14 aufeinander
folgende freie Tage (`AVG.Fristen.maxVerschiebung`; im Kalender 2026 bis 2027 sind es höchstens vier). (4) Die Regeln verschieben nur das Ende;
den Beginn, Hemmung und Unterbrechung rechnen die Fachmodule. (5) Art 3 Abs 2 (Handlung am letzten Tag nur während der gewöhnlichen Amts- oder
Geschäftsstunden) ist nicht modelliert. (6) Die Verschiebung ändert nur den letzten Tag: Eine Erklärung muss an ihm **zugehen** (RS0122645), die Absendung genügt nicht. (7) Ein Termin ohne ausdrückliche
Frist („spätestens zum 30. Juni“) wird wie eine Handlungsfrist gerechnet: RS0017537 nennt ‚Erklärungstermine‘, der Erläuternde Bericht (Nr 1) Zahlungsfristen; eine Entscheidung zum Samstag-Termin fand sich nicht (Annahme, keine Lesart).
(8) ‚Werktag‘ der Rückwärtsrechnung ist wie in § 903 Satz 3 ABGB jeder Tag außer Sonntag und anerkanntem Feiertag (der Samstag zählt mit; ohne den Karfreitag). 10 ObS 90/20p entscheidet die
Samstagsfrage nicht; beide Lesarten (spiegelbildliches § 903, ohne Wirkung des freien Tages) lassen aber ein Ende am Samstag auf dem Samstag, darum liefert das Modell dort `Ende.am` (`samstag_rueckwaerts`). Eine dritte Lesart, die den Samstag
rückwärts wie nach Art 5 als frei behandelt (Ende am Freitag), setzt Art 5 rückwärts voraus und ist wegen Art 1 Abs 1 letzter Satz (RS0116194) keine Lesart des Modells. Die Wahl der Fristfunktion (Handlung, Zeitablauf, rückwärts) und der Regel
(Abbedingung, gesetzliche Abweichung) trifft der Aufrufer nach der Art der Frist; die Grundlage rät sie nicht. (9) Bei Verfahrensfristen und Fristen des Verwaltungsrechts wählt der Aufrufer `avg33`, `bao108` (BAO und FinStrG), `zpo126` oder `art5` (VwGH 95/18/0786).
(10) Ob ein ‚Rückblickfenster‘ (zum Beispiel „innerhalb von 24 Monaten vor“, „höchstens neun Monate vor“, „letzten drei Monate vor“) und die Einreichung von Rechnungslegungsunterlagen an der Verjährungs- und Handlungsfristlinie hängen, ist eine Analogie zu den
privatrechtlichen Handlungs- und Rückwärtsfristen: 10 ObS 90/20p betraf eine Erklärungsfrist (§ 5a Abs 2 KBGG), keine Rechnungslegungsfrist; die Fachmodule weisen sie bei ihren Fristen aus.

**Zurückberechnete Fristen gegenüber Verwaltungsbehörden:** (11) § 33 Abs 2 AVG verschiebt ein Fristende vorwärts; ob er auf eine
zurückberechnete Anzeige- oder Anmeldefrist spiegelbildlich anzuwenden ist, sagt der Wortlaut nicht, und eine Rechtsprechung dazu ist
nicht bekannt. `Fristfunktion.rueckwaertsBehoerde` rechnet darum beide Lesarten: das rechnerische Ende (der freie Tag ändert nichts) und den
vorangehenden Tag, der kein Samstag, Sonntag, Feiertag, Karfreitag oder (seit 1. März 2013) 24. Dezember ist; dazwischen `offen`. Gegenlesart: Nach VwGH
95/18/0786 gilt § 33 Abs 2 AVG nur für verfahrensrechtliche Fristen; ist die Frist materiellrechtlich, bliebe nur `rueckwaerts` (der Samstag
als Ende steht dann fest). Art 5 EuFrÜb gilt auch hier nicht (Art 1 Abs 1 letzter Satz). Andere Module mit Fristen gegenüber Behörden rechnen
weiter mit `rueckwaerts`.

## Nicht modelliert

* Fristen nach Stunden, die Notifikation anderer Länder, Landesfeiertage und
  Feiertage, die nur in einem Teil des Hoheitsgebiets gelten (Art 11), die Ausnahme für Wahlen, Volksabstimmungen und Volksbegehren (Erklärung
  Österreichs: dort gilt `Regel.art5` nicht; der Aufrufer wählt die Regel), die Frage, ob die Frist verfahrensrechtlich oder materiellrechtlich ist
  (nach VwGH 95/18/0786 entscheidet das für `avg33` gegenüber `art5` im Verwaltungsrecht).
* Das Recht anderer Staaten; ob eine Vereinbarung oder ein Gesetz von § 903 Satz 3 abweicht (Art 1 Abs 1 lit c, § 903 Satz 3 „vorbehaltlich gegenteiliger Vereinbarung“): Das Modell hat dafür `Regel.keine`, die Auslegung im Einzelfall bleibt beim Aufrufer.
* Die Lehrmeinung von Kolmasch (nach den Zitaten von 10 ObS 90/20p, nicht gelesen) und ob Art 5 rückwärts eine dritte Lesart ergäbe (Annahme 8): Der Samstag am rechnerischen Ende bleibt rückwärts auf dem Samstag.

## Mutationstest

Geprüft am 18. Dezember 2026 (nach dem Review-Fix zum Samstag) mit `tools/mutiere.py`: 95 Mutanten, 86 gültig, 82 getötet, 4 überlebt, 9 ungültig. Überlebende, alle gleichwertig: `fristendeAvg33` mit `false` statt `true` und mit `argKalender .ja` statt `.offen`
und `endeAvgOderArt5` mit `argKalender .ja` statt `.offen` (`Regel.avg33` kennt den Karfreitag immer als freien Tag, die Wertung zur Notifikation spielt dort keine Rolle) sowie `vorangehenderWerktag` mit `karfreitagFrei := true` statt `false`
(`Regel.abgb903` liest das Flag nicht: der Karfreitag ist rückwärts nie frei). Die Voreinstellung `argKalender (w := .ja)` wird von `argKalender_vorgabe` getötet. Die übrigen Mutanten von `vorangehenderWerktag` werden getötet (die Beispiele zum Samstag, `samstag_rueckwaerts` und `fristfunktion_beispiele`, binden die Definition). Ungültige Mutanten übersetzen nicht und zählen nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fristende an einem freien Tag: Art 5 EuFrÜb, § 903 Satz 3 ABGB, § 33 Abs 2 AVG, § 108 Abs 3 BAO, § 126 ZPO in einer Regel; Fristfunktion (Handlung, Zeitablauf, rückwärts); Karfreitag als offene Wertung | `ende_keine_le_abgb903`, `samstag_rueckwaerts`, `rueckwaerts_nach_rechnerisch_verspaetet`, `fristfunktion_beispiele`, `ende_abgb903_le_art5`, `ende_art5_le_avg33`, `heiligabend_bao108_ohne_stichtag`, `ende_mono`, `verschiebe_idempotent`, `ende_monoton`, `ende_exakt`, `rechtzeitig_monoton`, `rechtzeitig_exakt`, `ende_beispiele_dezember_2026`, `karfreitag_ende_beispiele`, `samstag_regeln_unterscheiden`

namespace AustrianLawLean.Grundlagen.Fristende

open AustrianLawLean.AVG.Fristen (Tag wtNr maxVerschiebung tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-! ## Der Kalender -/

/-- Der Kalender einer Fristrechnung: die Tage des `AVG.Fristen.Kalender` (`freieTage`: Feiertage, Karfreitag, 24. Dezember;
    `keineFeiertage`: davon die Tage, die keine gesetzlichen Feiertage sind) und dazu die **Wertung**, ob der 1982 notifizierte
    Karfreitag noch ein „Tag, der wie ein gesetzlicher Feiertag behandelt wird“ im Sinn des Art 5 EuFrÜb ist. Die Voreinstellung ist `offen`
    (Issue #832): Der Karfreitag ist seit BGBl. I Nr. 22/2019 kein Feiertag nach dem ARG mehr, Österreich hat ihn bei der Ratifikation notifiziert,
    und das RIS nennt keine Änderung der Notifikation. -/
structure Fristkalender extends AVG.Fristen.Kalender where
  /-- Gilt der Karfreitag nach Art 5 EuFrÜb noch als Tag, der wie ein gesetzlicher Feiertag behandelt wird? (Wertung; offen.) -/
  karfreitagNotifiziert : Wertung := .offen
  /-- Feiertage, die eine Regel statt einer Liste angibt (etwa die des § 7 Abs 2 ARG für jedes Jahr, `argKalender`); Voreinstellung: keine. -/
  feiertagPraedikat : Tag → Bool := fun _ => false

/-- Karfreitag: zwei Tage vor dem Ostersonntag des Jahres (`ARG.Feiertage.osterTag`). -/
def istKarfreitag (t : Tag) : Bool :=
  t + 2 == ARG.Feiertage.osterTag (Datum.ofTag t).jahr

/-- Der 24. Dezember. -/
def istHeiligerAbend (t : Tag) : Bool :=
  let d := Datum.ofTag t
  d.monat == 12 && d.tag == 24

/-- Ab diesem Tag ist der 24. Dezember nach § 33 Abs 2 AVG frei: Ablauf des Monats der Kundmachung von BGBl. I Nr. 33/2013 (13. 2. 2013),
    § 82 Abs 20 Z 1 AVG. -/
def heiligabendAvgFreiAb : Tag := AustrianLawLean.AVG.Fristen.tagNr 2013 3 1

/-- Ein anerkannter gesetzlicher Feiertag nach dem Kalender: ein Tag, den das `feiertagPraedikat` nennt, oder ein Tag der Liste `freieTage`, der
    nicht zu den `keineFeiertage` zählt (Karfreitag und 24. Dezember sind es nicht). -/
def anerkannterFeiertag (k : Fristkalender) (t : Tag) : Bool :=
  k.feiertagPraedikat t || (k.freieTage.contains t && !k.keineFeiertage.contains t)

/-! ## Die Regeln -/

/-- Welche Regel ein Fristende auf einem freien Tag verschiebt. -/
inductive Regel where
  /-- Keine Verschiebung: Das Ende bleibt das rechnerische Ende. Das ist die Regel für die **Abbedingung** („vorbehaltlich gegenteiliger Vereinbarung“,
      § 903 Satz 3 ABGB; Art 1 Abs 1 lit c EuFrÜb: die Parteien haben die Berechnungsart vereinbart; RS0017527, RS0017532) und für eine **gesetzliche
      Abweichung** (RS0028167: auch das Gesetz kann von § 903 Satz 3 abweichen, etwa §§ 20, 40 AngG). Ob eine Vereinbarung oder ein Gesetz so abweicht, ist
      Auslegung im Einzelfall; der Aufrufer wählt die Regel. -/
  | keine
  /-- § 903 Satz 3 ABGB nach seinem Wortlaut: Sonntag oder anerkannter Feiertag; der Samstag nicht. -/
  | abgb903
  /-- Art 5 EuFrÜb (BGBl. Nr. 254/1983): Samstag, Sonntag, gesetzlicher Feiertag oder ein Tag, der wie ein gesetzlicher Feiertag behandelt wird
      (notifiziert: der Karfreitag, Wertung `Fristkalender.karfreitagNotifiziert`). -/
  | art5
  /-- § 33 Abs 2 AVG: Samstag, Sonntag, gesetzlicher Feiertag, Karfreitag oder 24. Dezember; der 24. Dezember erst seit 1. März 2013
      (`heiligabendAvgFreiAb`). -/
  | avg33
  /-- § 108 Abs 3 BAO (auch für Fristen nach § 56 Abs 2 FinStrG): Samstag, Sonntag, gesetzlicher Feiertag, Karfreitag oder 24. Dezember. Anders
      als § 33 Abs 2 AVG kennt die BAO den 24. Dezember ohne Stichtag: Die Fassung ab 19. April 1980 (`NOR12043881`) nennt ihn schon. -/
  | bao108
  /-- § 126 Abs 2 ZPO: Samstag, Sonntag, Feiertag oder Karfreitag (anders als § 33 Abs 2 AVG nicht der 24. Dezember). -/
  | zpo126
  deriving DecidableEq, Repr

/-- **Die Voreinstellung des Zivilrechts** (Haralds Entscheidung 12./13. 12. 2026, Paket G): Art 5 EuFrÜb (Anwendung des Wortlauts von Art 1 und
    Art 5, siehe „Anwendung (Wortlaut)“ im Kopf). Keine `Bool`-Voreinstellung: Ein Modul, das eine andere Regel rechnet, wählt sie ausdrücklich. -/
def Regel.zivilrecht : Regel := .art5

/-- Ist `t` ein freier Tag der Regel `r` im Kalender `k`? `karfreitagFrei` sagt, ob der Karfreitag bei `art5` als freier Tag zählt (Annahme zur
    Wertung `Fristkalender.karfreitagNotifiziert`; bei den anderen Regeln ohne Wirkung). -/
def Regel.frei (r : Regel) (k : Fristkalender) (karfreitagFrei : Bool) (t : Tag) : Bool :=
  match r with
  | .keine => false
  | .abgb903 => wtNr t == 6 || anerkannterFeiertag k t
  | .art5 => decide (5 ≤ wtNr t) || anerkannterFeiertag k t || (istKarfreitag t && karfreitagFrei)
  | .avg33 => decide (5 ≤ wtNr t) || anerkannterFeiertag k t || istKarfreitag t || (k.freieTage.contains t && !istHeiligerAbend t)
      || (istHeiligerAbend t && decide (heiligabendAvgFreiAb ≤ t))
  | .bao108 => decide (5 ≤ wtNr t) || anerkannterFeiertag k t || istKarfreitag t || (k.freieTage.contains t && !istHeiligerAbend t)
      || istHeiligerAbend t
  | .zpo126 => decide (5 ≤ wtNr t) || k.feiertagPraedikat t || (k.freieTage.contains t && !istHeiligerAbend t) || istKarfreitag t

/-- Der nächste Tag ab `t` (einschließlich), für den `fr` nicht gilt; höchstens `n` Schritte (Termination). -/
def verschiebeP (fr : Tag → Bool) : Nat → Tag → Tag
  | 0, t => t
  | n + 1, t => if fr t then verschiebeP fr n (t + 1) else t

/-- Das Fristende nach der Verschiebung unter der Annahme `karfreitagFrei`. -/
def Regel.verschiebe (r : Regel) (k : Fristkalender) (karfreitagFrei : Bool) (t : Tag) : Tag :=
  verschiebeP (r.frei k karfreitagFrei) maxVerschiebung t

/-! ## Das Ergebnis: ein Tag oder offen -/

/-- Das Fristende: ein bestimmter letzter Tag (`am`), oder `offen` zwischen zwei Tagen, wenn es davon abhängt, ob der Karfreitag noch als
    notifiziert gilt (`frueh`: er gilt nicht; `spaet`: er gilt). -/
inductive Ende where
  /-- Der letzte Tag der Frist steht fest. -/
  | am (tag : Tag)
  /-- Der letzte Tag hängt von der offenen Wertung ab: `frueh` ohne den Karfreitag als freien Tag, `spaet` mit ihm. -/
  | offen (frueh spaet : Tag)
  deriving DecidableEq, Repr

/-- Der früheste mögliche letzte Tag. -/
def Ende.frueh : Ende → Tag
  | .am t => t
  | .offen f _ => f

/-- Der späteste mögliche letzte Tag. -/
def Ende.spaet : Ende → Tag
  | .am t => t
  | .offen _ s => s

/-- Zwei mögliche Tage zu einem Ende: gleich, so steht es fest, sonst offen. -/
def Ende.aus (f s : Tag) : Ende := if f = s then .am f else .offen f s

/-- Das Fristende der Regel `r` im Kalender `k` bei dem rechnerischen Ende `t`. Ist die Notifikation des Karfreitags offen, werden beide
    Annahmen gerechnet; stimmen sie überein, steht das Ende fest (Feststehend schlägt offen). -/
def Regel.ende (r : Regel) (k : Fristkalender) (t : Tag) : Ende :=
  match k.karfreitagNotifiziert with
  | .ja => .am (r.verschiebe k true t)
  | .nein => .am (r.verschiebe k false t)
  | .offen => Ende.aus (r.verschiebe k false t) (r.verschiebe k true t)

/-- Rechnet ein Fachmodul mit dem Fristende weiter (etwa „plus Hemmung“), wertet es seine Rechnung `g` unter beiden Annahmen zum Karfreitag aus
    (`g false`: der Karfreitag zählt nicht, `g true`: er zählt): bei entschiedener Notifikation unter der entschiedenen Annahme, bei offener unter
    beiden; stimmen beide überein, steht das Ergebnis fest. -/
def Fristkalender.auswerten (k : Fristkalender) (g : Bool → Tag) : Ende :=
  match k.karfreitagNotifiziert with
  | .ja => .am (g true)
  | .nein => .am (g false)
  | .offen => Ende.aus (g false) (g true)

/-- Ist eine Handlung am Tag `tag` noch rechtzeitig? `ja` bis zum frühesten möglichen Ende, `nein` nach dem spätesten, dazwischen `offen`. -/
def Ende.rechtzeitig (e : Ende) (tag : Tag) : Wertung :=
  match e with
  | .am t => Wertung.ofBool (decide (tag ≤ t))
  | .offen f s => if tag ≤ f then .ja else if s < tag then .nein else .offen

/-! ## Rückwärts berechnete Fristen: der vorangehende Werktag -/

/-- Der vorangehende Tag ab `t` (einschließlich), für den `fr` nicht gilt; höchstens `n` Schritte (Termination), nie vor dem Tag 0. Gegenstück zu `verschiebeP`. -/
def rueckVerschiebeP (fr : Tag → Bool) : Nat → Nat → Nat
  | 0, t => t
  | n + 1, t => if fr t && decide (0 < t) then rueckVerschiebeP fr n (t - 1) else t

/-- **Der vorangehende Werktag** (für zurückberechnete Fristen, „mindestens … vor“): ab `t` rückwärts der erste Tag, der kein Sonntag und kein anerkannter Feiertag ist
    (Werktag wie in § 903 Satz 3 ABGB, `Regel.abgb903`: **der Samstag zählt als Werktag**, der Karfreitag ist kein Feiertag nach dem ARG). Das ist die zweite Lesart bei zurückberechneten Fristen
    (OGH 10 ObS 90/20p: § 903 Satz 3 ABGB ‚spiegelbildlich‘ angewendet, so die Vorinstanzen und die überwiegende Lehre; der OGH ließ es offen). Fällt das rechnerische Ende auf einen Samstag, liefern
    beide Lesarten denselben Tag: die spiegelbildliche Anwendung von § 903 Satz 3 lässt ihn stehen (er nennt den Samstag nicht), und die Lehrmeinung ohne Wirkung des freien Tages auch; das Ende ist dann
    `Ende.am` (kein `offen`). Art 5 EuFrÜb (Samstag frei) gilt rückwärts nicht (Art 1 Abs 1 letzter Satz, RS0116194) und ist darum keine Lesart. -/
def vorangehenderWerktag (k : Fristkalender) (t : Tag) : Tag :=
  rueckVerschiebeP (Regel.abgb903.frei k false) maxVerschiebung t

/-- **Der vorangehende Tag, der nach § 33 Abs 2 AVG kein freier Tag ist** (für zurückberechnete Fristen gegenüber Verwaltungsbehörden): ab
    `t` rückwärts der erste Tag, der kein Samstag, Sonntag, Feiertag, Karfreitag oder (seit 1. März 2013) 24. Dezember ist. Spiegelbildliche Anwendung des
    § 33 Abs 2 AVG (Lesart; der Wortlaut ordnet nur die Verschiebung eines Fristendes auf den nächsten Tag an). -/
def vorangehenderTagAvg (k : Fristkalender) (t : Tag) : Tag :=
  rueckVerschiebeP (Regel.avg33.frei k true) maxVerschiebung t

/-! ## Die Fristfunktion: vorwärts, nur Zeitablauf, rückwärts -/

/-- **Wie eine Frist endet** (Fristfunktion): Der Aufrufer sagt, welche Art Frist vorliegt, und bekommt über `Fristfunktion.ende` das Ende; die Regel der Verschiebung steht nur dort, wo sie
    wirkt.
    * `handlung r`: Vorwärts berechnete Frist, bis zu deren Ende eine **Handlung** vorzunehmen ist (Klage, **Zugang** einer Erklärung, Zahlung oder Leistung, Antrag): Verjährungs-,
      Präklusiv- und Verfallsfristen, Rücktritts-, Widerspruchs- und Mahnfristen, Zahlungs- und Abrechnungstermine. Das Ende rückt nach der Regel `r` (im Zivilrecht `Regel.zivilrecht`;
      bei Abbedingung oder gesetzlicher Abweichung `Regel.keine`).
    * `zeitablauf`: Nur der **Zeitablauf** hat die Rechtsfolge (Sperre ‚nicht vor Ablauf‘, Mindestdauer, Wartefrist, Laufzeit, Alter): Art 5 EuFrÜb gilt dort nach dem Erläuternden Bericht zum
      Übereinkommen nicht (Nr 30: ‚not applicable with regard to other provisions stipulating, for instance, that the mere passing of a certain period of time entails certain legal effects‘). Die Rechtsprechung
      reicht nur bis zu Altersstufen (OGH 10 ObS 160/20g) und einer Zeitdauer (OLG Wien 33 R 165/25i, siehe Kopf); die Einordnung der übrigen Fristen ist eine Annahme des Aufrufers. Das Ende ist das rechnerische.
    * `rueckwaerts`: **Zurückberechnete** Frist („mindestens … vor“): Art 5 gilt nicht (Art 1 Abs 1 letzter Satz, RS0116194). Das Ende ist zwischen zwei Lesarten offen, nie der nächste
      Werktag: kein Einfluss des freien Tages (das rechnerische Ende) oder der vorangehende Werktag (`vorangehenderWerktag`; der Samstag zählt dort als Werktag, beide Lesarten stimmen dann überein).
    * `rueckwaertsBehoerde`: zurückberechnete Frist für ein Anbringen an eine **Verwaltungsbehörde**: offen zwischen dem rechnerischen Ende und dem vorangehenden Tag, der nach § 33 Abs 2 AVG nicht
      frei ist (`vorangehenderTagAvg`, Annahme 11). -/
inductive Fristfunktion where
  /-- Vorwärts, bis zum Ende ist eine Handlung vorzunehmen; das Ende rückt nach der Regel `r`. -/
  | handlung (r : Regel)
  /-- Nur der Zeitablauf wirkt; das Ende ist das rechnerische. -/
  | zeitablauf
  /-- Zurückberechnet: das rechnerische Ende oder der vorangehende Werktag (offen). -/
  | rueckwaerts
  /-- Zurückberechnet, Anbringen an eine Verwaltungsbehörde: das rechnerische Ende oder der vorangehende Tag, der nach § 33 Abs 2 AVG
      nicht frei ist (offen; Samstag, Karfreitag und 24. Dezember zählen als freie Tage). -/
  | rueckwaertsBehoerde
  deriving DecidableEq, Repr

/-- **Die Voreinstellung des Zivilrechts** für eine vorwärts berechnete Frist mit einer Handlung: `Fristfunktion.handlung Regel.zivilrecht`. -/
def Fristfunktion.zivilrecht : Fristfunktion := .handlung Regel.zivilrecht

/-- Das Fristende einer Frist der Art `f` im Kalender `k` bei dem rechnerischen Ende `t`. Bei `rueckwaerts` ist es `Ende.aus` des vorangehenden Werktags und des rechnerischen Endes
    (`offen` zwischen beiden, wenn `t` auf einen freien Tag fällt), nie ein späterer Tag als das rechnerische Ende. -/
def Fristfunktion.ende (f : Fristfunktion) (k : Fristkalender) (t : Tag) : Ende :=
  match f with
  | .handlung r => r.ende k t
  | .zeitablauf => .am t
  | .rueckwaerts => Ende.aus (vorangehenderWerktag k t) t
  | .rueckwaertsBehoerde => Ende.aus (vorangehenderTagAvg k t) t

/-- Der Beispielkalender 2026 und 2027 (`AVG.Fristen.kalender2026`) mit offener Notifikation des Karfreitags. Deckt nur die Feiertage der Jahre
    2026 und 2027 ab (dort äquivalent zu `argKalender .offen`, `ende_kalender2026_eq_argKalender_offen`); für allgemeine Jahre und Fristen über
    2027 hinaus ist `argKalender` zu verwenden (`ende_ausserhalb_der_liste`). -/
def kalender2026 : Fristkalender := { toKalender := AVG.Fristen.kalender2026 }

/-- Der Beispielkalender 2026 und 2027 mit entschiedener Notifikation. Deckt nur die Feiertage der Jahre 2026 und 2027 ab
    (`ende_kalender2026_eq_argKalender`); für allgemeine Jahre und Fristen über 2027 hinaus ist `argKalender` zu verwenden. -/
def kalender2026Mit (w : Wertung) : Fristkalender := { toKalender := AVG.Fristen.kalender2026, karfreitagNotifiziert := w }

/-- Der Kalender für jedes Jahr: die Feiertage des § 7 Abs 2 ARG (`ARG.Feiertage.istFeiertag`) statt einer Liste, mit der Wertung `w` zur Notifikation
    des Karfreitags. Der Karfreitag und der 24. Dezember stehen nicht in einer Liste; `art5` kennt den Karfreitag über `istKarfreitag`. -/
def argKalender (w : Wertung := .offen) : Fristkalender :=
  { feiertagPraedikat := fun t => ARG.Feiertage.istFeiertag (Datum.ofTag t), karfreitagNotifiziert := w }

/-! ## Fristende nach Kalendertagen: Bausteine für die Fachmodule -/

/-- Das nach § 33 Abs 2 AVG verschobene Ende einer Frist, die ein Fachmodul als Datum rechnet: fällt der rechnerische letzte Tag auf einen Samstag,
    Sonntag, Feiertag (ARG), Karfreitag oder (seit 1. März 2013) 24. Dezember, endet die Frist am nächsten Werktag. Die Regel `avg33` kennt den Karfreitag immer als freien Tag;
    die Wertung zur Notifikation spielt dort keine Rolle. Für Verfahrensfristen im Verwaltungsverfahren. -/
def fristendeAvg33 (rechnerisch : Datum) : Datum :=
  Datum.ofTag (Regel.avg33.verschiebe (argKalender .offen) true rechnerisch.toTag)

/-- Das nach § 108 Abs 3 BAO verschobene Ende einer Frist: fällt der rechnerische letzte Tag auf einen Samstag, Sonntag, Feiertag (ARG), Karfreitag
    oder 24. Dezember, endet die Frist am nächsten Werktag (`Regel.bao108`). Für Fristen der BAO und die Fristen nach § 56 Abs 2 FinStrG. -/
def fristendeBao108 (rechnerisch : Datum) : Datum :=
  Datum.ofTag (Regel.bao108.verschiebe (argKalender .offen) true rechnerisch.toTag)

/-- Das Fristende, wenn offen ist, ob § 33 Abs 2 AVG (Verfahrensfrist) oder Art 5 EuFrÜb (materiellrechtliche Frist, VwGH 95/18/0786) gilt: der frühere
    Tag ist das Ende nach der strengeren der beiden Regeln, der spätere das nach der großzügigeren. Die Regeln gehen am 24. Dezember (nur `avg33` rückt, seit 1. März 2013)
    und am Karfreitag (unter `art5` offen) auseinander. -/
def endeAvgOderArt5 (rechnerisch : Datum) : Ende :=
  let a := Regel.avg33.ende (argKalender .offen) rechnerisch.toTag
  let b := Regel.art5.ende (argKalender .offen) rechnerisch.toTag
  Ende.aus (min a.frueh b.frueh) (max a.spaet b.spaet)

/-- Ob eine Handlung am Tag `tag` noch rechtzeitig ist, wenn die Frist am rechnerischen Tag endet und offen ist, ob § 33 Abs 2 AVG oder Art 5 EuFrÜb gilt:
    `ja` nach beiden Regeln, `nein` nach beiden, sonst `offen`. -/
def rechtzeitigAvgOderArt5 (rechnerisch tag : Datum) : Wertung :=
  (endeAvgOderArt5 rechnerisch).rechtzeitig tag.toTag

/-- Ob eine Handlung am Tag `tag` rechtzeitig ist, wenn offen ist, ob ein Fristende an einem freien Tag auf den nächsten Werktag rückt (§ 33 Abs 2 AVG)
    oder nicht (Lesart ohne Verschiebung, etwa bei einer Höchstfrist der Behörde): `ja` bis zum rechnerischen Ende, `nein` nach dem verschobenen, dazwischen `offen`. -/
def rechtzeitigMitOderOhneVerschiebung (rechnerisch tag : Datum) : Wertung :=
  (Ende.aus rechnerisch.toTag (fristendeAvg33 rechnerisch).toTag).rechtzeitig tag.toTag

/-- Wie `rechtzeitigMitOderOhneVerschiebung`, mit § 108 Abs 3 BAO statt § 33 Abs 2 AVG. -/
def rechtzeitigMitOderOhneVerschiebungBao (rechnerisch tag : Datum) : Wertung :=
  (Ende.aus rechnerisch.toTag (fristendeBao108 rechnerisch).toTag).rechtzeitig tag.toTag

/-- § 108 Abs 3 BAO: Der 24. Dezember ist in jedem Jahr frei, auch vor 2013 (anders als bei § 33 Abs 2 AVG, `heiligabend_avg33_stichtag`):
    14 Tage nach dem 10. Dezember 2012 enden am 27. Dezember 2012. -/
theorem heiligabend_bao108_ohne_stichtag :
    fristendeBao108 ⟨2012, 12, 24⟩ = ⟨2012, 12, 27⟩ ∧
    fristendeBao108 (Datum.plusTage ⟨2012, 12, 10⟩ 14) = ⟨2012, 12, 27⟩ ∧
    fristendeAvg33 (Datum.plusTage ⟨2012, 12, 10⟩ 14) = ⟨2012, 12, 24⟩ ∧
    fristendeBao108 ⟨2013, 12, 24⟩ = ⟨2013, 12, 27⟩ ∧
    fristendeBao108 ⟨2012, 12, 21⟩ = ⟨2012, 12, 21⟩ ∧
    rechtzeitigMitOderOhneVerschiebungBao ⟨2012, 12, 24⟩ ⟨2012, 12, 24⟩ = .ja ∧
    rechtzeitigMitOderOhneVerschiebungBao ⟨2012, 12, 24⟩ ⟨2012, 12, 27⟩ = .offen ∧
    rechtzeitigMitOderOhneVerschiebungBao ⟨2012, 12, 24⟩ ⟨2012, 12, 28⟩ = .nein ∧
    fristendeBao108 ⟨2027, 3, 6⟩ = ⟨2027, 3, 8⟩ ∧
    (let d := AustrianLawLean.AVG.Fristen.tagNr 2027 3 3
     Regel.bao108.frei ({ freieTage := [d], keineFeiertage := [d] } : Fristkalender) true d = true) := by
  decide +kernel

/-! ## Sätze: Verschieben -/

/-- **Nie rückwärts:** Das Verschieben macht das Ende nie kürzer. -/
theorem verschiebeP_nie_frueher (fr : Tag → Bool) : ∀ (n t : Nat), t ≤ verschiebeP fr n t := by
  intro n
  induction n with
  | zero => intro t; simp [verschiebeP]
  | succ n ih =>
    intro t
    by_cases h : fr t = true
    · have := ih (t + 1)
      simp only [verschiebeP, h, ite_true]
      omega
    · simp [verschiebeP, h]

/-- Hilfssatz: Ist `b` kein freier Tag und `a ≤ b`, geht das Verschieben von `a` nie über `b` hinaus. -/
theorem verschiebeP_le_werktag (fr : Tag → Bool) (b : Nat) (hb : fr b = false) :
    ∀ (n a : Nat), a ≤ b → verschiebeP fr n a ≤ b := by
  intro n
  induction n with
  | zero => intro a ha; simpa [verschiebeP] using ha
  | succ n ih =>
    intro a ha
    by_cases h : fr a = true
    · have hne : a ≠ b := by
        intro hab; subst hab; rw [hb] at h; exact absurd h (by simp)
      have := ih (a + 1) (by omega)
      simpa [verschiebeP, h] using this
    · simpa [verschiebeP, h] using ha

/-- **Monotonie in der Frist:** Ein späteres rechnerisches Ende führt nie zu einem früheren Fristende. -/
theorem verschiebeP_mono (fr : Tag → Bool) :
    ∀ (n a b : Nat), a ≤ b → verschiebeP fr n a ≤ verschiebeP fr n b := by
  intro n
  induction n with
  | zero => intro a b h; simpa [verschiebeP] using h
  | succ n ih =>
    intro a b hab
    by_cases ha : fr a = true
    · by_cases hb : fr b = true
      · have := ih (a + 1) (b + 1) (by omega)
        simpa [verschiebeP, ha, hb] using this
      · have hbf : fr b = false := by simpa using hb
        have hne : a ≠ b := by
          intro h; subst h; exact hb ha
        have := verschiebeP_le_werktag fr b hbf n (a + 1) (by omega)
        simpa [verschiebeP, ha, hb] using this
    · by_cases hb : fr b = true
      · have := verschiebeP_nie_frueher fr n (b + 1)
        have e1 : verschiebeP fr (n + 1) a = a := by simp [verschiebeP, ha]
        have e2 : verschiebeP fr (n + 1) b = verschiebeP fr n (b + 1) := by simp [verschiebeP, hb]
        rw [e1, e2]
        exact Nat.le_trans hab (Nat.le_trans (Nat.le_succ b) this)
      · simpa [verschiebeP, ha, hb] using hab

/-- **Mehr freie Tage, späteres Ende:** Ist jeder freie Tag von `fr` auch einer von `fr'`, endet die Frist unter `fr'` nie früher. -/
theorem verschiebeP_mono_frei (fr fr' : Tag → Bool) (h : ∀ t, fr t = true → fr' t = true) :
    ∀ (n t : Nat), verschiebeP fr n t ≤ verschiebeP fr' n t := by
  intro n
  induction n with
  | zero => intro t; simp [verschiebeP]
  | succ n ih =>
    intro t
    by_cases hf : fr t = true
    · have hf' := h t hf
      have := ih (t + 1)
      simpa [verschiebeP, hf, hf'] using this
    · have hf0 : fr t = false := by simpa using hf
      have e1 : verschiebeP fr (n + 1) t = t := by simp [verschiebeP, hf0]
      rw [e1]
      exact verschiebeP_nie_frueher fr' (n + 1) t

/-- Liegt in den nächsten `n` Tagen ein Tag, der nicht frei ist, ist das Ergebnis des Verschiebens kein freier Tag. -/
theorem verschiebeP_werktag (fr : Tag → Bool) :
    ∀ (n t : Nat), (∃ i, i < n ∧ fr (t + i) = false) → fr (verschiebeP fr n t) = false := by
  intro n
  induction n with
  | zero => intro t h; obtain ⟨i, hi, _⟩ := h; omega
  | succ n ih =>
    intro t h
    by_cases hf : fr t = true
    · obtain ⟨i, hi, hfi⟩ := h
      cases i with
      | zero => simp at hfi; rw [hfi] at hf; exact absurd hf (by simp)
      | succ j =>
        have e : t + (j + 1) = t + 1 + j := by omega
        rw [e] at hfi
        have := ih (t + 1) ⟨j, by omega, hfi⟩
        simpa [verschiebeP, hf] using this
    · have hf0 : fr t = false := by simpa using hf
      simp [verschiebeP, hf0]

/-- **Idempotenz:** Ist das verschobene Ende kein freier Tag, ändert eine zweite Verschiebung nichts. -/
theorem verschiebeP_idempotent (fr : Tag → Bool) (n t m : Nat) (h : fr (verschiebeP fr n t) = false) :
    verschiebeP fr (m + 1) (verschiebeP fr n t) = verschiebeP fr n t := by
  simp [verschiebeP, h]

/-- Ein Werktag als rechnerisches Ende bleibt das Ende. -/
theorem verschiebeP_werktag_bleibt (fr : Tag → Bool) (n t : Nat) (h : fr t = false) :
    verschiebeP fr (n + 1) t = t := by
  simp [verschiebeP, h]

/-! ## Sätze: der vorangehende Werktag (rückwärts) -/

/-- Hilfssatz: Ein Schritt zurück, wenn `t` ein freier Tag nach `t > 0` ist. -/
theorem rueckVerschiebeP_schritt (fr : Tag → Bool) (n t : Nat) (h : (fr t && decide (0 < t)) = true) :
    rueckVerschiebeP fr (n + 1) t = rueckVerschiebeP fr n (t - 1) := by
  simp [rueckVerschiebeP, h]

/-- Hilfssatz: Kein Schritt, wenn `t` kein freier Tag ist (oder der Tag 0). -/
theorem rueckVerschiebeP_halt (fr : Tag → Bool) (n t : Nat) (h : ¬ (fr t && decide (0 < t)) = true) :
    rueckVerschiebeP fr (n + 1) t = t := by
  simp [rueckVerschiebeP, h]

/-- **Nie später:** Das Zurückrechnen macht den Tag nie später. -/
theorem rueckVerschiebeP_le (fr : Tag → Bool) : ∀ (n t : Nat), rueckVerschiebeP fr n t ≤ t := by
  intro n
  induction n with
  | zero => intro t; simp [rueckVerschiebeP]
  | succ n ih =>
    intro t
    by_cases h : (fr t && decide (0 < t)) = true
    · rw [rueckVerschiebeP_schritt _ _ _ h]
      have := ih (t - 1)
      omega
    · rw [rueckVerschiebeP_halt _ _ _ h]; exact Nat.le_refl _

/-- Ein Werktag (oder der Tag 0) bleibt beim Zurückrechnen, wie viele Schritte erlaubt sind. -/
theorem rueckVerschiebeP_werktag_bleibt (fr : Tag → Bool) (n t : Nat) (h : fr t = false ∨ t = 0) :
    rueckVerschiebeP fr n t = t := by
  cases n with
  | zero => rfl
  | succ n => rcases h with h | h <;> simp [rueckVerschiebeP, h]

/-- Hilfssatz: Ist `a` ein Werktag (oder 0) und `a ≤ b`, geht das Zurückrechnen von `b` nie unter `a`. -/
theorem le_rueckVerschiebeP (fr : Tag → Bool) (a : Nat) (ha : fr a = false ∨ a = 0) :
    ∀ (n b : Nat), a ≤ b → a ≤ rueckVerschiebeP fr n b := by
  intro n
  induction n with
  | zero => intro b hb; simpa [rueckVerschiebeP] using hb
  | succ n ih =>
    intro b hb
    by_cases h : (fr b && decide (0 < b)) = true
    · have h1 : fr b = true ∧ 0 < b := by simpa using h
      have hne : a ≠ b := by
        intro hab; subst hab
        rcases ha with ha | ha
        · rw [ha] at h1; exact absurd h1.1 (by simp)
        · omega
      rw [rueckVerschiebeP_schritt _ _ _ h]
      exact ih (b - 1) (by omega)
    · rw [rueckVerschiebeP_halt _ _ _ h]
      exact hb

/-- **Monotonie:** Ein späteres rechnerisches Ende führt zurückgerechnet nie zu einem früheren Tag. -/
theorem rueckVerschiebeP_mono (fr : Tag → Bool) :
    ∀ (n a b : Nat), a ≤ b → rueckVerschiebeP fr n a ≤ rueckVerschiebeP fr n b := by
  intro n
  induction n with
  | zero => intro a b h; simpa [rueckVerschiebeP] using h
  | succ n ih =>
    intro a b hab
    by_cases ha : (fr a && decide (0 < a)) = true
    · by_cases hb : (fr b && decide (0 < b)) = true
      · rw [rueckVerschiebeP_schritt _ _ _ ha, rueckVerschiebeP_schritt _ _ _ hb]
        have h1 : fr a = true ∧ 0 < a := by simpa using ha
        exact ih (a - 1) (b - 1) (by omega)
      · rw [rueckVerschiebeP_schritt _ _ _ ha, rueckVerschiebeP_halt _ _ _ hb]
        have := rueckVerschiebeP_le fr n (a - 1)
        omega
    · rw [rueckVerschiebeP_halt _ _ _ ha]
      have haw : fr a = false ∨ a = 0 := by
        by_cases hfa : fr a = true
        · right
          exact Classical.byContradiction fun h0 => ha (by simp [hfa]; omega)
        · left; simpa using hfa
      exact le_rueckVerschiebeP fr a haw (n + 1) b hab

/-- Liegt in den nächsten `n` Tagen davor (einschließlich `t`) ein Tag, der nicht frei ist, ist das Ergebnis des Zurückrechnens kein freier Tag. -/
theorem rueckVerschiebeP_werktag (fr : Tag → Bool) :
    ∀ (n t : Nat), (∃ i, i < n ∧ i ≤ t ∧ fr (t - i) = false) → fr (rueckVerschiebeP fr n t) = false := by
  intro n
  induction n with
  | zero => intro t h; obtain ⟨i, hi, _⟩ := h; omega
  | succ n ih =>
    intro t h
    obtain ⟨i, hi, hit, hfi⟩ := h
    by_cases hc : (fr t && decide (0 < t)) = true
    · rw [rueckVerschiebeP_schritt _ _ _ hc]
      have h1 : fr t = true ∧ 0 < t := by simpa using hc
      cases i with
      | zero => simp at hfi; rw [hfi] at h1; exact absurd h1.1 (by simp)
      | succ j =>
        apply ih
        refine ⟨j, by omega, by omega, ?_⟩
        have e : t - 1 - j = t - (j + 1) := by omega
        rw [e]; exact hfi
    · rw [rueckVerschiebeP_halt _ _ _ hc]
      by_cases hf : fr t = true
      · have h0 : t = 0 := Classical.byContradiction fun h0 => hc (by simp [hf]; omega)
        have hi0 : i = 0 := by omega
        subst hi0; subst h0
        simpa using hfi
      · simpa using hf

/-- **Der vorangehende Werktag liegt nie nach dem rechnerischen Ende.** -/
theorem vorangehenderWerktag_le (k : Fristkalender) (t : Tag) : vorangehenderWerktag k t ≤ t :=
  rueckVerschiebeP_le _ _ _

/-- **Monotonie des vorangehenden Werktags:** Ein späteres rechnerisches Ende führt nie zu einem früheren vorangehenden Werktag. -/
theorem vorangehenderWerktag_mono (k : Fristkalender) (t t' : Tag) (h : t ≤ t') :
    vorangehenderWerktag k t ≤ vorangehenderWerktag k t' :=
  rueckVerschiebeP_mono _ _ _ _ h

/-- Ein Werktag als rechnerisches Ende bleibt das Ende (rückwärts). -/
theorem vorangehenderWerktag_werktag (k : Fristkalender) (t : Tag) (h : Regel.abgb903.frei k false t = false) :
    vorangehenderWerktag k t = t :=
  rueckVerschiebeP_werktag_bleibt _ _ _ (Or.inl h)

/-- **Idempotenz (rückwärts):** Liegt in den 14 Tagen bis zum Ende ein Werktag, bleibt der vorangehende Werktag bei einer zweiten Rechnung gleich. -/
theorem vorangehenderWerktag_idempotent (k : Fristkalender) (t : Tag)
    (h : ∃ i, i < maxVerschiebung ∧ i ≤ t ∧ Regel.abgb903.frei k false (t - i) = false) :
    vorangehenderWerktag k (vorangehenderWerktag k t) = vorangehenderWerktag k t :=
  rueckVerschiebeP_werktag_bleibt _ _ _ (Or.inl (rueckVerschiebeP_werktag _ _ _ h))

/-! ## Sätze: die Regeln -/

/-- Hilfssatz: Die Annahme zum Karfreitag ändert die Freiheit eines Tages nur, wenn er der Karfreitag ist. -/
theorem frei_gleich_ausser_karfreitag (r : Regel) (k : Fristkalender) (t : Tag) (h : istKarfreitag t = false) :
    r.frei k false t = r.frei k true t := by
  cases r <;> simp [Regel.frei, h]

/-- Hilfssatz: Mit dem Karfreitag als freiem Tag sind mehr Tage frei. -/
theorem frei_mono_karfreitag (r : Regel) (k : Fristkalender) (t : Tag) (h : r.frei k false t = true) :
    r.frei k true t = true := by
  cases r <;> simp_all [Regel.frei]

/-- Ohne Karfreitag in den nächsten `n` Tagen ändert die Annahme zum Karfreitag nichts. -/
theorem verschiebe_karfreitag_gleich (r : Regel) (k : Fristkalender) :
    ∀ (n t : Nat), (∀ i, i < n → istKarfreitag (t + i) = false) →
      verschiebeP (r.frei k false) n t = verschiebeP (r.frei k true) n t := by
  intro n
  induction n with
  | zero => intro t _; simp [verschiebeP]
  | succ n ih =>
    intro t h
    have h0 : istKarfreitag t = false := by simpa using h 0 (by omega)
    have heq := frei_gleich_ausser_karfreitag r k t h0
    have hrest : ∀ i, i < n → istKarfreitag (t + 1 + i) = false := by
      intro i hi
      have := h (i + 1) (by omega)
      have e : t + (i + 1) = t + 1 + i := by omega
      rw [e] at this
      exact this
    have := ih (t + 1) hrest
    by_cases hf : r.frei k false t = true
    · have hf' : r.frei k true t = true := by rw [← heq]; exact hf
      simpa [verschiebeP, hf, hf'] using this
    · have hf0 : r.frei k false t = false := by simpa using hf
      have hf1 : r.frei k true t = false := by rw [← heq]; exact hf0
      simp [verschiebeP, hf0, hf1]

/-- Mit dem Karfreitag als freiem Tag endet die Frist nie früher als ohne ihn. -/
theorem verschiebe_false_le_true (r : Regel) (k : Fristkalender) (t : Tag) :
    r.verschiebe k false t ≤ r.verschiebe k true t :=
  verschiebeP_mono_frei _ _ (fun t h => frei_mono_karfreitag r k t h) maxVerschiebung t

/-- **Kette der Regeln (§ 903, Art 5):** Unter Art 5 (ohne den Karfreitag) endet eine Frist nie früher als unter § 903 Satz 3 ABGB nach seinem
    Wortlaut: Jeder Tag, an dem § 903 verschiebt, verschiebt auch Art 5. -/
theorem ende_abgb903_le_art5 (k : Fristkalender) (kf : Bool) (t : Tag) :
    Regel.abgb903.verschiebe k kf t ≤ Regel.art5.verschiebe k kf t := by
  refine verschiebeP_mono_frei _ _ (fun t h => ?_) maxVerschiebung t
  simp only [Regel.frei, Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq] at h ⊢
  rcases h with h | h
  · left; left; omega
  · left; right; exact h

/-- **Kette der Regeln (Art 5, § 33 Abs 2 AVG):** Unter § 33 Abs 2 AVG endet eine Frist nie früher als unter Art 5 (auch mit dem Karfreitag). -/
theorem ende_art5_le_avg33 (k : Fristkalender) (t : Tag) :
    Regel.art5.verschiebe k true t ≤ Regel.avg33.verschiebe k true t := by
  refine verschiebeP_mono_frei _ _ (fun t h => ?_) maxVerschiebung t
  simp only [Regel.frei, Bool.or_eq_true, Bool.and_eq_true] at h ⊢
  rcases h with (h | h) | ⟨h, _⟩
  · exact Or.inl (Or.inl (Or.inl (Or.inl h)))
  · exact Or.inl (Or.inl (Or.inl (Or.inr h)))
  · exact Or.inl (Or.inl (Or.inr h))

/-- **Der Stichtag des 24. Dezember im AVG:** 2012 bleibt ein Fristende am Montag, 24. Dezember, auch eines am Samstag, 22. Dezember, endet dort;
    2013 rückt der Dienstag, 24. Dezember, auf Freitag, 27. Dezember. Rückwärts bleibt ein Ende am 24. Dezember 2012 unverändert, 2013 führt es
    auf den 23. -/
theorem heiligabend_avg33_stichtag :
    fristendeAvg33 ⟨2012, 12, 24⟩ = ⟨2012, 12, 24⟩ ∧ fristendeAvg33 ⟨2012, 12, 22⟩ = ⟨2012, 12, 24⟩ ∧
    fristendeAvg33 ⟨2013, 12, 24⟩ = ⟨2013, 12, 27⟩ ∧
    vorangehenderTagAvg (argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2012 12 24) = AustrianLawLean.AVG.Fristen.tagNr 2012 12 24 ∧
    vorangehenderTagAvg (argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2013 12 24) = AustrianLawLean.AVG.Fristen.tagNr 2013 12 23 := by
  decide +kernel

/-- **Listentage, die keine Feiertage sind (Karfreitag, 24. Dezember):** Ein solcher Tag, der nicht der 24. Dezember ist, ist nach § 33
    Abs 2 AVG frei; der 24. Dezember 2012 nach der Liste allein nicht. -/
theorem avg33_listentage :
    (let d := AustrianLawLean.AVG.Fristen.tagNr 2027 3 3
     Regel.avg33.frei ({ freieTage := [d], keineFeiertage := [d] } : Fristkalender) true d = true) ∧
    (let d := AustrianLawLean.AVG.Fristen.tagNr 2012 12 24
     Regel.avg33.frei ({ freieTage := [d], keineFeiertage := [d] } : Fristkalender) true d = false) := by
  decide +kernel

/-- **Das Ende liegt nie vor dem rechnerischen Ende.** -/
theorem verschiebe_nie_frueher (r : Regel) (k : Fristkalender) (kf : Bool) (t : Tag) : t ≤ r.verschiebe k kf t :=
  verschiebeP_nie_frueher _ _ _

/-- Hilfssatz: Das Ende bei entschiedener Notifikation `ja`. -/
theorem ende_ja (r : Regel) (k : Fristkalender) (t : Tag) (h : k.karfreitagNotifiziert = .ja) :
    r.ende k t = .am (r.verschiebe k true t) := by
  simp [Regel.ende, h]

/-- Hilfssatz: Das Ende bei entschiedener Notifikation `nein`. -/
theorem ende_nein (r : Regel) (k : Fristkalender) (t : Tag) (h : k.karfreitagNotifiziert = .nein) :
    r.ende k t = .am (r.verschiebe k false t) := by
  simp [Regel.ende, h]

/-- Hilfssatz: Das Ende bei offener Notifikation. -/
theorem ende_offen (r : Regel) (k : Fristkalender) (t : Tag) (h : k.karfreitagNotifiziert = .offen) :
    r.ende k t = Ende.aus (r.verschiebe k false t) (r.verschiebe k true t) := by
  simp [Regel.ende, h]

/-- `Regel.ende` ist die Auswertung der Verschiebung unter beiden Annahmen zum Karfreitag. -/
theorem ende_eq_auswerten (r : Regel) (k : Fristkalender) (t : Tag) :
    r.ende k t = k.auswerten (fun kf => r.verschiebe k kf t) := rfl

/-- Hilfssatz: Das früheste Ende von `Ende.aus a b` ist `a`. -/
theorem aus_frueh (a b : Tag) : (Ende.aus a b).frueh = a := by
  unfold Ende.aus; split <;> rfl

/-- Hilfssatz: Das späteste Ende von `Ende.aus a b` ist `b`. -/
theorem aus_spaet (a b : Tag) : (Ende.aus a b).spaet = b := by
  unfold Ende.aus; split
  · rename_i hab; simp only [Ende.spaet]; exact hab
  · rfl

/-- **Das früheste mögliche Ende liegt nie vor dem rechnerischen Ende** (Verschiebung nie rückwärts, auch bei offener Karfreitagswertung). -/
theorem ende_frueh_nie_frueher (r : Regel) (k : Fristkalender) (t : Tag) : t ≤ (r.ende k t).frueh := by
  rcases hk : k.karfreitagNotifiziert
  · rw [ende_ja r k t hk]; exact verschiebe_nie_frueher r k true t
  · rw [ende_nein r k t hk]; exact verschiebe_nie_frueher r k false t
  · rw [ende_offen r k t hk, aus_frueh]; exact verschiebe_nie_frueher r k false t

/-- Hilfssatz: Das früheste mögliche Ende liegt nie nach dem spätesten. -/
theorem ende_frueh_le_spaet (r : Regel) (k : Fristkalender) (t : Tag) : (r.ende k t).frueh ≤ (r.ende k t).spaet := by
  have h := verschiebe_false_le_true r k t
  rcases hk : k.karfreitagNotifiziert
  · rw [ende_ja r k t hk]; exact Nat.le_refl _
  · rw [ende_nein r k t hk]; exact Nat.le_refl _
  · rw [ende_offen r k t hk, aus_frueh, aus_spaet]; exact h

/-- **Monotonie in der Frist:** Ein späteres rechnerisches Ende führt weder beim frühesten noch beim spätesten möglichen Fristende zu einem früheren Tag. -/
theorem ende_mono (r : Regel) (k : Fristkalender) (t t' : Tag) (h : t ≤ t') :
    (r.ende k t).frueh ≤ (r.ende k t').frueh ∧ (r.ende k t).spaet ≤ (r.ende k t').spaet := by
  have h1 := verschiebeP_mono (r.frei k false) maxVerschiebung t t' h
  have h2 := verschiebeP_mono (r.frei k true) maxVerschiebung t t' h
  have g := verschiebe_false_le_true r k t
  have g' := verschiebe_false_le_true r k t'
  rcases hk : k.karfreitagNotifiziert
  · rw [ende_ja r k t hk, ende_ja r k t' hk]; exact ⟨h2, h2⟩
  · rw [ende_nein r k t hk, ende_nein r k t' hk]; exact ⟨h1, h1⟩
  · rw [ende_offen r k t hk, ende_offen r k t' hk, aus_frueh, aus_frueh, aus_spaet, aus_spaet]
    exact ⟨h1, h2⟩

/-- **Idempotenz:** Liegt in den 14 Tagen ab dem Ende ein Werktag, bleibt das verschobene Ende bei einer zweiten Verschiebung (unter derselben
    Annahme zum Karfreitag) gleich. -/
theorem verschiebe_idempotent (r : Regel) (k : Fristkalender) (kf : Bool) (t : Tag)
    (h : ∃ i, i < maxVerschiebung ∧ r.frei k kf (t + i) = false) :
    r.verschiebe k kf (r.verschiebe k kf t) = r.verschiebe k kf t := by
  have hw := verschiebeP_werktag (r.frei k kf) maxVerschiebung t h
  have : maxVerschiebung = 13 + 1 := rfl
  unfold Regel.verschiebe
  rw [this]
  exact verschiebeP_idempotent (r.frei k kf) maxVerschiebung t 13 hw

/-- **Feststehend schlägt offen:** Liegt in den 14 Tagen ab dem rechnerischen Ende kein Karfreitag, hängt das Fristende nicht von der Wertung
    zum Karfreitag ab: Es steht fest (`Ende.am`), auch bei offener Notifikation. -/
theorem ende_ohne_karfreitag_fest (r : Regel) (k : Fristkalender) (t : Tag)
    (h : ∀ i, i < maxVerschiebung → istKarfreitag (t + i) = false) (hk : k.karfreitagNotifiziert = .offen) :
    r.ende k t = .am (r.verschiebe k false t) := by
  have heq := verschiebe_karfreitag_gleich r k maxVerschiebung t h
  have h' : r.verschiebe k false t = r.verschiebe k true t := heq
  simp [Regel.ende, hk, Ende.aus, h']

/-- **Offen nur am Karfreitag:** Ist das Fristende bei offener Notifikation `offen`, liegt in den 14 Tagen ab dem rechnerischen Ende ein Karfreitag. -/
theorem ende_offen_nur_am_karfreitag (r : Regel) (k : Fristkalender) (t f s : Tag) (hk : k.karfreitagNotifiziert = .offen)
    (h : r.ende k t = .offen f s) : ∃ i, i < maxVerschiebung ∧ istKarfreitag (t + i) = true := by
  by_cases hex : ∃ i, i < maxVerschiebung ∧ istKarfreitag (t + i) = true
  · exact hex
  · have hall : ∀ i, i < maxVerschiebung → istKarfreitag (t + i) = false := by
      intro i hi
      by_cases hc : istKarfreitag (t + i) = true
      · exact absurd ⟨i, hi, hc⟩ hex
      · simpa using hc
    have := ende_ohne_karfreitag_fest r k t hall hk
    rw [this] at h
    cases h

/-- Entscheidet man die Notifikation des Karfreitags, steht das Fristende fest: bei `ja` und `nein` ist es nie `offen`. -/
theorem ende_entschieden (r : Regel) (k : Fristkalender) (t : Tag) (h : k.karfreitagNotifiziert ≠ .offen) :
    ∃ x, r.ende k t = .am x := by
  unfold Regel.ende
  cases hk : k.karfreitagNotifiziert
  · exact ⟨_, rfl⟩
  · exact ⟨_, rfl⟩
  · exact absurd hk h

/-! ## Sätze: Schnittstelle `Verfeinerbar`, `Monoton`, `Exakt` -/

/-- Das Ende als Ergebnistyp: `offen a b` wird durch `am a` und `am b` verfeinert; entschieden heißt `am`. -/
instance : Verfeinerbar Ende :=
  ⟨fun a b => a = b ∨ ∃ f s, a = .offen f s ∧ (b = .am f ∨ b = .am s), fun a => ∃ t, a = .am t⟩

/-- Entschiedene Enden sind maximal (`Verfeinerbar`). -/
theorem ende_entschiedenMaximal : EntschiedenMaximal Ende := by
  refine ⟨fun x => Or.inl rfl, fun x y hx h => ?_⟩
  obtain ⟨t, rfl⟩ := hx
  rcases h with h | ⟨f, s, h, _⟩
  · exact h.symm
  · cases h

/-- Hilfssatz: `Ende.aus a b` wird durch `am a` und durch `am b` verfeinert. -/
theorem aus_verfeinert (a b : Tag) : Verfeinerbar.Verfeinert (Ende.aus a b) (Ende.am a) ∧
    Verfeinerbar.Verfeinert (Ende.aus a b) (Ende.am b) := by
  unfold Ende.aus
  by_cases h : a = b
  · subst h; simp only [ite_true]; exact ⟨Or.inl rfl, Or.inl rfl⟩
  · simp only [h, ite_false]
    exact ⟨Or.inr ⟨a, b, rfl, Or.inl rfl⟩, Or.inr ⟨a, b, rfl, Or.inr rfl⟩⟩

/-- **Monotonie (Schnittstelle):** Entscheidet man die Notifikation des Karfreitags, verfeinert sich das Fristende. -/
theorem ende_monoton (r : Regel) (k : Fristkalender) (t : Tag) :
    Monoton (fun w : Wertung => r.ende { k with karfreitagNotifiziert := w } t) := by
  intro a a' h
  rcases h with h | h
  · subst h
    cases a'
    · exact (aus_verfeinert _ _).2
    · exact (aus_verfeinert _ _).1
    · exact Or.inl rfl
  · subst h
    exact Or.inl rfl

/-- Hilfssatz: Die Notifikation zu ersetzen ändert `verschiebe` nicht. -/
theorem verschiebe_mit (r : Regel) (k : Fristkalender) (w : Wertung) (kf : Bool) (t : Tag) :
    r.verschiebe { k with karfreitagNotifiziert := w } kf t = r.verschiebe k kf t := rfl

/-- Hilfssatz: Das Ende mit entschiedener Notifikation `ja`. -/
theorem ende_mit_ja (r : Regel) (k : Fristkalender) (t : Tag) :
    r.ende { k with karfreitagNotifiziert := .ja } t = .am (r.verschiebe k true t) := rfl

/-- Hilfssatz: Das Ende mit entschiedener Notifikation `nein`. -/
theorem ende_mit_nein (r : Regel) (k : Fristkalender) (t : Tag) :
    r.ende { k with karfreitagNotifiziert := .nein } t = .am (r.verschiebe k false t) := rfl

/-- Hilfssatz: Das Ende mit offener Notifikation. -/
theorem ende_mit_offen (r : Regel) (k : Fristkalender) (t : Tag) :
    r.ende { k with karfreitagNotifiziert := .offen } t = Ende.aus (r.verschiebe k false t) (r.verschiebe k true t) := rfl

/-- **Exaktheit (Schnittstelle):** Ist das Fristende offen, gibt es zwei Entscheidungen der Notifikation, die verschiedene Enden ergeben:
    Das Fristende ist offen genau dann, wenn zwei Entscheidungen verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem ende_exakt (r : Regel) (k : Fristkalender) (t : Tag) :
    Exakt (fun w : Wertung => r.ende { k with karfreitagNotifiziert := w } t) := by
  intro w hnot
  have hoff : w = .offen := Classical.byContradiction fun hne =>
    hnot (ende_entschieden r { k with karfreitagNotifiziert := w } t hne)
  subst hoff
  have hne : r.verschiebe k false t ≠ r.verschiebe k true t := by
    intro heq
    apply hnot
    exact ⟨r.verschiebe k false t, by
      show r.ende { k with karfreitagNotifiziert := .offen } t = Ende.am (r.verschiebe k false t)
      rw [ende_mit_offen]; simp [Ende.aus, heq]⟩
  refine ⟨.ja, .nein, Or.inl rfl, Or.inl rfl, ?_, ?_, ?_⟩
  · exact ⟨_, rfl⟩
  · exact ⟨_, rfl⟩
  · show ¬ (Regel.ende r { k with karfreitagNotifiziert := .ja } t = Regel.ende r { k with karfreitagNotifiziert := .nein } t ∨
      ∃ f s, Regel.ende r { k with karfreitagNotifiziert := .ja } t = .offen f s ∧ _)
    rintro (h | ⟨f, s, h, _⟩)
    · apply hne
      rw [ende_mit_ja, ende_mit_nein] at h
      exact (Ende.am.inj h).symm
    · rw [ende_mit_ja] at h; cases h

/-- **Monotonie und Exaktheit des Fristendes** (Schnittstelle). -/
theorem ende_monoton_exakt (r : Regel) (k : Fristkalender) (t : Tag) :
    Monoton (fun w : Wertung => r.ende { k with karfreitagNotifiziert := w } t) ∧
      Exakt (fun w : Wertung => r.ende { k with karfreitagNotifiziert := w } t) :=
  ⟨ende_monoton r k t, ende_exakt r k t⟩

/-- Die Rechtzeitigkeit ist monoton im Ende: Entscheidet man das Ende, verfeinert sich die Antwort (für Enden mit `frueh ≤ spaet`). -/
theorem rechtzeitig_monoton_ende (tag : Tag) (a b : Ende) (hab : a.frueh ≤ a.spaet)
    (h : Verfeinerbar.Verfeinert a b) : Wertung.Verfeinert (a.rechtzeitig tag) (b.rechtzeitig tag) := by
  rcases h with rfl | ⟨f, s, rfl, hb⟩
  · exact Wertung.verfeinert_refl _
  · simp only [Ende.frueh, Ende.spaet] at hab
    rcases hb with rfl | rfl
    · by_cases h1 : tag ≤ f
      · simp [Ende.rechtzeitig, Wertung.ofBool, Wertung.Verfeinert, h1]
      · by_cases h2 : s < tag
        · simp [Ende.rechtzeitig, Wertung.ofBool, Wertung.Verfeinert, h1, h2]
        · simp [Ende.rechtzeitig, Wertung.ofBool, Wertung.Verfeinert, h1, h2]
    · by_cases h1 : tag ≤ f
      · have h3 : tag ≤ s := Nat.le_trans h1 hab
        simp [Ende.rechtzeitig, Wertung.ofBool, Wertung.Verfeinert, h1, h3]
      · by_cases h2 : s < tag
        · have h3 : ¬ tag ≤ s := Nat.not_le.mpr h2
          simp [Ende.rechtzeitig, Wertung.ofBool, Wertung.Verfeinert, h1, h2, h3]
        · simp [Ende.rechtzeitig, Wertung.ofBool, Wertung.Verfeinert, h1, h2]

/-- **Monotonie der Rechtzeitigkeit:** Entscheidet man die Notifikation des Karfreitags, verfeinert sich die Antwort auf „rechtzeitig?“. -/
theorem rechtzeitig_monoton (r : Regel) (k : Fristkalender) (t tag : Tag) :
    Monoton (fun w : Wertung => (r.ende { k with karfreitagNotifiziert := w } t).rechtzeitig tag) := by
  intro a a' h
  exact rechtzeitig_monoton_ende tag _ _ (ende_frueh_le_spaet r { k with karfreitagNotifiziert := a } t)
    (ende_monoton r k t a a' h)

/-- **Exaktheit der Rechtzeitigkeit:** Ist die Antwort offen, gibt es zwei Entscheidungen der Notifikation mit entschiedenen, verschiedenen
    Antworten (`ja` und `nein`). -/
theorem rechtzeitig_exakt (r : Regel) (k : Fristkalender) (t tag : Tag) :
    Exakt (fun w : Wertung => (r.ende { k with karfreitagNotifiziert := w } t).rechtzeitig tag) := by
  intro w hnot
  have hw : w = .offen := Classical.byContradiction fun hne => by
    obtain ⟨x, hx⟩ := ende_entschieden r { k with karfreitagNotifiziert := w } t hne
    apply hnot
    show (r.ende { k with karfreitagNotifiziert := w } t).rechtzeitig tag ≠ .offen
    rw [hx]
    simp only [Ende.rechtzeitig, Wertung.ofBool]
    cases decide (tag ≤ x) <;> simp
  subst hw
  have hl : r.verschiebe k false t < tag ∧ tag ≤ r.verschiebe k true t := by
    by_cases hq : r.verschiebe k false t = r.verschiebe k true t
    · exfalso
      apply hnot
      show (r.ende { k with karfreitagNotifiziert := .offen } t).rechtzeitig tag ≠ .offen
      rw [ende_mit_offen]
      simp only [Ende.aus, hq, ite_true, Ende.rechtzeitig, Wertung.ofBool]
      cases decide (tag ≤ r.verschiebe k true t) <;> simp
    · by_cases h1 : tag ≤ r.verschiebe k false t
      · exfalso
        apply hnot
        show (r.ende { k with karfreitagNotifiziert := .offen } t).rechtzeitig tag ≠ .offen
        rw [ende_mit_offen]; simp [Ende.aus, hq, Ende.rechtzeitig, h1]
      · by_cases h2 : r.verschiebe k true t < tag
        · exfalso
          apply hnot
          show (r.ende { k with karfreitagNotifiziert := .offen } t).rechtzeitig tag ≠ .offen
          rw [ende_mit_offen]; simp [Ende.aus, hq, Ende.rechtzeitig, h1, h2]
        · exact ⟨Nat.lt_of_not_le h1, Nat.le_of_not_lt h2⟩
  obtain ⟨h1, h2⟩ := hl
  have h1' : ¬ tag ≤ r.verschiebe k false t := Nat.not_le.mpr h1
  refine ⟨.ja, .nein, Or.inl rfl, Or.inl rfl, ?_, ?_, ?_⟩
  · show Wertung.ofBool (decide (tag ≤ r.verschiebe k true t)) ≠ .offen
    simp [h2, Wertung.ofBool]
  · show Wertung.ofBool (decide (tag ≤ r.verschiebe k false t)) ≠ .offen
    simp [h1', Wertung.ofBool]
  · show ¬ Wertung.Verfeinert (Wertung.ofBool (decide (tag ≤ r.verschiebe k true t)))
      (Wertung.ofBool (decide (tag ≤ r.verschiebe k false t)))
    simp [h2, h1', Wertung.ofBool, Wertung.Verfeinert]

/-- **Frühestes Ende unter Art 5 nie vor dem Ende unter § 903 Satz 3:** Jede Handlung, die nach der Rechnung des § 903 Satz 3 ABGB (nur Sonntag und
    anerkannter Feiertag) rechtzeitig ist, ist es auch unter Art 5, gleich wie der Karfreitag gewertet wird. -/
theorem ende_abgb903_le_art5_frueh (k : Fristkalender) (kf : Bool) (t : Tag) :
    Regel.abgb903.verschiebe k kf t ≤ (Regel.art5.ende k t).frueh := by
  have e1 : Regel.abgb903.verschiebe k kf t = Regel.abgb903.verschiebe k false t := rfl
  have h1 := ende_abgb903_le_art5 k false t
  have h2 := verschiebe_false_le_true Regel.art5 k t
  rw [e1]
  rcases hk : k.karfreitagNotifiziert
  · rw [ende_ja Regel.art5 k t hk]; exact Nat.le_trans h1 h2
  · rw [ende_nein Regel.art5 k t hk]; exact h1
  · rw [ende_offen Regel.art5 k t hk, aus_frueh]; exact h1

/-- Bis zum frühesten möglichen Ende ist eine Handlung rechtzeitig (`ja`). -/
theorem rechtzeitig_ja_wenn_le_frueh (e : Ende) (tag : Tag) (h : tag ≤ e.frueh) : e.rechtzeitig tag = .ja := by
  cases e with
  | am t =>
    have h' : tag ≤ t := h
    simp [Ende.rechtzeitig, Wertung.ofBool, h']
  | offen f s =>
    have h' : tag ≤ f := h
    simp [Ende.rechtzeitig, h']

/-- Nach dem spätesten möglichen Ende ist eine Handlung verspätet (`nein`); für Enden mit `frueh ≤ spaet`. -/
theorem rechtzeitig_nein_wenn_spaet_lt (e : Ende) (tag : Tag) (hfs : e.frueh ≤ e.spaet) (h : e.spaet < tag) :
    e.rechtzeitig tag = .nein := by
  cases e with
  | am t =>
    have h' : ¬ tag ≤ t := Nat.not_le.mpr h
    simp [Ende.rechtzeitig, Wertung.ofBool, h']
  | offen f s =>
    have h' : s < tag := h
    have h'' : ¬ tag ≤ f := Nat.not_le.mpr (Nat.lt_of_le_of_lt hfs h')
    simp [Ende.rechtzeitig, h', h'']

/-- Umkehrung: Ist eine Handlung am Tag `tag` verspätet (`nein`), liegt `tag` nach dem spätesten möglichen Ende. -/
theorem spaet_lt_of_rechtzeitig_nein (e : Ende) (tag : Tag) (h : e.rechtzeitig tag = .nein) : e.spaet < tag := by
  cases e with
  | am t =>
    by_cases hh : tag ≤ t
    · simp [Ende.rechtzeitig, Wertung.ofBool, hh] at h
    · exact Nat.lt_of_not_le hh
  | offen f s =>
    by_cases h1 : tag ≤ f
    · simp [Ende.rechtzeitig, h1] at h
    · by_cases h2 : s < tag
      · exact h2
      · simp [Ende.rechtzeitig, h1, h2] at h

/-- Umkehrung: Ist eine Handlung am Tag `tag` rechtzeitig (`ja`), liegt `tag` nicht nach dem frühesten möglichen Ende. -/
theorem le_frueh_of_rechtzeitig_ja (e : Ende) (tag : Tag) (h : e.rechtzeitig tag = .ja) : tag ≤ e.frueh := by
  cases e with
  | am t =>
    by_cases hh : tag ≤ t
    · exact hh
    · simp [Ende.rechtzeitig, Wertung.ofBool, hh] at h
  | offen f s =>
    by_cases h1 : tag ≤ f
    · exact h1
    · by_cases h2 : s < tag
      · simp [Ende.rechtzeitig, h1, h2] at h
      · simp [Ende.rechtzeitig, h1, h2] at h

/-! ## Sätze: Abbedingung und die Fristfunktion -/

/-- **Abbedungen oder gesetzlich abweichend (`Regel.keine`): keine Verschiebung.** -/
theorem verschiebe_keine (k : Fristkalender) (kf : Bool) (t : Tag) : Regel.keine.verschiebe k kf t = t := by
  have : maxVerschiebung = 13 + 1 := rfl
  unfold Regel.verschiebe
  rw [this]
  exact verschiebeP_werktag_bleibt _ 13 t (by simp [Regel.frei])

/-- **Das Fristende unter `Regel.keine` ist das rechnerische Ende**, auch bei offener Notifikation des Karfreitags. -/
theorem ende_keine (k : Fristkalender) (t : Tag) : Regel.keine.ende k t = .am t := by
  rcases hk : k.karfreitagNotifiziert
  · rw [ende_ja _ k t hk, verschiebe_keine]
  · rw [ende_nein _ k t hk, verschiebe_keine]
  · rw [ende_offen _ k t hk, verschiebe_keine, verschiebe_keine]; simp [Ende.aus]

/-- **Kette der Regeln (keine, § 903):** Ohne Verschiebung endet eine Frist nie später als unter § 903 Satz 3 ABGB nach seinem Wortlaut. -/
theorem ende_keine_le_abgb903 (k : Fristkalender) (kf : Bool) (t : Tag) :
    Regel.keine.verschiebe k kf t ≤ Regel.abgb903.verschiebe k kf t := by
  rw [verschiebe_keine]
  exact verschiebe_nie_frueher _ _ _ _

/-- *Ausgewiesen (Entfaltung der Definition `Fristfunktion.ende`, `rfl`):* Bei einer Zeitablauf-Frist ist das Ende das rechnerische (Erläuternder Bericht Nr 30). Das ist die Modellierung, kein Beweis
    der Rechtslage; die Einordnung trägt der Bericht. -/
theorem zeitablauf_ende (k : Fristkalender) (t : Tag) : Fristfunktion.zeitablauf.ende k t = .am t := rfl

/-- *Ausgewiesen (fast definitorisch; folgt aus `ende_keine`):* Zeitablauf und Abbedingung haben dasselbe Ende (das rechnerische); `Lagergeschaeft` rechnet mit `Regel.keine` direkt, das ist dieselbe Frist. -/
theorem zeitablauf_eq_keine (k : Fristkalender) (t : Tag) :
    Fristfunktion.zeitablauf.ende k t = (Fristfunktion.handlung .keine).ende k t := by
  show Ende.am t = Regel.keine.ende k t
  rw [ende_keine]

/-- *Ausgewiesen (Entfaltung der Definition `Fristfunktion.ende`):* Das späteste Ende einer Rückwärtsfrist ist das rechnerische, nie ein späterer Tag. Dass der nächste Werktag keine Lesart ist, gilt per
    Konstruktion des Modells; den Beleg liefern 10 ObS 90/20p (§ 903 Satz 3 betrifft vorwärts berechnete Fristen) und Art 1 Abs 1 letzter Satz EuFrÜb, nicht dieser Satz. -/
theorem rueckwaerts_spaet (k : Fristkalender) (t : Tag) : (Fristfunktion.rueckwaerts.ende k t).spaet = t :=
  aus_spaet _ _

/-- *Ausgewiesen (Entfaltung der Definition `Fristfunktion.ende`):* Das früheste Ende einer Rückwärtsfrist ist der vorangehende Werktag. -/
theorem rueckwaerts_frueh (k : Fristkalender) (t : Tag) :
    (Fristfunktion.rueckwaerts.ende k t).frueh = vorangehenderWerktag k t :=
  aus_frueh _ _

/-- **Beide Enden einer Rückwärtsfrist liegen nie nach dem rechnerischen Ende** (für jedes `t`; folgt aus `vorangehenderWerktag_le`, die Rückwärtsrechnung rückt nie vor). -/
theorem rueckwaerts_nie_spaeter (k : Fristkalender) (t : Tag) :
    (Fristfunktion.rueckwaerts.ende k t).frueh ≤ t ∧ (Fristfunktion.rueckwaerts.ende k t).spaet ≤ t := by
  rw [rueckwaerts_frueh, rueckwaerts_spaet]
  exact ⟨vorangehenderWerktag_le k t, Nat.le_refl _⟩

/-- **Rückwärtsfrist, Handlung nach dem rechnerischen Ende:** verspätet (`nein`), auch wenn das rechnerische Ende auf einen freien Tag fällt. -/
theorem rueckwaerts_nach_rechnerisch_verspaetet (k : Fristkalender) (t tag : Tag) (h : t < tag) :
    (Fristfunktion.rueckwaerts.ende k t).rechtzeitig tag = .nein := by
  apply rechtzeitig_nein_wenn_spaet_lt
  · rw [rueckwaerts_frueh, rueckwaerts_spaet]; exact vorangehenderWerktag_le k t
  · rw [rueckwaerts_spaet]; exact h

/-- **Rückwärtsfrist, Handlung bis zum vorangehenden Werktag:** rechtzeitig (`ja`). -/
theorem rueckwaerts_bis_vorangehendem_werktag (k : Fristkalender) (t tag : Tag) (h : tag ≤ vorangehenderWerktag k t) :
    (Fristfunktion.rueckwaerts.ende k t).rechtzeitig tag = .ja := by
  apply rechtzeitig_ja_wenn_le_frueh
  rw [rueckwaerts_frueh]; exact h

/-- **Rückwärtsfrist, Ende an einem Samstag:** Beide Lesarten (spiegelbildliches § 903 Satz 3, das den Samstag nicht nennt, und die Lehrmeinung ohne Wirkung des freien Tages, Annahme 8)
    lassen das Ende auf dem Samstag; das Modell liefert dann `Ende.am`, nicht `offen`. Ist der Samstag ein anerkannter Feiertag, gilt der Satz nicht (Voraussetzung `hf`). -/
theorem samstag_rueckwaerts (k : Fristkalender) (t : Tag) (hs : wtNr t = 5) (hf : anerkannterFeiertag k t = false) :
    Fristfunktion.rueckwaerts.ende k t = .am t := by
  have h : Regel.abgb903.frei k false t = false := by simp [Regel.frei, hs, hf]
  show Ende.aus (vorangehenderWerktag k t) t = .am t
  rw [vorangehenderWerktag_werktag k t h]
  simp [Ende.aus]

/-- **Vorwärts mit Handlung:** Das früheste Ende liegt nie vor dem rechnerischen Ende (Verschiebung nie rückwärts), gleich welche Regel. -/
theorem handlung_nie_frueher (r : Regel) (k : Fristkalender) (t : Tag) :
    t ≤ ((Fristfunktion.handlung r).ende k t).frueh :=
  ende_frueh_nie_frueher r k t

/-- **Der vorangehende nicht freie Tag nach § 33 Abs 2 AVG liegt nie nach dem rechnerischen Ende.** -/
theorem vorangehenderTagAvg_le (k : Fristkalender) (t : Tag) : vorangehenderTagAvg k t ≤ t :=
  rueckVerschiebeP_le _ _ _

/-- **Zurückberechnet gegenüber der Behörde: Das späteste Ende ist das rechnerische** (ausgewiesen, entfaltet die Definition). -/
theorem rueckwaertsBehoerde_spaet (k : Fristkalender) (t : Tag) : (Fristfunktion.rueckwaertsBehoerde.ende k t).spaet = t :=
  aus_spaet _ _

/-- **Zurückberechnet gegenüber der Behörde, Grenztage:** Samstag (12. 6. 2027), Karfreitag (26. 3. 2027) und 24. Dezember (2027, ein Freitag)
    sind zwischen dem vorangehenden nicht freien Tag und dem rechnerischen Tag offen; ein Freitag, 11. 6. 2027, steht fest; unter `rueckwaerts`
    stünde der Samstag fest. -/
theorem rueckwaertsBehoerde_grenztage :
    Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (tagNr 2027 6 12) = .offen (tagNr 2027 6 11) (tagNr 2027 6 12) ∧
    Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (tagNr 2027 6 13) = .offen (tagNr 2027 6 11) (tagNr 2027 6 13) ∧
    Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (tagNr 2027 3 26) = .offen (tagNr 2027 3 25) (tagNr 2027 3 26) ∧
    Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (tagNr 2027 12 24) = .offen (tagNr 2027 12 23) (tagNr 2027 12 24) ∧
    Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (tagNr 2027 6 11) = .am (tagNr 2027 6 11) ∧
    Fristfunktion.rueckwaerts.ende (argKalender .offen) (tagNr 2027 6 12) = .am (tagNr 2027 6 12) := by
  decide +kernel

/-! ## Beispiele -/

/-- **Die Regeln an Freitag bis Montag und am Feiertag (Dezember 2026, Gegenbeispiele auf beiden Seiten):** Ein Ende am Freitag, 4. 12., oder am
    Montag, 7. 12., bleibt in jeder Regel; am Samstag, 5. 12., rückt es unter `abgb903` nicht (5. 12.), unter `art5`, `avg33` und `zpo126` auf den
    Montag, 7. 12.; am Sonntag, 6. 12. rückt es in jeder Regel auf den Montag; der Feiertag Dienstag, 8. 12., rückt in jeder Regel auf den
    9. 12.; der 24. 12. (Donnerstag) rückt nur unter `avg33` (auf Montag, 28. 12.). Der Kalender hat die Notifikation des Karfreitags offen;
    keiner dieser Tage hängt davon ab. -/
theorem ende_beispiele_dezember_2026 :
    -- Freitag, 4. 12.
    Regel.abgb903.ende kalender2026 (tagNr 2026 12 4) = .am (tagNr 2026 12 4) ∧
    Regel.art5.ende kalender2026 (tagNr 2026 12 4) = .am (tagNr 2026 12 4) ∧
    Regel.avg33.ende kalender2026 (tagNr 2026 12 4) = .am (tagNr 2026 12 4) ∧
    Regel.zpo126.ende kalender2026 (tagNr 2026 12 4) = .am (tagNr 2026 12 4) ∧
    -- Samstag, 5. 12.
    Regel.abgb903.ende kalender2026 (tagNr 2026 12 5) = .am (tagNr 2026 12 5) ∧
    Regel.art5.ende kalender2026 (tagNr 2026 12 5) = .am (tagNr 2026 12 7) ∧
    Regel.avg33.ende kalender2026 (tagNr 2026 12 5) = .am (tagNr 2026 12 7) ∧
    Regel.zpo126.ende kalender2026 (tagNr 2026 12 5) = .am (tagNr 2026 12 7) ∧
    -- Sonntag, 6. 12.
    Regel.abgb903.ende kalender2026 (tagNr 2026 12 6) = .am (tagNr 2026 12 7) ∧
    Regel.art5.ende kalender2026 (tagNr 2026 12 6) = .am (tagNr 2026 12 7) ∧
    Regel.avg33.ende kalender2026 (tagNr 2026 12 6) = .am (tagNr 2026 12 7) ∧
    Regel.zpo126.ende kalender2026 (tagNr 2026 12 6) = .am (tagNr 2026 12 7) ∧
    -- Montag, 7. 12.
    Regel.abgb903.ende kalender2026 (tagNr 2026 12 7) = .am (tagNr 2026 12 7) ∧
    Regel.art5.ende kalender2026 (tagNr 2026 12 7) = .am (tagNr 2026 12 7) ∧
    -- Feiertag Dienstag, 8. 12.
    Regel.abgb903.ende kalender2026 (tagNr 2026 12 8) = .am (tagNr 2026 12 9) ∧
    Regel.art5.ende kalender2026 (tagNr 2026 12 8) = .am (tagNr 2026 12 9) ∧
    Regel.avg33.ende kalender2026 (tagNr 2026 12 8) = .am (tagNr 2026 12 9) ∧
    Regel.zpo126.ende kalender2026 (tagNr 2026 12 8) = .am (tagNr 2026 12 9) ∧
    -- 24. 12. (Donnerstag)
    Regel.abgb903.ende kalender2026 (tagNr 2026 12 24) = .am (tagNr 2026 12 24) ∧
    Regel.art5.ende kalender2026 (tagNr 2026 12 24) = .am (tagNr 2026 12 24) ∧
    Regel.avg33.ende kalender2026 (tagNr 2026 12 24) = .am (tagNr 2026 12 28) ∧
    Regel.zpo126.ende kalender2026 (tagNr 2026 12 24) = .am (tagNr 2026 12 24) := by
  decide

/-- **Karfreitag 2026 (3. April), Gegenbeispiele auf beiden Seiten:** Samstag, Sonntag und Ostermontag (6. April) folgen, dann der Dienstag,
    7. April. Bei offener Notifikation ist das Ende unter `art5` offen (3. oder 7. April); ist sie gegeben, der 7. April; ist sie nicht gegeben,
    der 3. April. Unter `abgb903` (Karfreitag kein anerkannter Feiertag) bleibt es am 3. April, unter `avg33` und `zpo126` (Karfreitag im Wortlaut)
    rückt es auf den 7. April, auch bei offener Notifikation. Die Rechtzeitigkeit folgt: am 3. April `ja`, am 4. bis 7. April `offen`, am
    8. April `nein`. -/
theorem karfreitag_ende_beispiele :
    Regel.art5.ende kalender2026 (tagNr 2026 4 3) = .offen (tagNr 2026 4 3) (tagNr 2026 4 7) ∧
    Regel.art5.ende (kalender2026Mit .ja) (tagNr 2026 4 3) = .am (tagNr 2026 4 7) ∧
    Regel.art5.ende (kalender2026Mit .nein) (tagNr 2026 4 3) = .am (tagNr 2026 4 3) ∧
    Regel.abgb903.ende kalender2026 (tagNr 2026 4 3) = .am (tagNr 2026 4 3) ∧
    Regel.avg33.ende kalender2026 (tagNr 2026 4 3) = .am (tagNr 2026 4 7) ∧
    Regel.zpo126.ende kalender2026 (tagNr 2026 4 3) = .am (tagNr 2026 4 7) ∧
    (Regel.art5.ende kalender2026 (tagNr 2026 4 3)).rechtzeitig (tagNr 2026 4 3) = .ja ∧
    (Regel.art5.ende kalender2026 (tagNr 2026 4 3)).rechtzeitig (tagNr 2026 4 4) = .offen ∧
    (Regel.art5.ende kalender2026 (tagNr 2026 4 3)).rechtzeitig (tagNr 2026 4 7) = .offen ∧
    (Regel.art5.ende kalender2026 (tagNr 2026 4 3)).rechtzeitig (tagNr 2026 4 8) = .nein ∧
    -- Donnerstag, 2. April: kein Karfreitag in den Tagen danach? (Der Karfreitag liegt einen Tag später, aber der Donnerstag ist ein Werktag.)
    Regel.art5.ende kalender2026 (tagNr 2026 4 2) = .am (tagNr 2026 4 2) ∧
    -- Samstag, 4. April: Ostersamstag, die Wertung zum Karfreitag ändert nichts
    Regel.art5.ende kalender2026 (tagNr 2026 4 4) = .am (tagNr 2026 4 7) := by
  decide

/-- **Außerhalb der Liste (`kalender2026` gilt nur für 2026 und 2027; hier der Kalender des ARG, `argKalender`, für jedes Jahr), Gegenbeispiele auf beiden Seiten:**
    Karfreitag 2028 ist der 14. April (Freitag); es folgen Samstag, Sonntag und Ostermontag (17. April), der Dienstag 18. April ist der erste Werktag. Unter `abgb903`
    bleibt es am 14. April; unter `avg33` und `zpo126` (die den Karfreitag im Wortlaut nennen, auch außerhalb der Liste) rückt es auf den 18. April; unter `art5` ist es offen
    (14. oder 18. April), bei gegebener Notifikation der 18., bei nicht gegebener der 14. April. Der 1. Mai 2028 (Montag, Staatsfeiertag) rückt in jeder Regel auf den 2. Mai.
    Der 24. Dezember 2029 (Montag) rückt nur unter `avg33` (auf Donnerstag, 27. Dezember, nach den beiden Weihnachtsfeiertagen), in den anderen Regeln bleibt er. -/
theorem ende_ausserhalb_der_liste :
    -- Karfreitag 2028 (14. 4.)
    Regel.abgb903.ende (argKalender .offen) (tagNr 2028 4 14) = .am (tagNr 2028 4 14) ∧
    Regel.art5.ende (argKalender .offen) (tagNr 2028 4 14) = .offen (tagNr 2028 4 14) (tagNr 2028 4 18) ∧
    Regel.art5.ende (argKalender .ja) (tagNr 2028 4 14) = .am (tagNr 2028 4 18) ∧
    Regel.art5.ende (argKalender .nein) (tagNr 2028 4 14) = .am (tagNr 2028 4 14) ∧
    Regel.avg33.ende (argKalender .offen) (tagNr 2028 4 14) = .am (tagNr 2028 4 18) ∧
    Regel.zpo126.ende (argKalender .offen) (tagNr 2028 4 14) = .am (tagNr 2028 4 18) ∧
    -- Donnerstag, 13. 4. 2028: bleibt (Gegenseite)
    Regel.zpo126.ende (argKalender .offen) (tagNr 2028 4 13) = .am (tagNr 2028 4 13) ∧
    -- 1. Mai 2028 (Montag, Feiertag)
    Regel.abgb903.ende (argKalender .offen) (tagNr 2028 5 1) = .am (tagNr 2028 5 2) ∧
    Regel.art5.ende (argKalender .offen) (tagNr 2028 5 1) = .am (tagNr 2028 5 2) ∧
    Regel.avg33.ende (argKalender .offen) (tagNr 2028 5 1) = .am (tagNr 2028 5 2) ∧
    Regel.zpo126.ende (argKalender .offen) (tagNr 2028 5 1) = .am (tagNr 2028 5 2) ∧
    -- 24. 12. 2029 (Montag)
    Regel.abgb903.ende (argKalender .offen) (tagNr 2029 12 24) = .am (tagNr 2029 12 24) ∧
    Regel.art5.ende (argKalender .offen) (tagNr 2029 12 24) = .am (tagNr 2029 12 24) ∧
    Regel.zpo126.ende (argKalender .offen) (tagNr 2029 12 24) = .am (tagNr 2029 12 24) ∧
    Regel.avg33.ende (argKalender .offen) (tagNr 2029 12 24) = .am (tagNr 2029 12 27) := by
  decide

/-- **Alle Tage im Dezember 2026 hängen nicht vom Karfreitag ab:** Für jedes rechnerische Ende von 1. bis 31. Dezember 2026 ist das Fristende bei
    jeder Regel mit offener Notifikation entschieden (`Ende.am`); nur der Karfreitag macht es offen. -/
theorem dezember_2026_nie_offen :
    (List.range 31).all (fun i =>
      match Regel.art5.ende kalender2026 (tagNr 2026 12 1 + i) with
      | .am _ => true
      | .offen _ _ => false) = true := by
  decide

/-- **Der Kalender des ARG:** Die Liste `kalender2026` besteht für die Jahre 2026 und 2027 genau aus den dreizehn Feiertagen des § 7 Abs 2 ARG
    (`ARG.Feiertage.feiertage`) je Jahr, dem Karfreitag (`istKarfreitag`) und dem 24. Dezember. -/
theorem kalender2026_wie_arg :
    (ARG.Feiertage.feiertage 2026 ++ ARG.Feiertage.feiertage 2027).all
      (fun t => AVG.Fristen.kalender2026.freieTage.contains t && !AVG.Fristen.kalender2026.keineFeiertage.contains t) = true ∧
    AVG.Fristen.kalender2026.freieTage.all
      (fun t => (ARG.Feiertage.feiertage 2026 ++ ARG.Feiertage.feiertage 2027).contains t || istKarfreitag t || istHeiligerAbend t) = true ∧
    AVG.Fristen.kalender2026.keineFeiertage.all (fun t => istKarfreitag t || istHeiligerAbend t) = true ∧
    AVG.Fristen.kalender2026.freieTage.length = 30 := by
  decide

private theorem ofTag_jahr_2026_2027 (t : Tag) (h1 : tagNr 2026 1 1 ≤ t) (h2 : t ≤ tagNr 2027 12 31) :
    (t < tagNr 2027 1 1 ∧ (Datum.ofTag t).jahr = 2026) ∨
    (tagNr 2027 1 1 ≤ t ∧ (Datum.ofTag t).jahr = 2027) := by
  have h26 : tagNr 2026 1 1 = Datum.tageVorJahr 2026 := by decide
  have h27 : tagNr 2027 1 1 = Datum.tageVorJahr 2027 := by decide
  have h28 : tagNr 2027 12 31 + 1 = Datum.tageVorJahr 2028 := by decide
  have ht1 : Datum.tageVorJahr 2026 ≤ t := by rw [← h26]; exact h1
  have ht2 : t < Datum.tageVorJahr 2028 := by rw [← h28]; exact Nat.lt_succ_of_le h2
  obtain ⟨hj2000, hlo, hhi⟩ := Datum.ofTagJahr_spec t
  have hj_eq : (Datum.ofTag t).jahr = Datum.ofTagJahr t := rfl
  rw [hj_eq]
  generalize Datum.ofTagJahr t = j at hj2000 hlo hhi
  have hge : 2026 ≤ j := by
    by_cases hlt : j < 2026
    · have hm := Datum.tageVorJahr_mono (j + 1) 2026 (by omega) (by omega)
      omega
    · omega
  have hle : j ≤ 2027 := by
    by_cases hgt : 2027 < j
    · have hm := Datum.tageVorJahr_mono 2028 j (by omega) (by omega)
      exact absurd (Nat.lt_of_le_of_lt (Nat.le_trans hm hlo) ht2) (Nat.lt_irrefl _)
    · omega
  by_cases hlt27 : t < tagNr 2027 1 1
  · left
    refine ⟨hlt27, ?_⟩
    have hlt27' : t < Datum.tageVorJahr 2027 := by rw [← h27]; exact hlt27
    by_cases hj26 : j = 2026
    · exact hj26
    · have hj27 : j = 2027 := by omega
      subst hj27
      exact absurd hlt27' (Nat.not_lt.mpr hlo)
  · right
    have hge27 : tagNr 2027 1 1 ≤ t := Nat.le_of_not_lt hlt27
    refine ⟨hge27, ?_⟩
    have hge27' : Datum.tageVorJahr 2027 ≤ t := by rw [← h27]; exact hge27
    by_cases hj27 : j = 2027
    · exact hj27
    · have hj26 : j = 2026 := by omega
      subst hj26
      exact absurd hhi (Nat.not_lt.mpr hge27')

private theorem kalender2026_feiertage_listen :
    AVG.Fristen.kalender2026.freieTage.all
      (fun t => AVG.Fristen.kalender2026.keineFeiertage.contains t ||
        (ARG.Feiertage.feiertage 2026 ++ ARG.Feiertage.feiertage 2027).contains t) = true ∧
    (ARG.Feiertage.feiertage 2026).all (fun t => decide (t < tagNr 2027 1 1)) = true ∧
    (ARG.Feiertage.feiertage 2027).all (fun t => decide (tagNr 2027 1 1 ≤ t)) = true ∧
    (ARG.Feiertage.feiertage 2026 ++ ARG.Feiertage.feiertage 2027).all (fun t => !istHeiligerAbend t) = true := by
  decide

private theorem arg_feiertag_eq_kalender2026 (t : Tag) (h1 : tagNr 2026 1 1 ≤ t) (h2 : t ≤ tagNr 2027 12 31) :
    ARG.Feiertage.istFeiertag (Datum.ofTag t) =
      (AVG.Fristen.kalender2026.freieTage.contains t && !AVG.Fristen.kalender2026.keineFeiertage.contains t) := by
  unfold ARG.Feiertage.istFeiertag
  dsimp only [AVG.Fristen.Datum.toTag]
  rw [Datum.toTag_ofTag]
  have hJahr := ofTag_jahr_2026_2027 t h1 h2
  have hL := kalender2026_feiertage_listen
  have hW := kalender2026_wie_arg
  apply Bool.eq_iff_iff.mpr
  constructor
  · intro hArg
    have hIn : (ARG.Feiertage.feiertage 2026 ++ ARG.Feiertage.feiertage 2027).contains t = true := by
      rcases hJahr with ⟨_, hj⟩ | ⟨_, hj⟩
      · rw [hj] at hArg
        rw [List.contains_iff_exists_mem_beq] at hArg ⊢
        obtain ⟨x, hx, heq⟩ := hArg
        exact ⟨x, List.mem_append_left _ hx, heq⟩
      · rw [hj] at hArg
        rw [List.contains_iff_exists_mem_beq] at hArg ⊢
        obtain ⟨x, hx, heq⟩ := hArg
        exact ⟨x, List.mem_append_right _ hx, heq⟩
    rw [List.contains_iff_exists_mem_beq] at hIn
    obtain ⟨x, hx, heq⟩ := hIn
    have hxt : t = x := beq_iff_eq.mp heq
    subst hxt
    exact List.all_eq_true.mp hW.1 t hx
  · intro hKal
    simp only [Bool.and_eq_true, Bool.not_eq_true'] at hKal
    have hMem : t ∈ AVG.Fristen.kalender2026.freieTage := by
      have ⟨x, hx, heq⟩ := List.contains_iff_exists_mem_beq.mp hKal.1
      have hxt : t = x := beq_iff_eq.mp heq
      rwa [hxt]
    have hOr := List.all_eq_true.mp hL.1 t hMem
    simp only [hKal.2, Bool.false_or] at hOr
    have ⟨x, hx, heq⟩ := List.contains_iff_exists_mem_beq.mp hOr
    have hxt : t = x := beq_iff_eq.mp heq
    subst hxt
    rcases List.mem_append.mp hx with h26 | h27
    · have hlt : t < tagNr 2027 1 1 := of_decide_eq_true (List.all_eq_true.mp hL.2.1 t h26)
      rcases hJahr with ⟨_, hj⟩ | ⟨hge, _⟩
      · rw [hj]
        exact List.contains_iff_exists_mem_beq.mpr ⟨t, h26, beq_self_eq_true t⟩
      · exact absurd hlt (Nat.not_lt.mpr hge)
    · have hge : tagNr 2027 1 1 ≤ t := of_decide_eq_true (List.all_eq_true.mp hL.2.2.1 t h27)
      rcases hJahr with ⟨hlt, _⟩ | ⟨_, hj⟩
      · exact absurd hlt (Nat.not_lt.mpr hge)
      · rw [hj]
        exact List.contains_iff_exists_mem_beq.mpr ⟨t, h27, beq_self_eq_true t⟩

private theorem frei_kalender2026_eq_argKalender (r : Regel) (w : Wertung) (kf : Bool) (t : Tag)
    (h1 : tagNr 2026 1 1 ≤ t) (h2 : t ≤ tagNr 2027 12 31) :
    r.frei (kalender2026Mit w) kf t = r.frei (argKalender w) kf t := by
  have hF := arg_feiertag_eq_kalender2026 t h1 h2
  have hW := kalender2026_wie_arg
  have hL := kalender2026_feiertage_listen
  cases r with
  | keine => simp only [Regel.frei]
  | abgb903 =>
    simp only [Regel.frei, anerkannterFeiertag, kalender2026Mit, argKalender, List.contains_nil,
      Bool.false_or, Bool.false_and, Bool.or_false, hF]
  | art5 =>
    simp only [Regel.frei, anerkannterFeiertag, kalender2026Mit, argKalender, List.contains_nil,
      Bool.false_or, Bool.false_and, Bool.or_false, hF]
  | avg33 =>
    have hh : heiligabendAvgFreiAb ≤ t := Nat.le_trans (by decide : heiligabendAvgFreiAb ≤ tagNr 2026 1 1) h1
    have hsonder : AVG.Fristen.kalender2026.keineFeiertage.contains t = true →
        istKarfreitag t = true ∨ istHeiligerAbend t = true := by
      intro hc
      have hmem : t ∈ AVG.Fristen.kalender2026.keineFeiertage := by
        have ⟨x, hx, heq⟩ := List.contains_iff_exists_mem_beq.mp hc
        have hxt : t = x := beq_iff_eq.mp heq
        rwa [hxt]
      exact Bool.or_eq_true _ _ |>.mp (List.all_eq_true.mp hW.2.2.1 t hmem)
    simp only [Regel.frei, anerkannterFeiertag, kalender2026Mit, argKalender, List.contains_nil, Bool.false_and,
      Bool.or_false, Bool.false_or, hF, hh, decide_true, Bool.and_true]
    cases h3 : AVG.Fristen.kalender2026.freieTage.contains t <;>
      cases h4 : AVG.Fristen.kalender2026.keineFeiertage.contains t <;>
      cases h5 : istKarfreitag t <;> cases h6 : istHeiligerAbend t <;> simp_all
  | bao108 =>
    have hsonder : AVG.Fristen.kalender2026.keineFeiertage.contains t = true →
        istKarfreitag t = true ∨ istHeiligerAbend t = true := by
      intro hc
      have hmem : t ∈ AVG.Fristen.kalender2026.keineFeiertage := by
        have ⟨x, hx, heq⟩ := List.contains_iff_exists_mem_beq.mp hc
        have hxt : t = x := beq_iff_eq.mp heq
        rwa [hxt]
      exact Bool.or_eq_true _ _ |>.mp (List.all_eq_true.mp hW.2.2.1 t hmem)
    simp only [Regel.frei, anerkannterFeiertag, kalender2026Mit, argKalender, List.contains_nil, Bool.false_and,
      Bool.or_false, Bool.false_or, hF]
    cases h3 : AVG.Fristen.kalender2026.freieTage.contains t <;>
      cases h4 : AVG.Fristen.kalender2026.keineFeiertage.contains t <;>
      cases h5 : istKarfreitag t <;> cases h6 : istHeiligerAbend t <;> simp_all
  | zpo126 =>
    simp only [Regel.frei, kalender2026Mit, argKalender, List.contains_nil, Bool.false_and,
      Bool.or_false, hF]
    apply Bool.eq_iff_iff.mpr
    simp only [Bool.or_eq_true, Bool.and_eq_true, Bool.not_eq_true']
    constructor
    · rintro ((hw | ⟨hft, hnha⟩) | hkf)
      · exact Or.inl (Or.inl hw)
      · by_cases hnf : AVG.Fristen.kalender2026.keineFeiertage.contains t = false
        · exact Or.inl (Or.inr ⟨hft, hnf⟩)
        · have hkfMem : t ∈ AVG.Fristen.kalender2026.keineFeiertage := by
            have hkt : AVG.Fristen.kalender2026.keineFeiertage.contains t = true := by
              cases h : AVG.Fristen.kalender2026.keineFeiertage.contains t <;> simp_all
            have ⟨x, hx, heq⟩ := List.contains_iff_exists_mem_beq.mp hkt
            have hxt : t = x := beq_iff_eq.mp heq
            rwa [hxt]
          have hkh := Bool.or_eq_true _ _ |>.mp (List.all_eq_true.mp hW.2.2.1 t hkfMem)
          rcases hkh with hk | hh
          · exact Or.inr hk
          · rw [hh] at hnha; cases hnha
      · exact Or.inr hkf
    · rintro ((hw | ⟨hft, hnf⟩) | hkf)
      · exact Or.inl (Or.inl hw)
      · have hMem : t ∈ AVG.Fristen.kalender2026.freieTage := by
          have ⟨x, hx, heq⟩ := List.contains_iff_exists_mem_beq.mp hft
          have hxt : t = x := beq_iff_eq.mp heq
          rwa [hxt]
        have hOr := List.all_eq_true.mp hL.1 t hMem
        simp only [hnf, Bool.false_or] at hOr
        have ⟨x, hx, heq⟩ := List.contains_iff_exists_mem_beq.mp hOr
        have hxt : t = x := beq_iff_eq.mp heq
        subst hxt
        have hnha : istHeiligerAbend t = false := by
          have := List.all_eq_true.mp hL.2.2.2 t hx
          simpa using this
        exact Or.inl (Or.inr ⟨hft, hnha⟩)
      · exact Or.inr hkf

private theorem verschiebeP_congr_bis (fr1 fr2 : Tag → Bool) (a b : Nat)
    (heq : ∀ t, a ≤ t → t ≤ b → fr1 t = fr2 t)
    (hb1 : fr1 b = false) (hb2 : fr2 b = false) :
    ∀ (n t : Nat), a ≤ t → t ≤ b → verschiebeP fr1 n t = verschiebeP fr2 n t := by
  intro n
  induction n with
  | zero => intro t _ _; rfl
  | succ n ih =>
    intro t ha hb
    by_cases htb : t = b
    · subst htb
      simp [verschiebeP, hb1, hb2]
    · have hft : fr1 t = fr2 t := heq t ha hb
      simp only [verschiebeP, hft]
      split
      · exact ih (t + 1) (by omega) (by omega)
      · rfl

private theorem silvester_2027_werktag (r : Regel) (w : Wertung) (kf : Bool) :
    r.frei (kalender2026Mit w) kf (tagNr 2027 12 31) = false ∧
    r.frei (argKalender w) kf (tagNr 2027 12 31) = false := by
  cases r <;> cases w <;> cases kf <;> decide

/-- **Äquivalenz von `kalender2026Mit` und `argKalender` in den Jahren 2026 und 2027:** Für jedes rechnerische
    Fristende vom 1. Jänner 2026 bis zum 31. Dezember 2027 liefern der Listenkalender `kalender2026Mit w` und der
    allgemeine Kalender `argKalender w` unter jeder Regel (`abgb903`, `art5`, `avg33`, `zpo126`) und jeder
    Wertung `w` dasselbe Fristende. Der Beweis nutzt `kalender2026_wie_arg` und den Umstand, dass der 31. Dezember
    2027 ein Werktag (Freitag) ist, sodass keine Verschiebung über das Jahresende 2027 hinausläuft. Für Fristen ab
    2028 ist `argKalender` zu verwenden (`ende_ausserhalb_der_liste`). -/
theorem ende_kalender2026_eq_argKalender (r : Regel) (w : Wertung) (t : Tag)
    (h1 : tagNr 2026 1 1 ≤ t) (h2 : t ≤ tagNr 2027 12 31) :
    r.ende (kalender2026Mit w) t = r.ende (argKalender w) t := by
  have hVerschiebe : ∀ kf, r.verschiebe (kalender2026Mit w) kf t = r.verschiebe (argKalender w) kf t := by
    intro kf
    have ⟨hb1, hb2⟩ := silvester_2027_werktag r w kf
    exact verschiebeP_congr_bis _ _ (tagNr 2026 1 1) (tagNr 2027 12 31)
      (fun u hu1 hu2 => frei_kalender2026_eq_argKalender r w kf u hu1 hu2)
      hb1 hb2 maxVerschiebung t h1 h2
  have hTrue := hVerschiebe true
  have hFalse := hVerschiebe false
  unfold Regel.ende
  cases w with
  | ja => dsimp only [kalender2026Mit, argKalender] at hTrue ⊢; rw [hTrue]
  | nein => dsimp only [kalender2026Mit, argKalender] at hFalse ⊢; rw [hFalse]
  | offen => dsimp only [kalender2026Mit, argKalender] at hTrue hFalse ⊢; rw [hFalse, hTrue]

/-- **Folgerung (`kalender2026` mit offener Notifikation):** Für jedes rechnerische Fristende in 2026 oder 2027
    stimmt `kalender2026` unter jeder Regel mit `argKalender .offen` überein. -/
theorem ende_kalender2026_eq_argKalender_offen (r : Regel) (t : Tag)
    (h1 : tagNr 2026 1 1 ≤ t) (h2 : t ≤ tagNr 2027 12 31) :
    r.ende kalender2026 t = r.ende (argKalender .offen) t :=
  ende_kalender2026_eq_argKalender r .offen t h1 h2

/-- *Ausgewiesen (Entfaltung der Voreinstellung, `rfl`):* Die Voreinstellung von `argKalender` ist die offene Notifikation des Karfreitags (`Wertung.offen`): Wer `argKalender` ohne Wertung verwendet,
    rechnet mit `argKalender .offen`. Der Satz hält die Voreinstellung fest, damit eine Mutation von `.offen` auffällt. -/
theorem argKalender_vorgabe : argKalender = argKalender .offen := rfl

/-- Nicht-Leerheit von `ende_kalender2026_eq_argKalender`: Karfreitag 2026 (3. 4., `art5`), Mariä Empfängnis
    (8. 12. 2026, `abgb903`), 24. Dezember 2027 (`avg33` und `zpo126`) und 31. Dezember 2027 (`art5`). -/
example :
    Regel.art5.ende kalender2026 (tagNr 2026 4 3) = Regel.art5.ende (argKalender .offen) (tagNr 2026 4 3) ∧
    Regel.abgb903.ende (kalender2026Mit .ja) (tagNr 2026 12 8) = Regel.abgb903.ende (argKalender .ja) (tagNr 2026 12 8) ∧
    Regel.avg33.ende kalender2026 (tagNr 2027 12 24) = Regel.avg33.ende (argKalender .offen) (tagNr 2027 12 24) ∧
    Regel.zpo126.ende kalender2026 (tagNr 2027 12 24) = Regel.zpo126.ende (argKalender .offen) (tagNr 2027 12 24) ∧
    Regel.art5.ende kalender2026 (tagNr 2027 12 31) = Regel.art5.ende (argKalender .offen) (tagNr 2027 12 31) :=
  ⟨ende_kalender2026_eq_argKalender_offen .art5 (tagNr 2026 4 3) (by decide) (by decide),
   ende_kalender2026_eq_argKalender .abgb903 .ja (tagNr 2026 12 8) (by decide) (by decide),
   ende_kalender2026_eq_argKalender_offen .avg33 (tagNr 2027 12 24) (by decide) (by decide),
   ende_kalender2026_eq_argKalender_offen .zpo126 (tagNr 2027 12 24) (by decide) (by decide),
   ende_kalender2026_eq_argKalender_offen .art5 (tagNr 2027 12 31) (by decide) (by decide)⟩

/-- **Die Regeln unterscheiden sich am Samstag:** Am Samstag, 5. 12. 2026, endet eine Frist unter `art5` am 7. 12., unter `abgb903` am 5. 12.
    Wer „Samstag verschiebt nicht“ sagt, rechnet nach dem Wortlaut des § 903 Satz 3 ABGB, nicht nach der Voreinstellung des Zivilrechts. -/
theorem samstag_regeln_unterscheiden :
    Regel.zivilrecht = .art5 ∧ wtNr (tagNr 2026 12 5) = 5 ∧
    Regel.zivilrecht.ende kalender2026 (tagNr 2026 12 5) = .am (tagNr 2026 12 7) ∧
    Regel.abgb903.ende kalender2026 (tagNr 2026 12 5) = .am (tagNr 2026 12 5) := by
  decide

/-- Beispiel (Nicht-Leerheit der Rechtzeitigkeit): Klage am Montag, 7. 12. 2026, bei einer Frist, die am Samstag, 5. 12. endet: unter der
    Voreinstellung des Zivilrechts rechtzeitig, nach dem bloßen Wortlaut des § 903 Satz 3 ABGB nicht; am Dienstag, 8. 12. in keiner Regel. -/
theorem rechtzeitig_beispiele :
    (Regel.zivilrecht.ende kalender2026 (tagNr 2026 12 5)).rechtzeitig (tagNr 2026 12 7) = .ja ∧
    (Regel.abgb903.ende kalender2026 (tagNr 2026 12 5)).rechtzeitig (tagNr 2026 12 7) = .nein ∧
    (Regel.zivilrecht.ende kalender2026 (tagNr 2026 12 5)).rechtzeitig (tagNr 2026 12 8) = .nein ∧
    (Regel.abgb903.ende kalender2026 (tagNr 2026 12 5)).rechtzeitig (tagNr 2026 12 8) = .nein := by
  decide

/-- **Die Fristfunktion an den Grenzfällen (Dezember 2026 und Karfreitag 2026, Gegenbeispiele auf beiden Seiten):**
    *Vorwärts, Handlung, Voreinstellung des Zivilrechts* (`Regel.zivilrecht`): Ein Ende am Freitag, 4. 12., bleibt; am Samstag, 5. 12., und am Sonntag, 6. 12., rückt es auf Montag, 7. 12.;
    der Feiertag Dienstag, 8. 12., rückt auf den 9. 12.; der 24. 12. (Donnerstag) rückt nicht; der Karfreitag, 3. 4., ist offen (3. oder 7. 4.).
    *Abbedingung* (`Regel.keine`): Kein Ende rückt. *Zeitablauf*: Kein Ende rückt (Samstag, Sonntag, Feiertag).
    *Rückwärts*: Ein Ende am Freitag, 4. 12., bleibt; am Samstag, 5. 12., bleibt es (beide Lesarten stimmen überein, Annahme 8); am Sonntag, 6. 12., ist es zwischen dem 5. 12. (vorangehender Werktag) und dem
    6. 12. offen; am Feiertag, Dienstag, 8. 12., zwischen dem 7. und dem 8. 12.; nie ist der 7. 12. (der nächste Werktag nach dem Sonntag) ein mögliches Ende; der Karfreitag, 3. 4., ist rückwärts
    nicht offen (er ist kein Feiertag nach dem ARG und Art 5 gilt rückwärts nicht). -/
theorem fristfunktion_beispiele :
    -- vorwärts, Handlung, Zivilrecht
    Fristfunktion.zivilrecht.ende kalender2026 (tagNr 2026 12 4) = .am (tagNr 2026 12 4) ∧
    Fristfunktion.zivilrecht.ende kalender2026 (tagNr 2026 12 5) = .am (tagNr 2026 12 7) ∧
    Fristfunktion.zivilrecht.ende kalender2026 (tagNr 2026 12 6) = .am (tagNr 2026 12 7) ∧
    Fristfunktion.zivilrecht.ende kalender2026 (tagNr 2026 12 8) = .am (tagNr 2026 12 9) ∧
    Fristfunktion.zivilrecht.ende kalender2026 (tagNr 2026 12 24) = .am (tagNr 2026 12 24) ∧
    Fristfunktion.zivilrecht.ende kalender2026 (tagNr 2026 4 3) = .offen (tagNr 2026 4 3) (tagNr 2026 4 7) ∧
    -- Abbedingung
    (Fristfunktion.handlung .keine).ende kalender2026 (tagNr 2026 12 5) = .am (tagNr 2026 12 5) ∧
    (Fristfunktion.handlung .keine).ende kalender2026 (tagNr 2026 12 6) = .am (tagNr 2026 12 6) ∧
    (Fristfunktion.handlung .keine).ende kalender2026 (tagNr 2026 4 3) = .am (tagNr 2026 4 3) ∧
    -- Zeitablauf
    Fristfunktion.zeitablauf.ende kalender2026 (tagNr 2026 12 5) = .am (tagNr 2026 12 5) ∧
    Fristfunktion.zeitablauf.ende kalender2026 (tagNr 2026 12 6) = .am (tagNr 2026 12 6) ∧
    Fristfunktion.zeitablauf.ende kalender2026 (tagNr 2026 12 8) = .am (tagNr 2026 12 8) ∧
    -- rückwärts
    Fristfunktion.rueckwaerts.ende kalender2026 (tagNr 2026 12 4) = .am (tagNr 2026 12 4) ∧
    Fristfunktion.rueckwaerts.ende kalender2026 (tagNr 2026 12 5) = .am (tagNr 2026 12 5) ∧
    Fristfunktion.rueckwaerts.ende kalender2026 (tagNr 2026 12 6) = .offen (tagNr 2026 12 5) (tagNr 2026 12 6) ∧
    Fristfunktion.rueckwaerts.ende kalender2026 (tagNr 2026 12 8) = .offen (tagNr 2026 12 7) (tagNr 2026 12 8) ∧
    Fristfunktion.rueckwaerts.ende kalender2026 (tagNr 2026 4 3) = .am (tagNr 2026 4 3) ∧
    (Fristfunktion.rueckwaerts.ende kalender2026 (tagNr 2026 12 6)).rechtzeitig (tagNr 2026 12 4) = .ja ∧
    (Fristfunktion.rueckwaerts.ende kalender2026 (tagNr 2026 12 6)).rechtzeitig (tagNr 2026 12 5) = .ja ∧
    (Fristfunktion.rueckwaerts.ende kalender2026 (tagNr 2026 12 5)).rechtzeitig (tagNr 2026 12 5) = .ja ∧
    (Fristfunktion.rueckwaerts.ende kalender2026 (tagNr 2026 12 5)).rechtzeitig (tagNr 2026 12 6) = .nein ∧
    (Fristfunktion.rueckwaerts.ende kalender2026 (tagNr 2026 12 6)).rechtzeitig (tagNr 2026 12 6) = .offen ∧
    (Fristfunktion.rueckwaerts.ende kalender2026 (tagNr 2026 12 6)).rechtzeitig (tagNr 2026 12 7) = .nein := by
  decide

/-- **Bausteine für Fachmodule (Dezember 2026, Karfreitag 2026):** Das Ende am Samstag, 5. 12. 2026, rückt unter § 33 Abs 2 AVG auf Montag, 7. 12.; am Donnerstag,
    24. 12. 2026, rückt es nur unter `avg33` (auf Montag, 28. 12.). Entsprechend ist eine Handlung am 24. 12. `ja`, am 25. bis 28. 12. `offen`, am 29. 12. `nein`, wenn
    offen ist, ob § 33 Abs 2 AVG oder Art 5 EuFrÜb gilt; am Samstag, 5. 12., ist sie bis zum 7. 12. `ja` (beide Regeln rücken). Der Karfreitag (3. 4. 2026) rückt unter
    `avg33` auf den 7. 4., unter `art5` ist er offen (3. oder 7. 4.): am 3. 4. `ja`, am 4. bis 7. 4. `offen`, am 8. 4. `nein`. Mit oder ohne Verschiebung: am 5. 12. `ja`, am 6. und
    7. 12. `offen`, am 8. 12. `nein`. -/
theorem bausteine_beispiele :
    fristendeAvg33 ⟨2026, 12, 5⟩ = ⟨2026, 12, 7⟩ ∧ fristendeAvg33 ⟨2026, 12, 24⟩ = ⟨2026, 12, 28⟩ ∧ fristendeAvg33 ⟨2026, 12, 4⟩ = ⟨2026, 12, 4⟩ ∧
    rechtzeitigAvgOderArt5 ⟨2026, 12, 24⟩ ⟨2026, 12, 24⟩ = .ja ∧ rechtzeitigAvgOderArt5 ⟨2026, 12, 24⟩ ⟨2026, 12, 25⟩ = .offen ∧
    rechtzeitigAvgOderArt5 ⟨2026, 12, 24⟩ ⟨2026, 12, 28⟩ = .offen ∧ rechtzeitigAvgOderArt5 ⟨2026, 12, 24⟩ ⟨2026, 12, 29⟩ = .nein ∧
    rechtzeitigAvgOderArt5 ⟨2026, 12, 5⟩ ⟨2026, 12, 7⟩ = .ja ∧ rechtzeitigAvgOderArt5 ⟨2026, 12, 5⟩ ⟨2026, 12, 8⟩ = .nein ∧
    rechtzeitigAvgOderArt5 ⟨2026, 4, 3⟩ ⟨2026, 4, 3⟩ = .ja ∧ rechtzeitigAvgOderArt5 ⟨2026, 4, 3⟩ ⟨2026, 4, 4⟩ = .offen ∧
    rechtzeitigAvgOderArt5 ⟨2026, 4, 3⟩ ⟨2026, 4, 7⟩ = .offen ∧ rechtzeitigAvgOderArt5 ⟨2026, 4, 3⟩ ⟨2026, 4, 8⟩ = .nein ∧
    rechtzeitigMitOderOhneVerschiebung ⟨2026, 12, 5⟩ ⟨2026, 12, 5⟩ = .ja ∧ rechtzeitigMitOderOhneVerschiebung ⟨2026, 12, 5⟩ ⟨2026, 12, 6⟩ = .offen ∧
    rechtzeitigMitOderOhneVerschiebung ⟨2026, 12, 5⟩ ⟨2026, 12, 7⟩ = .offen ∧ rechtzeitigMitOderOhneVerschiebung ⟨2026, 12, 5⟩ ⟨2026, 12, 8⟩ = .nein ∧
    rechtzeitigMitOderOhneVerschiebung ⟨2026, 12, 4⟩ ⟨2026, 12, 4⟩ = .ja ∧ rechtzeitigMitOderOhneVerschiebung ⟨2026, 12, 4⟩ ⟨2026, 12, 5⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Grundlagen.Fristende
