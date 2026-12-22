import AustrianLawLean.EO.Versteigerungsort274
import AustrianLawLean.EO.Schaetzung140
import AustrianLawLean.EO.Saeumnis55a

/-!
# Verkaufsverwahrung, Verständigungen, Schätzung und Innehalten (§§ 274f, 274g, 275, 275a EO)

Die Aufbewahrung der übernommenen Sachen in Auktionshalle und Versteigerungshaus (§ 274f), die Verständigung der Abgaben- und Vollstreckungsbehörden (§ 274g), die Schätzung der zu versteigernden Gegenstände (§ 275) und das Innehalten mit der Versteigerung durch den Leiter der Auktionshalle (§ 275a).

Den Versteigerungsort liest das Modul als `Versteigerungsort274.Ort274`. Beschädigung und Vernichtung während der Aufbewahrung rechnen über `Versteigerungsort274.schritt274e` (§ 274e Abs 2), die Gegenstände des § 274 Abs 2 über `Versteigerungsort274.z1Wertung274`. Was dem Vollstreckungsorgan aufgetragen ist, gilt über `Fahrnis249.regel249b` (§ 249b Abs 1) für den, der vollzieht. Mehrere Sachverständige nach § 275 Abs 1 Satz 2 vergleicht `verschiedene275_wie_141` mit § 141 Abs 2 (`Schaetzung140.sachverstaendige141`). Den Zeitraum des Innehaltens rechnet `Saeumnis55a.fristEnde56`, die Anfechtung des Zuschlags `Rekurs65.vollzugsbeschwerde68`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 274f (`NOR12038158`), § 274g (`NOR40233810`), § 275 (`NOR40237122`), § 275a (`NOR12038160`).

Zitierte Normen außerhalb der Fassung: EO § 56 (`NOR40237076`, in `Saeumnis55a`), § 68 (`NOR40233586`, in `Rekurs65`), § 141 (`NOR40234065`, in `Schaetzung140`), § 249b (`NOR40233809`, in `Fahrnis249`), § 259 (`NOR40237117`, in `Verwahrung258`), § 274 (`NOR40233773`) und § 274e (`NOR12038157`, beide in `Versteigerungsort274`); nur zitiert, nicht gerechnet: § 268 (`NOR40233769`), § 270 (`NOR40233771`), § 280 (`NOR40233782`) und § 286a (`NOR40237127`).

Zitate:
* **§ 274f EO:**
  * § 274f Satz 1: „Die Auktionshalle und das Versteigerungshaus haben für die ordnungsgemäße Aufbewahrung der übernommenen Sachen zu sorgen.“
  * § 274f Satz 2: „Werden Sachen während der Aufbewahrung beschädigt oder vernichtet, so ist § 274e Abs. 2 anzuwenden.“
* **§ 274g EO:**
  * § 274g: „Das Gericht hat der zuständigen Abgabenbehörde oder dem Amt für Betrugsbekämpfung und der Vollstreckungsbehörde, die dem Gericht das Bestehen eines Pfandrechtes nach § 286a Abs. 2 mitgeteilt hat, das Versteigerungsedikt zuzustellen und diese Behörden von der beabsichtigten Verwertung nach §§ 268, 270 Abs. 2 und § 280 Abs. 1 zu verständigen.“
* **§ 275 EO:**
  * § 275 Abs 1 Satz 1: „Der Versteigerung ist ein Sachverständiger beizuziehen, welcher die einzelnen zur Versteigerung gelangenden Gegenstände bewertet.“
  * § 275 Abs 1 Satz 2: „Fehlt es an Sachverständigen, die alle zum Verkauf bestimmten Gegenstände zu bewerten verstehen, so können, falls es sich um größere Mengen oder um Gegenstände größeren Wertes handelt, für die einzelnen Gruppen von Gegenständen verschiedene Sachverständige beigezogen werden.“
  * § 275 Abs 1 Satz 3: „Bei Bewertung von Gold- und Silbersachen ist auch der Metallwert anzugeben.“
  * § 275 Abs 2 Satz 1: „Kostbarkeiten, Warenlager und andere Gegenstände, deren Schätzung bei der Versteigerung selbst untunlich ist, sind schon vor der Versteigerung schätzen zu lassen.“
  * § 275 Abs 2 Satz 2: „In allen anderen Fällen findet eine vorgängige Schätzung nur auf Begehren und Kosten eines Gläubigers statt; den Ersatz dieser Kosten kann der Gläubiger nur insoweit beanspruchen, als durch die vorgängige Schätzung die Aufwendung der Kosten für die Beiziehung eines Sachverständigen zur nachträglich erfolgenden Versteigerung entbehrlich wurde.“
  * § 275 Abs 3: „Gelangen lediglich Gegenstände zur Versteigerung, welche bereits im Sinne des vorstehenden Absatzes abgeschätzt sind, so ist die Versteigerung ohne Beiziehung eines Sachverständigen abzuhalten.“
  * § 275 Abs 4 Satz 1: „Die Person des Sachverständigen bestimmt“
  * § 275 Abs 4 Z 1: „der Leiter der Auktionshalle bei der Versteigerung in einer Auktionshalle,“
  * § 275 Abs 4 Z 2: „das Versteigerungshaus bei einer Versteigerung in einem Versteigerungshaus und“
  * § 275 Abs 4 Z 3: „sonst das mit dem Vollzug der Versteigerung betraute Vollstreckungsorgan.“
  * § 275 Abs 5 Satz 1: „Zum Sachverständigen darf nur ein allgemein beeideter gerichtlicher Sachverständiger bestimmt werden; bei der Versteigerung von Gegenständen nach § 274 Abs. 2 in einem Versteigerungshaus auch ein anerkannter, ständig vom Versteigerungshaus zugezogener Experte.“
  * § 275 Abs 5 Satz 2: „Wohnungseinrichtungsstücke und sonstige Gegenstände minderen und allgemein bekannten Werts sind vom Vollstreckungsorgan zu schätzen.“
* **§ 275a EO:**
  * § 275a Abs 1 Satz 1: „Ist das Gericht, bei dem eine Auktionshalle eingerichtet ist, nicht zugleich Exekutionsgericht, so kann der Leiter der Auktionshalle auf Antrag des Verpflichteten mit der Versteigerung innehalten, wenn der Verpflichtete“
  * § 275a Abs 1 Z 1: „die Zahlung der hereinzubringenden Forderung in Aussicht stellt und“
  * § 275a Abs 1 Z 2: „zugleich eine entsprechende Sicherheitsleistung erlegt.“
  * § 275a Abs 2: „Der Leiter der Auktionshalle hat dem Verpflichteten den Zeitraum mitzuteilen, für den mit der Versteigerung innegehalten wird; dieser Zeitraum darf drei Tage nicht übersteigen.“
* **§ 286a EO** (nur zitiert, für die Lesart des § 274g):
  * § 286a Abs 4 Satz 1: „Bei verwaltungsbehördlichen Pfandrechten hat das Gericht zu jeder Verteilungstagsatzung die Vollstreckungsbehörde, die dem Gericht das Bestehen eines Pfandrechtes nach Abs. 2 mitgeteilt hat, zu laden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text: § 274f (0 Treffer), § 274g (0 Treffer), § 275 (12 Treffer; nur die ersten zehn gespeichert und gelesen), § 275a (0 Treffer). 0 Treffer heißt nur, dass unter dieser Norm nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den gespeicherten Treffern: LG für ZRS Wien (RWZ0000037).

Frühere Fassungen (Geltung nach RIS): § 275 galt von 1989 bis 30. 6. 1996 (`NOR12021200`), von 1. 7. 1996 bis 29. 2. 2008 (`NOR12038159`; Abs 5 Satz 2 lautete damals, die Gegenstände ‚können auch vom Vollstreckungsorgan geschätzt werden‘, Abs 5 verwies auf ‚§ 274 Abs. 1‘, Abs 6 regelte die Löschung von Daten), von 1. 3. 2008 bis 17. 5. 2018 (`NOR40096472`), von 18. 5. 2018 bis 30. 6. 2021 (`NOR40202618`) und von 1. 7. bis 26. 7. 2021 (`NOR40233774`). Abs 2 lautet seit 1996 gleich. § 274f und § 275a gelten seit 1. 7. 1996 unverändert; § 274g gilt erst seit 1. 7. 2021 (bei Abfragen zum 1. 1. 1998, 1. 1. 2010, 1. 1. 2015 und 1. 1. 2020 nicht im RIS).

Rechtssätze im Wortlaut:
* § 275, OGH **RS0003703** (`ECLI:AT:OGH0002:1985:RS0003703`, 3Ob123/84; 1Ob8/87; 1Ob81/87; 3Ob22/16f; 2016-05-18): »Nur im Falle einer Versteigerung, die so mangelhaft und formlos erfolgt, dass auch für den in Frage kommenden Käufer erkennbar ist, es finde gar keine ordnungsgemäße Versteigerung statt, kann im nachhinein ein schon erteilter Zuschlag aufgehoben bzw ein durchgeführter Freihandverkauf für unwirksam erklärt werden.« Einordnung: Gültigkeit der Versteigerung; gerechnet in `Versteigerungsort274.ungueltigNach274`, hier nicht noch einmal.
* § 275, OGH **RS0002125** (`ECLI:AT:OGH0002:1968:RS0002125`, 3Ob70/68 (3Ob71/68); 3Ob38/79; 3Ob123/84; 1Ob8/87; 3Ob81/87; 3Ob236/98x; 3Ob22/16f; 2016-05-18): »Die Erteilung des Zuschlages bei einer Mobiliarversteigerung kann nicht mit Rekurs angefochten werden (so schon SZ 27/92). Auch eine Beschwerde nach § 68 EO kommt nur bei ganz krassen Verfahrensverstößen in Betracht. Dass sich der vom Gericht bestellte Sachverständige bei der Bewertung der Pfandgegenstände möglicherweise verschätzt hat, bildet keinen Anfechtungsgrund.« Einordnung: Die ersten beiden Sätze rechnet `Rekurs65.vollzugsbeschwerde68` (Vorgang Zuschlag bei der Mobiliarversteigerung); der dritte heißt dort: das Verschätzen allein ist kein krasser Verstoß (`verschaetzen275_68`).
* § 275, OGH **RS0120340** (`ECLI:AT:OGH0002:2005:RS0120340`, 3Ob215/05x; 3Ob83/08i; 3Ob196/09h; 2009-11-25): »Bei der zwangsweisen Veräußerung von GmbH-Anteilen ist der Schätzwert nicht beschlussmäßig festzusetzen; er ist nach allfälliger Ergänzung, Richtigstellung und Verbesserung dem Verwertungsverfahren zugrunde zu legen. Die Parteien des Exekutionsverfahrens haben kein Rekursrecht gegen die (beschlussmäßige) Bekanntgabe des Schätzwerts, ebensowenig gegen allfällige Entscheidungen über ihre Einwendungen.« Einordnung: Verwertung von Geschäftsanteilen (Exekution auf Vermögensrechte); außerhalb des Moduls, nicht modelliert.
* § 275, OGH **RS0123586** (`ECLI:AT:OGH0002:2008:RS0123586`, 3Ob83/08i; 3Ob196/09h; 2009-11-25): »Eine im Exekutionsverfahren als Drittschuldnerin auftretende und im Fall der Übertragung eines vinkulierten Geschäftsanteils gemäß § 76 Abs 4 GmbHG zustimmungsberechtigte Gesellschaft mbH ist gegen den vom Exekutionsgericht festgestellten Schätzwert und die angeordnete Verwertungsart nicht rekurslegitimiert. Gleiches gilt für die Gesellschafter und Geschäftsführer der Gesellschaft mbH.« Einordnung: wie RS0120340, außerhalb des Moduls, nicht modelliert.
* § 275, OGH **RS0120341** (`ECLI:AT:OGH0002:2005:RS0120341`, 3Ob215/05x; 3Ob201/07s; 2007-11-27): »Eine gerichtliche Festsetzung des Schätzwertes mittels Beschluss sieht das Gesetz ebensowenig vor wie ein Anfechtungsrecht der Beteiligten; die Parteien des Exekutionsverfahrens können den Schätzwert daher nicht mit Rekurs anfechten.« Einordnung: zum Schätzwert bei Geschäftsanteilen (3Ob215/05x); die Schätzung nach § 275 kennt ebenfalls keinen Beschluss über den Wert. Nicht gerechnet.
* § 275, OGH **RS0001610** (`ECLI:AT:OGH0002:1989:RS0001610`, 3Ob184/88; 3Ob275/97f; 3Ob207/99h; 3Ob144/04d; 2004-11-24): »Steht für gepfändete Gegenstände weder ein Schätz- noch ein Bleistiftwert fest, so sind sie, wenn bis zum Versteigerungstermin noch ausreichend Zeit zur Verfügung steht, zwecks Bemessung der bei der Aufschiebung der Exekution aufzuerlegenden Sicherheit zu schätzen. Dem steht § 275 Abs 2 Satz 2 EO nicht entgegen. Den Aufschiebungswerber trifft die Beweislast und die Pflicht, die Kosten der Schätzung vorzuschießen.« Einordnung: Ergänzt § 275 Abs 2 Satz 2 (siehe Spannungen); gerechnet in `vorgaengigNach275` und `kostenNach275`. Abs 2 lautet seit 1996 gleich, der Rechtssatz gilt für die geltende Fassung.
* § 275, LG für ZRS Wien **RWZ0000037** (`ECLI:AT:LG00003:1999:RWZ0000037`, 40R602/98w; 1999-03-02; Gericht zweiter Instanz, nicht bindend): »Der zur zwangsweisen Räumung vom Gerichtsvollzieher beigezogene Sachverständige (hier: Schätzmeister) handelt im Gerichtsauftrag. Seine Honorierung erfolgt nach §§ 24 ff GebAG. Vor gerichtlicher Bestimmung der Sachverständigengebühren sind diese, auch wenn der Betreibendenvertreter dem Sachverständigen bereits einen Teil gezahlt haben mag, der Partei noch nicht entstanden.« Einordnung: Gebühren des Sachverständigen (GebAG) bei der Räumung; außerhalb des Moduls, nicht modelliert.
* § 275, OGH **RS0003733** (`ECLI:AT:OGH0002:1984:RS0003733`, 2Ob510/84; 1984-02-29): »Wird der Ersteher noch vor Abholung der bestandenen Sache über die Vorgänge bei der Schätzung informiert (Irrtum über Schätzwert) und zur Aufzahlung aufgefordert, dann kann er nicht von der Rechtmäßigkeit der Versteigerung überzeugt sein und sich nicht auf Gutgläubigkeit berufen.« Einordnung: Gutgläubiger Erwerb des Erstehers (§ 269 EO, außerhalb des Moduls); nicht modelliert.
* § 275, OGH **RS0002113** (`ECLI:AT:OGH0002:1984:RS0002113`, 2Ob510/84; 1984-02-29): »Zur Entscheidung über die Gültigkeit der zwangsweisen Versteigerung ist der Exekutionsrichter nach § 68 EO berufen.« Einordnung: Weg der Vollzugsbeschwerde (`Rekurs65.vollzugsbeschwerde68`); hier nicht eigens gerechnet.
* § 275, OGH **RS0003736** (`ECLI:AT:OGH0002:1984:RS0003736`, 2Ob510/84; 1984-02-29): »Wurde die Veräußerung durch den Exekutionsrichter rechtskräftig aufgehoben, ist der Ersteher zur Rückstellung der Sache gegen Ausfolgung des von ihm erlegten Betrages verpflichtet, weil für ihn der rechtliche Grund, die Sache zu behalten, weggefallen ist.« Einordnung: Folge der Aufhebung (Rückabwicklung, Bereicherungsrecht); außerhalb des Moduls, nicht modelliert.

## Spannungen

### Vorgängige Schätzung auch für die Sicherheit bei der Aufschiebung
**Art:** Ergänzung

**Wortlaut:** § 275 Abs 2 Satz 2 EO (`NOR40237122`): „In allen anderen Fällen findet eine vorgängige Schätzung nur auf Begehren und Kosten eines Gläubigers statt“

**Rechtsprechung:** OGH RS0001610, 3Ob184/88, zuletzt 3Ob144/04d, 2004-11-24: »Steht für gepfändete Gegenstände weder ein Schätz- noch ein Bleistiftwert fest, so sind sie, wenn bis zum Versteigerungstermin noch ausreichend Zeit zur Verfügung steht, zwecks Bemessung der bei der Aufschiebung der Exekution aufzuerlegenden Sicherheit zu schätzen. Dem steht § 275 Abs 2 Satz 2 EO nicht entgegen. Den Aufschiebungswerber trifft die Beweislast und die Pflicht, die Kosten der Schätzung vorzuschießen.«

**Modell:** `vorgaengigNach275` gibt für das Begehren des Aufschiebungswerbers nach dem Wortlaut ‚ausgeschlossen‘ (‚nur auf Begehren … eines Gläubigers‘), nach der Rechtsprechung ‚besteht‘, wenn weder Schätz- noch Bleistiftwert feststeht und die Zeit reicht; `kostenNach275` lässt ihn nach der Rechtsprechung vorschießen. `vorgaengig275_beispiele` zeigt den Unterschied (‚offen‘ über beide Sichten).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚die dem Gericht … mitgeteilt hat‘ (§ 274g):** Ob der Relativsatz nur die Vollstreckungsbehörde betrifft oder auch die Abgabenbehörde und das Amt für Betrugsbekämpfung, ist Lesart (`Lesart274g`). Für die erste spricht die Einzahl ‚hat‘ und § 286a Abs 4 Satz 1, der denselben Relativsatz nur der Vollstreckungsbehörde anfügt, während § 286a Abs 3 die Abgabenbehörde ohne ihn lädt. Nach beiden Lesarten gleich, wenn die Behörde das Pfandrecht mitgeteilt hat (`verstaendigung274g_mitgeteilt`).
* **‚Gegenständen nach § 274 Abs. 2‘ (§ 275 Abs 5 Satz 1):** Bis 2008 verwies Abs 5 auf § 274 Abs 1, der damals die Gegenstände des Versteigerungshauses nannte; heute nennt § 274 Abs 2 in Z 1 die Gegenstände für Justiz-Auktion.at und in Z 2 die für das Versteigerungshaus. Ob der Experte des Hauses auch für die Gegenstände der Z 1 bestimmt werden darf, ist Lesart (`Lesart275`); `experte275_lesarten`.
* **‚Wohnungseinrichtungsstücke und sonstige Gegenstände minderen und allgemein bekannten Werts‘ (§ 275 Abs 5 Satz 2):** Ob Wohnungseinrichtungsstücke immer oder nur bei minderem und allgemein bekanntem Wert vom Vollstreckungsorgan zu schätzen sind, ist Lesart (`LesartWohnung275`).
* **‚drei Tage‘ (§ 275a Abs 2):** Der Tag, an dem innegehalten wird, zählt nicht; ob ein Ende an einem Samstag, Sonntag oder Feiertag rückt, sagt der Text nicht. Die drei Tage begrenzen ein Zuwarten, bis dahin muss niemand handeln; das Modell rechnet einen bloßen Zeitablauf ohne Verschiebung (`zeitraum275a`; Lesart, Gegenlesart § 126 Abs 2 ZPO, siehe `Fristart78`).

## Befunde

Das Modul `Verkaufsverwahrung274f` bildet §§ 274f, 274g, 275 und 275a EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 274f Satz 2 mit § 274e Abs 2 (`schaden274f_nur_aufbewahrung`):** Für alle Orte und Tatsachen: Mitteilung und Schritte nach § 274e Abs 2 treffen nur, wen Satz 1 zur Aufbewahrung verpflichtet.
* **§ 274g (`verstaendigung274g_mitgeteilt`, `verstaendigung274g_beispiele`):** Für alle Behörden und Handlungen: hat die Behörde das Pfandrecht mitgeteilt, stimmen beide Lesarten überein; sonst ist die Pflicht gegenüber der zuständigen Abgabenbehörde ‚offen‘.
* **§ 275 Abs 1 Satz 2 mit § 141 Abs 2 (`verschiedene275_wie_141`):** Für alle Eingaben gibt § 275 Abs 1 Satz 2 denselben Ausgang wie § 141 Abs 2, wenn ‚größere Mengen oder größerer Wert‘ an die Stelle von ‚unerlässlich‘ tritt; ‚besteht‘ heißt in § 275 eine Befugnis (‚können‘), in § 141 eine Pflicht.
* **§ 275 Abs 2 Satz 2 (`ersatz275_grenze`):** Für alle Beträge ist der Ersatz höchstens die Kosten der vorgängigen Schätzung und höchstens die ersparten Kosten.
* **§ 275 Abs 4 (`bestimmer275_eindeutig`):** Für alle Vollzieher und Orte bestimmt höchstens einer den Sachverständigen.
* **§ 275 Abs 5 Satz 1 (`experte275_nur_haus`):** Für alle Lesarten und Gegenstände: außerhalb des Versteigerungshauses ist der Experte des Hauses ausgeschlossen.
* **Verschätzen (`verschaetzen275_68`):** Nach der Rechtsprechung ist der Zuschlag wegen eines bloßen Verschätzens nicht mit Vollzugsbeschwerde anfechtbar.
* **§ 275a (`innehalten275a_beispiele`, `zeitraum275a_feiertag`):** Innehalten am Samstag, 5. 12. 2026: der dritte Tag ist der Feiertag 8. 12.; bis 8. 12. ‚ja‘, ab 9. 12. ‚nein‘.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ‚kann‘ und ‚können‘ = Befugnis (`besteht`); ‚nur‘ = notwendige Bedingung (fehlt sie, `ausgeschlossen`); ‚ohne Beiziehung … abzuhalten‘ = `ausgeschlossen`; Schweigen des Textes = ‚nicht geregelt‘.
* Beträge in Cent. Ort, Übernahme, Beschädigung, Vernichtung, Zuständigkeit und Mitteilung der Behörde, Begehren, Gold und Silber, Schätz- oder Bleistiftwert, Antrag, Inaussichtstellen, Erlag, Sprengel (Nummern) und Tage sind Tatsachen; ‚untunlich‘, ‚größere Mengen‘, ‚größerer Wert‘, ‚minderen‘ und ‚allgemein bekannten Werts‘, ‚ausreichend Zeit‘, ‚entsprechende‘ Sicherheitsleistung und die Gegenstände des § 274 Abs 2 Z 2 sind Wertungen.
* Werden alle Gegenstände vom Vollstreckungsorgan geschätzt (§ 275 Abs 5 Satz 2), tritt die Pflicht des Abs 1 Satz 1 zurück (‚nicht geregelt‘, Annahme).
* Die ersparten Kosten (§ 275 Abs 2 Satz 2) sind Eingabe; das Modell rechnet nur die Grenze.

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Verkaufsverwahrung274f`: 80 Mutanten, 68 gültig, 63 getötet, 5 überlebt, 12 ungültig (Fehler in einer Definition). Alle fünf Überlebenden sind gleichwertig:

* `schaden274f` mit vertauschter Beschädigung und Vernichtung: `Versteigerungsort274.schritt274e` verknüpft Fehlen und Mängel mit ‚oder‘.
* `zulaessig275` und `organ275` mit vertauschten Lesarten: `beide5b` ist symmetrisch.
* `vorgaengig275` mit verneintem fehlendem Wert in der Sicht des Wortlauts und `organ275` mit verneintem Wohnungseinrichtungsstück in der Lesart nur bei minderem Wert: diese Sicht und diese Lesart lesen die Tatsache nicht.

Ein früherer Lauf mutierte auch den Gerichtsvollzieher der Beispiele (zwei gleichwertige Überlebende, weil `Mitwirkung27a.alsOrgan27a` beim Gerichtsvollzieher die Wertungen nicht liest); er heißt seither `musterGv275` und bleibt wie alle Musterfälle unmutiert.

Nachlauf nach dem Review (‚nur‘ in § 275 Abs 5 Satz 1 als notwendige Bedingung; `--def zulaessigNach275`, `-j 1`): 4 Mutanten, 3 gültig, 3 getötet, 0 überlebt, 1 ungültig.

## Nicht modelliert

* @nicht-modelliert p275/abs5/satz3: Aufhebungsvermerk (‚Abs. 6 aufgehoben durch Art. 1 Z 221, BGBl. I Nr. 86/2021‘), kein geltender Text.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 274f, 274g, 275, 275a EO, OGH RS0001610, RS0002125 | `schaden274f_nur_aufbewahrung`, `verstaendigung274g_mitgeteilt`, `verschiedene275_wie_141`, `vorgaengig275_beispiele`, `bestimmer275_eindeutig`, `zeitraum275a_feiertag`

namespace AustrianLawLean.EO.Verkaufsverwahrung274f

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Fahrnis249 (Vollzieher249b regel249b)
open AustrianLawLean.EO.Verwahrung258 (Gegenstand259)
open AustrianLawLean.EO.Versteigerungsort274 (Ort274 schritt274e z1Wertung274)

/-! ## Verkaufsverwahrung (§ 274f) -/

/-- **§ 274f Satz 1:** Hat die Stelle für die ordnungsgemäße Aufbewahrung zu sorgen? Auktionshalle und Versteigerungshaus für übernommene Sachen (Tatsache): `besteht`; für nicht übernommene Sachen und an anderen Orten sagt Satz 1 nichts.
    * @key p274f/t1/satz1 -/
def aufbewahrung274f (o : Ort274) (uebernommen : Bool) : Ausgang :=
  if (o = .auktionshalle || o = .versteigerungshaus) && uebernommen then .besteht else .nichtGeregelt

/-- **§ 274f Satz 2 mit § 274e Abs 2:** Hat die Stelle dem Exekutionsgericht unverzüglich mitzuteilen und die nötigen Schritte einzuleiten? Werden übernommene Sachen während der Aufbewahrung vernichtet (sie fehlen dann) oder beschädigt (Tatsachen), gilt § 274e Abs 2 (`Versteigerungsort274.schritt274e`); vor der Übernahme sagt Satz 2 nichts.
    * @key p274f/t1/satz2 -/
def schaden274f (o : Ort274) (uebernommen beschaedigt vernichtet : Bool) : Ausgang :=
  if uebernommen then schritt274e o vernichtet beschaedigt else .nichtGeregelt

/-! ## Verständigungen (§ 274g) -/

/-- Die Behörden des § 274g. -/
inductive Behoerde274g where
  /-- Die zuständige Abgabenbehörde. -/
  | abgabenbehoerde
  /-- Das Amt für Betrugsbekämpfung. -/
  | amtBetrugsbekaempfung
  /-- Die Vollstreckungsbehörde (Verwaltungsbehörde). -/
  | vollstreckungsbehoerde
  deriving DecidableEq, Repr

/-- Was das Gericht der Behörde zuzustellen oder mitzuteilen hätte. -/
inductive Handlung274g where
  /-- Das Versteigerungsedikt zustellen. -/
  | edikt
  /-- Von der beabsichtigten Verwertung nach § 268 (Freihandverkauf) verständigen. -/
  | verwertung268
  /-- Von der beabsichtigten Verwertung nach § 270 Abs 2 verständigen. -/
  | verwertung270
  /-- Von der beabsichtigten Verwertung nach § 280 Abs 1 verständigen. -/
  | verwertung280
  /-- Eine andere Verständigung. -/
  | andere
  deriving DecidableEq, Repr

/-- Worauf sich der Relativsatz ‚die dem Gericht das Bestehen eines Pfandrechtes nach § 286a Abs. 2 mitgeteilt hat‘ bezieht. -/
inductive Lesart274g where
  /-- Nur auf die Vollstreckungsbehörde (wie § 286a Abs 4 Satz 1). -/
  | nurVollstreckungsbehoerde
  /-- Auf alle drei Behörden. -/
  | alleBehoerden
  deriving DecidableEq, Repr

/-- **§ 274g (je Lesart):** Hat das Gericht der Behörde das Edikt zuzustellen oder sie von der Verwertung zu verständigen? Die Vollstreckungsbehörde, wenn sie das Pfandrecht nach § 286a Abs 2 mitgeteilt hat (Tatsache). Die Abgabenbehörde und das Amt für Betrugsbekämpfung, wenn sie zuständig sind (Tatsache), in der Lesart nur Vollstreckungsbehörde stets, in der Lesart alle Behörden nur nach eigener Mitteilung. Andere Verständigungen und nicht erfasste Fälle: nicht geregelt.
    * @key p274g/t1 -/
def verstaendigungNach274g (l : Lesart274g) (b : Behoerde274g) (zustaendig mitgeteilt : Bool) (h : Handlung274g) : Ausgang :=
  if h = .andere then .nichtGeregelt
  else match b with
    | .vollstreckungsbehoerde => if mitgeteilt then .besteht else .nichtGeregelt
    | _ => if zustaendig && (l = .nurVollstreckungsbehoerde || mitgeteilt) then .besteht else .nichtGeregelt

/-- **§ 274g (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p274g/t1 -/
def verstaendigung274g (b : Behoerde274g) (zustaendig mitgeteilt : Bool) (h : Handlung274g) : Ausgang :=
  beide5b (verstaendigungNach274g .nurVollstreckungsbehoerde b zustaendig mitgeteilt h)
    (verstaendigungNach274g .alleBehoerden b zustaendig mitgeteilt h)

/-! ## Schätzung (§ 275) -/

/-- **§ 275 Abs 1 Satz 1, Abs 3 und Abs 5 Satz 2:** Ist der Versteigerung ein Sachverständiger beizuziehen? Gelangen lediglich bereits vorgängig abgeschätzte Gegenstände zur Versteigerung (Tatsache): ‚ohne Beiziehung … abzuhalten‘ (`ausgeschlossen`). Sonst `besteht`, außer alle Gegenstände sind nach Abs 5 Satz 2 vom Vollstreckungsorgan zu schätzen (Wertung): dann tritt Abs 1 zurück (‚nicht geregelt‘, Annahme); ist das offen, `offen`.
    * @key p275/abs1/satz1
    * @key p275/abs3 -/
def beiziehung275 (lediglichAbgeschaetzt : Bool) (alleDurchOrgan : Wertung) : Ausgang :=
  if lediglichAbgeschaetzt then .ausgeschlossen
  else match alleDurchOrgan with
    | .nein => .besteht
    | .ja => .nichtGeregelt
    | .offen => .offen

/-- **§ 275 Abs 1 Satz 2:** Dürfen für die einzelnen Gruppen verschiedene Sachverständige beigezogen werden? Fehlt es an Sachverständigen, die alle Gegenstände zu bewerten verstehen (Tatsache), und handelt es sich um größere Mengen oder um Gegenstände größeren Wertes (Wertungen, ‚oder‘): Befugnis (`besteht`); sonst sagt Satz 2 nichts.
    * @key p275/abs1/satz2 -/
def verschiedene275 (fehlt : Bool) (mengen wert : Wertung) : Ausgang :=
  if fehlt then folgeWenn (mengen.oder wert) else .nichtGeregelt

/-- Was der Sachverständige angibt (§ 275 Abs 1). -/
inductive Angabe275 where
  /-- Den Wert jedes einzelnen Gegenstands. -/
  | wert
  /-- Den Metallwert. -/
  | metallwert
  deriving DecidableEq, Repr

/-- **§ 275 Abs 1 Satz 1 und 3:** Hat der Sachverständige die Angabe zu machen? Den Wert jedes Gegenstands: `besteht`; den Metallwert bei Gold- und Silbersachen (Tatsache) ‚auch‘: `besteht`, sonst sagt Satz 3 nichts.
    * @key p275/abs1/satz1
    * @key p275/abs1/satz3 -/
def angabe275 (goldSilber : Bool) : Angabe275 → Ausgang
  | .wert => .besteht
  | .metallwert => if goldSilber then .besteht else .nichtGeregelt

/-- Auf wessen Begehren eine vorgängige Schätzung verlangt wird. -/
inductive Begehren275 where
  /-- Ohne Begehren. -/
  | keines
  /-- Auf Begehren eines Gläubigers. -/
  | glaeubiger
  /-- Auf Begehren dessen, der die Aufschiebung der Exekution beantragt (OGH RS0001610). -/
  | aufschiebungswerber
  deriving DecidableEq, Repr

/-- **§ 275 Abs 2 (je Sicht):** Findet eine vorgängige Schätzung statt? Ist die Schätzung bei der Versteigerung selbst untunlich (Wertung; Kostbarkeiten, Warenlager), schon vor der Versteigerung (`besteht`). ‚In allen anderen Fällen … nur auf Begehren … eines Gläubigers‘: auf sein Begehren `besteht`, sonst `ausgeschlossen`; ist die Untunlichkeit offen, ohne Begehren `offen`. Nach der **Rechtsprechung** (OGH RS0001610) auch auf Begehren des Aufschiebungswerbers, wenn weder Schätz- noch Bleistiftwert feststeht (Tatsache) und bis zum Termin ausreichend Zeit bleibt (Wertung).
    * @key p275/abs2/satz1
    * @key p275/abs2/satz2 -/
def vorgaengigNach275 (s : Sicht5b) (untunlich : Wertung) (b : Begehren275) (ohneWert : Bool) (zeitReicht : Wertung) : Ausgang :=
  let w : Ausgang := match untunlich with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen
  match b, s with
  | .glaeubiger, _ => .besteht
  | .aufschiebungswerber, .rechtsprechung =>
    if w = .besteht then .besteht
    else match (if ohneWert then zeitReicht else .nein) with
      | .ja => .besteht
      | .nein => w
      | .offen => .offen
  | _, _ => w

/-- **§ 275 Abs 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p275/abs2/satz2 -/
def vorgaengig275 (untunlich : Wertung) (b : Begehren275) (ohneWert : Bool) (zeitReicht : Wertung) : Ausgang :=
  beide5b (vorgaengigNach275 .wortlaut untunlich b ohneWert zeitReicht)
    (vorgaengigNach275 .rechtsprechung untunlich b ohneWert zeitReicht)

/-- **§ 275 Abs 2 Satz 2 (je Sicht):** Hat der, der die vorgängige Schätzung begehrt, ihre Kosten zu tragen oder vorzuschießen? Der Gläubiger: ‚auf … Kosten eines Gläubigers‘ (`besteht`). Der Aufschiebungswerber nach dem Wortlaut: nicht geregelt; nach der **Rechtsprechung** (OGH RS0001610) Vorschuss (`besteht`). Ohne Begehren: nicht geregelt.
    * @key p275/abs2/satz2 -/
def kostenNach275 (s : Sicht5b) : Begehren275 → Ausgang
  | .glaeubiger => .besteht
  | .aufschiebungswerber => if s = .rechtsprechung then .besteht else .nichtGeregelt
  | .keines => .nichtGeregelt

/-- **§ 275 Abs 2 Satz 2:** Welchen Ersatz der Kosten der vorgängigen Schätzung (Cent) kann der Gläubiger beanspruchen? ‚nur insoweit, als‘ die Kosten für die Beiziehung eines Sachverständigen zur Versteigerung entbehrlich wurden (ersparte Kosten, Eingabe): das Kleinere von beiden.
    * @key p275/abs2/satz2 -/
def ersatz275 (kosten erspart : Nat) : Nat :=
  min kosten erspart

/-- Wer den Sachverständigen bestimmt (§ 275 Abs 4). -/
inductive Bestimmer275 where
  /-- Der Leiter der Auktionshalle (Z 1). -/
  | leiterHalle
  /-- Das Versteigerungshaus (Z 2). -/
  | versteigerungshaus
  /-- Das mit dem Vollzug betraute Vollstreckungsorgan (Z 3). -/
  | vollstreckungsorgan
  deriving DecidableEq, Repr

/-- **§ 275 Abs 4 mit § 249b Abs 1:** Bestimmt er die Person des Sachverständigen? In der Auktionshalle der Leiter (Z 1), im Versteigerungshaus das Haus (Z 2), ‚sonst‘ das Vollstreckungsorgan (Z 3, für den, der vollzieht, über `Fahrnis249.regel249b`); sonst sagt Abs 4 nichts.
    * @key p275/abs4/satz1
    * @key p275/abs4/z1
    * @key p275/abs4/z2
    * @key p275/abs4/z3 -/
def bestimmer275 (v : Vollzieher249b) (o : Ort274) : Bestimmer275 → Ausgang
  | .leiterHalle => if o = .auktionshalle then .besteht else .nichtGeregelt
  | .versteigerungshaus => if o = .versteigerungshaus then .besteht else .nichtGeregelt
  | .vollstreckungsorgan =>
    if o = .auktionshalle || o = .versteigerungshaus then .nichtGeregelt else regel249b v .besteht

/-- Wer zum Sachverständigen bestimmt werden soll (§ 275 Abs 5 Satz 1). -/
inductive Person275 where
  /-- Ein allgemein beeideter gerichtlicher Sachverständiger. -/
  | beeidet
  /-- Ein Experte des Versteigerungshauses: ob anerkannt und ob ständig vom Haus zugezogen (Tatsachen). -/
  | experteHaus (anerkannt staendig : Bool)
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Welche ‚Gegenstände nach § 274 Abs. 2‘ § 275 Abs 5 Satz 1 meint. -/
inductive Lesart275 where
  /-- Nur die Gegenstände der Z 2 (großer Wert, Kostbarkeiten), wie früher § 274 Abs 1. -/
  | nurZ2
  /-- Die Gegenstände der Z 1 und der Z 2. -/
  | z1UndZ2
  deriving DecidableEq, Repr

/-- **§ 275 Abs 5 Satz 1 mit § 274 Abs 2 (je Lesart):** Ist der Gegenstand einer ‚nach § 274 Abs. 2‘? Z 2: großer Wert, Kostbarkeiten (Wertung); in der Lesart beider Ziffern auch die Gegenstände der Z 1 (`Versteigerungsort274.z1Wertung274`).
    * @key p275/abs5/satz1 -/
def gegenstand275 (l : Lesart275) (g : Gegenstand259) (wertvoll : Wertung) : Wertung :=
  match l with
  | .nurZ2 => wertvoll
  | .z1UndZ2 => (z1Wertung274 g).oder wertvoll

/-- **§ 275 Abs 5 Satz 1 (je Lesart):** Darf die Person zum Sachverständigen bestimmt werden? ‚nur ein allgemein beeideter gerichtlicher Sachverständiger‘: notwendige Bedingung, beim beeideten folgt daraus allein nichts (‚nicht geregelt‘), andere `ausgeschlossen`; im Versteigerungshaus bei Gegenständen nach § 274 Abs 2 (`gegenstand275`) ‚auch‘ ein anerkannter, ständig zugezogener Experte des Hauses (ebenso notwendige Bedingung: ist der Gegenstand keiner, `ausgeschlossen`, sonst ‚nicht geregelt‘).
    * @key p275/abs5/satz1 -/
def zulaessigNach275 (l : Lesart275) (o : Ort274) (g : Gegenstand259) (wertvoll : Wertung) : Person275 → Ausgang
  | .beeidet => .nichtGeregelt
  | .experteHaus anerkannt staendig =>
    if o = .versteigerungshaus && anerkannt && staendig then notwendigeBedingung (gegenstand275 l g wertvoll) else .ausgeschlossen
  | .andere => .ausgeschlossen

/-- **§ 275 Abs 5 Satz 1 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p275/abs5/satz1 -/
def zulaessig275 (o : Ort274) (g : Gegenstand259) (wertvoll : Wertung) (p : Person275) : Ausgang :=
  beide5b (zulaessigNach275 .nurZ2 o g wertvoll p) (zulaessigNach275 .z1UndZ2 o g wertvoll p)

/-- Wie ‚Wohnungseinrichtungsstücke und sonstige Gegenstände minderen und allgemein bekannten Werts‘ zu lesen ist. -/
inductive LesartWohnung275 where
  /-- Wohnungseinrichtungsstücke stets. -/
  | stets
  /-- Wohnungseinrichtungsstücke nur bei minderem und allgemein bekanntem Wert. -/
  | nurMinder
  deriving DecidableEq, Repr

/-- **§ 275 Abs 5 Satz 2 mit § 249b Abs 1 (je Lesart):** Hat der, der vollzieht, den Gegenstand zu schätzen? Gegenstände minderen und allgemein bekannten Werts (Wertungen, ‚und‘): `besteht`; Wohnungseinrichtungsstücke (Tatsache) je nach Lesart stets oder nur bei diesem Wert. Für Verwalter und Personen nach § 24 Abs 1 über `Fahrnis249.regel249b`.
    * @key p275/abs5/satz2 -/
def organNach275 (l : LesartWohnung275) (v : Vollzieher249b) (einrichtung : Bool) (minder bekannt : Wertung) : Ausgang :=
  regel249b v (if einrichtung && l = .stets then .besteht else folgeWenn (minder.und bekannt))

/-- **§ 275 Abs 5 Satz 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p275/abs5/satz2 -/
def organ275 (v : Vollzieher249b) (einrichtung : Bool) (minder bekannt : Wertung) : Ausgang :=
  beide5b (organNach275 .stets v einrichtung minder bekannt) (organNach275 .nurMinder v einrichtung minder bekannt)

/-! ## Innehalten mit der Versteigerung (§ 275a) -/

/-- **§ 275a Abs 1:** Darf der Leiter der Auktionshalle mit der Versteigerung innehalten? Ist das Gericht der Auktionshalle nicht zugleich Exekutionsgericht (Sprengelnummern), auf Antrag des Verpflichteten, wenn dieser die Zahlung in Aussicht stellt (Z 1) und zugleich eine Sicherheitsleistung erlegt (Z 2, Tatsachen), die entsprechend ist (Wertung): Befugnis (`besteht`). Sonst sagt Abs 1 nichts.
    * @key p275a/abs1/satz1
    * @key p275a/abs1/z1
    * @key p275a/abs1/z2 -/
def innehalten275a (gerichtHalle exekutionsgericht : Nat) (antrag inAussicht zugleichErlegt : Bool) (entsprechend : Wertung) : Ausgang :=
  if gerichtHalle != exekutionsgericht && antrag && inAussicht && zugleichErlegt then folgeWenn entsprechend
  else .nichtGeregelt

/-- **§ 275a Abs 2 Halbsatz 1:** Hat der Leiter dem Verpflichteten den Zeitraum mitzuteilen? Wenn innegehalten wird (Tatsache): `besteht`; sonst sagt Abs 2 nichts.
    * @key p275a/abs2 -/
def mitteilung275a (innegehalten : Bool) : Ausgang :=
  if innegehalten then .besteht else .nichtGeregelt

/-- **§ 275a Abs 2 Halbsatz 2:** Übersteigt der Zeitraum vom Tag des Innehaltens bis zum letzten Tag ‚drei Tage‘ nicht? Der Tag des Innehaltens zählt nicht; eine Höchstdauer, die an einem freien Tag nicht rückt (`Fristart78.Art78.zeitablauf`, über `Saeumnis55a.fristEnde56`): bis zum Ende `ja`, danach `nein`. Ein letzter Tag vor dem Innehalten ist unmöglich (`none`).
    * @key p275a/abs2 -/
def zeitraum275a (k : Fristkalender) (beginn ende : KalenderTag) : Option Wertung :=
  if ende.val.toTag < beginn.val.toTag then none
  else some ((Saeumnis55a.fristEnde56 .zeitablauf k beginn 3).rechtzeitig ende.val.toTag)

/-! ## Sätze -/

/-- Der Gerichtsvollzieher als Vollstreckungsorgan. -/
def musterGv275 : Vollzieher249b := .organ .gerichtsvollzieher .nein .nein

/-- **§ 274f (Beispiele):** Auktionshalle mit übernommenen Sachen: Aufbewahrung; vor der Übernahme nichts. Beschädigt: Mitteilung und Schritte; am Ort der Gegenstände nichts. -/
theorem aufbewahrung274f_beispiele :
    aufbewahrung274f .auktionshalle true = .besteht ∧ aufbewahrung274f .versteigerungshaus true = .besteht ∧
    aufbewahrung274f .auktionshalle false = .nichtGeregelt ∧ aufbewahrung274f .ortDerGegenstaende true = .nichtGeregelt ∧
    schaden274f .versteigerungshaus true true false = .besteht ∧ schaden274f .auktionshalle true false true = .besteht ∧
    schaden274f .auktionshalle false true true = .nichtGeregelt ∧ schaden274f .auktionshalle true false false = .nichtGeregelt ∧
    schaden274f .ortDerGegenstaende true true true = .nichtGeregelt := by decide

/-- **§ 274f Satz 2 mit Satz 1:** Für alle Orte und Tatsachen: Mitteilung und Schritte nach § 274e Abs 2 treffen nur die Stelle, die nach Satz 1 aufzubewahren hat. -/
theorem schaden274f_nur_aufbewahrung (o : Ort274) (u b v : Bool) :
    schaden274f o u b v = .besteht → aufbewahrung274f o u = .besteht := by
  cases u <;> cases b <;> cases v <;> cases o <;> simp [schaden274f, schritt274e, aufbewahrung274f]

/-- **§ 274g (Beispiele):** Die Vollstreckungsbehörde nach Mitteilung: Edikt und Verständigung vom Freihandverkauf; ohne Mitteilung nichts. Die zuständige Abgabenbehörde ohne eigene Mitteilung: nach den Lesarten verschieden (`offen`); mit Mitteilung `besteht`; die unzuständige nichts. -/
theorem verstaendigung274g_beispiele :
    verstaendigung274g .vollstreckungsbehoerde false true .edikt = .besteht ∧
    verstaendigung274g .vollstreckungsbehoerde false true .verwertung280 = .besteht ∧
    verstaendigung274g .vollstreckungsbehoerde true false .edikt = .nichtGeregelt ∧
    verstaendigung274g .abgabenbehoerde true false .verwertung268 = .offen ∧
    verstaendigungNach274g .nurVollstreckungsbehoerde .abgabenbehoerde true false .verwertung268 = .besteht ∧
    verstaendigungNach274g .alleBehoerden .abgabenbehoerde true false .verwertung268 = .nichtGeregelt ∧
    verstaendigung274g .amtBetrugsbekaempfung true true .verwertung270 = .besteht ∧
    verstaendigung274g .abgabenbehoerde false true .edikt = .nichtGeregelt ∧
    verstaendigung274g .vollstreckungsbehoerde true true .andere = .nichtGeregelt := by decide

/-- **§ 274g (Lesarten):** Für alle Behörden, Zuständigkeiten und Handlungen: hat die Behörde das Pfandrecht mitgeteilt, stimmen beide Lesarten überein. -/
theorem verstaendigung274g_mitgeteilt (b : Behoerde274g) (z : Bool) (h : Handlung274g) :
    verstaendigungNach274g .nurVollstreckungsbehoerde b z true h = verstaendigungNach274g .alleBehoerden b z true h := by
  cases b <;> cases z <;> cases h <;> decide

/-- **§ 275 Abs 1 und 3 (Beispiele):** Ein Sachverständiger ist beizuziehen; bei lediglich abgeschätzten Gegenständen nicht; schätzt das Vollstreckungsorgan alles, tritt Abs 1 zurück. Gold und Silber: auch Metallwert. -/
theorem beiziehung275_beispiele :
    beiziehung275 false .nein = .besteht ∧ beiziehung275 true .nein = .ausgeschlossen ∧
    beiziehung275 true .ja = .ausgeschlossen ∧ beiziehung275 false .ja = .nichtGeregelt ∧
    beiziehung275 false .offen = .offen ∧
    angabe275 false .wert = .besteht ∧ angabe275 true .metallwert = .besteht ∧
    angabe275 false .metallwert = .nichtGeregelt := by decide

/-- **§ 275 Abs 1 Satz 2 mit § 141 Abs 2:** Für alle Eingaben derselbe Ausgang wie § 141 Abs 2 (`Schaetzung140.sachverstaendige141`), wenn ‚größere Mengen oder größerer Wert‘ an die Stelle von ‚unerlässlich‘ tritt; in § 275 eine Befugnis, in § 141 eine Pflicht. -/
theorem verschiedene275_wie_141 (fehlt : Bool) (mengen wert : Wertung) :
    verschiedene275 fehlt mengen wert = Schaetzung140.sachverstaendige141 fehlt (mengen.oder wert) := by
  cases fehlt <;> cases mengen <;> cases wert <;> decide

/-- **§ 275 Abs 1 Satz 2 (Beispiele):** Größere Mengen genügen; ohne Mengen und Wert nichts; gibt es einen Sachverständigen für alles, nichts. -/
theorem verschiedene275_beispiele :
    verschiedene275 true .ja .nein = .besteht ∧ verschiedene275 true .nein .ja = .besteht ∧
    verschiedene275 true .nein .nein = .nichtGeregelt ∧ verschiedene275 true .offen .nein = .offen ∧
    verschiedene275 false .ja .ja = .nichtGeregelt := by decide

/-- **§ 275 Abs 2 (Beispiele):** Untunlich: vorgängig schätzen. Sonst auf Begehren des Gläubigers, ohne Begehren nicht. Der Aufschiebungswerber ohne Schätz- und Bleistiftwert bei ausreichender Zeit: nach dem Wortlaut `ausgeschlossen`, nach der Rechtsprechung `besteht`, über beide Sichten `offen`; mit festem Wert auch nach der Rechtsprechung `ausgeschlossen`. -/
theorem vorgaengig275_beispiele :
    vorgaengig275 .ja .keines false .nein = .besteht ∧
    vorgaengig275 .nein .glaeubiger false .nein = .besteht ∧
    vorgaengig275 .nein .keines true .ja = .ausgeschlossen ∧
    vorgaengig275 .offen .keines false .nein = .offen ∧
    vorgaengigNach275 .wortlaut .nein .aufschiebungswerber true .ja = .ausgeschlossen ∧
    vorgaengigNach275 .rechtsprechung .nein .aufschiebungswerber true .ja = .besteht ∧
    vorgaengig275 .nein .aufschiebungswerber true .ja = .offen ∧
    vorgaengigNach275 .rechtsprechung .nein .aufschiebungswerber false .ja = .ausgeschlossen ∧
    vorgaengigNach275 .rechtsprechung .nein .aufschiebungswerber true .nein = .ausgeschlossen ∧
    vorgaengigNach275 .rechtsprechung .nein .aufschiebungswerber true .offen = .offen ∧
    vorgaengigNach275 .rechtsprechung .offen .aufschiebungswerber true .nein = .offen ∧
    vorgaengig275 .ja .aufschiebungswerber false .nein = .besteht := by decide

/-- **§ 275 Abs 2 Satz 2 (Kosten, Beispiele):** Der Gläubiger trägt die Kosten; der Aufschiebungswerber schießt sie nur nach der Rechtsprechung vor. Ersatz: Kosten 300 Euro, erspart 200 Euro: 200 Euro; erspart mehr als die Kosten: die Kosten. -/
theorem kosten275_beispiele :
    kostenNach275 .wortlaut .glaeubiger = .besteht ∧ kostenNach275 .rechtsprechung .glaeubiger = .besteht ∧
    kostenNach275 .wortlaut .aufschiebungswerber = .nichtGeregelt ∧
    kostenNach275 .rechtsprechung .aufschiebungswerber = .besteht ∧
    kostenNach275 .rechtsprechung .keines = .nichtGeregelt ∧
    ersatz275 30000 20000 = 20000 ∧ ersatz275 30000 45000 = 30000 ∧ ersatz275 30000 0 = 0 := by decide

/-- **§ 275 Abs 2 Satz 2 (Grenze):** Für alle Beträge ist der Ersatz höchstens die Kosten und höchstens die ersparten Kosten, und er ist einer von beiden. -/
theorem ersatz275_grenze (kosten erspart : Nat) :
    ersatz275 kosten erspart ≤ kosten ∧ ersatz275 kosten erspart ≤ erspart ∧
    (ersatz275 kosten erspart = kosten ∨ ersatz275 kosten erspart = erspart) := by
  unfold ersatz275
  refine ⟨Nat.min_le_left _ _, Nat.min_le_right _ _, ?_⟩
  rw [Nat.min_def]
  split
  · exact Or.inl rfl
  · exact Or.inr rfl

/-- **§ 275 Abs 4 (Beispiele):** Auktionshalle: der Leiter; Versteigerungshaus: das Haus; im Internet und am Ort der Gegenstände der Gerichtsvollzieher, ein anderer Gerichtsbediensteter ohne Wertungen `offen`. -/
theorem bestimmer275_beispiele :
    bestimmer275 musterGv275 .auktionshalle .leiterHalle = .besteht ∧
    bestimmer275 musterGv275 .auktionshalle .vollstreckungsorgan = .nichtGeregelt ∧
    bestimmer275 musterGv275 .versteigerungshaus .versteigerungshaus = .besteht ∧
    bestimmer275 musterGv275 .versteigerungshaus .leiterHalle = .nichtGeregelt ∧
    bestimmer275 musterGv275 (.internet .justizAuktion) .vollstreckungsorgan = .besteht ∧
    bestimmer275 musterGv275 .ortDerGegenstaende .vollstreckungsorgan = .besteht ∧
    bestimmer275 musterGv275 .ortDerGegenstaende .versteigerungshaus = .nichtGeregelt ∧
    bestimmer275 (.organ .andererGerichtsbediensteter .offen .ja) .anderer .vollstreckungsorgan = .offen := by decide

/-- **§ 275 Abs 4:** Für alle Vollzieher und Orte bestimmt höchstens einer den Sachverständigen. -/
theorem bestimmer275_eindeutig (v : Vollzieher249b) (o : Ort274) (a b : Bestimmer275) :
    bestimmer275 v o a = .besteht → bestimmer275 v o b = .besteht → a = b := by
  cases a <;> cases b <;> cases o <;> simp [bestimmer275]

/-- **§ 275 Abs 5 Satz 1 (Beispiele):** Beim beeideten Sachverständigen sagt das ‚nur‘ allein nichts, eine andere Person nie. Der anerkannte, ständige Experte im Versteigerungshaus bei Kostbarkeiten in beiden Lesarten nicht gesperrt; bei einem technischen Gerät ohne großen Wert nur in der Lesart beider Ziffern (`offen`); bei anderen Gegenständen ohne großen Wert nicht; ein nicht ständig zugezogener Experte nicht. -/
theorem experte275_lesarten :
    zulaessig275 .versteigerungshaus .anderer .nein .beeidet = .nichtGeregelt ∧
    zulaessig275 .versteigerungshaus .anderer .ja .andere = .ausgeschlossen ∧
    zulaessig275 .versteigerungshaus .anderer .ja (.experteHaus true true) = .nichtGeregelt ∧
    zulaessigNach275 .nurZ2 .versteigerungshaus .technischesGeraet .nein (.experteHaus true true) = .ausgeschlossen ∧
    zulaessigNach275 .z1UndZ2 .versteigerungshaus .technischesGeraet .nein (.experteHaus true true) = .nichtGeregelt ∧
    zulaessig275 .versteigerungshaus .technischesGeraet .nein (.experteHaus true true) = .offen ∧
    zulaessig275 .versteigerungshaus .anderer .nein (.experteHaus true true) = .ausgeschlossen ∧
    zulaessig275 .versteigerungshaus .anderer .offen (.experteHaus true true) = .offen ∧
    zulaessig275 .versteigerungshaus .anderer .ja (.experteHaus true false) = .ausgeschlossen ∧
    zulaessig275 .versteigerungshaus .anderer .ja (.experteHaus false true) = .ausgeschlossen ∧
    zulaessig275 .auktionshalle .anderer .ja (.experteHaus true true) = .ausgeschlossen := by decide

/-- **§ 275 Abs 5 Satz 1:** Für alle Lesarten, Orte außer dem Versteigerungshaus, Gegenstände und Wertungen ist der Experte des Hauses ausgeschlossen. -/
theorem experte275_nur_haus (l : Lesart275) (o : Ort274) (g : Gegenstand259) (w : Wertung) (a st : Bool)
    (h : o ≠ .versteigerungshaus) : zulaessigNach275 l o g w (.experteHaus a st) = .ausgeschlossen := by
  simp [zulaessigNach275, h]

/-- **§ 275 Abs 5 Satz 2 (Beispiele):** Minderer und allgemein bekannter Wert: das Vollstreckungsorgan schätzt; ist der Wert nicht allgemein bekannt, nichts. Ein Wohnungseinrichtungsstück von nicht minderem Wert: nach den Lesarten verschieden (`offen`). -/
theorem organ275_beispiele :
    organ275 musterGv275 false .ja .ja = .besteht ∧ organ275 musterGv275 false .ja .nein = .nichtGeregelt ∧
    organ275 musterGv275 true .ja .ja = .besteht ∧ organ275 musterGv275 true .nein .ja = .offen ∧
    organNach275 .stets musterGv275 true .nein .ja = .besteht ∧
    organNach275 .nurMinder musterGv275 true .nein .ja = .nichtGeregelt ∧
    organ275 musterGv275 false .offen .ja = .offen ∧
    organ275 (.verwalter .ja) false .ja .ja = .nichtGeregelt := by decide

/-- **Verschätzen (OGH RS0002125 Satz 3):** Für jede Beschwer: ist das Verschätzen kein krasser Verstoß (Eingabe `nein`), ist der Zuschlag bei der Mobiliarversteigerung nach der Rechtsprechung mit der Vollzugsbeschwerde nicht anfechtbar; nach dem Wortlaut des § 68 wäre er es bei Beschwer. -/
theorem verschaetzen275_68 (b : Bool) :
    Rekurs65.vollzugsbeschwerde68 .rechtsprechung .zuschlagMobiliar b .nein ≠ .besteht ∧
    Rekurs65.vollzugsbeschwerde68 .wortlaut .zuschlagMobiliar true .nein = .besteht := by
  cases b <;> decide

/-- **§ 275a Abs 1 (Beispiele):** Auktionshalle beim Gericht 1, Exekutionsgericht 2: Antrag, Zusage und entsprechende Sicherheit genügen; ohne Sicherheit oder beim selben Gericht nichts; ist die Sicherheit fraglich, `offen`. Mitteilung nach dem Innehalten. -/
theorem innehalten275a_beispiele :
    innehalten275a 1 2 true true true .ja = .besteht ∧ innehalten275a 1 1 true true true .ja = .nichtGeregelt ∧
    innehalten275a 1 2 false true true .ja = .nichtGeregelt ∧ innehalten275a 1 2 true false true .ja = .nichtGeregelt ∧
    innehalten275a 1 2 true true false .ja = .nichtGeregelt ∧ innehalten275a 1 2 true true true .nein = .nichtGeregelt ∧
    innehalten275a 1 2 true true true .offen = .offen ∧
    mitteilung275a true = .besteht ∧ mitteilung275a false = .nichtGeregelt := by decide

/-- **§ 275a Abs 2 (Feiertag):** Innehalten am Samstag, 5. Dezember 2026: der dritte Tag ist der Feiertag 8. Dezember; bis 8. 12. `ja`, ab 9. 12. `nein`. Ohne freien Tag: Montag, 14. Dezember, bis Donnerstag, 17. Dezember. Ein letzter Tag vor dem Innehalten: `none`. -/
theorem zeitraum275a_feiertag :
    zeitraum275a kalender2026 (kt 2026 12 5) (kt 2026 12 8) = some .ja ∧
    zeitraum275a kalender2026 (kt 2026 12 5) (kt 2026 12 9) = some .nein ∧
    zeitraum275a kalender2026 (kt 2026 12 5) (kt 2026 12 10) = some .nein ∧
    zeitraum275a kalender2026 (kt 2026 12 14) (kt 2026 12 17) = some .ja ∧
    zeitraum275a kalender2026 (kt 2026 12 14) (kt 2026 12 18) = some .nein ∧
    zeitraum275a kalender2026 (kt 2026 12 14) (kt 2026 12 14) = some .ja ∧
    zeitraum275a kalender2026 (kt 2026 12 14) (kt 2026 12 13) = none := by decide

end AustrianLawLean.EO.Verkaufsverwahrung274f
