import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Verwalter79
import AustrianLawLean.EO.Ediktsdatei71
import AustrianLawLean.EO.Aufschiebung42
import AustrianLawLean.EO.Zahlungsvereinbarung45a
import AustrianLawLean.EO.Saeumnis55a
import AustrianLawLean.EO.Existenzminimum
import AustrianLawLean.EO.Einstellung39
import AustrianLawLean.EO.Zwangsverwaltung97

/-!
# Bestellung des Zwangsverwalters, Aufschiebung, Beitritt und Undurchführbarkeit (§§ 99, 99a, 99b, 99c, 100, 101 EO)

Das Modul erfasst die Bestellung des Zwangsverwalters nach dem Erlag des Kostenvorschusses, die Verständigung des Verpflichteten und den Auftrag zur Übergabe (§ 99 Abs 1 und 2), Zustellung, Verständigung der Miteigentümer und Bekanntmachung in der Ediktsdatei (§ 99 Abs 2), die Übergabe durch das Vollstreckungsorgan (§ 99 Abs 3), die Bekanntmachung von Enthebung und Neubestellung (§ 99a), die Aufschiebung neben einer Exekution auf wiederkehrende Geldforderungen (§ 99b), die Folgen der Aufschiebung nach einer Zahlungsvereinbarung mit dem sinngemäß anzuwendenden § 130 (§ 99c), den Beitritt (§ 100) und die Undurchführbarkeit nach dem Grundbuchsstand (§ 101). Die Bestellung rechnet über `Verwalter79.bestellung79` und `Verwalter79.fuerArt79` (§ 79 Abs 4), die Bekanntmachung über `Ediktsdatei71.bekanntmachung71`, der pfändbare Betrag über `Existenzminimum.pfaendbar`, die Aufschiebung nach § 45a über `Zahlungsvereinbarung45a.aufschiebungBeide45a`, die Neubestellung über `Verwalter79.neubestellung80c`, die Frist des § 101 über `Saeumnis55a.fristVersaeumt56`, die Gerichte über `Zustaendigkeit5b.Gerichte`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 99 (`NOR40096257`), § 99a (`NOR40233606`), § 99b (`NOR40233607`), § 99c (`NOR40233631`), § 100 (`NOR40234050`), § 101 (`NOR40233673`). Verweisziel des § 99c Satz 3: § 130 EO (gleiche Gesetzesnummer, sinngemäß gerechnet in `folge130`; Wortlaut nach ‚tools/saetze.py EO 130‘: Abs 1 Verständigung, Abs 2 Befugnis des Verpflichteten, Löschung der Anmerkung, Anweisung des Verwalters, Restbetrag).

Zitate:
* **§ 99 EO:**
  * § 99 Abs 1: „Sobald der Kostenvorschuss erlegt ist, hat das Exekutionsgericht einen Verwalter zu bestellen und den Verpflichteten zu verständigen, dass er sich jeder Verwaltungshandlung, insbesondere jeder Verfügung über die von der Exekution betroffenen Erträgnisse, zu enthalten habe und sich an der Geschäftsführung des Verwalters gegen dessen Willen nicht beteiligen dürfe.“
  * § 99 Abs 2 Satz 1: „Der Beschluss nach Abs. 1 ist dem betreibenden Gläubiger, dem Verpflichteten, dem Verwalter und den öffentlichen Organen, die zur Eintreibung der von der Liegenschaft zu entrichtenden Steuern samt Zuschlägen, Vermögensübertragungsgebühren und sonstigen öffentlichen Abgaben berufen sind, zuzustellen und unter Angabe der Person des Verpflichteten und der zu verwaltenden Liegenschaft in der Ediktsdatei öffentlich bekannt zu machen.“
  * § 99 Abs 2 Satz 2: „Zugleich hat das Exekutionsgericht dem Verpflichteten aufzutragen, die Liegenschaft dem Verwalter zu übergeben.“
  * § 99 Abs 2 Satz 3: „Wurde die Zwangsverwaltung hinsichtlich eines Liegenschaftsanteils, mit dem nicht Wohnungseigentum verbunden ist, bewilligt, so sind auch die übrigen Miteigentümer zu verständigen.“
  * § 99 Abs 3: „Kommt der Verpflichtete dem Auftrag nach Abs. 2 nicht nach, so kann das Exekutionsgericht auf Ersuchen des Verwalters anordnen, dass die Liegenschaft dem Verwalter durch das Vollstreckungsorgan zur Verwaltung und Einziehung der Erträgnisse übergeben wird.“
* **§ 99a EO:**
  * § 99a: „Die Enthebung und die Bestellung eines anderen Verwalters sind öffentlich bekanntzumachen.“
* **§ 99b EO:**
  * § 99b: „Die Zwangsverwaltung ist, vorbehaltlich der Anwendung des § 14, § 27 Abs. 1 und § 41 Abs. 2, aufzuschieben, wenn zur Hereinbringung derselben Forderung Exekution auf wiederkehrende Geldforderungen geführt wird und der pfändbare Betrag voraussichtlich ausreichen wird, die hereinzubringende Forderung samt Nebengebühren im Lauf eines Jahres zu tilgen.“
* **§ 99c EO:**
  * § 99c Satz 1: „Bei Aufschiebung der Zwangsverwaltung nach § 45a werden bereits vollzogene Exekutionsakte aufgehoben.“
  * § 99c Satz 2: „Der Pfandrang bleibt erhalten; die bücherliche Löschung der Anmerkung ist nicht zu veranlassen.“
  * § 99c Satz 3: „Im Übrigen ist § 130 sinngemäß anzuwenden; der Zwangsverwalter ist zu entheben.“
* **§ 100 EO:**
  * § 100 Abs 1: „Wenn das Exekutionsgericht, bevor ein Verwalter ernannt ist, davon verständigt wird (§ 99 Abs. 1), dass die Zwangsverwaltung noch einem anderen Gläubiger bewilligt wurde, so ist dem zu ernennenden Verwalter aufzutragen, die Verwaltung auch zu Gunsten dieses letzteren Gläubigers zu führen.“
  * § 100 Abs 2: „Wird einem Gläubiger die Zwangsverwaltung einer Liegenschaft bewilligt, für die bereits in einem anderen Zwangsverwaltungsverfahren ein Verwalter ernannt ist, so hat das Exekutionsgericht keinen neuen Verwalter zu bestellen, sondern dem bereits bestellten Verwalter aufzutragen, die Verwaltung auch zu Gunsten des neu hinzugekommenen Gläubigers zu führen.“
  * § 100 Abs 3: „Vom Beitritt ist neben dem neuen Gläubiger auch der Verpflichtete zu verständigen.“
* **§ 101 EO:**
  * § 101 Satz 1: „Wird die Zwangsverwaltung nicht beim Vollzugsgericht beantragt und ist die Zwangsverwaltung nach dem Stand des Grundbuchs undurchführbar, so hat das zur Entscheidung über den Exekutionsantrag berufene Gericht – wenn das Hindernis beseitigt werden kann – dem betreibenden Gläubiger aufzutragen, innerhalb einer nach Ermessen zu bestimmenden Frist die Beseitigung des wahrgenommenen Hindernisses darzutun.“
  * § 101 Satz 2: „Nach fruchtlosem Ablauf dieser Frist ist der Exekutionsantrag abzuweisen.“
  * § 101 Satz 3: „Ergibt sich das Hindernis erst aus dem für das Vollzugsgericht maßgebendem Grundbuchsstand, so ist die Zwangsverwaltung, wenn das Hindernis beseitigt werden kann, nach fruchtlosem Ablauf der Frist, sonst sofort von Amts wegen einzustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 99 (16 Treffer, nur die ersten zehn gelesen, die übrigen sechs nicht), § 99a (0 Treffer), § 99b (0 Treffer), § 99c (0 Treffer), § 100 (0 Treffer), § 101 (3 Treffer, alle gelesen). 0 Treffer heißt nur, dass unter der Norm im RIS (Justiz) nichts verzeichnet ist. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 99, OGH **RS0002852** (`ECLI:AT:OGH0002:1982:RS0002852`, 3Ob54/81; 5Ob303/98i; 5Ob12/02d; 3Ob131/18p; 2018-08-14): »Nach Bewilligung der Zwangsverwaltung einer Liegenschaft (Zustellung des Vollzugsbeschlusses des Exekutionsgerichtes) kann der Verpflichtete eine Abtretung (Verpfändung) von Hauptmietzinsen der Liegenschaft nicht mehr rechtsgültig vornehmen; dies kann nach § 112 Abs 1 EO während der Zwangsverwaltung nur der Zwangsverwalter mit Genehmigung des Exekutionsgerichtes. Nach der Bewilligung der Zwangsverwaltung, aber vor der Einführung des Zwangsverwalters, kann zwar noch der Verpflichtete eine Abtretung der Hauptmietzinse, rechtsgültig vornehmen, jedoch ist dazu Genehmigung des Exekutionsgerichtes notwendig.« Einordnung: Über den Wortlaut hinaus (Genehmigung des Exekutionsgerichts vor der Einführung); gerechnet in `enthaltungNach99` mit `Handlung99.abtretungVonMietzinsen` (siehe Spannungen).
* § 99, OGH **RS0002823** (`ECLI:AT:OGH0002:1955:RS0002823`, 1Ob343/55; 7Ob27/56; 9ObA85/91; 1Ob23/01s; 1Ob229/00h; 8ObS6/05y; 9Ob10/10a; 6Ob101/15v; 7Ob50/18f; 2018-05-24): »Eine vor Einführung des Zwangsverwalters (nach Bewilligung der Zwangsverwaltung) durch den Verpflichteten eingebrachte Klage, die Ansprüche der zwangsverwalteten Masse betrifft, ist nicht nichtig, sondern fortzusetzen, wobei das Klagebegehren dahingehend zu modifizieren ist, dass der Klagsbetrag zu Handen des Zwangsverwalters zu bezahlen sei.« Einordnung: Prozessführung des Verpflichteten vor der Einführung des Verwalters (§ 109); nicht modelliert.
* § 99, OGH **RS0120508** (`ECLI:AT:OGH0002:2006:RS0120508`, 3Ob278/05m; 3Ob258/08z; 2008-12-17): »Die in § 99 Abs 1 EO vorgesehene Verständigung des Verpflichteten, dass er sich jeder Verfügung über die von der Exekution betroffenen Gegenstände zu enthalten habe und sich an der Geschäftsführung des Verwalters gegen dessen Willen nicht beteiligen dürfe, hat für die Zwangsverwaltung keine eigene Wirkung, sondern nur die Bedeutung einer Belehrung. Die Befugnis des Verwalters zur Verwaltung beginnt gemäß § 109 Abs 1 EO erst mit der Übergabe der Liegenschaft an den Verwalter, dies aber unabhängig davon, ob dem Verpflichteten die Exekutionsbewilligung und die erwähnte Verständigung zugestellt wurden.« Einordnung: Über den Wortlaut hinaus (siehe Spannungen); gerechnet in `enthaltungNach99` (ab der Übergabe `besteht`, unabhängig von der Zustellung).
* § 99, OGH **RS0002837** (`ECLI:AT:OGH0002:1987:RS0002837`, 3Ob71/87 (3Ob72/87); 5Ob303/98i; 3Ob14/08t; 2008-05-08): »Nach Wirksamwerden der einstweiligen Verwaltung iSd §§ 158 ff EO (spätestens ab der Zustellung des Verfügungsverbotes nach § 99 Abs 1 EO) kann der Verpflichtete keine auch für den Ersteher verbindlichen Bestandverträge mehr abschließen. Der Abschluss neuer Bestandverträge obliegt gem § 109 Abs 2 und 3 EO ausschließlich dem einstweiligen Verwalter.« Einordnung: Betrifft die einstweilige Verwaltung im Versteigerungsverfahren (§§ 158 ff) und Bestandverträge mit Wirkung für den Ersteher; nicht modelliert, keine Analogie gezogen.
* § 99, OGH **RS0120507** (`ECLI:AT:OGH0002:2006:RS0120507`, 3Ob278/05m; 2006-01-25): »In der Zwangsverwaltung bewirkt die nach Bestellung des Zwangsverwalters wirksam gewordene Aufschiebung, wenn nicht auch die Aufhebung der Bestellung nach § 43 Abs 2 EO bewilligt wird, nicht, dass sich der Zwangsverwalter ab nun der Verwaltung zu enthalten hätte und die Verwaltung wieder an den Verpflichteten zurück fiele. Die Aufschiebung hat nur die Wirkung, dass der Verwaltungserlös nicht zu verteilen und auszufolgen ist, ansonsten muss der Zwangsverwalter seine Tätigkeit fortsetzen. Diese eingeschränkte Wirkung der Aufschiebung tritt aber nur dann ein, wenn der Zwangsverwalter bereits wirksam bestellt wurde. Diese Bestellung erfolgt nicht bereits mit der Exekutionsbewilligung, sondern erst mit der Übergabe der Liegenschaft an den Verwalter. Bis dahin übt der Verpflichtete die Verwaltung der Liegenschaft auch dann aus, wenn ihm die in § 99 Abs 1 EO vorgesehene Verständigung, sich jeder Verfügung zu enthalten, bereits zugestellt wurde. Eine nach der Bestellung, aber vor der Einführung des Zwangsverwalters (§ 109 Abs 1 EO) bewilligte Aufschiebung der Exekution gemäß § 42 Abs 1 Z 5 EO hindert die Einführung des Zwangsverwalters und die Übergabe der Liegenschaft an ihn.« Einordnung: Bis zur Übergabe verwaltet der Verpflichtete (`enthaltungNach99`, siehe Spannungen); Wirkung der Aufschiebung auf den Verwalter in `nachAufschiebung99` (die Einführung hindert nach dem Rechtssatz die Aufschiebung nach § 42 Abs 1 Z 5, für andere Gründe Analogie).
* § 99, OGH **RS0002857** (`ECLI:AT:OGH0002:1961:RS0002857`, 1Ob441/61; 1Ob446/61; 3Ob310/98d; 1Ob23/01s; 1Ob229/00h; 9Ob148/03k; 2004-05-26): »Die Bestellung eines Zwangsverwalters für dem Miteigentumsanteil eines Miteigentümers schaltet diesen bei allen ordentlichen und außerordentlichen Verwaltungsmaßnahmen aus. Der Antrag des Verpflichteten auf Benützungsregelung muß während der Dauer der Zwangsverwaltung erfolglos bleiben.« Einordnung: Folgerung für die Zeit ab der Übergabe (wirksame Bestellung nach RS0120507): `enthaltungNach99` `besteht` für jede Verwaltungshandlung; die Benützungsregelung ist nicht modelliert.
* § 99, OGH **RS0002829** (`ECLI:AT:OGH0002:1956:RS0002829`, 7Ob27/56; 9ObA85/91; 1Ob229/00h; 2001-05-29): »Kein Verlust der Prozeßfähigkeit eines Gewerbetreibenden durch Zwangsverwaltung seines Unternehmens.« Einordnung: Prozessfähigkeit bleibt (ebenso RS0114866 zu § 103); nicht modelliert.
* § 99, OGH **RS0002866** (`ECLI:AT:OGH0002:1982:RS0002866`, 3Ob54/81; 1Ob1521/96; 1996-06-04): »Mietzinse eines Hauses, über die der Hauseigentümer nach § 42 Abs 2 MG zu Instandhaltungszwecken rechtsgültig verfügt hat, sind im Sinn der Exekutionsordnung nicht als Nutzungen, Einkünfte oder Erträgnisse in Durchführung einer Zwangsverwaltung der Liegenschaft anzusehen.« Einordnung: Rechtssatz zu früherer Rechtslage (§ 42 Abs 2 MG, vor dem MRG); nicht modelliert.
* § 99, OGH **RS0010765** (`ECLI:AT:OGH0002:1993:RS0010765`, 5Ob1071/93; 1993-10-12): »Gemäß § 109 Abs 1 EO treten die dem Verwalter zustehenden geschäftlichen Befugnisse und Berechtigungen mit der Übergabe der Liegenschaft an ihn in Kraft. Sowohl deswegen als auch nach der Bestimmung des § 132 Z 1 EO, die ein Rekursrecht gegen Beschlüsse nach § 110 EO ( Aufforderung an Dritte, denen Leistungen an den Verpflichteten obliegen, die rückständigen sowie die bis zur Einstellung der Zwangsverwaltung fällig werdenden Leistungen an den Verwalter zu entrichten ) ausschließt, steht dem bestellten Verwalter, dem die Liegenschaft noch nicht übergeben wurde, kein Rekursrecht gegen einen - gar nicht an ihn gerichteten und seine Rechtsstellung nicht beeinträchtigenden - Beschluß gem § 110 EO zu.« Einordnung: Betrifft §§ 109, 110 und 132 (Rekurs des Verwalters vor der Übergabe); nicht modelliert; stützt, dass die Befugnisse mit der Übergabe beginnen (`enthaltungNach99`).
* § 99, OGH **RS0002833** (`ECLI:AT:OGH0002:1971:RS0002833`, 3Ob81/71; 3Ob67/79; 3Ob99/86; 1986-10-22): »Gegen den Beschluß über die Ernennung des Zwangsverwalters ist ein Rekurs unzulässig.« Einordnung: Rechtssatz zu früherer Fassung (Entscheidungen 1971 bis 1986), deckt sich mit dem geltenden § 79 Abs 3 über § 79 Abs 4: Quelle, kein eigener Rechtsprechungssatz (`rekurs99_bestellung`).
* § 101, OGH **RS0125447** (`ECLI:AT:OGH0002:2009:RS0125447`, 3Ob153/09k; 3Ob180/09f; 3Ob33/16y; 2017-02-22): »Im Zwangsversteigerungsverfahren kommt es zu keinem Parteiwechsel, wenn nach Anmerkung der Einleitung der Zwangsversteigerung im Rang einer vorrangigen Anmerkung der Rangordnung der beabsichtigten Veräußerung anstelle der verpflichteten Partei ein neuer Eigentümer im Grundbuch einverleibt wird, sofern nicht zugunsten des betreibenden Gläubigers für die betriebene Forderung ein der Ranganmerkung vorrangiges Pfandrecht besteht. Abgesehen von diesem Ausnahmefall besteht daher auch kein Anlass für eine Berichtigung der Bezeichnung der verpflichteten Partei.« Einordnung: Betrifft die Zwangsversteigerung (Parteiwechsel bei Ranganmerkung), nicht die Zwangsverwaltung; nicht modelliert.
* § 101, OGH **RS0125449** (`ECLI:AT:OGH0002:2009:RS0125449`, 3Ob153/09k; 2009-09-30): »Das Exekutionsgericht hat im Sinn des § 137 Abs 3 iVm § 101 EO vor der Einstellung des Verfahrens wegen Undurchführbarkeit zu versuchen, abzuklären, ob zugunsten des betreibenden Gläubigers ein im Rang der Ranganmerkung vorgehendes Pfandrecht für die betriebene Forderung einverleibt ist; es wird als meist den betreibenden Gläubiger aufzufordern haben, das Hindernis für die Fortführung der Exekution (Titel gegen einen andern als den nunmehrigen Eigentümer) durch den Nachweis eines solchen Pfandrechts binnen angemessener Frist zu beseitigen.« Einordnung: Zur Zwangsversteigerung (§ 137 Abs 3 iVm § 101); deckt sich in Analogie mit Satz 3 (Frist zur Beseitigung, `einstellung101`); die Pflicht zur Abklärung ist nicht modelliert.
* § 101, OGH **RS0002868** (`ECLI:AT:OGH0002:1989:RS0002868`, 5Ob50/88; 1989-03-31): »Nach der im Versteigerungsverfahren anzuwendenden Spezialbestimmung des § 134 Abs 3 EO iVm § 101 EO darf das Buchgericht - wenn es der Meinung ist, das Versteigerungsverfahren wäre wegen des eingetragenen Belastungs- und Veräußerungsverbotes undurchführbar - die Anmerkung der Einleitung des Versteigerungsverfahrens nicht ablehnen. Es hat vielmehr die begehrte Anmerkung vorzunehmen und sich darauf zu beschränken, das Exekutionsgericht - wie in den §§ 134 Abs 3 und 136 Abs 4 EO vorgesehen - vom Bestehen des vermeintlichen bücherlichen Hindernisses zu verständigen. Diese hätte dann zu entscheiden gehabt, ob das Hindernis zu beheben oder das Verfahren einzustellen ist.« Einordnung: Zur Zwangsversteigerung (§ 134 Abs 3 iVm § 101); dass das Exekutionsgericht über Beseitigung oder Einstellung entscheidet, deckt sich in Analogie mit Satz 3 (`einstellung101`); die Pflicht des Buchgerichts zur Anmerkung ist nicht modelliert.

## Spannungen

### Die Verständigung nach § 99 Abs 1 ist nur Belehrung; die Verwaltung wechselt erst mit der Übergabe
**Art:** Einschränkung

**Wortlaut:** § 99 Abs 1 EO: „Sobald der Kostenvorschuss erlegt ist, hat das Exekutionsgericht einen Verwalter zu bestellen und den Verpflichteten zu verständigen, dass er sich jeder Verwaltungshandlung, insbesondere jeder Verfügung über die von der Exekution betroffenen Erträgnisse, zu enthalten habe und sich an der Geschäftsführung des Verwalters gegen dessen Willen nicht beteiligen dürfe.“ (`NOR40096257`)

**Rechtsprechung:** OGH RS0120508, 3Ob278/05m, 2008-12-17: »Die in § 99 Abs 1 EO vorgesehene Verständigung des Verpflichteten, dass er sich jeder Verfügung über die von der Exekution betroffenen Gegenstände zu enthalten habe und sich an der Geschäftsführung des Verwalters gegen dessen Willen nicht beteiligen dürfe, hat für die Zwangsverwaltung keine eigene Wirkung, sondern nur die Bedeutung einer Belehrung.«

**Modell:** `enthaltungNach99` rechnet beide Sichten: Nach dem Wortlaut hat sich der Verpflichtete ab der Zustellung der Verständigung zu enthalten; nach der Rechtsprechung (RS0120508, RS0120507) verwaltet er bis zur Übergabe an den Verwalter selbst, ab der Übergabe ist er ausgeschaltet; eine Abtretung von Hauptmietzinsen nach der Zustellung und vor der Einführung braucht die Genehmigung des Exekutionsgerichts (RS0002852). `enthaltung99_wortlaut_und_rechtsprechung` zeigt den Unterschied (zugestellt, nicht übergeben: `offen`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Sobald‘ (§ 99 Abs 1):** § 99 allein sagt nicht, dass vor dem Erlag nicht bestellt werden darf (`bestellungNach99`: ‚nicht geregelt‘); den Ausschluss bringt § 79 Abs 1 Satz 2 über § 79 Abs 4 (`bestellung99`, `bestellung99_mit_79`).
* **Vorbehalt des § 99b:** ‚vorbehaltlich der Anwendung des § 14, § 27 Abs. 1 und § 41 Abs. 2‘ sagt nicht, wie die Bestimmungen zusammenwirken. Das Modell lässt § 99b zurücktreten, wenn das Gericht eine von ihnen anwendet (Tatsache, `Vorbehalt99b`); ob es sie anwenden darf, rechnen `Bewilligung7.beschraenkung14`, `Vollzugsort25b.umfang27` und `Einstellung39.ueberdeckung41`.
* **‚voraussichtlich … im Lauf eines Jahres‘ (§ 99b):** Die Prognose des pfändbaren Betrags und der Beginn des Jahres sind Eingabe; `aufschiebung99b_existenzminimum` rechnet ein Beispiel mit gleichbleibendem Monatsbezug.
* **‚§ 130 sinngemäß‘ (§ 99c Satz 3):** Statt der Rechtskraft des Einstellungsbeschlusses gilt die des Aufschiebungsbeschlusses (Tatsache); ‚Im Übrigen‘ greift erst nach Satz 2, deshalb keine Löschung der Anmerkung, obwohl § 130 sie verlangt (`folge99c_beispiele`). Im Übrigen rechnet `folge130` wie das Original `Einstellung128.einstellungsfolge130` (Superädifikat ohne bücherliche Anmerkung, Anweisung zur Verständigung nur bei nach § 110 Aufgeforderten, Herausgabe nur bei einem Restbetrag).
* **Neubestellung nach der Enthebung (§ 99c Satz 3):** Ob nach der Enthebung wegen der Aufschiebung § 80c Abs 4 Satz 1 über § 79 Abs 4 eine Neubestellung verlangt oder § 99c ‚anderes‘ anordnet, sagt der Text nicht: Lesart als Eingabe (`Lesart99c`, `neubestellung99c_lesarten`).
* **Eigener Verwalter vor der Ernennung (§ 100 Abs 1):** Abs 1 verlangt den Auftrag an den zu ernennenden Verwalter, schließt aber nicht ausdrücklich aus, für den anderen Gläubiger einen eigenen zu bestellen (‚nicht geregelt‘, `beitritt100`); ausdrücklich ausgeschlossen ist das erst nach der Ernennung (Abs 2).
* **‚fruchtloser Ablauf‘ (§ 101 Satz 2 und 3):** Ein Dartun nach dem Ende der Frist macht den Ablauf nach dem Modell nicht fruchtbar (wie `Saeumnis55a.fristVersaeumt56`); ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO über § 78 Abs 1 EO (Verfahrensfrist, `Fristart78.ende78`). Satz 3 nennt ‚der Frist‘ ohne eigenen Auftrag; das Modell liest sie als die Frist des Satzes 1 und rechnet sie wie in Satz 2 (`einstellung101`, `einstellung101_wie_abweisung101`).

## Befunde

Das Modul `Bestellung99` bildet §§ 99 bis 101 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Bestellung mit § 79 (`bestellung99_mit_79`, `bestellung99_wie_79`):** Für alle Eingaben ist der Zwangsverwalter genau mit Erlag des Vorschusses zu bestellen und ohne ihn ausgeschlossen, wie `Verwalter79.bestellung79` mit einer vorsehenden Bestimmung; § 99 allein schweigt ohne Erlag.
* **Rekurs (`rekurs99_bestellung`):** Für alle Sichten und Wertungen ist der Rekurs gegen die Bestellung des Zwangsverwalters über § 79 Abs 3 und 4 ausgeschlossen (deckt sich mit RS0002833).
* **Bekanntmachung (`bekanntmachung99_wie_71`, `bekanntmachung99_beispiele`):** Bestellung, Enthebung und Bestellung eines anderen Verwalters werden für alle Wege wie ein Edikt nach § 71 bekanntgemacht, das kein Versteigerungsedikt ist: in der Ediktsdatei, nicht in Zeitungen.
* **Enthaltung (`enthaltung99_wortlaut_und_rechtsprechung`, `enthaltung99_nach_uebergabe`):** Nach der Rechtsprechung ist der Verpflichtete für alle Handlungen ab der Übergabe ausgeschaltet, auch ohne Zustellung; zwischen Zustellung und Übergabe weichen die Sichten ab.
* **Aufschiebung und § 43 (`nachAufschiebung99_beispiele`; Abgleich ohne eigenen Satz):** Nach der Übergabe setzt der Verwalter nach RS0120507 die Verwaltung fort, solange nicht auch die Aufhebung der Bestellung nach § 43 Abs 2 bewilligt ist; das passt zu § 43 Abs 1, nach dem der Vollzug einstweilen bestehen bleibt (`Aufschiebung42.bestehenBleiben43`). `nachAufschiebung99` nimmt die Übergabe als Tatsache, nicht als Tag, und rechnet daher nicht aus denselben Eingaben.
* **Aufschiebung nach § 99b (`aufschiebung99b_grenze`, `aufschiebung99b_existenzminimum`, `aufschiebung99b_monoton`):** Forderung 10 000 Euro samt 500 Euro: 10 500 Euro voraussichtlich pfändbar genügen, ein Cent weniger nicht. Mit 3 000 Euro Monatsgrundlage ohne Unterhaltspflicht sind 14 212,80 Euro im Jahr pfändbar (`Existenzminimum.pfaendbar`), mit einer Unterhaltspflicht reicht derselbe Bezug für 14 212,80 Euro nicht. Für alle Beträge gilt: Wer bei einem Betrag aufzuschieben hat, auch bei jedem höheren.
* **§ 99c und § 43 (`folge99c_und_43`, `folge99c_beispiele`):** Bei der Aufschiebung nach § 45a werden vollzogene Akte aufgehoben, wo § 43 Abs 1 sie bestehen ließe; der Ausschluss der Löschung (Satz 2) geht der Löschung nach § 130 vor (die Folge liest die übrigen Tatsachen nicht).
* **Beitritt (`bestellungMitBeitritt100_vorrang`, `bestellungMitBeitritt100_beispiel`):** Für alle Eingaben ist nach der Ernennung eines Verwalters kein neuer zu bestellen, auch mit Erlag des Vorschusses; sonst gilt `bestellung99`.
* **Undurchführbarkeit (`abweisung101_feiertag`, `einstellung101_feiertag`, `einstellung101_nach_ablauf`, `einstellung101_wie_abweisung101`):** Auftrag zugestellt am 24. 11. 2026, 14 Tage: Abweisung am 8. 12. (Feiertag) und am 9. 12. nicht, ab 10. 12. Einstellung nach Satz 3 mit derselben Frist: am 10. 12., nicht beseitigbar sofort (`einstellung101_feiertag`). Für alle Wertungen der Beseitigbarkeit ist nach fruchtlosem Ablauf einzustellen (`einstellung101_nach_ablauf`), und für alle Eingaben fällt die Einstellung auf denselben Tag wie die Abweisung (`einstellung101_wie_abweisung101`).

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ‚kann‘ = Befugnis (`besteht`, sonst ‚nicht geregelt‘); ‚keinen neuen Verwalter‘, ‚ist nicht zu veranlassen‘ = `ausgeschlossen`; Schweigen des Textes = ‚nicht geregelt‘.
* Tage als `KalenderTag`. Erlag, Zustellung, Übergabe, Genehmigung, Auftrag, Ersuchen, Ernennung, Verständigung, Rechtskraft, Gericht des Antrags, angewendeter Vorbehalt, ein anderer Antrag mit Zustimmung des Verpflichteten und ob nach § 110 jemand aufgefordert wurde sind Tatsachen; der Restbetrag aus der Schlussrechnung ist Eingabe in Cent; das Exekutionsobjekt (Anteil ohne Wohnungseigentum) kommt als `Zwangsverwaltung97.Gegenstand97`; Undurchführbarkeit, Beseitigbarkeit und ob das Gesetz bei Anteil und Baurecht anderes bestimmt (§ 131, für die Löschung der Anmerkung) sind Wertungen; der Ablauf der Frist rechnet aus Zustellung, Tagen und Tag des Dartuns; der voraussichtlich pfändbare Jahresbetrag ist Eingabe (Prognose).
* Unmögliche Eingaben ergeben `none`: Forderung null (`aufschiebung99b`), Frist von null Tagen und Dartun vor der Zustellung (`abweisung101`, `einstellung101`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`. Erster Lauf: 85 Mutanten, 76 gültig, 68 getötet, 8 überlebt, 9 ungültig. Zweiter Lauf nach der Umstellung auf `Zwangsverwaltung97.Gegenstand97`: 84 Mutanten, 74 gültig, 66 getötet, 8 überlebt, 10 ungültig. Alle acht Überlebenden sind gleichwertig:

* `bekanntmachung99` mit Versteigerungsedikt oder Verfügung auf wahr: `Ediktsdatei71.bekanntmachung71` liest das eine nur mit dem anderen; `bekanntmachung99_wie_71` zeigt, dass die Verfügung nichts ändert.
* `enthaltung99` mit verneinter Übergabe oder Genehmigung in der Wortlaut-Sicht: der Wortlaut liest beide nicht.
* `enthaltung99` und `neubestellung99c` mit vertauschten Sichten: `beide5b` ist symmetrisch.
* `bestellungMitBeitritt100` mit Verständigung wahr: für den neuen Verwalter liest `beitritt100` sie nicht.
* `abweisung101` mit vertauschten Wertungen in `auftrag101`: die Konjunktion ist symmetrisch.

Handmutanten (Definitionen ohne Killer oder ohne gültigen Mutanten): `bekanntmachung99` Beitritt auf `besteht` und Weg fest auf die Ediktsdatei, `verstaendigung100` andere auf `besteht` und übrige auf ‚nicht geregelt‘: alle vier getötet.

Nachlauf nach dem Review (Abtretung vor der Zustellung ‚nicht geregelt‘, Frist des § 101 Satz 3 über `Saeumnis55a.fristVersaeumt56`, zwei Sätze gestrichen) mit `--def` für die geänderten und berührten Definitionen (`enthaltungNach99`, `enthaltung99`, `einstellung101`, `folge99c`, `folge130`, `nachAufschiebung99`): 35 Mutanten, 29 gültig, 26 getötet, 3 überlebt, 6 ungültig (Typfehler im Mutanten, keine Störung durch parallele Builds). Die drei Überlebenden sind die oben begründeten gleichwertigen Mutanten von `enthaltung99`.

Nachlauf nach dem Review von Paket 8 (`folge130` wie `Einstellung128.einstellungsfolge130`: Löschung über `Zwangsverwaltung97.anmerkung98`, Anweisung je Art mit der Aufforderung nach § 110, Herausgabe nur bei einem Restbetrag), `--def` für `folge130` und `folge99c`, `-j 1`: 14 Mutanten, 12 gültig, 12 getötet, 0 überlebt, 2 ungültig (Typfehler im Mutanten). Handmutanten unter `~/scratch/eo/tmp-Bestellung99/` mit den drei früheren Fassungen (Löschung stets `besteht`, Anweisung zur Verständigung ohne Aufforderung `besteht`, Herausgabe ohne Restbetrag `besteht`): alle drei brechen `folge99c_beispiele`.

Nachlauf in Paket 9 (`folge130` und `folge99c` mit der Wertung nach § 131 für die Löschung der Anmerkung, neue Beispiele für Baurecht und Anteil in `folge99c_beispiele`), `--def` für beide, `-j 1`: 15 Mutanten, 12 gültig, 12 getötet, 0 überlebt, 3 ungültig (Fehler in einer Definition).

## Nicht modelliert

Alle Stellen der §§ 99 bis 101 sind mit `@key` abgebildet; es gibt keine `@nicht-modelliert`-Stelle. Nicht abgebildet sind die Prozessführung des Verpflichteten vor der Einführung (RS0002823), die einstweilige Verwaltung im Versteigerungsverfahren (RS0002837), die Benützungsregelung unter Miteigentümern (RS0002857), §§ 109, 110 und 132 (RS0010765), die Mietzinse nach dem MG (RS0002866), die Pflicht zur Abklärung vorrangiger Pfandrechte bei der Versteigerung (RS0125449) und die Wirkung der Übergabe durch das Vollstreckungsorgan (Abs 3) über die Befugnis hinaus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 99, 99a, 99b, 99c, 100, 101 EO, OGH RS0120508, RS0120507, RS0002852 | `enthaltung99_wortlaut_und_rechtsprechung`, `bestellung99_wie_79`, `rekurs99_bestellung`, `aufschiebung99b_existenzminimum`, `aufschiebung99b_monoton`, `folge99c_und_43`, `bestellungMitBeitritt100_vorrang`, `abweisung101_feiertag`

namespace AustrianLawLean.EO.Bestellung99

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Ediktsdatei71 (Weg71)

/-! ## Bestellung, Verständigung und Auftrag zur Übergabe (§ 99 Abs 1 und Abs 2 Satz 2) -/

/-- **§ 99 Abs 1 (allein):** ‚Sobald der Kostenvorschuss erlegt ist, hat das Exekutionsgericht einen Verwalter zu bestellen und den Verpflichteten zu verständigen …‘: Ist der Vorschuss erlegt (Tatsache), `besteht` die Pflicht; vorher sagt § 99 allein nichts (‚sobald‘ ohne ‚erst‘ oder ‚nur‘: ‚nicht geregelt‘). Die Sperre vor dem Erlag kommt aus § 79 Abs 1 Satz 2 (`bestellung99`).
    * @key p99/abs1 -/
def bestellungNach99 (vorschussErlegt : Bool) : Ausgang :=
  if vorschussErlegt then .besteht else .nichtGeregelt

/-- **§ 99 Abs 1 und Abs 2 Satz 2 mit § 79 Abs 1 und 4:** Hat das Exekutionsgericht den Zwangsverwalter zu bestellen, den Verpflichteten zu verständigen und ihm ‚zugleich‘ die Übergabe aufzutragen? § 99 Abs 1 ist die Bestimmung, die den Verwalter ‚vorsieht‘ (`Verwalter79.bestellung79`), und § 79 gilt nach Abs 4 für den Zwangsverwalter (`Verwalter79.fuerArt79`); zur Bestellung ordnen §§ 99 ff nichts anderes an (sie wiederholen die Bedingung des Erlags; Wertung des Vorbehalts deshalb `nein`). Mit Erlag `besteht`, ohne Erlag `ausgeschlossen` (‚erst … sobald‘ in § 79 Abs 1 Satz 2). Verständigung und Auftrag zur Übergabe stehen im selben Beschluss (Abs 1: ‚und‘; Abs 2 Satz 2: ‚Zugleich‘) und folgen derselben Bedingung.
    * @key p99/abs1
    * @key p99/abs2/satz2 -/
def bestellung99 (vorschussErlegt : Bool) : Ausgang :=
  Verwalter79.fuerArt79 .zwangsverwalter .nein (Verwalter79.bestellung79 (bestellungNach99 vorschussErlegt) vorschussErlegt)

/-! ## Zustellung, Verständigung und Bekanntmachung (§ 99 Abs 2 Satz 1 und 3, § 99a) -/

/-- Wem der Beschluss nach § 99 Abs 1 zuzustellen ist oder wer zu verständigen ist (§ 99 Abs 2 Satz 1 und 3). -/
inductive Empfaenger99 where
  /-- Der betreibende Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Der Verwalter. -/
  | verwalter
  /-- Die öffentlichen Organe, die zur Eintreibung der von der Liegenschaft zu entrichtenden Steuern, Gebühren und Abgaben berufen sind. -/
  | abgabenorgan
  /-- Die übrigen Miteigentümer der Liegenschaft (Satz 3). -/
  | miteigentuemer
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 99 Abs 2 Satz 1 und 3:** Ist der Beschluss nach Abs 1 dem Empfänger zuzustellen oder ist er zu verständigen? Betreibender Gläubiger, Verpflichteter, Verwalter und die Abgabenorgane: `besteht` (Satz 1). Die übrigen Miteigentümer, wenn die Zwangsverwaltung für einen Liegenschaftsanteil ohne Wohnungseigentum bewilligt wurde (Exekutionsobjekt nach `Zwangsverwaltung97.Gegenstand97`): `besteht` (Satz 3: ‚auch … zu verständigen‘); sonst und für andere sagt Abs 2 nichts.
    * @key p99/abs2/satz1
    * @key p99/abs2/satz3 -/
def zustellung99 (g : Zwangsverwaltung97.Gegenstand97) : Empfaenger99 → Ausgang
  | .miteigentuemer => if g = .anteil false then .besteht else .nichtGeregelt
  | .sonstiger => .nichtGeregelt
  | _ => .besteht

/-- Was öffentlich bekanntzumachen sein könnte (§ 99 Abs 2 Satz 1, § 99a, § 100 Abs 3). -/
inductive Anlass99 where
  /-- Der Beschluss über die Bestellung des Zwangsverwalters (§ 99 Abs 2 Satz 1). -/
  | bestellung
  /-- Die Enthebung des Verwalters (§ 99a). -/
  | enthebung
  /-- Die Bestellung eines anderen Verwalters (§ 99a). -/
  | andererVerwalter
  /-- Der Beitritt eines Gläubigers (§ 100 Abs 3 nennt nur die Verständigung). -/
  | beitritt
  deriving DecidableEq, Repr

/-- **§ 99 Abs 2 Satz 1 und § 99a mit § 71:** Ist der Anlass auf dem Weg öffentlich bekanntzumachen? Bestellung (‚in der Ediktsdatei öffentlich bekannt zu machen‘), Enthebung und Bestellung eines anderen Verwalters (‚sind öffentlich bekanntzumachen‘): wie § 71 für eine Bekanntmachung, die kein Versteigerungsedikt ist (`Ediktsdatei71.bekanntmachung71`): in der Ediktsdatei `besteht`, in Zeitungen oder sonst ‚nicht geregelt‘. Für den Beitritt sagen §§ 99 bis 100 nichts über eine Bekanntmachung.
    * @key p99/abs2/satz1
    * @key p99a/t1 -/
def bekanntmachung99 (a : Anlass99) (w : Weg71) : Ausgang :=
  match a with
  | .beitritt => .nichtGeregelt
  | _ => Ediktsdatei71.bekanntmachung71 w false false

/-! ## Enthaltung des Verpflichteten (§ 99 Abs 1, Rechtsprechung) -/

/-- Welche Handlung der Verpflichtete vornehmen will (§ 99 Abs 1). -/
inductive Handlung99 where
  /-- Eine Verwaltungshandlung (‚jeder Verwaltungshandlung‘). -/
  | verwaltung
  /-- Abtretung oder Verpfändung von Hauptmietzinsen der Liegenschaft, eine Verfügung über die Erträgnisse (OGH RS0002852). -/
  | abtretungVonMietzinsen
  deriving DecidableEq, Repr

/-- **§ 99 Abs 1 (je Sicht):** Hat sich der Verpflichtete der Handlung zu enthalten (`besteht`)? Zustellung der Verständigung, Übergabe der Liegenschaft an den Verwalter und Genehmigung des Exekutionsgerichts sind Tatsachen. Nach dem **Wortlaut** ist er zu verständigen, ‚dass er sich jeder Verwaltungshandlung, insbesondere jeder Verfügung über die … Erträgnisse, zu enthalten habe‘: nach der Zustellung `besteht`, vorher sagt § 99 nichts. Nach der **Rechtsprechung** hat die Verständigung ‚keine eigene Wirkung, sondern nur die Bedeutung einer Belehrung‘ (OGH RS0120508); bis zur Übergabe übt der Verpflichtete die Verwaltung aus (RS0120507: `ausgeschlossen`), ab der Übergabe ist er ausgeschaltet (RS0120508, RS0002857: `besteht`). Die Abtretung von Hauptmietzinsen nach der Zustellung und vor der Einführung des Verwalters ist nur mit Genehmigung des Exekutionsgerichts wirksam (RS0002852: ohne Genehmigung `besteht`, mit ihr `ausgeschlossen`). Für die Abtretung vor der Zustellung sagt RS0002852 nichts (‚nicht geregelt‘).
    * @key p99/abs1 -/
def enthaltungNach99 (s : Sicht5b) (h : Handlung99) (zugestellt uebergeben genehmigt : Bool) : Ausgang :=
  match s with
  | .wortlaut => if zugestellt then .besteht else .nichtGeregelt
  | .rechtsprechung =>
    if uebergeben then .besteht
    else match h with
      | .verwaltung => .ausgeschlossen
      | .abtretungVonMietzinsen =>
        if !zugestellt then .nichtGeregelt
        else if genehmigt then .ausgeschlossen else .besteht

/-- **§ 99 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p99/abs1 -/
def enthaltung99 (h : Handlung99) (zugestellt uebergeben genehmigt : Bool) : Ausgang :=
  beide5b (enthaltungNach99 .wortlaut h zugestellt uebergeben genehmigt) (enthaltungNach99 .rechtsprechung h zugestellt uebergeben genehmigt)

/-! ## Übergabe durch das Vollstreckungsorgan (§ 99 Abs 3) -/

/-- **§ 99 Abs 3:** Kann das Exekutionsgericht anordnen, dass die Liegenschaft dem Verwalter durch das Vollstreckungsorgan übergeben wird? Wurde der Auftrag nach Abs 2 Satz 2 erteilt, ist der Verpflichtete ihm nicht nachgekommen und ersucht der Verwalter darum (Tatsachen): Befugnis (`besteht`, ‚kann‘); sonst sagt Abs 3 nichts.
    * @key p99/abs2/satz2
    * @key p99/abs3 -/
def uebergabeDurchOrgan99 (auftragErteilt nachgekommen ersuchenDesVerwalters : Bool) : Ausgang :=
  if auftragErteilt && !nachgekommen && ersuchenDesVerwalters then .besteht else .nichtGeregelt

/-! ## Wirkung einer Aufschiebung auf die Verwaltung (OGH RS0120507) -/

/-- Was der Zwangsverwalter während einer Aufschiebung tun könnte (OGH RS0120507). -/
inductive Taetigkeit99 where
  /-- Die Verwaltung fortsetzen. -/
  | verwaltung
  /-- Den Verwaltungserlös verteilen und ausfolgen. -/
  | verteilung
  /-- Eingeführt werden und die Liegenschaft übernehmen. -/
  | einfuehrung
  deriving DecidableEq, Repr

/-- **OGH RS0120507 (zu § 99, mit §§ 42 und 43):** Ist die Tätigkeit während einer Aufschiebung zu verrichten (`besteht`) oder ausgeschlossen? Ist auch die Aufhebung der Bestellung nach § 43 Abs 2 bewilligt (Tatsache): `ausgeschlossen` (Folgerung: der Rechtssatz nimmt diesen Fall aus). Sonst nach der Übergabe (die Bestellung ist dann wirksam): Verwaltung fortsetzen `besteht`, Verteilung `ausgeschlossen`, die Einführung ist geschehen (‚nicht geregelt‘). Vor der Übergabe hindert die Aufschiebung die Einführung (`ausgeschlossen`; der Rechtssatz nennt die Aufschiebung nach § 42 Abs 1 Z 5, für andere Gründe Analogie), und die Verwaltung übt der Verpflichtete aus (`ausgeschlossen`); über die Verteilung sagt der Rechtssatz dort nichts.
    * Keine Stelle des Gesetzes; Rechtssatz zu § 99. -/
def nachAufschiebung99 (uebergeben aufhebungBewilligt : Bool) (t : Taetigkeit99) : Ausgang :=
  if aufhebungBewilligt then .ausgeschlossen
  else if uebergeben then
    match t with
    | .verwaltung => .besteht
    | .verteilung => .ausgeschlossen
    | .einfuehrung => .nichtGeregelt
  else
    match t with
    | .verteilung => .nichtGeregelt
    | _ => .ausgeschlossen

/-! ## Aufschiebung bei Exekution auf wiederkehrende Geldforderungen (§ 99b) -/

/-- Welcher Vorbehalt des § 99b angewendet wird (Tatsache: das Gericht wendet die Bestimmung an). -/
inductive Vorbehalt99b where
  /-- § 14: Beschränkung der Bewilligung auf einzelne Exekutionsmittel (`Bewilligung7.beschraenkung14`). -/
  | p14
  /-- § 27 Abs 1: kein Vollzug über das Notwendige hinaus (`Vollzugsort25b.umfang27`). -/
  | p27
  /-- § 41 Abs 2: Einschränkung wegen Überdeckung (`Einstellung39.ueberdeckung41`). -/
  | p41
  deriving DecidableEq, Repr

/-- **§ 99b:** Ist die Zwangsverwaltung aufzuschieben? Wenn zur Hereinbringung derselben Forderung Exekution auf wiederkehrende Geldforderungen geführt wird (Tatsache) und der pfändbare Betrag voraussichtlich ausreicht, ‚die hereinzubringende Forderung samt Nebengebühren im Lauf eines Jahres zu tilgen‘: der voraussichtlich im Lauf eines Jahres pfändbare Betrag (Prognose, Eingabe in Cent; etwa aus `Existenzminimum.pfaendbar`) mindestens Forderung samt Nebengebühren: Pflicht (`besteht`). ‚vorbehaltlich der Anwendung des § 14, § 27 Abs. 1 und § 41 Abs. 2‘: Wendet das Gericht eine dieser Bestimmungen an, tritt § 99b zurück (‚nicht geregelt‘: es gilt die angewendete Bestimmung). Fehlt eine Voraussetzung, sagt § 99b nichts (kein ‚nur‘). Forderung null: `none`.
    * @key p99b/t1 -/
def aufschiebung99b (wiederkehrendeExekution : Bool) (pfaendbarImJahr forderung nebengebuehren : Nat)
    (vorbehalt : Option Vorbehalt99b) : Option Ausgang :=
  if forderung = 0 then none
  else if wiederkehrendeExekution && decide (forderung + nebengebuehren ≤ pfaendbarImJahr) then
    match vorbehalt with
    | none => some .besteht
    | some _ => some .nichtGeregelt
  else some .nichtGeregelt

/-! ## Aufschiebung nach § 45a (§ 99c) -/

/-- Wozu das Exekutionsgericht den Verwalter anzuweisen hat (§ 130 Abs 2 Satz 2; auch für § 99c Satz 3 und `EO.Einstellung128`). -/
inductive Anweisung130 where
  /-- Zur Übergabe der Liegenschaft an den Verpflichteten. -/
  | uebergabe
  /-- Zur Verständigung der nach § 110 zur Zahlung an den Verwalter aufgeforderten Personen. -/
  | verstaendigungAufgeforderter
  /-- Zur Erstattung der Schlussrechnung. -/
  | schlussrechnung
  deriving DecidableEq, Repr

/-- Die Folgen der Aufschiebung nach § 45a (§ 99c, mit § 130 sinngemäß). -/
inductive Folge99c where
  /-- Bereits vollzogene Exekutionsakte werden aufgehoben (Satz 1). -/
  | aufhebungVollzogenerAkte
  /-- Der Pfandrang bleibt erhalten (Satz 2). -/
  | pfandrangErhalten
  /-- Bücherliche Löschung der Anmerkung (Satz 2; § 130 Abs 2 Satz 2). -/
  | loeschungDerAnmerkung
  /-- Enthebung des Zwangsverwalters (Satz 3). -/
  | enthebung
  /-- Verständigung des Empfängers (§ 130 Abs 1 sinngemäß). -/
  | verstaendigung (e : Empfaenger99)
  /-- Der Verpflichtete erlangt die Befugnis zur Bewirtschaftung, Benützung, Einziehung und Verfügung wieder (§ 130 Abs 2 Satz 1 sinngemäß). -/
  | befugnisDesVerpflichteten
  /-- Anweisung des Verwalters zur Übergabe, zur Verständigung der nach § 110 Aufgeforderten oder zur Schlussrechnung (§ 130 Abs 2 Satz 2 sinngemäß). -/
  | anweisungDesVerwalters (a : Anweisung130)
  /-- Herausgabe des Restbetrags aus der Schlussrechnung an den Verpflichteten (§ 130 Abs 2 Satz 3 sinngemäß). -/
  | herausgabeDesRestbetrags
  deriving DecidableEq, Repr

/-- **§ 130 (sinngemäß über § 99c Satz 3):** Die Folge, wenn der Aufschiebungsbeschluss an die Stelle des Einstellungsbeschlusses tritt. Rechtskraft, Exekutionsobjekt, anderer Antrag des betreibenden Gläubigers mit Zustimmung des Verpflichteten und ob nach § 110 jemand aufgefordert wurde sind Tatsachen; der Restbetrag aus der Schlussrechnung in Cent. Abs 1: Verpflichteter und betreibender Gläubiger stets zu verständigen; Verwalter, Abgabenorgane und die Miteigentümer des § 99 Abs 2 (`zustellung99`) nach Eintritt der Rechtskraft (vorher ‚nicht geregelt‘). Abs 2: mit Rechtskraft erlangt der Verpflichtete die Befugnisse wieder; die ‚bücherliche Löschung der Anmerkung‘ nur, wo § 98 Abs 1 eine bücherliche Anmerkung anordnet (`Zwangsverwaltung97.anmerkung98`; beim Superädifikat ‚nicht geregelt‘; bei Anteil und Baurecht nach § 131 mit der Wertung, ob das Gesetz anderes bestimmt, als Eingabe); den Verwalter anzuweisen zur Übergabe und zur Schlussrechnung stets, zur Verständigung ‚jener Personen, die gemäß § 110 … aufgefordert wurden‘, nur wenn es solche gibt (sonst ‚nicht geregelt‘); ein Restbetrag über null ist dem Verpflichteten herauszugeben, ‚sofern der betreibende Gläubiger mit Zustimmung des Verpflichteten nichts anderes beantragt‘ (sonst und ohne Restbetrag ‚nicht geregelt‘). Rechnet für alle Eingaben wie das Original `Einstellung128.einstellungsfolge130` (`Einstellung128.folge130_wie_99`). Die Sätze 1 und 2 des § 99c sind keine Folgen des § 130 (‚nicht geregelt‘).
    * Keine Stelle des § 99c allein; Verweisziel für `folge99c`. -/
def folge130 (rechtskraeftig : Bool) (g : Zwangsverwaltung97.Gegenstand97) (andersBestimmt : Wertung) (andererAntrag aufgefordert110 : Bool) (restbetrag : Nat) :
    Folge99c → Ausgang
  | .verstaendigung .betreibenderGlaeubiger => .besteht
  | .verstaendigung .verpflichteter => .besteht
  | .verstaendigung .sonstiger => .nichtGeregelt
  | .verstaendigung e => if rechtskraeftig then zustellung99 g e else .nichtGeregelt
  | .befugnisDesVerpflichteten => if rechtskraeftig then .besteht else .nichtGeregelt
  | .loeschungDerAnmerkung => Zwangsverwaltung97.anmerkung98 andersBestimmt g
  | .anweisungDesVerwalters .verstaendigungAufgeforderter => if aufgefordert110 then .besteht else .nichtGeregelt
  | .anweisungDesVerwalters _ => .besteht
  | .herausgabeDesRestbetrags =>
    if restbetrag = 0 then .nichtGeregelt else if andererAntrag then .nichtGeregelt else .besteht
  | _ => .nichtGeregelt

/-- **§ 99c Satz 1 bis 3:** Tritt die Folge ein, wenn die Zwangsverwaltung nach § 45a aufgeschoben wird (Ausgang der Aufschiebung, etwa `Zahlungsvereinbarung45a.aufschiebungBeide45a` mit der Geldforderung)? Satz 1: vollzogene Exekutionsakte werden aufgehoben (`besteht`); Satz 2: der Pfandrang bleibt erhalten (`besteht`), die Löschung der Anmerkung ‚ist nicht zu veranlassen‘ (`ausgeschlossen`); Satz 3: der Zwangsverwalter ist zu entheben (`besteht`), ‚Im Übrigen‘ gilt § 130 sinngemäß (`folge130`); das ‚im Übrigen‘ greift erst nach den Sätzen 1 und 2, deshalb verdrängt Satz 2 die Löschung nach § 130 Abs 2 Satz 2. Ist die Aufschiebung nach § 45a `offen`, ist die Folge `offen` (außer sie wäre ‚nicht geregelt‘); sonst sagt § 99c nichts.
    * @key p99c/t1/satz1
    * @key p99c/t1/satz2
    * @key p99c/t1/satz3 -/
def folge99c (aufschiebung : Ausgang) (rechtskraeftig : Bool) (g : Zwangsverwaltung97.Gegenstand97) (andersBestimmt : Wertung) (andererAntrag aufgefordert110 : Bool)
    (restbetrag : Nat) (f : Folge99c) : Ausgang :=
  let r : Ausgang := match f with
    | .aufhebungVollzogenerAkte => .besteht
    | .pfandrangErhalten => .besteht
    | .loeschungDerAnmerkung => .ausgeschlossen
    | .enthebung => .besteht
    | _ => folge130 rechtskraeftig g andersBestimmt andererAntrag aufgefordert110 restbetrag f
  match aufschiebung with
  | .besteht => r
  | .offen => if r = .nichtGeregelt then .nichtGeregelt else .offen
  | _ => .nichtGeregelt

/-- Ob nach der Enthebung wegen der Aufschiebung nach § 45a ein anderer Verwalter zu bestellen ist (Lesart, keine Voreinstellung). -/
inductive Lesart99c where
  /-- § 80c Abs 4 Satz 1 gilt über § 79 Abs 4 auch hier: Wird der Verwalter enthoben, ist eine andere Person zu bestellen. -/
  | neubestellung
  /-- § 99c Satz 3 ordnet ‚anderes‘ an (§ 79 Abs 4): Die Enthebung beendet die Verwaltung während der Aufschiebung, ohne Neubestellung. -/
  | keineNeubestellung
  deriving DecidableEq, Repr

/-- **§ 99c Satz 3 mit § 80c Abs 4 Satz 1 und § 79 Abs 4 (je Lesart):** Ist nach der Enthebung wegen der Aufschiebung nach § 45a ein anderer Verwalter zu bestellen? Über `Verwalter79.fuerArt79` mit der Enthebung (`Verwalter79.neubestellung80c`): Nach der Lesart `Lesart99c.neubestellung` ordnet § 99c nichts anderes an (`besteht`), nach `Lesart99c.keineNeubestellung` schon (‚nicht geregelt‘).
    * @key p99c/t1/satz3 -/
def neubestellungNach99c (l : Lesart99c) : Ausgang :=
  let anders : Wertung := match l with
    | .neubestellung => .nein
    | .keineNeubestellung => .ja
  Verwalter79.fuerArt79 .zwangsverwalter anders (Verwalter79.neubestellung80c (some .enthoben))

/-- **§ 99c Satz 3 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p99c/t1/satz3 -/
def neubestellung99c : Ausgang :=
  beide5b (neubestellungNach99c .neubestellung) (neubestellungNach99c .keineNeubestellung)

/-! ## Beitritt (§ 100) -/

/-- Was das Exekutionsgericht bei einer weiteren Bewilligung der Zwangsverwaltung derselben Liegenschaft tun könnte (§ 100 Abs 1 und 2). -/
inductive Massnahme100 where
  /-- Einen neuen Verwalter für den hinzukommenden Gläubiger bestellen. -/
  | neuerVerwalter
  /-- Dem zu ernennenden Verwalter auftragen, die Verwaltung auch zugunsten des anderen Gläubigers zu führen (Abs 1). -/
  | auftragAnZuErnennenden
  /-- Dem bereits bestellten Verwalter auftragen, die Verwaltung auch zugunsten des neuen Gläubigers zu führen (Abs 2). -/
  | auftragAnBestellten
  deriving DecidableEq, Repr

/-- **§ 100 Abs 1 und 2:** Ist die Maßnahme zu treffen? Ist schon in einem anderen Verfahren ein Verwalter ernannt (Tatsache, Abs 2): keinen neuen Verwalter (`ausgeschlossen`), dem bestellten auftragen (`besteht`). Ist noch keiner ernannt und wird das Gericht davon verständigt, dass die Zwangsverwaltung noch einem anderen Gläubiger bewilligt wurde (Tatsache, Abs 1): dem zu ernennenden auftragen (`besteht`). Sonst sagt § 100 nichts (auch nicht, ob vor der Ernennung ein eigener Verwalter bestellt werden dürfte).
    * @key p100/abs1
    * @key p100/abs2 -/
def beitritt100 (verwalterErnannt verstaendigt : Bool) : Massnahme100 → Ausgang
  | .neuerVerwalter => if verwalterErnannt then .ausgeschlossen else .nichtGeregelt
  | .auftragAnBestellten => if verwalterErnannt then .besteht else .nichtGeregelt
  | .auftragAnZuErnennenden => if !verwalterErnannt && verstaendigt then .besteht else .nichtGeregelt

/-- **§ 100 Abs 2 mit § 99 Abs 1:** Hat das Exekutionsgericht für den Gläubiger, dem die Zwangsverwaltung bewilligt wurde, einen Verwalter zu bestellen? Ist schon ein Verwalter ernannt, geht Abs 2 vor (‚keinen neuen Verwalter zu bestellen‘: `ausgeschlossen`, auch mit Erlag); sonst wie `bestellung99`.
    * @key p100/abs2 -/
def bestellungMitBeitritt100 (vorschussErlegt verwalterErnannt : Bool) : Ausgang :=
  match beitritt100 verwalterErnannt false .neuerVerwalter with
  | .ausgeschlossen => .ausgeschlossen
  | _ => bestellung99 vorschussErlegt

/-- Wer vom Beitritt zu verständigen sein könnte (§ 100 Abs 3). -/
inductive Person100 where
  /-- Der neue Gläubiger. -/
  | neuerGlaeubiger
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Ein anderer, etwa der bisherige Gläubiger. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 100 Abs 3:** Ist die Person vom Beitritt zu verständigen? ‚neben dem neuen Gläubiger auch der Verpflichtete‘: beide `besteht`; für andere sagt Abs 3 nichts.
    * @key p100/abs3 -/
def verstaendigung100 : Person100 → Ausgang
  | .andere => .nichtGeregelt
  | _ => .besteht

/-! ## Undurchführbarkeit (§ 101) -/

/-- **§ 101 Satz 1:** Hat das zur Entscheidung über den Antrag berufene Gericht dem betreibenden Gläubiger aufzutragen, binnen einer Frist die Beseitigung des Hindernisses darzutun? Voraussetzungen: Die Zwangsverwaltung ist ‚nicht beim Vollzugsgericht beantragt‘ (Tatsache: Gericht des Antrags ungleich dem Vollzugsgericht der Gerichte nach `Zustaendigkeit5b.Gerichte`), sie ist nach dem Stand des Grundbuchs undurchführbar und das Hindernis kann beseitigt werden (je eine Wertung): `besteht`. Sonst sagt Satz 1 nichts. Die Länge der Frist ist Ermessen.
    * @key p101/t1/satz1 -/
def auftrag101 (g : Zustaendigkeit5b.Gerichte) (antragBei : Nat) (undurchfuehrbar beseitigbar : Wertung) : Ausgang :=
  if antragBei = g.vollzug then .nichtGeregelt
  else folgeWenn (Wertung.und undurchfuehrbar beseitigbar)

/-- **§ 101 Satz 2:** Ist der Exekutionsantrag am Tag abzuweisen? ‚Nach fruchtlosem Ablauf dieser Frist‘: Wurde nach Satz 1 aufgetragen (`auftrag101`), dann nach dem Ablauf der Frist ohne Dartun innerhalb der Frist. Die Frist läuft ab der Zustellung des Auftrags; ihr Ende und die Säumnis rechnen wie `Saeumnis55a.fristVersaeumt56` (Tage als Eingabe, Zustelltag zählt nicht, Verschiebung nach § 126 Abs 2 ZPO; ein Dartun nach dem Ende macht den Ablauf nicht fruchtbar). Frist von null Tagen oder Dartun vor der Zustellung: `none`.
    * @key p101/t1/satz2 -/
def abweisung101 (g : Zustaendigkeit5b.Gerichte) (antragBei : Nat) (undurchfuehrbar beseitigbar : Wertung) (k : Fristkalender)
    (zustellung : KalenderTag) (tage : Nat) (dargetan : Option KalenderTag) (tag : KalenderTag) : Option Ausgang :=
  (Saeumnis55a.fristVersaeumt56 .verfahren k zustellung tage dargetan tag).map fun fruchtlos =>
    match auftrag101 g antragBei undurchfuehrbar beseitigbar with
    | .besteht => folgeWenn fruchtlos
    | .offen => if fruchtlos = .nein then .nichtGeregelt else .offen
    | _ => .nichtGeregelt

/-- **§ 101 Satz 3:** Ist die Zwangsverwaltung am Tag von Amts wegen einzustellen? Ergibt sich das Hindernis erst aus dem für das Vollzugsgericht maßgebenden Grundbuchsstand (Tatsache): kann es nicht beseitigt werden (Wertung), ‚sofort‘ (`besteht`; die Frist wird nicht gelesen); kann es beseitigt werden, ‚nach fruchtlosem Ablauf der Frist‘. Die Frist ist die des Satzes 1 zur Beseitigung; ihr Ablauf rechnet wie in `abweisung101` über `Saeumnis55a.fristVersaeumt56` (Zustellung des Auftrags, Tage, Tag des Dartuns als Eingabe). Ist die Beseitigbarkeit offen, ist die Einstellung nur nach fruchtlosem Ablauf sicher, sonst `offen`. Hindernis schon bei der Bewilligung: Satz 3 sagt nichts. Frist von null Tagen oder Dartun vor der Zustellung: `none`.
    * @key p101/t1/satz3 -/
def einstellung101 (erstAusVollzugsstand : Bool) (beseitigbar : Wertung) (k : Fristkalender) (zustellung : KalenderTag) (tage : Nat)
    (dargetan : Option KalenderTag) (tag : KalenderTag) : Option Ausgang :=
  if !erstAusVollzugsstand then some .nichtGeregelt
  else match beseitigbar with
    | .nein => some .besteht
    | .ja => (Saeumnis55a.fristVersaeumt56 .verfahren k zustellung tage dargetan tag).map folgeWenn
    | .offen => (Saeumnis55a.fristVersaeumt56 .verfahren k zustellung tage dargetan tag).map fun fruchtlos =>
        if fruchtlos = .ja then .besteht else .offen

/-! ## Sätze -/

/-- **§ 99 Abs 1 mit § 79 Abs 1 Satz 2 (für alle Eingaben):** Mit Erlag des Kostenvorschusses ist der Zwangsverwalter zu bestellen, ohne Erlag ist die Bestellung ausgeschlossen; § 99 allein sagt ohne Erlag nichts, den Ausschluss bringt § 79. -/
theorem bestellung99_mit_79 (e : Bool) :
    bestellung99 e = (if e then .besteht else .ausgeschlossen) ∧
    bestellungNach99 false = .nichtGeregelt ∧ bestellung99 false = .ausgeschlossen := by
  cases e <;> decide

/-- **Abgleich mit `EO.Verwalter79` (§ 99 Abs 1 und § 79 Abs 1, für alle Eingaben):** Die Bestellung nach § 99 rechnet wie `Verwalter79.bestellung79` mit einer Bestimmung, die den Verwalter vorsieht, und wie die Rechtsfolge des § 79 beim Zwangsverwalter ohne andere Anordnung (`Verwalter79.fuerArt79`). -/
theorem bestellung99_wie_79 (e : Bool) :
    bestellung99 e = Verwalter79.bestellung79 .besteht e ∧
    bestellung99 e = Verwalter79.fuerArt79 .zwangsverwalter .nein (Verwalter79.bestellung79 .besteht e) := by
  cases e <;> decide

/-- **Abgleich mit `EO.Verwalter79` (§ 79 Abs 3 und 4, OGH RS0002833, für alle Sichten und Wertungen):** Gegen den Beschluss über die Bestellung des Zwangsverwalters ist der Rekurs ausgeschlossen (`Verwalter79.rekurs79` über `Verwalter79.fuerArt79` ohne andere Anordnung). -/
theorem rekurs99_bestellung (s : Sicht5b) (w a be r : Wertung) :
    Verwalter79.fuerArt79 .zwangsverwalter .nein (Verwalter79.rekurs79 s .bestellung w a be r) = .ausgeschlossen := by
  rw [Verwalter79.rekurs79_bestellung s .bestellung (Or.inl rfl) w a be r]
  rfl

/-- **§ 99 Abs 2 Satz 1 und 3:** Gläubiger, Verpflichteter, Verwalter und Abgabenorgane erhalten den Beschluss; Miteigentümer nur beim Anteil ohne Wohnungseigentum zu verständigen, bei der Liegenschaft und beim Anteil mit Wohnungseigentum ‚nicht geregelt‘; andere ‚nicht geregelt‘. -/
theorem zustellung99_beispiele :
    zustellung99 .liegenschaft .betreibenderGlaeubiger = .besteht ∧ zustellung99 .liegenschaft .verpflichteter = .besteht ∧
    zustellung99 .liegenschaft .verwalter = .besteht ∧ zustellung99 .liegenschaft .abgabenorgan = .besteht ∧
    zustellung99 (.anteil false) .miteigentuemer = .besteht ∧ zustellung99 .liegenschaft .miteigentuemer = .nichtGeregelt ∧
    zustellung99 (.anteil true) .miteigentuemer = .nichtGeregelt ∧ zustellung99 (.anteil false) .sonstiger = .nichtGeregelt := by decide

/-- **Abgleich mit `EO.Ediktsdatei71` (§ 99 Abs 2 Satz 1, § 99a und § 71, für alle Wege und Verfügungen):** Bestellung, Enthebung und Bestellung eines anderen Verwalters werden wie eine Bekanntmachung nach § 71 bekanntgemacht, die kein Versteigerungsedikt ist; ob das Gericht eine Veröffentlichung in Zeitungen verfügt, ist dafür ohne Wirkung. -/
theorem bekanntmachung99_wie_71 (a : Anlass99) (h : a ≠ .beitritt) (w : Weg71) (v : Bool) :
    bekanntmachung99 a w = Ediktsdatei71.bekanntmachung71 w false v := by
  cases a <;> cases w <;> cases v <;> simp_all [bekanntmachung99, Ediktsdatei71.bekanntmachung71]

/-- **§ 99 Abs 2 Satz 1 und § 99a:** In der Ediktsdatei `besteht`, in Zeitungen ‚nicht geregelt‘; für den Beitritt sagen §§ 99 bis 100 nichts. -/
theorem bekanntmachung99_beispiele :
    bekanntmachung99 .bestellung .ediktsdatei = .besteht ∧ bekanntmachung99 .enthebung .ediktsdatei = .besteht ∧
    bekanntmachung99 .andererVerwalter .ediktsdatei = .besteht ∧ bekanntmachung99 .bestellung .zeitung = .nichtGeregelt ∧
    bekanntmachung99 .andererVerwalter .sonst = .nichtGeregelt ∧ bekanntmachung99 .beitritt .ediktsdatei = .nichtGeregelt := by decide

/-- **Spannung (OGH RS0120508, RS0120507, RS0002852):** Zugestellt, nicht übergeben: nach dem Wortlaut hat sich der Verpflichtete der Verwaltung zu enthalten, nach der Rechtsprechung verwaltet er noch (beide Sichten `offen`). Übergeben ohne Zustellung: Wortlaut ‚nicht geregelt‘, Rechtsprechung `besteht`. Zugestellt und übergeben: beide `besteht`. Abtretung von Mietzinsen nach Zustellung vor Übergabe: ohne Genehmigung beide `besteht`, mit Genehmigung nach der Rechtsprechung `ausgeschlossen`; vor der Zustellung sagen beide Sichten nichts. -/
theorem enthaltung99_wortlaut_und_rechtsprechung :
    enthaltungNach99 .wortlaut .verwaltung true false false = .besteht ∧
    enthaltungNach99 .rechtsprechung .verwaltung true false false = .ausgeschlossen ∧
    enthaltung99 .verwaltung true false false = .offen ∧
    enthaltungNach99 .wortlaut .verwaltung false true false = .nichtGeregelt ∧
    enthaltungNach99 .rechtsprechung .verwaltung false true false = .besteht ∧
    enthaltung99 .verwaltung true true false = .besteht ∧
    enthaltung99 .abtretungVonMietzinsen true false false = .besteht ∧
    enthaltungNach99 .rechtsprechung .abtretungVonMietzinsen true false true = .ausgeschlossen ∧
    enthaltung99 .abtretungVonMietzinsen true false true = .offen ∧
    enthaltungNach99 .rechtsprechung .abtretungVonMietzinsen false false false = .nichtGeregelt ∧
    enthaltungNach99 .rechtsprechung .abtretungVonMietzinsen false false true = .nichtGeregelt ∧
    enthaltungNach99 .wortlaut .abtretungVonMietzinsen false false false = .nichtGeregelt ∧
    enthaltung99 .abtretungVonMietzinsen false false false = .nichtGeregelt := by decide

/-- **Satz (RS0120508, für alle Handlungen und Tatsachen):** Nach der Übergabe sind beide Sichten nie `ausgeschlossen`; nach der Rechtsprechung hat sich der Verpflichtete ab der Übergabe stets zu enthalten, auch ohne Zustellung der Verständigung. -/
theorem enthaltung99_nach_uebergabe (h : Handlung99) (z g : Bool) :
    enthaltungNach99 .rechtsprechung h z true g = .besteht ∧ enthaltung99 h z true g ≠ .ausgeschlossen := by
  cases h <;> cases z <;> cases g <;> decide

/-- **§ 99 Abs 3:** Auftrag erteilt, nicht nachgekommen, Ersuchen des Verwalters: Befugnis; fehlt eines, ‚nicht geregelt‘. -/
theorem uebergabeDurchOrgan99_beispiele :
    uebergabeDurchOrgan99 true false true = .besteht ∧ uebergabeDurchOrgan99 false false true = .nichtGeregelt ∧
    uebergabeDurchOrgan99 true true true = .nichtGeregelt ∧ uebergabeDurchOrgan99 true false false = .nichtGeregelt := by decide

/-- **RS0120507:** Nach der Übergabe Verwaltung fortsetzen, nicht verteilen; vor der Übergabe keine Einführung und keine Verwaltung durch den Verwalter; mit Aufhebung der Bestellung nach § 43 Abs 2 ausgeschlossen. -/
theorem nachAufschiebung99_beispiele :
    nachAufschiebung99 true false .verwaltung = .besteht ∧ nachAufschiebung99 true false .verteilung = .ausgeschlossen ∧
    nachAufschiebung99 true false .einfuehrung = .nichtGeregelt ∧ nachAufschiebung99 false false .einfuehrung = .ausgeschlossen ∧
    nachAufschiebung99 false false .verwaltung = .ausgeschlossen ∧ nachAufschiebung99 false false .verteilung = .nichtGeregelt ∧
    nachAufschiebung99 true true .verwaltung = .ausgeschlossen := by decide

/-- **Grenze (§ 99b):** Forderung 10 000 Euro samt 500 Euro Nebengebühren: voraussichtlich pfändbar 10 500 Euro im Jahr `besteht`, 10 499,99 Euro ‚nicht geregelt‘; mit angewendetem Vorbehalt (je Bestimmung) ‚nicht geregelt‘; ohne Exekution auf wiederkehrende Geldforderungen ‚nicht geregelt‘; Forderung null `none`. -/
theorem aufschiebung99b_grenze :
    aufschiebung99b true 1050000 1000000 50000 none = some .besteht ∧
    aufschiebung99b true 1049999 1000000 50000 none = some .nichtGeregelt ∧
    aufschiebung99b true 1050000 1000000 50000 (some .p14) = some .nichtGeregelt ∧
    aufschiebung99b true 1050000 1000000 50000 (some .p27) = some .nichtGeregelt ∧
    aufschiebung99b true 1050000 1000000 50000 (some .p41) = some .nichtGeregelt ∧
    aufschiebung99b false 1050000 1000000 50000 none = some .nichtGeregelt ∧
    aufschiebung99b true 1050000 0 50000 none = none := by decide

/-- **Abgleich mit `EO.Existenzminimum` (§ 99b mit § 291a):** Monatliche Berechnungsgrundlage 3 000 Euro, mit Sonderzahlungen, ohne Unterhaltspflichten: pfändbar 1 184,40 Euro im Monat, bei gleichbleibendem Bezug (Prognose) 14 212,80 Euro im Jahr. Forderung 13 500 Euro samt 712,80 Euro Nebengebühren: aufzuschieben; ein Cent mehr nicht. Mit einer Unterhaltspflicht (858,60 Euro im Monat) reicht es nicht. -/
theorem aufschiebung99b_existenzminimum :
    Existenzminimum.pfaendbar .monat Existenzminimum.richtsatz2026 true 0 300000 = 118440 ∧
    aufschiebung99b true (12 * Existenzminimum.pfaendbar .monat Existenzminimum.richtsatz2026 true 0 300000) 1350000 71280 none
      = some .besteht ∧
    aufschiebung99b true (12 * Existenzminimum.pfaendbar .monat Existenzminimum.richtsatz2026 true 0 300000) 1350000 71281 none
      = some .nichtGeregelt ∧
    aufschiebung99b true (12 * Existenzminimum.pfaendbar .monat Existenzminimum.richtsatz2026 true 1 300000) 1350000 71280 none
      = some .nichtGeregelt := by decide

/-- **Satz (§ 99b, für alle Beträge):** Ist die Zwangsverwaltung bei einem voraussichtlich pfändbaren Betrag aufzuschieben, dann auch bei jedem höheren. -/
theorem aufschiebung99b_monoton (w : Bool) (p p' f n : Nat) (v : Option Vorbehalt99b) (hp : p ≤ p')
    (h : aufschiebung99b w p f n v = some .besteht) : aufschiebung99b w p' f n v = some .besteht := by
  unfold aufschiebung99b at *
  by_cases hf : f = 0
  · simp [hf] at h
  · simp only [hf, ite_false] at *
    by_cases hw : w = true
    · subst hw
      by_cases hn : f + n ≤ p
      · have : f + n ≤ p' := by omega
        simp [hn, this] at *
        exact h
      · simp [hn] at h
    · simp [hw] at h

/-- **§ 99c (Aufschiebung nach § 45a besteht):** vollzogene Akte aufgehoben, Pfandrang erhalten, keine Löschung der Anmerkung, Enthebung; im Übrigen § 130: Gläubiger und Verpflichteter verständigt, Verwalter erst nach Rechtskraft, Miteigentümer nur beim Anteil ohne Wohnungseigentum; Befugnis des Verpflichteten nach Rechtskraft; Anweisungen zur Übergabe und Schlussrechnung stets, zur Verständigung der nach § 110 Aufgeforderten nur, wenn es sie gibt; beim Superädifikat keine bücherliche Löschung nach § 130, beim Baurecht und beim Anteil nach § 131 je nach Wertung (ohne andere Bestimmung `besteht`, offen `offen`, anders bestimmt ‚nicht geregelt‘); Restbetrag von 500 Euro oder einem Cent an den Verpflichteten, außer anderem Antrag; ohne Restbetrag ‚nicht geregelt‘. Aufschiebung `offen`: `offen`; keine Aufschiebung: ‚nicht geregelt‘. -/
theorem folge99c_beispiele :
    folge99c .besteht false .liegenschaft .nein false true 50000 .aufhebungVollzogenerAkte = .besteht ∧
    folge99c .besteht false .liegenschaft .nein false true 50000 .pfandrangErhalten = .besteht ∧
    folge130 true .liegenschaft .nein false true 50000 .loeschungDerAnmerkung = .besteht ∧
    folge99c .besteht true .liegenschaft .nein false true 50000 .loeschungDerAnmerkung = .ausgeschlossen ∧
    folge99c .besteht false .liegenschaft .nein false true 50000 .enthebung = .besteht ∧
    folge99c .besteht false .liegenschaft .nein false true 50000 (.verstaendigung .betreibenderGlaeubiger) = .besteht ∧
    folge99c .besteht false .liegenschaft .nein false true 50000 (.verstaendigung .verpflichteter) = .besteht ∧
    folge99c .besteht false .liegenschaft .nein false true 50000 (.verstaendigung .verwalter) = .nichtGeregelt ∧
    folge99c .besteht true .liegenschaft .nein false true 50000 (.verstaendigung .verwalter) = .besteht ∧
    folge99c .besteht true .liegenschaft .nein false true 50000 (.verstaendigung .abgabenorgan) = .besteht ∧
    folge99c .besteht true .liegenschaft .nein false true 50000 (.verstaendigung .miteigentuemer) = .nichtGeregelt ∧
    folge99c .besteht true (.anteil false) .nein false true 50000 (.verstaendigung .miteigentuemer) = .besteht ∧
    folge99c .besteht true (.anteil false) .nein false true 50000 (.verstaendigung .sonstiger) = .nichtGeregelt ∧
    folge99c .besteht false .liegenschaft .nein false true 50000 .befugnisDesVerpflichteten = .nichtGeregelt ∧
    folge99c .besteht true .liegenschaft .nein false true 50000 .befugnisDesVerpflichteten = .besteht ∧
    folge99c .besteht false .liegenschaft .nein false true 50000 (.anweisungDesVerwalters .uebergabe) = .besteht ∧
    folge99c .besteht false .liegenschaft .nein false false 50000 (.anweisungDesVerwalters .schlussrechnung) = .besteht ∧
    folge99c .besteht false .liegenschaft .nein false true 50000 (.anweisungDesVerwalters .verstaendigungAufgeforderter) = .besteht ∧
    folge99c .besteht false .liegenschaft .nein false false 50000 (.anweisungDesVerwalters .verstaendigungAufgeforderter) = .nichtGeregelt ∧
    folge130 true .superaedifikat .nein false true 50000 .loeschungDerAnmerkung = .nichtGeregelt ∧
    folge130 true .baurecht .nein false true 50000 .loeschungDerAnmerkung = .besteht ∧
    folge130 true .baurecht .offen false true 50000 .loeschungDerAnmerkung = .offen ∧
    folge130 true (.anteil false) .ja false true 50000 .loeschungDerAnmerkung = .nichtGeregelt ∧
    folge99c .besteht false .liegenschaft .nein false true 50000 .herausgabeDesRestbetrags = .besteht ∧
    folge99c .besteht false .liegenschaft .nein false true 1 .herausgabeDesRestbetrags = .besteht ∧
    folge99c .besteht false .liegenschaft .nein false true 0 .herausgabeDesRestbetrags = .nichtGeregelt ∧
    folge99c .besteht false .liegenschaft .nein true true 50000 .herausgabeDesRestbetrags = .nichtGeregelt ∧
    folge99c .offen false .liegenschaft .nein false true 50000 .enthebung = .offen ∧
    folge99c .offen false .liegenschaft .nein true true 50000 .herausgabeDesRestbetrags = .nichtGeregelt ∧
    folge99c .nichtGeregelt false .liegenschaft .nein false true 50000 .enthebung = .nichtGeregelt ∧
    folge99c .ausgeschlossen false .liegenschaft .nein false true 50000 .aufhebungVollzogenerAkte = .nichtGeregelt := by decide

/-- **Abweichung von § 43 Abs 1 (`EO.Aufschiebung42`) und Abgleich mit `EO.Zahlungsvereinbarung45a`:** Übergabe am 1. 12., Aufschiebungsansuchen am 9. 12. 2026: nach § 43 Abs 1 bleibt der Vollzug bestehen; bei der Aufschiebung nach § 45a (Antrag des Gläubigers, Zahlungsvereinbarung) wird er nach § 99c aufgehoben und der Verwalter enthoben. Ist die Zahlungsvereinbarung offen, ist auch die Enthebung `offen`. -/
theorem folge99c_und_43 :
    Aufschiebung42.bestehenBleiben43 false (kt 2026 12 1) (kt 2026 12 9) = .besteht ∧
    Zahlungsvereinbarung45a.aufschiebungBeide45a .geldforderung true .nein .ja = .besteht ∧
    folge99c (Zahlungsvereinbarung45a.aufschiebungBeide45a .geldforderung true .nein .ja) false .liegenschaft .nein false true 50000 .aufhebungVollzogenerAkte
      = .besteht ∧
    folge99c (Zahlungsvereinbarung45a.aufschiebungBeide45a .geldforderung true .nein .ja) false .liegenschaft .nein false true 50000 .enthebung = .besteht ∧
    folge99c (Zahlungsvereinbarung45a.aufschiebungBeide45a .geldforderung true .nein .offen) false .liegenschaft .nein false true 50000 .enthebung = .offen := by
  decide

/-- **§ 99c Satz 3, Lesarten:** Nach der einen ist ein anderer Verwalter zu bestellen (§ 80c Abs 4 Satz 1), nach der anderen sagt § 79 Abs 4 nichts; beide zusammen `offen`. -/
theorem neubestellung99c_lesarten :
    neubestellungNach99c .neubestellung = .besteht ∧ neubestellungNach99c .keineNeubestellung = .nichtGeregelt ∧
    neubestellung99c = .offen := by decide

/-- **§ 100 Abs 1 und 2:** Verwalter ernannt: kein neuer, Auftrag an den bestellten. Nicht ernannt und verständigt: Auftrag an den zu ernennenden; nicht verständigt ‚nicht geregelt‘. -/
theorem beitritt100_beispiele :
    beitritt100 true false .neuerVerwalter = .ausgeschlossen ∧ beitritt100 true false .auftragAnBestellten = .besteht ∧
    beitritt100 true true .auftragAnZuErnennenden = .nichtGeregelt ∧
    beitritt100 false true .auftragAnZuErnennenden = .besteht ∧ beitritt100 false false .auftragAnZuErnennenden = .nichtGeregelt ∧
    beitritt100 false true .neuerVerwalter = .nichtGeregelt ∧ beitritt100 false true .auftragAnBestellten = .nichtGeregelt := by decide

/-- **§ 100 Abs 2 geht § 99 Abs 1 vor (für alle Eingaben):** Ist schon ein Verwalter ernannt, ist kein neuer zu bestellen, auch wenn der Vorschuss erlegt ist; sonst gilt `bestellung99`. -/
theorem bestellungMitBeitritt100_vorrang (e : Bool) :
    bestellungMitBeitritt100 e true = .ausgeschlossen ∧ bestellungMitBeitritt100 e false = bestellung99 e := by
  cases e <;> decide

/-- **§ 100 Abs 2 und § 99 Abs 1:** Mit Erlag wäre nach § 99 zu bestellen; ist schon ein Verwalter ernannt, nicht. -/
theorem bestellungMitBeitritt100_beispiel :
    bestellung99 true = .besteht ∧ bestellungMitBeitritt100 true true = .ausgeschlossen ∧
    bestellungMitBeitritt100 true false = .besteht ∧ bestellungMitBeitritt100 false false = .ausgeschlossen := by decide

/-- **§ 100 Abs 3:** Neuer Gläubiger und Verpflichteter `besteht`, andere ‚nicht geregelt‘. -/
theorem verstaendigung100_beispiele :
    verstaendigung100 .neuerGlaeubiger = .besteht ∧ verstaendigung100 .verpflichteter = .besteht ∧
    verstaendigung100 .andere = .nichtGeregelt := by decide

/-- **§ 101 Satz 1:** Beantragt beim Bewilligungsgericht 1, Vollzug beim Gericht 2: undurchführbar und beseitigbar `besteht`, nicht beseitigbar ‚nicht geregelt‘, offen `offen`; beim Vollzugsgericht beantragt ‚nicht geregelt‘. -/
theorem auftrag101_beispiele :
    auftrag101 ⟨1, 2⟩ 1 .ja .ja = .besteht ∧ auftrag101 ⟨1, 2⟩ 1 .ja .nein = .nichtGeregelt ∧
    auftrag101 ⟨1, 2⟩ 1 .ja .offen = .offen ∧ auftrag101 ⟨1, 2⟩ 1 .nein .ja = .nichtGeregelt ∧
    auftrag101 ⟨1, 2⟩ 2 .ja .ja = .nichtGeregelt := by decide

/-- **§ 101 Satz 2, Fristende auf einem Feiertag:** Auftrag zugestellt am Dienstag, 24. 11. 2026, Frist 14 Tage: rechnerisches Ende am Feiertag 8. 12., nach § 126 Abs 2 ZPO am 9. 12. Ohne Dartun: Abweisung am 8. und 9. 12. ‚nicht geregelt‘, am 10. 12. `besteht`; am Tag der Zustellung ‚nicht geregelt‘. Dartun am 8. oder 9. 12.: keine Abweisung; am 10. 12. zu spät. Beim Vollzugsgericht beantragt ‚nicht geregelt‘; Frist null Tage oder Dartun vor der Zustellung `none`. -/
theorem abweisung101_feiertag :
    Saeumnis55a.fristEnde56 .verfahren (argKalender .offen) (kt 2026 11 24) 14 = .am (tagNr 2026 12 9) ∧
    abweisung101 ⟨1, 2⟩ 1 .ja .ja (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 8) = some .nichtGeregelt ∧
    abweisung101 ⟨1, 2⟩ 1 .ja .ja (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 9) = some .nichtGeregelt ∧
    abweisung101 ⟨1, 2⟩ 1 .ja .ja (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 10) = some .besteht ∧
    abweisung101 ⟨1, 2⟩ 1 .ja .ja (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 11 24) = some .nichtGeregelt ∧
    abweisung101 ⟨1, 2⟩ 1 .ja .ja (argKalender .offen) (kt 2026 11 24) 14 (some (kt 2026 12 8)) (kt 2026 12 15) = some .nichtGeregelt ∧
    abweisung101 ⟨1, 2⟩ 1 .ja .ja (argKalender .offen) (kt 2026 11 24) 14 (some (kt 2026 12 9)) (kt 2026 12 15) = some .nichtGeregelt ∧
    abweisung101 ⟨1, 2⟩ 1 .ja .ja (argKalender .offen) (kt 2026 11 24) 14 (some (kt 2026 12 10)) (kt 2026 12 15) = some .besteht ∧
    abweisung101 ⟨1, 2⟩ 2 .ja .ja (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 15) = some .nichtGeregelt ∧
    abweisung101 ⟨1, 2⟩ 1 .ja .offen (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 15) = some .offen ∧
    abweisung101 ⟨1, 2⟩ 1 .ja .offen (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 1) = some .nichtGeregelt ∧
    abweisung101 ⟨1, 2⟩ 1 .ja .ja (argKalender .offen) (kt 2026 11 24) 0 none (kt 2026 12 15) = none ∧
    abweisung101 ⟨1, 2⟩ 1 .ja .ja (argKalender .offen) (kt 2026 11 24) 14 (some (kt 2026 11 23)) (kt 2026 12 15) = none := by
  decide +kernel

/-- **§ 101 Satz 3, Fristende auf einem Feiertag:** Hindernis erst beim Vollzug, Auftrag zugestellt am 24. 11. 2026, Frist 14 Tage (Ende am 9. 12.). Nicht beseitigbar: am Tag der Zustellung schon einzustellen (‚sofort‘). Beseitigbar, ohne Dartun: am 8. und 9. 12. ‚nicht geregelt‘, am 10. 12. `besteht`; Dartun am 8. 12.: ‚nicht geregelt‘. Beseitigbarkeit offen: am 10. 12. `besteht`, am 1. 12. `offen`. Hindernis schon bei der Bewilligung ‚nicht geregelt‘. Frist null Tage `none`, außer beim nicht beseitigbaren Hindernis. -/
theorem einstellung101_feiertag :
    einstellung101 true .nein (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 11 24) = some .besteht ∧
    einstellung101 true .ja (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 8) = some .nichtGeregelt ∧
    einstellung101 true .ja (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 9) = some .nichtGeregelt ∧
    einstellung101 true .ja (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 10) = some .besteht ∧
    einstellung101 true .ja (argKalender .offen) (kt 2026 11 24) 14 (some (kt 2026 12 8)) (kt 2026 12 15) = some .nichtGeregelt ∧
    einstellung101 true .offen (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 10) = some .besteht ∧
    einstellung101 true .offen (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 1) = some .offen ∧
    einstellung101 false .nein (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 10) = some .nichtGeregelt ∧
    einstellung101 true .ja (argKalender .offen) (kt 2026 11 24) 0 none (kt 2026 12 10) = none ∧
    einstellung101 true .nein (argKalender .offen) (kt 2026 11 24) 0 none (kt 2026 12 10) = some .besteht := by
  decide +kernel

/-- **§ 101 Satz 2 und 3, Ende am Karfreitag:** Auftrag zugestellt am 20. 3. 2026, Frist 14 Tage: rechnerisches Ende am Karfreitag, 3. 4. 2026, als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. Ohne Dartun am 7. 4. weder Abweisung noch Einstellung. -/
theorem fristen101_karfreitag :
    abweisung101 ⟨1, 2⟩ 1 .ja .ja (argKalender .offen) (kt 2026 3 20) 14 none (kt 2026 4 7) = some .nichtGeregelt ∧
    einstellung101 true .ja (argKalender .offen) (kt 2026 3 20) 14 none (kt 2026 4 7) = some .nichtGeregelt := by
  decide +kernel

/-- **Satz (§ 101 Satz 3, für alle Wertungen und Fristen):** Ist die Frist am Tag fruchtlos abgelaufen (`Saeumnis55a.fristVersaeumt56` gibt `ja`), ist die Zwangsverwaltung bei einem Hindernis aus dem Vollzugsstand einzustellen, ob es beseitigt werden kann oder nicht. -/
theorem einstellung101_nach_ablauf (b : Wertung) (k : Fristkalender) (z : KalenderTag) (t : Nat) (d : Option KalenderTag)
    (tag : KalenderTag) (h : Saeumnis55a.fristVersaeumt56 .verfahren k z t d tag = some .ja) :
    einstellung101 true b k z t d tag = some .besteht := by
  cases b <;> simp [einstellung101, h, folgeWenn]

/-- **Satz 2 und Satz 3 (für alle Eingaben derselben Frist):** Ist nach Satz 1 aufgetragen und das Hindernis beseitigbar, fallen Abweisung (Satz 2) und Einstellung (Satz 3) auf denselben Tag: beide rechnen denselben fruchtlosen Ablauf. -/
theorem einstellung101_wie_abweisung101 (g : Zustaendigkeit5b.Gerichte) (n : Nat) (u : Wertung) (k : Fristkalender) (z : KalenderTag)
    (t : Nat) (d : Option KalenderTag) (tag : KalenderTag) (h : auftrag101 g n u .ja = .besteht) :
    einstellung101 true .ja k z t d tag = abweisung101 g n u .ja k z t d tag := by
  simp [einstellung101, abweisung101, h]

end AustrianLawLean.EO.Bestellung99
