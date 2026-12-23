import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ABGB.Erwachsenenschutz
import AustrianLawLean.AussStrG.Geltung

/-!
# Gutachten, Verhandlung, Entscheidung und Beschwerde im Bestellungsverfahren (§§ 120a bis 127 AußStrG)

Wann ein Sachverständiger beigezogen wird, wie die mündliche Verhandlung läuft, wie das Verfahren endet (Einstellung oder Bestellungsbeschluss), wer die Kosten trägt, wann die Bestellung wirkt, wer
verständigt wird und was nahe Angehörige anfechten können. **Ab wann:** seit 1. Juli 2018 (§ 207m Abs 1), § 120a Satz 5 und § 121 Abs 6 (Videoverhandlung) seit 14. Juli 2023 (§ 207q), § 126 Abs 2 Satz 1
seit 1. August 2018 (§ 207o), § 126 Abs 2 Satz 2 seit 1. Juli 2018; für frühere Tage ‚none‘. Die Höchstfrist beim Beschluss rechnet `hoechstfristBeimBeschluss123` (§ 246 Abs 1 Z 6 ABGB in der am Beschlusstag geltenden Fassung; das Ende schon eingerichteter Vertretungen: `ABGB.Erwachsenenschutz.hoechstfrist`); der Rekurs im Übrigen in `AussStrG.Rekurs`.

Die Höchstfrist: § 246 Abs 1 Z 6 ABGB, heute „mit dem Ablauf von fünf Jahren nach Beschlussfassung erster Instanz über die Bestellung“ (`NOR40279769` für das Übergangsrecht § 1503 Abs 27), am 10. Jänner 2024 „mit dem Ablauf von drei Jahren nach Beschlussfassung erster Instanz über die Bestellung“ (`NOR40193052`); so OGH 9 Ob 122/25v und 6 Ob 198/25y (Festsetzung »im Rahmen der anzuwendenden gesetzlichen Höchstfrist«).

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 120a (`NOR40254142`), § 121 (`NOR40254143`), § 122 (`NOR40192614`), § 123 (`NOR40192615`), § 124 (`NOR40192616`), § 125 (`NOR40192617`), § 126 (`NOR40204942`), § 127 (`NOR40192619`).

Zitate:
* **§ 120a AußStrG:**
  * § 120a Satz 1: „Das Gericht hat einen Sachverständigen zu bestellen, wenn es dies für erforderlich hält oder die betroffene Person dies beantragt.“
  * § 120a Satz 2: „Der Sachverständige hat ein schriftliches Gutachten zu erstatten.“
  * § 120a Satz 3: „Das Gericht hat das Gutachten der betroffenen Person und ihrem Rechtsbeistand (§ 119) zu übermitteln.“
  * § 120a Satz 4: „Findet eine mündliche Verhandlung statt, so hat die Übermittlung rechtzeitig vor dieser zu erfolgen.“
  * § 120a Satz 5: „§ 31 Abs. 6 ist unter der Voraussetzung anzuwenden, dass die betroffene Person die Erörterung des Gutachtens unter Verwendung technischer Kommunikationsmittel begreifen kann.“
* **§ 121 AußStrG:**
  * § 121 Abs 1: „Über die Bestellung eines gerichtlichen Erwachsenenvertreters hat das Gericht mündlich zu verhandeln, wenn dies das Gericht für erforderlich hält oder die betroffene Person dies beantragt.“
  * § 121 Abs 2: „Zur mündlichen Verhandlung sind die betroffene Person, ihr Rechtsbeistand (§ 119), ihr einstweiliger Erwachsenenvertreter sowie die Person, die zum Erwachsenenvertreter bestellt werden soll, zu laden.“
  * § 121 Abs 3 Satz 1: „Ist das Erscheinen der betroffenen Person vor Gericht unmöglich, untunlich oder ihrem Wohl abträglich, so hat das Gericht die mündliche Verhandlung an dem Ort durchzuführen, an dem sich die betroffene Person befindet.“
  * § 121 Abs 3 Satz 2: „Gelingt dies nicht oder gefährdet die Teilnahme an der Verhandlung das Wohl der betroffenen Person, so kann das Gericht auch ohne sie verhandeln.“
  * § 121 Abs 4 Satz 1: „Bei der mündlichen Verhandlung sind die für die Feststellung des Sachverhalts erforderlichen Beweise aufzunehmen.“
  * § 121 Abs 4 Satz 2: „Wenn dies die betroffene Person beantragt oder das Gericht für erforderlich hält, haben ein Mitarbeiter des Erwachsenenschutzvereins die Abklärung und der Sachverständige das Gutachten in der mündlichen Verhandlung vorzutragen.“
  * § 121 Abs 4 Satz 3: „Bei entsprechenden Hinweisen kann auch ein informierter Mitarbeiter des Trägers der Sozial- oder Behindertenhilfe beigezogen werden.“
  * § 121 Abs 5: „Sofern eine rechtsunkundige Person zum gerichtlichen Erwachsenenvertreter bestellt werden soll, ist sie über die Grundzüge der Erwachsenenvertretung zu informieren.“
  * § 121 Abs 6 Satz 1: „Das Gericht kann die mündliche Verhandlung unter Verwendung geeigneter technischer Kommunikationsmittel zur Wort- und Bildübertragung durchführen, auf diese Weise Beweise in der mündlichen Verhandlung oder außerhalb dieser aufnehmen und sonst der Verhandlung beizuziehende Personen teilnehmen lassen, wenn die Gesundheit einer am Verfahren beteiligten Person durch ihre persönliche Teilnahme aufgrund einer allgemein vorherrschenden Krisensituation ernstlich gefährdet wäre und die Gefährdung nicht anders abgewendet werden kann.“
  * § 121 Abs 6 Satz 2: „§ 18 Abs. 2 ist nicht anzuwenden.“
* **§ 122 AußStrG:**
  * § 122 Abs 1: „Gelangt das Gericht zum Ergebnis, dass ein gerichtlicher Erwachsenenvertreter nicht zu bestellen ist, so hat es das Verfahren in jeder Lage einzustellen.“
  * § 122 Abs 2 Satz 1: „Ein Beschluss über die Einstellung ist nur dann zu fassen, wenn“
  * § 122 Abs 2 Z 1: „die betroffene Person von der Anregung (§ 117) oder dem Verfahren bereits Kenntnis erlangt hat oder“
  * § 122 Abs 2 Z 2: „ein Gericht oder eine Behörde die Verfahrenseinleitung angeregt hat.“
  * § 122 Abs 3 Satz 1: „Im Beschluss über die Einstellung oder mit gesondertem Beschluss kann das Gericht auch aussprechen, dass die Voraussetzungen für die Errichtung einer Vorsorgevollmacht, für die Eintragung des Eintritts des Vorsorgefalls oder für die Eintragung einer gewählten oder gesetzlichen Erwachsenenvertretung im Österreichischen Zentralen Vertretungsverzeichnis vorliegen.“
  * § 122 Abs 3 Satz 2: „Gegebenenfalls kann es auch die Beendigung einer Vorsorgevollmacht oder einer gesetzlichen oder gewählten Erwachsenenvertretung anordnen.“
  * § 122 Abs 4: „Gerichte oder Behörden, die die Einleitung des Verfahrens angeregt haben, sowie der Erwachsenenschutzverein, der die Abklärung vorgenommen hat, sind von der Einstellung zu verständigen; dabei ist der Schutz des Privat- oder Familienlebens der betroffenen Person zu gewährleisten.“
* **§ 123 AußStrG:**
  * § 123 Abs 1 Satz 1: „Der Beschluss über die Bestellung des gerichtlichen Erwachsenenvertreters hat zu enthalten:“
  * § 123 Abs 1 Z 1: „den Ausspruch, dass für die betroffene Person ein gerichtlicher Erwachsenenvertreter bestellt wird;“
  * § 123 Abs 1 Z 2: „die Umschreibung der Angelegenheiten, die der Erwachsenenvertreter zu besorgen hat;“
  * § 123 Abs 1 Z 3: „die Bezeichnung der Person des Erwachsenenvertreters;“
  * § 123 Abs 1 Z 4: „den konkreten Zeitpunkt, in dem die Erwachsenenvertretung endet, wenn nicht zuvor ein Erneuerungsverfahren eingeleitet wird (§ 128) und“
  * § 123 Abs 1 Z 5: „den Ausspruch über die Kosten.“
  * § 123 Abs 2 Satz 1: „Im Beschluss über die Bestellung eines gerichtlichen Erwachsenenvertreters oder mit gesondertem Beschluss kann das Gericht auch einen Genehmigungsvorbehalt (§ 242 Abs. 2 ABGB) und die Beendigung einer Vorsorgevollmacht oder einer gesetzlichen oder gewählten Erwachsenvertretung anordnen.“
  * § 123 Abs 2 Satz 2: „Gegebenenfalls kann es auch aussprechen, dass für nicht von der gerichtlichen Erwachsenenvertretung umfasste Angelegenheiten die Voraussetzungen für die Errichtung einer Vorsorgevollmacht, für die Eintragung des Eintritts des Vorsorgefalls oder für die Eintragung einer gewählten oder gesetzlichen Erwachsenenvertretung im Österreichischen Zentralen Vertretungsverzeichnis vorliegen.“
  * § 123 Abs 3: „Der Beschluss über die Bestellung eines gerichtlichen Erwachsenenvertreters ist für die betroffene Person möglichst verständlich zu begründen.“
* **§ 124 AußStrG:**
  * § 124 Satz 1: „Bei Bestellung eines gerichtlichen Erwachsenenvertreters sind die dem Bund erwachsenen Kosten der betroffenen Person aufzuerlegen, soweit dadurch nicht ihr notwendiger Unterhalt oder der ihrer Familie, für die sie zu sorgen hat, gefährdet wird.“
  * § 124 Satz 2: „Im Übrigen hat der Bund die Kosten endgültig zu tragen.“
* **§ 125 AußStrG:**
  * § 125: „Dem Beschluss, mit dem der gerichtliche Erwachsenenvertreter bestellt wird (§ 123 Abs. 1), kann keine vorläufige Wirksamkeit zuerkannt werden.“
* **§ 126 AußStrG:**
  * § 126 Abs 1 Satz 1: „Von der Bestellung des gerichtlichen Erwachsenenvertreters sind auf geeignete Weise diejenigen Personen und Stellen zu verständigen, die nach den aktenkundigen Ergebnissen des Verfahrens, insbesondere nach den Angaben des Erwachsenenvertreters, ein begründetes Interesse daran haben.“
  * § 126 Abs 1 Satz 2: „Von der Beendigung einer Vorsorgevollmacht oder einer gesetzlichen oder gewählten Erwachsenvertretung ist der von der Beendigung betroffene Vertreter zu verständigen.“
  * § 126 Abs 2 Satz 1: „Das Gericht hat zu veranlassen, dass die Anordnung eines Genehmigungsvorbehalts in die öffentlichen Bücher und Register eingetragen wird, wenn der Genehmigungsvorbehalt die in dem betreffenden Buch oder Register eingetragenen Rechte umfasst.“
  * § 126 Abs 2 Satz 2: „Darüber hinaus hat es die Bestellung des gerichtlichen Erwachsenenvertreters im Österreichischen Zentralen Vertretungsverzeichnis einzutragen.“
* **§ 127 AußStrG:**
  * § 127 Abs 1: „Von der Einleitung des Verfahrens über die Bestellung eines gerichtlichen Erwachsenenvertreters sind der Ehegatte, eingetragene Partner oder Lebensgefährte, die Eltern und volljährigen Kinder der betroffenen Person sowie die in einer Erwachsenenvertreter-Verfügung bezeichnete Person (§ 244 Abs. 1 ABGB) zu verständigen, soweit die betroffene Person nichts anderes verfügt hat oder zu erkennen gibt, dass sie eine solche Verständigung nicht will.“
  * § 127 Abs 2: „Ergibt sich unter solchen Angehörigen im Rahmen der Abklärung durch den Erwachsenenschutzverein kein Einvernehmen über die Person des zu bestellenden Erwachsenenvertreters, so hat das Gericht diese Angehörigen zu hören.“
  * § 127 Abs 3: „Einem Angehörigen im Sinn des Abs. 1, dessen Verständigung die betroffene Person nicht abgelehnt hat, steht gegen den Beschluss über die Bestellung eines gerichtlichen Erwachsenenvertreters im Hinblick auf die Person des gerichtlichen Erwachsenenvertreters der Rekurs zu.“
  * § 127 Abs 4: „Kann die Abgabestelle eines Angehörigen im Sinn des Abs. 1 nicht mit geringfügigem Aufwand ermittelt werden oder ist er zu einer Äußerung nicht nur vorübergehend unfähig, so ist dieser Angehörige wie eine nicht aktenkundige Partei zu behandeln und von einer Verständigung desselben abzusehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz, mit Text, alle Treffer geholt: § 120a: 1, § 121: 12, § 122: 91, § 123: 12, § 124: 0, § 125: 80, § 126: 84, § 127: 57 (die Zahlen zu §§ 122, 125 und 126 enthalten viele Entscheidungen zu
anderen Bestimmungen gleicher Nummer und früherer Rechtslage). VwGH nicht abgefragt; VfGH abgefragt (Rechtssätze je Norm, 23. Dezember 2026): keine Aufhebung. Zu § 122 B512/05 (27. 9. 2005, Verfahrenshilfe). Zu § 127: G206/2017 (21. 9. 2017, Antrag zurückgewiesen) und G38/2026 (16. 6. 2026, `ECLI:AT:VFGH:2026:G38.2026`): »Ablehnung eines Parteiantrags auf Aufhebung von Bestimmungen des ABGB und AußStrG betreffend die Erwachsenenvertretung«.
* § 120a, OGH **RS0132754** (`ECLI:AT:OGH0002:2019:RS0132754`, 7Ob68/19d; 9Ob6/23g; 2023-04-27): »Nach § 120a AußStrG idF 2. ErwSchG ist ein Sachverständigengutachten im Bestellungsverfahren nicht mehr unbedingte Voraussetzung für die Bestellung eines Erwachsenenvertreters. Allein aus der Verwendung eines Aktengutachtens kann daher die Mangelhaftigkeit der Bestellung eines Erwachsenenvertreters nicht abgeleitet werden, insbesondere wenn sich der Betroffene der Befundaufnahme entzieht.« Einordnung: gelesen: ein Sachverständigengutachten ist nicht mehr unbedingte Voraussetzung der Bestellung; aus einem Aktengutachten allein folgt keine Mangelhaftigkeit, besonders wenn sich die betroffene Person der Befundaufnahme entzieht.
* § 122, OGH **RS0130296** (`ECLI:AT:OGH0002:2015:RS0130296`, 6Ob157/15d; 1Ob104/17a; 2019-02-26): »Die Bestellung des Sachwalters wird erst mit Rechtskraft des Bestellungsbeschlusses wirksam. Das Verfahren kann daher bis zu diesem Zeitpunkt gem § 122 Abs 1 AußStrG eingestellt werden; erst danach läge eine „Beendigung“ iSd § 128 Abs 1 AußStrG vor.« Einordnung: im Modell berücksichtigt in `einstellungOderBestellung`: die Bestellung wird erst mit Rechtskraft wirksam, bis dahin kann eingestellt werden, erst danach käme eine Beendigung nach § 128 in Betracht (Abgrenzung im Kopf von `ErwachsenenvertretungAenderung`).
* § 122, OGH **RS0130297** (`ECLI:AT:OGH0002:2015:RS0130297`, 6Ob157/15d; 7Ob62/16t; 2018-08-23): »Das Verfahren über die Bestellung eines Sachwalters ist in jeder Lage einzustellen, wenn das Gericht zu dem Ergebnis gelangt, dass ein Sachwalter nicht zu bestellen ist. Dabei besteht zum einen keine Verpflichtung des Gerichts, einen bestimmten Verfahrensabschnitt abzuwarten, zum anderen hat auch noch der Oberste Gerichtshof eine Einstellung auszusprechen, wenn er mit der erforderlichen Sicherheit zu dem Ergebnis gelangt, dass die Voraussetzungen für eine Sachwalterbestellung nicht vorliegen.« Einordnung: gelesen: ist kein Vertreter zu bestellen, ist in jeder Lage des Verfahrens einzustellen, ohne einen bestimmten Abschnitt abzuwarten, auch noch durch den OGH.
* § 122, OGH **RS0115849** (`ECLI:AT:OGH0002:2001:RS0115849`, 7Ob228/01g; 1Ob9/02h; 2009-01-28): »Dritte Personen, insbesondere auch nahe Verwandte des Betroffenen, sind zur Erhebung eines Rechtsmittels gegen den Beschluss auf Einstellung des Verfahrens zur Prüfung der Notwendigkeit der Bestellung eines Sachwalters (§ 243 AußStrG) nicht legitimiert (vergleiche hinsichtlich des nicht rechtswirksam bestellten Sachwalters RIS-Justiz RS0006603, im Gegensatz zum einstweiligen Sachwalter RIS-Justiz RS0008543).« Einordnung: im Modell berücksichtigt in `rekursAngehoerige127`: gegen die Einstellung kein Rechtsmittel Dritter.
* § 123, OGH **RS0143716** (`ECLI:AT:OGH0002:2026:RS0143716`, 6Ob198/25y; 7Ob214/25h; 2026-05-27): »Aus der Höchstfrist der gerichtlichen Erwachsenenvertretung gemäß § 246 Abs 1 Z 6 ABGB folgt, dass der im Spruch eines gerichtlichen Beschlusses angegebene konkrete Zeitpunkt, in dem die gerichtliche Erwachsenenvertretung endet, kein bloß "deklarativer" Beschlussbestandteil sein kann. Vielmehr legt das Gericht damit konstitutiv die konkrete (weitere) Dauer der gerichtlichen Erwachsenenvertretung (im Rahmen der anzuwendenden gesetzlichen Höchstfrist) fest.« Einordnung: gelesen: der im Beschluss genannte Endtag legt die Dauer im Rahmen der anzuwendenden Höchstfrist konstitutiv fest; dass das Modell als anzuwendende die am Tag des Beschlusses geltende nimmt (`hoechstfristBeimBeschluss123`), ist eine Lesart.
* § 123, OGH **RS0143703** (`ECLI:AT:OGH0002:2026:RS0143703`, 9Ob122/25v; 2026-01-27): »Der Betroffene kann die Festlegung des konkreten Zeitpunkts, in dem die gerichtliche Erwachsenenvertretung endet, mit einem Rekurs anfechten.« Einordnung: im Modell berücksichtigt in `befristungAnfechtbar`: die betroffene Person kann die Festlegung anfechten.
* § 123, OGH **RS0143717** (`ECLI:AT:OGH0002:2026:RS0143717`, 6Ob198/25y; 7Ob214/25h; 2026-05-27): »Eine Verlängerung einer aufrechten gerichtlichen Erwachsenenvertretung nach § 246 Abs 1 Z 6 ABGB idF BudgetbegleitG 2025, BGBl I 2025/25, und § 1503 Abs 27 ABGB um zwei Jahre ohne Durchführung eines Erneuerungsverfahrens ist nicht zulässig.« Einordnung: gelesen: eine aufrechte Vertretung kann nach dem BudgetbegleitG 2025 nicht ohne Erneuerungsverfahren um zwei Jahre verlängert werden.
* § 127, OGH **RS0142766** (`ECLI:AT:OGH0002:2025:RS0142766`, 2Ob172/25w; 7Ob114/26d; 2026-08-18): »Die Rechtsmittellegitimation naher Angehöriger nach § 127 Abs 3 AußStrG beschränkt sich im Wesentlichen auf das Vorbringen, die Auswahl des gerichtlichen Erwachsenenvertreters sei nicht im Einklang mit § 274 ABGB erfolgt; dass überhaupt ein Erwachsenenvertreter bestellt oder mit welchem Wirkungsbereich dieser betraut wurde, kann von Angehörigen nicht (erfolgreich) angefochten werden.« Einordnung: im Modell berücksichtigt in `rekursAngehoerige127`: gegen die Bestellung dem Grunde nach kein Rekurs der Angehörigen.
* § 127, OGH **RS0133667** (`ECLI:AT:OGH0002:2021:RS0133667`, 4Ob78/21f; 7Ob79/24d; 2026-01-28): »Die Bestimmung des § 127 Abs 3 AußStrG, wonach den in Abs 1 genannten Angehörigen gegen den Beschluss über die Bestellung eines gerichtlichen Erwachsenenvertreters ein eingeschränktes Rekursrecht nur im Hinblick auf die Person des gerichtlichen Erwachsenenvertreters zukommt, bezieht sich nach ihrem klaren Wortlaut nur auf die Bestellung des endgültigen (gerichtlichen) Erwachsenenvertreters und ist bei der Bestellung eines Rechtsbeistands nach § 119 AußStrG oder eines einstweiligen Erwachsenenvertreters nach § 120 AußStrG nicht anzuwenden, zumal § 120 Abs 3 AußStrG nur die sinngemäße Anordnung der verfahrensrechtlichen Regeln der § 123 und § 126 AußStrG, nicht aber des § 127 AußStrG anordnet.« Einordnung: im Modell berücksichtigt: beim einstweiligen Erwachsenenvertreter kein Rekurs der Angehörigen.
* § 127, OGH **RS0135408** (`ECLI:AT:OGH0002:2025:RS0135408`, 4Ob52/25p; 2025-04-11): »Außerhalb der gesetzlichen Sonderregelung des § 127 Abs 3 AußStrG werden im Erwachsenenschutzverfahren ausschließlich die Interessen der betroffenen Person selbst geschützt.« Einordnung: gelesen: außerhalb des § 127 Abs 3 werden im Erwachsenenschutzverfahren nur die Interessen der betroffenen Person geschützt.
* § 127, OGH **RS0132952** (`ECLI:AT:OGH0002:2019:RS0132952`, 7Ob136/19d; 8Ob119/20p; 2026-10-01): »Die Rechtsmittellegitimation der Angehörigen „im Hinblick auf die Person des gerichtlichen Erwachsenenvertreters“ gilt nach § 127 Abs 3, § 128 Abs 1 AußStrG auch für den Fall, dass das Erstgericht einen Antrag auf Übertragung der gerichtlichen Erwachsenenvertretung abweist.« Einordnung: im Modell berücksichtigt: gegen die Abweisung der Übertragung rekursberechtigt.
* § 127, OGH **RS0124570** (`ECLI:AT:OGH0002:2008:RS0124570`, 2Ob173/08t; 8Ob83/09b; 2026-09-17): »Die Bestimmung des § 127 AußStrG 2005 gilt analog auch für die Befugnis zur Erhebung des Revisionsrekurses.« Einordnung: gelesen: die Regel gilt für den Revisionsrekurs sinngemäß.
* § 127, OGH **RS0120214** (`ECLI:AT:OGH0002:2005:RS0120214`, 6Ob201/05k; 6Ob284/05s; 2010-12-14): »§ 127 erster Satz AußStrG 2005 ist dahin auszulegen, dass - in Abkehr von der Rechtsprechung zu § 249 Abs 2 AußStrG (alt) - auch diejenige Person, die im angefochtenen Beschluss als (endgültiger) Sachwalter bestellt wurde, ungeachtet dessen, dass die Sachwalterbestellung noch nicht rechtskräftig ist, (auch) im Namen und Interesse des Betroffenen Rekurs gegen die Sachwalterbestellung erheben kann.« Einordnung: gelesen: die bestellte Person kann auch vor Rechtskraft im Namen und Interesse der betroffenen Person Rekurs gegen die Bestellung erheben.
* § 121: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RS0007939, RS0006531, RS0129734, RS0007936, RS0007940, RKR0000200, RS0124603, RS0007933, RS0108214, RS0007234, RS0007683, RS0007935.
* § 122: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RS0008542, RS0007926, RS0007993, RS0007987, RS0105494, RS0007676, RS0008012, RS0007986, RS0007938, RS0006398, RS0113461, RS0007932, RS0008526, RS0013480, RS0007909, RS0005936, RS0006007, RS0007940, RS0007277, RS0007972, RS0007965, RS0008000, RS0111824, RS0007956, RS0116137, RFE0000171, RS0007950, RS0007998, RS0008021, RS0007969, RS0008032, RS0117680, RS0006461, RS0008013, RS0013482, RS0008004, RS0008023, RS0007929, RS0006405, RS0013340, RS0105493, RS0008027, RS0007934, RS0007264, RS0099601, RS0007961, RS0007981, RS0006298, RS0006417, RS0007967, RS0007992, RS0007937, RS0099181, RS0007954, RS0007234, RS0008011, RS0008018, RS0006539, RS0099255, RS0007989, RS0007979, RS0008007, RS0099237, RS0008016, RS0007952, RS0007963, RS0085939, RS0008010, RS0007609, RS0007960, RS0008025, RS0007977, RS0086198, RS0007973, RS0007968, RS0007983, RS0008029, RS0008024, RS0006755, RS0086073, RS0099158, RS0007174, RS0007975, RS0007976, RS0007974, RS0008026, RS0007735, RS0008033, RS0008008.
* § 123: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RS0007942, RS0113804, RS0133034, RS0007613, RS0108238, RS0007941, RS0007943, RS0099284, RS0007944, RS0007945.
* § 125: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RS0124204, RS0120299, RS0006229, RS0012797, RS0007986, RS0006444, RS0008009, RS0008550, RS0008006, RS0007971, RS0006546, RS0007778, RS0007991, RS0007955, RS0005997, RS0007765, RS0111589, RS0007940, RS0007277, RS0007972, RS0007965, RS0037880, RS0007984, RS0006588, RS0007946, RS0007962, RS0006592, RS0007999, RS0007985, RS0007970, RS0007995, RS0007994, RS0119784, RS0006461, RS0119593, RS0013482, RS0108238, RS0118957, RS0118958, RS0007966, RS0007964, RS0110928, RS0007233, RS0006585, RS0007996, RS0007957, RS0111921, RS0008027, RS0006547, RS0007934, RS0007988, RS0007949, RS0006459, RS0008003, RS0102129, RS0007997, RS0037881, RS0007951, RS0007982, RS0007959, RS0099267, RS0007602, RS0007953, RS0007990, RS0007600, RS0007947, RS0007978, RS0006539, RS0008001, RS0008025, RS0007968, RS0007948, RS0007980, RS0008002, RS0006501, RS0008005, RS0007974, RS0007931, RS0006512, RS0007958.
* § 126: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RS0007778, RS0008090, RS0008022, RS0008059, RS0008092, RS0008064, RS0125190, RS0008085, RS0007946, RS0006505, RS0008020, RS0007956, RS0008042, RS0007999, RS0008046, RS0007995, RS0008017, RS0007994, RS0099264, RS0008071, RS0008066, RS0008035, RS0008039, RS0008074, RS0008079, RS0007613, RS0112207, RS0008063, RS0008061, RS0110928, RS0007233, RS0008086, RS0086005, RS0008082, RS0008100, RS0008050, RS0008062, RS0007934, RS0008030, RS0008015, RS0102130, RS0008036, RS0007997, RS0012159, RS0008107, RS0008102, RS0085948, RS0008078, RS0008081, RS0099361, RS0007953, RS0008106, RS0007990, RS0008037, RS0006473, RS0008105, RS0006539, RS0099314, RS0099341, RS0008031, RS0007941, RS0007894, RS0008014, RS0008058, RS0008028, RS0008054, RS0099284, RS0008034, RS0099194, RS0008094, RS0008025, RS0008103, RS0008019, RS0099159, RS0008096, RS0099153, RS0006091, RS0008056, RS0008053, RS0086000, RS0008038, RS0008076, RS0008060, RS0008101.
* § 127: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RS0124204, RS0006229, RS0125240, RS0008539, RS0126515, RS0006610, RS0129752, RS0124559, RS0048288, RS0124785, RS0008563, RS0007991, RS0130298, RS0006448, RS0007765, RS0006612, RS0008543, RS0008536, RS0124293, RS0006540, RS0007137, RS0122777, RS0124571, RS0115849, RS0124203, RS0008044, RS0008057, RS0115857, RS0006603, RS0105352, RS0008055, RS0004905, RS0057157, RS0057166, RS0057162, RS0008045, RS0008051, RS0007774, RS0007506, RS0008043, RS0007759, RS0086128, RS0006564, RS0008040, RS0006742, RS0008041, RS0007923, RS0008047, RS0008048, RS0008049, RS0006542.

## Befunde

* **Einen Sachverständigen muss das Gericht nur auf Antrag der betroffenen Person oder wenn es ihn für erforderlich hält bestellen (`ausstr_sachverstaendiger`).**
* **Die Videoverhandlung setzt Krisensituation, ernstliche Gesundheitsgefährdung und fehlende Abwendbarkeit voraus; § 18 Abs 2 gilt nicht (`ausstr_video_verhandlung`).**
* **Die Höchstfrist beim Bestellungsbeschluss richtet sich nach dem Tag des Beschlusses: drei Jahre vor dem 1. Juli 2025, fünf Jahre ab diesem Tag (`ausstr_befristung123`).**
* **Die Bestellung kann nicht für vorläufig wirksam erklärt werden (`ausstr_wirksamkeit125`).**
* **Angehörige können nur die Person des Vertreters anfechten (`ausstr_rekurs_angehoerige`).**

## Annahmen

* Erforderlichkeit, Sachverständigenbedarf, der Unterhalt als Grenze der Kosten, ‚dem Wohl abträglich‘ und das berechtigte Interesse sind Wertungen.
* Beträge sind Cent; § 124 wird als Teilbetrag gerechnet: die Person trägt höchstens, was ohne Gefährdung des notwendigen Unterhalts möglich ist, den Rest der Bund.
* § 121 Abs 3 Satz 2 und Abs 6 (‚kann‘ unter Bedingung): Ohne die Bedingung ist das Verhandeln ohne die Person bzw. die Videoverhandlung ‚ausgeschlossen‘ (vgl OGH RS0124603 zum Fernbleiben).
* § 122 Abs 2: Liegt Z 1 oder Z 2 vor, ist mit Beschluss einzustellen; der Wortlaut (‚nur dann‘) nennt die Bedingung als notwendige, die Einstellung selbst folgt aus Abs 1.
* § 123 Abs 1 Z 4: Die Höchstfrist wird rechnerisch gezählt (`Datum.plusJahre`); ist ihr letzter Tag ein Samstag, Sonntag oder Feiertag und das festgesetzte Ende liegt dazwischen, ist das Ergebnis ‚offen‘ (wie `ABGB.Erwachsenenschutz.abgelaufen`).

## Nicht modelliert

* Die Art, wie der Schutz des Privat- und Familienlebens bei der Verständigung nach § 122 Abs 4 gewahrt wird.
* § 127 Abs 4: dass der Angehörige ‚wie eine nicht aktenkundige Partei zu behandeln‘ ist, über das Absehen von der Verständigung hinaus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 120a bis 127 AußStrG, OGH RS0130296, RS0142766, RS0133667 (Gutachten, Verhandlung, Bestellungsbeschluss, Kosten, Wirksamkeit, Verständigung, Rekurs der Angehörigen) | `ausstr_befristung123`, `ausstr_wirksamkeit125`, `ausstr_rekurs_angehoerige`

namespace AustrianLawLean.AussStrG.ErwachsenenvertreterBeschluss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AussStrG.Geltung (nurAb nurGeltend fassungAb120a5 fassungAb116a)

/-- **§ 120a Satz 1:** Ist ein Sachverständiger zu bestellen? Wenn das Gericht es für erforderlich hält oder die betroffene Person es beantragt.
    * @key 20003047/p120a/t1/satz1 -/
def sachverstaendigerBeiziehen (tag : Datum) (erforderlich : Wertung) (antragDerPerson : Bool) : Option Ausgang :=
  nurAb fassungAb116a tag
    (if antragDerPerson then .besteht else match erforderlich with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- Die Schritte mit dem Gutachten (§ 120a). -/
structure Gutachten where
  schriftlich : Bool
  anPersonUndRechtsbeistandUebermittelt : Bool
  /-- Es ist eine mündliche Verhandlung anberaumt. -/
  verhandlungAnberaumt : Bool
  uebermitteltVorVerhandlung : Bool

/-- **§ 120a Satz 2 bis 4:** Sind die Anforderungen an das Gutachten eingehalten? Schriftlich, an Person und Rechtsbeistand, bei anberaumter Verhandlung vorher.
    * @key 20003047/p120a/t1/satz2
    * @key 20003047/p120a/t1/satz3
    * @key 20003047/p120a/t1/satz4 -/
def gutachtenOrdnungsgemaess (tag : Datum) (g : Gutachten) : Option Bool :=
  nurAb fassungAb116a tag (g.schriftlich && g.anPersonUndRechtsbeistandUebermittelt && (!g.verhandlungAnberaumt || g.uebermitteltVorVerhandlung))

/-- **§ 120a Satz 5 mit § 31 Abs 6:** Darf der Sachverständige sein Gutachten in einer nach § 18 Abs 2 anberaumten Videotagsatzung mündlich erstatten oder erörtern lassen? Nur, wenn die betroffene Person die Erörterung des
    Gutachtens unter Verwendung technischer Kommunikationsmittel begreifen kann. Ohne eine solche Tagsatzung ist § 31 Abs 6 nicht berührt (‚nichtGeregelt‘). § 121 Abs 6 Satz 2 schließt § 18 Abs 2 für die Verhandlung dort aus.
    * @key 20003047/p120a/t1/satz5 -/
def gutachtenInVideotagsatzung120a (tag : Datum) (videotagsatzungNach18Abs2 : Bool) (personBegreiftEroerterung : Wertung) : Option Ausgang :=
  nurAb fassungAb120a5 tag
    (if !videotagsatzungNach18Abs2 then .nichtGeregelt else match personBegreiftEroerterung with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)

/-- **§ 121 Abs 1:** Ist mündlich zu verhandeln? Wenn das Gericht es für erforderlich hält oder die betroffene Person es beantragt.
    * @key 20003047/p121/abs1 -/
def verhandlungDurchfuehren (tag : Datum) (erforderlich : Wertung) (antragDerPerson : Bool) : Option Ausgang :=
  nurGeltend 121 1 tag
    (if antragDerPerson then .besteht else match erforderlich with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- Wer zur Verhandlung geladen wird. -/
inductive Ladung121 where
  | betroffenePerson
  | rechtsbeistand
  | einstweiligerVertreter
  | inAussichtGenommenerVertreter
  /-- Jemand anderes; dazu sagt Abs 2 nichts. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 121 Abs 2:** Ist diese Person zur Verhandlung zu laden? Die vier genannten (den einstweiligen Vertreter, soweit es einen gibt).
    * @key 20003047/p121/abs2 -/
def zuLaden121 (tag : Datum) : Ladung121 → Option Ausgang
  | .sonstige => nurGeltend 121 2 tag .nichtGeregelt
  | _ => nurGeltend 121 2 tag .besteht

/-- **§ 121 Abs 3 Satz 1:** Ist die Verhandlung am Aufenthaltsort durchzuführen? Wenn das Erscheinen vor Gericht unmöglich, untunlich oder dem Wohl abträglich ist.
    * @key 20003047/p121/abs3/satz1 -/
def amAufenthaltsort121 (tag : Datum) (unmoeglich untunlich abtraeglich : Wertung) : Option Ausgang :=
  nurGeltend 121 3 tag (match Wertung.oder unmoeglich (Wertung.oder untunlich abtraeglich) with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- **§ 121 Abs 3 Satz 2:** Darf ohne die betroffene Person verhandelt werden? Wenn die Verhandlung am Aufenthaltsort nicht gelingt oder die Teilnahme das Wohl gefährdet.
    * @key 20003047/p121/abs3/satz2 -/
def ohnePersonVerhandeln (tag : Datum) (verhandlungOrtGelingtNicht teilnahmeGefaehrdetWohl : Wertung) : Option Ausgang :=
  nurGeltend 121 3 tag (match Wertung.oder verhandlungOrtGelingtNicht teilnahmeGefaehrdetWohl with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)

/-- **§ 121 Abs 4 Satz 1:** Ist dieser Beweis in der Verhandlung aufzunehmen? Wenn er für die Feststellung des Sachverhalts erforderlich ist.
    * @key 20003047/p121/abs4/satz1 -/
def beweisaufnahme121 (tag : Datum) (fuerSachverhaltErforderlich : Wertung) : Option Ausgang :=
  nurGeltend 121 4 tag (match fuerSachverhaltErforderlich with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- Wer in der Verhandlung vorträgt (§ 121 Abs 4 Satz 2). -/
inductive Vortragender121 where
  /-- Ein Mitarbeiter des Erwachsenenschutzvereins die Abklärung. -/
  | vereinsmitarbeiter
  /-- Der Sachverständige das Gutachten. -/
  | sachverstaendiger
  | andere
  deriving DecidableEq, Repr

/-- **§ 121 Abs 4 Satz 2:** Muss er in der Verhandlung vortragen? Wenn die Person es beantragt oder das Gericht es für erforderlich hält.
    * @key 20003047/p121/abs4/satz2 -/
def vortragPflicht121 (tag : Datum) (wer : Vortragender121) (antragDerPerson : Bool) (erforderlich : Wertung) : Option Ausgang :=
  nurGeltend 121 4 tag
    (if wer == .andere then .nichtGeregelt else if antragDerPerson then .besteht else match erforderlich with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- **§ 121 Abs 4 Satz 3:** Darf ein informierter Mitarbeiter des Trägers der Sozial- oder Behindertenhilfe beigezogen werden? Bei entsprechenden Hinweisen (‚kann‘).
    * @key 20003047/p121/abs4/satz3 -/
def beiziehungTraeger121 (tag : Datum) (entsprechendeHinweise : Wertung) : Option Ausgang :=
  nurGeltend 121 4 tag (match entsprechendeHinweise with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- **§ 121 Abs 5:** Ist die in Aussicht genommene Person über die Grundzüge der Erwachsenenvertretung zu informieren? Wenn sie rechtsunkundig ist.
    * @key 20003047/p121/abs5 -/
def informationNichtRechtskundiger (tag : Datum) (inAussichtGenommenIstRechtskundig : Bool) : Option Ausgang :=
  nurGeltend 121 5 tag (if inAussichtGenommenIstRechtskundig then .nichtGeregelt else .besteht)

/-- **§ 121 Abs 6:** Darf die Verhandlung mit Bild- und Tonübertragung geführt werden? Nur, wenn die persönliche Teilnahme aufgrund einer allgemein vorherrschenden Krisensituation die Gesundheit eines Beteiligten ernstlich gefährden
    würde und die Gefährdung nicht anders abgewendet werden kann; § 18 Abs 2 (die allgemeine Videotagsatzung) ist nicht anzuwenden.
    * @key 20003047/p121/abs6/satz1
    * @key 20003047/p121/abs6/satz2 -/
def videoVerhandlung (tag : Datum) (krisensituation gesundheitErnstlichGefaehrdet nichtAndersAbwendbar : Wertung) : Option Ausgang :=
  nurGeltend 121 6 tag
    (match Wertung.und krisensituation (Wertung.und gesundheitErnstlichGefaehrdet nichtAndersAbwendbar) with
     | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)

/-- Wie das Bestellungsverfahren endet. -/
inductive Verfahrensende where
  /-- Ein Erwachsenenvertreter wird bestellt. -/
  | bestellung
  /-- Das Verfahren wird eingestellt. -/
  | einstellung
  | offen
  deriving DecidableEq, Repr

/-- **§ 122 Abs 1:** Ist einzustellen? Wenn kein gerichtlicher Erwachsenenvertreter zu bestellen ist. `zuBestellen` ist die Wertung nach §§ 271 ff ABGB.
    * @key 20003047/p122/abs1 -/
def einstellungOderBestellung (tag : Datum) (zuBestellen : Wertung) : Option Verfahrensende :=
  nurGeltend 122 1 tag (match zuBestellen with | .ja => .bestellung | .nein => .einstellung | .offen => .offen)

/-- **§ 122 Abs 2:** Ist über die Einstellung ein Beschluss zu fassen? „Nur dann“, wenn die Person von der Anregung oder dem Verfahren bereits Kenntnis erlangt hat (Z 1) oder ein Gericht oder eine Behörde die Einleitung angeregt hat (Z 2).
    * @key 20003047/p122/abs2/satz1
    * @key 20003047/p122/abs2/z1
    * @key 20003047/p122/abs2/z2 -/
def einstellungBeschluss122 (tag : Datum) (personHatKenntnis gerichtOderBehoerdeHatAngeregt : Bool) : Option Ausgang :=
  nurGeltend 122 2 tag (if personHatKenntnis || gerichtOderBehoerdeHatAngeregt then .besteht else .ausgeschlossen)

/-- **§ 122 Abs 4:** Ist die Einstellung mitzuteilen? Den Gerichten oder Behörden, die angeregt haben, und dem Erwachsenenschutzverein, der die Abklärung vorgenommen hat; dabei ist der Schutz des Privat- oder Familienlebens zu wahren.
    * @key 20003047/p122/abs4
    * @nicht-modelliert 20003047/p122/abs3: Befugnis des Gerichts („kann“) ohne gesetzliche Voraussetzung. -/
def mitteilungEinstellung (tag : Datum) (anregendesGerichtOderBehoerde vereinHatAbgeklaert : Bool) : Option Ausgang :=
  nurGeltend 122 4 tag (if anregendesGerichtOderBehoerde || vereinHatAbgeklaert then .besteht else .nichtGeregelt)

/-- Der Inhalt eines Bestellungsbeschlusses (§ 123 Abs 1). -/
structure Beschlussinhalt123 where
  /-- Ausspruch, dass ein gerichtlicher Erwachsenenvertreter bestellt wird (Z 1). -/
  ausspruchBestellung : Bool
  /-- Umschreibung der Angelegenheiten (Z 2). -/
  angelegenheiten : Bool
  /-- Bezeichnung der Person des Vertreters (Z 3). -/
  personBezeichnet : Bool
  /-- Konkreter Zeitpunkt des Endes (Z 4). -/
  endzeitpunkt : Bool
  /-- Ausspruch über die Kosten (Z 5). -/
  kosten : Bool

/-- **§ 123 Abs 1:** Ist der Beschluss vollständig? Beim einstweiligen Vertreter gelten Z 4 und 5 nicht (§ 120 Abs 3 Satz 4).
    * @key 20003047/p123/abs1/satz1
    * @key 20003047/p123/abs1/z1
    * @key 20003047/p123/abs1/z2
    * @key 20003047/p123/abs1/z3
    * @key 20003047/p123/abs1/z5
    * @key 20003047/p120/abs3/satz4 -/
def beschlussVollstaendig123 (tag : Datum) (einstweilig : Bool) (b : Beschlussinhalt123) : Option Bool :=
  nurGeltend 123 1 tag
    (b.ausspruchBestellung && b.angelegenheiten && b.personBezeichnet && (einstweilig || (b.endzeitpunkt && b.kosten)))

/-- **§ 246 Abs 1 Z 6 ABGB in der am Tag des Beschlusses geltenden Fassung:** Der letzte Tag der Höchstfrist, die das Gericht festsetzen darf: drei Jahre nach dem Beschluss erster Instanz, bei Beschlüssen seit 1. Juli 2025 fünf.
    Die spätere Verlängerung ändert einen festgesetzten Tag nicht (OGH 6 Ob 198/25y). -/
def hoechstfristBeimBeschluss123 (beschluss : Datum) : Datum :=
  if beschluss.lt ⟨2025, 7, 1⟩ then beschluss.plusJahre 3 else beschluss.plusJahre 5

/-- **§ 123 Abs 1 Z 4:** Darf das Ende im Beschluss vom `beschluss` auf `ende` festgesetzt werden? Bis zum letzten Tag der Höchstfrist; ist dieser frei und `ende` der folgende Werktag, offen; später nicht.
    * @key 20003047/p123/abs1/z4 -/
def befristungZulaessig123 (k : Fristkalender) (beschluss ende : Datum) : Option Ausgang :=
  nurGeltend 123 1 beschluss
    (let max := hoechstfristBeimBeschluss123 beschluss
     if ende.le max then .besteht else match inFristVerschiebungOffen k max ende with
       | .nein => .ausgeschlossen
       | _ => .offen)

/-- **RS0143703:** Kann die betroffene Person die Festlegung des Endes anfechten? Ja. -/
def befristungAnfechtbar (tag : Datum) : Option Ausgang := nurGeltend 123 1 tag .besteht

/-- Die Angelegenheiten des Ausspruchs nach § 123 Abs 2 Satz 2. -/
inductive Angelegenheit123 where
  | vonDerGerichtlichenVertretungUmfasst
  | nichtUmfasst
  deriving DecidableEq, Repr

/-- **§ 123 Abs 2 Satz 2:** Darf das Gericht aussprechen, dass die Voraussetzungen einer Vorsorgevollmacht oder einer gewählten oder gesetzlichen Vertretung vorliegen? Nur für die nicht umfassten Angelegenheiten sagt der Satz das.
    * @key 20003047/p123/abs2/satz2
    * @nicht-modelliert 20003047/p123/abs2/satz1: Befugnis des Gerichts („kann“) zu Genehmigungsvorbehalt (§ 242 Abs 2 ABGB) und Beendigung anderer Vertretungen; ihre Voraussetzungen stehen im ABGB. -/
def ausspruchVoraussetzungen123 (tag : Datum) : Angelegenheit123 → Option Ausgang
  | .nichtUmfasst => nurGeltend 123 2 tag .besteht
  | .vonDerGerichtlichenVertretungUmfasst => nurGeltend 123 2 tag .nichtGeregelt

/-- **§ 123 Abs 3:** Genügt die Begründung? Der Beschluss ist zu begründen, für die betroffene Person möglichst verständlich.
    * @key 20003047/p123/abs3 -/
def begruendungErfuellt123 (tag : Datum) (begruendet : Bool) (moeglichstVerstaendlich : Wertung) : Option Wertung :=
  nurGeltend 123 3 tag (Wertung.und (Wertung.ofBool begruendet) moeglichstVerstaendlich)

/-- Die Kostentragung nach § 124. -/
structure Kostenteilung where
  /-- Anteil der betroffenen Person in Cent. -/
  person : Nat
  /-- Anteil des Bundes in Cent. -/
  bund : Nat
  deriving DecidableEq, Repr

/-- **§ 124:** Wer trägt die dem Bund erwachsenen Kosten bei einer Bestellung? Die Person, soweit ihr notwendiger Unterhalt und der ihrer Familie, für die sie zu sorgen hat, nicht gefährdet wird (`tragbar`), sonst insoweit der Bund.
    ‚none‘: `tragbar` unbekannt oder vor 1. Juli 2018.
    * @key 20003047/p124/t1/satz1
    * @key 20003047/p124/t1/satz2 -/
def kostenteilung124 (tag : Datum) (kosten : Nat) (tragbar : Option Nat) : Option Kostenteilung :=
  (nurGeltend 124 1 tag ()).bind fun _ => tragbar.map fun t => ⟨min kosten t, kosten - min kosten t⟩

/-- **§ 125:** Darf dem Bestellungsbeschluss die vorläufige Wirksamkeit zuerkannt werden? Nein. Für die Erweiterung siehe § 128 Abs 1 Satz 3; für den einstweiligen Vertreter gilt § 120 Abs 1.
    * @key 20003047/p125/t1 -/
def vorlaeufigeWirksamkeit125 (tag : Datum) : Option Ausgang := nurGeltend 125 1 tag .ausgeschlossen

/-- **§ 126 Abs 1 Satz 1:** Ist diese Person oder Stelle von der Bestellung zu verständigen? Wenn sie nach den aktenkundigen Ergebnissen, insbesondere den Angaben des Vertreters, ein begründetes Interesse hat.
    * @key 20003047/p126/abs1/satz1 -/
def verstaendigen126 (tag : Datum) (begruendetesInteresse : Wertung) : Option Ausgang :=
  nurGeltend 126 1 tag (match begruendetesInteresse with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- **§ 126 Abs 1 Satz 2:** Ist der bisherige Vertreter zu verständigen? Wenn seine Vorsorgevollmacht oder gesetzliche oder gewählte Vertretung beendet wurde.
    * @key 20003047/p126/abs1/satz2 -/
def verstaendigenBeendeterVertreter126 (tag : Datum) (seineVertretungBeendet : Bool) : Option Ausgang :=
  nurGeltend 126 1 tag (if seineVertretungBeendet then .besteht else .nichtGeregelt)

/-- **§ 126 Abs 2 Satz 1:** Hat das Gericht die Anordnung eines Genehmigungsvorbehalts in die öffentlichen Bücher und Register eintragen zu lassen? Wenn der Vorbehalt die dort eingetragenen Rechte umfasst. Seit 1. August 2018.
    * @key 20003047/p126/abs2/satz1 -/
def eintragungVorbehaltRegister126 (tag : Datum) (vorbehaltAngeordnet umfasstEingetrageneRechte : Bool) : Option Ausgang :=
  nurGeltend 126 2 tag (if vorbehaltAngeordnet && umfasstEingetrageneRechte then .besteht else .nichtGeregelt)

/-- **§ 126 Abs 2 Satz 2:** Ist die Bestellung im Österreichischen Zentralen Vertretungsverzeichnis einzutragen? Ja. Der Satz steht seit 1. Juli 2018 gleichlautend da.
    * @key 20003047/p126/abs2/satz2 -/
def eintragungZvv126 (tag : Datum) : Option Ausgang := nurAb fassungAb116a tag .besteht

/-- Die Beziehung zur betroffenen Person (§ 127 Abs 1). -/
inductive Angehoeriger where
  | ehegatte
  | eingetragenerPartner
  | lebensgefaehrte
  | elternteil
  | volljaehrigesKind
  /-- Die in einer Erwachsenenvertreter-Verfügung bezeichnete Person (§ 244 Abs 1 ABGB). -/
  | ausVerfuegung
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 127 Abs 1:** Gehört die Person zum Kreis? Ehegatte, eingetragener Partner, Lebensgefährte, Eltern, volljährige Kinder und die in einer Erwachsenenvertreter-Verfügung bezeichnete Person. -/
def angehoerigerIm127 : Angehoeriger → Bool
  | .sonstige => false
  | _ => true

/-- **§ 127 Abs 1 und 4:** Ist diese Person von der Einleitung zu verständigen? Wer zum Kreis gehört, soweit die betroffene Person nichts anderes verfügt hat oder zu erkennen gibt, dass sie das nicht will. Von der Verständigung ist abzusehen,
    wenn die Abgabestelle nicht mit geringfügigem Aufwand ermittelt werden kann oder er zu einer Äußerung nicht nur vorübergehend unfähig ist (Abs 4).
    * @key 20003047/p127/abs1
    * @key 20003047/p127/abs4 -/
def kenntnisGeben127 (tag : Datum) (a : Angehoeriger) (personVerfuegtOderWillNicht : Bool) (abgabestelleNichtMitGeringemAufwandErmittelbar dauerhaftAeusserungsunfaehig : Wertung) : Option Ausgang :=
  nurGeltend 127 1 tag
    (if !angehoerigerIm127 a then .nichtGeregelt
     else if personVerfuegtOderWillNicht then .ausgeschlossen
     else match Wertung.oder abgabestelleNichtMitGeringemAufwandErmittelbar dauerhaftAeusserungsunfaehig with
       | .ja => .ausgeschlossen | .nein => .besteht | .offen => .offen)

/-- **§ 127 Abs 2:** Sind die Angehörigen zu hören? Wenn sich unter ihnen bei der Abklärung durch den Verein kein Einvernehmen über die Person des Vertreters ergibt.
    * @key 20003047/p127/abs2 -/
def anhoeren127 (tag : Datum) (keinEinvernehmenBeiAbklaerung : Bool) : Option Ausgang :=
  nurGeltend 127 2 tag (if keinEinvernehmenBeiAbklaerung then .besteht else .nichtGeregelt)

/-- Wogegen sich der Rekurs richten soll. -/
inductive Anfechtungsgegenstand where
  /-- Die Person des bestellten (nicht einstweiligen) Erwachsenenvertreters. -/
  | personDesVertreters
  /-- Die Bestellung an sich oder der Wirkungsbereich. -/
  | bestellungOderUmfang
  | einstweiligerVertreter
  | personDesRechtsbeistands
  /-- Die Abweisung der Übertragung an eine andere Person. -/
  | abweisungUebertragung
  | einstellung
  deriving DecidableEq, Repr

/-- **§ 127 Abs 3:** Steht einem Angehörigen der Rekurs zu? Nur, wenn die betroffene Person seine Verständigung nicht abgelehnt hat, er zum Kreis des Abs 1 gehört und es um die Person des Vertreters geht (RS0142766).
    Gegen den einstweiligen Vertreter, den Rechtsbeistand und die Einstellung nicht (RS0133667, RS0135408, RS0115849); gegen die abgewiesene Übertragung ja (RS0132952).
    * @key 20003047/p127/abs3 -/
def rekursAngehoerige127 (tag : Datum) (a : Angehoeriger) (abgelehnt : Bool) (g : Anfechtungsgegenstand) : Option Ausgang :=
  nurGeltend 127 3 tag
    (if abgelehnt || !angehoerigerIm127 a then .ausgeschlossen
     else match g with
       | .personDesVertreters | .abweisungUebertragung => .besteht
       | _ => .ausgeschlossen)

/-- Antrag und Erforderlichkeit führen jeweils zum Sachverständigen; ohne beides ist nichts geregelt. -/
theorem ausstr_sachverstaendiger :
    sachverstaendigerBeiziehen ⟨2026, 3, 1⟩ .nein true = some .besteht ∧ sachverstaendigerBeiziehen ⟨2026, 3, 1⟩ .ja false = some .besteht ∧
    sachverstaendigerBeiziehen ⟨2026, 3, 1⟩ .nein false = some .nichtGeregelt ∧ sachverstaendigerBeiziehen ⟨2026, 3, 1⟩ .offen false = some .offen ∧
    gutachtenOrdnungsgemaess ⟨2026, 3, 1⟩ ⟨true, true, true, true⟩ = some true ∧ gutachtenOrdnungsgemaess ⟨2026, 3, 1⟩ ⟨false, true, true, true⟩ = some false ∧
    gutachtenOrdnungsgemaess ⟨2026, 3, 1⟩ ⟨true, false, true, true⟩ = some false ∧ gutachtenOrdnungsgemaess ⟨2026, 3, 1⟩ ⟨true, true, true, false⟩ = some false ∧
    gutachtenOrdnungsgemaess ⟨2026, 3, 1⟩ ⟨true, true, false, false⟩ = some true ∧
    gutachtenInVideotagsatzung120a ⟨2026, 3, 1⟩ true .ja = some .besteht ∧ gutachtenInVideotagsatzung120a ⟨2026, 3, 1⟩ true .nein = some .ausgeschlossen ∧
    gutachtenInVideotagsatzung120a ⟨2026, 3, 1⟩ true .offen = some .offen ∧ gutachtenInVideotagsatzung120a ⟨2026, 3, 1⟩ false .ja = some .nichtGeregelt ∧
    gutachtenInVideotagsatzung120a ⟨2023, 7, 13⟩ true .ja = none := by decide

/-- Jede Alternative der §§ 121 Abs 1 bis 5 einzeln. -/
theorem ausstr_verhandlung121 :
    verhandlungDurchfuehren ⟨2026, 3, 1⟩ .nein true = some .besteht ∧ verhandlungDurchfuehren ⟨2026, 3, 1⟩ .ja false = some .besteht ∧
    verhandlungDurchfuehren ⟨2026, 3, 1⟩ .nein false = some .nichtGeregelt ∧ verhandlungDurchfuehren ⟨2026, 3, 1⟩ .offen false = some .offen ∧
    zuLaden121 ⟨2026, 3, 1⟩ .betroffenePerson = some .besteht ∧ zuLaden121 ⟨2026, 3, 1⟩ .rechtsbeistand = some .besteht ∧
    zuLaden121 ⟨2026, 3, 1⟩ .einstweiligerVertreter = some .besteht ∧ zuLaden121 ⟨2026, 3, 1⟩ .inAussichtGenommenerVertreter = some .besteht ∧
    zuLaden121 ⟨2026, 3, 1⟩ .sonstige = some .nichtGeregelt ∧
    amAufenthaltsort121 ⟨2026, 3, 1⟩ .ja .nein .nein = some .besteht ∧ amAufenthaltsort121 ⟨2026, 3, 1⟩ .nein .ja .nein = some .besteht ∧
    amAufenthaltsort121 ⟨2026, 3, 1⟩ .nein .nein .ja = some .besteht ∧ amAufenthaltsort121 ⟨2026, 3, 1⟩ .nein .nein .nein = some .nichtGeregelt ∧
    amAufenthaltsort121 ⟨2026, 3, 1⟩ .nein .offen .nein = some .offen ∧
    ohnePersonVerhandeln ⟨2026, 3, 1⟩ .ja .nein = some .besteht ∧ ohnePersonVerhandeln ⟨2026, 3, 1⟩ .nein .ja = some .besteht ∧
    ohnePersonVerhandeln ⟨2026, 3, 1⟩ .nein .nein = some .ausgeschlossen ∧ ohnePersonVerhandeln ⟨2026, 3, 1⟩ .nein .offen = some .offen ∧
    beweisaufnahme121 ⟨2026, 3, 1⟩ .ja = some .besteht ∧ beweisaufnahme121 ⟨2026, 3, 1⟩ .nein = some .nichtGeregelt ∧
    vortragPflicht121 ⟨2026, 3, 1⟩ .vereinsmitarbeiter true .nein = some .besteht ∧ vortragPflicht121 ⟨2026, 3, 1⟩ .sachverstaendiger false .ja = some .besteht ∧
    vortragPflicht121 ⟨2026, 3, 1⟩ .sachverstaendiger false .nein = some .nichtGeregelt ∧ vortragPflicht121 ⟨2026, 3, 1⟩ .vereinsmitarbeiter false .offen = some .offen ∧
    vortragPflicht121 ⟨2026, 3, 1⟩ .andere true .ja = some .nichtGeregelt ∧
    beiziehungTraeger121 ⟨2026, 3, 1⟩ .ja = some .besteht ∧ beiziehungTraeger121 ⟨2026, 3, 1⟩ .nein = some .nichtGeregelt ∧
    informationNichtRechtskundiger ⟨2026, 3, 1⟩ false = some .besteht ∧ informationNichtRechtskundiger ⟨2026, 3, 1⟩ true = some .nichtGeregelt := by decide

/-- Die drei Voraussetzungen der Videoverhandlung sind jede für sich nötig. -/
theorem ausstr_video_verhandlung :
    videoVerhandlung ⟨2026, 3, 1⟩ .ja .ja .ja = some .besteht ∧ videoVerhandlung ⟨2026, 3, 1⟩ .nein .ja .ja = some .ausgeschlossen ∧
    videoVerhandlung ⟨2026, 3, 1⟩ .ja .nein .ja = some .ausgeschlossen ∧ videoVerhandlung ⟨2026, 3, 1⟩ .ja .ja .nein = some .ausgeschlossen ∧
    videoVerhandlung ⟨2026, 3, 1⟩ .ja .ja .offen = some .offen ∧ videoVerhandlung ⟨2023, 7, 13⟩ .ja .ja .ja = none := by decide

theorem ausstr_einstellung122 :
    einstellungOderBestellung ⟨2026, 3, 1⟩ .ja = some .bestellung ∧ einstellungOderBestellung ⟨2026, 3, 1⟩ .nein = some .einstellung ∧
    einstellungOderBestellung ⟨2026, 3, 1⟩ .offen = some .offen ∧
    einstellungBeschluss122 ⟨2026, 3, 1⟩ false false = some .ausgeschlossen ∧ einstellungBeschluss122 ⟨2026, 3, 1⟩ true false = some .besteht ∧
    einstellungBeschluss122 ⟨2026, 3, 1⟩ false true = some .besteht ∧ mitteilungEinstellung ⟨2026, 3, 1⟩ true false = some .besteht ∧
    mitteilungEinstellung ⟨2026, 3, 1⟩ false true = some .besteht ∧ mitteilungEinstellung ⟨2026, 3, 1⟩ false false = some .nichtGeregelt := by decide

/-- Jede der Z 1 bis 5 fehlt je einmal; beim einstweiligen Vertreter fallen Z 4 und 5 weg. -/
theorem ausstr_beschluss123 :
    beschlussVollstaendig123 ⟨2026, 3, 1⟩ false ⟨true, true, true, true, true⟩ = some true ∧
    beschlussVollstaendig123 ⟨2026, 3, 1⟩ false ⟨false, true, true, true, true⟩ = some false ∧
    beschlussVollstaendig123 ⟨2026, 3, 1⟩ false ⟨true, false, true, true, true⟩ = some false ∧
    beschlussVollstaendig123 ⟨2026, 3, 1⟩ false ⟨true, true, false, true, true⟩ = some false ∧
    beschlussVollstaendig123 ⟨2026, 3, 1⟩ false ⟨true, true, true, false, true⟩ = some false ∧
    beschlussVollstaendig123 ⟨2026, 3, 1⟩ false ⟨true, true, true, true, false⟩ = some false ∧
    beschlussVollstaendig123 ⟨2026, 3, 1⟩ true ⟨true, true, true, false, false⟩ = some true ∧
    beschlussVollstaendig123 ⟨2026, 3, 1⟩ true ⟨true, true, false, true, true⟩ = some false ∧
    ausspruchVoraussetzungen123 ⟨2026, 3, 1⟩ .nichtUmfasst = some .besteht ∧
    ausspruchVoraussetzungen123 ⟨2026, 3, 1⟩ .vonDerGerichtlichenVertretungUmfasst = some .nichtGeregelt ∧
    begruendungErfuellt123 ⟨2026, 3, 1⟩ true .ja = some .ja ∧ begruendungErfuellt123 ⟨2026, 3, 1⟩ false .ja = some .nein ∧
    begruendungErfuellt123 ⟨2026, 3, 1⟩ true .nein = some .nein ∧ begruendungErfuellt123 ⟨2026, 3, 1⟩ true .offen = some .offen ∧
    befristungAnfechtbar ⟨2026, 3, 1⟩ = some .besteht := by decide

/-- Beschluss vom 10. 1. 2024: drei Jahre (10. 1. 2027, ein Sonntag, dann offen bis Montag, 11. 1.); ab 1. 7. 2025 fünf Jahre. -/
theorem ausstr_befristung123 :
    hoechstfristBeimBeschluss123 ⟨2025, 6, 30⟩ = ⟨2028, 6, 30⟩ ∧ hoechstfristBeimBeschluss123 ⟨2025, 7, 1⟩ = ⟨2030, 7, 1⟩ ∧
    befristungZulaessig123 kalender2026 ⟨2024, 1, 10⟩ ⟨2027, 1, 10⟩ = some .besteht ∧
    befristungZulaessig123 kalender2026 ⟨2024, 1, 10⟩ ⟨2027, 1, 11⟩ = some .offen ∧
    befristungZulaessig123 kalender2026 ⟨2024, 1, 10⟩ ⟨2027, 1, 12⟩ = some .ausgeschlossen ∧
    befristungZulaessig123 kalender2026 ⟨2024, 1, 10⟩ ⟨2028, 1, 10⟩ = some .ausgeschlossen ∧
    befristungZulaessig123 kalender2026 ⟨2026, 12, 1⟩ ⟨2031, 12, 1⟩ = some .besteht ∧
    befristungZulaessig123 kalender2026 ⟨2026, 12, 1⟩ ⟨2031, 12, 2⟩ = some .ausgeschlossen ∧
    befristungZulaessig123 kalender2026 ⟨2018, 6, 30⟩ ⟨2020, 1, 1⟩ = none := by decide +kernel

theorem ausstr_kosten124 :
    kostenteilung124 ⟨2026, 3, 1⟩ 100000 (some 40000) = some ⟨40000, 60000⟩ ∧ kostenteilung124 ⟨2026, 3, 1⟩ 100000 (some 100000) = some ⟨100000, 0⟩ ∧
    kostenteilung124 ⟨2026, 3, 1⟩ 100000 (some 0) = some ⟨0, 100000⟩ ∧ kostenteilung124 ⟨2026, 3, 1⟩ 100000 none = none ∧
    kostenteilung124 ⟨2018, 6, 30⟩ 100000 (some 0) = none := by decide

theorem ausstr_wirksamkeit125 :
    vorlaeufigeWirksamkeit125 ⟨2026, 3, 1⟩ = some .ausgeschlossen ∧ vorlaeufigeWirksamkeit125 ⟨2018, 6, 30⟩ = none := by decide

/-- Verständigung und Eintragung nach § 126, je Satz. -/
theorem ausstr_verstaendigung126 :
    verstaendigen126 ⟨2026, 3, 1⟩ .ja = some .besteht ∧ verstaendigen126 ⟨2026, 3, 1⟩ .nein = some .nichtGeregelt ∧ verstaendigen126 ⟨2026, 3, 1⟩ .offen = some .offen ∧
    verstaendigenBeendeterVertreter126 ⟨2026, 3, 1⟩ true = some .besteht ∧ verstaendigenBeendeterVertreter126 ⟨2026, 3, 1⟩ false = some .nichtGeregelt ∧
    eintragungVorbehaltRegister126 ⟨2026, 3, 1⟩ true true = some .besteht ∧ eintragungVorbehaltRegister126 ⟨2026, 3, 1⟩ true false = some .nichtGeregelt ∧
    eintragungVorbehaltRegister126 ⟨2026, 3, 1⟩ false true = some .nichtGeregelt ∧ eintragungVorbehaltRegister126 ⟨2018, 7, 31⟩ true true = none ∧
    eintragungZvv126 ⟨2018, 7, 1⟩ = some .besteht ∧ eintragungZvv126 ⟨2018, 6, 30⟩ = none := by decide

theorem ausstr_rekurs_angehoerige :
    rekursAngehoerige127 ⟨2026, 3, 1⟩ .elternteil false .personDesVertreters = some .besteht ∧
    rekursAngehoerige127 ⟨2026, 3, 1⟩ .volljaehrigesKind false .abweisungUebertragung = some .besteht ∧
    rekursAngehoerige127 ⟨2026, 3, 1⟩ .elternteil false .bestellungOderUmfang = some .ausgeschlossen ∧
    rekursAngehoerige127 ⟨2026, 3, 1⟩ .elternteil false .einstweiligerVertreter = some .ausgeschlossen ∧
    rekursAngehoerige127 ⟨2026, 3, 1⟩ .elternteil false .personDesRechtsbeistands = some .ausgeschlossen ∧
    rekursAngehoerige127 ⟨2026, 3, 1⟩ .elternteil false .einstellung = some .ausgeschlossen ∧
    rekursAngehoerige127 ⟨2026, 3, 1⟩ .elternteil true .personDesVertreters = some .ausgeschlossen ∧
    rekursAngehoerige127 ⟨2026, 3, 1⟩ .sonstige false .personDesVertreters = some .ausgeschlossen := by decide

/-- Der Kreis des § 127 Abs 1 und die Ausnahmen der Abs 1 und 4. -/
theorem ausstr_kenntnis127 :
    kenntnisGeben127 ⟨2026, 3, 1⟩ .ehegatte false .nein .nein = some .besteht ∧ kenntnisGeben127 ⟨2026, 3, 1⟩ .eingetragenerPartner false .nein .nein = some .besteht ∧
    kenntnisGeben127 ⟨2026, 3, 1⟩ .lebensgefaehrte false .nein .nein = some .besteht ∧ kenntnisGeben127 ⟨2026, 3, 1⟩ .elternteil false .nein .nein = some .besteht ∧
    kenntnisGeben127 ⟨2026, 3, 1⟩ .volljaehrigesKind false .nein .nein = some .besteht ∧ kenntnisGeben127 ⟨2026, 3, 1⟩ .ausVerfuegung false .nein .nein = some .besteht ∧
    kenntnisGeben127 ⟨2026, 3, 1⟩ .sonstige false .nein .nein = some .nichtGeregelt ∧ kenntnisGeben127 ⟨2026, 3, 1⟩ .ausVerfuegung true .nein .nein = some .ausgeschlossen ∧
    kenntnisGeben127 ⟨2026, 3, 1⟩ .elternteil false .ja .nein = some .ausgeschlossen ∧ kenntnisGeben127 ⟨2026, 3, 1⟩ .elternteil false .nein .ja = some .ausgeschlossen ∧
    kenntnisGeben127 ⟨2026, 3, 1⟩ .elternteil false .offen .nein = some .offen ∧
    anhoeren127 ⟨2026, 3, 1⟩ true = some .besteht ∧ anhoeren127 ⟨2026, 3, 1⟩ false = some .nichtGeregelt := by decide

/-- Am Tag vor dem Beginn gibt keine Funktion ein Ergebnis (30. Juni 2018). -/
theorem ausstr_beginn120a_127 :
    let d : Datum := ⟨2018, 6, 30⟩
    sachverstaendigerBeiziehen d .ja true = none ∧ gutachtenOrdnungsgemaess d ⟨true, true, true, true⟩ = none ∧ verhandlungDurchfuehren d .ja true = none ∧
    zuLaden121 d .rechtsbeistand = none ∧ zuLaden121 d .sonstige = none ∧ amAufenthaltsort121 d .ja .ja .ja = none ∧ ohnePersonVerhandeln d .ja .ja = none ∧
    beweisaufnahme121 d .ja = none ∧ vortragPflicht121 d .sachverstaendiger true .ja = none ∧ beiziehungTraeger121 d .ja = none ∧ informationNichtRechtskundiger d false = none ∧
    einstellungOderBestellung d .ja = none ∧ einstellungBeschluss122 d true true = none ∧ mitteilungEinstellung d true true = none ∧
    beschlussVollstaendig123 d false ⟨true, true, true, true, true⟩ = none ∧ befristungAnfechtbar d = none ∧ ausspruchVoraussetzungen123 d .nichtUmfasst = none ∧
    ausspruchVoraussetzungen123 d .vonDerGerichtlichenVertretungUmfasst = none ∧ begruendungErfuellt123 d true .ja = none ∧ verstaendigen126 d .ja = none ∧
    verstaendigenBeendeterVertreter126 d true = none ∧ kenntnisGeben127 d .ehegatte false .nein .nein = none ∧ anhoeren127 d true = none ∧
    rekursAngehoerige127 d .elternteil false .personDesVertreters = none := by decide

/-- Am ersten Geltungstag (1. Juli 2018) gibt jede Funktion ein Ergebnis. -/
theorem ausstr_erstertag120a_127 :
    let d : Datum := ⟨2018, 7, 1⟩
    (sachverstaendigerBeiziehen d .ja true).isSome = true ∧ (gutachtenOrdnungsgemaess d ⟨true, true, true, true⟩).isSome = true ∧ (verhandlungDurchfuehren d .ja true).isSome = true ∧
    (zuLaden121 d .rechtsbeistand).isSome = true ∧ (zuLaden121 d .sonstige).isSome = true ∧ (amAufenthaltsort121 d .ja .ja .ja).isSome = true ∧ (ohnePersonVerhandeln d .ja .ja).isSome = true ∧
    (beweisaufnahme121 d .ja).isSome = true ∧ (vortragPflicht121 d .sachverstaendiger true .ja).isSome = true ∧ (beiziehungTraeger121 d .ja).isSome = true ∧ (informationNichtRechtskundiger d false).isSome = true ∧
    (einstellungOderBestellung d .ja).isSome = true ∧ (einstellungBeschluss122 d true true).isSome = true ∧ (mitteilungEinstellung d true true).isSome = true ∧
    (beschlussVollstaendig123 d false ⟨true, true, true, true, true⟩).isSome = true ∧ (befristungAnfechtbar d).isSome = true ∧ (ausspruchVoraussetzungen123 d .nichtUmfasst).isSome = true ∧
    (ausspruchVoraussetzungen123 d .vonDerGerichtlichenVertretungUmfasst).isSome = true ∧ (begruendungErfuellt123 d true .ja).isSome = true ∧ (verstaendigen126 d .ja).isSome = true ∧
    (verstaendigenBeendeterVertreter126 d true).isSome = true ∧ (kenntnisGeben127 d .ehegatte false .nein .nein).isSome = true ∧ (anhoeren127 d true).isSome = true ∧
    (rekursAngehoerige127 d .elternteil false .personDesVertreters).isSome = true := by decide

end AustrianLawLean.AussStrG.ErwachsenenvertreterBeschluss
