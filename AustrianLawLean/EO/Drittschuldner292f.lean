import AustrianLawLean.EO.Freibetrag291a
import AustrianLawLean.EO.Zusammenrechnung292
import AustrianLawLean.EO.Kosten74
import AustrianLawLean.EO.Pfaendung294

/-!
# Berechnung durch den Drittschuldner, Entscheidung des Gerichts, Kosten der Berechnung (§§ 292f, 292g, 292h EO)

Wann die Zahlung des Drittschuldners schuldbefreiend wirkt, auch beim Jahreswechsel, wovon er bei Unterhaltspflichten, Entschädigungen und Sachleistungen auszugehen hat und wann er einen knapp pfändbaren Bezug ganz frei lassen darf (§ 292f); worüber das Exekutionsgericht auf Antrag entscheidet, wer den Antrag stellen darf, wer einzuvernehmen ist, was der Drittschuldner bis dahin zurückbehalten darf und wer die Kosten trägt (§ 292g); welchen Betrag der Drittschuldner für die Berechnung einbehalten darf, von wem, und wann der Gläubiger ihn dem Verpflichteten ersetzt (§ 292h). Den unpfändbaren Betrag rechnet `Freibetrag291a.freibetragNach291a` (Teil-Agent A), Antragsteller und Gegenstände der Anträge nach §§ 292 bis 292c kommen aus `Zusammenrechnung292` (`Zusammenrechnung292.Antragsteller292`, `Zusammenrechnung292.Gegenstand292`), die freie Überzeugung aus `ZPO.Beweisregeln266.betragFreiFestsetzbar`, die Fälle des § 75 aus `Kosten74.aberkennung75`, ob die Forderung beschränkt pfändbar ist, aus `Forderungen289.beschraenkt290a`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 292f (`NOR40233797`), § 292g (`NOR40233798`), § 292h (`NOR40021419`).

Zitierte Normen außerhalb der Fassung: EO § 75 (`NOR40233591`, in `Kosten74`, über `Kosten74.aberkennung75`), § 290a (`NOR40234147`, in `Forderungen289`, über `Forderungen289.beschraenkt290a`), § 291a (`NOR40233792`, in `Freibetrag291a`, über `Freibetrag291a.freibetragNach291a`), §§ 292 bis 292c (in `Zusammenrechnung292`, über `Zusammenrechnung292.Gegenstand292` und `Zusammenrechnung292.aufAntrag292`); ZPO § 273 (`NOR40030242`, in `ZPO.Beweisregeln266`, über `ZPO.Beweisregeln266.betragFreiFestsetzbar`); frühere Fassungen § 292j (`NOR40021420`, heute § 292f) und § 292k (`NOR12021237`, heute § 292g), je am 1. Juni 2021 abgefragt.

Frühere Fassungen (Geltung nach RIS, abgefragt mit Stichtag 1. 6. 2021, Gliederung vor BGBl. I Nr. 86/2021): Der heutige § 292f stand als § 292j (`NOR40021420`); Abs 1, 1a, 2 und 5 lauteten wie heute, Abs 3 nannte zusätzlich Werte ‚im Sozialversicherungsrecht‘, Abs 4 verwies auf ‚einen der in Abs. 3 genannten Werte‘. Der heutige § 292g stand als § 292k (`NOR12021237`); Abs 1 Z 3 nannte nur ‚die Gehaltsforderung oder eine andere in fortlaufenden Bezügen bestehende Forderung‘, Abs 4 lautete anders. § 292h hat dieselbe Dokumentnummer wie damals (`NOR40021419`).

Zitate:
* **§ 292f EO:**
  * § 292f Abs 1 Satz 1: „Die Zahlung des Drittschuldners wirkt schuldbefreiend, wenn ihn weder Vorsatz noch grobe Fahrlässigkeit trifft.“
  * § 292f Abs 1 Satz 2: „Dies ist jedenfalls gegeben, wenn der Drittschuldner nach dem Inhalt des Beschlusses, der den unpfändbaren Freibetrag festlegt, leistet.“
  * § 292f Abs 1a Satz 1: „Zahlt der Drittschuldner“
  * § 292f Abs 1a Z 1: „in den ersten beiden Monaten des Kalenderjahres entsprechend den im Vorjahr gültigen Beträgen oder“
  * § 292f Abs 1a Z 2: „während des ganzen Jahres entsprechend den im Jänner geltenden Beträgen,“
  * § 292f Abs 1a Schlussteil: „so wirkt dies schuldbefreiend.“
  * § 292f Abs 2: „Der Drittschuldner hat bei der Berücksichtigung der Unterhaltspflichten von den Angaben des Verpflichteten auszugehen, solange ihm deren Unrichtigkeit nicht bekannt ist.“
  * § 292f Abs 3 Satz 1: „Der Drittschuldner darf Entschädigungen nach § 290 Abs. 1 Z 1 höchstens mit einem der Werte berücksichtigen, die“
  * § 292f Abs 3 Z 1: „im Steuerrecht oder“
  * § 292f Abs 3 Z 2: „in Rechtsvorschriften und Kollektivverträgen, die für einen Personenkreis gelten, dem der Verpflichtete angehört,“
  * § 292f Abs 3 Schlussteil: „vorgesehen sind.“
  * § 292f Abs 4: „Der Drittschuldner hat bei der Berücksichtigung von Sachleistungen den im Steuerrecht vorgesehenen Wert zugrunde zu legen.“
  * § 292f Abs 5 Satz 1: „Der Drittschuldner kann den Gesamtbetrag einer Forderung als pfändungsfrei behandeln, wenn die nicht gerundete Berechnungsgrundlage den unpfändbaren Betrag um nicht mehr als“
  * § 292f Abs 5 Z 1: „10 Euro monatlich,“
  * § 292f Abs 5 Z 2: „2,5 Euro wöchentlich,“
  * § 292f Abs 5 Z 3: „0,5 Euro täglich“
  * § 292f Abs 5 Schlussteil: „übersteigt.“
* **§ 292g EO:**
  * § 292g Abs 1 Satz 1: „Das Exekutionsgericht hat auf Antrag – in den Fällen der Z 1 und 2 nach freier Überzeugung im Sinn des § 273 ZPO – zu entscheiden,“
  * § 292g Abs 1 Z 1: „ob bei der Berechnung des unpfändbaren Freibetrags Unterhaltspflichten zu berücksichtigen sind oder“
  * § 292g Abs 1 Z 2: „ob und inwieweit ein Bezug oder Bezugsteil pfändbar ist, insbesondere auch, ob die Entschädigungen nach § 290 Abs. 1 Z 1 dem tatsächlich erwachsenden Mehraufwand entsprechen, oder“
  * § 292g Abs 1 Z 3: „ob an der Forderung, deren Pfändung durch das Gericht bewilligt wurde, tatsächlich ein Pfandrecht begründet wurde.“
  * § 292g Abs 2: „Der Drittschuldner kann die von einem Antrag nach Abs. 1 erfassten Beträge bis zur rechtskräftigen Entscheidung des Gerichts zurückbehalten.“
  * § 292g Abs 3 Satz 1: „Antragsberechtigt sind neben den Parteien:“
  * § 292g Abs 3 Z 1: „der Drittschuldner für einen Antrag nach Abs. 1 sowie auf Änderung der Beschlüsse, die den unpfändbaren Freibetrag festlegen, nach § 292c,“
  * § 292g Abs 3 Z 2: „ein Dritter, dem der Verpflichtete gesetzlichen Unterhalt zu gewähren hat, für einen Antrag nach Abs. 1 Z 1, auf Erhöhung des unpfändbaren Betrags nach § 292a sowie auf Änderung der Beschlüsse, die den unpfändbaren Freibetrag festlegen, nach § 292c.“
  * § 292g Abs 3 Z 3: „ein betreibender Gläubiger sonstiger Forderungen, der einem betreibenden Gläubiger, der wegen einer Forderung nach § 291b Abs. 1 Exekution führt, nachfolgt, für einen Antrag nach § 292c.“
  * § 292g Abs 3 Schlussteil: „In diesen Fällen hat jede Partei ihre Kosten selbst zu tragen.“
  * § 292g Abs 4 Satz 1: „Vor der Entscheidung über folgende Anträge sind die Parteien und alle betreibenden Gläubiger, die auf den gegenständlichen Bezug Exekution führen, einzuvernehmen:“
  * § 292g Abs 4 Z 1: „nach Abs. 1,“
  * § 292g Abs 4 Z 2: „auf Zusammenrechnung und Festlegung des Werts der Sachleistungen nach § 292,“
  * § 292g Abs 4 Z 3: „auf Erhöhung des unpfändbaren Betrags nach § 292a,“
  * § 292g Abs 4 Z 4: „auf Herabsetzung des unpfändbaren Betrags nach § 292b und“
  * § 292g Abs 4 Z 5: „auf Änderung der Beschlüsse, die den unpfändbaren Freibetrag festlegen, nach § 292c.“
  * § 292g Abs 4 Schlussteil: „Der Beschluss wirkt in allen diesen Verfahren für die künftig fällig werdenden Bezugsteile.“
  * § 292g Abs 5 Satz 1: „In den Verfahren nach Abs. 4 kann der betreibende Gläubiger vom Verpflichteten den Ersatz seiner Kosten nur nach den Bestimmungen der ZPO und nur insoweit beanspruchen, als der Verpflichtete dem Antrag nicht zustimmt.“
  * § 292g Abs 5 Satz 2: „Dies gilt auch sinngemäß für einen Anspruch des Verpflichteten auf Kostenersatz.“
  * § 292g Abs 5 Satz 3: „Der Drittschuldner hat keinen Anspruch auf Kostenersatz und ist nicht zum Kostenersatz verpflichtet.“
  * § 292g Abs 6 Satz 1: „Wird einem betreibenden Gläubiger nach Erlassen eines Beschlusses nach Abs. 4 die Exekution bewilligt, so gilt der Beschluss auch für ihn.“
  * § 292g Abs 6 Satz 2: „Dem betreibenden Gläubiger ist der Beschluss zuzustellen; er kann auf dessen Antrag geändert werden.“
* **§ 292h EO:**
  * § 292h Abs 1 Satz 1: „Dem Drittschuldner steht für die Berechnung des unpfändbaren Teils einer beschränkt pfändbaren Geldforderung“
  * § 292h Abs 1 Z 1: „bei der ersten Zahlung an den betreibenden Gläubiger 2% von dem dem betreibenden Gläubiger zu zahlenden Betrag, höchstens jedoch 8 Euro,“
  * § 292h Abs 1 Z 2: „bei den weiteren Zahlungen 1%, höchstens jedoch 4 Euro,“
  * § 292h Abs 1 Schlussteil Satz 1: „zu.“
  * § 292h Abs 1 Schlussteil Satz 2: „Dieser Betrag ist von dem dem Verpflichteten zustehenden Betrag einzubehalten, sofern dadurch der unpfändbare Betrag nicht geschmälert wird; sonst von dem dem betreibenden Gläubiger zustehenden Betrag.“
  * § 292h Abs 2: „Ist die Berechnung des dem Drittschuldner nach Abs. 1 zustehenden Betrags strittig, so hat hierüber das Exekutionsgericht auf Antrag eines Beteiligten zu entscheiden.“
  * § 292h Abs 3: „In den Fällen des § 75 hat der betreibende Gläubiger dem Verpflichteten auf dessen Verlangen die Beträge zu ersetzen, die dem Drittschuldner nach Abs. 1 zugekommen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 292f (1 Treffer), § 292g (0 Treffer), § 292h (0 Treffer); dazu die Treffer zu § 292j (2 Treffer), die zur früheren Gliederung den heutigen § 292f betreffen. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 292f, OGH **RS0005038** (`ECLI:AT:OGH0002:1993:RS0005038`, 3Ob117/92; 3Ob191/10z; 2011-06-08): »Die Bewilligung einer Lohnpfändungsexekution unter Bezugnahme auf die vom Bundesminister für Justiz im Verordnungsweg kundgemachten Tabellen für die Berechnung der unpfändbaren Freibeträge stellt gegenüber einer unbeschränkten Exekution durch Pfändung und Überweisung ein Minus dar. Enthält der Antrag auf Pfändung und Überweisung von Forderungen keine Bezugnahme auf die Tabelle und keinen Hinweis auf die sich nach § 290 a EO ergebenden Pfändungsbeschränkungen, so ist die Exekution daher nicht zu versagen, sondern unter Bezugnahme auf die Tabelle zu bewilligen, weil die beschränkte Pfändbarkeit nach § 290 a EO von Amts wegen zu beachten ist.« Einordnung: Zur früheren Gliederung (der Inhalt des § 292f vor dem 1. 7. 2021 ist nicht gelesen); betrifft die Bewilligung, nicht die Berechnung durch den Drittschuldner: nicht einschlägig, nicht modelliert.
* § 292j, OGH **RS0112384** (`ECLI:AT:OGH0002:1999:RS0112384`, 9ObA105/99b; 9ObA159/07h; 8ObA86/07s; 2008-01-16): »Eine Schuldtilgung soll nur dann nicht eintreten, wenn den Drittschuldner "etwa" bei der Ermittlung der Berechnungsgrundlage und Berechnung des unpfändbaren Freibetrags ein grobes Verschulden trifft.« Einordnung: Zu § 292j in der Fassung bis 30. 6. 2021 (`NOR40021420`), deren Abs 1 wortgleich im heutigen § 292f Abs 1 steht (Wortlautvergleich, Fortgeltung); **Ergänzung** (siehe Spannungen): `befreiendNach292f`.
* § 292j, OGH **RS0115869** (`ECLI:AT:OGH0002:2001:RS0115869`, 9ObA220/01w; 9ObA159/07h; 8ObA86/07s; 2008-01-16): »Diese Bestimmung hat somit das Rechtsverhältnis des Drittschuldners zum betreibenden Gläubiger, nicht jedoch sein Verhältnis zum Verpflichteten im Auge.« Einordnung: Wie RS0112384 zur früheren Gliederung (Fortgeltung durch Wortlautvergleich); **Einschränkung** (siehe Spannungen): `befreiendNach292f` mit `Gegenueber292f.verpflichteter`.

## Spannungen

### Schuldbefreiung nur gegenüber dem betreibenden Gläubiger
**Art:** Einschränkung

**Wortlaut:** § 292f Abs 1 Satz 1 EO (`NOR40233797`): „Die Zahlung des Drittschuldners wirkt schuldbefreiend, wenn ihn weder Vorsatz noch grobe Fahrlässigkeit trifft.“

**Rechtsprechung:** OGH RS0115869, 8ObA86/07s, 2008-01-16: »Diese Bestimmung hat somit das Rechtsverhältnis des Drittschuldners zum betreibenden Gläubiger, nicht jedoch sein Verhältnis zum Verpflichteten im Auge.«

**Modell:** `befreiendNach292f` gibt nach dem Wortlaut die Befreiung gegenüber Gläubiger und Verpflichtetem, nach der Rechtsprechung gegenüber dem Verpflichteten ‚nicht geregelt‘; `befreiend292f` gibt dort offen (`befreiend292f_beispiele`).

### Grobes Verschulden schließt die Befreiung aus
**Art:** Ergänzung

**Wortlaut:** § 292f Abs 1 Satz 1 EO (`NOR40233797`): „Die Zahlung des Drittschuldners wirkt schuldbefreiend, wenn ihn weder Vorsatz noch grobe Fahrlässigkeit trifft.“

**Rechtsprechung:** OGH RS0112384, 8ObA86/07s, 2008-01-16: »Eine Schuldtilgung soll nur dann nicht eintreten, wenn den Drittschuldner "etwa" bei der Ermittlung der Berechnungsgrundlage und Berechnung des unpfändbaren Freibetrags ein grobes Verschulden trifft.«

**Modell:** `befreiendNach292f` gibt bei Vorsatz oder grober Fahrlässigkeit nach dem Wortlaut ‚nicht geregelt‘ (‚wenn‘ ohne ‚nur‘), nach der Rechtsprechung gegenüber dem Gläubiger keine Befreiung (‚ausgeschlossen‘); `befreiend292f` gibt offen (`befreiend292f_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚im Sinn des § 273 ZPO‘ (§ 292g Abs 1):** ob nur die freie Überzeugung gemeint ist oder auch die Voraussetzungen des § 273 Abs 1 ZPO (Grund steht fest, Beweis unverhältnismäßig schwer). Lesart `Lesart292g` in `ueberzeugungNach292g`; `ueberzeugung292g` gibt offen, wo die Lesarten abweichen.
* **‚2% … höchstens jedoch 8 Euro‘ (§ 292h Abs 1):** Rundung auf ganze Cent; der Rahmen umfasst Ab- und Aufrundung (`betrag292h`).
* **‚sofern dadurch der unpfändbare Betrag nicht geschmälert wird; sonst …‘ (§ 292h Abs 1):** ob der Betrag nur ganz oder auch teilweise vom Verpflichteten einbehalten wird (`Lesart292h`).
* **‚höchstens mit einem der Werte‘ (§ 292f Abs 3):** ist keiner der Werte vorgesehen, sagt der Text nicht, ob die Entschädigung gar nicht berücksichtigt werden darf (`entschaedigung292f` gibt offen).
* **‚für die künftig fällig werdenden Bezugsteile‘ (§ 292g Abs 4), ‚nach Erlassen eines Beschlusses‘ (§ 292g Abs 6):** am Tag des Beschlusses offen.

## Befunde

* **§ 292f Abs 1 Satz 2 (`befreiend292f_beschluss`):** Für alle Eingaben wirkt die Zahlung nach dem Inhalt des Beschlusses nach dem Wortlaut schuldbefreiend, nach der Rechtsprechung gegenüber dem Gläubiger auch.
* **§ 292f Abs 1a mit § 291a (`jahreswechsel292f_beispiele`):** Im Februar 2026 befreit die Zahlung nach dem Richtsatz 2025, im März nicht mehr nach Abs 1a; der Freibetrag nach `Freibetrag291a.freibetragNach291a` unterscheidet sich zwischen beiden Richtsätzen.
* **§ 292h Abs 1 (`betrag292h_hoechstens`):** Für alle Zahlungen ist der Betrag des Drittschuldners nie über 8 Euro (erste Zahlung) bzw. 4 Euro (weitere), untere Grenze nie über der oberen.
* **§ 292h Abs 1 Satz 2 (`einbehalt292h_schutz`):** Für alle Eingaben und beide Lesarten bleibt dem Verpflichteten mindestens der unpfändbare Betrag (wenn er ihn erhält), und die Teile ergeben zusammen den Betrag.
* **§ 292g Abs 3 (`antrag292g_beispiele`):** Der Drittschuldner darf Anträge nach Abs 1 und § 292c stellen, nicht nach § 292a; der Unterhaltsberechtigte nach Abs 1 Z 1, § 292a und § 292c.
* **§ 292g Abs 3 mit ‚auf Antrag‘ (`aufAntragBerechtigt292g_bruecke`):** Für alle Gegenstände, Anträge und Voraussetzungen rechnet `aufAntragBerechtigt292g` wie `Zusammenrechnung292.aufAntrag292`, wenn alle Antragsteller berechtigt sind, und gibt ‚ausgeschlossen‘, wenn keiner berechtigt ist (`aufAntragBerechtigt292g_beispiele`: Antrag nur eines anderen).
* **§ 292g Abs 5 (`kosten292g_spiegel`):** Für jede Zustimmung hat der Drittschuldner weder Anspruch auf Kostenersatz noch eine Pflicht dazu; die Pflicht des Verpflichteten entspricht dem Anspruch des Gläubigers und umgekehrt.

**Annahmen:**

* **Übergangsrecht:** §§ 292f und 292g gelten auch für Verfahren, die am 1. Juli 2021 schon anhängig waren (§ 502 Abs 3 EO, `Uebergang502.drittschuldner502`). Für § 292h ist angenommen, dass der Exekutionsantrag nach dem 30. Juni 2021 bei Gericht eingelangt ist (§ 502 Abs 1 Satz 2). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Rechtsfolge, Pflicht oder Befugnis = ‚besteht‘; ‚nur‘ (§ 292g Abs 5 Satz 1) = notwendige Bedingung; ‚keinen Anspruch‘, ‚nicht … verpflichtet‘, ‚darf … höchstens‘ = ‚ausgeschlossen‘; ‚wenn‘ ohne ‚nur‘ und Schweigen = ‚nicht geregelt‘. Bei `pfaendungsfrei292f`, `zurueckbehaltung292g`, `antrag292g`, `ueberzeugung292g` heißt ‚besteht‘ Befugnis, bei `kostenersatz292g` und `kostenanspruch292g` heißt ‚ausgeschlossen‘ ‚kein Anspruch auf Kostenersatz‘, bei `kostenpflicht292g` ‚keine Pflicht zum Kostenersatz‘.
* Antragsberechtigung (§ 292g Abs 3): Neben den Parteien sind nur die in Z 1 bis 3 Genannten antragsberechtigt (abschließende Aufzählung, Annahme); ‚auf Antrag‘ in § 292 Abs 2, Abs 5 Z 1 und §§ 292a bis 292c heißt daher ‚auf Antrag eines Berechtigten‘. `aufAntragBerechtigt292g` zählt nur Anträge, für die `antrag292g` die Befugnis gibt; ‚nicht geregelt‘ dort gilt als nicht berechtigt. Für § 292 Abs 2 stützt das der in `Zusammenrechnung292` gelesene Rechtssatz zur Entscheidung nur auf Antrag eines Berechtigten, für die anderen Anträge ist es Folgerung. `Zusammenrechnung292.aufAntrag292` selbst liest den Antragsteller nicht; die Brücke ist `aufAntragBerechtigt292g_bruecke`.
* Rundung: Den unpfändbaren Betrag (`pfaendungsfrei292f`, Eingabe) rechnen `Existenzminimum.freibetrag` und die Funktionen darüber mit der dort fest gewählten Rundung (Abschnitt ‚Annahmen (Rundung …)‘ im Kopf von `Existenzminimum`); `Freibetrag291a` führt die Rundungen als Lesarten und zeigt ihren Unterschied (`Freibetrag291a.grundbetrag291a_rundung`). An Cent-Grenzen des Abs 5 kann die Lesart das Ergebnis entscheiden.
* Beträge in Cent, Tage als `KalenderTag`. Verschulden (Vorsatz oder grobe Fahrlässigkeit), Zumutbarkeit des Beweises sind Wertungen; Zahlung nach Beschluss, Kenntnis, Werte, Antrag, Rechtskraft, Zustimmung und Zahlungen sind Tatsachen.
* Unmögliche Eingaben ergeben `none`: eine berücksichtigte Entschädigung über der tatsächlichen, ein Tag der Rechtskraft vor dem Antrag.

## Mutationstest

`tools/mutiere.py` mit `-j 1`. Erster Lauf: 114 Mutanten, 98 gültig, 89 getötet, 9 überlebt, 16 ungültig. Gegen die Überlebenden kamen Beispiele dazu (Entschädigung genau in tatsächlicher Höhe, Rechtskraft am Tag des Antrags und Zurückbehaltung am Tag des Antrags, Antrag des betreibenden Gläubigers nach Abs 1 Z 2, Rundung bei 1,01 Euro, Einbehalt genau im Raum über dem unpfändbaren Betrag, § 75 nach der Rechtsprechung zu § 35). Zweiter voller Lauf: 114 Mutanten, 98 gültig, 96 getötet, 2 überlebt, 16 ungültig; keine Definition ohne Killer, jeder Satz bricht unter einem Mutanten. Die zwei Überlebenden sind gleichwertig: vertauschte Argumente von `Zustaendigkeit5b.beide5b` in `befreiend292f` (symmetrisch) und die Negation der Feststellung des Grundes im Aufruf von `ueberzeugungNach292g` mit `Lesart292g.nurUeberzeugung` (diese Lesart liest sie nicht).

Ohne gültigen Werkzeug-Mutanten sind `antrag292g`, `einvernehmung292g` und `anspruch292h`. Handmutanten (Kopie unter `~/scratch/eo/tmp-B16/hm`), alle getötet: der Antrag des Drittschuldners nach § 292c ‚nicht geregelt‘ (`antrag292g_beispiele`), die Einvernehmung der Gläubiger auf den Bezug ‚nicht geregelt‘ (`verfahren292g_beispiele`), der Anspruch ohne Forderung des § 290a ‚besteht‘ (`kosten292h_beispiele`).

Review-Fix (Befunde 2 und 9): gezielter Lauf auf `aufAntragBerechtigt292g`, `kostenanspruch292g` und `kostenpflicht292g` (`-j 1`, Verzeichnis `~/scratch/mut/eo/fix16/Drittschuldner292f`): 6 Mutanten, 3 gültig, 3 getötet, 0 überlebt, 3 ungültig; jede der drei Definitionen hat einen Killer (gebrochen werden `aufAntragBerechtigt292g_bruecke`, `aufAntragBerechtigt292g_beispiele`, `verfahren292g_beispiele` und `kosten292g_spiegel`).

## Nicht modelliert

* ‚nach den Bestimmungen der ZPO‘ (§ 292g Abs 5 Satz 1): die Kostenersatzregeln der ZPO (§§ 41 ff ZPO) sind nicht modelliert; `kostenanspruch292g` und `kostenpflicht292g` rechnen nur die Grenze ‚nur insoweit‘.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 292f, 292g, 292h EO, OGH RS0112384, RS0115869 | `befreiend292f_beispiele`, `befreiend292f_beschluss`, `betrag292h_hoechstens`, `einbehalt292h_schutz`, `antrag292g_beispiele`, `aufAntragBerechtigt292g_bruecke`

namespace AustrianLawLean.EO.Drittschuldner292f

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Existenzminimum (Zeitraum)
open AustrianLawLean.EO.Zusammenrechnung292 (Antragsteller292 Gegenstand292)

/-! ## Schuldbefreiende Zahlung (§ 292f Abs 1 und 1a) -/

/-- Wem gegenüber die Zahlung befreien soll (OGH RS0115869). -/
inductive Gegenueber292f where
  /-- Gegenüber dem betreibenden Gläubiger. -/
  | glaeubiger
  /-- Gegenüber dem Verpflichteten. -/
  | verpflichteter
  deriving DecidableEq, Repr

/-- **§ 292f Abs 1 (je Sicht):** Wirkt die Zahlung des Drittschuldners schuldbefreiend? Satz 2: leistet er nach dem Inhalt des Beschlusses, der den Freibetrag festlegt (Tatsache), ‚jedenfalls‘ `besteht`. Sonst Satz 1: trifft ihn weder Vorsatz noch grobe Fahrlässigkeit (Wertung `nein` für Vorsatz oder grobe Fahrlässigkeit) `besteht`; trifft ihn eines, sagt der **Wortlaut** nichts (‚wenn‘ ohne ‚nur‘). Nach der **Rechtsprechung** tritt dann keine Befreiung ein (OGH RS0112384, `ausgeschlossen`), und die Bestimmung betrifft nur das Verhältnis zum Gläubiger (OGH RS0115869): gegenüber dem Verpflichteten ‚nicht geregelt‘.
    * @key p292f/abs1/satz1
    * @key p292f/abs1/satz2 -/
def befreiendNach292f (s : Sicht5b) (g : Gegenueber292f) (nachBeschluss : Bool) (vorsatzOderGrob : Wertung) : Ausgang :=
  match s with
  | .wortlaut => if nachBeschluss then .besteht else folgeWenn (Wertung.nicht vorsatzOderGrob)
  | .rechtsprechung =>
    match g with
    | .verpflichteter => .nichtGeregelt
    | .glaeubiger =>
      if nachBeschluss then .besteht
      else match vorsatzOderGrob with
        | .nein => .besteht
        | .ja => .ausgeschlossen
        | .offen => .offen

/-- **§ 292f Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p292f/abs1/satz1 -/
def befreiend292f (g : Gegenueber292f) (nachBeschluss : Bool) (vorsatzOderGrob : Wertung) : Ausgang :=
  beide5b (befreiendNach292f .wortlaut g nachBeschluss vorsatzOderGrob) (befreiendNach292f .rechtsprechung g nachBeschluss vorsatzOderGrob)

/-- **§ 292f Abs 1a:** Wirkt die Zahlung am Tag nach den Beträgen eines Richtsatzes (Cent, Eingabe wie in `Freibetrag291a.freibetragNach291a`) schuldbefreiend? Entspricht er dem im Jänner geltenden (Z 2) oder, in Jänner und Februar, dem im Vorjahr gültigen (Z 1): `besteht`; sonst sagt Abs 1a nichts (Abs 1 bleibt).
    * @key p292f/abs1a/satz1
    * @key p292f/abs1a/z1
    * @key p292f/abs1a/z2
    * @key p292f/abs1a/s1 -/
def jahreswechsel292f (tag : KalenderTag) (vorjahr jaenner verwendet : Nat) : Ausgang :=
  if verwendet = jaenner || (verwendet = vorjahr && tag.val.monat ≤ 2) then .besteht else .nichtGeregelt

/-! ## Grundlagen der Berechnung (§ 292f Abs 2 bis 5) -/

/-- **§ 292f Abs 2:** Hat der Drittschuldner bei den Unterhaltspflichten von den Angaben des Verpflichteten auszugehen? Solange ihm deren Unrichtigkeit nicht bekannt ist (Tatsache): `besteht`; danach sagt Abs 2 nichts.
    * @key p292f/abs2 -/
def angaben292f (unrichtigkeitBekannt : Bool) : Ausgang :=
  if unrichtigkeitBekannt then .nichtGeregelt else .besteht

/-- **§ 292f Abs 3:** Darf der Drittschuldner eine Entschädigung nach § 290 Abs 1 Z 1 mit dem Betrag (Cent) berücksichtigen? ‚höchstens mit einem der Werte‘ des Steuerrechts (Z 1) oder der für den Verpflichteten geltenden Rechtsvorschriften und Kollektivverträge (Z 2; vorgesehene Werte als Liste): bis zum höchsten `nichtGeregelt` (zulässig), darüber `ausgeschlossen`; ist kein Wert vorgesehen, `offen` (Wortlautfrage). Ein Betrag über der tatsächlichen Entschädigung: `none`.
    * @key p292f/abs3/satz1
    * @key p292f/abs3/z1
    * @key p292f/abs3/z2
    * @key p292f/abs3/s1 -/
def entschaedigung292f (tatsaechlich : Nat) (steuer : Option Nat) (vorschriften : List Nat) (betrag : Nat) : Option Ausgang :=
  if tatsaechlich < betrag then none
  else
    let werte := steuer.toList ++ vorschriften
    match werte.max? with
    | none => some (if betrag = 0 then .nichtGeregelt else .offen)
    | some m => some (if betrag ≤ m then .nichtGeregelt else .ausgeschlossen)

/-- **§ 292f Abs 4:** Legt der Drittschuldner der Sachleistung den richtigen Wert zugrunde? Den im Steuerrecht vorgesehenen Wert (Cent): `besteht`; einen anderen: `ausgeschlossen`. Hat das Gericht den Wert festgelegt (§ 292 Abs 5, Tatsache), sagt Abs 4 nichts.
    * @key p292f/abs4 -/
def sachwert292f (gerichtlichFestgelegt : Bool) (steuerwert angesetzt : Nat) : Ausgang :=
  if gerichtlichFestgelegt then .nichtGeregelt
  else if angesetzt = steuerwert then .besteht else .ausgeschlossen

/-- **§ 292f Abs 5:** Darf der Drittschuldner den Gesamtbetrag als pfändungsfrei behandeln (Befugnis)? Übersteigt die nicht gerundete Berechnungsgrundlage den unpfändbaren Betrag (Cent, etwa `Freibetrag291a.freibetragNach291a`) um nicht mehr als 10 Euro monatlich, 2,5 Euro wöchentlich oder 0,5 Euro täglich: `besteht`; übersteigt sie ihn gar nicht oder um mehr, sagt Abs 5 nichts. Der unpfändbare Betrag ist Eingabe; seine Rundung legt die rechnende Funktion fest (feste Lesart in `Existenzminimum`, Annahme im Kopf).
    * @key p292f/abs5/satz1
    * @key p292f/abs5/z1
    * @key p292f/abs5/z2
    * @key p292f/abs5/z3
    * @key p292f/abs5/s1 -/
def pfaendungsfrei292f (z : Zeitraum) (berechnungsgrundlage unpfaendbar : Nat) : Ausgang :=
  let grenze := match z with
    | .monat => 1000
    | .woche => 250
    | .tag => 50
  if unpfaendbar < berechnungsgrundlage && berechnungsgrundlage ≤ unpfaendbar + grenze then .besteht else .nichtGeregelt

/-! ## Entscheidung des Gerichts (§ 292g) -/

/-- Die Fragen des § 292g Abs 1. -/
inductive Frage292g where
  /-- Z 1: ob Unterhaltspflichten zu berücksichtigen sind. -/
  | z1
  /-- Z 2: ob und inwieweit ein Bezug oder Bezugsteil pfändbar ist. -/
  | z2
  /-- Z 3: ob an der Forderung tatsächlich ein Pfandrecht begründet wurde. -/
  | z3
  deriving DecidableEq, Repr

/-- **§ 292g Abs 1 Satz 1:** Hat das Exekutionsgericht über eine der Fragen der Z 1 bis 3 (`Frage292g`) zu entscheiden? Auf Antrag (Tatsache): `besteht`; ohne Antrag sagt Abs 1 nichts.
    * @key p292g/abs1/satz1 -/
def entscheidung292g (antrag : Bool) : Ausgang :=
  if antrag then .besteht else .nichtGeregelt

/-- Wie ‚nach freier Überzeugung im Sinn des § 273 ZPO‘ zu lesen ist (Wortlautfrage). -/
inductive Lesart292g where
  /-- Nur die freie Überzeugung, ohne die Voraussetzungen des § 273 Abs 1 ZPO. -/
  | nurUeberzeugung
  /-- Mit den Voraussetzungen des § 273 Abs 1 ZPO (`ZPO.Beweisregeln266.betragFreiFestsetzbar`). -/
  | mitVoraussetzungen
  deriving DecidableEq, Repr

/-- **§ 292g Abs 1 Satz 1 mit § 273 ZPO (eine Lesart):** Darf das Gericht nach freier Überzeugung entscheiden (Befugnis)? In den Fällen der Z 1 und 2; nach `Lesart292g.mitVoraussetzungen` nur, wenn die Voraussetzungen des § 273 Abs 1 ZPO vorliegen (Grund steht fest, Tatsache; Beweis unverhältnismäßig schwer, Wertung). Bei Z 3 sagt der Satz nichts.
    * @key p292g/abs1/satz1
    * @key p292g/abs1/z1
    * @key p292g/abs1/z2
    * @key p292g/abs1/z3 -/
def ueberzeugungNach292g (l : Lesart292g) (f : Frage292g) (grundSteht : Bool) (beweisUnzumutbar : Wertung) : Ausgang :=
  match f with
  | .z3 => .nichtGeregelt
  | _ => match l with
    | .nurUeberzeugung => .besteht
    | .mitVoraussetzungen => ZPO.Beweisregeln266.betragFreiFestsetzbar grundSteht beweisUnzumutbar

/-- **§ 292g Abs 1 Satz 1 mit § 273 ZPO (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p292g/abs1/satz1 -/
def ueberzeugung292g (f : Frage292g) (grundSteht : Bool) (beweisUnzumutbar : Wertung) : Ausgang :=
  beide5b (ueberzeugungNach292g .nurUeberzeugung f grundSteht beweisUnzumutbar)
    (ueberzeugungNach292g .mitVoraussetzungen f grundSteht beweisUnzumutbar)

/-- **§ 292g Abs 2:** Darf der Drittschuldner am Tag die vom Antrag erfassten Beträge zurückbehalten (Befugnis)? Ab dem Antrag nach Abs 1 (Tag) bis zur rechtskräftigen Entscheidung (Tag; noch nicht: `none` als Eingabe): `besteht`; ab der Rechtskraft und vor dem Antrag sagt Abs 2 nichts. Rechtskraft vor dem Antrag: `none`.
    * @key p292g/abs2 -/
def zurueckbehaltung292g (antrag : KalenderTag) (rechtskraft : Option KalenderTag) (tag : KalenderTag) : Option Ausgang :=
  match rechtskraft with
  | some r =>
    if r.val.toTag < antrag.val.toTag then none
    else some (if antrag.val.toTag ≤ tag.val.toTag && tag.val.toTag < r.val.toTag then .besteht else .nichtGeregelt)
  | none => some (if antrag.val.toTag ≤ tag.val.toTag then .besteht else .nichtGeregelt)

/-- Ein Antrag, über den nach § 292g entschieden wird: nach Abs 1 oder nach §§ 292 bis 292c (`Zusammenrechnung292.Gegenstand292`). -/
inductive Antrag292g where
  /-- Nach Abs 1 zur Frage. -/
  | abs1 (f : Frage292g)
  /-- Nach §§ 292 bis 292c. -/
  | nach292 (g : Gegenstand292)
  deriving DecidableEq, Repr

/-- Ist die Person Partei (Verpflichteter oder betreibender Gläubiger)? -/
def partei292g : Antragsteller292 → Bool
  | .verpflichteter => true
  | .betreibenderGlaeubiger => true
  | _ => false

/-- **§ 292g Abs 3 Satz 1, Z 1 bis 3:** Darf die Person den Antrag stellen (Befugnis)? Die Parteien (‚neben den Parteien‘): `besteht`. Der Drittschuldner für Anträge nach Abs 1 und nach § 292c; der Unterhaltsberechtigte für Abs 1 Z 1, § 292a und § 292c; der nachfolgende Gläubiger sonstiger Forderungen (hinter einem Gläubiger nach § 291b Abs 1) für § 292c: `besteht`. Sonst sagt Abs 3 nichts.
    * @key p292g/abs3/satz1
    * @key p292g/abs3/z1
    * @key p292g/abs3/z2
    * @key p292g/abs3/z3 -/
def antrag292g (a : Antragsteller292) (x : Antrag292g) : Ausgang :=
  if partei292g a then .besteht
  else match a, x with
    | .drittschuldner, .abs1 _ => .besteht
    | .drittschuldner, .nach292 .aenderung => .besteht
    | .unterhaltsberechtigter, .abs1 .z1 => .besteht
    | .unterhaltsberechtigter, .nach292 .erhoehung => .besteht
    | .unterhaltsberechtigter, .nach292 .aenderung => .besteht
    | .nachfolgenderGlaeubiger, .nach292 .aenderung => .besteht
    | _, _ => .nichtGeregelt

/-- **§ 292g Abs 3 mit § 292 Abs 2, Abs 5 Z 1, §§ 292a bis 292c (‚auf Antrag‘ eines Berechtigten):** Hat das Gericht über den Gegenstand (`Zusammenrechnung292.Gegenstand292`) zu entscheiden? Wie `Zusammenrechnung292.aufAntrag292`, aber es zählen nur die Anträge, deren Antragsteller für diesen Gegenstand nach `antrag292g` berechtigt ist (dort Befugnis); ein Antrag nur von Personen, die Abs 3 nicht nennt, löst die Pflicht nicht aus (`ausgeschlossen`, Annahme im Kopf). Jeder Gegenstand der §§ 292 bis 292c ist ein Antrag, für den Abs 3 die Berechtigung regelt (Parteien stets, Dritte nur nach Z 1 bis 3).
    * @key p292g/abs3/satz1 -/
def aufAntragBerechtigt292g (g : Gegenstand292) (antraege : List Zusammenrechnung292.Antrag292) (voraussetzung : Wertung) : Ausgang :=
  Zusammenrechnung292.aufAntrag292 g
    (antraege.filter fun a => antrag292g a.antragsteller (.nach292 a.gegenstand) == .besteht) voraussetzung

/-- **§ 292g Abs 3 Schlussteil:** Hat eine Partei Anspruch auf Ersatz ihrer Kosten? ‚In diesen Fällen‘ (Antrag einer Person, die nicht Partei ist, nach Abs 3, `antrag292g`): `ausgeschlossen` (jede trägt ihre Kosten); sonst sagt der Satz nichts.
    * @key p292g/abs3/s1 -/
def kostenersatz292g (a : Antragsteller292) (x : Antrag292g) : Ausgang :=
  if !partei292g a && antrag292g a x == .besteht then .ausgeschlossen else .nichtGeregelt

/-- Wer vor der Entscheidung einzuvernehmen sein kann (§ 292g Abs 4). -/
inductive Beteiligter292g where
  /-- Eine Partei. -/
  | partei
  /-- Ein betreibender Gläubiger, der auf den Bezug Exekution führt. -/
  | glaeubigerAufBezug
  /-- Der Drittschuldner. -/
  | drittschuldner
  /-- Ein anderer. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 292g Abs 4 Satz 1, Z 1 bis 5:** Ist der Beteiligte vor der Entscheidung über einen der Anträge (Abs 1, Zusammenrechnung und Sachwert nach § 292, §§ 292a, 292b, 292c, alle `Antrag292g`) einzuvernehmen? Die Parteien und die Gläubiger, die auf den Bezug Exekution führen: `besteht`; andere nennt Abs 4 nicht.
    * @key p292g/abs4/satz1
    * @key p292g/abs4/z1
    * @key p292g/abs4/z2
    * @key p292g/abs4/z3
    * @key p292g/abs4/z4
    * @key p292g/abs4/z5 -/
def einvernehmung292g : Beteiligter292g → Ausgang
  | .partei => .besteht
  | .glaeubigerAufBezug => .besteht
  | _ => .nichtGeregelt

/-- **§ 292g Abs 4 Schlussteil, Abs 6 Satz 1:** Wirkt der Beschluss für einen Tag nach ihm (der Fälligkeit eines Bezugsteils bzw. der Bewilligung für einen weiteren Gläubiger)? Später als der Beschluss: `besteht`; am Tag des Beschlusses `offen` (‚künftig‘, ‚nach Erlassen‘); davor sagt der Text nichts.
    * @key p292g/abs4/s1
    * @key p292g/abs6/satz1 -/
def wirkung292g (beschluss tag : KalenderTag) : Ausgang :=
  if beschluss.val.toTag < tag.val.toTag then .besteht
  else if beschluss.val.toTag = tag.val.toTag then .offen
  else .nichtGeregelt

/-- **§ 292g Abs 6 Satz 2:** Ist dem später bewilligten Gläubiger der Beschluss zuzustellen, und kann er auf dessen Antrag geändert werden (Pflicht bzw. Befugnis)? Gilt der Beschluss für ihn (`wirkung292g`): diese Folge; sonst ‚nicht geregelt‘.
    * @key p292g/abs6/satz2 -/
def zustellung292g (beschluss bewilligung : KalenderTag) : Ausgang :=
  wirkung292g beschluss bewilligung

/-- Wer in den Verfahren nach § 292g Abs 4 am Kostenersatz beteiligt ist, als Berechtigter oder als Verpflichteter (§ 292g Abs 5). -/
inductive Kosten292g where
  /-- Der betreibende Gläubiger (Satz 1; als Verpflichteter des Ersatzes sinngemäß nach Satz 2). -/
  | glaeubiger
  /-- Der Verpflichtete (Satz 2, sinngemäß; als Verpflichteter des Ersatzes nach Satz 1). -/
  | verpflichteter
  /-- Der Drittschuldner (Satz 3). -/
  | drittschuldner
  deriving DecidableEq, Repr

/-- **§ 292g Abs 5 Satz 1 bis 3 (Anspruch):** Hat die Person in den Verfahren nach Abs 4 Anspruch auf Kostenersatz? Der Gläubiger vom Verpflichteten und (sinngemäß, Satz 2) der Verpflichtete vom Gläubiger ‚nur insoweit, als‘ der Gegner dem Antrag nicht zustimmt (Tatsache): notwendige Bedingung (stimmt er zu, `ausgeschlossen`; sonst ‚nicht geregelt‘, die Regeln der ZPO entscheiden). Der Drittschuldner ‚hat keinen Anspruch auf Kostenersatz‘: `ausgeschlossen`. Ob die Person selbst Kosten zu ersetzen hat, beantwortet `kostenpflicht292g`.
    * @key p292g/abs5/satz1
    * @key p292g/abs5/satz2
    * @key p292g/abs5/satz3 -/
def kostenanspruch292g (k : Kosten292g) (gegnerStimmtZu : Bool) : Ausgang :=
  match k with
  | .drittschuldner => .ausgeschlossen
  | _ => notwendigeBedingung (Wertung.ofBool !gegnerStimmtZu)

/-- **§ 292g Abs 5 Satz 1 bis 3 (Pflicht):** Ist die Person in den Verfahren nach Abs 4 zum Kostenersatz verpflichtet? Der Verpflichtete gegenüber dem Gläubiger (Satz 1) und (sinngemäß, Satz 2) der Gläubiger gegenüber dem Verpflichteten ‚nur insoweit, als‘ die Person selbst dem Antrag nicht zustimmt (Tatsache): notwendige Bedingung (stimmt sie zu, `ausgeschlossen`; sonst ‚nicht geregelt‘, die Regeln der ZPO entscheiden). Der Drittschuldner ‚ist nicht zum Kostenersatz verpflichtet‘: `ausgeschlossen`. Den Anspruch beantwortet `kostenanspruch292g`.
    * @key p292g/abs5/satz1
    * @key p292g/abs5/satz2
    * @key p292g/abs5/satz3 -/
def kostenpflicht292g (k : Kosten292g) (stimmtZu : Bool) : Ausgang :=
  match k with
  | .drittschuldner => .ausgeschlossen
  | _ => notwendigeBedingung (Wertung.ofBool !stimmtZu)

/-! ## Kosten der Berechnung (§ 292h) -/

/-- **§ 292h Abs 1 Satz 1 und Schlussteil Satz 1:** Steht dem Drittschuldner ein Betrag für die Berechnung zu? Bei einer beschränkt pfändbaren Geldforderung (`Forderungen289.beschraenkt290a`; keine Forderung des § 290a: `none` als Eingabe, ‚nicht geregelt‘): wie dort.
    * @key p292h/abs1/satz1
    * @key p292h/abs1/s1/satz1 -/
def anspruch292h (a : Option Forderungen289.Anspruch290a) : Ausgang :=
  match a with
  | none => .nichtGeregelt
  | some x => Forderungen289.beschraenkt290a x

/-- **§ 292h Abs 1 Z 1 und 2:** Der Betrag des Drittschuldners (Cent) als Rahmen (abgerundet, aufgerundet): bei der ersten Zahlung 2 % des an den Gläubiger zu zahlenden Betrags, höchstens 8 Euro; bei weiteren 1 %, höchstens 4 Euro.
    * @key p292h/abs1/z1
    * @key p292h/abs1/z2 -/
def betrag292h (erste : Bool) (zahlung : Nat) : Nat × Nat :=
  let p := if erste then 2 else 1
  let h := if erste then 800 else 400
  (min h (zahlung * p / 100), min h ((zahlung * p + 99) / 100))

/-- Wie ‚sofern dadurch der unpfändbare Betrag nicht geschmälert wird; sonst …‘ zu lesen ist (Wortlautfrage). -/
inductive Lesart292h where
  /-- Der Betrag wird ganz vom Verpflichteten oder ganz vom Gläubiger einbehalten. -/
  | ganz
  /-- Vom Verpflichteten so viel, wie ohne Schmälerung möglich, der Rest vom Gläubiger. -/
  | teilweise
  deriving DecidableEq, Repr

/-- **§ 292h Abs 1 Schlussteil Satz 2 (eine Lesart):** Wie viel (Cent) wird vom Betrag des Verpflichteten und wie viel von dem des Gläubigers einbehalten? Vom Verpflichteten nur, soweit ihm der unpfändbare Betrag bleibt; sonst vom Gläubiger.
    * @key p292h/abs1/s1/satz2 -/
def einbehalt292h (l : Lesart292h) (anVerpflichteten unpfaendbar betrag : Nat) : Nat × Nat :=
  let raum := anVerpflichteten - unpfaendbar
  match l with
  | .ganz => if betrag ≤ raum then (betrag, 0) else (0, betrag)
  | .teilweise => (min betrag raum, betrag - min betrag raum)

/-- **§ 292h Abs 2:** Hat das Exekutionsgericht über die Berechnung zu entscheiden? Ist sie strittig und beantragt ein Beteiligter die Entscheidung (Tatsachen): `besteht`; sonst ‚nicht geregelt‘.
    * @key p292h/abs2 -/
def entscheidung292h (strittig antragBeteiligter : Bool) : Ausgang :=
  if strittig && antragBeteiligter then .besteht else .nichtGeregelt

/-- **§ 292h Abs 3 mit § 75 (je Sicht):** Hat der Gläubiger dem Verpflichteten die Beträge zu ersetzen, die dem Drittschuldner zugekommen sind? ‚In den Fällen des § 75‘: wenn dem Gläubiger nach `Kosten74.aberkennung75` die Kosten abzuerkennen sind (dort `ausgeschlossen`), auf Verlangen des Verpflichteten (Tatsache) `besteht`; ist das offen, `offen`; sonst ‚nicht geregelt‘.
    * @key p292h/abs3 -/
def ersatzNach292h (s : Sicht5b) (einstellung : Ausgang) (g : Kosten74.Grund75) (bekannt vorTatsache trotzKenntnis : Wertung)
    (verlangt : Bool) : Ausgang :=
  if !verlangt then .nichtGeregelt
  else match Kosten74.aberkennung75 s einstellung g bekannt vorTatsache trotzKenntnis with
    | .ausgeschlossen => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt

/-- **§ 292h Abs 3 mit § 75 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p292h/abs3 -/
def ersatz292h (einstellung : Ausgang) (g : Kosten74.Grund75) (bekannt vorTatsache trotzKenntnis : Wertung) (verlangt : Bool) : Ausgang :=
  beide5b (ersatzNach292h .wortlaut einstellung g bekannt vorTatsache trotzKenntnis verlangt)
    (ersatzNach292h .rechtsprechung einstellung g bekannt vorTatsache trotzKenntnis verlangt)

/-! ## Sätze -/

/-- **§ 292f Abs 1 (Beispiele):** Ohne grobes Verschulden befreit die Zahlung; bei grobem Verschulden gegenüber dem Gläubiger nach dem Wortlaut nicht geregelt, nach der Rechtsprechung keine Befreiung, zusammen offen; gegenüber dem Verpflichteten nach der Rechtsprechung nicht geregelt, zusammen offen. -/
theorem befreiend292f_beispiele :
    befreiend292f .glaeubiger false .nein = .besteht ∧
    befreiendNach292f .wortlaut .glaeubiger false .ja = .nichtGeregelt ∧
    befreiendNach292f .rechtsprechung .glaeubiger false .ja = .ausgeschlossen ∧
    befreiend292f .glaeubiger false .ja = .offen ∧
    befreiend292f .glaeubiger false .offen = .offen ∧
    befreiendNach292f .rechtsprechung .verpflichteter false .nein = .nichtGeregelt ∧
    befreiend292f .verpflichteter false .nein = .offen := by
  decide

/-- **§ 292f Abs 1 Satz 2 (für alle Eingaben):** Nach dem Inhalt des Beschlusses gezahlt, befreit die Zahlung nach dem Wortlaut jedenfalls und nach der Rechtsprechung gegenüber dem Gläubiger auch, bei jedem Verschulden. -/
theorem befreiend292f_beschluss (g : Gegenueber292f) (w : Wertung) :
    befreiendNach292f .wortlaut g true w = .besteht ∧ befreiend292f .glaeubiger true w = .besteht := by
  cases w <;> simp [befreiendNach292f, befreiend292f, beide5b]

/-- **§ 292f Abs 1a mit § 291a (Beispiele):** Richtsatz 2025 und 2026: im Februar 2026 befreit die Zahlung nach dem Richtsatz 2025, im März nicht nach Abs 1a; nach dem Jänner-Richtsatz das ganze Jahr. Der Freibetrag nach `Freibetrag291a.freibetragNach291a` (1 500 Euro, keine Unterhaltspflichten, Sonderzahlungen) ist mit dem Richtsatz 2025 kleiner als mit 2026. -/
theorem jahreswechsel292f_beispiele :
    jahreswechsel292f (kt 2026 2 27) Existenzminimum.richtsatz2025 Existenzminimum.richtsatz2026 Existenzminimum.richtsatz2025 = .besteht ∧
    jahreswechsel292f (kt 2026 3 2) Existenzminimum.richtsatz2025 Existenzminimum.richtsatz2026 Existenzminimum.richtsatz2025 = .nichtGeregelt ∧
    jahreswechsel292f (kt 2026 12 1) Existenzminimum.richtsatz2025 Existenzminimum.richtsatz2026 Existenzminimum.richtsatz2026 = .besteht ∧
    Freibetrag291a.freibetragNach291a .jePerson .aufCent .monat Existenzminimum.richtsatz2025 true 0 150000 <
      Freibetrag291a.freibetragNach291a .jePerson .aufCent .monat Existenzminimum.richtsatz2026 true 0 150000 := by
  decide

/-- **§ 292f Abs 2 bis 5 (Grenzen):** Angaben gelten bis zur Kenntnis der Unrichtigkeit. Entschädigung bis zum höchsten Wert zulässig, darüber ausgeschlossen, ohne Wert offen, über der tatsächlichen unmöglich. Sachwert nach Steuerrecht. Abs 5: unpfändbar 1 200 Euro, monatlich: 1 210 Euro frei, 1 210,01 nicht nach Abs 5, 1 200 Euro nicht nach Abs 5; wöchentlich bis 2,50 Euro, täglich bis 0,50 Euro. -/
theorem grundlagen292f_grenzen :
    angaben292f false = .besteht ∧ angaben292f true = .nichtGeregelt ∧
    entschaedigung292f 50000 (some 30000) [40000] 40000 = some .nichtGeregelt ∧
    entschaedigung292f 50000 (some 30000) [40000] 40001 = some .ausgeschlossen ∧
    entschaedigung292f 50000 none [] 1 = some .offen ∧
    entschaedigung292f 50000 none [] 0 = some .nichtGeregelt ∧
    entschaedigung292f 50000 (some 30000) [] 50001 = none ∧
    entschaedigung292f 40000 (some 50000) [] 40000 = some .nichtGeregelt ∧
    sachwert292f false 20000 20000 = .besteht ∧ sachwert292f false 20000 15000 = .ausgeschlossen ∧
    sachwert292f true 20000 15000 = .nichtGeregelt ∧
    pfaendungsfrei292f .monat 121000 120000 = .besteht ∧ pfaendungsfrei292f .monat 121001 120000 = .nichtGeregelt ∧
    pfaendungsfrei292f .monat 120000 120000 = .nichtGeregelt ∧
    pfaendungsfrei292f .woche 30250 30000 = .besteht ∧ pfaendungsfrei292f .woche 30251 30000 = .nichtGeregelt ∧
    pfaendungsfrei292f .tag 4050 4000 = .besteht ∧ pfaendungsfrei292f .tag 4051 4000 = .nichtGeregelt := by
  decide

/-- **§ 292g Abs 1 und 2 (Beispiele):** Auf Antrag zu entscheiden. Freie Überzeugung bei Z 1 und 2: nach beiden Lesarten, wenn die Voraussetzungen des § 273 vorliegen; sonst offen; bei Z 3 nicht geregelt. Zurückbehaltung vom Antrag (1. 12.) an, diesen Tag eingeschlossen, bis vor der Rechtskraft (15. 12.); Rechtskraft am Tag des Antrags: keine; Rechtskraft vor dem Antrag unmöglich. -/
theorem entscheidung292g_beispiele :
    entscheidung292g true = .besteht ∧ entscheidung292g false = .nichtGeregelt ∧
    ueberzeugung292g .z1 true .ja = .besteht ∧ ueberzeugung292g .z2 false .ja = .offen ∧
    ueberzeugung292g .z3 true .ja = .nichtGeregelt ∧
    zurueckbehaltung292g (kt 2026 12 1) (some (kt 2026 12 15)) (kt 2026 11 30) = some .nichtGeregelt ∧
    zurueckbehaltung292g (kt 2026 12 1) (some (kt 2026 12 15)) (kt 2026 12 1) = some .besteht ∧
    zurueckbehaltung292g (kt 2026 12 1) (some (kt 2026 12 15)) (kt 2026 12 14) = some .besteht ∧
    zurueckbehaltung292g (kt 2026 12 1) (some (kt 2026 12 15)) (kt 2026 12 15) = some .nichtGeregelt ∧
    zurueckbehaltung292g (kt 2026 12 1) none (kt 2027 1 15) = some .besteht ∧
    zurueckbehaltung292g (kt 2026 12 1) none (kt 2026 12 1) = some .besteht ∧
    zurueckbehaltung292g (kt 2026 12 1) (some (kt 2026 12 1)) (kt 2026 12 1) = some .nichtGeregelt ∧
    zurueckbehaltung292g (kt 2026 12 1) (some (kt 2026 11 15)) (kt 2026 12 15) = none := by
  decide

/-- **§ 292g Abs 3 (Beispiele):** Parteien immer; Drittschuldner nach Abs 1 und § 292c, nicht § 292a; Unterhaltsberechtigter nach Abs 1 Z 1, § 292a, § 292c, nicht Abs 1 Z 2; nachfolgender Gläubiger nur § 292c (soweit Abs 3 reicht); andere nicht geregelt. Kosten: bei Anträgen der Nichtparteien kein Ersatz. -/
theorem antrag292g_beispiele :
    antrag292g .verpflichteter (.nach292 .herabsetzung) = .besteht ∧
    antrag292g .betreibenderGlaeubiger (.abs1 .z2) = .besteht ∧
    antrag292g .drittschuldner (.abs1 .z3) = .besteht ∧
    antrag292g .drittschuldner (.nach292 .aenderung) = .besteht ∧
    antrag292g .drittschuldner (.nach292 .erhoehung) = .nichtGeregelt ∧
    antrag292g .unterhaltsberechtigter (.abs1 .z1) = .besteht ∧
    antrag292g .unterhaltsberechtigter (.abs1 .z2) = .nichtGeregelt ∧
    antrag292g .unterhaltsberechtigter (.nach292 .erhoehung) = .besteht ∧
    antrag292g .unterhaltsberechtigter (.nach292 .aenderung) = .besteht ∧
    antrag292g .nachfolgenderGlaeubiger (.nach292 .aenderung) = .besteht ∧
    antrag292g .nachfolgenderGlaeubiger (.abs1 .z1) = .nichtGeregelt ∧
    antrag292g .andere (.abs1 .z1) = .nichtGeregelt ∧
    kostenersatz292g .drittschuldner (.abs1 .z1) = .ausgeschlossen ∧
    kostenersatz292g .drittschuldner (.nach292 .erhoehung) = .nichtGeregelt ∧
    kostenersatz292g .betreibenderGlaeubiger (.abs1 .z1) = .nichtGeregelt := by
  decide

/-- **§ 292g Abs 3 mit ‚auf Antrag‘ (für alle Eingaben):** Sind alle Antragsteller für ihren Gegenstand nach `antrag292g` berechtigt, rechnet `aufAntragBerechtigt292g` wie `Zusammenrechnung292.aufAntrag292`; ist es keiner, ist die Entscheidung ausgeschlossen. -/
theorem aufAntragBerechtigt292g_bruecke (g : Gegenstand292) (as : List Zusammenrechnung292.Antrag292) (v : Wertung) :
    ((∀ a ∈ as, antrag292g a.antragsteller (.nach292 a.gegenstand) = .besteht) →
      aufAntragBerechtigt292g g as v = Zusammenrechnung292.aufAntrag292 g as v) ∧
    ((∀ a ∈ as, antrag292g a.antragsteller (.nach292 a.gegenstand) ≠ .besteht) →
      aufAntragBerechtigt292g g as v = .ausgeschlossen) := by
  constructor
  · intro h
    unfold aufAntragBerechtigt292g
    rw [List.filter_eq_self.2 (fun a ha => by simp [h a ha])]
  · intro h
    unfold aufAntragBerechtigt292g
    rw [List.filter_eq_nil_iff.2 (fun a ha => by simp [h a ha])]
    simp [Zusammenrechnung292.aufAntrag292]

/-- **§ 292g Abs 3 mit ‚auf Antrag‘ (Beispiele):** Ein Antrag auf Erhöhung nur von einem anderen löst nach `Zusammenrechnung292.aufAntrag292` die Pflicht aus, mit der Berechtigung nicht (ausgeschlossen); ebenso ein Antrag des Drittschuldners auf Erhöhung oder Zusammenrechnung. Der Unterhaltsberechtigte auf Erhöhung, der Verpflichtete auf Zusammenrechnung und der nachfolgende Gläubiger auf Änderung lösen sie aus; ein berechtigter Antrag neben einem unberechtigten genügt. -/
theorem aufAntragBerechtigt292g_beispiele :
    Zusammenrechnung292.aufAntrag292 .erhoehung [⟨.erhoehung, .andere⟩] .ja = .besteht ∧
    aufAntragBerechtigt292g .erhoehung [⟨.erhoehung, .andere⟩] .ja = .ausgeschlossen ∧
    aufAntragBerechtigt292g .erhoehung [⟨.erhoehung, .drittschuldner⟩] .ja = .ausgeschlossen ∧
    aufAntragBerechtigt292g .zusammenrechnung [⟨.zusammenrechnung, .drittschuldner⟩] .ja = .ausgeschlossen ∧
    aufAntragBerechtigt292g .erhoehung [⟨.erhoehung, .unterhaltsberechtigter⟩] .ja = .besteht ∧
    aufAntragBerechtigt292g .zusammenrechnung [⟨.zusammenrechnung, .verpflichteter⟩] .ja = .besteht ∧
    aufAntragBerechtigt292g .aenderung [⟨.aenderung, .nachfolgenderGlaeubiger⟩] .offen = .offen ∧
    aufAntragBerechtigt292g .zusammenrechnung
      [⟨.zusammenrechnung, .drittschuldner⟩, ⟨.zusammenrechnung, .betreibenderGlaeubiger⟩] .ja = .besteht ∧
    aufAntragBerechtigt292g .herabsetzung [⟨.aenderung, .verpflichteter⟩] .ja = .ausgeschlossen := by
  decide

/-- **§ 292g Abs 4 bis 6 (Beispiele):** Einzuvernehmen sind Parteien und Gläubiger auf den Bezug, nicht der Drittschuldner. Der Beschluss vom 8. 12. 2026 wirkt für spätere Bezugsteile, am 8. 12. offen; einem später bewilligten Gläubiger zuzustellen. Kosten: Drittschuldner weder Anspruch noch Pflicht; Gläubiger kein Anspruch und Verpflichteter keine Pflicht, wenn der Verpflichtete zustimmt; sinngemäß umgekehrt. -/
theorem verfahren292g_beispiele :
    einvernehmung292g .partei = .besteht ∧ einvernehmung292g .glaeubigerAufBezug = .besteht ∧
    einvernehmung292g .drittschuldner = .nichtGeregelt ∧
    wirkung292g (kt 2026 12 8) (kt 2026 12 9) = .besteht ∧
    wirkung292g (kt 2026 12 8) (kt 2026 12 8) = .offen ∧
    wirkung292g (kt 2026 12 8) (kt 2026 12 7) = .nichtGeregelt ∧
    zustellung292g (kt 2026 12 8) (kt 2027 1 4) = .besteht ∧
    kostenanspruch292g .drittschuldner false = .ausgeschlossen ∧
    kostenanspruch292g .glaeubiger true = .ausgeschlossen ∧ kostenanspruch292g .glaeubiger false = .nichtGeregelt ∧
    kostenanspruch292g .verpflichteter true = .ausgeschlossen ∧ kostenanspruch292g .verpflichteter false = .nichtGeregelt ∧
    kostenpflicht292g .drittschuldner false = .ausgeschlossen ∧
    kostenpflicht292g .verpflichteter true = .ausgeschlossen ∧ kostenpflicht292g .verpflichteter false = .nichtGeregelt ∧
    kostenpflicht292g .glaeubiger true = .ausgeschlossen ∧ kostenpflicht292g .glaeubiger false = .nichtGeregelt := by
  decide

/-- **§ 292g Abs 5 (für alle Eingaben):** Der Drittschuldner hat weder Anspruch auf Kostenersatz noch ist er dazu verpflichtet, bei jeder Zustimmung. Die Pflicht des Verpflichteten entspricht dem Anspruch des Gläubigers und umgekehrt, wenn dieselbe Person (der Ersatzpflichtige) dem Antrag zustimmt oder nicht. -/
theorem kosten292g_spiegel (z : Bool) :
    kostenanspruch292g .drittschuldner z = .ausgeschlossen ∧ kostenpflicht292g .drittschuldner z = .ausgeschlossen ∧
    kostenpflicht292g .verpflichteter z = kostenanspruch292g .glaeubiger z ∧
    kostenpflicht292g .glaeubiger z = kostenanspruch292g .verpflichteter z := by
  cases z <;> decide

/-- **§ 292h Abs 1 Z 1 und 2 (für alle Zahlungen):** Der Rahmen liegt unten nie über oben, und der Betrag übersteigt nie 8 Euro (erste Zahlung) bzw. 4 Euro (weitere). -/
theorem betrag292h_hoechstens (e : Bool) (z : Nat) :
    (betrag292h e z).1 ≤ (betrag292h e z).2 ∧ (betrag292h e z).2 ≤ (if e then 800 else 400) := by
  cases e <;> simp only [betrag292h, Bool.false_eq_true, ↓reduceIte] <;> exact ⟨by omega, Nat.min_le_left _ _⟩

/-- **§ 292h Abs 1 Satz 2 (für alle Eingaben und beide Lesarten):** Die einbehaltenen Teile ergeben zusammen den Betrag, und erhält der Verpflichtete mindestens den unpfändbaren Betrag, bleibt ihm dieser nach dem Einbehalt. -/
theorem einbehalt292h_schutz (l : Lesart292h) (v u b : Nat) (h : u ≤ v) :
    (einbehalt292h l v u b).1 + (einbehalt292h l v u b).2 = b ∧ u ≤ v - (einbehalt292h l v u b).1 := by
  cases l
  · simp only [einbehalt292h]
    split <;> simp <;> omega
  · simp only [einbehalt292h]
    omega

/-- **§ 292h (Beispiele):** Erste Zahlung 250 Euro: 5 Euro; 1 000 Euro: 8 Euro (Höchstbetrag); weitere Zahlung 123,45 Euro: 1,23 bis 1,24 Euro, 1,01 Euro: 1 bis 2 Cent. Einbehalt bei 1 200 Euro unpfändbar: erhält der Verpflichtete 1 210 oder 1 205 Euro, 5 Euro ganz von ihm; erhält er 1 205 Euro, 8 Euro ganz vom Gläubiger (Lesart ganz) oder 5 Euro von ihm und 3 Euro vom Gläubiger (Lesart teilweise). Arbeitseinkommen ist beschränkt pfändbar; das Gericht entscheidet bei Streit auf Antrag. -/
theorem kosten292h_beispiele :
    betrag292h true 25000 = (500, 500) ∧ betrag292h true 100000 = (800, 800) ∧
    betrag292h false 12345 = (123, 124) ∧ betrag292h false 101 = (1, 2) ∧
    einbehalt292h .ganz 121000 120000 500 = (500, 0) ∧
    einbehalt292h .ganz 120500 120000 500 = (500, 0) ∧
    einbehalt292h .ganz 120500 120000 800 = (0, 800) ∧
    einbehalt292h .teilweise 120500 120000 800 = (500, 300) ∧
    anspruch292h (some (.leistung .z1)) = .besteht ∧ anspruch292h none = .nichtGeregelt ∧
    entscheidung292h true true = .besteht ∧ entscheidung292h true false = .nichtGeregelt ∧
    entscheidung292h false true = .nichtGeregelt := by
  decide

/-- **§ 292h Abs 3 mit § 75 (Beispiele):** Wird nach einer Klage nach § 36 eingestellt (§ 75 Satz 1, ein angeführter Grund), hat der Gläubiger auf Verlangen die Beträge des Drittschuldners zu ersetzen, nach beiden Sichten; ohne Verlangen oder ohne Einstellung nicht geregelt, bei offener Einstellung offen. Nach der Rechtsprechung zu § 35 (OGH RS0001356) nur, soweit die Kosten nicht vor der aufhebenden Tatsache entstanden sind. -/
theorem ersatz292h_beispiele :
    ersatzNach292h .wortlaut .besteht .impugnationsklage36 .nein .nein .nein true = .besteht ∧
    ersatz292h .besteht .impugnationsklage36 .nein .nein .nein true = .besteht ∧
    ersatzNach292h .rechtsprechung .besteht .oppositionsklage35 .nein .nein .ja true = .besteht ∧
    ersatzNach292h .rechtsprechung .besteht .oppositionsklage35 .nein .ja .nein true = .nichtGeregelt ∧
    ersatzNach292h .wortlaut .besteht .impugnationsklage36 .nein .nein .nein false = .nichtGeregelt ∧
    ersatzNach292h .wortlaut .nichtGeregelt .impugnationsklage36 .nein .nein .nein true = .nichtGeregelt ∧
    ersatzNach292h .wortlaut .offen .impugnationsklage36 .nein .nein .nein true = .offen := by
  decide

end AustrianLawLean.EO.Drittschuldner292f
