import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Sicherheitsleistung und Kaution des ausländischen Klägers (§§ 56 bis 61 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 56 (`NOR12020189`), § 57 (`NOR12020190`), § 58 (`NOR12020191`), § 59 (`NOR40030164`), § 60 (`NOR12020193`), § 61 (`NOR12020194`).

Das Modul erfasst die Sicherheitsleistung im Verfahren: die Arten der Sicherheit (§ 56), die Kaution des ausländischen Klägers samt Befreiungsgründen und Wegfall (§§ 57, 58), den Antrag (§ 59), den Beschluss mit Frist und Folge des fruchtlosen Ablaufs (§ 60) und die Wirkung auf die Fortsetzung (§ 61). Unbestimmte Rechtsbegriffe (Deckung, Ermessen, Zahlungsfähigkeit, Vollstreckung im Aufenthaltsstaat) sind Eingaben der Wertung; ein Staatsvertrag ist ebenfalls eine Wertung. Die vom Gericht bestimmte Frist rechnet nach § 125 Abs 1 und § 126 Abs 2.

Zitate:
* **§ 56 ZPO:**
  * § 56 Abs 1 Satz 1: „Die Bestellung einer auf Grund der Bestimmungen dieses Gesetzes zu leistenden Sicherheit erfolgt, wenn die Parteien nichts anderes vereinbaren, durch gerichtlichen Erlag von barem Gelde oder von inländischen Wertpapieren, welche sich nach den hierüber bestehenden Vorschriften zur Anlegung der Gelder von Minderjährigen eignen, und nur in Ermanglung solcher durch den gerichtlichen Erlag von anderen inländischen, an einer Börse notirten Wertpapieren, welche nach richterlichem Ermessen genügende Deckung bieten.“
  * § 56 Abs 1 Satz 2: „Die Wertpapiere dürfen nicht außer Curs gesetzt und müssen mit den laufenden Zins- oder Gewinnantheilscheinen und Talons versehen sein.“
  * § 56 Abs 1 Satz 3: „Sie sind nach dem Curse des Erlagstages zu berechnen.“
  * § 56 Abs 2 Satz 1: „Nach Ermessen des Gerichtes können insbesondere auch Einlagebücher einer inländischen Sparkasse oder einer inländischen landwirtschaftlichen oder sonstigen Vorschusskasse behufs Bewirkung einer Sicherheitsleistung zugelassen werden.“
  * § 56 Abs 2 Satz 2: „Eine Sicherheitsleistung mittels einer gesetzlichen Sicherheit bietenden Hypothek an einem inländischen Grundstücke oder durch zahlungsfähige Bürgen, die ihren allgemeinen Gerichtsstand im Inlande haben, kann der Richter zulassen, wenn eine andere Art der Sicherheit von dem zur Sicherheitsleistung Verpflichteten nicht oder nur schwer beschafft werden kann.“
  * § 56 Abs 3: „Mit dem gerichtlichen Erlage wird an dem Gegenstande desselben ein Pfandrecht für den Anspruch begründet, in Ansehung dessen die Sicherheitsleistung erfolgt.“
* **§ 57 ZPO:**
  * § 57 Abs 1: „Wenn Ausländer vor einem im Geltungsgebiete dieses Gesetzes gelegenen Gerichte als Kläger auftreten, haben sie dem Beklagten auf dessen Verlangen für die Processkosten Sicherheit zu leisten, sofern nicht durch Staatsverträge etwas anderes festgesetzt ist.“
  * § 57 Abs 2 Satz 1: „Eine solche Verpflichtung zur Sicherheitsleistung tritt jedoch nicht ein:“
  * § 57 Abs 2 Z 1: „wenn der Kläger seinen gewöhnlichen Aufenthalt in Österreich hat;“ und (Z 1a im RIS) „wenn eine gerichtliche Entscheidung, die dem Kläger den Ersatz von Prozeßkosten an den Beklagten auferlegte, im Staat des gewöhnlichen Aufenthalts des Klägers vollstreckt würde;“
  * § 57 Abs 2 Z 2: „wenn der Kläger im Geltungsgebiete dieses Gesetzes ein zur Deckung der Processkosten hinreichendes Vermögen an unbeweglichen Gütern oder an Forderungen besitzt, die auf solchen Gütern bücherlich sichergestellt sind;“
  * § 57 Abs 2 Z 3: „bei Klagen in Ehestreitigkeiten;“
  * § 57 Abs 2 Z 4: „bei Klagen im Mandats- und Wechselverfahren, bei Widerklagen, sowie bei Klagen, welche infolge einer öffentlichen, gerichtlichen Aufforderung angestellt werden.“
  * § 57 Abs 3: „Auf die Ermittlung der Gesetzgebung und des Verhaltens des Staates, in dem der Kläger seinen gewöhnlichen Aufenthalt hat, ist § 4 Abs. 1 des IPR-Gesetzes, BGBl. Nr. 304/1978, sinngemäß anzuwenden.“
* **§ 58 ZPO:**
  * § 58: „Der Beklagte kann auch dann Sicherheitsleistung verlangen, wenn der Kläger während des Rechtsstreites die Eigenschaft eines Inländers verliert oder die Voraussetzung, unter welcher der Ausländer von der Sicherheitsleistung befreit war, wegfällt und nicht ein zur Deckung ausreichender Theil des erhobenen Anspruches unbestritten ist.“
* **§ 59 ZPO:**
  * § 59 Abs 1 Satz 1: „Außer den beiden Fällen des §.“
  * § 59 Abs 1 Satz 2: „58 muss der Antrag auf Sicherheitsleistung für Processkosten bei sonstigem Ausschlusse gestellt werden, bevor der Beklagte zur Sache vorbringt (§ 74) oder mündlich verhandelt.“
  * § 59 Abs 2 Satz 1: „In dem Antrage ist stets die Höhe der Sicherheitssumme anzugeben.“
  * § 59 Abs 2 Satz 2: „Über den Antrag ist durch Beschluss zu entscheiden.“
* **§ 60 ZPO:**
  * § 60 Abs 1: „Wird dem Antrage stattgegeben, so ist zugleich der Betrag der zu leistenden Sicherheit und die Frist zu bestimmen, binnen welcher dieser Betrag gerichtlich zu erlegen oder die Unfähigkeit zum Erlage vom Kläger eidlich zu bekräftigen ist.“
  * § 60 Abs 2 Satz 1: „Bei Bestimmung der Höhe der Sicherheitssumme sind die Kosten, welche der Beklagte zu seiner Vertheidigung wahrscheinlich aufzuwenden haben wird, nicht aber auch die durch eine etwaige Widerklage erwachsenden Kosten in Anschlag zu bringen.“
  * § 60 Abs 2 Satz 2: „Zum Zwecke der eidlichen Bekräftigung seiner Unfähigkeit zum Erlage der Sicherheitssumme hat der Kläger bei dem Processgerichte innerhalb der ihm hiezu offen gestellten Frist um Anberaumung einer Tagsatzung anzusuchen.“
  * § 60 Abs 2 Satz 3: „Die Ablegung des Eides kann bei dem Gerichte des Wohnsitzes oder Aufenthaltes des Klägers erfolgen.“
  * § 60 Abs 3 Satz 1: „In der dem Kläger zuzustellenden schriftlichen Ausfertigung des Beschlusses ist ihm zu eröffnen, dass im Falle fruchtlosen Ablaufes der im Absatze 1 erwähnten Frist die Klage auf Antrag des Beklagten vom Gerichte für zurückgenommen erklärt, oder, wenn der Antrag während des Rechtsmittelverfahrens gestellt wird (§.“
  * § 60 Abs 3 Satz 2: „58), das vom Kläger eingelegte Rechtsmittel als zurückgezogen angesehen würde.“
  * § 60 Abs 3 Satz 3: „Beides geschieht mittels Beschluss; der Beschlussfassung hat die mündliche oder schriftliche Einvernehmung des Klägers vorauszugehen.“
* **§ 61 ZPO:**
  * § 61 Abs 1: „Wird ein Antrag auf Sicherheitsleistung für Processkosten rechtzeitig gestellt, so ist der Beklagte bis zur Entscheidung über denselben zur Fortsetzung des Verfahrens in der Hauptsache nicht verpflichtet.“
  * § 61 Abs 2 Satz 1: „Wird der Antrag abgewiesen, so kann die Fortsetzung dieses Verfahrens vom Gerichte angeordnet werden, ohne dass die Rechtskraft des abweisenden Beschlusses abgewartet werden muss.“
  * § 61 Abs 2 Satz 2: „Gegen diese Anordnung findet ein Recurs nicht statt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 56 (19 Treffer), § 57 (99 Treffer), § 58 (4 Treffer), § 59 (12 Treffer), § 60 (24 Treffer), § 61 (3 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 56, OGH **RS0107697** (`ECLI:AT:OGH0002:1997:RS0107697`, 3Ob4/97b; 5Ob81/98t; 7Ob164/01w; 4Ob172/03b; 3Ob156/06x; 8Ob95/25s; 3Ob51/26k; 2026-04-29): »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält. Wird sie nicht rechtzeitig prolongiert, ist das Gericht verpflichtet, sie rechtzeitig abzurufen.« Einordnung: zu § 56 Abs 2: eine befristete Bankgarantie ist als Sicherheit geeignet; die Aufzählung nennt sie nicht, sie ist nicht modelliert.
* § 56, OGH **RS0103128** (`ECLI:AT:OGH0002:1996:RS0103128`, 3Ob2021/96v; 1Ob176/13h; 2Ob166/19d; 2020-04-29): »Derjenige, zu dessen Gunsten die Sicherheit erlegt wurde, erwirbt daran ein Pfandrecht für die Forderung, zu deren Sicherstellung die geleistete Sicherheit dient. Dies gilt sowohl für die im Rahmen eines Verfahrens geleisteten Sicherheiten (§ 56 Abs 3 ZPO) als auch für eine auf Grund einer vertraglichen Verpflichtung geleisteten Sicherheit.« Einordnung: zu § 56 Abs 3: Pfandrecht des Begünstigten (`pfandrechtDurchErlag`).
* § 57, OGH **RS0036156** (`ECLI:AT:OGH0002:1993:RS0036156`, 2Ob584/93; 7Ob31/26y; 2026-04-15): »Der Beklagte hat im Falle eines Antrages nach § 58 ZPO zu behaupten und - falls die Entscheidung von strittigen Tatumständen abhängt - zu bescheinigen, daß die Voraussetzung, unter welcher der Ausländer von der Sicherheitsleistung befreit war, weggefallen ist.« Einordnung: zu § 58: der Beklagte hat den Wegfall zu behaupten und zu bescheinigen; Beweislast, nicht modelliert.
* § 57, OGH **RS0143728** (`ECLI:AT:OGH0002:2026:RS0143728`, 3Ob27/26f; 7Ob31/26y; 2026-04-15): »§ 57 Abs 1 ZPO ist teleologisch dahin zu reduzieren, dass die formelle Geltung eines Staatsvertrags im Sinn dieser Bestimmung der Auferlegung einer aktorischen Kaution nur dann zwingend entgegensteht, wenn in jenem Vertragsstaat, in dem eine zu Gunsten des inländischen Beklagten ergangene Kostenentscheidung zu vollstrecken wäre (hier: Russische Föderation), die Vollstreckung auch tatsächlich durchgeführt und nicht aus politischen oder sonstigen Gründen faktisch verweigert wird.« Einordnung: teleologische Reduktion des § 57 Abs 1 bei faktisch verweigerter Vollstreckung (Staatsvertrag); das Modell führt den Staatsvertrag als Wertung `staatsvertragSetztAnderesFest`, siehe Spannungen.
* § 57, OGH **RS0036212** (`ECLI:AT:OGH0002:1977:RS0036212`, 2Ob564/76; 5Ob568/82; 6Ob815/82; 7Ob592/87; 2Ob69/92; 9ObA225/94; 2Ob593/95; 1Ob560/95; 4Ob511/96; 1Ob63/97i; Rkv1/01; 4Ob30/22y; 3Ob27/26f; 2026-03-25): »Sinn der Bestimmungen über die aktorische Kaution ist es, den inländischen Beklagten gegen die Gefahr zu schützen, daß er von einem ausländischen Kläger, der ihn erfolglos in Anspruch genommen hat, keinen Prozeßkostenersatz erlangt.« Einordnung: Zweck der aktorischen Kaution (§ 57); nicht modelliert.
* § 57, OGH **RS0112091** (`ECLI:AT:OGH0002:1999:RS0112091`, 4Ob10/99w; 7Ob211/00f; 1Ob189/02d; 4Ob54/04a; 7Ob223/06d; 4Ob183/25b; 2026-01-28): »Der Beschluß des Rekursgerichtes, mit dem ein Auftrag zum Erlag einer aktorischen Kaution dem Grunde nach bestätigt und nur - unanfechtbar - der Höhe nach abgeändert wurde, ist jedenfalls unanfechtbar (§ 528 Abs 2 Z 2 und Z 3 ZPO).« Einordnung: Rekursgerichtsbeschluss über die Kaution dem Grunde nach unanfechtbar; Rechtsmittelrecht, nicht modelliert.
* § 57, OGH **RS0107845** (`ECLI:AT:OGH0002:1997:RS0107845`, 1Ob63/97i; Rkv1/01; 4Ob30/22y; 2022-03-29): »Zum "Verhalten" des anderen Staats gehört vor allem dessen Rechtsprechung. Gerade bei Rechtsordnungen, die - wie das angloamerikanische Recht - stark von Richterrecht geprägt sind, ist daher auch zu beachten, ob nach der Rechtsprechung des anderen Staats eine Vollstreckung überwiegend wahrscheinlich ist.« Einordnung: zu § 57 Abs 3 und Abs 2 Z 1: zum „Verhalten“ des Staates gehört dessen Rechtsprechung; fließt in die Wertung `vollstreckungImAufenthaltsstaat` ein.
* § 58, OGH **RS0036040** (`ECLI:AT:OGH0002:1982:RS0036040`, 5Ob563/82; 4Ob183/25b; 7Ob31/26y; 2026-04-15): »Der Antrag nach § 58 ZPO muß bei der dem Eintritt des die Kautionspflicht bedingenden objektiven Tatbestandes unmittelbar nachfolgenden Tagsatzung zur mündlichen Verhandlung gestellt werden. Auf den Zeitpunkt der Kenntnis dieses Tatbestandes kommt es dabei nicht an.« Einordnung: zu § 58: der Antrag ist in der unmittelbar folgenden Tagsatzung zu stellen; siehe Spannungen.
* § 59, OGH **RS0036053** (`ECLI:AT:OGH0002:1952:RS0036053`, 1Ob223/52; 5Ob563/82; 2Ob2388/96g; 4Ob183/25b; 2026-01-28): »Der Antrag auf Sicherheitsleistung für Prozeßkosten kann nach der ersten Tagsatzung auch dann nicht mehr gestellt werden, wenn der Beklagte erst später erfahren hat, daß der Kläger Ausländer ist.« Einordnung: zu § 59 Abs 1: der Antrag nach der ersten Tagsatzung auch dann ausgeschlossen, wenn der Beklagte die Ausländereigenschaft später erfährt (`antragNach59`).
* § 59, OGH **RS0036068** (`ECLI:AT:OGH0002:1934:RS0036068`, 4Ob256/34; 4Ob183/25b; 2026-01-28): »Der Antrag auf Sicherheitsleistung für die Prozeßkosten muß bei der ersten Tagsatzung bei dem zunächst angerufenen Gerichte gestellt werden. Ein erst bei dem nach § 261 Abs 6 ZPO einschreitenden Gericht erhobener diesbezüglicher Antrag ist verspätet.« Einordnung: zu § 59 Abs 1: Antrag in der ersten Tagsatzung beim zunächst angerufenen Gericht; die Verteilung auf Gerichte ist nicht modelliert.
* § 60, OGH **RS0143697** (`ECLI:AT:OGH0002:2026:RS0143697`, 4Ob183/25b; 2026-01-28): »Die Sanktion der Verfahrensbeendigung zugunsten des Klägers gilt bei Anträgen auf Ergänzung der aktorischen Kaution nicht, stattdessen sieht § 62 Abs 2 letzter Satz ZPO vor, dass der Ergänzungsbeschluss vollstreckt werden kann.« Einordnung: die Folge der Zurücknahme gilt nicht bei Anträgen auf Ergänzung der Kaution (§ 62 Abs 2); außerhalb dieses Moduls.
* § 60, OGH **RS0116002** (`ECLI:AT:OGH0002:2001:RS0116002`, Rkv1/01; 1Ob189/02d; 2003-02-24): »Die Auferlegung einer aktorischen Kaution kommt nicht einer Rechtsverweigerung gleich, weil sich die Antragsgegnerin von einer allfälligen Verpflichtung zum Kautionserlag durch die Ablegung eines Paupertätseids nach § 60 Abs 2 ZPO befreien könnte, sollte sie außerstande sein, die festgelegte Kaution zu erlegen. Außerdem ist gemäß § 64 Abs 1 Z 2 ZPO eine einstweilige Befreiung von der Sicherheitsleistung für Prozesskosten im Rahmen der Verfahrenshilfe möglich.« Einordnung: die Kaution ist keine Rechtsverweigerung, weil der Eid oder die Verfahrenshilfe offen steht; nicht modelliert.
* § 60, OGH **RS0036339** (`ECLI:AT:OGH0002:1994:RS0036339`, 9ObA225/94; 1994-12-21): »Gemäß § 57 Abs 2 ZPO tritt eine Verpflichtung zur Sicherheitsleistung unter anderem dann nicht ein, wenn dem Kläger Verfahrenshilfe gewährt wird. Dem an sich kautionspflichtigen Kläger steht auch noch die Möglichkeit offen, seine Unfähigkeit zum Erlag der Prozeßkostensicherheit (allenfalls vor einem ausländischen Gericht) eidlich zu bekräftigen.« Einordnung: Verfahrenshilfe befreit von der Kaution und die eidliche Bekräftigung bleibt offen (`befreitDurchVerfahrenshilfe`, `ansuchenEid`).
* § 60, OGH **RS0036088** (`ECLI:AT:OGH0002:1929:RS0036088`, 2Ob1114/29; 1Ob188/73; 6Ob815/82; 7Ob596/89; 1989-06-15): »Dem Kläger steht die Frist zum Erlage der Sicherheit oder zur Anbietung des Armeneides so lange offen, bis nicht über den Antrag des Beklagten ausgesprochen wurde, daß die Klage als zurückgenommen gelte.« Einordnung: zu § 60 Abs 3: die Frist bleibt bis zum Ausspruch über die Zurücknahme offen (`folgeNachRechtsprechung`), siehe Spannungen.
* § 60, OGH **RS0036099** (`ECLI:AT:OGH0002:1989:RS0036099`, 7Ob596/89; 1989-06-15): »Die Eidesleistung muß innerhalb der Erlagsfrist nur angeboten werden, es ist nicht notwendig, daß der Eid noch innerhalb dieser Frist abgelegt wird.« Einordnung: zu § 60 Abs 1 und 2: die Eidesleistung ist innerhalb der Frist nur anzubieten (`erfuelltBis` zählt das Ansuchen).
* § 61, OGH **RS0036162** (`ECLI:AT:OGH0002:1956:RS0036162`, 3Ob373/56; 4Ob183/25b; 2026-01-28): »Die entgegen den Bestimmungen des § 61 ZPO vorgenommenen Prozeßhandlungen und Gerichtshandlungen sind nicht nichtig, sondern bloß zunächst "ohne rechtliche Wirkung".« Einordnung: zu § 61: Handlungen entgegen § 61 sind nicht nichtig, sondern zunächst ohne rechtliche Wirkung; nicht modelliert.

## Spannungen

### Fruchtloser Ablauf der Erlagsfrist: Wortlaut gegen RS0036088
**Art:** Höchstgericht

**Wortlaut:** § 60 Abs 3 Satz 1 ZPO: „In der dem Kläger zuzustellenden schriftlichen Ausfertigung des Beschlusses ist ihm zu eröffnen, dass im Falle fruchtlosen Ablaufes der im Absatze 1 erwähnten Frist die Klage auf Antrag des Beklagten vom Gerichte für zurückgenommen erklärt, oder, wenn der Antrag während des Rechtsmittelverfahrens gestellt wird (§. 58), das vom Kläger eingelegte Rechtsmittel als zurückgezogen angesehen würde.“ (`NOR12020193`)

**Rechtsprechung:** OGH RS0036088: »Dem Kläger steht die Frist zum Erlage der Sicherheit oder zur Anbietung des Armeneides so lange offen, bis nicht über den Antrag des Beklagten ausgesprochen wurde, daß die Klage als zurückgenommen gelte.«

**Modell:** `folgeNachWortlaut` stellt auf das Fristende ab, `folgeNachRechtsprechung` auf den Ausspruch über die Zurücknahme. Wo beide verschieden ausgehen (Erlag nach dem Fristende, aber vor dem Beschluss), ist `folge60` `offen` (`folge60_beispiele`). Erfolgt der Erlag am Tag des Beschlusses selbst, ist unbekannt, ob er davor oder danach lag; auch das ist `offen` (`Folge60.offenGleichtag`), wie bei § 54a am Tag der Vollstreckbarkeit, wenn der Erlag nach dem Fristende liegt; ein Erlag innerhalb der Frist ist nach beiden Lesarten rechtzeitig (`erfuellt`).

### Zeitpunkt des Antrags im Fall des § 58: Wortlaut gegen RS0036040
**Art:** Höchstgericht

**Wortlaut:** § 59 Abs 1 ZPO: „Außer den beiden Fällen des §. 58 muss der Antrag auf Sicherheitsleistung für Processkosten bei sonstigem Ausschlusse gestellt werden, bevor der Beklagte zur Sache vorbringt (§ 74) oder mündlich verhandelt.“ (`NOR40030164`)

**Rechtsprechung:** OGH RS0036040: »Der Antrag nach § 58 ZPO muß bei der dem Eintritt des die Kautionspflicht bedingenden objektiven Tatbestandes unmittelbar nachfolgenden Tagsatzung zur mündlichen Verhandlung gestellt werden. Auf den Zeitpunkt der Kenntnis dieses Tatbestandes kommt es dabei nicht an.«

**Modell:** `antragNach59` folgt dem Wortlaut (in den Fällen des § 58 kein Ausschluss durch § 59 Abs 1). Die Frist der Rechtsprechung für diese Fälle ist nicht modelliert.

### Staatsvertrag und tatsächliche Vollstreckung: RS0143728
**Art:** Höchstgericht

**Wortlaut:** § 57 Abs 1 ZPO: „… sofern nicht durch Staatsverträge etwas anderes festgesetzt ist.“ (`NOR12020190`)

**Rechtsprechung:** OGH RS0143728: »§ 57 Abs 1 ZPO ist teleologisch dahin zu reduzieren, dass die formelle Geltung eines Staatsvertrags im Sinn dieser Bestimmung der Auferlegung einer aktorischen Kaution nur dann zwingend entgegensteht, wenn in jenem Vertragsstaat, in dem eine zu Gunsten des inländischen Beklagten ergangene Kostenentscheidung zu vollstrecken wäre (hier: Russische Föderation), die Vollstreckung auch tatsächlich durchgeführt und nicht aus politischen oder sonstigen Gründen faktisch verweigert wird.«

**Modell:** Der Staatsvertrag ist die Wertung `Klaeger57.staatsvertragSetztAnderesFest`; wer sie belegt, trägt die Frage der tatsächlichen Vollstreckung dort ein (`offen`, wenn ungeklärt).

## Befunde

* **Arten der Sicherheit (`zulaessig56_abs1_beispiele`, `zulaessig56_abs2_beispiele`, `vereinbarung_geht_vor`):** Bargeld und mündelsichere Papiere ja; andere Papiere nur in Ermangelung und bei genügender Deckung; Einlagebuch nach Ermessen; Hypothek und Bürgen nur bei schwerer Beschaffbarkeit anderer Arten; haben die Parteien etwas anderes vereinbart, trifft § 56 keine Aussage.
* **Kaution des Ausländers (`sicherheit_beispiele`):** jeder Befreiungsgrund des § 57 Abs 2 einzeln; ein feststehender Grund schlägt eine offene Wertung.
* **Antrag (`antrag_grenzen`, `antrag_inhalt`) und Frist (`frist_ende_verschoben`):** „bevor“ heißt streng früher; die Frist rückt nach § 126 Abs 2 vom Sonntag auf den Montag.
* **Wirkung (`abs61_beispiele`):** Fortsetzungspflicht entfällt bis zur Entscheidung; gegen die Anordnung kein Rekurs.

**Annahmen:**

* Kodierung „Norm schweigt“ (einheitlich in diesem Paket): `Option.none` bei `Option`-Ergebnissen, `Ausgang.nichtGeregelt` bei `Ausgang`-Ergebnissen; „nur“-Bedingungen sind notwendig (fehlt die Bedingung: `some false` bzw. `ausgeschlossen`, ist sie erfüllt: `none` bzw. `nichtGeregelt`, kein Umkehrschluss). `Wertung.offen` bedeutet nur eine ungeklärte Wertung oder streitige Lesart, nie Schweigen.
* Beträge in Cent; Zeitpunkte als Tage (`Tag`) oder laufende Nummern der Verfahrensschritte.
* Fristlänge und Zustelltag sind Eingaben; die Frist rechnet mit `tagesfristEnde` (§ 125 Abs 1, § 126 Abs 2), das Ansuchen um die Eidestagsatzung zählt als Erfüllung.
* Der Beschluss über die Zurücknahme ergeht nach fruchtlosem Ablauf der Frist (§ 60 Abs 3 Satz 1); das Modell prüft das nicht. Ein früherer Beschlusstag zählt nicht, es gilt das Fristende.
* Deckung, Ermessen, Zahlungsfähigkeit und die Vollstreckbarkeit im Aufenthaltsstaat sind Wertungen (`ja`, `nein`, `offen`).

## Mutationstest

`tools/mutiere.py` (Lauf nach der Zweitlesung): 178 Mutanten, 142 gültig, 131 getötet, 11 überlebt, 36 ungültig. Die Überlebenden sind gleichwertig oder Beispieldaten: vertauschte Argumente des Kleene-`und` und `oder` (kommutativ) in `zulaessig56` (3) und `sicherheitZuLeisten` (2); in `fristEnde60` Ereignis und Tage vertauscht (gleiche Summe; deshalb hat `fristEnde60` keinen Killer); in `folgeNachRechtsprechung` `erfuelltBis s b` statt `erfuelltAm s b` (nach dem Zweig `erfuelltBis s (max (b - 1) (fristEnde60 k s))` gleich); im Zweig von `folge60`, in dem Wortlaut und Rechtsprechung übereinstimmen; drei Änderungen des Tages `heute` in der Beispielkonstanten `stand`. Ohne brechenden Mutanten sind `vereinbarung_geht_vor` und `widerklage_unerheblich` (Dokumentationssatz); `voraussetzungAlsAusgang`, `antragNennHoehe`, `entscheidungsform` und `sicherheitssumme` haben keinen gültigen Mutanten; Handmutanten sind getötet. Der Erlag am letzten Fristtag mit Beschluss am selben Tag (`erfuellt`) ist in `folge60_beispiele` gebunden.

## Nicht modelliert

* @nicht-modelliert p60/abs2/satz3: Ort der Eidesleistung (Gericht des Wohnsitzes oder Aufenthalts des Klägers), reine Kann-Bestimmung ohne Verfahrensfolge im Modell.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 56 bis 61 ZPO, OGH RS0036088, RS0036040, RS0143728 (Sicherheitsleistung, Kaution des ausländischen Klägers, Erlagsfrist) | `sicherheit_beispiele`, `folge60_beispiele`, `frist_ende_verschoben`

namespace AustrianLawLean.ZPO.Sicherheitsleistung56

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)

/-! ## § 56: Art der Sicherheitsleistung -/

/-- Die Arten der Sicherheit. -/
inductive Art56 where
  /-- Barer Erlag (Abs 1 Satz 1). -/
  | bargeld
  /-- Inländische Wertpapiere, die sich zur Anlegung der Gelder von Minderjährigen eignen (Abs 1 Satz 1). -/
  | muendelsichereWertpapiere
  /-- Andere inländische, an einer Börse notierte Wertpapiere (Abs 1 Satz 1, nur in Ermangelung von Bargeld und mündelsicheren Papieren). -/
  | andereBoersennotierteWertpapiere
  /-- Einlagebuch einer inländischen Sparkasse, landwirtschaftlichen oder sonstigen Vorschusskasse (Abs 2 Satz 1). -/
  | einlagebuch
  /-- Hypothek an einem inländischen Grundstück, die gesetzliche Sicherheit bietet (Abs 2 Satz 2). -/
  | hypothek
  /-- Zahlungsfähige Bürgen mit allgemeinem Gerichtsstand im Inland (Abs 2 Satz 2). -/
  | buergen
  deriving DecidableEq, Repr

/-- Die Umstände der Zulassung (alle Felder Pflichtfelder). -/
structure Lage56 where
  /-- Die Parteien haben etwas anderes vereinbart. -/
  vereinbartAnderes : Bool
  /-- Barer Erlag oder mündelsichere inländische Wertpapiere sind nicht vorhanden. -/
  keinBargeldOderMuendelsichere : Bool
  /-- Die Wertpapiere bieten nach richterlichem Ermessen genügende Deckung (Wertung). -/
  deckungGenuegend : Wertung
  /-- Das Gericht lässt die Art im Ermessen zu (Wertung). -/
  ermessenLaesstZu : Wertung
  /-- Eine andere Art der Sicherheit kann nicht oder nur schwer beschafft werden (Wertung). -/
  andereArtSchwerBeschaffbar : Wertung
  /-- Die Bürgen sind zahlungsfähig (Wertung). -/
  buergenZahlungsfaehig : Wertung
  /-- Die Wertpapiere sind tauglich: nicht außer Kurs gesetzt und mit den laufenden Scheinen und Talons versehen (Abs 1 Satz 2, `wertpapierTauglich`). -/
  wertpapiereTauglich : Bool
  /-- Die Bürgen haben ihren allgemeinen Gerichtsstand im Inland (Abs 2 Satz 2). -/
  buergenGerichtsstandInland : Bool
  deriving DecidableEq, Repr

/-- Eine Wertung über die Voraussetzungen einer Art der Sicherheit als Ausgang: erfüllt ist `besteht`, nicht erfüllt `ausgeschlossen` (die
Voraussetzungen sind „nur“-Bedingungen), ungeklärt `offen`. -/
def voraussetzungAlsAusgang : Wertung → Ausgang
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- **§ 56 Abs 1 und 2:** Ist nichts anderes vereinbart: Bargeld und mündelsichere Wertpapiere sind zulässig (Abs 1 Satz 1); andere
börsennotierte Wertpapiere nur in Ermangelung und bei genügender Deckung nach Ermessen; Einlagebücher nach Ermessen des Gerichts
(Abs 2 Satz 1); Hypothek und Bürgen nur, wenn eine andere Art nicht oder nur schwer beschaffbar ist, und nach Ermessen (Abs 2 Satz 2).
Wertpapiere müssen tauglich sein (Abs 1 Satz 2, `Lage56.wertpapiereTauglich`), Bürgen ihren allgemeinen Gerichtsstand im Inland haben
(`Lage56.buergenGerichtsstandInland`). Haben die Parteien etwas anderes vereinbart, trifft § 56 keine Aussage (`nichtGeregelt`). Ergebnis: `besteht` (zulässig), `ausgeschlossen` (eine Voraussetzung fehlt, etwa „nur in Ermangelung“), `offen` (Ermessen oder Wertung ungeklärt).
@key p56/abs1/satz1
@key p56/abs2/satz1
@key p56/abs2/satz2 -/
def zulaessig56 (a : Art56) (l : Lage56) : Ausgang :=
  if l.vereinbartAnderes then .nichtGeregelt
  else voraussetzungAlsAusgang <| match a with
    | .bargeld => .ja
    | .muendelsichereWertpapiere => Wertung.ofBool l.wertpapiereTauglich
    | .andereBoersennotierteWertpapiere =>
        Wertung.und (Wertung.und (Wertung.ofBool l.keinBargeldOderMuendelsichere) l.deckungGenuegend) (Wertung.ofBool l.wertpapiereTauglich)
    | .einlagebuch => l.ermessenLaesstZu
    | .hypothek => Wertung.und l.andereArtSchwerBeschaffbar l.ermessenLaesstZu
    | .buergen =>
        Wertung.und (Wertung.und (Wertung.und l.andereArtSchwerBeschaffbar l.ermessenLaesstZu) l.buergenZahlungsfaehig)
          (Wertung.ofBool l.buergenGerichtsstandInland)

/-- **§ 56 Abs 1 Satz 2:** Die Wertpapiere dürfen nicht außer Kurs gesetzt sein und müssen mit den laufenden Zins- oder
Gewinnanteilscheinen und Talons versehen sein.
@key p56/abs1/satz2 -/
def wertpapierTauglich (nichtAusserKurs mitLaufendenScheinenUndTalons : Bool) : Bool :=
  nichtAusserKurs && mitLaufendenScheinenUndTalons

/-- **§ 56 Abs 1 Satz 3:** Die Wertpapiere sind nach dem Kurs des Erlagstages zu berechnen: Wert = Anzahl mal Kurs am Erlagstag (Cent je
Stück). Spätere Kursänderungen ändern den angesetzten Wert nicht.
@key p56/abs1/satz3 -/
def wertDerWertpapiere (anzahl kursErlagstag : Nat) : Nat := anzahl * kursErlagstag

/-- Der Wert deckt den Sicherheitsbetrag. -/
def deckt (wert betrag : Nat) : Bool := decide (betrag ≤ wert)

/-- **§ 56 Abs 3:** Mit dem gerichtlichen Erlag wird am Gegenstand ein Pfandrecht für den Anspruch begründet, in Ansehung dessen die
Sicherheit erfolgt (`some true`). Ohne gerichtlichen Erlag (Hypothek, Bürgen) trifft der Absatz keine Aussage (`none`).
@key p56/abs3 -/
def pfandrechtDurchErlag (gerichtlicherErlag : Bool) : Option Bool :=
  if gerichtlicherErlag then some true else none

/-! ## § 57: Sicherheitsleistung für Prozesskosten (aktorische Kaution) -/

/-- Die Art der Klage. -/
inductive Klageart57 where
  | gewoehnlich
  | ehestreitigkeit
  | mandatsverfahren
  | wechselverfahren
  | widerklage
  /-- Klage, die infolge einer öffentlichen, gerichtlichen Aufforderung angestellt wird. -/
  | aufforderungsklage
  deriving DecidableEq, Repr

/-- Der Kläger und seine Umstände (alle Felder Pflichtfelder). -/
structure Klaeger57 where
  auslaender : Bool
  /-- Ein Staatsvertrag setzt etwas anderes fest (Wertung). -/
  staatsvertragSetztAnderesFest : Wertung
  gewoehnlicherAufenthaltOesterreich : Bool
  /-- Eine Kostenentscheidung gegen den Kläger würde im Staat seines gewöhnlichen Aufenthalts vollstreckt (Abs 2 Z 1; Ermittlung nach
  § 4 Abs 1 IPRG sinngemäß, Abs 3: Wertung). -/
  vollstreckungImAufenthaltsstaat : Wertung
  /-- Der Kläger besitzt im Inland zur Deckung hinreichendes Vermögen an unbeweglichen Gütern oder bücherlich sichergestellten Forderungen
  (Wertung). -/
  hinreichendesInlandsvermoegen : Wertung
  art : Klageart57
  /-- Dem Kläger ist die Befreiung von der Sicherheitsleistung durch Verfahrenshilfe bewilligt (§ 64 Abs 1 Z 2). -/
  befreitDurchVerfahrenshilfe : Bool
  deriving DecidableEq, Repr

/-- **§ 57 Abs 1:** Ausländer als Kläger haben dem Beklagten auf Verlangen für die Prozesskosten Sicherheit zu leisten, sofern nicht durch
Staatsvertrag etwas anderes festgesetzt ist. **Abs 2:** Die Verpflichtung tritt nicht ein bei gewöhnlichem Aufenthalt in Österreich oder bei
Vollstreckung im Aufenthaltsstaat (Z 1), hinreichendem Inlandsvermögen (Z 2), Ehestreitigkeiten (Z 3), Klagen im Mandats- und
Wechselverfahren, Widerklagen und Klagen auf öffentliche gerichtliche Aufforderung (Z 4). **Abs 3:** Gesetzgebung und Verhalten des
Aufenthaltsstaates sind sinngemäß nach § 4 Abs 1 IPRG zu ermitteln (Wertung `vollstreckungImAufenthaltsstaat`). Ein feststehender
Befreiungsgrund schlägt eine offene Wertung. Kein Ausländer: § 57 Abs 1 greift nicht (`nein`).
@key p57/abs1
@key p57/abs2/satz1
@key p57/abs2/z1
@key p57/abs2/z2
@key p57/abs2/z3
@key p57/abs2/z4
@key p57/abs3 -/
def sicherheitZuLeisten (k : Klaeger57) : Wertung :=
  let befreiung :=
    Wertung.oder k.staatsvertragSetztAnderesFest
      (Wertung.oder (Wertung.ofBool (k.gewoehnlicherAufenthaltOesterreich || k.befreitDurchVerfahrenshilfe
          || decide (k.art ≠ .gewoehnlich)))
        (Wertung.oder k.vollstreckungImAufenthaltsstaat k.hinreichendesInlandsvermoegen))
  Wertung.und (Wertung.ofBool k.auslaender) (Wertung.nicht befreiung)

/-! ## § 58: Wegfall der Voraussetzungen im Lauf des Rechtsstreits -/

/-- **§ 58:** Der Beklagte kann auch dann Sicherheit verlangen, wenn der Kläger während des Rechtsstreits die Eigenschaft eines Inländers
verliert oder die Voraussetzung wegfällt, unter der der Ausländer befreit war, und nicht ein zur Deckung ausreichender Teil des erhobenen
Anspruchs unbestritten ist. `some true`: Verlust oder Wegfall und kein deckender unbestrittener Teil: Verlangen nach § 58 möglich; `none`:
sonst sagt § 58 nichts. Ein unbestrittener deckender Teil nimmt nur das „auch dann“ des § 58 weg; ob der Beklagte dann anderweitig, etwa nach
§ 57, Sicherheit verlangen kann, regelt § 58 nicht (kein `some false`).
@key p58/t1 -/
def verlangenNachAenderung (verlustInlaender befreiungsgrundWeggefallen deckenderTeilUnbestritten : Bool) : Option Bool :=
  if (verlustInlaender || befreiungsgrundWeggefallen) && !deckenderTeilUnbestritten then some true else none

/-! ## § 59: Antrag -/

/-- **§ 59 Abs 1:** Außer in den Fällen des § 58 muss der Antrag bei sonstigem Ausschluss gestellt werden, bevor der Beklagte zur Sache
vorbringt oder mündlich verhandelt. Die Zeitpunkte sind laufende Nummern der Verfahrensschritte; „bevor“ heißt streng früher.
`some false`: der Antrag ist ausgeschlossen; sonst sagt § 59 Abs 1 nur, dass er nicht nach dieser Bestimmung ausgeschlossen ist (`none`).
@key p59/abs1/satz1
@key p59/abs1/satz2 -/
def antragNach59 (fallParagraph58 : Bool) (antrag : Nat) (vorbringenZurSache muendlicheVerhandlung : Option Nat) : Option Bool :=
  let zeitgerecht :=
    fallParagraph58 ||
      ((match vorbringenZurSache with | some v => decide (antrag < v) | none => true) &&
       (match muendlicheVerhandlung with | some m => decide (antrag < m) | none => true))
  if zeitgerecht then none else some false

/-- **§ 59 Abs 2 Satz 1:** In dem Antrag ist stets die Höhe der Sicherheitssumme anzugeben (Cent). -/
def antragNennHoehe (hoehe : Option Nat) : Bool := hoehe.isSome

/-- Form der Entscheidung. -/
inductive Form59 where
  | beschluss
  deriving DecidableEq, Repr

/-- **§ 59 Abs 2 Satz 2:** Über den Antrag ist durch Beschluss zu entscheiden.
@key p59/abs2/satz2 -/
def entscheidungsform : Form59 := .beschluss

/-- **§ 59 Abs 2 Satz 1:** Ein Antrag ist formgerecht, wenn er die Höhe nennt; was bei fehlender Höhe folgt, sagt der Satz nicht
(`none`).
@key p59/abs2/satz1 -/
def antragFormgerecht (hoehe : Option Nat) : Option Bool :=
  if antragNennHoehe hoehe then some true else none

/-! ## § 60: Beschluss über die Sicherheit, Frist, Eid -/

/-- **§ 60 Abs 2 Satz 1:** Die Sicherheitssumme richtet sich nach den voraussichtlichen Verteidigungskosten des Beklagten; die Kosten einer
etwaigen Widerklage zählen nicht.
@key p60/abs2/satz1 -/
def sicherheitssumme (verteidigungskosten _widerklagekosten : Nat) : Nat := verteidigungskosten

/-- Das Ergebnis des Fristablaufs. -/
inductive Folge60 where
  /-- Die Frist läuft noch. -/
  | fristLaeuft
  /-- Der Betrag wurde erlegt oder die Eidesleistung rechtzeitig angeboten. -/
  | erfuellt
  /-- Die Frist ist ohne Erlag abgelaufen, aber der Kläger wurde noch nicht einvernommen (Abs 3 Satz 3). -/
  | einvernehmungAusstehend
  /-- Die Frist ist abgelaufen, aber der Beklagte hat keinen Antrag gestellt. -/
  | antragAusstehend
  /-- Die Klage ist auf Antrag des Beklagten für zurückgenommen zu erklären (Abs 3 Satz 1). -/
  | klageGiltAlsZurueckgenommen
  /-- Das Rechtsmittel gilt als zurückgezogen, wenn der Antrag im Rechtsmittelverfahren gestellt wurde (Abs 3 Satz 1 und 2). -/
  | rechtsmittelGiltAlsZurueckgezogen
  /-- Wortlaut und Rechtsprechung (RS0036088) gehen verschieden aus. -/
  | offenWortlautGegenRechtsprechung
  /-- Erlag oder Ansuchen am Tag des Beschlusses über die Zurücknahme: Die Reihenfolge innerhalb des Tages ist nicht bekannt. -/
  | offenGleichtag
  deriving DecidableEq, Repr

/-- Der Stand des Verfahrens nach dem Beschluss. -/
structure Stand60 where
  /-- Tag der Zustellung des Beschlusses (Beginn der Frist). -/
  zustellung : Tag
  /-- Länge der vom Gericht bestimmten Frist in Tagen. -/
  fristTage : Nat
  /-- Der heutige Tag. -/
  heute : Tag
  /-- Tag des Erlags (`none`: nicht erlegt). -/
  erlag : Option Tag
  /-- Tag des Ansuchens um die Tagsatzung zur eidlichen Bekräftigung (`none`: nicht angesucht). -/
  ansuchenEid : Option Tag
  /-- Der Kläger wurde mündlich oder schriftlich einvernommen. -/
  einvernommen : Bool
  /-- Der Beklagte hat beantragt, die Klage für zurückgenommen (das Rechtsmittel für zurückgezogen) zu erklären. -/
  antragBeklagter : Bool
  /-- Der Antrag auf Sicherheit wurde im Rechtsmittelverfahren gestellt. -/
  imRechtsmittelverfahren : Bool
  /-- Tag des Beschlusses über die Zurücknahme (`none`: noch keiner). -/
  beschlussZuruecknahme : Option Tag
  deriving DecidableEq, Repr

/-- Das Ende der vom Gericht bestimmten Frist (§ 125 Abs 1, § 126 Abs 2). War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1 -/
def fristEnde60 (k : Fristkalender) (s : Stand60) : Tag :=
  letzterTag (fun a => tagesfristEnde k a s.fristTage) s.zustellung

/-- Wurde bis zum Tag `grenze` erlegt oder um die Eidestagsatzung angesucht? -/
def erfuelltBis (s : Stand60) (grenze : Tag) : Bool :=
  (match s.erlag with | some e => decide (e ≤ grenze) | none => false) ||
  (match s.ansuchenEid with | some e => decide (e ≤ grenze) | none => false)

/-- Der Ausgang nach dem Wortlaut: Maßgeblich ist der Ablauf der Frist. -/
def folgeNachWortlaut (k : Fristkalender) (s : Stand60) : Folge60 :=
  if erfuelltBis s (fristEnde60 k s) then .erfuellt
  else if s.heute ≤ fristEnde60 k s then .fristLaeuft
  else if !s.einvernommen then .einvernehmungAusstehend
  else if !s.antragBeklagter then .antragAusstehend
  else if s.imRechtsmittelverfahren then .rechtsmittelGiltAlsZurueckgezogen
  else .klageGiltAlsZurueckgenommen

/-- Wurde genau am Tag `t` erlegt oder um die Eidestagsatzung angesucht? -/
def erfuelltAm (s : Stand60) (t : Tag) : Bool :=
  (match s.erlag with | some e => decide (e = t) | none => false) ||
  (match s.ansuchenEid with | some e => decide (e = t) | none => false)

/-- Der Ausgang nach RS0036088: Der Kläger kann bis zum Beschluss über die Zurücknahme noch erlegen oder anbieten (die Frist bleibt
offen, solange nicht über den Antrag des Beklagten ausgesprochen wurde). Am Tag des Beschlusses selbst ist unbekannt, ob der Erlag davor
oder danach lag: `offenGleichtag` (wie bei § 54a am Tag der Vollstreckbarkeit). Das gilt nur für einen Erlag nach dem Fristende: Ein Erlag
innerhalb der Frist ist nach beiden Lesarten rechtzeitig (`erfuellt`). Annahme: Der Beschluss ergeht nach fruchtlosem Ablauf der Frist
(§ 60 Abs 3 Satz 1), der Beschlusstag liegt also nach `fristEnde60`; bei früherem Beschlusstag zählt das Fristende (der Beschluss wäre
unzulässig, das Modell wertet ihn nicht). -/
def folgeNachRechtsprechung (k : Fristkalender) (s : Stand60) : Folge60 :=
  let rest :=
    if s.heute ≤ fristEnde60 k s then .fristLaeuft
    else if !s.einvernommen then .einvernehmungAusstehend
    else if !s.antragBeklagter then .antragAusstehend
    else if s.imRechtsmittelverfahren then .rechtsmittelGiltAlsZurueckgezogen
    else .klageGiltAlsZurueckgenommen
  match s.beschlussZuruecknahme with
  | some b =>
    if erfuelltBis s (max (b - 1) (fristEnde60 k s)) then .erfuellt
    else if erfuelltAm s b then .offenGleichtag
    else rest
  | none => if erfuelltBis s (max s.heute (fristEnde60 k s)) then .erfuellt else rest

/-- **§ 60 Abs 1, Abs 2 Sätze 2 und 3, Abs 3:** Gibt dem Antrag statt, bestimmt das Gericht Betrag und Frist, binnen der zu erlegen oder die
Unfähigkeit zum Erlag eidlich zu bekräftigen ist; der Kläger muss binnen der Frist um die Tagsatzung ansuchen; die Eidesleistung selbst
darf auch später stattfinden (RS0036099; im Modell zählt das Ansuchen). Nach fruchtlosem Ablauf erklärt das Gericht auf Antrag
des Beklagten nach Einvernehmung des Klägers die Klage für zurückgenommen oder das Rechtsmittel für zurückgezogen. Wo Wortlaut und
RS0036088 verschieden ausgehen, ist das Ergebnis offen.
@key p60/abs1
@key p60/abs2/satz2
@key p60/abs3/satz1
@key p60/abs3/satz2
@key p60/abs3/satz3 -/
def folge60 (k : Fristkalender) (s : Stand60) : Folge60 :=
  if folgeNachRechtsprechung k s = .offenGleichtag then .offenGleichtag
  else if folgeNachWortlaut k s = folgeNachRechtsprechung k s then folgeNachWortlaut k s
  else .offenWortlautGegenRechtsprechung

/-! ## § 61: Wirkung des Antrags -/

/-- **§ 61 Abs 1:** Wird der Antrag rechtzeitig gestellt, ist der Beklagte bis zur Entscheidung darüber zur Fortsetzung des Verfahrens in
der Hauptsache nicht verpflichtet (`some false`); sonst trifft der Absatz keine Aussage (`none`).
@key p61/abs1 -/
def fortsetzungspflichtBeklagter (antragRechtzeitig entschieden : Bool) : Option Bool :=
  if antragRechtzeitig && !entschieden then some false else none

/-- **§ 61 Abs 2 Satz 1:** Wird der Antrag abgewiesen, kann das Gericht die Fortsetzung anordnen, ohne die Rechtskraft abzuwarten
(Ermächtigung, `ja`); ohne Abweisung trifft der Satz keine Aussage (`nichtGeregelt`).
@key p61/abs2/satz1 -/
def fortsetzungAnordenbar (antragAbgewiesen : Bool) : Ausgang := if antragAbgewiesen then .besteht else .nichtGeregelt

/-- **§ 61 Abs 2 Satz 2:** Gegen diese Anordnung findet ein Rekurs nicht statt.
@key p61/abs2/satz2 -/
def rekursGegenAnordnung : Bool := false

/-! ## Sätze -/

/-- § 56 Abs 1 und 2: Ohne Vereinbarung: Bargeld und mündelsichere Papiere ja; andere Papiere nur bei Ermangelung und genügender Deckung. -/
def lageBasis : Lage56 := ⟨false, false, .ja, .ja, .nein, .ja, true, true⟩

theorem zulaessig56_abs1_beispiele :
    zulaessig56 .bargeld lageBasis = .besteht ∧ zulaessig56 .muendelsichereWertpapiere lageBasis = .besteht ∧
    zulaessig56 .andereBoersennotierteWertpapiere lageBasis = .ausgeschlossen ∧
    zulaessig56 .andereBoersennotierteWertpapiere { lageBasis with keinBargeldOderMuendelsichere := true } = .besteht ∧
    zulaessig56 .andereBoersennotierteWertpapiere { lageBasis with keinBargeldOderMuendelsichere := true, deckungGenuegend := .nein } = .ausgeschlossen ∧
    zulaessig56 .andereBoersennotierteWertpapiere { lageBasis with keinBargeldOderMuendelsichere := true, deckungGenuegend := .offen } = .offen ∧
    zulaessig56 .andereBoersennotierteWertpapiere { lageBasis with keinBargeldOderMuendelsichere := false, deckungGenuegend := .offen } = .ausgeschlossen := by
  decide

/-- § 56 Abs 2: Einlagebuch nach Ermessen; Hypothek und Bürgen nur, wenn eine andere Art schwer beschaffbar ist. -/
theorem zulaessig56_abs2_beispiele :
    zulaessig56 .einlagebuch lageBasis = .besteht ∧
    zulaessig56 .muendelsichereWertpapiere { lageBasis with wertpapiereTauglich := false } = .ausgeschlossen ∧
    zulaessig56 .andereBoersennotierteWertpapiere { lageBasis with keinBargeldOderMuendelsichere := true, wertpapiereTauglich := false } = .ausgeschlossen ∧ zulaessig56 .einlagebuch { lageBasis with ermessenLaesstZu := .nein } = .ausgeschlossen ∧
    zulaessig56 .hypothek lageBasis = .ausgeschlossen ∧ zulaessig56 .buergen lageBasis = .ausgeschlossen ∧
    zulaessig56 .buergen { lageBasis with andereArtSchwerBeschaffbar := .ja, buergenGerichtsstandInland := false } = .ausgeschlossen ∧
    zulaessig56 .buergen { lageBasis with andereArtSchwerBeschaffbar := .ja } = .besteht ∧ zulaessig56 .hypothek { lageBasis with andereArtSchwerBeschaffbar := .ja } = .besteht ∧
    zulaessig56 .hypothek { lageBasis with andereArtSchwerBeschaffbar := .offen } = .offen ∧
    zulaessig56 .buergen { lageBasis with andereArtSchwerBeschaffbar := .ja } = .besteht ∧
    zulaessig56 .buergen { lageBasis with andereArtSchwerBeschaffbar := .ja, buergenZahlungsfaehig := .nein } = .ausgeschlossen ∧
    zulaessig56 .buergen { lageBasis with andereArtSchwerBeschaffbar := .offen, buergenZahlungsfaehig := .nein } = .ausgeschlossen := by
  decide

/-- § 56 Abs 1: Haben die Parteien etwas anderes vereinbart, sagt § 56 nichts, auch nicht zu Bargeld. -/
theorem vereinbarung_geht_vor (a : Art56) (l : Lage56) (h : l.vereinbartAnderes = true) : zulaessig56 a l = .nichtGeregelt := by
  simp [zulaessig56, h]

/-- § 56 Abs 1 Satz 2 und 3, Abs 3: Papiere tauglich nur bei beiden Voraussetzungen; der Kurs des Erlagstages entscheidet; der Erlag
begründet ein Pfandrecht. -/
theorem papiere_und_pfandrecht :
    wertpapierTauglich true true = true ∧ wertpapierTauglich false true = false ∧ wertpapierTauglich true false = false ∧
    wertDerWertpapiere 100 9500 = 950000 ∧ deckt 950000 950000 = true ∧ deckt 949999 950000 = false ∧
    pfandrechtDurchErlag true = some true ∧ pfandrechtDurchErlag false = none := by decide

/-- Ein ausländischer Kläger ohne Befreiung. -/
def klaeger : Klaeger57 := ⟨true, .nein, false, .nein, .nein, .gewoehnlich, false⟩

/-- § 57: Alle Ausgänge: Ausländer ohne Befreiung: Sicherheit; jede Befreiung einzeln: nein; offene Befreiung: offen; feststehende Befreiung
schlägt offene; Inländer: nein. -/
theorem sicherheit_beispiele :
    sicherheitZuLeisten klaeger = .ja ∧
    sicherheitZuLeisten { klaeger with auslaender := false } = .nein ∧
    sicherheitZuLeisten { klaeger with staatsvertragSetztAnderesFest := .ja } = .nein ∧
    sicherheitZuLeisten { klaeger with gewoehnlicherAufenthaltOesterreich := true } = .nein ∧
    sicherheitZuLeisten { klaeger with vollstreckungImAufenthaltsstaat := .ja } = .nein ∧
    sicherheitZuLeisten { klaeger with hinreichendesInlandsvermoegen := .ja } = .nein ∧
    sicherheitZuLeisten { klaeger with art := .ehestreitigkeit } = .nein ∧
    sicherheitZuLeisten { klaeger with art := .mandatsverfahren } = .nein ∧
    sicherheitZuLeisten { klaeger with art := .wechselverfahren } = .nein ∧
    sicherheitZuLeisten { klaeger with art := .widerklage } = .nein ∧
    sicherheitZuLeisten { klaeger with art := .aufforderungsklage } = .nein ∧
    sicherheitZuLeisten { klaeger with befreitDurchVerfahrenshilfe := true } = .nein ∧
    sicherheitZuLeisten { klaeger with vollstreckungImAufenthaltsstaat := .offen } = .offen ∧
    sicherheitZuLeisten { klaeger with vollstreckungImAufenthaltsstaat := .offen, art := .widerklage } = .nein ∧
    sicherheitZuLeisten { klaeger with staatsvertragSetztAnderesFest := .offen, hinreichendesInlandsvermoegen := .ja } = .nein := by
  decide

/-- § 58: Alle Ausgänge; ein unbestrittener deckender Teil nimmt § 58 weg, ohne dass § 58 das Verlangen sonst verneint (`none`). -/
theorem aenderung_beispiele :
    verlangenNachAenderung true false false = some true ∧ verlangenNachAenderung false true false = some true ∧
    verlangenNachAenderung true true true = none ∧ verlangenNachAenderung false false false = none ∧
    verlangenNachAenderung false false true = none := by decide

/-- § 59 Abs 1, beidseitig: Der Antrag vor dem Vorbringen und der Verhandlung ist zeitgerecht, gleichzeitig oder danach nicht; in den Fällen
des § 58 gibt es keinen Ausschluss. -/
theorem antrag_grenzen :
    antragNach59 false 1 (some 2) (some 3) = none ∧ antragNach59 false 2 (some 2) (some 3) = some false ∧
    antragNach59 false 1 (some 2) (some 1) = some false ∧ antragNach59 false 1 none none = none ∧
    antragNach59 true 9 (some 2) (some 3) = none := by decide

theorem antrag_inhalt :
    antragNennHoehe (some 100000) = true ∧ antragNennHoehe none = false ∧ antragFormgerecht (some 5) = some true ∧
    antragFormgerecht none = none ∧ entscheidungsform = .beschluss := by decide

/-- Dokumentationssatz zu § 60 Abs 2 Satz 1: Die Kosten der Widerklage gehen in die Sicherheitssumme nicht ein; der Satz folgt aus der Definition
(der Parameter wird nicht benutzt) und beweist nichts über das Gesetz. -/
theorem widerklage_unerheblich (v w w' : Nat) : sicherheitssumme v w = sicherheitssumme v w' := rfl

/-- Ein Stand: Beschluss zugestellt am Dienstag, 8. 12. 2026, Frist 14 Tage (Ende Dienstag, 22. 12., ein Werktag), heute Mittwoch, 23. 12. -/
def stand : Stand60 :=
  ⟨tagNr 2026 12 8, 14, tagNr 2026 12 23, none, none, true, true, false, none⟩

/-- § 60 Abs 3: Die Ausgänge: Frist läuft, erfüllt (Erlag, Ansuchen), einvernehmungs- und antragsabhängige Folgen, Klage gilt als
zurückgenommen, Rechtsmittel als zurückgezogen; Wortlaut gegen Rechtsprechung: offen; am Tag des Beschlusses: offen (Gleichtag). -/
theorem folge60_beispiele :
    fristEnde60 kalender2026 stand = tagNr 2026 12 22 ∧
    folge60 kalender2026 { stand with heute := tagNr 2026 12 22 } = .fristLaeuft ∧
    folge60 kalender2026 stand = .klageGiltAlsZurueckgenommen ∧
    folge60 kalender2026 { stand with imRechtsmittelverfahren := true } = .rechtsmittelGiltAlsZurueckgezogen ∧
    folge60 kalender2026 { stand with einvernommen := false } = .einvernehmungAusstehend ∧
    folge60 kalender2026 { stand with antragBeklagter := false } = .antragAusstehend ∧
    folge60 kalender2026 { stand with erlag := some (tagNr 2026 12 22) } = .erfuellt ∧
    folge60 kalender2026 { stand with ansuchenEid := some (tagNr 2026 12 22) } = .erfuellt ∧
    folge60 kalender2026 { stand with erlag := some (tagNr 2026 12 23) } = .offenWortlautGegenRechtsprechung ∧
    folge60 kalender2026 { stand with erlag := some (tagNr 2026 12 23), beschlussZuruecknahme := some (tagNr 2026 12 24) } =
      .offenWortlautGegenRechtsprechung ∧
    folge60 kalender2026 { stand with erlag := some (tagNr 2026 12 23), beschlussZuruecknahme := some (tagNr 2026 12 23) } =
      .offenGleichtag ∧
    folge60 kalender2026 { stand with ansuchenEid := some (tagNr 2026 12 23), beschlussZuruecknahme := some (tagNr 2026 12 23) } =
      .offenGleichtag ∧
    folge60 kalender2026 { stand with erlag := some (tagNr 2026 12 24), beschlussZuruecknahme := some (tagNr 2026 12 23) } =
      .klageGiltAlsZurueckgenommen ∧
    folge60 kalender2026 { stand with erlag := some (tagNr 2026 12 22), beschlussZuruecknahme := some (tagNr 2026 12 22) } = .erfuellt ∧
    folge60 kalender2026 { stand with beschlussZuruecknahme := some (tagNr 2026 12 23) } = .klageGiltAlsZurueckgenommen ∧
    folge60 kalender2026 { stand with erlag := some (tagNr 2026 12 22), beschlussZuruecknahme := some (tagNr 2026 12 24), heute := tagNr 2026 12 24 } =
      .erfuellt := by decide

/-- § 60 Abs 3: Fällt das Ende der Frist auf einen Sonntag, rückt es nach § 126 Abs 2 auf den Montag: Zustellung Freitag, 4. 12.; 16 Tage
später Sonntag, 20. 12.; der Erlag am Montag, 21. 12., ist rechtzeitig. -/
theorem frist_ende_verschoben :
    fristEnde60 kalender2026 { stand with zustellung := tagNr 2026 12 4, fristTage := 16 } = tagNr 2026 12 21 ∧
    folge60 kalender2026 { stand with zustellung := tagNr 2026 12 4, fristTage := 16, erlag := some (tagNr 2026 12 21), heute := tagNr 2026 12 21 } = .erfuellt := by decide

/-- § 61: Alle Ausgänge. -/
theorem abs61_beispiele :
    fortsetzungspflichtBeklagter true false = some false ∧ fortsetzungspflichtBeklagter true true = none ∧
    fortsetzungspflichtBeklagter false false = none ∧ fortsetzungAnordenbar true = .besteht ∧ fortsetzungAnordenbar false = .nichtGeregelt ∧
    rekursGegenAnordnung = false := by decide

end AustrianLawLean.ZPO.Sicherheitsleistung56
