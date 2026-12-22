import AustrianLawLean.EO.Pfaendung253
import AustrianLawLean.EO.Rekurs65
import AustrianLawLean.EO.Vollzugsort25b
import AustrianLawLean.EO.Saeumnis55a
import AustrianLawLean.ABGB.Verwahrung

/-!
# Pfand- und Vorzugsrechte Dritter, Verwahrung, Bargeld, Pfändung bei Dritten und Einschränkung der Pfändung (§§ 258 bis 263 EO)

Wann ein Dritter mit Pfand- oder Vorzugsrecht der Pfändung nicht widersprechen kann und wie er seinen Vorrang einklagt (§ 258), wann und wie die Pfandstücke verwahrt werden (§ 259), wer den Verwahrer bestellt und wer davon zu verständigen ist (§ 260), was mit vorgefundenem Geld geschieht (§ 261), wann die Vorschriften auch für Sachen beim Gläubiger oder bei einem Dritten gelten (§ 262) und wann der Verpflichtete die Einschränkung der Pfändung auf eine Sache in der Gewahrsame des Gläubigers beantragen kann (§ 263). Der Widerspruch rechnet über `Einwendungen35.widerspruch37`, die Streitgenossenschaft über `Einwendungen35.streitgenossen37`, der Rekurs über `Rekurs65.rekurs65`, der Sequester über `ABGB.Verwahrung.bezeichnung968`, die Kostentragung über `Vollzugsort25b.kostenanteil26a`, die Sperre von acht Tagen über `Saeumnis55a.fristEnde56` und das Pfandrecht beim Dritten über `Pfaendung253.pfandrechtNach256`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 258 (`NOR40237116`), § 259 (`NOR40237117`), § 260 (`NOR40234123`), § 261 (`NOR40237118`), § 262 (`NOR40234125`), § 263 (`NOR40234126`).

Zitierte Normen außerhalb der Fassung: EO § 26a (`NOR40096247`, in `Vollzugsort25b`), § 37 (`NOR40237068`, in `Einwendungen35`), § 56 (`NOR40237076`, in `Saeumnis55a`), § 65 (`NOR40234042`, in `Rekurs65`), § 274 Abs 3 (`NOR40233773`, nur zitiert, die Ausschlüsse sind Eingabe); § 968 ABGB (Gesetzesnummer 10001622, `NOR12018694`, in `ABGB.Verwahrung`).

Zitate:
* **§ 258 EO:**
  * § 258 Abs 1 Satz 1: „Der Pfändung kann ein Dritter, der sich nicht im Besitze der Sache befindet, wegen eines ihm zustehenden Pfand- oder Vorzugsrechtes nicht widersprechen.“
  * § 258 Abs 1 Satz 2: „Er kann jedoch schon vor Fälligkeit der Forderung, für die das Pfand- oder Vorzugsrecht besteht, seinen Anspruch auf vorzugsweise Befriedigung aus dem Erlös der fraglichen Sache mittels Klage geltend machen.“
  * § 258 Abs 1 Satz 3: „Zur Entscheidung über diese Klage ist das Exekutionsgericht zuständig.“
  * § 258 Abs 1 Satz 4: „Im Falle der Erhebung der Klage wider den betreibenden Gläubiger und den Verpflichteten sind diese als Streitgenossen zu behandeln.“
  * § 258 Abs 2: „Wenn die Sache vor rechtskräftiger Entscheidung über die Klage im Exekutionszug verkauft wird und der klägerische Anspruch genügend bescheinigt ist, kann auf Antrag vom Gericht die einstweilige Hinterlegung des Erlöses angeordnet werden.“
* **§ 259 EO:**
  * § 259 Abs 1 Satz 1: „Die Pfandstücke sind auf Antrag des betreibenden Gläubigers in Verwahrung zu nehmen, Gegenstände, die sich zum gerichtlichen Erlag eignen, können auch von Amts wegen verwahrt werden.“
  * § 259 Abs 1 Satz 2: „Ist eine sofortige Verwahrung nicht möglich, so können zur Vorbereitung der Verwahrung auch Maßnahmen gesetzt werden, die eine Verbringung der Pfandsache oder Verfügungen hierüber verhindern.“
  * § 259 Abs 1a: „Zum gerichtlichen Erlag eignen sich kleine Gegenstände, insbesondere technische Geräte, wertvolle Bild- und Tonträger, Zeitschriften, Bücher und Musikinstrumente.“
  * § 259 Abs 2 Satz 1: „Der Antrag auf Einleitung einer Verwahrung kann mit dem Antrag auf Bewilligung der Pfändung verbunden werden.“
  * § 259 Abs 2 Satz 2: „Gegen einen Beschluss, mit dem die Verwahrung bewilligt wird, ist kein Rekurs zulässig.“
  * § 259 Abs 2 Satz 3: „Müssen die Gegenstände durch Transportmittel zum Verwahrer gebracht werden, so wird die Verwahrung nur vollzogen, wenn der betreibende Gläubiger die Transportmittel bereitstellt.“
  * § 259 Abs 3 Satz 1: „Die Verwahrung geschieht, sofern sich die gepfändeten Sachen hiezu eignen, durch deren gerichtlichen Erlag, sonst durch Übergabe an eine sich mit derlei Verwahrungen befassende, unter staatlicher Aufsicht stehende Anstalt oder durch Übergabe an einen auf Gefahr des betreibenden Gläubigers zu bestellenden Verwahrer (§ 968 a. b. G. B.).“
  * § 259 Abs 3 Satz 2: „Im letzteren Fall kann auch der betreibende Gläubiger oder – bei einer Mehrheit von solchen – einer derselben als Verwahrer bestellt werden.“
  * § 259 Abs 3 Satz 3: „Ist der voraussichtlich erzielbare Erlös der Sache höher als die betriebene Forderung, so ist hiezu die Zustimmung des Verpflichteten erforderlich.“
  * § 259 Abs 3 Satz 4: „Die Sachen können, soweit sie nicht nach § 274 Abs. 3 ausgeschlossen sind, auch in einer Auktionshalle verwahrt werden, wenn die vorhandenen Räume dies erlauben.“
  * § 259 Abs 3 Satz 5: „Ob diese Voraussetzung zutrifft, entscheidet der Leiter der Auktionshalle.“
  * § 259 Abs 3 Satz 6: „Diese Verwahrung gilt als Verwahrung in einer unter staatlicher Aufsicht stehenden Anstalt.“
  * § 259 Abs 4: „Die Kosten der Verwahrung sind einstweilen vom betreibenden Gläubiger und beim Vorhandensein mehrerer betreibender Gläubiger von allen nach Verhältnis ihrer vollstreckbaren Forderungen zu tragen.“
  * § 259 Abs 5: „Dem bei der Pfändungsvornahme gestellten Antrag auf Einleitung einer Verwahrung durch gerichtlichen Erlag oder durch Übergabe der Sachen an eine sich mit derlei Verwahrungen befassende Anstalt hat das Vollstreckungsorgan zu entsprechen, ohne vorher die Beschlussfassung des Gerichtes darüber einzuholen.“
  * § 259 Abs 6: „Die Einleitung der Verwahrung ist unter Angabe des Verwahrers im Pfändungsprotokoll ersichtlich zu machen.“
* **§ 260 EO:**
  * § 260 Satz 1: „Der Verwahrer wird vom Vollstreckungsorgan bestellt.“
  * § 260 Satz 2: „Sofern der Verwahrer ohne Zustimmung des Verpflichteten und der betreibenden Gläubiger bestellt wurde, sind sie unter Bekanntgabe des Namens des Verwahrers von dessen Ernennung zu verständigen.“
  * § 260 Satz 3: „Unter Darlegung geeigneter Gründe kann von ihnen jederzeit die Ernennung eines anderen Verwahrers beim Exekutionsgericht beantragt werden.“
* **§ 261 EO:**
  * § 261 Abs 1 Satz 1: „Das Vollstreckungsorgan hat vorgefundenes Geld in Verwahrung zu nehmen, und wenn die Pfändung zu Gunsten eines einzigen Gläubigers stattfindet, nach Maßgabe des zu vollstreckenden Anspruches an diesen Gläubiger gegen Quittung abzuliefern.“
  * § 261 Abs 1 Satz 2: „Die Wegnahme des Geldes durch das Vollstreckungsorgan gilt in diesem Fall als Zahlung des Verpflichteten.“
  * § 261 Abs 2: „Ist das Vollstreckungsorgan über die Höhe des dem betreibenden Gläubiger gebührenden Betrages oder in Ansehung der dem Gläubiger bei Ausfolgung des Geldes abzufordernden Schuldurkunden oder der auf letzteren vorzunehmenden Abschreibungen im Zweifel, so hat es vor Ausfolgung des Geldes die Weisung des Exekutionsgerichtes einzuholen.“
  * § 261 Abs 3: „Für die Berechnung des Wertes von Münzen und ausländischen Geldzeichen ist der an der nächstgelegenen Börse amtlich notierte Kurs des Pfändungstages maßgebend.“
  * § 261 Abs 4 Satz 1: „Erfolgt die Pfändung zu Gunsten mehrerer Gläubiger (§ 256 Abs. 3), so ist das vorgefundene Geld vom Vollstreckungsorgan bei Gericht zu erlegen und vom Exekutionsgericht, nach Beschaffenheit des Falles, abgesondert oder zugleich mit dem Erlös der gepfändeten Sachen zu verteilen.“
  * § 261 Abs 4 Satz 2: „Eine abgesonderte Verteilung ist nach den für die Verteilung des Verkaufserlöses geltenden Bestimmungen vorzunehmen.“
  * § 261 Abs 5 Satz 1: „Behauptet der Verpflichtete oder sonst eine bei der Pfändung anwesende Person, dass ein Umstand vorliegt, dessen Geltendmachung zur Aufschiebung der Exekution führen kann, so ist das vorgefundene Geld in jedem Falle zunächst gerichtlich zu erlegen und damit nach den vorstehenden Bestimmungen zu verfahren; es darf aber vor Ablauf von acht Tagen nicht ausgefolgt werden.“
  * § 261 Abs 5 Satz 2: „Das Vollstreckungsorgan hat bei Vornahme der Pfändung die Anwesenden auf diese Frist aufmerksam zu machen.“
* **§ 262 EO:**
  * § 262: „Die gleichen Vorschriften gelten für die Pfändung und Verwahrung der beweglichen körperlichen Sachen des Verpflichteten, die sich in der Gewahrsame des betreibenden Gläubigers oder einer zu deren Herausgabe bereiten dritten Person befinden.“
* **§ 263 EO:**
  * § 263 Satz 1: „Hat der betreibende Gläubiger eine bewegliche körperliche Sache des Verpflichteten in seiner Gewahrsame, an der ihm ein Pfandrecht oder ein Zurückbehaltungsrecht für die zu vollstreckende Forderung zusteht, so kann der Verpflichtete, soweit diese Forderung durch die Sache gedeckt ist, beim Exekutionsgericht die Einschränkung der Pfändung auf diese Sache beantragen.“
  * § 263 Satz 2: „Besteht das Pfand- oder Zurückbehaltungsrecht zugleich für eine andere Forderung des betreibenden Gläubigers, so ist dem Antrag nur stattzugeben, wenn auch diese Forderung durch die Sache gedeckt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 258 (15 Treffer; nur die ersten zehn gespeichert und gelesen), § 259 (19 Treffer; nur die ersten zehn gespeichert und gelesen), § 260 (2 Treffer), § 261 (7 Treffer), § 262 (23 Treffer; nur die ersten zehn gespeichert und gelesen), § 263 (2 Treffer). Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den gespeicherten Treffern: OLG Wien (RW0000507).

Frühere Fassungen (Geltung nach RIS): § 258 lautete von 1. 8. 1989 bis 30. 6. 2021 (`NOR12021182`) in Abs 1 Satz 3 ‚Zur Entscheidung über diese Klage ist vom Beginne des Executionsvollzuges an das Executionsgericht zuständig.‘, sonst wie heute; ältere Fassungen sind im RIS nicht abrufbar. § 259 lautete von 1. 7. 1914 bis 30. 6. 1996 (`NOR12021183`) in Abs 1 ‚Die Pfandstücke, mit Ausnahme des beim Verpflichteten vorgefundenen Geldes, sind auf Antrag des betreibenden Gläubigers in Verwahrung zu nehmen. Mangels eines solchen Antrages ist die geschehene Pfändung in einer für jedermann leicht erkennbaren Weise ersichtlich zu machen.‘, der Gläubiger konnte nur ‚mit Zustimmung des Verpflichteten‘ Verwahrer werden; von 1. 7. 1996 bis 31. 12. 2003 (`NOR12038136`) kamen Abs 1 wie heute, die Transportmittel und die Auktionshalle hinzu; von 1. 1. 2004 bis 1. 1. 2017 (`NOR40041578`) die Zustimmung nur bei höherem Erlös; von 2. 1. 2017 bis 30. 6. 2021 (`NOR40187903`) Abs 1a. Den Rekursausschluss des heutigen Abs 2 Satz 2 enthielt keine dieser Fassungen; er steht erst seit 1. 7. 2021 im Text (`NOR40233765`, bis 26. 7. 2021, dann `NOR40237117` wie heute). § 260 lautete von 1. 7. 1914 bis 30. 6. 1996 (`NOR12021184`) ohne den heutigen Satz 1, von 1. 7. 1996 bis 30. 6. 2021 (`NOR12038137`) wie heute. § 261 Abs 1 lautete von 31. 7. 1929 bis 30. 6. 1996 (`NOR12021185`) und von 1. 7. 1996 bis 30. 6. 2021 (`NOR12038138`) wie heute. § 262 lautete von 1. 1. 1898 bis 30. 6. 1996 (`NOR12021186`) und bis 30. 6. 2021 (`NOR12038139`) wie heute, § 263 von 1. 1. 1898 bis 30. 6. 2021 (`NOR12021187`).

Rechtssätze im Wortlaut:
* § 258, OGH **RS0132166** (`ECLI:AT:OGH0002:2018:RS0132166`, 3Ob36/18t; 6Ob138/25z; 2026-10-20): »Im Verfahren über die Zwangsversteigerung eines Superädifikats, das nach allgemeinen Regeln ein unselbstständiger Bestandteil wäre (Einfamilienhaus), ist § 258 EO (Pfandvorrechtsklage) nicht anwendbar; die Exekution auf solche Superädifikate ist seit der EO-Novelle 2000 ausdrücklich den Bestimmungen über die Exekution auf unbewegliches Vermögen unterstellt.« Einordnung: Umfang: § 258 gilt nicht in der Zwangsversteigerung eines Superädifikats (Exekution auf das unbewegliche Vermögen); `widerspruchNach258` und `klage258` rechnen nur die Fahrnisexekution; nicht eigens gerechnet.
* § 258, OGH **RS0003635** (`ECLI:AT:OGH0002:1981:RS0003635`, 3Ob28/81; 3Ob32/88; 3Ob100/98x; 1998-04-15): »Hinsichtlich der einzelnen geltend gemachten Vorzugspfandrechte ist der Streitwert im Sinne der §§ 500 Abs 2 und 502 Abs 3 ZPO getrennt zu berechnen. Für Pfandvorrechtsklagen (§ 258 EO) gilt hierbei die Bewertungsvorschrift des § 57 JN. Die Bewertung erfolgt nach dieser Bestimmung nach der Höhe der sicherzustellenden oder sichergestellten Forderung, oder falls der Wert der Pfandsachen geringer ist, nach deren Wert. Sobald aber die Pfandsache verkauft wurde, tritt der Verkaufserlös an die Stelle der Pfandsache. Dann besteht der Streitgegenstand der Pfandrechtsvorrechtsklage, ausschließlich in einem Geldbetrag, sodaß in diesem Fall eine Bewertung nach § 500 Abs 2 ZPO vom Berufungsgericht nichtmehr vorzunehmen und eine dennoch vorgenommene unbeachtlich ist. Im Falle der Veräußerung der Pfandsache gilt aber § 75 JN insofern weiter, als sich der Streitwert nach dem Betrag der Forderung bestimmt, wenn aber der für die Pfandsache erzielte Erlös geringer ist, bestimmt dieser den Streitwert der Pfandrechtsvorrechtsklage.« Einordnung: Streitwert der Pfandvorrechtsklage (§ 57 JN, §§ 500, 502 ZPO); nicht modelliert.
* § 258, OGH **RS0003654** (`ECLI:AT:OGH0002:1954:RS0003654`, 2Ob819/54; 7Ob566/84; 3Ob45/94; 1994-04-27): »Daß der auf der verpfändeten Maschine angebrachte Zettel im Zeitpunkt der gerichtlichen Pfändung bereits abgefallen war, macht das Pfandrecht unwirksam.« Einordnung: Anderer Inhalt: Wirksamkeit eines Vertragspfandrechts bei abgefallenem Pfandzeichen; nicht modelliert.
* § 258, OGH **RS0003624** (`ECLI:AT:OGH0002:1937:RS0003624`, 2Ob700/37; 3Ob122/89; 1989-11-29): »Der Inhaber eines gesetzlichen Verzugspfandrechtes an einer gepfändeten Forderung kann gegenüber einem Überweisungsgläubiger mit Klage nach § 258 EO wohl die Feststellung seines vorzugsweisen Befriedigungsrechtes, aber weder Einstellung der Exekution noch Überlassung der Rechtsstellung eines Überweisungsgläubiger verlangen.« Einordnung: Analogie: Pfandvorrechtsklage bei der Forderungsexekution, Inhalt des Begehrens; außerhalb des Moduls, nicht modelliert.
* § 258, OGH **RS0000763** (`ECLI:AT:OGH0002:1983:RS0000763`, 3Ob119/83; 1983-12-14): »Die Ansicht, daß dem Pfandgläubiger nur die Pfandvorrechtsklage nach § 258 EO hinsichtlich des stritten Zubehörs zu einer Liegenschaft zustehe, vernachlässigt den Umstand, daß es bei der Verwertung von Liegenschaftszubehör im Rahmen einer Fahrnisexekution ja nicht nur darum geht, daß bei der späteren Verteilung des Erlöses auf das Pfandrecht des Hypothekargläubigers Bedacht zu nehmen ist, es also sozusagen nur um den Rang mehrerer Pfandrechte untereinander geht, sondern hier wird der Hypothekargläubiger dadurch geschädigt, daß die Sicherungsgrundlage zerrissen und dadurch entwertet werden kann, wenn Liegenschaft und Zubehör in gesonderten Verfahren verwertet werden. Die Pfandvorrechtsklage reicht daher nicht aus. Daß die Klage nach § 37 EO nur bei fehlender Eigentümeridentität zustehen soll, ist nicht sehr einleuchtend.« Einordnung: Schränkt § 258 Abs 1 Satz 1 ein (siehe Spannungen); gerechnet in `widerspruchNach258`. Die Fassung vor dem 1. 8. 1989 ist im RIS nicht abrufbar; Satz 1 lautet seit `NOR12021182` (1. 8. 1989 bis 30. 6. 2021) wie heute.
* § 258, OGH **RS0003652** (`ECLI:AT:OGH0002:1983:RS0003652`, 1Ob17/83; 1983-11-09): »Bei der Pfändung von Wertpapieren, die sich in der Gewahrsame eines Dritten befinden, gelangen die Bestimmungen der §§ 258, 262 EO sinngemäß zu Anwendung.« Einordnung: Analogie: §§ 258, 262 sinngemäß bei Wertpapieren in der Gewahrsame eines Dritten; nicht eigens gerechnet.
* § 258, OGH **RS0001030** (`ECLI:AT:OGH0002:1954:RS0001030`, 1Ob449/54; 8Ob153/62; 1962-05-29): »Der Unterschied zwischen der Pfandvorrechtsklage nach § 258 EO und der Exszindierungsklage nach § 37 EO liegt darin, daß bei ersterer ein vertragliches oder gesetzliches und ein exekutives Pfandrecht zusammentreffen und das Recht auf bevorzugte Befriedigung des Vertrages - oder gesetzlichen Pfandrechtes vor dem exekutiven Pfandrecht durchgesetzt werden soll. Anders als dies bei der Exszindierungsklage der ist, soll die Zulässigkeit und der Bestand des exekutiven Pfandrechts nicht in Frage gestellt, sondern nur die bessere Rangordnung des vertraglichen oder gesetzlichen Pfandrechtes geltend gemacht werden. Der Erfolg der Klage nach § 258 EO hindet den Pfändungspfandgläubiger nicht, den nach der Befriedigung des Vertragpfandgläubigers übrigbleibenden Erlös der Pfandsache für sich in Anspruch zu nehmen. Mit der Klage nach § 37 EO wird dagegen die Unzulässigkeit der exekutiven Pfändung und damit die Beseitigung des Pfandrechtes angestrebt. Der Pfändungspfandgläubiger soll seines Befriedigungsrechtes überhaupt entsetzt werden und gar nicht in die Lage kommen, am Verkaufserlös der Pfandsache teilzunehmen. Weil also der Vertragspfandgläubiger die Unzulässigkeit abgesonderter Pfändung von Liegenschaftszubehör behauptet, hat er sich der Exszindierungsklage zu bedienen.« Einordnung: Abgrenzung der Pfandvorrechtsklage (Rang) von der Exszindierungsklage (Unzulässigkeit); der Vertragspfandgläubiger, der die abgesonderte Pfändung von Zubehör für unzulässig hält, klagt nach § 37: wie RS0000763 (siehe Spannungen); gerechnet in `widerspruchNach258`.
* § 258, OGH **RS0001006** (`ECLI:AT:OGH0002:1958:RS0001006`, 3Ob493/58; 1958-12-03): »Weder ein Exszindierungskläger noch ein Vertragspfandgläubiger haben über ihre Rechte nach §§ 37, 42 EO bzw. § 258 EO hinaus eine Berechtigung, Beschlüsse, die im Exekutionsverfahren ergehen und die Durchführung des Verkaufsverfahrens betreffen, anzufechten.« Einordnung: Keine weitere Anfechtungsbefugnis des Klägers nach § 258 gegen Beschlüsse im Verkaufsverfahren; nicht modelliert.
* § 258, OGH **RS0001014** (`ECLI:AT:OGH0002:1954:RS0001014`, 1Ob368/54; 1954-06-09): »Pfandvorrechtsklage bei Abgabenexekution.« Einordnung: Nur Titel (Pfandvorrechtsklage bei Abgabenexekution); kein rechenbarer Inhalt, nicht modelliert.
* § 258, OGH **RS0003650** (`ECLI:AT:OGH0002:1954:RS0003650`, 1Ob368/54; 1954-06-09): »Pfandvorrechtsklage bei Abgabenexekution.« Einordnung: Wie RS0001014, nur Titel; nicht modelliert.
* § 259, OGH **RS0003712** (`ECLI:AT:OGH0002:1984:RS0003712`, 1Ob9/84; 1Ob34/86; 1Ob679/86; 9Ob2169/96b; 1Ob186/97b; 3Ob176/08s; 4Ob157/13m; 2013-10-22): »Der nach den Vorschriften der Exekutionsordnung bestellte Verwahrer ist Sequester im Sinne des § 968 ABGB. Das Räumungsverfahren ist mit der Bestellung eines Verwahrers gemäß § 349 Abs 2 EO beendet. Die Verwahrung ist kein hoheitlicher Akt, sie wird auf Grund eines fingierten Vertragsverhältnisses vorgenommen. Da der Verwahrer nicht in Vollziehung der Gesetze handelt, haftet er persönlich für den durch Vernachlässigung seiner pflichtgemäßen Obsorge verursachten Schaden.« Einordnung: Der Verwahrer ist Sequester nach § 968 ABGB: gerechnet in `bezeichnung259` über `ABGB.Verwahrung.bezeichnung968`; Haftung und Beendigung der Räumung (§ 349) nicht modelliert. Der Klammerverweis auf § 968 steht in allen Fassungen seit `NOR12021183`.
* § 259, OGH **RS0129124** (`ECLI:AT:OGH0002:2013:RS0129124`, 4Ob157/13m; 2013-10-22): »Ein nach § 259 EO bestellter Verwahrer haftet auch einem dritten Eigentümer der gepfändeten Sache für die Verletzung seiner Obhutspflicht. Diese umfasst nicht nur die passive Verwahrung, sondern auch die Verpflichtung zu positiven Handlungen, sofern diese nach der Natur der verwahrten Sache zu ihrer Erhaltung erforderlich sind. Bei Flugzeugen gehört dazu die im Einzelfall erforderliche Wartung und Konservierung.« Einordnung: Haftung des Verwahrers gegenüber dem dritten Eigentümer und Umfang der Obhut; nicht modelliert.
* § 259, OGH **RS0002324;RS0002464** (`ECLI:AT:OGH0002:1977:RS0002324;RS0002464`, 3Ob40/77; 3Ob113/90; 3Ob512/91; 1Ob558/93 (1Ob1589/93); 7Ob42/97w; 3Ob24/11t; 3Ob121/12h; 2012-10-17): »Ein Revisionsrekurs gegen einen Beschluss des Rekursgerichtes, womit über aufgelaufene Verwahrungskosten abgesprochen wird, ist unzulässig.« Einordnung: Revisionsrekurs gegen Entscheidungen über Verwahrungskosten; nicht modelliert.
* § 259, OLG Wien **RW0000507** (`ECLI:AT:OLG0009:2011:RW0000507`, 1R127/11w; 2011-06-14; Gericht zweiter Instanz, nicht bindend): »Die Exekution zur Sicherstellung kann auch aufgrund eines mangels rechtzeitiger Erstattung einer Klagebeantwortung nach § 396 Abs 1 ZPO gefällten Versäumungsurteils bewilligt werden. Die Bewilligung einer Sicherstellungsexekution ist davon unabhängig, ob eine unbestrittene Forderung iSd EuVTVO vorliegt.« Einordnung: Anderer Inhalt: Exekution zur Sicherstellung auf Grund eines Versäumungsurteils; nicht modelliert.
* § 259, OGH **RS0003699** (`ECLI:AT:OGH0002:1963:RS0003699`, 3Ob71/63; 3Ob87/63; 3Ob147/81; 3Ob242/97b; 1997-10-15): »Gegen einen Beschluß, mit dem nach Exekutionsbewilligung die Verwahrung angeordnet wird, ist ein Rekurs unzulässig (siehe auch SZ 13/234); SZ 17/45 hat diese Frage nicht gelöst.« Einordnung: Kein Rekurs gegen die Anordnung der Verwahrung; zu den Fassungen `NOR12021183` (1. 7. 1914 bis 30. 6. 1996) und `NOR12038136` (1. 7. 1996 bis 31. 12. 2003), die den heutigen Abs 2 Satz 2 noch nicht enthielten. Heute sagt es der Text selbst: gerechnet in `rekurs259` (`rekurs259_ausgeschlossen`), keine Spannung.
* § 259, OGH **RS0003716** (`ECLI:AT:OGH0002:1959:RS0003716`, 3Ob512/58; 3Ob57/84 (3Ob58/84); 4Ob570/94; 1994-11-22): »Der Ausspruch über den Kostenvorschuß nach § 259 Abs 4 EO ist eine Entscheidung im Kostenpunkt.« Einordnung: Kostenvorschuss nach Abs 4 als Entscheidung im Kostenpunkt (Rechtsmittel); nicht modelliert.
* § 259, OGH **RS0003662** (`ECLI:AT:OGH0002:1981:RS0003662`, 3Ob80/81; 4Ob515/81; 1Ob9/84; 1Ob50/87; 1988-01-20): »Der gerichtliche Verwahrer ist einerseits Organ des Gerichtes; er ist aber andererseits Verwahrer im Sinn des § 968 ABGB, worauf § 259 Abs 3 EO ausdrücklich verweist. Die Rechte und Pflichten des gerichtlichen Verwahrers sind somit nach den §§ 957 ff ABGB zu beurteilen. Für ihn gilt daher auch § 1440 ABGB, wonach in Verwahrung genommene Sachen kein Gegenstand der Zurückbehaltung sind. Nach § 259 EO gerichtlich verwahrte Gegenstände befinden sich im Sinn der §§ 253 Abs 1 und 262 EO in der Gewahrsame des Exekutionsgerichtes, der gerichtliche Verwahrer ist bloß weisungsgebundenes Hilfsorgan des Gerichtes.« Einordnung: Folgerung zu Abs 3: Verwahrer nach § 968 ABGB (`bezeichnung259`); gerichtlich verwahrte Sachen sind in der Gewahrsame des Exekutionsgerichts (für § 262 eine Tatsache); weitere Folgen (§ 1440 ABGB) nicht modelliert.
* § 259, OGH **RS0003684** (`ECLI:AT:OGH0002:1981:RS0003684`, 3Ob80/81; 4Ob515/81; 4Ob515/81; 3Ob125/83; 1983-12-14): »Durch die Herausgabe des Kraftfahrzeuges an das Gericht zum Zwecke der gerichtlichen Verwahrung ist das Zurückbehaltungsrecht des Berechtigten erloschen. Seine bisherige - auf das Vertragsverhältnis mit der verpflichteten Partei gegründet - sachenrechtliche Stellung als Zurückbehaltungsberechtigter hat durch die anschließende Übernahme der Funktion als gerichtlicher Verwahrer trotz des mit dieser Funktion unvereinbaren Vorbehaltes des bis dahin allenfalls bestandenen Zurückbehaltungsrechtes ein Ende gefunden.« Einordnung: Erlöschen des Zurückbehaltungsrechts durch Herausgabe zur Verwahrung; nicht modelliert.
* § 259, OGH **RS0003682** (`ECLI:AT:OGH0002:1959:RS0003682`, 5Ob367/59; 7Ob768/78; 1979-04-19): »§ 968 ABGB ist - zufolge Analogie zu § 259 EO - auch auf den nach § 349 EO bestellten Verwahrer anzuwenden.« Einordnung: Analogie: § 968 ABGB auch für den Verwahrer nach § 349; außerhalb des Moduls, nicht modelliert.
* § 259, OGH **RS0003698** (`ECLI:AT:OGH0002:1976:RS0003698`, 8Ob558/76; 1976-10-27): »Als Sicherungsmittel zur Vermeidung des Wertverlustes von Baumaschinen kommt ihre Verwahrung, nicht aber bloß die Herausgabe der Zulassungspapiere und Bedienungsschlüssel in Betracht.« Einordnung: Verwahrung als Sicherungsmittel (einstweilige Verfügung); anderer Zusammenhang, nicht modelliert.
* § 260, OGH **RS0003692** (`ECLI:AT:OGH0002:1974:RS0003692`, 3Ob177/74; 1974-11-19): »Die Funktion des Verwahrschaftsgerichtes endet erst mit der tatsächlichen Ausfolgung des Verwahrnisses.« Einordnung: Ende der Funktion des Verwahrschaftsgerichts; nicht modelliert.
* § 260, OGH **RS0003722** (`ECLI:AT:OGH0002:1953:RS0003722`, 1Ob7/53; 1953-01-14): »Zum Antrag des Verpflichteten auf Bestellung eines neuen Verwahrers.« Einordnung: Nur Titel (Antrag des Verpflichteten auf einen neuen Verwahrer): Quelle für `andererVerwahrer260`; nicht eigens gerechnet.
* § 261, OGH **RS0003845** (`ECLI:AT:OGH0002:1972:RS0003845`, 6Ob131/71; 1Ob96/72; 1Ob753/76; 6Ob582/77; 3Ob131/85; 4Ob1506/89; 6Ob508/93; 4Ob2328/96y; 7Ob2368/96b; 7Ob315/98v; 7Ob2/99s; 2Ob299/99f; 6Ob26/00t; 7Ob261/00h; 6Ob280/00w; 8Ob48/00t; 1Ob112/01d; 1Ob201/01t; 17Ob4/22w; 2022-03-25): »1.) Die zwangsweise Geldabnahme iS des § 261 EO oder die aus Anlass einer Pfändung geleistete Zahlung des Verpflichteten ist nicht nach § 30 Abs 1 Z 1 KO anfechtbar. 2.) Die bloße Erwerbung eines exekutiven Pfandrechtes oder Befriedigungsrechtes zur Hereinbringung einer Geldforderung ist eine inkongruente Deckung iS des § 30 Abs 1 Z 1 KO. 3.) Die Zuweisung auf Grund eines Verteilungsbeschlusses ist der Zahlung des Verpflichteten gleichzuhalten. Sie ist dann nicht nach § 30 Abs 1 Z 1 KO anfechtbar, wenn der Verteilungsbeschluss vor Eintritt der Rechtswirkungen der Konkurseröffnung gefasst wurde und in der Folge rechtskräftig geworden ist; in diesem Fall gilt die Zahlung auf Grund des in Rechtskraft erwachsenen Verteilungsbeschlusses als mit der Fassung des Verteilungsbeschlusses geleistet.« Einordnung: Insolvenzanfechtung der Geldabnahme (§ 30 KO); außerhalb des Moduls, nicht modelliert.
* § 261, OGH **RS0130165** (`ECLI:AT:OGH0002:2015:RS0130165`, 3Ob82/14a; 2015-05-20): »Nach § 261 Abs 1 EO gilt die Wegnahme von Bargeld durch das Vollstreckungsorgan als Zahlung des Verpflichteten, wenn die Pfändung (nur) zugunsten eines Gläubigers stattfindet und das Vollstreckungsorgan das Geld an diesen Gläubiger gegen Quittung abliefert. Der abgenommene Geldbetrag geht nur in diesem Fall sofort in das Eigentum des Gläubigers über. Auch bei dieser Art der Zahlung (nach § 261 Abs 1 EO) verschafft der Schuldner dem Gläubiger die Leistung aber nicht endgültig, wenn die Leistungserbringung anfechtbar ist.« Einordnung: Wie RS0003723: Zahlung nur bei Ablieferung an den einzigen Gläubiger (siehe Spannungen); gerechnet in `zahlungNach261`; Anfechtbarkeit nicht modelliert.
* § 261, OGH **RS0003223** (`ECLI:AT:OGH0002:1933:RS0003223`, 2Ob186/33; 3Ob123/85; 3Ob58/06k; 3Ob322/05g; 3Ob143/13w; 2013-10-08): »Die Verrechnung der gemäß § 261 Abs 1 EO bewirkten Zahlung hat nach den Vorschriften der §§ 286, 216 EO und nicht nach §§ 1415, 1416 ABGB zu geschehen.« Einordnung: Verrechnung der Zahlung nach §§ 286, 216; nicht modelliert.
* § 261, OGH **RS0033227** (`ECLI:AT:OGH0002:1963:RS0033227`, 3Ob35/63 (3Ob44/63); 1Ob618/80; 1Ob201/01t; 2002-04-30): »Eine Zahlung wird erst dann perfekt, wenn der Empfänger dadurch instandgesetzt wird, über das Geld zu verfügen, wenn er Eigentum erlangt hat, daß ist dann der Fall, wenn ihm das Geld übergeben wurde und er es angenommen hat (GlU 10818, GlUNF 3602).« Einordnung: Allgemein zur Zahlung (Eigentumserwerb am Geld); stützt die Sicht der Rechtsprechung in `zahlungNach261`; nicht eigens gerechnet.
* § 261, OGH **RS0003723** (`ECLI:AT:OGH0002:1931:RS0003723`, 2Ob1108/31; 3Ob35/63 (3Ob44/63); 1963-03-13): »Die Wegnahme des beim Verpflichteten vorgefundenen Geldes durch das Vollstreckungsorgan gilt nur dann als Zahlung, wenn der Geldbetrag sofort dem betreibenden Gläubiger ausgefolgt wird; wurde er jedoch aus irgendeinem Grund bei Gericht erlegt, so erwirbt der betreibende Gläubiger daran ein Pfandrecht.« Einordnung: Schränkt § 261 Abs 1 Satz 2 ein (siehe Spannungen); zur Fassung `NOR12021185` (31. 7. 1929 bis 30. 6. 1996), deren Abs 1 Satz 2 wie heute lautet (‚in diesem Falle‘); lebend nach RS0130165 (2015). Gerechnet in `zahlungNach261`.
* § 261, OGH **RS0003734** (`ECLI:AT:OGH0002:1958:RS0003734`, 1Ob414/58; 1958-10-29): »Bei zwangsweiser Abnahme von Bargeld ist für die Frage des Eigentums nur der Zeitpunkt der Wegnahme des Geldes aus dem Besitz des Eigentümers maßgebend und ist eine spätere Vermengung mit anderem Geld durch das Gericht unerheblich.« Einordnung: Eigentum am abgenommenen Geld; nicht modelliert.
* § 261, OGH **RS0003730** (`ECLI:AT:OGH0002:1923:RS0003730`, 1Ob619/23; 1923-11-06): »Der im Zwangsvollstreckungsverfahren zur Sicherstellung der auf ausländische Währung lautenden Forderung erfolgte gerichtliche Erlag einer Summe in österreichischen (Kronen) ist noch nicht Zahlung, daher keine Unterlage für eine Oppositionsklage.« Einordnung: Erlag in anderer Währung ist noch keine Zahlung; Folgerung wie RS0003723 (`zahlungNach261`: erlegt, keine Zahlung); nicht eigens gerechnet.
* § 262, OGH **RS0003482** (`ECLI:AT:OGH0002:1956:RS0003482`, 7Ob522/56; 3Ob2021/96v; 10Ob49/14z; 2014-08-26): »Auf eine Sicherheistsleistung (Kaution) kann eine Exekution nach den §§ 253 oder 262 EO nicht geführt, sondern nur der allfällige Rückforderungsanspruch nach den Bestimmungen der §§ 294 ff EO in Exekution gezogen werden.« Einordnung: Wie zu § 253 (`Pfaendung253`): keine Exekution auf eine Kaution nach §§ 253, 262; nicht modelliert.
* § 262, OGH **RS0000801** (`ECLI:AT:OGH0002:1958:RS0000801`, 3Ob494/58; 3Ob125/84; 7Ob521/89; 1Ob1689/92; 8Ob24/10b; 2010-07-22): »Der Vorbehaltskäufer erwirbt durch die Übergabe der verkauften Sache ein Recht auf Innehabung und Benützung der Sache und eine Anwartschaft auf das Eigentum. Da die Sache bereits übergeben ist, erlangt er mit der Bezahlung des Kaufpreisrestes Eigentum. Während dieses Schwebezustandes steht dem Vorbehaltsverkäufer bei Pfändung einer in der Gewahrsame des Vorbehaltskäufers befindlichen Sache Kraft seines Eigentums ein Widerspruchsrecht nach § 37 EO zu; aber auch der Vorbehaltskäufer kann eine Pfändung der in seiner Gewahrsame befindlichen Gegenstände mit Rücksicht auf die ihm aus dem Kaufvertrag zustehenden Rechte, nämlich des Rechtes auf Innehabung, insbesondere aber mit Rücksicht auf seine Anwartschaft auf das Eigentum bei einer Exekutionsführung gegen den Vorbehaltsverkäufer mit einer Klage nach § 37 EO abwehren, wenn entgegen der Vorschrift des § 262 EO eine Pfändung erfolgt ist.« Einordnung: Ergänzt § 262 (siehe Spannungen): Widerspruch nach § 37 gegen eine Pfändung entgegen § 262; gerechnet in `vorschriftenNach262`. Der Vorbehaltskauf selbst ist nicht modelliert.
* § 262, OGH **RS0003596** (`ECLI:AT:OGH0002:1956:RS0003596`, 1Ob232/56; 3Ob19/94; 1994-06-28): »Gemäß § 262 EO ist die Pfändung von Fahrnissen, die sich in der Gewahrsame eines Dritten befinden, zulässig, wenn dieser zur Herausgabe bereit ist. Läßt also der Dritte die Pfändung zu, dann ist er auch zur Herausgabe der Sache an das Vollstreckungsorgan verpflichtet. Mit der Übergabe der Sache an dieses Organ erfüllt er daher ebenso eine Pflicht zur Herausgabe wie bei der Übergabe der Sache auf Grund der Pfändung des Anspruches. Zwischen beiden Erfüllungshandlungen besteht daher kein grundsätzlicher Unterschied, sodaß auch ein Unterschied in den Rechtswirkungen beider Übergabsakte nicht begründet ist (ähnlich wie SZ 17/135).« Einordnung: Herausgabepflicht des Dritten, der die Pfändung zulässt; nicht modelliert.
* § 262, OGH **RS0003638** (`ECLI:AT:OGH0002:1950:RS0003638`, 2Ob787/50; 3Ob344/51; 3Ob528/56 (3Ob529/56); 4Ob505/93; 1993-01-26): »Auch der Anwalt einer Partei ist Dritter iS der §§ 262, 347 EO insoferne er eine der Partei gehörige bewegliche Sache in deren Namen verwahrt.« Einordnung: Wer Dritter ist (Anwalt als Verwahrer); Tatsache in `Gewahrsame262`; nicht eigens gerechnet.
* § 262, OGH **RS0003620** (`ECLI:AT:OGH0002:1990:RS0003620`, 6Ob625/90; 1990-06-28): »Der Gerichtskommissär ist, ungeachtet seiner amtlichen Befugnis, im Abhandlungsverfahren Erklärungen von Verfahrensbeteiligten mit Wirkung für das Gericht entgegenzunehmen, nicht befugt, in einem Exekutionsverfahren zur Verstrickung von Gegenständen oder Ansprüchen, in Ansehung deren der Abhandlungsbehörde nur die Ausübung einer Stellung eines dritten Gewahrsameinhabers iS des § 262 EO oder eines Drittschuldners iS der §§ 294, 295 EO zukommen kann, mit Wirksamkeit für das Abhandlungsgericht Rechtsakte zu setzen, im besonderen behördliche Sendungen mit Zustellungswirkung entgegenzunehmen.« Einordnung: Gerichtskommissär nicht befugt, für das Abhandlungsgericht als Gewahrsameinhaber zu handeln; nicht modelliert.
* § 262, OGH **RS0003627** (`ECLI:AT:OGH0002:1989:RS0003627`, 7Ob606/89; 1989-06-15): »§ 262 EO ist eine prozessuale Vorschrift, die über die materielle Berechtigung nichts aussagt. Ihr Zweck ist es, dem Dritten die Möglichkeit zu geben, dem Pfändungsbegehren des betreibenden Gläubigers seine allfälligen Rechte entgegenzuhalten.« Einordnung: § 262 als prozessuale Vorschrift, Zweck; Quelle für `vorschriftenNach262`; nicht eigens gerechnet.
* § 262, OGH **RS0003630** (`ECLI:AT:OGH0002:1989:RS0003630`, 7Ob606/89; 1989-06-15): »Verweigert der Dritte die Zustimmung zur Pfändung einer in seiner Gewahrsame befindlichen Sache des Verpflichteten, so kann vom betreibenden Gläubiger auf Zustimmung geklagt werden (wie Heller-Berger-Stix, 1748).« Einordnung: Ergänzt § 262 (siehe Spannungen): verweigert der Dritte, kann der Gläubiger auf Zustimmung klagen; gerechnet in `vorschriftenNach262`.
* § 262, OGH **RS0003662** (`ECLI:AT:OGH0002:1981:RS0003662`, 3Ob80/81; 4Ob515/81; 1Ob9/84; 1Ob50/87; 1988-01-20): »Der gerichtliche Verwahrer ist einerseits Organ des Gerichtes; er ist aber andererseits Verwahrer im Sinn des § 968 ABGB, worauf § 259 Abs 3 EO ausdrücklich verweist. Die Rechte und Pflichten des gerichtlichen Verwahrers sind somit nach den §§ 957 ff ABGB zu beurteilen. Für ihn gilt daher auch § 1440 ABGB, wonach in Verwahrung genommene Sachen kein Gegenstand der Zurückbehaltung sind. Nach § 259 EO gerichtlich verwahrte Gegenstände befinden sich im Sinn der §§ 253 Abs 1 und 262 EO in der Gewahrsame des Exekutionsgerichtes, der gerichtliche Verwahrer ist bloß weisungsgebundenes Hilfsorgan des Gerichtes.« Einordnung: Wie zu § 259: gerichtlich verwahrte Sachen sind in der Gewahrsame des Exekutionsgerichts; Tatsache, nicht eigens gerechnet.
* § 262, OGH **RS0002083** (`ECLI:AT:OGH0002:1962:RS0002083`, 3Ob42/62; 3Ob125/83; 3Ob56/84; 1984-05-23): »Mitgewahrsame eines Ehegatten hindert nicht die Pfändung.« Einordnung: Wie zu § 253 (`Pfaendung253.pfandrechtNach256`): Mitgewahrsame des Ehegatten zählt als Gewahrsame des Verpflichteten; nicht eigens gerechnet.
* § 262, OGH **RS0003501** (`ECLI:AT:OGH0002:1934:RS0003501`, 3Ob713/34; 3Ob56/84; 1984-05-23): »Die vom Hauptmieter dem Untermieter in dem untervermieteten Raume zur Benützung überlassenen Fahrnisse des Hauptmieters befinden sich in der Mitgewahrsame des Mieters und des Untermieters.« Einordnung: Wie zu § 253: Mitgewahrsame von Haupt- und Untermieter als Tatfrage; nicht modelliert.
* § 263, OGH **RS0003648** (`ECLI:AT:OGH0002:1985:RS0003648`, 1Ob647/85; 8Ob221/01k; 1Ob64/04z; 10Ob58/05k; 6Ob111/10g; 2010-06-24): »Bei einem durch Pfand gesicherten Darlehen (Lombardkredit) steht hinreichende Pfanddeckung der Inanspruchnahme der persönlichen Haftung des Schuldners nicht im Wege. Dem Gläubiger steht es frei, zuerst die persönliche Haftung und dann die Pfanddeckung oder beide Haftungen zugleich geltend zu machen. § 263 EO enthält nur Schranken gegen eine übermäßige Exekution, somit eine Befriedigungsbeschränkung, nicht die Verpflichtung des Gläubigers, die persönliche Haftung des Schuldners erst in Anspruch zu nehmen, wenn sich die Pfanddeckung als unzureichend erwiesen hat.« Einordnung: § 263 als Befriedigungsbeschränkung nur auf Antrag des Verpflichteten, keine Pflicht des Gläubigers, zuerst die Pfanddeckung zu verwerten: Quelle für `umfang263` (Befugnis des Verpflichteten); nicht eigens gerechnet.
* § 263, OGH **RS0000676** (`ECLI:AT:OGH0002:1966:RS0000676`, 3Ob95/66; 1Ob510/84; 1Ob647/85; 3Ob2/93; 1Ob505/94; 1Ob219/98g; 1998-09-29): »Der Verpflichtete soll in der Verfügung über sein Vermögen nicht in einem größerem Maß gehindert werden, als es der Zweck der Exekution, nämlich die Befriedigung der vollstreckbaren Forderung notwendig macht (so schon RZ 1936,200).« Einordnung: Zweck des § 263 (keine übermäßige Exekution); Quelle, nicht eigens gerechnet.

## Spannungen

### Hypothekargläubiger gegen die abgesonderte Pfändung von Zubehör
**Art:** Einschränkung

**Wortlaut:** § 258 Abs 1 Satz 1 EO (`NOR40237116`): „Der Pfändung kann ein Dritter, der sich nicht im Besitze der Sache befindet, wegen eines ihm zustehenden Pfand- oder Vorzugsrechtes nicht widersprechen.“

**Rechtsprechung:** OGH RS0000763, 3Ob119/83, 1983-12-14: »Die Pfandvorrechtsklage reicht daher nicht aus.« OGH RS0001030, 1Ob449/54, zuletzt 8Ob153/62, 1962-05-29: »Weil also der Vertragspfandgläubiger die Unzulässigkeit abgesonderter Pfändung von Liegenschaftszubehör behauptet, hat er sich der Exszindierungsklage zu bedienen.«

**Modell:** `widerspruchNach258` gibt dem Hypothekargläubiger ohne Besitz gegen die abgesonderte Pfändung von Zubehör nach dem Wortlaut `ausgeschlossen`, nach der Rechtsprechung den Widerspruch nach § 37 (`Einwendungen35.widerspruch37` beim Zubehör, `widerspruch258_wie_37`); zusammen `offen` (`widerspruch258_beispiele`).

### Zahlung nur bei Ablieferung an den Gläubiger
**Art:** Einschränkung

**Wortlaut:** § 261 Abs 1 Satz 2 EO (`NOR40237118`): „Die Wegnahme des Geldes durch das Vollstreckungsorgan gilt in diesem Fall als Zahlung des Verpflichteten.“

**Rechtsprechung:** OGH RS0003723, 2Ob1108/31, zuletzt 3Ob35/63, 1963-03-13: »Die Wegnahme des beim Verpflichteten vorgefundenen Geldes durch das Vollstreckungsorgan gilt nur dann als Zahlung, wenn der Geldbetrag sofort dem betreibenden Gläubiger ausgefolgt wird; wurde er jedoch aus irgendeinem Grund bei Gericht erlegt, so erwirbt der betreibende Gläubiger daran ein Pfandrecht.« Ebenso OGH RS0130165, 3Ob82/14a, 2015-05-20: »Der abgenommene Geldbetrag geht nur in diesem Fall sofort in das Eigentum des Gläubigers über.«

**Modell:** `zahlungNach261` gibt bei einem einzigen Gläubiger nach dem Wortlaut `besteht`, nach der Rechtsprechung nur bei Ablieferung, sonst `ausgeschlossen`; zusammen `offen` (`zahlung261_sichten`).

### Dritter nicht zur Herausgabe bereit
**Art:** Ergänzung

**Wortlaut:** § 262 EO (`NOR40234125`): „Die gleichen Vorschriften gelten für die Pfändung und Verwahrung der beweglichen körperlichen Sachen des Verpflichteten, die sich in der Gewahrsame des betreibenden Gläubigers oder einer zu deren Herausgabe bereiten dritten Person befinden.“

**Rechtsprechung:** OGH RS0003630, 7Ob606/89, 1989-06-15: »Verweigert der Dritte die Zustimmung zur Pfändung einer in seiner Gewahrsame befindlichen Sache des Verpflichteten, so kann vom betreibenden Gläubiger auf Zustimmung geklagt werden (wie Heller-Berger-Stix, 1748).« OGH RS0000801, 3Ob494/58, zuletzt 8Ob24/10b, 2010-07-22: »… mit einer Klage nach § 37 EO abwehren, wenn entgegen der Vorschrift des § 262 EO eine Pfändung erfolgt ist.«

**Modell:** `vorschriftenNach262` gibt beim nicht bereiten Dritten nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `ausgeschlossen`; zusammen `offen` (`vorschriften262_beispiele`). Das Pfandrecht an einer dennoch beschriebenen Sache rechnet `pfandrechtNach262` über `Pfaendung253.pfandrechtNach256` (nach OGH RS0010324 nicht unwirksam).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚kleine Gegenstände, insbesondere …‘ (§ 259 Abs 1a):** Ein kleiner Gegenstand eignet sich stets, auch ein nicht wertvoller Bild- oder Tonträger: ‚wertvoll‘ beschreibt nur ein Beispiel nach ‚insbesondere‘ (`erlag259_klein`). Ob ein genannter Gegenstand auch klein sein muss, bleibt offen: Lesart `Lesart259` (`erlag259_lesarten`); ausgeschlossen ist die Eignung nach Abs 1a nie (`erlag259_nie_ausgeschlossen`).
* **‚sofern sich … eignen, … sonst‘ (§ 259 Abs 3 Satz 1):** Anstalt und Verwahrer nur, wenn sich die Sachen nicht zum Erlag eignen (`sonst259`); die Auktionshalle ‚auch‘, unabhängig davon (`art259_beispiele`).
* **‚Anstalt‘ (§ 259 Abs 5):** Abs 5 nennt die Anstalt ohne ‚unter staatlicher Aufsicht‘; das Modell zählt die Auktionshalle über Abs 3 Satz 6 dazu (Annahme, `ohneBeschluss259`).
* **‚ohne Zustimmung des Verpflichteten und der betreibenden Gläubiger‘ (§ 260 Satz 2):** Wer zu verständigen ist, wenn nur einer nicht zugestimmt hat: Lesart `Lesart260` (`verwahrer260_lesarten`).
* **‚vor Ablauf von acht Tagen‘ (§ 261 Abs 5 Satz 1):** Der Beginn ist nicht genannt; das Modell zählt ab der Pfändung (Annahme). Ob das Ende an einem freien Tag rückt, lässt es offen (`ausfolgung261_feiertag`); auch das ist eine eigene Annahme, eine Entscheidung dazu ist nicht gefunden. Der Wortlaut ist eine Sperre („darf aber vor Ablauf von acht Tagen nicht ausgefolgt werden“) und spräche für einen bloßen Zeitablauf ohne Verschiebung. Nach Satz 2 ist aber auf die Frist aufmerksam zu machen; sie dient also einer Handlung, dem Antrag auf Aufschiebung. Die ähnliche Frist des § 400 lässt OGH 6 Ob 594/92 ohne Einordnung (siehe `Fristart78`).
* **‚auch diese Forderung durch die Sache gedeckt‘ (§ 263 Satz 2):** Beide Forderungen zusammen oder die andere für sich: Lesart `Lesart263` (`einschraenkung263_grenzen`, `stattgabe263_zusammen_strenger`).
* **‚das Exekutionsgericht‘ (§ 258 Abs 1 Satz 3):** Seit dem Wegfall von ‚vom Beginne des Executionsvollzuges an‘ (`NOR12021182`) ohne zeitliche Grenze (`gericht258`).

## Befunde

Das Modul `Verwahrung258` bildet §§ 258 bis 263 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 258 mit § 37 (`widerspruch258_wie_37`):** Für alle Wertungen rechnet der Widerspruch des Hypothekargläubigers gegen die Pfändung von Zubehör nach der Rechtsprechung wie die Widerspruchsklage nach § 37 beim Zubehör.
* **§ 259 Abs 2 Satz 2 mit § 65 (`rekurs259_ausgeschlossen`):** Für alle Sichten und Wertungen ist der Rekurs gegen die Bewilligung der Verwahrung ausgeschlossen.
* **§ 259 Abs 1a (`erlag259_klein`, `erlag259_nie_ausgeschlossen`):** Für alle Lesarten und Gegenstände eignet sich ein kleiner Gegenstand; für alle Wertungen schließt Abs 1a die Eignung zum Erlag nie aus.
* **§ 259 Abs 3 Satz 2 und 3 (`glaeubigerVerwahrer259_grenzen`):** Erlös gleich der Forderung: keine Zustimmung nötig; ein Cent mehr: nur mit Zustimmung.
* **§ 261 Abs 3 (`wert261_pfaendungstag`):** Für alle Mengen und Kursreihen hängt der Wert nur vom Kurs des Pfändungstages ab.
* **Fristende auf einem Feiertag (`ausfolgung261_feiertag`, `ausfolgung261_grenze`):** Pfändung am 30. 11. 2026: Ausfolgung bis zum Feiertag 8. 12. gesperrt, am 9. 12. `offen`, ab 10. 12. frei; ohne Feiertag (2. 3. 2026) gesperrt bis 10. 3., frei am 11. 3.
* **§ 262 mit § 253 (`pfandrecht262_wie_253`):** Für alle Sichten und Beschreibungen rechnet das Pfandrecht an Sachen beim Gläubiger oder beim bereiten Dritten wie bei Gewahrsame des Verpflichteten.
* **§ 263 Satz 2 (`stattgabe263_zusammen_strenger`):** Für alle Beträge lässt die Lesart ‚je einzeln‘ alles zu, was die Lesart ‚zusammen‘ zulässt.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ‚kann‘ = Befugnis (`besteht`); ‚nur‘, ‚erforderlich‘ = notwendige Bedingung (fehlt sie, `ausgeschlossen`); ‚nicht widersprechen‘, ‚kein Rekurs zulässig‘, ‚darf … nicht‘ = `ausgeschlossen`; Schweigen des Textes = ‚nicht geregelt‘.
* Beträge in Cent, Kurse in Cent je Einheit. Besitz, Recht, Antrag, Transport, Zeitpunkt des Antrags, Zustimmungen, Entscheidung des Leiters, Zahl der Gläubiger, Behauptung, Weisung, Ablieferung, Gewahrsame und Bestellung sind Tatsachen; Eignung, Größe, Wert eines Bild- oder Tonträgers, Ausschluss nach § 274 Abs 3, Bescheinigung, unzulässig machendes Recht, Zweifel, geeignete Gründe und Beschaffenheit des Falles sind Wertungen.
* Tage als `KalenderTag`; die Sperre des § 261 Abs 5 über `Saeumnis55a.fristEnde56` ab der Pfändung.
* Unmögliche Eingaben ergeben `none`: kein Gläubiger (`weg261`, `zahlungNach261`, `verteilung261`), eine Forderung von null Cent (`glaeubigerVerwahrer259`, `stattgabe263`); `umfang263` gibt `none` auch, wenn Satz 1 keinen Betrag festlegt (Voraussetzung fehlt, Wert null), ein Tag vor der Pfändung (`ausfolgung261`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Verwahrung258`. Erster Lauf: 175 Mutanten, 144 gültig, 132 getötet, 12 überlebt, 31 ungültig (Fehler in einer Definition). Fünf Überlebende waren echt: `rekurs259` mit `offen` statt `nein` für die Abweisung (zwei Stellen), `wert261` mit Division statt Multiplikation und `verteilung261` mit falscher Behandlung eines einzigen Gläubigers bei der Verteilung zugleich (zwei Mutanten); seither prüfen `rekurs259_beispiele`, `wert261_beispiel` und `verteilung261_beispiele` diese Fälle. Nachlauf `--def rekurs259 --def wert261 --def verteilung261`: 18 Mutanten, 14 gültig, 14 getötet, 0 überlebt, 4 ungültig. Die übrigen sieben Überlebenden sind gleichwertig:

* `zahlung261`, `vorschriften262` und `pfandrecht262` mit vertauschten Sichten: `beide5b` ist symmetrisch.
* `streitgenossen258` mit vertauschten Argumenten von `Einwendungen35.streitgenossen37` und `erlag259` mit vertauschten Argumenten von `Wertung.oder`: beide Verknüpfungen sind symmetrisch.
* `widerspruch258` mit verneintem Zubehör und `zahlung261` mit verneinter Ablieferung in der Sicht des Wortlauts: diese Sicht liest die Tatsache nicht.

Nachlauf nach dem Review (`erlag259` ohne ‚wertvoll‘ als Voraussetzung, `umfang263` mit `none`), `--def erlag259 --def umfang263`: 11 Mutanten, 9 gültig, 8 getötet, 1 überlebt, 2 ungültig; der Überlebende vertauscht die Argumente von `Wertung.oder` (gleichwertig).

Ohne gültigen Mutanten blieben `verbindung259`, `sonst259`, `alsAnstalt259` und `bestellung260` (reine Muster); ihre Werte prüfen `art259_beispiele` und `verwahrer260_lesarten`.

## Nicht modelliert

* @nicht-modelliert p261/abs4/satz2: Verweis auf die Bestimmungen über die Verteilung des Verkaufserlöses (§§ 285 ff), die das Projekt noch nicht abbildet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 258, 259, 260, 261, 262, 263 EO, OGH RS0000763, RS0001030, RS0003723, RS0130165, RS0003630, RS0000801 | `widerspruch258_wie_37`, `rekurs259_ausgeschlossen`, `erlag259_nie_ausgeschlossen`, `wert261_pfaendungstag`, `ausfolgung261_feiertag`, `zahlung261_sichten`, `pfandrecht262_wie_253`, `stattgabe263_zusammen_strenger`

namespace AustrianLawLean.EO.Verwahrung258

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Pfaendung253 (Beschreibung253)

/-! ## Pfand- und Vorzugsrechte Dritter (§ 258) -/

/-- **§ 258 Abs 1 Satz 1 (je Sicht):** Kann der Dritte der Pfändung wegen seines Rechts widersprechen? Ein Dritter, der sich nicht im Besitz der Sache befindet (Tatsache), ‚kann … wegen eines ihm zustehenden Pfand- oder Vorzugsrechtes nicht widersprechen‘ (Tatsache: ein solches Recht): `ausgeschlossen`. Für andere Rechte und für den besitzenden Dritten sagt Satz 1 nichts (§ 37, `Einwendungen35.widerspruch37`). Nach der **Rechtsprechung** kann der Hypothekargläubiger der abgesonderten Pfändung von Liegenschaftszubehör (Tatsache) mit der Klage nach § 37 widersprechen (OGH RS0000763, RS0001030): gerechnet wie `Einwendungen35.widerspruch37` beim Zubehör mit der Wertung, ob die abgesonderte Pfändung unzulässig ist.
    * @key p258/abs1/satz1 -/
def widerspruchNach258 (s : Sicht5b) (pfandOderVorzug besitz zubehoerHypothek : Bool) (unzulaessigMachend : Wertung) : Ausgang :=
  if pfandOderVorzug && !besitz then
    match s with
    | .wortlaut => .ausgeschlossen
    | .rechtsprechung =>
      if zubehoerHypothek then
        Einwendungen35.widerspruch37 .rechtsprechung true true .zubehoer .rechtAmGegenstand unzulaessigMachend
      else .ausgeschlossen
  else .nichtGeregelt

/-- **§ 258 Abs 1 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p258/abs1/satz1 -/
def widerspruch258 (pfandOderVorzug besitz zubehoerHypothek : Bool) (unzulaessigMachend : Wertung) : Ausgang :=
  beide5b (widerspruchNach258 .wortlaut pfandOderVorzug besitz zubehoerHypothek unzulaessigMachend)
    (widerspruchNach258 .rechtsprechung pfandOderVorzug besitz zubehoerHypothek unzulaessigMachend)

/-- **§ 258 Abs 1 Satz 2:** Kann der Dritte seinen Anspruch auf vorzugsweise Befriedigung aus dem Erlös mit Klage geltend machen? Der Dritte ohne Besitz mit einem Pfand- oder Vorzugsrecht (Tatsachen): Befugnis (`besteht`), ‚schon vor Fälligkeit der Forderung‘, die Fälligkeit liest die Funktion darum nicht. Sonst sagt Satz 2 nichts.
    * @key p258/abs1/satz2 -/
def klage258 (pfandOderVorzug besitz : Bool) : Ausgang :=
  if pfandOderVorzug && !besitz then .besteht else .nichtGeregelt

/-- **§ 258 Abs 1 Satz 3:** Ist das Gericht für die Klage zuständig? Das Exekutionsgericht (Gerichtsnummer): `besteht`; für ein anderes sagt Satz 3 nichts. Anders als § 37 Abs 3 (`Einwendungen35.gericht37`) ohne Unterscheidung nach dem Beginn des Vollzugs.
    * @key p258/abs1/satz3 -/
def gericht258 (exekutionsgericht g : Nat) : Ausgang :=
  if g = exekutionsgericht then .besteht else .nichtGeregelt

/-- **§ 258 Abs 1 Satz 4:** Sind betreibender Gläubiger und Verpflichteter als Streitgenossen zu behandeln? Gleicher Wortlaut wie § 37 Abs 2 (`Einwendungen35.streitgenossen37`): gegen beide geklagt `besteht`, sonst nichts.
    * @key p258/abs1/satz4 -/
def streitgenossen258 (gegenGlaeubiger gegenVerpflichteten : Bool) : Ausgang :=
  Einwendungen35.streitgenossen37 gegenGlaeubiger gegenVerpflichteten

/-- **§ 258 Abs 2:** Kann das Gericht die einstweilige Hinterlegung des Erlöses anordnen? Wird die Sache vor rechtskräftiger Entscheidung über die Klage im Exekutionszug verkauft und ist ein Antrag gestellt (Tatsachen), ‚und der klägerische Anspruch genügend bescheinigt‘ (Wertung): Befugnis (`besteht`); sonst sagt Abs 2 nichts.
    * @key p258/abs2 -/
def hinterlegung258 (verkauftVorRechtskraft antrag : Bool) (bescheinigt : Wertung) : Ausgang :=
  if verkauftVorRechtskraft && antrag then folgeWenn bescheinigt else .nichtGeregelt

/-! ## Verwahrung (§ 259) -/

/-- Wie die Pfandstücke verwahrt werden (§ 259 Abs 3). -/
inductive Art259 where
  /-- Durch gerichtlichen Erlag. -/
  | erlag
  /-- Durch Übergabe an eine sich mit Verwahrungen befassende, unter staatlicher Aufsicht stehende Anstalt. -/
  | anstalt
  /-- Durch Übergabe an einen zu bestellenden Verwahrer (§ 968 ABGB). -/
  | verwahrer
  /-- In einer Auktionshalle (Abs 3 Satz 4). -/
  | auktionshalle
  deriving DecidableEq, Repr

/-- **§ 259 Abs 1 Satz 1 und Abs 2 Satz 3:** Sind die Pfandstücke in Verwahrung zu nehmen (oder dürfen sie es)? Auf Antrag des betreibenden Gläubigers (Tatsache): Pflicht (`besteht`). Ohne Antrag Gegenstände, die sich zum gerichtlichen Erlag eignen (Wertung, etwa nach `erlag259`): ‚können auch von Amts wegen verwahrt werden‘ (Befugnis). Müssen die Gegenstände durch Transportmittel zum Verwahrer gebracht werden (Tatsache), wird die Verwahrung ‚nur vollzogen, wenn der betreibende Gläubiger die Transportmittel bereitstellt‘ (notwendige Bedingung: ohne sie `ausgeschlossen`).
    * @key p259/abs1/satz1
    * @key p259/abs2/satz3 -/
def verwahrung259 (antrag : Bool) (erlagGeeignet : Wertung) (transportNoetig transportBereit : Bool) : Ausgang :=
  if transportNoetig && !transportBereit then .ausgeschlossen
  else if antrag then .besteht
  else folgeWenn erlagGeeignet

/-- **§ 259 Abs 1 Satz 2:** Können zur Vorbereitung der Verwahrung Maßnahmen gesetzt werden, die eine Verbringung der Pfandsache oder Verfügungen darüber verhindern? Ist die Verwahrung vorzunehmen (`verwahrung259`) und eine sofortige Verwahrung nicht möglich (Tatsache): Befugnis (`besteht`); ist die Verwahrung `offen`, `offen`; sonst sagt Satz 2 nichts.
    * @key p259/abs1/satz2 -/
def vorbereitung259 (verwahrung : Ausgang) (sofortMoeglich : Bool) : Ausgang :=
  if sofortMoeglich then .nichtGeregelt
  else match verwahrung with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt

/-- Was für ein Gegenstand gepfändet ist (§ 259 Abs 1a). -/
inductive Gegenstand259 where
  /-- Ein technisches Gerät. -/
  | technischesGeraet
  /-- Ein Bild- oder Tonträger; ob er wertvoll ist, ist eine Wertung. -/
  | bildTontraeger (wertvoll : Wertung)
  /-- Eine Zeitschrift. -/
  | zeitschrift
  /-- Ein Buch. -/
  | buch
  /-- Ein Musikinstrument. -/
  | musikinstrument
  /-- Ein anderer Gegenstand. -/
  | anderer
  deriving DecidableEq, Repr

/-- Ob ein Gegenstand der Aufzählung des § 259 Abs 1a auch klein sein muss (Wortlautfrage, keine Voreinstellung). -/
inductive Lesart259 where
  /-- Die Aufzählung (‚insbesondere‘) nennt Beispiele kleiner Gegenstände: ein genannter Gegenstand eignet sich ohne weitere Prüfung der Größe. -/
  | beispieleGenuegen
  /-- Maßgeblich bleibt ‚kleine Gegenstände‘: auch ein genannter Gegenstand muss klein sein. -/
  | kleinErforderlich
  deriving DecidableEq, Repr

/-- **§ 259 Abs 1a (je Lesart):** Eignet sich der Gegenstand nach Abs 1a zum gerichtlichen Erlag? Kleine Gegenstände (Wertung): `besteht`; in der Lesart `Lesart259.beispieleGenuegen` auch jeder genannte Gegenstand ohne Rücksicht auf die Größe (beim Bild- und Tonträger der wertvolle; ein kleiner, nicht wertvoller ist als kleiner Gegenstand geeignet, denn ‚wertvoll‘ beschreibt nur das Beispiel nach ‚insbesondere‘). Für andere Gegenstände sagt Abs 1a nichts (die Eignung bleibt eine Wertung des Abs 3 Satz 1).
    * @key p259/abs1a -/
def erlag259 (l : Lesart259) (klein : Wertung) : Gegenstand259 → Ausgang
  | .anderer => folgeWenn klein
  | .bildTontraeger w => match l with
    | .beispieleGenuegen => folgeWenn (Wertung.oder klein w)
    | .kleinErforderlich => folgeWenn klein
  | _ => match l with
    | .beispieleGenuegen => .besteht
    | .kleinErforderlich => folgeWenn klein

/-- **§ 259 Abs 2 Satz 1 und Abs 5:** Wann der Antrag auf Verwahrung gestellt wird. -/
inductive Antrag259 where
  /-- Mit dem Antrag auf Bewilligung der Pfändung. -/
  | mitPfaendungsantrag
  /-- Bei der Pfändungsvornahme. -/
  | beiVornahme
  /-- Später. -/
  | spaeter
  deriving DecidableEq, Repr

/-- **§ 259 Abs 2 Satz 1:** Kann der Antrag so verbunden werden? Mit dem Antrag auf Bewilligung der Pfändung: Befugnis (`besteht`); zu anderen Zeitpunkten sagt Satz 1 nichts.
    * @key p259/abs2/satz1 -/
def verbindung259 : Antrag259 → Ausgang
  | .mitPfaendungsantrag => .besteht
  | _ => .nichtGeregelt

/-- **§ 259 Abs 2 Satz 2 mit § 65 (je Sicht):** Ist der Rekurs gegen den Beschluss zulässig? Gegen einen Beschluss, mit dem die Verwahrung bewilligt wird (Tatsache): ‚kein Rekurs zulässig‘, als Unanfechtbarkeit in `Rekurs65.rekurs65` (`ausgeschlossen`); gegen einen anderen Beschluss (etwa die Abweisung) rechnet § 65 mit Beschwer und Rechtsschutzinteresse.
    * @key p259/abs2/satz2 -/
def rekurs259 (s : Sicht5b) (bewilligt : Bool) (beschwer rechtsschutzinteresse : Wertung) : Ausgang :=
  Rekurs65.rekurs65 s (if bewilligt then .ja else .nein) .nein beschwer rechtsschutzinteresse

/-- **§ 259 Abs 3 Satz 1 (‚sonst‘):** Ist die Verwahrung durch Anstalt oder Verwahrer vorgesehen? Nur wenn sich die Sachen nicht zum Erlag eignen (Wertung): eignen sie sich, `ausgeschlossen`; eignen sie sich nicht, `besteht`; offen `offen`.
    * @key p259/abs3/satz1 -/
def sonst259 : Wertung → Ausgang
  | .ja => .ausgeschlossen
  | .nein => .besteht
  | .offen => .offen

/-- **§ 259 Abs 3 Satz 1, 4 und 5:** Geschieht die Verwahrung auf diese Art? Eignen sich die Sachen zum Erlag (Wertung): durch gerichtlichen Erlag (`besteht`); Anstalt und Verwahrer nur ‚sonst‘ (eignen sie sich, `ausgeschlossen`; eignen sie sich nicht, je `besteht`). Die Auktionshalle ‚auch‘, soweit die Sachen nicht nach § 274 Abs. 3 ausgeschlossen sind (Wertung; ausgeschlossen `ausgeschlossen`) und der Leiter der Auktionshalle entscheidet, dass die Räume es erlauben (Tatsache): `besteht`; ohne seine Entscheidung sagt Satz 4 nichts.
    * @key p259/abs3/satz1
    * @key p259/abs3/satz4
    * @key p259/abs3/satz5 -/
def art259 (erlagGeeignet ausgeschlossen274 : Wertung) (leiterBejaht : Bool) : Art259 → Ausgang
  | .erlag => folgeWenn erlagGeeignet
  | .anstalt => sonst259 erlagGeeignet
  | .verwahrer => sonst259 erlagGeeignet
  | .auktionshalle => match ausgeschlossen274 with
    | .ja => .ausgeschlossen
    | .nein => if leiterBejaht then .besteht else .nichtGeregelt
    | .offen => if leiterBejaht then .offen else .nichtGeregelt

/-- **§ 259 Abs 3 Satz 1 mit § 968 ABGB:** Wie heißt der nach Abs 3 bestellte Verwahrer nach § 968 ABGB? Der Klammerverweis ‚(§ 968 a. b. G. B.)‘ setzt die Merkmale des § 968 für den Verwahrer: die Sache ist durch die Pfändung in Anspruch genommen, der Verwahrer wird von Gerichts wegen bestellt (§ 260 Satz 1, Vollstreckungsorgan) und die Sache wird ihm in Verwahrung gegeben; `ABGB.Verwahrung.bezeichnung968` ergibt dann `Bezeichnung968.sequester` (so OGH RS0003712). Für Erlag, Anstalt und Auktionshalle trifft der Verweis keine Aussage.
    * @key p259/abs3/satz1 -/
def bezeichnung259 : Art259 → ABGB.Verwahrung.Bezeichnung968
  | .verwahrer => ABGB.Verwahrung.bezeichnung968 true .gericht true
  | _ => .nichtErfasst

/-- **§ 259 Abs 3 Satz 2 und 3:** Kann der betreibende Gläubiger als Verwahrer bestellt werden? ‚Im letzteren Fall‘ (Verwahrung durch einen Verwahrer, Tatsache): Befugnis (`besteht`); ist der voraussichtlich erzielbare Erlös (Cent) höher als die betriebene Forderung (Cent), ist die Zustimmung des Verpflichteten (Tatsache) ‚erforderlich‘ (notwendige Bedingung: ohne sie `ausgeschlossen`). Bei anderer Art der Verwahrung sagen die Sätze nichts. Eine betriebene Forderung von null Cent gibt es nicht: `none`.
    * @key p259/abs3/satz2
    * @key p259/abs3/satz3 -/
def glaeubigerVerwahrer259 (a : Art259) (erloes forderung : Nat) (zustimmung : Bool) : Option Ausgang :=
  if forderung = 0 then none
  else if a ≠ .verwahrer then some .nichtGeregelt
  else if forderung < erloes && !zustimmung then some .ausgeschlossen
  else some .besteht

/-- **§ 259 Abs 3 Satz 6:** Gilt die Verwahrung als Verwahrung in einer unter staatlicher Aufsicht stehenden Anstalt? Die Verwahrung in der Auktionshalle ‚gilt als‘ solche (`besteht`), die in der Anstalt ist es; Erlag und Verwahrer nicht genannt.
    * @key p259/abs3/satz6 -/
def alsAnstalt259 : Art259 → Ausgang
  | .anstalt => .besteht
  | .auktionshalle => .besteht
  | _ => .nichtGeregelt

/-- **§ 259 Abs 4 mit § 26a Abs 3:** Trägt der Gläubiger mit der Forderung (eigene, von der Summe aller betreibenden Gläubiger) den Betrag der Verwahrungskosten richtig? Gleiche Regel wie für die Kosten des Schlossers (`Vollzugsort25b.kostenanteil26a`): ‚einstweilen‘ im Verhältnis der vollstreckbaren Forderungen; genau `ja`, um weniger als einen Cent daneben `offen`, sonst `nein`; Forderung null oder größer als die Summe `none`.
    * @key p259/abs4 -/
def kostenanteil259 (kosten eigene summe betrag : Nat) : Option Wertung :=
  Vollzugsort25b.kostenanteil26a kosten eigene summe betrag

/-- **§ 259 Abs 5:** Hat das Vollstreckungsorgan dem Antrag zu entsprechen, ohne vorher die Beschlussfassung des Gerichtes einzuholen? Ein bei der Pfändungsvornahme gestellter Antrag auf gerichtlichen Erlag oder auf Übergabe an eine Anstalt (auch die Auktionshalle, die nach Abs 3 Satz 6 als Anstalt gilt, `alsAnstalt259`): `besteht`; sonst sagt Abs 5 nichts.
    * @key p259/abs5 -/
def ohneBeschluss259 (z : Antrag259) (a : Art259) : Ausgang :=
  if z = .beiVornahme && (a = .erlag || alsAnstalt259 a = .besteht) then .besteht else .nichtGeregelt

/-- **§ 259 Abs 6:** Ist die Einleitung der Verwahrung unter Angabe des Verwahrers im Pfändungsprotokoll ersichtlich zu machen? Wenn sie eingeleitet ist (Tatsache): `besteht`; sonst sagt Abs 6 nichts.
    * @key p259/abs6 -/
def ersichtlich259 (eingeleitet : Bool) : Ausgang :=
  if eingeleitet then .besteht else .nichtGeregelt

/-! ## Bestellung des Verwahrers (§ 260) -/

/-- Wer den Verwahrer bestellt (§ 260 Satz 1). -/
inductive Organ260 where
  /-- Das Vollstreckungsorgan. -/
  | vollstreckungsorgan
  /-- Jemand anderer. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 260 Satz 1:** Wird der Verwahrer von diesem Organ bestellt? Vom Vollstreckungsorgan: `besteht`; für andere sagt Satz 1 nichts.
    * @key p260/t1/satz1 -/
def bestellung260 : Organ260 → Ausgang
  | .vollstreckungsorgan => .besteht
  | .anderes => .nichtGeregelt

/-- Wer bei fehlender Zustimmung zu verständigen ist (§ 260 Satz 2; Wortlautfrage, keine Voreinstellung). -/
inductive Lesart260 where
  /-- ‚sie‘: fehlt eine Zustimmung, sind Verpflichteter und betreibende Gläubiger alle zu verständigen. -/
  | alle
  /-- Nur wer nicht zugestimmt hat. -/
  | nurFehlende
  deriving DecidableEq, Repr

/-- **§ 260 Satz 2 (je Lesart):** Ist die Partei (Verpflichteter oder betreibender Gläubiger) unter Bekanntgabe des Namens von der Ernennung des Verwahrers zu verständigen? Wurde der Verwahrer ‚ohne Zustimmung des Verpflichteten und der betreibenden Gläubiger‘ bestellt (fehlt eine Zustimmung, Tatsache): die Partei, die nicht zugestimmt hat, `besteht`; die Partei, die zugestimmt hat, in der Lesart `Lesart260.alle` `besteht`, in `Lesart260.nurFehlende` sagt Satz 2 nichts. Haben alle zugestimmt, sagt Satz 2 nichts.
    * @key p260/t1/satz2 -/
def verstaendigung260 (l : Lesart260) (alleZugestimmt parteiZugestimmt : Bool) : Ausgang :=
  if alleZugestimmt then .nichtGeregelt
  else if !parteiZugestimmt then .besteht
  else match l with
    | .alle => .besteht
    | .nurFehlende => .nichtGeregelt

/-- **§ 260 Satz 3:** Kann die Partei (Verpflichteter oder betreibender Gläubiger, Tatsache) beim Exekutionsgericht die Ernennung eines anderen Verwahrers beantragen? ‚Unter Darlegung geeigneter Gründe‘ (Wertung) ‚jederzeit‘: Befugnis (`besteht`), ohne Frist; sonst sagt Satz 3 nichts.
    * @key p260/t1/satz3 -/
def andererVerwahrer260 (partei : Bool) (geeigneteGruende : Wertung) : Ausgang :=
  if partei then folgeWenn geeigneteGruende else .nichtGeregelt

/-! ## Vorgefundenes Bargeld (§ 261) -/

/-- Was das Vollstreckungsorgan mit vorgefundenem Geld tut (§ 261). -/
inductive Weg261 where
  /-- In Verwahrung nehmen (Abs 1 Satz 1). -/
  | verwahrung
  /-- An den Gläubiger gegen Quittung abliefern (Abs 1 Satz 1). -/
  | ablieferung
  /-- Bei Gericht erlegen (Abs 4 Satz 1, Abs 5 Satz 1). -/
  | erlag
  /-- Die Weisung des Exekutionsgerichtes einholen (Abs 2). -/
  | weisung
  deriving DecidableEq, Repr

/-- **§ 261 Abs 1 Satz 1, Abs 2, Abs 4 Satz 1 und Abs 5 Satz 1:** Hat das Vollstreckungsorgan mit dem vorgefundenen Geld so zu verfahren? In Verwahrung nehmen: stets `besteht`. Behauptet der Verpflichtete oder eine anwesende Person einen Aufschiebungsgrund (Tatsache): ‚in jedem Falle zunächst gerichtlich zu erlegen‘ (`besteht`), die Ablieferung ist vor Ablauf von acht Tagen `ausgeschlossen` (Abs 5, `ausfolgung261`). Sonst bei einem einzigen Gläubiger: abliefern (`besteht`); besteht über Betrag, Schuldurkunden oder Abschreibungen Zweifel (Wertung), ist vorher die Weisung einzuholen (`besteht`), ohne sie ist die Ablieferung `ausgeschlossen` (offen `offen`). Bei mehreren Gläubigern: bei Gericht erlegen (`besteht`). Kein Gläubiger ist unmöglich: `none`.
    * @key p261/abs1/satz1
    * @key p261/abs2
    * @key p261/abs4/satz1
    * @key p261/abs5/satz1 -/
def weg261 (glaeubiger : Nat) (aufschiebungBehauptet : Bool) (zweifel : Wertung) (weisungEingeholt : Bool) : Weg261 → Option Ausgang
  | .verwahrung => if glaeubiger = 0 then none else some .besteht
  | .erlag =>
    if glaeubiger = 0 then none
    else if aufschiebungBehauptet || 1 < glaeubiger then some .besteht else some .nichtGeregelt
  | .ablieferung =>
    if glaeubiger = 0 then none
    else if aufschiebungBehauptet then some .ausgeschlossen
    else if 1 < glaeubiger then some .nichtGeregelt
    else if weisungEingeholt then some .besteht
    else some (match zweifel with
      | .nein => .besteht
      | .ja => .ausgeschlossen
      | .offen => .offen)
  | .weisung =>
    if glaeubiger = 0 then none
    else if aufschiebungBehauptet || 1 < glaeubiger || weisungEingeholt then some .nichtGeregelt
    else some (folgeWenn zweifel)

/-- **§ 261 Abs 1 Satz 2 (je Sicht):** Gilt die Wegnahme des Geldes durch das Vollstreckungsorgan als Zahlung des Verpflichteten? Nach dem **Wortlaut** ‚in diesem Fall‘, also bei der Pfändung zugunsten eines einzigen Gläubigers: `besteht`; bei mehreren sagt Satz 2 nichts. Nach der **Rechtsprechung** nur, wenn das Geld dem Gläubiger sofort abgeliefert wird (Tatsache); wird es bei Gericht erlegt, erwirbt der Gläubiger ein Pfandrecht, die Zahlung ist `ausgeschlossen` (OGH RS0003723, RS0130165). Kein Gläubiger: `none`.
    * @key p261/abs1/satz2 -/
def zahlungNach261 (s : Sicht5b) (glaeubiger : Nat) (abgeliefert : Bool) : Option Ausgang :=
  if glaeubiger = 0 then none
  else match s with
    | .wortlaut => some (if glaeubiger = 1 then .besteht else .nichtGeregelt)
    | .rechtsprechung => some (if glaeubiger = 1 && abgeliefert then .besteht else .ausgeschlossen)

/-- **§ 261 Abs 1 Satz 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`. Kein Gläubiger: `none`.
    * @key p261/abs1/satz2 -/
def zahlung261 (glaeubiger : Nat) (abgeliefert : Bool) : Option Ausgang :=
  match zahlungNach261 .wortlaut glaeubiger abgeliefert, zahlungNach261 .rechtsprechung glaeubiger abgeliefert with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-- **§ 261 Abs 3:** Welchen Wert (Cent) haben die Münzen oder ausländischen Geldzeichen? Menge mal ‚der an der nächstgelegenen Börse amtlich notierte Kurs des Pfändungstages‘ (Kurs je Tag in Cent je Einheit, Eingabe). Andere Tage zählen nicht (`wert261_pfaendungstag`).
    * @key p261/abs3 -/
def wert261 (menge : Nat) (kurs : KalenderTag → Nat) (pfaendungstag : KalenderTag) : Nat :=
  menge * kurs pfaendungstag

/-- Wie das Exekutionsgericht erlegtes Geld bei mehreren Gläubigern verteilt (§ 261 Abs 4 Satz 1). -/
inductive Verteilung261 where
  /-- Abgesondert. -/
  | abgesondert
  /-- Zugleich mit dem Erlös der gepfändeten Sachen. -/
  | zugleich
  deriving DecidableEq, Repr

/-- **§ 261 Abs 4 Satz 1:** Hat das Exekutionsgericht das erlegte Geld so zu verteilen? Bei der Pfändung zugunsten mehrerer Gläubiger ‚nach Beschaffenheit des Falles‘ (Wertung: ob die abgesonderte Verteilung dem Fall entspricht) abgesondert oder zugleich mit dem Erlös: die entsprechende Art `besteht`, die andere sagt Satz 1 nicht; offen `offen`. Bei einem Gläubiger sagt Satz 1 nichts. Kein Gläubiger: `none`.
    * @key p261/abs4/satz1 -/
def verteilung261 (glaeubiger : Nat) (abgesondertNachBeschaffenheit : Wertung) : Verteilung261 → Option Ausgang
  | .abgesondert => if glaeubiger = 0 then none else if glaeubiger = 1 then some .nichtGeregelt else some (folgeWenn abgesondertNachBeschaffenheit)
  | .zugleich => if glaeubiger = 0 then none else if glaeubiger = 1 then some .nichtGeregelt else some (folgeWenn (Wertung.nicht abgesondertNachBeschaffenheit))

/-- **§ 261 Abs 5 Satz 1, zweiter Halbsatz:** Ist die Ausfolgung des erlegten Geldes am Tag zulässig? Nach der Behauptung eines Aufschiebungsgrundes (Tatsache) ‚darf [es] aber vor Ablauf von acht Tagen nicht ausgefolgt werden‘: bis zum Ende der acht Tage ab der Pfändung (`Saeumnis55a.fristEnde56`, Tag der Pfändung zählt nicht, Ende an einem freien Tag als offener Rahmen) `ausgeschlossen`, im Rahmen `offen`, danach sagt der Satz nichts. Ohne Behauptung sagt er nichts. Ein Tag vor der Pfändung ist unmöglich: `none`.
    * @key p261/abs5/satz1 -/
def ausfolgung261 (k : Fristkalender) (behauptet : Bool) (pfaendung tag : KalenderTag) : Option Ausgang :=
  if tag.val.toTag < pfaendung.val.toTag then none
  else if !behauptet then some .nichtGeregelt
  else some (ausschlussWenn (Wertung.nicht (Bewilligung7.fristAbgelaufen7 (Saeumnis55a.fristEnde56 .ungeklaert k pfaendung 8) tag.val.toTag)))

/-- **§ 261 Abs 5 Satz 2:** Hat das Vollstreckungsorgan die Anwesenden auf die Frist von acht Tagen aufmerksam zu machen? Nach der Behauptung eines Aufschiebungsgrundes (Tatsache): `besteht`; sonst sagt Satz 2 nichts.
    * @key p261/abs5/satz2 -/
def hinweis261 (behauptet : Bool) : Ausgang :=
  if behauptet then .besteht else .nichtGeregelt

/-! ## Pfändung bei Dritten (§ 262) -/

/-- In wessen Gewahrsame sich die Sache des Verpflichteten befindet (§ 262). -/
inductive Gewahrsame262 where
  /-- Des Verpflichteten (§ 253 Abs 1 Satz 1 unmittelbar). -/
  | verpflichteter
  /-- Des betreibenden Gläubigers. -/
  | glaeubiger
  /-- Einer zur Herausgabe bereiten dritten Person. -/
  | dritterBereit
  /-- Einer dritten Person, die zur Herausgabe nicht bereit ist. -/
  | dritterNichtBereit
  deriving DecidableEq, Repr

/-- **§ 262 (je Sicht):** Gelten die Vorschriften über Pfändung und Verwahrung (§§ 253 bis 261) für die Sache? In der Gewahrsame des betreibenden Gläubigers oder einer zur Herausgabe bereiten dritten Person: ‚Die gleichen Vorschriften gelten‘ (`besteht`). In der Gewahrsame des Verpflichteten gelten sie unmittelbar; § 262 sagt dazu nichts. Ist der Dritte nicht bereit, sagt der **Wortlaut** nichts; nach der **Rechtsprechung** ist die Pfändung dann nicht vorzunehmen, der Gläubiger kann auf Zustimmung klagen, und der Dritte kann einer Pfändung ‚entgegen der Vorschrift des § 262‘ nach § 37 widersprechen (OGH RS0003630, RS0000801): `ausgeschlossen`.
    * @key p262/t1 -/
def vorschriftenNach262 (s : Sicht5b) : Gewahrsame262 → Ausgang
  | .glaeubiger => .besteht
  | .dritterBereit => .besteht
  | .verpflichteter => .nichtGeregelt
  | .dritterNichtBereit => if s = .rechtsprechung then .ausgeschlossen else .nichtGeregelt

/-- **§ 262 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p262/t1 -/
def vorschriften262 (g : Gewahrsame262) : Ausgang :=
  beide5b (vorschriftenNach262 .wortlaut g) (vorschriftenNach262 .rechtsprechung g)

/-- **§ 262 mit § 256 Abs 1 (je Sicht):** Erwirbt der Gläubiger durch die Pfändung ein Pfandrecht an der Sache? Gerechnet über `Pfaendung253.pfandrechtNach256`: Gewahrsame des Verpflichteten, des Gläubigers oder des bereiten Dritten zählt wie die Gewahrsame des § 253 Abs 1 Satz 1; beim nicht bereiten Dritten nach dem Wortlaut nicht, nach der Rechtsprechung ist die Pfändung trotzdem nicht unwirksam (OGH RS0010324).
    * @key p262/t1 -/
def pfandrechtNach262 (s : Sicht5b) (g : Gewahrsame262) (verzeichnet : Bool) (b : Beschreibung253) : Ausgang :=
  Pfaendung253.pfandrechtNach256 s (g != .dritterNichtBereit) verzeichnet b

/-- **§ 262 mit § 256 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p262/t1 -/
def pfandrecht262 (g : Gewahrsame262) (verzeichnet : Bool) (b : Beschreibung253) : Ausgang :=
  beide5b (pfandrechtNach262 .wortlaut g verzeichnet b) (pfandrechtNach262 .rechtsprechung g verzeichnet b)

/-! ## Einschränkung der Pfändung (§ 263) -/

/-- **§ 263 Satz 1:** Kann der Verpflichtete beim Exekutionsgericht die Einschränkung der Pfändung auf die Sache beantragen, und für welchen Teil der Forderung (Cent)? Hat der betreibende Gläubiger die Sache in seiner Gewahrsame und steht ihm daran ein Pfand- oder Zurückbehaltungsrecht für die zu vollstreckende Forderung zu (Tatsachen): Befugnis ‚soweit diese Forderung durch die Sache gedeckt ist‘, also bis zum kleineren Betrag aus Wert und Forderung; `none`, wenn Satz 1 keinen Betrag festlegt: die Voraussetzung fehlt, nichts ist gedeckt (Wert null) oder es gibt keine Forderung (null Cent, unmöglich) (`umfang263_none`).
    * @key p263/t1/satz1 -/
def umfang263 (gewahrsamePfand : Bool) (wert forderung : Nat) : Option Nat :=
  if forderung = 0 || wert = 0 || !gewahrsamePfand then none
  else some (min wert forderung)

/-- **§ 263 Satz 1 (für alle Eingaben):** Satz 1 legt genau dann keinen Betrag fest, wenn Gewahrsame und Pfand- oder Zurückbehaltungsrecht fehlen, die Sache wertlos ist oder keine Forderung besteht; sonst ist der Betrag nie größer als Wert und Forderung. -/
theorem umfang263_none (g : Bool) (w f : Nat) :
    (umfang263 g w f = none ↔ (g = false ∨ w = 0 ∨ f = 0)) ∧
    ∀ b, umfang263 g w f = some b → b ≤ w ∧ b ≤ f ∧ 0 < b := by
  unfold umfang263
  cases g <;> by_cases hw : w = 0 <;> by_cases hf : f = 0 <;> simp [hw, hf] <;> omega

/-- Wie ‚auch diese Forderung durch die Sache gedeckt‘ zu lesen ist (§ 263 Satz 2; Wortlautfrage, keine Voreinstellung). -/
inductive Lesart263 where
  /-- Die Sache deckt beide Forderungen zusammen. -/
  | zusammen
  /-- Die Sache deckt die andere Forderung für sich. -/
  | jeEinzeln
  deriving DecidableEq, Repr

/-- **§ 263 Satz 2 (je Lesart):** Ist dem Antrag stattzugeben? Besteht das Pfand- oder Zurückbehaltungsrecht zugleich für eine andere Forderung des Gläubigers (Cent; keine: `none`), ‚nur …, wenn auch diese Forderung durch die Sache gedeckt ist‘ (notwendige Bedingung: nicht gedeckt `ausgeschlossen`, gedeckt ‚nicht geregelt‘). Ohne andere Forderung sagt Satz 2 nichts. Eine Forderung oder andere Forderung von null Cent ist unmöglich: `none`.
    * @key p263/t1/satz2 -/
def stattgabe263 (l : Lesart263) (wert forderung : Nat) (andere : Option Nat) : Option Ausgang :=
  if forderung = 0 then none
  else match andere with
    | none => some .nichtGeregelt
    | some 0 => none
    | some a =>
      let gedeckt : Bool := match l with
        | .zusammen => forderung + a ≤ wert
        | .jeEinzeln => a ≤ wert
      some (notwendigeBedingung (if gedeckt then .ja else .nein))

/-! ## Sätze -/

/-- **§ 258 Abs 1 Satz 1 (Beispiele), Spannung (OGH RS0000763, RS0001030):** Pfandgläubiger ohne Besitz: kein Widerspruch. Hypothekargläubiger gegen die abgesonderte Pfändung von Zubehör: nach dem Wortlaut ausgeschlossen, nach der Rechtsprechung Widerspruch nach § 37 (zusammen `offen`). Besitzender Pfandgläubiger oder anderes Recht: § 258 sagt nichts. -/
theorem widerspruch258_beispiele :
    widerspruch258 true false false .ja = .ausgeschlossen ∧
    widerspruch258 true false true .ja = .offen ∧
    widerspruchNach258 .rechtsprechung true false true .ja = .besteht ∧
    widerspruchNach258 .rechtsprechung true false true .nein = .nichtGeregelt ∧
    widerspruch258 true true false .ja = .nichtGeregelt ∧
    widerspruch258 false false true .ja = .nichtGeregelt := by decide

/-- **§ 258 Abs 1 Satz 1 mit § 37 (für alle Wertungen):** Beim Liegenschaftszubehör rechnet der Widerspruch des Hypothekargläubigers nach der Rechtsprechung genau wie die Widerspruchsklage eines Dritten nach § 37 (`Einwendungen35.widerspruch37`). -/
theorem widerspruch258_wie_37 (w : Wertung) :
    widerspruchNach258 .rechtsprechung true false true w =
      Einwendungen35.widerspruch37 .rechtsprechung true true .zubehoer .rechtAmGegenstand w := by
  cases w <;> rfl

/-- **§ 258 Abs 1 Satz 2 bis 4 und Abs 2 (Beispiele):** Klage nur für den Dritten ohne Besitz; zuständig das Exekutionsgericht; gegen beide geklagt: Streitgenossen; Hinterlegung nach Verkauf, Antrag und Bescheinigung. -/
theorem klage258_beispiele :
    klage258 true false = .besteht ∧ klage258 true true = .nichtGeregelt ∧ klage258 false false = .nichtGeregelt ∧
    gericht258 7 7 = .besteht ∧ gericht258 7 8 = .nichtGeregelt ∧
    streitgenossen258 true true = .besteht ∧ streitgenossen258 true false = .nichtGeregelt ∧
    hinterlegung258 true true .ja = .besteht ∧ hinterlegung258 true true .offen = .offen ∧
    hinterlegung258 true false .ja = .nichtGeregelt ∧ hinterlegung258 false true .ja = .nichtGeregelt := by decide

/-- **§ 259 Abs 1 und Abs 2 Satz 3 (Beispiele):** Auf Antrag Pflicht; ohne Antrag nur erlagsgeeignete Sachen von Amts wegen; ohne bereitgestellte Transportmittel nie. Vorbereitende Maßnahmen, wenn die sofortige Verwahrung nicht möglich ist. -/
theorem verwahrung259_beispiele :
    verwahrung259 true .nein false false = .besteht ∧ verwahrung259 false .ja false false = .besteht ∧
    verwahrung259 false .nein false false = .nichtGeregelt ∧ verwahrung259 false .offen false false = .offen ∧
    verwahrung259 true .ja true false = .ausgeschlossen ∧ verwahrung259 true .ja true true = .besteht ∧
    vorbereitung259 (verwahrung259 true .nein false false) false = .besteht ∧
    vorbereitung259 (verwahrung259 true .nein false false) true = .nichtGeregelt ∧
    vorbereitung259 (verwahrung259 false .offen false false) false = .offen ∧
    vorbereitung259 (verwahrung259 true .ja true false) false = .nichtGeregelt := by decide

/-- **§ 259 Abs 1a (Lesarten):** Ein großes Musikinstrument eignet sich in der Lesart der Beispiele, in der Lesart ‚klein erforderlich‘ sagt Abs 1a nichts; ein kleines Buch in beiden; ein kleiner, nicht wertvoller Bild- oder Tonträger in beiden; ein großer, wertvoller nur in der Lesart der Beispiele; ein großer, nicht wertvoller in keiner; ein anderer kleiner Gegenstand in beiden. -/
theorem erlag259_lesarten :
    erlag259 .beispieleGenuegen .nein .musikinstrument = .besteht ∧
    erlag259 .kleinErforderlich .nein .musikinstrument = .nichtGeregelt ∧
    erlag259 .beispieleGenuegen .ja .buch = .besteht ∧ erlag259 .kleinErforderlich .ja .buch = .besteht ∧
    erlag259 .beispieleGenuegen .ja (.bildTontraeger .nein) = .besteht ∧
    erlag259 .kleinErforderlich .ja (.bildTontraeger .nein) = .besteht ∧
    erlag259 .beispieleGenuegen .nein (.bildTontraeger .ja) = .besteht ∧
    erlag259 .kleinErforderlich .nein (.bildTontraeger .ja) = .nichtGeregelt ∧
    erlag259 .beispieleGenuegen .nein (.bildTontraeger .nein) = .nichtGeregelt ∧
    erlag259 .beispieleGenuegen .offen (.bildTontraeger .nein) = .offen ∧
    erlag259 .beispieleGenuegen .ja .anderer = .besteht ∧ erlag259 .kleinErforderlich .offen .anderer = .offen := by decide

/-- **§ 259 Abs 1a (für alle Lesarten und Gegenstände):** Ein kleiner Gegenstand eignet sich in jeder Lesart, auch ein nicht wertvoller Bild- oder Tonträger (‚wertvoll‘ beschreibt nur das Beispiel). -/
theorem erlag259_klein (l : Lesart259) (g : Gegenstand259) :
    erlag259 l .ja g = .besteht := by
  cases l <;> cases g
  all_goals (try (rename_i w; cases w))
  all_goals decide

/-- **§ 259 Abs 1a (für alle Lesarten, Wertungen und Gegenstände):** Abs 1a schließt die Eignung nie aus (kein Umkehrschluss aus ‚kleine Gegenstände‘). -/
theorem erlag259_nie_ausgeschlossen (l : Lesart259) (k : Wertung) (g : Gegenstand259) :
    erlag259 l k g ≠ .ausgeschlossen := by
  cases l <;> cases k <;> cases g
  all_goals (try (rename_i w; cases w))
  all_goals decide

/-- **§ 259 Abs 2 Satz 2 mit § 65 (für alle Sichten und Wertungen):** Gegen die Bewilligung der Verwahrung ist der Rekurs stets ausgeschlossen (so auch OGH RS0003699). -/
theorem rekurs259_ausgeschlossen (s : Sicht5b) (b r : Wertung) :
    rekurs259 s true b r = .ausgeschlossen := by
  cases s <;> cases b <;> cases r <;> decide

/-- **§ 259 Abs 2 Satz 2 mit § 65 (Beispiele):** Gegen die Abweisung des Verwahrungsantrags schließt § 259 den Rekurs nicht aus: bei Beschwer und Rechtsschutzinteresse zulässig, nach der Rechtsprechung ohne Beschwer nicht. -/
theorem rekurs259_beispiele :
    rekurs259 .wortlaut false .ja .ja = .besteht ∧ rekurs259 .rechtsprechung false .ja .ja = .besteht ∧
    rekurs259 .rechtsprechung false .nein .ja = .ausgeschlossen := by decide

/-- **§ 259 Abs 3 und 5 (Beispiele):** Erlagsgeeignet: Erlag, nicht Anstalt oder Verwahrer; nicht geeignet: Anstalt oder Verwahrer. Auktionshalle nur, wenn nicht nach § 274 Abs 3 ausgeschlossen und vom Leiter bejaht. Der Verwahrer ist Sequester. Bei der Vornahme beantragter Erlag, Anstalt oder Auktionshalle ohne Beschluss; Verwahrer nicht. -/
theorem art259_beispiele :
    art259 .ja .nein false .erlag = .besteht ∧ art259 .ja .nein false .anstalt = .ausgeschlossen ∧
    art259 .nein .nein false .anstalt = .besteht ∧ art259 .nein .nein false .verwahrer = .besteht ∧
    art259 .offen .nein false .verwahrer = .offen ∧ art259 .nein .nein false .erlag = .nichtGeregelt ∧
    art259 .ja .ja true .auktionshalle = .ausgeschlossen ∧ art259 .ja .nein true .auktionshalle = .besteht ∧
    art259 .ja .nein false .auktionshalle = .nichtGeregelt ∧ art259 .ja .offen true .auktionshalle = .offen ∧
    bezeichnung259 .verwahrer = .sequester ∧ bezeichnung259 .erlag = .nichtErfasst ∧
    ohneBeschluss259 .beiVornahme .auktionshalle = .besteht ∧ ohneBeschluss259 .beiVornahme .erlag = .besteht ∧
    ohneBeschluss259 .beiVornahme .verwahrer = .nichtGeregelt ∧ ohneBeschluss259 .spaeter .anstalt = .nichtGeregelt ∧
    verbindung259 .mitPfaendungsantrag = .besteht ∧ verbindung259 .spaeter = .nichtGeregelt ∧
    ersichtlich259 true = .besteht ∧ ersichtlich259 false = .nichtGeregelt := by decide

/-- **§ 259 Abs 3 Satz 2 und 3 (Grenzen):** Erlös gleich der Forderung: Gläubiger als Verwahrer ohne Zustimmung; ein Cent mehr: nur mit Zustimmung des Verpflichteten. Andere Art: nichts. Forderung null: unmöglich. -/
theorem glaeubigerVerwahrer259_grenzen :
    glaeubigerVerwahrer259 .verwahrer 100000 100000 false = some .besteht ∧
    glaeubigerVerwahrer259 .verwahrer 100001 100000 false = some .ausgeschlossen ∧
    glaeubigerVerwahrer259 .verwahrer 100001 100000 true = some .besteht ∧
    glaeubigerVerwahrer259 .anstalt 100001 100000 false = some .nichtGeregelt ∧
    glaeubigerVerwahrer259 .verwahrer 100 0 true = none := by decide

/-- **§ 259 Abs 4 (Beispiele):** Ein Gläubiger trägt alle Kosten; zwei Gläubiger mit 3 000 und 1 000 Euro tragen 750 und 250 Euro von 1 000 Euro; 750,01 Euro sind falsch, bei 100 Euro Kosten und Forderungen 2 und 1 Cent ist ein Drittelcent offen. Forderung null: unmöglich. -/
theorem kostenanteil259_beispiele :
    kostenanteil259 100000 500 500 100000 = some .ja ∧
    kostenanteil259 100000 300000 400000 75000 = some .ja ∧
    kostenanteil259 100000 300000 400000 75001 = some .nein ∧
    kostenanteil259 10000 1 3 3333 = some .offen ∧
    kostenanteil259 100000 0 400000 0 = none := by decide

/-- **§ 260 (Lesarten):** Bestellt das Vollstreckungsorgan. Hat der Verpflichtete nicht zugestimmt, ist er in beiden Lesarten zu verständigen; der zustimmende Gläubiger nur in der Lesart ‚alle‘. Haben alle zugestimmt, keine Verständigung. Antrag auf einen anderen Verwahrer mit geeigneten Gründen. -/
theorem verwahrer260_lesarten :
    bestellung260 .vollstreckungsorgan = .besteht ∧ bestellung260 .anderes = .nichtGeregelt ∧
    verstaendigung260 .alle false false = .besteht ∧ verstaendigung260 .nurFehlende false false = .besteht ∧
    verstaendigung260 .alle false true = .besteht ∧ verstaendigung260 .nurFehlende false true = .nichtGeregelt ∧
    verstaendigung260 .alle true true = .nichtGeregelt ∧
    andererVerwahrer260 true .ja = .besteht ∧ andererVerwahrer260 true .offen = .offen ∧
    andererVerwahrer260 false .ja = .nichtGeregelt := by decide

/-- **§ 261 Abs 1, 2, 4 und 5 (Beispiele):** Ein Gläubiger ohne Zweifel: abliefern; mit Zweifel erst Weisung, dann abliefern. Zwei Gläubiger: erlegen, nicht abliefern. Aufschiebungsgrund behauptet: erlegen, Ablieferung ausgeschlossen. Kein Gläubiger: unmöglich. -/
theorem weg261_beispiele :
    weg261 1 false .nein false .ablieferung = some .besteht ∧ weg261 1 false .nein false .erlag = some .nichtGeregelt ∧
    weg261 1 false .ja false .ablieferung = some .ausgeschlossen ∧ weg261 1 false .ja false .weisung = some .besteht ∧
    weg261 1 false .ja true .ablieferung = some .besteht ∧ weg261 1 false .offen false .ablieferung = some .offen ∧
    weg261 2 false .nein false .erlag = some .besteht ∧ weg261 2 false .nein false .ablieferung = some .nichtGeregelt ∧
    weg261 2 false .ja false .weisung = some .nichtGeregelt ∧
    weg261 1 true .nein false .erlag = some .besteht ∧ weg261 1 true .nein false .ablieferung = some .ausgeschlossen ∧
    weg261 1 false .nein false .verwahrung = some .besteht ∧ weg261 0 false .nein false .verwahrung = none := by decide

/-- **§ 261 Abs 1 Satz 2 (Sichten), Spannung (OGH RS0003723, RS0130165):** Ein Gläubiger, abgeliefert: Zahlung. Ein Gläubiger, erlegt: nach dem Wortlaut Zahlung, nach der Rechtsprechung nicht (zusammen `offen`). Mehrere Gläubiger: nach dem Wortlaut nichts, nach der Rechtsprechung keine Zahlung (zusammen `offen`). Kein Gläubiger: unmöglich. -/
theorem zahlung261_sichten :
    zahlung261 1 true = some .besteht ∧ zahlung261 1 false = some .offen ∧
    zahlungNach261 .rechtsprechung 1 false = some .ausgeschlossen ∧
    zahlung261 2 false = some .offen ∧ zahlungNach261 .wortlaut 2 true = some .nichtGeregelt ∧
    zahlung261 0 true = none := by decide

/-- **§ 261 Abs 3 (Beispiel):** Drei Münzen, Kurs am Pfändungstag 1,50 Euro, an anderen Tagen 2 Euro: Wert 4,50 Euro. -/
theorem wert261_beispiel :
    wert261 3 (fun d => if d = kt 2026 3 2 then 150 else 200) (kt 2026 3 2) = 450 := by decide

/-- **§ 261 Abs 3 (für alle Mengen, Kurse und Tage):** Der Wert hängt nur vom Kurs des Pfändungstages ab: stimmen zwei Kursreihen an diesem Tag überein, ist der Wert gleich. -/
theorem wert261_pfaendungstag (m : Nat) (k1 k2 : KalenderTag → Nat) (p : KalenderTag) (h : k1 p = k2 p) :
    wert261 m k1 p = wert261 m k2 p := by
  simp [wert261, h]

/-- **§ 261 Abs 4 Satz 1 (Beispiele):** Mehrere Gläubiger: abgesondert, wenn es der Fall erfordert, sonst zugleich; offen bleibt offen. Ein Gläubiger: nichts. Kein Gläubiger: unmöglich. -/
theorem verteilung261_beispiele :
    verteilung261 2 .ja .abgesondert = some .besteht ∧ verteilung261 2 .ja .zugleich = some .nichtGeregelt ∧
    verteilung261 2 .nein .zugleich = some .besteht ∧ verteilung261 2 .offen .zugleich = some .offen ∧
    verteilung261 1 .ja .abgesondert = some .nichtGeregelt ∧ verteilung261 1 .nein .zugleich = some .nichtGeregelt ∧
    verteilung261 0 .ja .zugleich = none := by decide

/-- **§ 261 Abs 5, Fristende auf einem Feiertag:** Pfändung am Montag, 30. 11. 2026, Aufschiebungsgrund behauptet: die acht Tage enden am Feiertag 8. 12. oder am 9. 12. Ausfolgung am 8. 12. ausgeschlossen, am 9. 12. `offen`, am 10. 12. nicht mehr durch Abs 5 gesperrt. Ohne Behauptung keine Sperre; ein Tag vor der Pfändung ist unmöglich. Hinweis auf die Frist nur nach der Behauptung. -/
theorem ausfolgung261_feiertag :
    ausfolgung261 (argKalender .offen) true (kt 2026 11 30) (kt 2026 11 30) = some .ausgeschlossen ∧
    ausfolgung261 (argKalender .offen) true (kt 2026 11 30) (kt 2026 12 8) = some .ausgeschlossen ∧
    ausfolgung261 (argKalender .offen) true (kt 2026 11 30) (kt 2026 12 9) = some .offen ∧
    ausfolgung261 (argKalender .offen) true (kt 2026 11 30) (kt 2026 12 10) = some .nichtGeregelt ∧
    ausfolgung261 (argKalender .offen) false (kt 2026 11 30) (kt 2026 12 1) = some .nichtGeregelt ∧
    ausfolgung261 (argKalender .offen) true (kt 2026 11 30) (kt 2026 11 29) = none ∧
    hinweis261 true = .besteht ∧ hinweis261 false = .nichtGeregelt := by
  decide +kernel

/-- **§ 261 Abs 5 (Grenze ohne freien Tag):** Pfändung am Montag, 2. 3. 2026: am Dienstag, 10. 3., noch gesperrt, am 11. 3. nicht mehr. -/
theorem ausfolgung261_grenze :
    ausfolgung261 (argKalender .offen) true (kt 2026 3 2) (kt 2026 3 10) = some .ausgeschlossen ∧
    ausfolgung261 (argKalender .offen) true (kt 2026 3 2) (kt 2026 3 11) = some .nichtGeregelt := by
  decide +kernel

/-- **§ 262 (Beispiele), Spannung (OGH RS0003630, RS0000801):** Gewahrsame des Gläubigers oder bereiten Dritten: die Vorschriften gelten. Nicht bereiter Dritter: nach dem Wortlaut nichts, nach der Rechtsprechung nicht zu pfänden (zusammen `offen`). Verpflichteter: § 262 sagt nichts (§ 253 unmittelbar). Ein dennoch beschriebenes Pfandstück beim nicht bereiten Dritten trägt nach der Rechtsprechung ein Pfandrecht (OGH RS0010324), nach dem Wortlaut nicht (zusammen `offen`). -/
theorem vorschriften262_beispiele :
    vorschriften262 .glaeubiger = .besteht ∧ vorschriften262 .dritterBereit = .besteht ∧
    vorschriften262 .verpflichteter = .nichtGeregelt ∧ vorschriften262 .dritterNichtBereit = .offen ∧
    vorschriftenNach262 .rechtsprechung .dritterNichtBereit = .ausgeschlossen ∧
    pfandrecht262 .dritterBereit true .ausreichend = .besteht ∧
    pfandrecht262 .dritterNichtBereit true .ausreichend = .offen ∧
    pfandrechtNach262 .rechtsprechung .dritterNichtBereit true .ausreichend = .besteht ∧
    pfandrecht262 .glaeubiger false .ausreichend = .nichtGeregelt := by decide

/-- **§ 262 mit § 253 (für alle Sichten und Beschreibungen):** Beim Gläubiger und beim bereiten Dritten rechnet das Pfandrecht wie bei Gewahrsame des Verpflichteten. -/
theorem pfandrecht262_wie_253 (s : Sicht5b) (v : Bool) (b : Beschreibung253) :
    pfandrechtNach262 s .glaeubiger v b = Pfaendung253.pfandrechtNach256 s true v b ∧
    pfandrechtNach262 s .dritterBereit v b = Pfaendung253.pfandrechtNach256 s true v b := by
  exact ⟨rfl, rfl⟩

/-- **§ 263 (Grenzen und Lesarten):** Forderung 1 000 Euro, Sache 800 Euro: Einschränkung für 800 Euro; ohne Gewahrsame und Pfandrecht oder bei wertloser Sache legt Satz 1 keinen Betrag fest. Andere Forderung 200 Euro: Sache 1 200 Euro deckt beide zusammen (stattgeben nicht ausgeschlossen), 1 199,99 Euro nicht (zusammen ausgeschlossen, je einzeln nicht); 199,99 Euro decken die andere auch einzeln nicht. Ohne andere Forderung sagt Satz 2 nichts; Forderung null unmöglich. -/
theorem einschraenkung263_grenzen :
    umfang263 true 80000 100000 = some 80000 ∧ umfang263 true 150000 100000 = some 100000 ∧
    umfang263 false 150000 100000 = none ∧ umfang263 true 0 100000 = none ∧ umfang263 true 1 0 = none ∧
    stattgabe263 .zusammen 120000 100000 (some 20000) = some .nichtGeregelt ∧
    stattgabe263 .zusammen 119999 100000 (some 20000) = some .ausgeschlossen ∧
    stattgabe263 .jeEinzeln 119999 100000 (some 20000) = some .nichtGeregelt ∧
    stattgabe263 .jeEinzeln 19999 100000 (some 20000) = some .ausgeschlossen ∧
    stattgabe263 .jeEinzeln 20000 100000 (some 20000) = some .nichtGeregelt ∧
    stattgabe263 .zusammen 0 100000 none = some .nichtGeregelt ∧
    stattgabe263 .zusammen 1 0 none = none ∧ stattgabe263 .zusammen 1 1 (some 0) = none := by decide

/-- **§ 263 Satz 2 (für alle Lesarten und Beträge):** Was die Lesart ‚zusammen‘ zulässt, lässt auch die Lesart ‚je einzeln‘ zu. -/
theorem stattgabe263_zusammen_strenger (w f a : Nat) :
    stattgabe263 .zusammen w f (some a) = some .nichtGeregelt → stattgabe263 .jeEinzeln w f (some a) = some .nichtGeregelt := by
  intro h
  by_cases hf : f = 0
  · simp [stattgabe263, hf] at h
  · match a with
    | 0 => simp [stattgabe263, hf] at h
    | b + 1 =>
      have hz : f + (b + 1) ≤ w := by
        by_cases hc : f + (b + 1) ≤ w
        · exact hc
        · simp [stattgabe263, hf, hc, notwendigeBedingung] at h
      have he : b + 1 ≤ w := by omega
      simp only [stattgabe263, hf, ite_false]
      simp [he, notwendigeBedingung]

end AustrianLawLean.EO.Verwahrung258
