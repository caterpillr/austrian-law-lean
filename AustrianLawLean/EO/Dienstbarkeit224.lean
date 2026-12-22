import AustrianLawLean.EO.Ansprueche219
import AustrianLawLean.EO.Bewilligung7

/-!
# Höchstbetragshypothek, Dienstbarkeiten, Reallasten, Ausgedinge und Vormerkungen bei der Meistbotsverteilung (§§ 224 bis 228 EO)

Wie Forderungen aus einer Höchstbetragshypothek (§ 224), vom Ersteher in Anrechnung auf das Meistbot übernommene Dienstbarkeiten und Reallasten (§ 225) und Ausgedinge (§ 226) bei der Verteilung behandelt werden, wann eine Last ohne volle Deckung aufzuheben ist und an ihre Stelle der Entschädigungsanspruch tritt (§ 227) und wann bücherliche Vormerkungen zu berücksichtigen sind (§ 228). Die Berichtigung läuft über `Ansprueche219.behandlung219`, das Deckungskapital über `Ansprueche219.deckungskapital219`, frei werdende Beträge über `Ansprueche219.frei219`; Übernahme ohne oder in Anrechnung auf das Meistbot kommt aus `Lasten200` (§ 200 einschließlich der Energie-Dienstbarkeit nach Abs 1a, `Lasten200.ohneAnrechnung200`, und `Lasten200.inAnrechnung200`), die Rangordnung der Zuweisung aus `Rang215.verteilung216` (§ 216 Abs 1 Z 4).

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 224 (`NOR40233746`), § 225 (`NOR40237105`), § 226 (`NOR40234101`), § 227 (`NOR40234102`), § 228 (`NOR40234103`).

Frühere Fassungen, nur für die Einordnung der Rechtsprechung gelesen (gleiche Gesetzesnummer): § 224 vom 1. 8. 1989 bis 30. 9. 2000 (`NOR12021147`, mit Abs 2, Zitat unten) und vom 1. 10. 2000 bis 30. 6. 2021 (`NOR40009592`, wie heute, aber ‚durch Barzahlung (zinstragende Anlegung) oder Übernahme‘); §§ 225 bis 228 vom 1. 10. 2000 bis 30. 6. 2021 (`NOR40009593`, `NOR40009594`, `NOR40009595`, `NOR40009596`) und davor (`NOR12021148`, `NOR12021149`, `NOR12021150` ab 1. 8. 1989, `NOR12021151` ab 1. 1. 1898), bis auf die Schreibweise und den Verweis in § 225 Abs 1 Satz 1 (bis 30. 9. 2000 auf § 144 statt § 143) gleich lautend wie heute. Die Nummern haben sich mit BGBl. I Nr. 86/2021 nicht geändert.

Zitate:
* **§ 224 EO:**
  * § 224: „Bei einer Höchstbetragshypothek sind die bis zur letzten Verteilungstagsatzung bereits entstandenen Forderungen des Gläubigers an Kapital und Nebengebühren in Gemäßheit der sonst für pfandrechtlich sichergestellte Forderungen der gleichen Art geltenden Vorschriften durch Barzahlung oder Übernahme zu berichtigen.“
* **§ 225 EO:**
  * § 225 Abs 1 Satz 1: „Mit welchem Betrag Dienstbarkeiten und Reallasten von unbeschränkter Dauer zu bewerten sind, die der Ersteher nach den Versteigerungsbedingungen und dem Ergebnis der Versteigerung in Anrechnung auf das Meistbot zu übernehmen hat, ist vom Richter unter Berücksichtigung der Ergebnisse der Schätzung (§ 143) zu bestimmen.“
  * § 225 Abs 1 Satz 2: „Bei Dienstbarkeiten und Reallasten, die zum Bezuge wiederkehrender Leistungen berechtigen, ist dieser Betrag dem Kapital gleich, das erforderlich ist, um die vom Tag der Erteilung des Zuschlages an verfallenden Leistungen oder deren Geldwert aus den Zinsen zu berichtigen.“
  * § 225 Abs 1 Satz 3: „Der Betrag, der auf eine vom Ersteher übernommene Last entfällt, wird diesem ausgefolgt.“
  * § 225 Abs 2 Satz 1: „Bei Dienstbarkeiten und Reallasten von beschränkter Dauer, die der Ersteher in Anrechnung auf das Meistbot übernimmt, ist das Deckungskapital zinstragend anzulegen.“
  * § 225 Abs 2 Satz 2: „Die Zinsen gebühren für die Dauer der fraglichen Last dem Ersteher.“
  * § 225 Abs 2 Satz 3: „In Bezug auf das frei werdende Deckungskapital ist im Sinne des § 219 Abs. 2, zu verfahren.“
* **§ 226 EO:**
  * § 226 Abs 1: „Einverleibte Ausgedinge sind wie Reallasten von beschränkter Dauer, die zu wiederkehrenden Leistungen verpflichten, nach den Vorschriften des § 225 zu behandeln.“
  * § 226 Abs 2 Satz 1: „Der Ersteher hat dem Berechtigten die ihm kraft des übernommenen Ausgedinges gebührenden Natural- und Geldleistungen zu gewähren.“
  * § 226 Abs 2 Satz 2: „Ist die aus der Verteilungsmasse auf das Ausgedinge entfallende Deckung zu gering, um aus ihren Zinsen diese Leistung oder ihren Geldwert voll zu berichtigen, so darf der Ersteher die zur unverkürzten Aufrechthaltung der Ausgedingsleistungen erforderlichen Ergänzungsbeträge aus dem Deckungskapital entnehmen.“
  * § 226 Abs 3: „Mit Zustimmung des Ausgedingsberechtigten und der auf das Deckungskapital gewiesenen Personen kann das Gericht verfügen, dass, wo Altersversorgungskassen bestehen, das Deckungskapital in eine solche Kassa zu Gunsten des Ausgedingsberechtigten eingezahlt werde.“
* **§ 227 EO:**
  * § 227 Abs 1 Satz 1: „Dienstbarkeiten und Reallasten, mit Ausnahme der Ausgedinge, für welche aus der Verteilungsmasse nicht mehr die volle Deckung erübrigt, sind aufzuheben; an ihre Stelle tritt der Entschädigungsanspruch für die nicht überwiesene Last.“
  * § 227 Abs 1 Satz 2: „Die Entschädigung ist vom Richter zu bestimmen und nach Zulänglichkeit der Verteilungsmasse in der Rangordnung, die dem aufgehobenen Recht zukam, durch Barzahlung zu berichtigen.“
  * § 227 Abs 2: „Das Gleiche gilt betreffs der Entschädigungsansprüche für ein nicht auf den Ersteher überwiesenes einverleibtes Bestandrecht.“
* **§ 228 EO:**
  * § 228: „Bücherliche Vormerkungen sind nur dann zu berücksichtigen, wenn spätestens bei der letzten Verteilungstagsatzung nachgewiesen wird, dass das Verfahren zur Rechtfertigung der Vormerkung sich im Zuge befindet, oder wenn zu dieser Zeit die Frist für die Einleitung dieses Verfahrens noch nicht abgelaufen ist.“
* **Frühere Fassung:**
  * § 224 Abs 2 idF bis 30. 9. 2000 (`NOR12021147`): „Der hiedurch nicht aufgezehrte Theil des angegebenen Höchstbetrages wird durch Zuweisung eines entsprechenden Barbetrages aus der Vertheilungsmasse berichtigt. Dieser Betrag ist zinstragend anzulegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text: § 224 (42 Treffer, nur die ersten zehn gelesen), § 225 (26 Treffer, nur die ersten zehn gelesen), § 226 (14 Treffer, nur die ersten zehn gelesen), § 227 (11 Treffer, nur die ersten zehn gelesen), § 228 (2 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 224, OGH **RS0021968** (`ECLI:AT:OGH0002:1994:RS0021968`, 3Ob151/94; 3Ob58/95; 3Ob2019/96z; 3Ob36/97h; 3Ob200/97a; 3Ob228/98w; 3Ob225/99f; 8Ob199/01z; 3Ob184/01g; 3Ob70/14m; 3Ob3/20t; 3Ob52/22a; 8Ob133/22z; 2022-12-16): »Ein firmenmäßig gezeichneter Computerausdruck über die Bewegungen eines Kreditkontos ist in Verbindung mit der Krediturkunde und Pfandurkunde im Sinn des § 210 EO zum Nachweis der angemeldeten Forderung im Rahmen einer Höchstbetragshypothek ausreichend.« Einordnung: Nachweis der angemeldeten Forderung (§ 210, `Verteilung209`); die Posten sind hier Eingabe von `anspruch224`; nicht modelliert.
* § 224, OGH **RS0107689** (`ECLI:AT:OGH0002:1997:RS0107689`, 3Ob36/97h; 8Ob271/98f; 3Ob40/01f; 8Ob71/02b; 1Ob88/17y; 5Ob183/20b; 2020-11-26): »Das einer Kredithypothek zugrundeliegende Rechtsverhältnis wird durch die Konkurseröffnung über das Vermögen des Kreditnehmers von Gesetzes wegen beendet.« Einordnung: Ende des Kreditverhältnisses durch Konkurs; nicht einschlägig (Insolvenzrecht).
* § 224, OGH **RS0003005** (`ECLI:AT:OGH0002:1988:RS0003005`, 3Ob24/88; 3Ob109/90; 3Ob33/01a; 3Ob23/18f; 2018-06-27): »Vor der Verfügung über den angelegten Barbetrag (§ 224 Abs2 EO) ist eine Nachtragsverteilung nach den Vorschriften der §§ 209 ff EO durchzuführen. Es ist daher eine Tagsatzung anzuberaumen, zu der allerdings neben dem Verpflichteten nicht alle Buchberechtigten, sondern nur jene zu laden sind, die Anspruch auf diese Verteilungsmasse erheben könnten. Die Auszahlung an den Berechtigten darf erst nach Rechtskraft eines zu erlassenden ergänzenden Verteilungsbeschlusses angeordnet werden. Der zinstragend angelegte Betrag darf dem Gläubiger der durch das Höchstbetragspfandrecht gesicherten Forderung nur dann zur Berichtigung durch Barzahlung zugewiesen werden, wenn er spätestens bei der anzuberaumenden Verteilungstagsatzung den Bestand der gesicherten Forderung in der entsprechenden Höhe nachweist.« Einordnung: Rechtssatz zu früherer Fassung: § 224 Abs 2 idF bis 30. 9. 2000 (`NOR12021147`) über den zinstragend angelegten, nicht aufgezehrten Teil des Höchstbetrags; die geltende Fassung hat keinen Abs 2. Spannung ‚Nicht aufgezehrter Höchstbetrag‘.
* § 224, OGH **RS0112701** (`ECLI:AT:OGH0002:1999:RS0112701`, 3Ob54/99h; 8Ob271/00m; 3Ob235/06i; 2007-03-29): »Die Nebengebührensicherstellung ist eine selbständige Höchstbetragshypothek im Sinn des § 14 Abs 2 GBG. Damit kann aber auch aus der nicht gesondert sichergestellte Nebengebühren betreffenden Bestimmung des § 216 Abs 2 letzter Satz EO kein zwingendes Argument gegen die Anwendung des § 224 Abs 2 EO auch auf Nebengebührensicherstellungen abgeleitet werden.« Einordnung: Rechtssatz zu früherer Fassung (§ 224 Abs 2 idF bis 30. 9. 2000, `NOR12021147`); nicht modelliert.
* § 224, OGH **RS0102778** (`ECLI:AT:OGH0002:1996:RS0102778`, 3Ob34/94; 5Ob292/98x; 5Ob256/99d; 3Ob54/99h; 8Ob271/00m; 5Ob101/02t; 7Ob6/06t; 3Ob285/05s; 2006-03-08): »Die Begründung von Höchstbetragshypotheken ist über die im § 14 Abs 2 GBG genannten Fälle hinaus für alle künftigen Forderungen zulässig, wenn außer der Person des Berechtigten und des Schuldners auch der genau umrissene Rechtsgrund, aus dem die Forderung entstehen könnte, feststeht. Die Sicherung von Pachtzinsforderungen aus einem bestimmten Pachtverhältnis durch eine Höchstbetragshypothek ist daher zulässig und wirksam. Diese Grundsätze gelten auch für die einschlägigen Bestimmungen der Exekutionsordnung etwa die §§ 171 Abs 3, 211 Abs 1 und 224 EO.« Einordnung: Zulässigkeit der Höchstbetragshypothek (Grundbuchsrecht); nicht modelliert.
* § 224, OGH **RS0003226** (`ECLI:AT:OGH0002:1975:RS0003226`, 3Ob189/75; 3Ob109/76; 3Ob111/78; 3Ob19/81; 3Ob148/80; 3Ob67/83; 3Ob145/83; 3Ob50/84; 3Ob7/84; 3Ob19/86; 3Ob113/87; 3Ob11/88; 3Ob109/90; 3Ob2223/96z; 3Ob54/99h; 3Ob15/01d; 8Ob271/00m; 3Ob33/01a; 3Ob218/02h; 3Ob256/02x; 3Ob313/02d; 3Ob96/04w; 2005-01-26): »Die Unterlassung der Anmeldung oder Bescheinigung einer durch Kredit- oder Kautionshypothek sichergestellten Forderung bewirkt keinen Rechtsverlust.« Einordnung: Folge einer unterlassenen Anmeldung (§ 210); nach den Entscheidungen bis 2005 mit der früheren Anlage des Höchstbetrags verbunden (Folgerung); nicht modelliert.
* § 224, OGH **RS0117509** (`ECLI:AT:OGH0002:2003:RS0117509`, 3Ob13/03p; 2003-04-24): »Wurde im Meistbotsverteilungsbeschluss einer Pfandgläubigerin die teilweise Berichtigung einer durch Höchstbetragspfandrecht besicherten Forderung durch Übernahme des entsprechenden Meistbotsrestes durch den Ersteher zugewiesen, dann stehen der Einverleibung der Teillöschung der Höchstbetragshypothek keine rechtlichen Hindernisse entgegen. Eine (teilweise) Umwandlung der Höchstbetragshypothek in eine Festbetragshypothek ist nicht zwingend vorgeschrieben.« Einordnung: Teillöschung nach Übernahme (Grundbuch); bestätigt die Berichtigung durch Übernahme eines Teils (`berichtigung224` mit `Ansprueche219.Forderung219.uebernahme`); nicht eigens modelliert.
* § 224, OGH **RS0003070** (`ECLI:AT:OGH0002:1985:RS0003070`, 3Ob92/85; 3Ob30/87; 3Ob101/88; 3Ob109/90; 3Ob18/90; 3Ob81/92 (3Ob82/92, 3Ob83/92); 3Ob58/95; 3Ob54/99h; 8Ob271/00m; 8Ob199/01z; 3Ob33/01a; 3Ob40/01f; 3Ob113/02t; 2003-01-29): »Für die Zuweisung im Rahmen einer Höchstbetragshypothek folgende Grundsätze: 1.) Eine Zuweisung durch sofortige Ausfolgung aus dem Meistbot erfolgt nur, wenn spätestens bei der Verteilungstagsatzung der Bestand der gesicherten Forderung in einer bestimmten Höhe nachgewiesen wird. 2.) Meldet der Gläubiger seine Forderung überhaupt nicht an, oder ist seine Anmeldung samt den vorgelegten Beweisen nicht ausreichend, um den Bestand einer bestimmten Forderungshöhe feststellen zu können, so ist der gesamte Höchstbetrag oder die Differenz zwischen dem schon ausgewiesenen Betrag und diesem Höchstbetrag gemäß § 224 Abs 2 EO zinstragend anzulegen. 3.) Und nur wenn sich aus den vorgelegten Beweismitteln mit Sicherheit ergibt, daß auf Grund der eingetragenen Höchstbetragshypothek auch in Zukunft nie mehr eine Zuweisung erfolgen kann und eine Anmeldung sich in diesem Sinn nicht nur als mangelhaft oder unvollständig, sondern als eindeutig unberechtigt herausstellt, kommt die sofortige endgültige Abweisung des Zuweisungsantrages in Betracht.« Einordnung: Rechtssatz zu früherer Fassung (Punkt 2: § 224 Abs 2 idF bis 30. 9. 2000, `NOR12021147`); Punkt 1 deckt sich mit der geltenden Fassung (nur bereits entstandene Forderungen, `anspruch224`). Spannung ‚Nicht aufgezehrter Höchstbetrag‘.
* § 224, OGH **RS0003715** (`ECLI:AT:OGH0002:1975:RS0003715`, 3Ob231/75; 3Ob148/80; 3Ob79/02t; 2002-12-18): »Das Begehren nach § 224 Abs 1 EO auf Berichtigung durch sofortige Barzahlung stellt gegenüber dem Begehren auf Zuweisung eines entsprechenden Barbetrages, welcher gem § 224 Abs 2 EO (als Deckungskapital) gerichtlich zu erlegen ist, nicht ein aliud iS des § 405 ZPO, § 78 EO, sondern ein Mehrbegehren dar.« Einordnung: Rechtssatz zu früherer Fassung (§ 224 Abs 1 und 2 idF bis 30. 9. 2000); Verfahrensfrage (Mehrbegehren); nicht modelliert.
* § 224, OGH **RS0003697** (`ECLI:AT:OGH0002:1938:RS0003697`, 2Ob168/38; 3Ob74/67; 3Ob123/85; 3Ob90/88; 2Ob587/88; 3Ob283/01s; 2002-04-24): »Bei der Kredithypothek darf die sichergestellte, aus dem eingeräumten Kredite erwachsene Forderung aus dem Meistbote keinesfalls über den einverleibten Höchstbetrag hinaus befriedigt werden.« Einordnung: Deckt sich mit § 224 (Pfandrecht bis zum Höchstbetrag); gerechnet in `anspruch224` (`anspruch224_hoechstens`).
* §§ 225 und 227, OGH **RS0122434** (`ECLI:AT:OGH0002:2007:RS0122434`, 3Ob95/07b; 5Ob138/08t; 1Ob111/16d; 1Ob173/16x; 2016-10-19): »Der Zuschlag an den Ersteher lässt die im Grundbuch einverleibten Dienstbarkeiten unberührt, wenn sie vom Ersteher nach § 150 EO ohne Anrechnung auf das Meistbot zu übernehmen sind oder sonst (mit Anrechnung) im Meistbot volle Deckung finden.« Einordnung: Deckt sich mit §§ 225 und 227: ohne Anrechnung zu übernehmen oder voll gedeckt ist nicht aufzuheben (`aufhebung227`).
* §§ 225 und 226, OGH **RS0003759** (`ECLI:AT:OGH0002:1983:RS0003759`, 3Ob173/83; 3Ob59/84; 3Ob144/07h; 2007-08-16): »Der Ersteher ist berechtigt, die zur unverkürzten Aufrechterhaltung der in Anrechnung auf das Meistbot übernommenen erforderlichen Ergänzungsbeträge aus dem Deckungskapital zu entnehmen, wenn zwar ursprünglich das Deckungskapital richtig bemessen wurde, sich später aber durch Änderung der Umstände ergibt, dass die Deckung unzureichend ist, weil die Zinsen infolge Geldwertänderung nicht mehr ausreichen, dem aus dem Eigentum an der Liegenschaft haftenden Ersteher und seinen Nachfolgern die Leistungen oder ihren Geldwert durch die Überlassung der Zinsen voll zu vergüten. Dass der Ersteher die Bemessung des Deckungskapitals nicht angefochten hat, ändert daran nichts.« Einordnung: Deckt sich mit § 226 Abs 2 Satz 2 (kein Zeitpunkt im Text); `ergaenzung226` rechnet mit den Zahlen des Zeitraums.
* §§ 225 und 226, OGH **RS0003422** (`ECLI:AT:OGH0002:1983:RS0003422`, 3Ob186/82; 3Ob59/84; 3Ob144/07h; 2007-08-16): »Der Ersteher hat dem aus einem einverleibten Ausgedinge Berechtigten die zustehenden Leistungen zu erbringen und wird durch die Zinsen entschädigt; er ist daher anders als bei einer Verpflichtung zur Erbringung wiederkehrender Zahlungen nach § 219 Abs 1 EO nicht mit dem Erlag des Meistbotes von jeder witeren Verpflichtung gegenüber dem Berechtigten frei.« Einordnung: Deckt sich mit § 226 Abs 2 Satz 1 (Pflicht des Erstehers, `pflicht226`).
* § 225, OGH **RS0003336** (`ECLI:AT:OGH0002:1937:RS0003336`, 3Ob466/37; 3Ob19/65; 3Ob145/80; 3Ob4/05t; 3Ob144/07h; 2007-08-16): »Voraussetzung der Berechtigung des Erstehers zur Anfechtung des Verteilungsbeschlusses. Von dem nach § 225 EO vorgeschriebenen Erlag des Deckungskapitals kann nur mit Zustimmung aller in Betracht kommenden Berechtigten abgesehen werden. Ein Gläubiger, dem mehrere Ansprüche im gleichen Range zustehen, hat das Recht, volle Befriedigung des einen Anspruches vor den anderen zu begehren. § 218 Abs 1 EO findet darauf keine Anwendung.« Einordnung: Absehen vom Erlag nur mit Zustimmung aller: wie `Ansprueche219.abfindung219` (Einverständnis nach § 214 Abs 2); der Rest betrifft die Anfechtung und § 218; nicht eigens modelliert.
* §§ 225 und 226, OGH **RS0003792** (`ECLI:AT:OGH0002:1984:RS0003792`, 3Ob59/84; 3Ob144/07h; 2007-08-16): »Übernimmt der Ersteher eine dingliche Last von beschränkter Dauer (was beim Ausgedinge den einzig vorstellbaren Fall darstellt und im § 226 Abs 1 EO auch ausdrücklich hervorgehoben wird), so ist gemäß § 225 Abs 2 EO aus dem Meistbot ein Deckungskapital zu bilden, das vom Exekutionsgericht zinstragend angelegt wird. Hier sollen die Zinsen für den vom Gesetz in erster Linie bedachten Fall, dass sich nämlich weder der Zinssatz bezüglich der zinstragenden Anlegung noch der jeweilige Geldbedarf zur Befriedigung des Ausgedingsberechtigten ändern, die Entschädigung des Erstehers für die Übernahme der Last darstellen, während das Deckungskapital selbst grundsätzlich den Berechtigten zustehen soll, die dem Range nach nach dem Ausgedinge folgen.« Einordnung: Deckt sich mit § 225 Abs 2 (Zinsen dem Ersteher, Kapital den Nachfolgenden): `zinsenErsteherNach225`, `frei225`.
* §§ 225 und 226, OGH **RS0114039** (`ECLI:AT:OGH0002:2000:RS0114039`, 3Ob217/99d; 2000-05-24): »Zur Frage, was mit den Zinsen des Deckungskapitals (und den Ergänzungsbeträgen nach § 226 Abs 2 EO, die notwendig sind, wenn das Meistbot das erforderliche Deckungskapital nicht erreicht hat) zu geschehen hat: Für die Zeit nach Abdeckung des vorrangig angemeldeten Kapitals der führenden betreibenden Partei stehen die laufenden Gegenwerte für das Ausgedinge auf dessen Dauer der führenden betreibenden Partei als Ersteherin zu. Erst nach Beendigung des Ausgedinges wird ein allenfalls noch vorhandenes Deckungskapital frei. Sollte nach Erlöschen des Ausgedingerechtes noch Kapital vorhanden sein, wird diesbezüglich eine Nachtragsverteilung stattzufinden haben.« Einordnung: Deckt sich mit § 225 Abs 2 Satz 2 und 3 und § 226 Abs 2 (`zinsenErsteherNach225`, `frei225`); die Nachtragsverteilung ist Verfahren, nicht modelliert.
* §§ 225 und 227, OGH **RS0110421** (`ECLI:AT:OGH0002:1998:RS0110421`, 3Ob154/98p; 1998-07-15): »Eine Wohnungsberechtigte, deren Recht in Anrechnung auf das Meistbot vom Ersteher zu übernehmen ist, ist nicht dadurch beschwert, wenn der Wert ihres Rechtes im Beschluß über den Schätzwert nicht angegeben ist.« Einordnung: Beschwer im Schätzungsverfahren (§ 144); nicht modelliert.
* § 225, OGH **RS0003467** (`ECLI:AT:OGH0002:1984:RS0003467`, 3Ob59/84; 5Ob60/89; 8Ob2/90; 1990-06-28): »Wenn eine Liegenschaft versteigert wird, in der im Grundbuch ein Ausgedinge einverleibt ist und der Ersteher die dingliche Last nicht übernimmt, kommt es gemäß § 216 Abs 1 Z 4 EO zur Festsetzung eines "Entschädigungsanspruches", welcher dem Ausgedingsberechtigten als Barbetrag zugewiesen wird. Hier wird die Last im Grundbuch gelöscht, der Ersteher haftet nicht für die Erfüllung der Last und trägt diesbezüglich kein Risiko, sondern es ist ausschließlich Sache des Ausgedingsberechtigten, auf eine ausreichende Bemessung des Entschädigungsbetrages hinzuwirken.« Einordnung: Entschädigung als Barbetrag, wenn der Ersteher das Ausgedinge nicht übernimmt (etwa nach den Versteigerungsbedingungen); Berichtigung wie `entschaedigung227`; der Fall selbst nicht modelliert.
* § 225, OGH **RS0003042** (`ECLI:AT:OGH0002:1988:RS0003042`, 3Ob117/88 (3Ob118/88); 1988-11-16): »Liegt ein Fall der Vorrangseinräumung nach § 30 Abs 3 GBG vor, so ist so vorzugehen, daß bei der Meistbotsverteilung die Zinsen eines Deckungskapitals, die sonst gem § 225 Abs 2 Satz 2 EO dem Ersteher gebühren würden, zugunsten des vorgetretenen Rechtes zugewiesen werden, während die zurückgetretene, deswegen im Meistbot nicht mehr Deckung findende Dienstbarkeit bzw Reallast nicht zu übernehmen ist.« Einordnung: Ergänzung zu § 225 Abs 2 Satz 2; Spannung ‚Zinsen des Deckungskapitals bei Vorrangseinräumung‘, `zinsenEmpfaengerNach225`.
* §§ 225 und 227, OGH **RS0002920** (`ECLI:AT:OGH0002:1976:RS0002920`, 3Ob1/76; 3Ob59/84; 1984-07-04): »Einer vor dem Verteilungsverfahren vorgenommene Bewertung (§ 144 Abs 2 EO) des nach den Versteigerungsbedingungen in Anrechnung auf das Meistbot zu übernehmenden Ausgedinges kommt in Hinblick auf § 225 Abs 1, §§ 226, 227 EO keine bindende Wirkung für das Verteilungsverfahren zu, außerdem schon deshalb nicht, weil vorher der Ersteher noch gar nicht feststeht. Denn dieser ist - im Falle der Übernahme des Ausgedinges in Anrecnung auf das Meistbot - als nach den §§ 225 - 227 EO auf das Meistbot gewiesener Berechtigter dem Verfahren beizuziehen (Vgl Hell-Berger-Stix, 1453, EvBl 1965/292).« Einordnung: Deckt sich mit § 225 Abs 1 Satz 1 (Bewertung durch den Richter im Verteilungsverfahren); die Bewertung ist Eingabe von `betrag225`.
* § 226, OGH **RS0111666** (`ECLI:AT:OGH0002:1999:RS0111666`, 1Ob217/98p; 7Ob105/00t; 2Ob315/99h; 10Ob87/01v; 8Ob60/02k; 8Ob11/10s; 8Ob67/14g; 1Ob133/14m; 3Ob21/16h; 8Ob28/18b; 4Ob60/19f; 8Ob55/20a; 4Ob116/20t; 2020-09-28): »Eine mangelhafte Bezeichnung des Bestandobjekts in der Aufkündigung kann auch nach Erhebung von Einwendungen durch die kündigende Partei berichtigt oder auch präzisiert, somit verbessert und damit der Mangel saniert werden, sofern nur die gekündigte Partei von Anfang an keine Zweifel über die Identität des aufgekündigten, zunächst unzureichend bezeichneten Bestandobjekts haben konnte, somit wusste oder als redlicher Erklärungsempfänger zumindest wissen musste, welches Bestandobjekt in der Aufkündigung gemeint war. Bei Vorliegen dieser Voraussetzung ist eine Verbesserung innerhalb der prozessualen Schranken des § 235 ZPO zulässig.« Einordnung: Nicht einschlägig (Aufkündigung eines Bestandobjekts; Treffer über eine andere Norm).
* § 226, OGH **RS0002964** (`ECLI:AT:OGH0002:1937:RS0002964`, 3Ob179/37; 3Ob117/88 (3Ob118/88); 3Ob217/99d; 2000-05-24): »Der Gläubiger, dem der Ausgedinger den Vorrang eingeräumt hat, kann im Range des Ausgedinges nicht mehr erhalten als der Ausgedingsberechtigte selbst. Er hat daher keinen Anspruch auf Zuweisung des kapitalisierten Wertes des Ausgedinges, sondern nur auf Zuweisung jenes Geldbetrages, der den jährlichen Ausgedingsleistungen entspricht.« Einordnung: Ergänzung zu § 225 Abs 2 und § 226; gehört zur Spannung ‚Zinsen des Deckungskapitals bei Vorrangseinräumung‘ (`zinsenEmpfaengerNach225`).
* § 226, OGH **RS0003797** (`ECLI:AT:OGH0002:1984:RS0003797`, 3Ob59/84; 3Ob217/99d; 2000-05-24): »Aus § 226 Abs 2 EO ist zu ersehen, daß der Ersteher des Ausgedingsberechtigten die ihm kraft des übernommenen Ausgedinges gebührenden Leistungen grundsätzlich in vollem Umfange zu leisten hat. Erst wenn das Deckungskapital dies von vornherein zu klein war, voll erschöpft ist, ist dem Ersteher die Löschung der Last zu bewilligen.« Einordnung: Ergänzung zu § 226 Abs 2; Spannung ‚Löschung des Ausgedinges erst nach Erschöpfung‘, `loeschungNach226`.
* §§ 226 und 227, OGH **RS0003798** (`ECLI:AT:OGH0002:1992:RS0003798`, 3Ob81/92 (3Ob82/92, 3Ob83/92); 1992-12-16): »Das Wohnungs- und Ausgedingsrecht ist im Meistbotsverteilungsverfahren wegen des gemeinsamen Unterhaltszwecks als Einheit zu behandeln (Heller-Berger-Stix II 1559) und gemäß § 227 Abs 1 iVm § 226 Abs 2 EO auch bei unzureichender Deckung nicht aufzuheben (Heller-Berger-Stix II 1560).« Einordnung: Einschränkung zu § 227 Abs 1; Spannung ‚Wohnungsrecht als Einheit mit dem Ausgedinge‘, `aufhebungNach227`.
* § 226, OGH **RS0003804** (`ECLI:AT:OGH0002:1991:RS0003804`, 5Ob39/91; 3Ob2/92; 1992-04-29): »Die Amtsurkunde des Exekutionsgerichts, in der bestätigt wird, daß der Anspruch des Ausgedingsberechtigten gegen den Ersteher infolge gänzlicher Aufzehrung des Deckungskapitals untergegangen und der Ersteher berechtigt ist, die Einverleibung der Löschung des Ausgedinges und die Löschung der Anmerkung der Deckungskapitals zu beantragen, reicht zur Bewilligung der begehrten Eintragungen durch das Grundbuchsgericht (zumindest dann) nicht aus, wenn das Meistbot für die Anlegung eines höheren Deckungskapitals ausgereicht hätte.« Einordnung: Nachweis der Erschöpfung im Grundbuchsverfahren; nicht modelliert (berührt `loeschungNach226`).
* § 226, OGH **RS0003326** (`ECLI:AT:OGH0002:1983:RS0003326`, 3Ob173/83; 1983-12-21): »An dem Verfahren über einen Antrag des Erstehers, womit er aus dem Deckungskapital Ergänzungsbeträge für seine Leistungen an den Ausgedingsberechtigten beansprucht, sind alle Personen zu beteiligen, deren Recht durch die Entscheidung berührt werden könnten, also neben dem Ersteher der Verpflichtete und die Berechtigten, deren Ansprüche aus der Verteilungsmasse nicht mehr voll zum Zuge gelangten. Es handelt sich um eine Fortwirkung der Meistbotsverteilung.« Einordnung: Beteiligte am Verfahren über Ergänzungsbeträge; nicht modelliert (Verfahren).
* § 227, OGH **RS0002979** (`ECLI:AT:OGH0002:1958:RS0002979`, 3Ob25/58; 5Ob206/61; 5Ob189/64; 5Ob70/65; 6Ob188/65; 5Ob110/65; 5Ob347/68; 5Ob35/69; 5Ob140/69 (5Ob141/69); 7Ob54/70; 1Ob264/70; 1Ob16/71; 6Ob137/71; 6Ob232/71; 7Ob88/72; 6Ob94/73; 8Ob518/76; 1Ob741/76; 1Ob610/77; 5Ob620/78; 1Ob537/79; 5Ob647/79; 3Ob601/79; 3Ob672/80; 7Ob595/82; 7Ob732/81; 7Ob600/83; 7Ob630/83; 5Ob511/83; 7Ob568/85; 1Ob634/85; 2Ob594/86; 3Ob63/86; 3Ob18/88; 8Ob534/89; 8Ob1550/92; 6Ob602/93; 2Ob2344/96m; 1Ob111/16d; 1Ob173/16x; 2016-10-19): »Alle Bestimmungen des Bestandvertrages, soweit sie nicht die Dauer des Bestandvertrages betreffen, bleiben ohne Rücksicht auf die Kenntnis des Erwerbers aufrecht, mag es sich um ein verbüchertes oder nicht verbüchertes Bestandrecht, mag es sich um eine freiwillige oder zwangsweise gerichtliche Veräußerung des Bestandstückes handeln. Bei der zwangsweisen gerichtlichen Veräußerung des Bestandstückes kann in Frage kommen, ob und inwieweit der Bestandnehmer, wenn sein Bestandrecht verbüchert und die Vorauszahlung des Zinses angemerkt ist, den Ersatz der vorausbezahlten Bestandzinsraten im Rahmen seines allgemeinen Entschädigungsanspruches begehren kann, wenn der Ersteher das Bestandrecht in Anrechnung auf das Meistbot zu übernehmen hat.« Einordnung: Bestandvertrag nach dem Erwerb (ABGB); nicht modelliert.
* § 227, OGH **RS0122788** (`ECLI:AT:OGH0002:2007:RS0122788`, 5Ob156/07p; 2007-10-16): »§ 3 Abs 2 LiegTeilG ist auf verbücherte Bestandrechte auch dann nicht anzuwenden, wenn dem Grundbuch eine räumliche Beschränkung auf einen Teil der gesamten Liegenschaft zu entnehmen ist. Eine solche den Gegenstand des Bestandrechts einschränkende Vereinbarung ändert nichts am Umfang des dem Bestandnehmer nach §§ 150, 227 EO zustehenden Haftungsfonds. Die Abschreibung des vom Bestandrecht nicht erfassten Grundstücks (Grundstücksteils) bedarf daher der Zustimmung des Bestandnehmers. Das gilt insbesondere dann, wenn ein Grundstück zur Errichtung eines Superädifikats in Bestand gegeben wurde.« Einordnung: Abschreibung von Grundstücken (Grundbuchsrecht); nicht einschlägig.
* § 227, OGH **RS0003823** (`ECLI:AT:OGH0002:1990:RS0003823`, 3Ob34/90; 1990-06-13): »Im Falle des § 227 Abs 1 EO sieht das Gesetz nur die bloß teilweise, aber dafür sofortige Barzuweisung vor.« Einordnung: Deckt sich mit § 227 Abs 1 Satz 2 (‚nach Zulänglichkeit … durch Barzahlung‘): `entschaedigung227`.
* § 227, OGH **RS0003820** (`ECLI:AT:OGH0002:1930:RS0003820`, 2Ob722/30; 3Ob302/61; 1961-10-18): »Entschädigungsanspruch für das bücherlich einverleibte Bestandrecht des Bestandnehmers, der Ersteher des Bestandgegenstandes wird.« Einordnung: Entschädigung, wenn der Bestandnehmer Ersteher wird; nicht modelliert.
* § 227, OGH **RS0003819** (`ECLI:AT:OGH0002:1955:RS0003819`, 2Ob320/55; 1955-06-01): »Wenn das Fruchtgenußrecht nur auf einer Hälfte der Liegenschaft bücherlich sichergestellt ist, kann auch nur die Hälfte des Meistbotsrestes dem Fruchtgenußberechtigten zugewiesen werden.« Einordnung: Deckung nur aus dem belasteten Teil; die Deckung ist Eingabe (`aufhebung227`); nicht eigens modelliert.
* §§ 227 und 228, OGH **RS0003795** (`ECLI:AT:OGH0002:1934:RS0003795`, 1Ob498/34; 1934-06-15): »Die gesetzlichen Bestimmungen über die Behandlung des Ausgedinges in de Meistbotsverteilung sind auch dann anzuwenden, wenn der Ausgedingsberechtigte selbst Ersteher ist.« Einordnung: Deckt sich (keine Ausnahme für den Ausgedingsberechtigten als Ersteher; das Modell kennt keine).
* § 228, OGH **RS0119796** (`ECLI:AT:OGH0002:2005:RS0119796`, 3Ob96/04w; 2005-01-26): »Zur Frage der Berücksichtigung von Forderungen (Steuern und öffentliche Abgaben), für die gemäß §38 lit. c GBG ein Pfandrecht vorgemerkt ist, im Meistbotsverteilungsverfahren: Da hier eine Rechtfertigung durch Klage nicht in Betracht kommt, ist dieses Pfandrecht stets als solches für eine aufschiebend bedingte Forderung gemäß §221 EO zu behandeln, es sei denn, dass spätestens in der Verteilungstagsatzung ein Rückstandsausweis vorgelegt wird, in welchem Fall die Forderung sofort zu berichtigen ist (ZBl1936/318 = RZ1936, 175; Angst aaO §228 Rz6). Da es nicht Aufgabe des Exekutionsgerichts sein kann, im Interesse der übrigen Gläubiger der Behörde im Meistbotsverteilungsbeschluss aufzutragen, binnen einer bestimmten Frist den Abgabenbescheid dem Gericht vorzulegen, ist die durch das gemäß §38 lit. c GBG vorgemerkte Pfandrecht gesicherte Forderung zuzuweisen, der zugewiesene Betrag jedoch zufolge § 221 Abs 1 EO dem Gläubiger nicht auszufolgen, sondern zinstragend anzulegen.« Einordnung: Ergänzung zu § 228; Spannung ‚Vorgemerktes Abgabenpfandrecht‘, `beruecksichtigungNach228`, `forderung228`.

## Spannungen

### Nicht aufgezehrter Höchstbetrag
**Art:** Novelle

**Wortlaut:** § 224 EO (`NOR40233746`): „Bei einer Höchstbetragshypothek sind die bis zur letzten Verteilungstagsatzung bereits entstandenen Forderungen des Gläubigers an Kapital und Nebengebühren in Gemäßheit der sonst für pfandrechtlich sichergestellte Forderungen der gleichen Art geltenden Vorschriften durch Barzahlung oder Übernahme zu berichtigen.“ Bis 30. 9. 2000 (`NOR12021147`) ordnete Abs 2 an, den nicht aufgezehrten Teil des Höchstbetrags bar zuzuweisen und zinstragend anzulegen; seit 1. 10. 2000 gibt es diesen Absatz nicht mehr.

**Rechtsprechung:** OGH RS0003070, 3Ob92/85, zuletzt 3Ob113/02t, 2003-01-29: »Meldet der Gläubiger seine Forderung überhaupt nicht an, oder ist seine Anmeldung samt den vorgelegten Beweisen nicht ausreichend, um den Bestand einer bestimmten Forderungshöhe feststellen zu können, so ist der gesamte Höchstbetrag oder die Differenz zwischen dem schon ausgewiesenen Betrag und diesem Höchstbetrag gemäß § 224 Abs 2 EO zinstragend anzulegen.« Ebenso OGH RS0003005 (zuletzt 3Ob23/18f, 2018-06-27).

**Modell:** Rechtssätze zu früherer Fassung sind keine lebende Sicht; das Modell folgt dem geltenden Wortlaut: `anspruch224` zählt nur die bis zur letzten Tagsatzung entstandenen Forderungen bis zum Höchstbetrag (`anspruch224_hoechstens`, `anspruch224_grenze`); der Rest des Höchstbetrags bleibt in der Verteilungsmasse für die Nachfolgenden. Ob die Entscheidung 3Ob23/18f die frühere Fassung (Übergangsrecht, Art III BGBl. I Nr. 59/2000) anwandte, ist nicht gelesen (Folgerung).

### Zinsen des Deckungskapitals bei Vorrangseinräumung
**Art:** Ergänzung

**Wortlaut:** § 225 Abs 2 Satz 2 EO (`NOR40237105`): „Die Zinsen gebühren für die Dauer der fraglichen Last dem Ersteher.“

**Rechtsprechung:** OGH RS0003042, 3Ob117/88, 1988-11-16: »Liegt ein Fall der Vorrangseinräumung nach § 30 Abs 3 GBG vor, so ist so vorzugehen, daß bei der Meistbotsverteilung die Zinsen eines Deckungskapitals, die sonst gem § 225 Abs 2 Satz 2 EO dem Ersteher gebühren würden, zugunsten des vorgetretenen Rechtes zugewiesen werden, während die zurückgetretene, deswegen im Meistbot nicht mehr Deckung findende Dienstbarkeit bzw Reallast nicht zu übernehmen ist.« Ebenso OGH RS0002964.

**Modell:** `zinsenEmpfaengerNach225` nennt nach dem Wortlaut immer den Ersteher, nach der Rechtsprechung bei einer Vorrangseinräumung den Berechtigten des vorgetretenen Rechts (`Ansprueche219.Empfaenger219.glaeubiger`); `zinsenErsteherNach225` gibt dann `besteht` und `ausgeschlossen`, zusammen `offen` (`zinsenErsteher225_beispiele`).

### Löschung des Ausgedinges erst nach Erschöpfung
**Art:** Ergänzung

**Wortlaut:** § 226 Abs 2 Satz 2 EO (`NOR40234101`): „Ist die aus der Verteilungsmasse auf das Ausgedinge entfallende Deckung zu gering, um aus ihren Zinsen diese Leistung oder ihren Geldwert voll zu berichtigen, so darf der Ersteher die zur unverkürzten Aufrechthaltung der Ausgedingsleistungen erforderlichen Ergänzungsbeträge aus dem Deckungskapital entnehmen.“

**Rechtsprechung:** OGH RS0003797, 3Ob59/84, zuletzt 3Ob217/99d, 2000-05-24: »Erst wenn das Deckungskapital dies von vornherein zu klein war, voll erschöpft ist, ist dem Ersteher die Löschung der Last zu bewilligen.«

**Modell:** `loeschungNach226` gibt nach dem Wortlaut ‚nicht geregelt‘ (§ 226 spricht von keiner Löschung), nach der Rechtsprechung bei erschöpftem Kapital `besteht`, sonst `ausgeschlossen` (‚erst wenn‘: notwendige Bedingung); zusammen `offen` (`loeschung226_grenze`).

### Wohnungsrecht als Einheit mit dem Ausgedinge
**Art:** Einschränkung

**Wortlaut:** § 227 Abs 1 Satz 1 EO (`NOR40234102`): „Dienstbarkeiten und Reallasten, mit Ausnahme der Ausgedinge, für welche aus der Verteilungsmasse nicht mehr die volle Deckung erübrigt, sind aufzuheben; an ihre Stelle tritt der Entschädigungsanspruch für die nicht überwiesene Last.“

**Rechtsprechung:** OGH RS0003798, 3Ob81/92, 1992-12-16: »Das Wohnungs- und Ausgedingsrecht ist im Meistbotsverteilungsverfahren wegen des gemeinsamen Unterhaltszwecks als Einheit zu behandeln (Heller-Berger-Stix II 1559) und gemäß § 227 Abs 1 iVm § 226 Abs 2 EO auch bei unzureichender Deckung nicht aufzuheben (Heller-Berger-Stix II 1560).«

**Modell:** `aufhebungNach227` hebt ein Wohnungsrecht (eine Dienstbarkeit) ohne volle Deckung nach dem Wortlaut auf (`besteht`); nach der Rechtsprechung nicht, wenn es mit dem Ausgedinge eine Einheit bildet (Wertung `ja`: `ausgeschlossen`, `offen`: `offen`); zusammen `offen` (`aufhebung227_beispiele`).

### Vorgemerktes Abgabenpfandrecht
**Art:** Ergänzung

**Wortlaut:** § 228 EO (`NOR40234103`): „Bücherliche Vormerkungen sind nur dann zu berücksichtigen, wenn spätestens bei der letzten Verteilungstagsatzung nachgewiesen wird, dass das Verfahren zur Rechtfertigung der Vormerkung sich im Zuge befindet, oder wenn zu dieser Zeit die Frist für die Einleitung dieses Verfahrens noch nicht abgelaufen ist.“

**Rechtsprechung:** OGH RS0119796, 3Ob96/04w, 2005-01-26: »Da hier eine Rechtfertigung durch Klage nicht in Betracht kommt, ist dieses Pfandrecht stets als solches für eine aufschiebend bedingte Forderung gemäß §221 EO zu behandeln, es sei denn, dass spätestens in der Verteilungstagsatzung ein Rückstandsausweis vorgelegt wird, in welchem Fall die Forderung sofort zu berichtigen ist (ZBl1936/318 = RZ1936, 175; Angst aaO §228 Rz6).«

**Modell:** `beruecksichtigungNach228` gibt für ein für Abgaben vorgemerktes Pfandrecht nach der Rechtsprechung immer `besteht`, nach dem Wortlaut die notwendige Bedingung (Nachweis oder offene Frist); zusammen `offen`, außer die Sichten stimmen überein (`vormerkung228_abgabe`). Die Art der Berichtigung nach der Rechtsprechung rechnet `forderung228` (`Ansprueche219.Forderung219.aufschiebend` oder, mit Rückstandsausweis bis zur Tagsatzung, `Ansprueche219.Forderung219.bar`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚(zinstragende Anlegung)‘ in § 224 gestrichen (2021):** Der Verweis auf die ‚für pfandrechtlich sichergestellte Forderungen der gleichen Art geltenden Vorschriften‘ umfasst weiter die Anlage nach §§ 219 bis 223; `berichtigung224` rechnet über `Ansprueche219.behandlung219` mit allen Arten.
* **Deckungskapital bei beschränkter Dauer (§ 225 Abs 2):** Der Text sagt nicht, wie es zu bemessen ist; das Modell rechnet es wie Abs 1 Satz 2 (`betrag225`, Lesart über die Eingabe).
* **‚wird diesem ausgefolgt‘ (§ 225 Abs 1 Satz 3):** als Anrechnung auf das Meistbot gelesen (Feld uebernommen, `last225`).
* **Ausgedinge in § 227 Abs 1:** ‚mit Ausnahme der Ausgedinge‘ zusammen mit § 226 Abs 2 (Ergänzung zur ‚unverkürzten Aufrechthaltung‘): `ausgeschlossen`.
* **‚nicht überwiesenes‘ Bestandrecht (§ 227 Abs 2):** ‚Das Gleiche gilt‘ spricht für ‚nicht voll gedeckt‘ wie in Abs 1; ob ein unteilbares Bestandrecht bei Teildeckung überwiesen ist, entscheidet der Text aber nicht (§ 200 Abs 1 Satz 2): Lesart `Lasten200.Teildeckung200` wie in `Lasten200.bestand200` (`bestand227`).
* **Rechtfertigungsfrist (§ 228):** Länge und Beginn bestimmt das Grundbuchsrecht (rechnerisches Ende als Eingabe); ein Ende an einem Samstag, Sonntag oder Feiertag rückt nach Art 5 EuFrÜb auf den nächsten Werktag (OGH RS0060996 zum Grundbuch, Wortlaut in `Grundlagen.Fristende`), am Karfreitag bleibt das offen (`fristEnde228`, `Fristart78.Art78.materiell`). Der Tag der Tagsatzung zählt (‚spätestens bei‘).
* **Ergänzungsbeträge (§ 226 Abs 2):** je Zeitraum Leistung minus Zinsen, höchstens das vorhandene Kapital (`ergaenzung226_grenzen`).

## Befunde

Das Modul `Dienstbarkeit224` bildet §§ 224 bis 228 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Höchstbetrag nie überschritten (`anspruch224_hoechstens`, `berichtigung224_hoechstens`):** Für alle Tagsatzungen, Höchstbeträge und Posten übersteigt der Anspruch nie den Höchstbetrag und nie die Summe der Forderungen; die Berichtigung ergibt genau die Zuweisung. Grenze am Feiertag 8. 12. 2026 in `anspruch224_grenze`.
* **§ 225 mit § 200 Abs 1 Satz 2 (`last225_wie_200`):** Für alle Dauern, Beträge und Deckungen wird genau der Betrag in Anrechnung (`Lasten200.inAnrechnung200`) ausgefolgt oder angelegt, nie mehr als Last oder Deckung.
* **Frei werdendes Deckungskapital (`frei225_hoechstens`):** Für alle Eingaben nie mehr als das Kapital nach den Entnahmen; kein Berechtigter über seinen Ausfall (aus `Ansprueche219.frei219_hoechstens`).
* **Ergänzungsbeträge (`ergaenzung226_grenzen`):** nie über dem Kapital, Zinsen und Ergänzung nie über der Leistung.
* **Ausgedinge nie aufgehoben (`aufhebung227_ausgedinge`):** Für alle Sichten, Ausgänge der Übernahme ohne Anrechnung (auch `offen`), Werte, Deckungen und Wertungen ist ein Ausgedinge nach § 227 Abs 1 Satz 1 nicht aufzuheben (nachgezogen nach dem Review zu EO Paket 12; vorher gab eine offene Übernahme ohne Anrechnung `offen`).
* **§ 227 mit § 200 (`aufhebung227_wie_200`):** Für alle Eingaben ist eine aufzuhebende Last nie ohne Anrechnung zu übernehmen, und ihr Betrag in Anrechnung liegt unter ihrem Wert.
* **Fristende am Feiertag (`beruecksichtigung228_feiertag`):** Rechnerisches Ende am 8. 12. 2026, Tagsatzung am 8., 9. und 10. 12.
* **Gleiche Lesart wie `Lasten200.bestand200` (`bestand200_und_227`):** Für alle Lesarten von `Lasten200.Teildeckung200`, Ausgänge, Werte und Deckungen übernimmt der Ersteher das Bestandrecht nach § 200 Abs 3 genau dann wie eine Dienstbarkeit, wenn § 227 Abs 2 keinen Entschädigungsanspruch regelt; der Bestandnehmer weicht genau dann, wenn der Anspruch besteht; offen ist beides zugleich. Bis EO Paket 11 rechnete `Lasten200.bestand200` nur mit jeder Deckung über null; die Uneinheitlichkeit ist mit der Lesart aufgelöst.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`); nach einem Beitritt kommt es auf den Antrag des führenden betreibenden Gläubigers an (§ 502 Abs 5). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Rechtsfolge = `besteht`; ‚kann das Gericht verfügen‘, ‚darf … entnehmen‘ = Befugnis (`besteht`); ‚nur dann …, wenn‘, ‚Mit Zustimmung‘ = notwendige Bedingung; Schweigen des Textes = ‚nicht geregelt‘.
* Beträge in Cent, Zinssätze in Basispunkten. Entstehung der Forderungen, Dauer, wiederkehrende Leistungen, Übernahme, Kasse, Zustimmungen, Vorrangseinräumung, Abgabe und die Tage der Nachweise sind Tatsachen; die Einheit von Wohnungsrecht und Ausgedinge ist Wertung. Die richterliche Bewertung (§ 225 Abs 1 Satz 1) und die Entschädigung (§ 227 Abs 1 Satz 2) sind Eingaben.
* Tage als `KalenderTag`; die Tagsatzung ist ein Termin, keine Frist.
* Unmögliche Eingaben ergeben `none`: Zinssatz null (`betrag225`), Zuweisung über dem Anspruch (`berichtigung224`, `entschaedigung227`), mehr entnommen als angelegt (`frei225`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Dienstbarkeit224`. Erster Lauf: 65 Mutanten, 52 gültig, 45 getötet, 7 überlebt, 13 ungültig (Typfehler im Mutanten). Danach ein neuer Fall in `frei225_beispiel` (alles entnommen). Zweiter, voller Lauf: 65 Mutanten, 52 gültig, 46 getötet, 6 überlebt, 13 ungültig. Die sechs Überlebenden sind gleichwertig:

* `zinsenErsteher225` und `loeschung226` mit vertauschten Sichten: `beide5b` ist symmetrisch.
* `last225` mit vertauschten Argumenten von `Lasten200.inAnrechnung200` und `beruecksichtigungNach228` mit vertauschten Argumenten von `Wertung.oder`: symmetrisch.
* `zinsenErsteher225` und `beruecksichtigung228` mit verneinter Vorrangseinräumung oder Abgabe in der Wortlaut-Sicht: der Wortlaut liest sie nicht.

Ohne gültigen Werkzeug-Mutanten waren `berichtigung224`, `aufhebung227` und `fristEnde228`; sechs Handmutanten (je eigene Datei unter `~/scratch/eo/tmp-A12/`): immer Barzahlung und Höchstbetrag plus ein Cent (`berichtigung224`), zweimal dieselbe Sicht (`aufhebung227`, je Sicht), Rahmen ohne Verschiebung und nur mit Verschiebung (`fristEnde228`): alle getötet.

Nachlauf mit EO Paket 12 (Lesart `Lasten200.Teildeckung200` in `bestand227`; `--def bestand227`, `-j 1`): 2 Mutanten, 1 gültig, 1 getötet, 1 ungültig. Von Hand dazu getötet: `offen` statt `besteht` vertauscht, `nichtGeregelt` im letzten Zweig, Lesart fest auf `Lasten200.Teildeckung200.volleDeckung` (`bestand200_und_227`, `entschaedigung227_beispiele`).

Nachlauf nach dem Review zu EO Paket 12 (Ausgedinge nie aufgehoben; `--def aufhebungNach227 --def aufhebung227`, `-j 1`): 6 Mutanten, 2 gültig, 2 getötet, 0 überlebt, 4 ungültig. Von Hand dazu getötet: `offen` statt `ausgeschlossen` beim Ausgedinge, Ausgedinge erst nach der Übernahme ohne Anrechnung geprüft, Reallast ‚nicht geregelt‘, beide Sichten nach dem Wortlaut (`aufhebung227_ausgedinge`, `aufhebung227_beispiele`).

## Nicht modelliert

Alle Stellen der §§ 224 bis 228 sind mit `@key` abgebildet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 224, 225, 226, 227, 228 EO, OGH RS0003070, RS0003042, RS0003797, RS0003798, RS0119796, RS0003697 | `anspruch224_hoechstens`, `last225_wie_200`, `frei225_hoechstens`, `ergaenzung226_grenzen`, `aufhebung227_wie_200`, `beruecksichtigung228_feiertag`, `zinsenErsteher225_beispiele`, `loeschung226_grenze`, `aufhebung227_beispiele`, `vormerkung228_abgabe`

namespace AustrianLawLean.EO.Dienstbarkeit224

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Verteilung122 (Rundung125)
open AustrianLawLean.EO.Rang215 (Anspruch216 gesamt216 aufteilung216)
open AustrianLawLean.EO.Lasten200 (Art200 inAnrechnung200)
open AustrianLawLean.EO.Ansprueche219 (Rundung219 Zuweisung219 Forderung219 Empfaenger219 deckungskapital219
  behandlung219 frei219)

/-! ## Höchstbetragshypothek (§ 224) -/

/-- Eine Forderung aus dem Rechtsverhältnis einer Höchstbetragshypothek (Tatsachen): der Tag, an dem sie entstanden ist, ihre Nebengebühren und ihr Kapital (Cent). -/
structure Posten224 where
  /-- Tag der Entstehung. -/
  entstanden : KalenderTag
  /-- Nebengebühren (Cent). -/
  neben : Nat
  /-- Kapital (Cent). -/
  kapital : Nat
  deriving DecidableEq, Repr

/-- **§ 224:** Mit welchem Anspruch (`Rang215.Anspruch216`) nimmt der Gläubiger einer Höchstbetragshypothek an der Verteilung teil? ‚die bis zur letzten Verteilungstagsatzung bereits entstandenen Forderungen des Gläubigers an Kapital und Nebengebühren‘: die Posten, die spätestens am Tag der letzten Tagsatzung entstanden sind (ein Termin, keine Verschiebung), Nebengebühren und Kapital je zusammengezählt. Das Pfandrecht reicht nicht über den Höchstbetrag (Cent; so auch OGH RS0003697): gekürzt in der Reihenfolge von `Rang215.aufteilung216` (Nebengebühren zuerst). Später entstandene Forderungen nennt § 224 nicht; was mit dem nicht aufgezehrten Höchstbetrag geschieht, sagt die geltende Fassung nicht (siehe Kopf).
    * @key p224 -/
def anspruch224 (letzteTagsatzung : KalenderTag) (hoechstbetrag : Nat) (posten : List Posten224) : Anspruch216 :=
  let e := posten.filter fun p => decide (p.entstanden.val.toTag ≤ letzteTagsatzung.val.toTag)
  let t := aufteilung216 ⟨(e.map (·.neben)).sum, (e.map (·.kapital)).sum⟩ hoechstbetrag
  ⟨t.1, t.2⟩

/-- **§ 224:** Wie ist die Zuweisung (Cent) an die Forderungen aus einer Höchstbetragshypothek zu berichtigen? ‚in Gemäßheit der sonst für pfandrechtlich sichergestellte Forderungen der gleichen Art geltenden Vorschriften durch Barzahlung oder Übernahme‘: wie `Ansprueche219.behandlung219` mit der Art der Forderung (Eingabe) und dem Anspruch aus `anspruch224`. `none` wie dort (Zuweisung über dem Anspruch).
    * @key p224 -/
def berichtigung224 (f : Forderung219) (letzteTagsatzung : KalenderTag) (hoechstbetrag : Nat) (posten : List Posten224)
    (zuweisung : Nat) : Option Zuweisung219 :=
  behandlung219 f (anspruch224 letzteTagsatzung hoechstbetrag posten) zuweisung

/-! ## Dienstbarkeiten und Reallasten (§§ 225 und 226) -/

/-- Die Dauer der Dienstbarkeit oder Reallast (§ 225 Abs 1 und 2; Tatsache). -/
inductive Dauer225 where
  /-- Von unbeschränkter Dauer (Abs 1). -/
  | unbeschraenkt
  /-- Von beschränkter Dauer (Abs 2). -/
  | beschraenkt
  deriving DecidableEq, Repr

/-- **§ 225 Abs 1 Satz 1 und 2 (je Rundung):** Mit welchem Betrag (Cent) ist eine Dienstbarkeit oder Reallast zu bewerten, die der Ersteher in Anrechnung auf das Meistbot übernimmt? Berechtigt sie ‚zum Bezuge wiederkehrender Leistungen‘ (Tatsache), ‚dem Kapital gleich, das erforderlich ist, um die vom Tag der Erteilung des Zuschlages an verfallenden Leistungen oder deren Geldwert aus den Zinsen zu berichtigen‘: gleich lautend mit § 219 Abs 1, gerechnet mit `Ansprueche219.deckungskapital219` (Jahresleistung oder ihr Geldwert in Cent, Zinssatz in Basispunkten, `none` bei Zinssatz null). Sonst ‚vom Richter unter Berücksichtigung der Ergebnisse der Schätzung (§ 143) zu bestimmen‘: die richterliche Bewertung (Cent) ist Eingabe. Für die beschränkte Dauer rechnet das Modell das Deckungskapital des Abs 2 ebenso (siehe Kopf).
    * @key p225/abs1/satz1
    * @key p225/abs1/satz2 -/
def betrag225 (r : Rundung219) (wiederkehrend : Bool) (bewertung jahresleistung zinssatz : Nat) : Option Nat :=
  if wiederkehrend then deckungskapital219 r jahresleistung zinssatz else some bewertung

/-- **§ 225 Abs 1 Satz 3 und Abs 2 Satz 1:** Wie ist der Betrag zu behandeln, der aus der Verteilungsmasse auf eine vom Ersteher in Anrechnung auf das Meistbot übernommene Last entfällt (Cent)? Er ist der Betrag der Last (etwa aus `betrag225`), höchstens ihre Deckung nach dem Rang (`Lasten200.inAnrechnung200`). Bei unbeschränkter Dauer ‚wird diesem ausgefolgt‘: dem Ersteher, also in Anrechnung auf das Meistbot übernommen (Feld uebernommen von `Ansprueche219.Zuweisung219`). Bei beschränkter Dauer ‚ist das Deckungskapital zinstragend anzulegen‘ (Feld angelegt).
    * @key p225/abs1/satz3
    * @key p225/abs2/satz1 -/
def last225 (d : Dauer225) (betrag deckung : Nat) : Zuweisung219 :=
  let z := inAnrechnung200 betrag deckung
  match d with
  | .unbeschraenkt => ⟨0, 0, z⟩
  | .beschraenkt => ⟨0, z, 0⟩

/-- **§ 225 Abs 2 Satz 2 (je Sicht):** Wem gebühren die Zinsen des Deckungskapitals einer Last von beschränkter Dauer? Nach dem **Wortlaut** ‚für die Dauer der fraglichen Last dem Ersteher‘. Nach der **Rechtsprechung** bei einer Vorrangseinräumung (Tatsache) zugunsten des vorgetretenen Rechts (OGH RS0003042; `Ansprueche219.Empfaenger219.glaeubiger`: dessen Berechtigter), sonst dem Ersteher. -/
def zinsenEmpfaengerNach225 (s : Sicht5b) (vorrangEingeraeumt : Bool) : Empfaenger219 :=
  match s with
  | .wortlaut => .ersteher
  | .rechtsprechung => if vorrangEingeraeumt then .glaeubiger else .ersteher

/-- **§ 225 Abs 2 Satz 2 (je Sicht):** Gebühren die Zinsen des angelegten Deckungskapitals dem Ersteher? Bei beschränkter Dauer `besteht`, wenn `zinsenEmpfaengerNach225` den Ersteher nennt, sonst `ausgeschlossen`. Bei unbeschränkter Dauer wird nichts angelegt; Satz 2 sagt nichts.
    * @key p225/abs2/satz2 -/
def zinsenErsteherNach225 (s : Sicht5b) (d : Dauer225) (vorrangEingeraeumt : Bool) : Ausgang :=
  match d with
  | .unbeschraenkt => .nichtGeregelt
  | .beschraenkt => if zinsenEmpfaengerNach225 s vorrangEingeraeumt = .ersteher then .besteht else .ausgeschlossen

/-- **§ 225 Abs 2 Satz 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p225/abs2/satz2 -/
def zinsenErsteher225 (d : Dauer225) (vorrangEingeraeumt : Bool) : Ausgang :=
  beide5b (zinsenErsteherNach225 .wortlaut d vorrangEingeraeumt) (zinsenErsteherNach225 .rechtsprechung d vorrangEingeraeumt)

/-- **§ 225 Abs 2 Satz 3 mit § 226 Abs 2 Satz 2 (je Rundung):** Wie ist das frei werdende Deckungskapital (Cent) zu verwenden, nachdem der Ersteher Ergänzungsbeträge (Cent) daraus entnommen hat? ‚im Sinne des § 219 Abs. 2‘: der Rest über `Ansprueche219.frei219` an die nicht mehr voll zum Zug gelangenden Berechtigten (Ausfälle in Stufen), dann an den Verpflichteten. Mehr entnommen als angelegt ist unmöglich: `none`.
    * @key p225/abs2/satz3 -/
def frei225 (r : Rundung125) (kapital entnommen : Nat) (ausfaelle : List (List Nat)) : Option (List (List Nat) × Nat) :=
  if kapital < entnommen then none else some (frei219 r (kapital - entnommen) ausfaelle)

/-- **§ 226 Abs 1:** Wie ist die Last nach § 225 zu behandeln (Dauer, und ob sie zu wiederkehrenden Leistungen berechtigt)? Ein einverleibtes Ausgedinge ‚wie Reallasten von beschränkter Dauer, die zu wiederkehrenden Leistungen verpflichten‘; andere Lasten nach ihrer Dauer und Art (Tatsachen).
    * @key p226/abs1 -/
def behandlung226 (a : Art200) (beschraenkt wiederkehrend : Bool) : Dauer225 × Bool :=
  match a with
  | .ausgedinge => (.beschraenkt, true)
  | _ => (if beschraenkt then .beschraenkt else .unbeschraenkt, wiederkehrend)

/-- **§ 226 Abs 2 Satz 1:** Hat der Ersteher dem Berechtigten die Natural- und Geldleistungen ‚kraft des übernommenen Ausgedinges‘ zu gewähren? Übernommen (Tatsache): Pflicht (`besteht`); sonst sagt Satz 1 nichts.
    * @key p226/abs2/satz1 -/
def pflicht226 (uebernommen : Bool) : Ausgang :=
  if uebernommen then .besteht else .nichtGeregelt

/-- **§ 226 Abs 2 Satz 2:** Welchen Ergänzungsbetrag (Cent) darf der Ersteher für einen Zeitraum aus dem Deckungskapital entnehmen? ‚Ist die … Deckung zu gering, um aus ihren Zinsen diese Leistung oder ihren Geldwert voll zu berichtigen‘: die Leistung (oder ihr Geldwert) minus die Zinsen des Zeitraums (Cent), höchstens das noch vorhandene Deckungskapital. Decken die Zinsen die Leistung, ist nichts zu ergänzen (null). Ob die Deckung von Anfang an oder erst später zu gering ist, sagt der Text nicht; beides zählt (so auch OGH RS0003759).
    * @key p226/abs2/satz2 -/
def ergaenzung226 (leistung zinsen kapitalRest : Nat) : Nat :=
  min (leistung - zinsen) kapitalRest

/-- **§ 226 Abs 2 (je Sicht):** Ist dem Ersteher die Löschung der Last des Ausgedinges zu bewilligen (vorhandenes Deckungskapital in Cent)? Nach dem **Wortlaut** sagt § 226 nichts (‚nicht geregelt‘). Nach der **Rechtsprechung** ‚erst wenn das Deckungskapital … voll erschöpft ist‘ (OGH RS0003797): bei null `besteht`, sonst `ausgeschlossen`.
    * @key p226/abs2/satz2 -/
def loeschungNach226 (s : Sicht5b) (kapitalRest : Nat) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => if kapitalRest = 0 then .besteht else .ausgeschlossen

/-- **§ 226 Abs 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p226/abs2/satz2 -/
def loeschung226 (kapitalRest : Nat) : Ausgang :=
  beide5b (loeschungNach226 .wortlaut kapitalRest) (loeschungNach226 .rechtsprechung kapitalRest)

/-- **§ 226 Abs 3:** Kann das Gericht verfügen, dass das Deckungskapital in eine Altersversorgungskasse zugunsten des Ausgedingsberechtigten eingezahlt wird? ‚wo Altersversorgungskassen bestehen‘ (Tatsache; sonst sagt Abs 3 nichts) und ‚Mit Zustimmung des Ausgedingsberechtigten und der auf das Deckungskapital gewiesenen Personen‘ (Tatsachen): Befugnis (`besteht`); fehlt eine Zustimmung, `ausgeschlossen` (notwendige Bedingung).
    * @key p226/abs3 -/
def kasse226 (kasseBesteht zustimmungBerechtigter zustimmungGewiesene : Bool) : Ausgang :=
  if !kasseBesteht then .nichtGeregelt
  else if zustimmungBerechtigter && zustimmungGewiesene then .besteht else .ausgeschlossen

/-! ## Entschädigungsansprüche (§ 227) -/

/-- **§ 227 Abs 1 Satz 1 (je Sicht):** Ist die Last aufzuheben, so dass an ihre Stelle der Entschädigungsanspruch tritt? Eingaben: die Art (`Lasten200.Art200`), ob sie ohne Anrechnung auf das Meistbot zu übernehmen ist (Ausgang, etwa aus `Lasten200.ohneAnrechnung200`), ihr Wert und ihre Deckung nach dem Rang (Cent), und ob ein Wohnungsrecht mit einem Ausgedinge eine Einheit bildet (Wertung). Nach dem **Wortlaut**: Dienstbarkeiten und Reallasten, ‚für welche aus der Verteilungsmasse nicht mehr die volle Deckung erübrigt‘ (Deckung unter dem Wert), `besteht`; ‚mit Ausnahme der Ausgedinge‘, die nach § 226 Abs 2 aufrecht bleiben: `ausgeschlossen`, bei jeder Deckung und jedem Ausgang der Übernahme ohne Anrechnung (die Ausnahme steht fest, auch wenn diese Frage offen ist). Mit voller Deckung, für Bestandrechte (Abs 2 regelt nur die Entschädigung, `bestand227`) und öffentlich-rechtliche Lasten sagt Satz 1 nichts. Eine andere ohne Anrechnung zu übernehmende Last ist nicht aus der Verteilungsmasse zu decken (‚nicht geregelt‘; offen: `offen`, wenn die Last sonst aufzuheben wäre). Nach der **Rechtsprechung** ist ein Wohnungsrecht, das mit dem Ausgedinge eine Einheit bildet, wie das Ausgedinge nicht aufzuheben (OGH RS0003798).
    * @key p227/abs1/satz1 -/
def aufhebungNach227 (s : Sicht5b) (a : Art200) (ohneAnrechnung : Ausgang) (wert deckung : Nat)
    (einheitMitAusgedinge : Wertung) : Ausgang :=
  let grund : Ausgang :=
    if wert ≤ deckung then .nichtGeregelt
    else match a with
      | .dienstbarkeit _ =>
        match s with
        | .wortlaut => .besteht
        | .rechtsprechung =>
          match einheitMitAusgedinge with
          | .ja => .ausgeschlossen
          | .offen => .offen
          | .nein => .besteht
      | .reallast => .besteht
      | .ausgedinge | .bestandrecht | .oeffentlich => .nichtGeregelt
  match a, ohneAnrechnung with
  | .ausgedinge, _ => .ausgeschlossen
  | _, .besteht => .nichtGeregelt
  | _, .offen => if grund = .nichtGeregelt then .nichtGeregelt else .offen
  | _, _ => grund

/-- **§ 227 Abs 1 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p227/abs1/satz1 -/
def aufhebung227 (a : Art200) (ohneAnrechnung : Ausgang) (wert deckung : Nat) (einheitMitAusgedinge : Wertung) : Ausgang :=
  beide5b (aufhebungNach227 .wortlaut a ohneAnrechnung wert deckung einheitMitAusgedinge)
    (aufhebungNach227 .rechtsprechung a ohneAnrechnung wert deckung einheitMitAusgedinge)

/-- **§ 227 Abs 1 Satz 2:** Wie ist die Entschädigung (vom Richter bestimmt, Cent) aus der Zuweisung (Cent, nach der ‚Rangordnung, die dem aufgehobenen Recht zukam‘, aus `Rang215.verteilung216`) zu berichtigen? ‚nach Zulänglichkeit der Verteilungsmasse … durch Barzahlung‘: als Kapital ohne Nebengebühren mit `Ansprueche219.Forderung219.bar`; reicht die Masse nicht, nur teilweise (so auch OGH RS0003823). `none` wie `Ansprueche219.behandlung219` (Zuweisung über der Entschädigung).
    * @key p227/abs1/satz2 -/
def entschaedigung227 (entschaedigung zuweisung : Nat) : Option Zuweisung219 :=
  behandlung219 .bar ⟨0, entschaedigung⟩ zuweisung

/-- **§ 227 Abs 2 (je Lesart):** Besteht ein Entschädigungsanspruch für ein einverleibtes Bestandrecht? ‚Das Gleiche gilt betreffs der Entschädigungsansprüche für ein nicht auf den Ersteher überwiesenes einverleibtes Bestandrecht‘: nicht überwiesen ist es, wenn es nicht ohne Anrechnung zu übernehmen ist (Ausgang, etwa `Lasten200.ohneAnrechnung200`) und nach der Lesart `Lasten200.Teildeckung200` nicht gedeckt ist (`Lasten200.gedeckt200`; ‚Das Gleiche‘ wie Abs 1 spricht für `Lasten200.Teildeckung200.volleDeckung`): `besteht`; ohne Anrechnung zu übernehmen oder gedeckt sagt Abs 2 nichts; offen `offen`. Berichtigt wird wie Abs 1 Satz 2 (`entschaedigung227`).
    * @key p227/abs2 -/
def bestand227 (t : Lasten200.Teildeckung200) (ohneAnrechnung : Ausgang) (wert deckung : Nat) : Ausgang :=
  if Lasten200.gedeckt200 t wert deckung then .nichtGeregelt
  else match ohneAnrechnung with
    | .besteht => .nichtGeregelt
    | .offen => .offen
    | _ => .besteht

/-! ## Bücherliche Vormerkungen (§ 228) -/

/-- **§ 228 (Fristende):** Wann endet die Frist für die Einleitung des Rechtfertigungsverfahrens (rechnerisches Ende als Eingabe; die Frist bestimmt das Grundbuchsrecht)? Ob ein Ende an einem Samstag, Sonntag oder Feiertag verschoben wird, sagt § 228 nicht. In Grundbuchssachen gilt § 126 Abs 2 ZPO nicht, wohl aber Art 5 EuFrÜb (OGH RS0060996, Wortlaut in `Grundlagen.Fristende`), darum materielle Frist (`Fristart78.Art78.materiell`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen.
    * @key p228 -/
def fristEnde228 (k : Fristkalender) (rechnerisch : KalenderTag) : Ende :=
  Fristart78.ende78 .materiell k rechnerisch.val.toTag

/-- **§ 228 (je Sicht):** Ist die bücherliche Vormerkung bei der Verteilung zu berücksichtigen? ‚nur dann …, wenn spätestens bei der letzten Verteilungstagsatzung nachgewiesen wird, dass das Verfahren zur Rechtfertigung der Vormerkung sich im Zuge befindet‘ (Tag des Nachweises; der Tag der Tagsatzung zählt) ‚oder wenn zu dieser Zeit die Frist für die Einleitung dieses Verfahrens noch nicht abgelaufen ist‘ (Fristende, etwa `fristEnde228`): notwendige Bedingung; erfüllt sagt § 228 nichts weiter (‚nicht geregelt‘), fehlt sie `ausgeschlossen`. Nach der **Rechtsprechung** ist ein für Abgaben vorgemerktes Pfandrecht (Tatsache), für das eine Rechtfertigung durch Klage nicht in Betracht kommt, stets zu berücksichtigen (OGH RS0119796: `besteht`, behandelt nach `forderung228`).
    * @key p228 -/
def beruecksichtigungNach228 (s : Sicht5b) (abgabe : Bool) (nachweis : Option KalenderTag) (letzteTagsatzung : KalenderTag)
    (fristEnde : Ende) : Ausgang :=
  let nachgewiesen : Wertung := match nachweis with
    | some n => Wertung.ofBool (decide (n.val.toTag ≤ letzteTagsatzung.val.toTag))
    | none => .nein
  let wortlaut := notwendigeBedingung (Wertung.oder nachgewiesen (fristEnde.rechtzeitig letzteTagsatzung.val.toTag))
  match s with
  | .wortlaut => wortlaut
  | .rechtsprechung => if abgabe then .besteht else wortlaut

/-- **§ 228 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p228 -/
def beruecksichtigung228 (abgabe : Bool) (nachweis : Option KalenderTag) (letzteTagsatzung : KalenderTag) (fristEnde : Ende) :
    Ausgang :=
  beide5b (beruecksichtigungNach228 .wortlaut abgabe nachweis letzteTagsatzung fristEnde)
    (beruecksichtigungNach228 .rechtsprechung abgabe nachweis letzteTagsatzung fristEnde)

/-- **§ 228 mit § 221 Abs 1 (Rechtsprechung):** Wie ist die durch ein für Abgaben vorgemerktes Pfandrecht gesicherte Forderung zu berichtigen? Nach OGH RS0119796 als aufschiebend bedingte Forderung (`Ansprueche219.Forderung219.aufschiebend`: zuweisen, aber zinstragend anlegen), ‚es sei denn, dass spätestens in der Verteilungstagsatzung ein Rückstandsausweis vorgelegt wird‘ (Tag der Vorlage): dann sofort (`Ansprueche219.Forderung219.bar`). Der Wortlaut des § 228 sagt zur Art der Berichtigung nichts. -/
def forderung228 (rueckstandsausweis : Option KalenderTag) (letzteTagsatzung : KalenderTag) : Forderung219 :=
  match rueckstandsausweis with
  | some r => if r.val.toTag ≤ letzteTagsatzung.val.toTag then .bar else .aufschiebend
  | none => .aufschiebend

/-! ## Sätze -/

/-- Die Posten mit einer Bedingung übersteigen zusammen nie alle Posten. -/
theorem summe_filter224 (f : Posten224 → Nat) (q : Posten224 → Bool) :
    ∀ l : List Posten224, ((l.filter q).map f).sum ≤ (l.map f).sum
  | [] => by simp
  | x :: xs => by
    have ih := summe_filter224 f q xs
    by_cases h : q x = true
    · simp [h]; omega
    · simp [h]; omega

/-- **§ 224 (für alle Tagsatzungen, Höchstbeträge und Posten):** Der Anspruch übersteigt nie den Höchstbetrag und nie die Summe aller Forderungen; die Nebengebühren gehen vor dem Kapital (OGH RS0003697). -/
theorem anspruch224_hoechstens (t : KalenderTag) (h : Nat) (p : List Posten224) :
    gesamt216 (anspruch224 t h p) ≤ h ∧
    gesamt216 (anspruch224 t h p) ≤ (p.map (·.neben)).sum + (p.map (·.kapital)).sum := by
  have h1 := summe_filter224 (·.neben) (fun x => decide (x.entstanden.val.toTag ≤ t.val.toTag)) p
  have h2 := summe_filter224 (·.kapital) (fun x => decide (x.entstanden.val.toTag ≤ t.val.toTag)) p
  simp only [anspruch224, gesamt216, aufteilung216] at h1 h2 ⊢
  omega

/-- **§ 224 (für alle Arten, Tagsatzungen, Höchstbeträge, Posten und Zuweisungen):** Die Berichtigung ergibt genau die Zuweisung und übersteigt nie den Höchstbetrag. -/
theorem berichtigung224_hoechstens (f : Forderung219) (t : KalenderTag) (h : Nat) (p : List Posten224) (z : Nat)
    (w : Zuweisung219) (hw : berichtigung224 f t h p z = some w) :
    w.bar + w.angelegt + w.uebernommen = z ∧ z ≤ h := by
  have := Ansprueche219.behandlung219_hoechstens f _ z w hw
  have := (anspruch224_hoechstens t h p).1
  omega

/-- **§ 224, Grenze und Feiertag:** Letzte Verteilungstagsatzung am 8. 12. 2026. Kredit 30 000 Euro am 1. 6. 2026 (Zinsen 1 000 Euro), weitere 5 000 Euro am 8. 12., 7 000 Euro am 9. 12. Höchstbetrag 50 000 Euro: Anspruch 1 000 Euro Nebengebühren und 35 000 Euro Kapital (die Forderung vom 9. 12. zählt nicht). Höchstbetrag 30 000 Euro: 1 000 und 29 000 Euro. Berichtigung als Barforderung mit Zuweisung 30 000 Euro: ganz bar; als übernommene Forderung: 1 000 Euro bar, 29 000 Euro übernommen. -/
theorem anspruch224_grenze :
    anspruch224 (kt 2026 12 8) 5000000
      [⟨kt 2026 6 1, 100000, 3000000⟩, ⟨kt 2026 12 8, 0, 500000⟩, ⟨kt 2026 12 9, 0, 700000⟩] = ⟨100000, 3500000⟩ ∧
    anspruch224 (kt 2026 12 8) 3000000
      [⟨kt 2026 6 1, 100000, 3000000⟩, ⟨kt 2026 12 8, 0, 500000⟩, ⟨kt 2026 12 9, 0, 700000⟩] = ⟨100000, 2900000⟩ ∧
    berichtigung224 .bar (kt 2026 12 8) 3000000
      [⟨kt 2026 6 1, 100000, 3000000⟩, ⟨kt 2026 12 8, 0, 500000⟩, ⟨kt 2026 12 9, 0, 700000⟩] 3000000 =
      some ⟨3000000, 0, 0⟩ ∧
    berichtigung224 .uebernahme (kt 2026 12 8) 3000000
      [⟨kt 2026 6 1, 100000, 3000000⟩, ⟨kt 2026 12 8, 0, 500000⟩, ⟨kt 2026 12 9, 0, 700000⟩] 3000000 =
      some ⟨100000, 0, 2900000⟩ ∧
    berichtigung224 .bar (kt 2026 12 8) 3000000 [⟨kt 2026 6 1, 100000, 3000000⟩] 3000001 = none := by
  decide +kernel

/-- **§ 225 Abs 1 (Beispiele):** Reallast mit wiederkehrenden Leistungen von 1 200 Euro im Jahr bei 3 %: 40 000 Euro (wie `Ansprueche219.deckungskapital219`); Zinssatz null unmöglich. Wegedienstbarkeit vom Richter mit 8 000 Euro bewertet: 8 000 Euro. -/
theorem betrag225_beispiele :
    betrag225 .auf true 0 120000 300 = some 4000000 ∧
    betrag225 .auf true 0 120000 0 = none ∧
    betrag225 .auf false 800000 120000 0 = some 800000 := by decide

/-- **§ 225 Abs 1 Satz 3 und Abs 2 Satz 1 mit § 200 Abs 1 Satz 2 (für alle Dauern, Beträge und Deckungen):** Ausgefolgt oder angelegt wird genau der Betrag in Anrechnung nach `Lasten200.inAnrechnung200`, also nie mehr als der Betrag der Last und nie mehr als ihre Deckung; nichts wird bar an Dritte zugewiesen. -/
theorem last225_wie_200 (d : Dauer225) (b dk : Nat) :
    (last225 d b dk).bar = 0 ∧ (last225 d b dk).angelegt + (last225 d b dk).uebernommen = inAnrechnung200 b dk ∧
    inAnrechnung200 b dk ≤ b ∧ inAnrechnung200 b dk ≤ dk := by
  cases d <;> simp [last225, inAnrechnung200] <;> omega

/-- **§ 225 (Beispiele):** Unbeschränkte Wegedienstbarkeit 8 000 Euro, voll gedeckt: dem Ersteher ausgefolgt (übernommen). Ausgedinge (beschränkt) mit Deckungskapital 40 000 Euro, gedeckt nur 25 000 Euro: 25 000 Euro angelegt. -/
theorem last225_beispiele :
    last225 .unbeschraenkt 800000 1000000 = ⟨0, 0, 800000⟩ ∧
    last225 .beschraenkt 4000000 2500000 = ⟨0, 2500000, 0⟩ := by decide

/-- **§ 225 Abs 2 Satz 2 (Spannung OGH RS0003042):** Ohne Vorrangseinräumung gebühren die Zinsen in beiden Sichten dem Ersteher; mit ihr nach dem Wortlaut dem Ersteher, nach der Rechtsprechung dem vorgetretenen Recht (zusammen `offen`). Bei unbeschränkter Dauer nichts angelegt. -/
theorem zinsenErsteher225_beispiele :
    zinsenErsteher225 .beschraenkt false = .besteht ∧
    zinsenEmpfaengerNach225 .wortlaut true = .ersteher ∧ zinsenEmpfaengerNach225 .rechtsprechung true = .glaeubiger ∧
    zinsenErsteherNach225 .rechtsprechung .beschraenkt true = .ausgeschlossen ∧
    zinsenErsteher225 .beschraenkt true = .offen ∧
    zinsenErsteher225 .unbeschraenkt true = .nichtGeregelt := by decide

/-- **§ 225 Abs 2 Satz 3 (für alle Rundungen, Beträge und Ausfälle):** Was aus dem frei werdenden Deckungskapital überwiesen wird und dem Verpflichteten bleibt, übersteigt nie das Kapital nach den Entnahmen; kein Berechtigter erhält mehr als seinen Ausfall (aus `Ansprueche219.frei219_hoechstens`). -/
theorem frei225_hoechstens (r : Rundung125) (k e : Nat) (l : List (List Nat)) (x : List (List Nat) × Nat)
    (h : frei225 r k e l = some x) :
    (x.1.map List.sum).sum + x.2 + e ≤ k ∧ ∀ p ∈ x.1.zip l, ∀ q ∈ p.1.zip p.2, q.1 ≤ q.2 := by
  unfold frei225 at h
  split at h
  · cases h
  · rename_i hk
    cases h
    have := Ansprueche219.frei219_hoechstens r (k - e) l
    exact ⟨by omega, this.2.2⟩

/-- **§ 225 Abs 2 Satz 3 mit § 226 Abs 2 (Beispiel):** Deckungskapital 40 000 Euro, Ergänzungen 4 000 Euro entnommen, ein Ausfall von 30 000 Euro: 30 000 Euro überwiesen, 6 000 Euro an den Verpflichteten. Alles entnommen: nichts frei. Mehr entnommen als angelegt: unmöglich. -/
theorem frei225_beispiel :
    frei225 .abwaerts 4000000 400000 [[3000000]] = some ([[3000000]], 600000) ∧
    frei225 .abwaerts 4000000 4000000 [[3000000]] = some ([[0]], 0) ∧
    frei225 .abwaerts 4000000 4000001 [[3000000]] = none := by decide

/-- **§ 226 (Beispiele):** Das Ausgedinge ist immer beschränkt und wiederkehrend; eine Dienstbarkeit nach ihren Tatsachen. Pflicht zur Leistung nur nach Übernahme. Leistung 1 200 Euro, Zinsen 900 Euro, Kapital 10 000 Euro: Ergänzung 300 Euro; Kapital nur 200 Euro: 200 Euro; Zinsen 1 500 Euro: nichts. Kasse nur mit beiden Zustimmungen; ohne Kasse sagt Abs 3 nichts. -/
theorem ausgedinge226_beispiele :
    behandlung226 .ausgedinge false false = (.beschraenkt, true) ∧
    behandlung226 (.dienstbarkeit false) false false = (.unbeschraenkt, false) ∧
    behandlung226 .reallast true true = (.beschraenkt, true) ∧
    pflicht226 true = .besteht ∧ pflicht226 false = .nichtGeregelt ∧
    ergaenzung226 120000 90000 1000000 = 30000 ∧ ergaenzung226 120000 90000 20000 = 20000 ∧
    ergaenzung226 120000 150000 1000000 = 0 ∧
    kasse226 true true true = .besteht ∧ kasse226 true true false = .ausgeschlossen ∧
    kasse226 true false true = .ausgeschlossen ∧ kasse226 false true true = .nichtGeregelt := by decide

/-- **§ 226 Abs 2 (für alle Leistungen, Zinsen und Kapitalien):** Die Ergänzung übersteigt nie das vorhandene Kapital, und Zinsen und Ergänzung zusammen übersteigen nie die Leistung. -/
theorem ergaenzung226_grenzen (l z k : Nat) :
    ergaenzung226 l z k ≤ k ∧ (z ≤ l → z + ergaenzung226 l z k ≤ l) ∧ (l ≤ z → ergaenzung226 l z k = 0) := by
  simp only [ergaenzung226]; omega

/-- **§ 226 Abs 2 (Spannung OGH RS0003797, Grenze):** Kapital erschöpft (null): nach dem Wortlaut nichts, nach der Rechtsprechung Löschung (zusammen `offen`). Ein Cent übrig: nach der Rechtsprechung ausgeschlossen (zusammen `offen`). -/
theorem loeschung226_grenze :
    loeschungNach226 .wortlaut 0 = .nichtGeregelt ∧ loeschungNach226 .rechtsprechung 0 = .besteht ∧
    loeschungNach226 .rechtsprechung 1 = .ausgeschlossen ∧
    loeschung226 0 = .offen ∧ loeschung226 1 = .offen := by decide

/-- **§ 227 Abs 1 Satz 1 (Grenze, Beispiele und Spannung OGH RS0003798):** Wegedienstbarkeit im Wert von 8 000 Euro, Deckung 8 000 Euro: nichts; 7 999,99 Euro: aufzuheben. Ausgedinge ohne volle Deckung: nicht aufzuheben, auch wenn offen ist, ob es ohne Anrechnung zu übernehmen ist, und auch bei voller Deckung. Reallast: aufzuheben. Ohne Anrechnung zu übernehmen: nichts; offen: `offen`. Wohnungsrecht als Einheit mit dem Ausgedinge: nach dem Wortlaut aufzuheben, nach der Rechtsprechung nicht (zusammen `offen`); Einheit offen: `offen`. Bestandrecht und öffentlich-rechtliche Last: nichts. -/
theorem aufhebung227_beispiele :
    aufhebung227 (.dienstbarkeit false) .ausgeschlossen 800000 800000 .nein = .nichtGeregelt ∧
    aufhebung227 (.dienstbarkeit false) .ausgeschlossen 800000 799999 .nein = .besteht ∧
    aufhebung227 .ausgedinge .ausgeschlossen 800000 0 .nein = .ausgeschlossen ∧
    aufhebung227 .ausgedinge .offen 800000 0 .nein = .ausgeschlossen ∧
    aufhebung227 .ausgedinge .besteht 800000 0 .nein = .ausgeschlossen ∧
    aufhebung227 .ausgedinge .ausgeschlossen 800000 800000 .nein = .ausgeschlossen ∧
    aufhebung227 .reallast .ausgeschlossen 800000 0 .nein = .besteht ∧
    aufhebung227 (.dienstbarkeit true) .besteht 800000 0 .nein = .nichtGeregelt ∧
    aufhebung227 (.dienstbarkeit false) .offen 800000 0 .nein = .offen ∧
    aufhebung227 (.dienstbarkeit false) .offen 800000 800000 .nein = .nichtGeregelt ∧
    aufhebungNach227 .wortlaut (.dienstbarkeit false) .ausgeschlossen 800000 0 .ja = .besteht ∧
    aufhebungNach227 .rechtsprechung (.dienstbarkeit false) .ausgeschlossen 800000 0 .ja = .ausgeschlossen ∧
    aufhebung227 (.dienstbarkeit false) .ausgeschlossen 800000 0 .ja = .offen ∧
    aufhebungNach227 .rechtsprechung (.dienstbarkeit false) .ausgeschlossen 800000 0 .offen = .offen ∧
    aufhebung227 .bestandrecht .ausgeschlossen 800000 0 .nein = .nichtGeregelt ∧
    aufhebung227 .oeffentlich .nichtGeregelt 800000 0 .nein = .nichtGeregelt := by decide

/-- **§ 227 Abs 1 Satz 1, Ausnahme der Ausgedinge (für alle Sichten, Ausgänge, Werte, Deckungen und Wertungen):** Wird ein Ausgedinge je aufgehoben? Nie: in jeder Sicht und zusammen `ausgeschlossen`. -/
theorem aufhebung227_ausgedinge (s : Sicht5b) (o : Ausgang) (w d : Nat) (e : Wertung) :
    aufhebungNach227 s .ausgedinge o w d e = .ausgeschlossen ∧ aufhebung227 .ausgedinge o w d e = .ausgeschlossen := by
  simp [aufhebungNach227, aufhebung227, beide5b]

/-- **§ 227 mit § 200 Abs 1 Satz 2 (für alle Arten, Werte, Deckungen und Wertungen):** Ist eine Last nach Satz 1 aufzuheben (in einer der Sichten `besteht`), dann ist sie nicht ohne Anrechnung zu übernehmen, und der Betrag in Anrechnung nach `Lasten200.inAnrechnung200` liegt unter ihrem Wert. -/
theorem aufhebung227_wie_200 (s : Sicht5b) (a : Art200) (o : Ausgang) (w d : Nat) (e : Wertung)
    (h : aufhebungNach227 s a o w d e = .besteht) : o ≠ .besteht ∧ inAnrechnung200 w d < w := by
  unfold aufhebungNach227 at h
  by_cases hw : w ≤ d
  · cases a <;> cases o <;> simp [hw] at h
  · refine ⟨?_, by simp only [inAnrechnung200]; omega⟩
    intro ho; subst ho; cases a <;> simp at h

/-- **§ 227 Abs 1 Satz 2 und Abs 2 (Beispiele):** Entschädigung 8 000 Euro, Zuweisung 5 000 Euro: 5 000 Euro bar (teilweise, sofort); Zuweisung über der Entschädigung: unmöglich. Bestandrecht mit Deckung unter dem Wert: Entschädigungsanspruch nach `Lasten200.Teildeckung200.volleDeckung`, nach `Lasten200.Teildeckung200.jedeDeckung` nicht; ohne Deckung in beiden; voll gedeckt oder ohne Anrechnung zu übernehmen: nichts; offen: `offen`. -/
theorem entschaedigung227_beispiele :
    entschaedigung227 800000 500000 = some ⟨500000, 0, 0⟩ ∧ entschaedigung227 800000 800001 = none ∧
    bestand227 .volleDeckung .ausgeschlossen 800000 799999 = .besteht ∧
    bestand227 .jedeDeckung .ausgeschlossen 800000 799999 = .nichtGeregelt ∧
    bestand227 .jedeDeckung .ausgeschlossen 800000 0 = .besteht ∧
    bestand227 .volleDeckung .ausgeschlossen 800000 800000 = .nichtGeregelt ∧
    bestand227 .volleDeckung .besteht 800000 0 = .nichtGeregelt ∧ bestand227 .volleDeckung .offen 800000 0 = .offen := by
  decide

/-- **§ 227 Abs 2 mit § 200 Abs 3 (für alle Lesarten, Ausgänge, Werte und Deckungen):** Der Ersteher muss das eingetragene Bestandrecht nach `Lasten200.bestand200` genau dann wie eine Dienstbarkeit übernehmen, wenn § 227 Abs 2 keinen Entschädigungsanspruch regelt (‚nicht geregelt‘); der Bestandnehmer muss nach Aufkündigung weichen genau dann, wenn der Entschädigungsanspruch besteht; die Stellung ist offen (`none`) genau dann, wenn der Anspruch `offen` ist. -/
theorem bestand200_und_227 (t : Lasten200.Teildeckung200) (o : Ausgang) (w d : Nat) :
    (Lasten200.bestand200 t o w d = some .wieDienstbarkeit ↔ bestand227 t o w d = .nichtGeregelt) ∧
    (Lasten200.bestand200 t o w d = some .weichtNachAufkuendigung ↔ bestand227 t o w d = .besteht) ∧
    (Lasten200.bestand200 t o w d = none ↔ bestand227 t o w d = .offen) := by
  cases h : Lasten200.gedeckt200 t w d <;> cases o <;>
    simp [Lasten200.bestand200, bestand227, h, ABGB.BestandAufhebung.lage1121]

/-- **§ 228, Fristende am Feiertag:** Rechnerisches Ende der Rechtfertigungsfrist am Dienstag, 8. 12. 2026 (Feiertag): Die Frist endet am 9. 12. Letzte Tagsatzung am 8. oder 9. 12. ohne Nachweis: die Frist läuft noch (‚nicht geregelt‘); am 10. 12.: nicht zu berücksichtigen. Nachweis am 10. 12. bei Tagsatzung am 10. 12.: rechtzeitig; Nachweis am 11. 12.: zu spät. -/
theorem beruecksichtigung228_feiertag :
    fristEnde228 kalender2026 (kt 2026 12 8) = .am (kt 2026 12 9).val.toTag ∧
    beruecksichtigung228 false none (kt 2026 12 8) (fristEnde228 kalender2026 (kt 2026 12 8)) = .nichtGeregelt ∧
    beruecksichtigung228 false none (kt 2026 12 9) (fristEnde228 kalender2026 (kt 2026 12 8)) = .nichtGeregelt ∧
    beruecksichtigung228 false none (kt 2026 12 10) (fristEnde228 kalender2026 (kt 2026 12 8)) = .ausgeschlossen ∧
    beruecksichtigung228 false (some (kt 2026 12 10)) (kt 2026 12 10) (fristEnde228 kalender2026 (kt 2026 12 8)) =
      .nichtGeregelt ∧
    beruecksichtigung228 false (some (kt 2026 12 11)) (kt 2026 12 10) (fristEnde228 kalender2026 (kt 2026 12 8)) =
      .ausgeschlossen := by
  decide +kernel

/-- **§ 228, Fristende am Karfreitag:** Rechnerisches Ende am Karfreitag, 3. 4. 2026; ob es auf Dienstag, 7. 4. rückt, ist offen. Letzte Tagsatzung ohne Nachweis am 7. 4.: `offen`; am 8. 4.: nicht zu berücksichtigen. -/
theorem beruecksichtigung228_karfreitag :
    fristEnde228 kalender2026 (kt 2026 4 3) = .offen (kt 2026 4 3).val.toTag (kt 2026 4 7).val.toTag ∧
    beruecksichtigung228 false none (kt 2026 4 7) (fristEnde228 kalender2026 (kt 2026 4 3)) = .offen ∧
    beruecksichtigung228 false none (kt 2026 4 8) (fristEnde228 kalender2026 (kt 2026 4 3)) = .ausgeschlossen := by
  decide +kernel

/-- **§ 228 (Spannung zum vorgemerkten Abgabenpfandrecht):** Ein für Abgaben vorgemerktes Pfandrecht nach Ablauf der Frist ohne Nachweis: nach dem Wortlaut nicht zu berücksichtigen, nach der Rechtsprechung stets (zusammen `offen`). Rückstandsausweis bis zur Tagsatzung am 8. 12. 2026: sofort bar; am 9. 12. oder gar nicht: aufschiebend bedingt. -/
theorem vormerkung228_abgabe :
    beruecksichtigungNach228 .wortlaut true none (kt 2026 12 10) (.am (kt 2026 12 1).val.toTag) = .ausgeschlossen ∧
    beruecksichtigungNach228 .rechtsprechung true none (kt 2026 12 10) (.am (kt 2026 12 1).val.toTag) = .besteht ∧
    beruecksichtigung228 true none (kt 2026 12 10) (.am (kt 2026 12 1).val.toTag) = .offen ∧
    beruecksichtigung228 true none (kt 2026 12 1) (.am (kt 2026 12 1).val.toTag) = .offen ∧
    forderung228 (some (kt 2026 12 8)) (kt 2026 12 8) = .bar ∧
    forderung228 (some (kt 2026 12 9)) (kt 2026 12 8) = .aufschiebend ∧
    forderung228 none (kt 2026 12 8) = .aufschiebend := by
  decide +kernel

end AustrianLawLean.EO.Dienstbarkeit224
