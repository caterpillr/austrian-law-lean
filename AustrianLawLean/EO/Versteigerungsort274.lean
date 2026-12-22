import AustrianLawLean.EO.Fahrnis249
import AustrianLawLean.EO.Verwahrung258
import AustrianLawLean.EO.Unpfaendbar250
import AustrianLawLean.EO.Rekurs65

/-!
# Versteigerungsort, Kostenvorschuss, Überstellung und Übernahme (§§ 274 bis 274e EO)

Wo gepfändete Sachen versteigert werden und wer den Ort bestimmt (§ 274 Abs 1 und 2), welche Sachen Auktionshalle, Versteigerungshaus und die Plattform Justiz-Auktion.at nicht aufnehmen (§ 274 Abs 3 und 3a) und wann sie die Übernahme ablehnen dürfen (§ 274 Abs 4), welche Versteigerer das Vollstreckungsorgan heranziehen darf (§ 274 Abs 5), der Kostenvorschuss (§ 274a), die Transportkosten (§ 274b), Besichtigung und Zeitpunkt der Überstellung (§ 274c), das Überstellungsverfahren (§ 274d) und die Prüfung bei der Übernahme (§ 274e).

Der Ort ist der gemeinsame Typ `Ort274` der §§ 274 bis 277a (auch für `Verkaufsverwahrung274f` und `Durchfuehrung276`). Was eine Bestimmung dem Vollstreckungsorgan aufträgt, gilt über `Fahrnis249.regel249b` (§ 249b Abs 1) für den, der vollzieht (`Fahrnis249.Vollzieher249b`). Die Gegenstände des § 274 Abs 2 Z 1 sind dieselben wie in § 259 Abs 1a (`Verwahrung258.Gegenstand259`, Brücke `z1_274_erlag259`); der Ausschluss nach § 274 Abs 3 ist die Eingabe von `Verwahrung258.art259` (Brücke `ausschluss274_wie_259`). Das Verbot der Überstellung bei überwiegenden Kosten steht neben § 250 Abs 2 (`Unpfaendbar250.nichtZuPfaenden250`, `ueberstellung274_250`). Die Vollzugsbeschwerde rechnet über `Rekurs65.vollzugsbeschwerde68`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 274 (`NOR40233773`), § 274a (`NOR40096469`), § 274b (`NOR40237121`), § 274c (`NOR40096470`), § 274d (`NOR40234136`), § 274e (`NOR12038157`).

Zitierte Normen außerhalb der Fassung: EO § 68 (`NOR40233586`, in `Rekurs65`), § 249b (`NOR40233809`, in `Fahrnis249`), § 250 (`NOR40233760`, in `Unpfaendbar250`), § 259 (`NOR40237117`, in `Verwahrung258`); § 1 WaffG (Gesetzesnummer 10006016, `NOR12066038`, nur zitiert: ob eine Sache eine Waffe ist, ist Eingabe).

Zitate:
* **§ 274 EO:**
  * § 274 Abs 1 Satz 1: „Die Versteigerung kann erfolgen“
  * § 274 Abs 1 Z 1: „im Internet,“
  * § 274 Abs 1 Z 2: „im Versteigerungshaus,“
  * § 274 Abs 1 Z 3: „in der Auktionshalle oder“
  * § 274 Abs 1 Z 4: „an dem Ort, an dem sich die gepfändeten Gegenstände befinden.“
  * § 274 Abs 2 Satz 1: „Das Vollstreckungsorgan bestimmt den Versteigerungsort.“
  * § 274 Abs 2 Satz 2: „Hiebei ist zu berücksichtigen, wo voraussichtlich der höchste Erlös zu erzielen sein wird und welche Kosten auflaufen werden.“
  * § 274 Abs 2 Z 1: „Technische Geräte, wertvolle Bild- und Tonträger, Zeitschriften, Bücher und Musikinstrumente sind insbesondere im Internet auf der Plattform Justiz-Auktion.at zu versteigern.“
  * § 274 Abs 2 Z 2: „Bei Gegenständen von großem Wert, bei Gold- und Silbersachen oder anderen Kostbarkeiten, bei Kunstobjekten, Briefmarken, Münzen, hochwertigen Möbelstücken, Sammlungen und dergleichen kommt insbesondere die Versteigerung in einem Versteigerungshaus oder im Internet in Betracht.“
  * § 274 Abs 2 Schlussteil Satz 1: „Bei Versteigerungen über die Plattform Justiz-Auktion.at ist kein Versteigerer zu bestellen; bei Versteigerungen auf einer anderen Plattform kann ein Versteigerer bestellt werden.“
  * § 274 Abs 2 Schlussteil Satz 2: „Diese andere Plattform darf jedoch nur dann herangezogen werden, wenn zu erwarten ist, dass dort offenkundig unter Berücksichtigung der Kosten ein höherer Erlös erzielt werden kann.“
  * § 274 Abs 2 Schlussteil Satz 3: „Ist offenkundig, dass die Kosten der Überstellung, der Verkaufsverwahrung und der Versteigerung den Erlös der Gegenstände übersteigen, so dürfen die Gegenstände nicht zur Versteigerung überstellt werden.“
  * § 274 Abs 3 Satz 1: „Ausgeschlossen von der Aufnahme zum Verkauf in Auktionshallen und Versteigerungshäusern sowie von der Versteigerung im Internet über die Plattform Justiz-Auktion.at sind:“
  * § 274 Abs 3 Z 1: „feuer- und explosionsgefährliche Sachen sowie Sachen, die gesundheitsschädigende Strahlen aussenden, Gifte,“
  * § 274 Abs 3 Z 2: „Sachen aus Wohnungen, in denen ansteckende Krankheiten herrschen oder geherrscht haben, solange nicht die vorgeschriebene Desinfektion stattgefunden hat,“
  * § 274 Abs 3 Z 3: „verunreinigte oder mit Ungeziefer behaftete Sachen vor Durchführung der Reinigung,“
  * § 274 Abs 3 Z 4: „Sachen, zu deren wenn auch nur teilweisen Unterbringung die Räume des Versteigerungshauses nicht ausreichen,“
  * § 274 Abs 3 Z 5: „dem raschen Verderben unterliegende Sachen,“
  * § 274 Abs 3 Z 6: „Tiere und Pflanzen,“
  * § 274 Abs 3 Z 7: „Schrott, Hadern und sonstiges Altmaterial,“
  * § 274 Abs 3 Z 8: „pornographisches Material.“
  * § 274 Abs 3a: „Von der Versteigerung im Internet über die Plattform Justiz-Auktion.at sind überdies Waffen im Sinne des § 1 WaffG ausgeschlossen.“
  * § 274 Abs 4: „Das Versteigerungshaus, das sich zur Durchführung von Versteigerungen bereit erklärt hat, und die Auktionshalle dürfen die Übernahme zum Verkauf nur ablehnen, wenn die Gegenstände nach Abs. 3 ausgeschlossen sind.“
  * § 274 Abs 5: „Das Vollstreckungsorgan darf nur solche Versteigerer heranziehen, die einer Versteigerung im Internet die Bestimmungen dieses Gesetzes zugrunde legen.“
* **§ 274a EO:**
  * § 274a Abs 1 Satz 1: „Das Vollstreckungsorgan hat den betreibenden Gläubiger zum Erlag eines Kostenvorschusses für die Überstellung, die Verkaufsverwahrung und die Einschaltung eines Versteigerers aufzufordern.“
  * § 274a Abs 1 Satz 2: „Befinden sich die Sachen in dem Gerichtssprengel, in welchem sie versteigert werden oder für eine Versteigerung im Internet verwahrt werden sollen, oder sollen sie zwar in einem anderen Sprengel, aber in dem selben Ort, an dem das Gericht liegt, versteigert oder für eine Versteigerung im Internet verwahrt werden, so kann ein Kostenvorschuss für den Transport nur dann verlangt werden, wenn mit der Einbringung der Kosten nicht gerechnet werden kann.“
  * § 274a Abs 2 Satz 1: „Der betreibende Gläubiger kann auch die zur Überstellung erforderlichen Transportmittel und Arbeitskräfte bereitstellen.“
  * § 274a Abs 2 Satz 2: „Dies hat er rechtzeitig dem Vollstreckungsorgan bekanntzugeben.“
* **§ 274b EO:**
  * § 274b Abs 1: „Die Kosten der Überstellung zum Ort der Versteigerung sind einstweilen vom betreibenden Gläubiger zu tragen.“
  * § 274b Abs 2: „Diese Kosten sind aus dem vom betreibenden Gläubiger erlegten Kostenvorschuss, mangels eines solchen aus dem Verkaufserlös zu berichtigen.“
* **§ 274c EO:**
  * § 274c Abs 1 Satz 1: „Den Verkaufsinteressenten ist die Besichtigung der Pfandstücke zu ermöglichen.“
  * § 274c Abs 1 Satz 2: „Dies kann bei der Versteigerung im Internet entfallen.“
  * § 274c Abs 2 Satz 1: „Die Pfandstücke sind von Amts wegen so zeitgerecht zu überstellen, dass sie zur Besichtigung ausgestellt werden können.“
  * § 274c Abs 2 Satz 2: „Der Termin der Überstellung ist den Parteien möglichst bei Bekanntgabe des Versteigerungstermins bekannt zu geben.“
* **§ 274d EO:**
  * § 274d Abs 1 Satz 1: „Das Vollstreckungsorgan hat die Pfandsachen zur Versteigerung zu überstellen und dem Versteigerer oder der Auktionshalle zu übergeben.“
  * § 274d Abs 1 Satz 2: „Wird zur Überstellung ein Frachtführer oder ein Versteigerer herangezogen, so obliegt dem Vollstreckungsorgan nur die Übergabe an diese.“
  * § 274d Abs 2: „Sollen die Sachen in einer Auktionshalle verkauft werden, die sich nicht im Sprengel des Exekutionsgerichts befindet, so hat das Vollstreckungsorgan die Auktionshalle unter Anschluss des Exekutionsakts und des Pfändungsprotokolls oder einer Abschrift davon um den Verkauf zu ersuchen.“
  * § 274d Abs 3 Satz 1: „Die Sachen sind unter Anschluss eines Verzeichnisses, in dem die Gegenstände mit den Postnummern des Pfändungsprotokolls sowie die Parteien des Exekutionsverfahrens anzuführen sind, der Auktionshalle oder dem Versteigerungshaus zu übergeben.“
* **§ 274e EO:**
  * § 274e Abs 1: „Bei Übernahme der Sachen durch die Auktionshalle oder das Versteigerungshaus ist zu prüfen, ob alle zur Übernahme bestimmten Sachen übergeben wurden und ob sie Fehler, Mängel oder Beschädigungen aufweisen, die in die Augen fallen.“
  * § 274e Abs 2: „Fehlen Gegenstände oder zeigen sich Fehler, Mängel oder Beschädigungen, so hat dies die Auktionshalle oder das Versteigerungshaus dem Exekutionsgericht unverzüglich mitzuteilen und die nötigen Schritte zur Erhebung des Schadens und des Schädigers einzuleiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text: § 274 (14 Treffer; nur die ersten zehn gespeichert und gelesen), § 274a (0 Treffer), § 274b (0 Treffer), § 274c (0 Treffer), § 274d (0 Treffer), § 274e (0 Treffer). 0 Treffer heißt nur, dass unter dieser Norm nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den gespeicherten Treffern: LG Krems an der Donau (RKR0000154).

Frühere Fassungen (Geltung nach RIS): § 274 lautete von 1. 1. 1983 bis 30. 6. 1996 (`NOR12021199`) ‚Die Versteigerung erfolgt an dem Orte, an welchem sich die gepfändeten Sachen befinden, wenn sich nicht die Beteiligten über einen anderen Ort einigen oder das Exekutionsgericht auf Antrag eines Beteiligten oder von Amts wegen verfügt, daß die Gegenstände zur Erzielung eines höheren Erlöses an einen anderen Ort zur Versteigerung versendet werden.‘ (über den Ort entschied also das Gericht, auch auf Antrag); von 1. 7. 1996 bis 29. 2. 2008 (`NOR12038152`) begann er mit ‚Das Vollstreckungsorgan bestimmt den Versteigerungsort.‘, von 1. 3. 2008 bis 1. 1. 2017 (`NOR40096468`) und von 2. 1. 2017 bis 30. 6. 2021 (`NOR40187904`) steht derselbe Satz als Abs 2 Satz 1 wie heute; das Internet kam 2008, Justiz-Auktion.at 2017 dazu. Ältere Fassungen sind im RIS nicht abrufbar.

Rechtssätze im Wortlaut:
* § 274, OGH **RS0003703** (`ECLI:AT:OGH0002:1985:RS0003703`, 3Ob123/84; 1Ob8/87; 1Ob81/87; 3Ob22/16f; 2016-05-18): »Nur im Falle einer Versteigerung, die so mangelhaft und formlos erfolgt, dass auch für den in Frage kommenden Käufer erkennbar ist, es finde gar keine ordnungsgemäße Versteigerung statt, kann im nachhinein ein schon erteilter Zuschlag aufgehoben bzw ein durchgeführter Freihandverkauf für unwirksam erklärt werden.« Einordnung: Gültigkeit der Versteigerung (Vollzugsbeschwerde nach § 68); gerechnet als notwendige Bedingung in `ungueltigNach274` (Erkennbarkeit, Wertung).
* § 274, OGH **RS0003696** (`ECLI:AT:OGH0002:1985:RS0003696`, 3Ob123/84; 1Ob8/87; 3Ob22/16f; 2016-05-18): »Bei Fehlen der Kundmachung ist eine Versteigerung nur dann ungültig, wenn dadurch die Möglichkeit der Erzielung höherer Erlöse geradezu sabotiert wird und deshalb der Kundmachung zentrale Bedeutung zukommt. Bei einem Verkauf in der Auktionshalle kommt der Kundmachung des Edikts zur Erzielung möglichst vieler Anbote lange nicht die Bedeutung zu wie bei einem Verkauf an Ort und Stelle beim Verpflichteten, sodass bei Fehlen der Kundmachung die Versteigerung zwar gesetzwidrig, aber nicht ungültig ist.« Einordnung: Ergänzt § 274 Abs 1 (siehe Spannungen): Folge der fehlenden Kundmachung je Versteigerungsort; gerechnet in `ungueltigNach274`. Zuletzt 2016 bestätigt (Fassung `NOR40096468`).
* § 274, LG Krems an der Donau **RKR0000154** (`ECLI:AT:LG00129:1998:RKR0000154`, 1R191/97m; 1998-09-02; Gericht zweiter Instanz, nicht bindend; Text im RIS abgeschnitten): »Die Bestimmung des Versteigerungsortes ist ein Vorgang des Exekutionsvollzuges. Die Parteien können auf diesen Vorgang nur durch Vollzugsbeschwerde Einfluß nehmen.« Einordnung: Ergänzt § 274 Abs 2 Satz 1 (siehe Spannungen); zur Fassung `NOR12038152`, deren erster Satz wörtlich dem heutigen Abs 2 Satz 1 gleicht. Gerechnet in `einflussNach274` (kein eigener Antrag; Vollzugsbeschwerde über `Rekurs65.vollzugsbeschwerde68`).
* § 274, OGH **RS0003706** (`ECLI:AT:OGH0002:1985:RS0003706`, 3Ob123/84; 1985-01-09): »Die 14-tägige Frist des § 13 Abs 1 Z 5 AuktHG beginnt sofort mit Schluß der Versteigerung.« Einordnung: Freihandverkauf nach dem Auktionshallengesetz; heute § 280 Abs 1 EO, außerhalb des Moduls; nicht modelliert.
* § 274, OGH **RS0003711** (`ECLI:AT:OGH0002:1985:RS0003711`, 3Ob123/84; 1985-01-09): »Es kann schon gleichzeitig mit der Anordnung des Verkaufes durch Versteigerung für den Fall der Ergebnislosigkeit derselben der Freihandverkauf angeordnet werden.« Einordnung: Anordnung des Freihandverkaufs (früheres Formular E-Form 265); außerhalb des Moduls, nicht modelliert.
* § 274, OGH **RS0003707** (`ECLI:AT:OGH0002:1985:RS0003707`, 3Ob123/84; 1985-01-09): »Das E-Form 265 wurde gem dem Erlaß des BMfJ vom 7.11.1962, Zl 13244-2/1962, JABl 1962, Stück 4, Nr 27 an das AuktHG angepaßt« Einordnung: Inhalt eines Formulars nach dem Auktionshallengesetz; nicht modelliert.
* § 274, OGH **RS0002157** (`ECLI:AT:OGH0002:1985:RS0002157`, 3Ob123/84; 1985-01-09): »Im Zusammenhang mit Fehlern bei der Kundmachung des Versteigerungsediktes muß ein sehr strenger Maßstab angelegt werden, wenn es darum geht, eine dem Anscheine nach ganz normale und ordnungsgemäß durchgeführte Versteigerung oder einen ganz gewöhnlichen Freihandverkauf nachträglich wegen irgendeines Verfahrensmangels wieder für wirkungslos zu erklären.« Einordnung: Maßstab wie RS0003696; Quelle für `ungueltigNach274`, nicht eigens gerechnet.
* § 274, OGH **RS0003717** (`ECLI:AT:OGH0002:1984:RS0003717`, 3Ob108/84; 1984-10-24): »Der erst nach der Beschlußfassung über den Freihandverkauf nachgetragene Antrag auf Überstellung der Pfandgegenstände in die nächstgelegene Auktionshalle kann bei der Überprüfung der Rechtsrichtigkeit der erstrichterlichen Anordnung nicht Beachtung finden.« Einordnung: Rechtssatz zu früherer Fassung (`NOR12021199`: das Gericht verfügte die Versendung auf Antrag); seit 1. 7. 1996 bestimmt das Vollstreckungsorgan den Ort, durch die Novelle überholt, keine lebende Sicht; nicht modelliert.
* § 274, OGH **RS0003721** (`ECLI:AT:OGH0002:1984:RS0003721`, 3Ob108/84; 1984-10-24): »Ordnet das Exekutionsgericht von Amts wegen an, daß die Sachen, für die bei der Versteigerung kein Anbot gemacht worden war, in anderer Weise als durch öffentliche Versteigerung verwertet und aus freier Hand verkauft werden (§ 280 Abs 2 EO), lehnt es damit einen Eventualantrag auf Überstellung der Pfandgegenstände an einen anderen Ort ab.« Einordnung: Wie RS0003717, Rechtssatz zu früherer Fassung (`NOR12021199`), überholt; nicht modelliert.
* § 274, OGH **RS0003729** (`ECLI:AT:OGH0002:1980:RS0003729`, 3Ob126/80; 3Ob108/84; 1984-10-24): »Das Exekutionsgericht hat über einen allfälligen Überstellungsantrag des (oder eines) betreibenden Gläubigers zu entscheiden bevor eine Fortsetzung des Verkaufsverfahrens an Ort und Stelle durch Anordnung eines Freihandverkaufes erfolgen kann.« Einordnung: Wie RS0003717, Rechtssatz zu früherer Fassung (`NOR12021199`, Antrag beim Gericht), überholt; heute entscheidet das Vollstreckungsorgan (`bestimmung274`); nicht modelliert.

## Spannungen

### Fehlende Kundmachung macht die Versteigerung in der Auktionshalle nicht ungültig
**Art:** Ergänzung

**Wortlaut:** § 274 Abs 1 EO (`NOR40233773`): „Die Versteigerung kann erfolgen“ … „in der Auktionshalle oder“ … „an dem Ort, an dem sich die gepfändeten Gegenstände befinden.“

**Rechtsprechung:** OGH RS0003696, 3Ob123/84, zuletzt 3Ob22/16f, 2016-05-18: »Bei einem Verkauf in der Auktionshalle kommt der Kundmachung des Edikts zur Erzielung möglichst vieler Anbote lange nicht die Bedeutung zu wie bei einem Verkauf an Ort und Stelle beim Verpflichteten, sodass bei Fehlen der Kundmachung die Versteigerung zwar gesetzwidrig, aber nicht ungültig ist.«

**Modell:** `ungueltigNach274` gibt nach dem Wortlaut ‚nicht geregelt‘ (er sagt nichts über die Gültigkeit), nach der Rechtsprechung ohne Kundmachung bei der Auktionshalle ‚ausgeschlossen‘ (nicht ungültig), an anderen Orten ‚nicht geregelt‘ nur bei sabotierter Erlöserzielung und erkennbarem Mangel; mit Kundmachung nur bei erkennbarem Mangel (RS0003703; alles notwendige Bedingungen); `ungueltig274_beispiele`.

### Kein Antrag der Parteien auf einen Versteigerungsort
**Art:** Ergänzung

**Wortlaut:** § 274 Abs 2 Satz 1 EO (`NOR40233773`): „Das Vollstreckungsorgan bestimmt den Versteigerungsort.“

**Rechtsprechung:** LG Krems an der Donau (zweite Instanz) RKR0000154, 1R191/97m, 1998-09-02: »Die Parteien können auf diesen Vorgang nur durch Vollzugsbeschwerde Einfluß nehmen.«

**Modell:** `einflussNach274` gibt für den Antrag einer Partei nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung ‚ausgeschlossen‘; die Vollzugsbeschwerde rechnet in beiden Sichten über `Rekurs65.vollzugsbeschwerde68` (`einfluss274_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚kann erfolgen‘ (§ 274 Abs 1):** Ohne ‚nur‘ sagt Abs 1 über andere Orte nichts (`ort274`).
* **‚insbesondere‘ (§ 274 Abs 2 Z 1 und 2):** Die Aufzählungen nennen Orte, an denen die Versteigerung vorgesehen ist oder in Betracht kommt; andere Orte schließen sie nicht aus (`z1_274`, `z2_274`). In Z 1 gehört ‚wertvoll‘ zum Gegenstand (anders als in § 259 Abs 1a, wo die Aufzählung Beispiele kleiner Gegenstände nennt): `z1_274_erlag259`.
* **‚Räume des Versteigerungshauses‘ (§ 274 Abs 3 Z 4):** Abs 3 gilt auch für die Auktionshalle und Justiz-Auktion.at, Z 4 nennt aber nur die Räume des Versteigerungshauses; das Modell rechnet Z 4 nur dort (`abs3_274`). Ob die Räume reichen, ist Wertung (Eingabe).
* **‚unter Berücksichtigung der Kosten ein höherer Erlös‘ (§ 274 Abs 2 Schlussteil Satz 2):** Das Modell vergleicht Erlös weniger Kosten (Annahme); ‚offenkundig‘ bleibt Wertung (`anderePlattform274_grenze`).
* **‚Transport‘ (§ 274a Abs 1 Satz 2):** Das Modell liest den Transport als die Überstellung des Satzes 1 (Annahme).
* **‚mangels eines solchen‘ (§ 274b Abs 2):** Ob ein zu kleiner Vorschuss für den Rest auf den Erlös verweist, sagt der Text nicht: Lesart `Lesart274b` (`berichtigung274b_lesarten`); die Teile übersteigen die Kosten nie (`berichtigung274b_summe`).

## Befunde

Das Modul `Versteigerungsort274` bildet §§ 274 bis 274e EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 274 Abs 2 Z 1 mit § 259 Abs 1a (`z1_274_erlag259`):** Für alle Gegenstände und Wertungen eignet sich jeder Gegenstand, den Z 1 für Justiz-Auktion.at vorsieht, in der Lesart der Beispiele auch zum gerichtlichen Erlag.
* **§ 274 Abs 3 mit § 259 Abs 3 (`ausschluss274_wie_259`):** Für alle Sachen und Wertungen: ist die Sache nach Abs 3 von der Auktionshalle ausgeschlossen, ist auch die Verwahrung in der Auktionshalle nach § 259 ausgeschlossen.
* **Waffen nur bei Justiz-Auktion.at (`waffe274_nur_plattform`):** Für alle Sachen, die nur Waffe sind, schließt Abs 3a die Plattform aus, Auktionshalle und Versteigerungshaus nicht; die Ablehnung der Übernahme bleibt ausgeschlossen (`ablehnung274_beispiele`).
* **§ 274 Abs 2 mit § 250 Abs 2 (`ueberstellung274_250`, `ueberstellung274_gleich_250`):** Für alle Beträge: verbietet § 274 die Überstellung bei offenkundig überwiegenden Kosten, so hat das Vollstreckungsorgan bei geringem Wert auch nach § 250 Abs 2 von der Pfändung abzusehen; bei Kosten gleich dem Erlös verbietet § 274 nichts, § 250 Abs 2 greift schon.
* **Grenzen (`anderePlattform274_grenze`, `ueberstellung274_grenze`, `vorschuss274a_beispiele`):** Gleicher Nettoerlös: andere Plattform ausgeschlossen, ein Cent mehr und offenkundig: nicht ausgeschlossen; Kosten gleich dem Erlös: Überstellung nicht verboten, ein Cent mehr und offenkundig: verboten; gleicher Sprengel: Vorschuss für den Transport nur bei fraglicher Einbringung.
* **§ 274b (`berichtigung274b_summe`):** Für alle Lesarten und Beträge: Vorschuss, Erlös und ungeregelter Rest ergeben genau die Kosten.
* **§ 274d Abs 1 Satz 2 (`uebergabe274d_nur`):** Für alle Vollzieher: wird ein Frachtführer herangezogen, ist die Überstellung durch den, der vollzieht, keine Pflicht mehr (‚ausgeschlossen‘ im Sinn von keine Pflicht), die Übergabe an den Frachtführer gilt wie beim Vollstreckungsorgan.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ‚kann‘ = Befugnis (`besteht`); ‚nur‘ = notwendige Bedingung (fehlt sie, `ausgeschlossen`); ‚ist kein … zu bestellen‘, ‚dürfen … nicht‘, ‚ausgeschlossen‘ = `ausgeschlossen`; Schweigen des Textes = ‚nicht geregelt‘. Wo `ausgeschlossen` ‚keine Pflicht‘ heißt (§ 274c Abs 1 Satz 2, § 274d Abs 1 Satz 2), sagt es der Docstring.
* Beträge in Cent. Ort, Plattform, Sprengel (Nummern), Ort des Gerichts, Kundmachung, Antrag, Übergaben, Heranziehung eines Frachtführers, Fehlen und Mängel, Beilagen und Tage sind Tatsachen; die Merkmale des Abs 3, die Gegenstände des Abs 2 Z 2, ‚wertvoll‘, ‚offenkundig‘, die fragliche Einbringung, ‚zugleich möglich‘ und ‚ausstellbar‘ sind Wertungen.
* Erlös und Kosten sind die voraussichtlichen Beträge (‚voraussichtlich‘, ‚zu erwarten‘); die Rechnung allein macht nichts offenkundig.
* Unmögliche Eingaben ergeben `none`: ein Vorschuss von null Cent (`berichtigung274b`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Versteigerungsort274`. Erster Lauf: 100 Mutanten, 90 gültig, 86 getötet, 4 überlebt, 10 ungültig (Fehler in einer Definition). Ein Überlebender war echt: `fehlend274d` mit dem Exekutionsakt statt der Abschrift als Ersatz für das Pfändungsprotokoll; seither prüft `ersuchen274d_beispiele` eine Abschrift allein. Nachlauf `--def fehlend274d`: 6 Mutanten, 6 gültig, 6 getötet, 0 überlebt, 0 ungültig. Die übrigen drei Überlebenden sind gleichwertig:

* `einflussNach274` mit einer anderen Wertung für den krassen Verstoß: `Rekurs65.vollzugsbeschwerde68` liest sie bei einer Amtshandlung des Vollstreckungsorgans nicht.
* `einfluss274` mit vertauschten Sichten: `beide5b` ist symmetrisch.
* `ungueltig274` mit verneinter Kundmachung in der Sicht des Wortlauts: diese Sicht liest die Tatsache nicht.

Ohne gültigen Mutanten des Werkzeugs (Typfehler oder nichts zu mutieren): `ort274`, `bestimmung274`, `gesichtspunkt274`, `vorbehalt274`, `z2_274`, `versteigerer274`, `anderePlattform274`, `traeger274b`, `uebergabe274d`; ihre Fälle prüfen die Beispielsätze.

Nachlauf nach dem Review (Z 4 des Abs 3 nur im Versteigerungshaus, Erkennbarkeit auch mit Kundmachung, Übergabe je Ort; `--def abs3_274 --def ausschluss274 --def ablehnung274 --def ungueltigNach274 --def uebergabe274d --def zeitgerecht274c`, `-j 1`): erst 35 Mutanten, 34 gültig, 32 getötet, 2 überlebt, 1 ungültig; echt war `ablehnung274` mit einem anderen Ort für das Versteigerungshaus (seither prüft `ablehnung274_beispiele` zu kleine Räume in Haus und Halle). Zweiter Lauf: 35 Mutanten, 34 gültig, 33 getötet, 1 überlebt, 1 ungültig. Gleichwertig: `ablehnung274` mit dem Ort der Gegenstände statt der Auktionshalle als Ort für `abs3_274` (Z 4 zählt an beiden nicht).

## Nicht modelliert

* @nicht-modelliert p274d/abs3/satz2: Aufhebungsvermerk (‚Abs. 4 aufgehoben durch BGBl. I Nr. 31/2003‘), kein geltender Text.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 274, 274a, 274b, 274c, 274d, 274e EO, OGH RS0003696, LG Krems RKR0000154 | `z1_274_erlag259`, `ausschluss274_wie_259`, `ueberstellung274_250`, `anderePlattform274_grenze`, `berichtigung274b_summe`, `uebergabe274d_nur`

namespace AustrianLawLean.EO.Versteigerungsort274

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Fahrnis249 (Vollzieher249b regel249b)
open AustrianLawLean.EO.Verwahrung258 (Gegenstand259)
open AustrianLawLean.EO.Pfaendung253 (Partei253)

/-! ## Versteigerungsort (§ 274 Abs 1 und 2) -/

/-- Die Plattform einer Versteigerung im Internet (§ 274 Abs 2). -/
inductive Plattform274 where
  /-- Die Plattform Justiz-Auktion.at. -/
  | justizAuktion
  /-- Eine andere Plattform. -/
  | andere
  deriving DecidableEq, Repr

/-- Wo die Versteigerung erfolgt (§ 274 Abs 1). Gemeinsamer Typ der §§ 274 bis 277a. -/
inductive Ort274 where
  /-- Im Internet, auf einer Plattform (Z 1). -/
  | internet (p : Plattform274)
  /-- Im Versteigerungshaus (Z 2). -/
  | versteigerungshaus
  /-- In der Auktionshalle (Z 3). -/
  | auktionshalle
  /-- An dem Ort, an dem sich die gepfändeten Gegenstände befinden (Z 4). -/
  | ortDerGegenstaende
  /-- An einem anderen Ort. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 274 Abs 1:** Kann die Versteigerung an diesem Ort erfolgen? Im Internet, im Versteigerungshaus, in der Auktionshalle und am Ort der Gegenstände: Befugnis (`besteht`). Über andere Orte sagt Abs 1 ohne ‚nur‘ nichts.
    * @key p274/abs1 -/
def ort274 : Ort274 → Ausgang
  | .anderer => .nichtGeregelt
  | _ => .besteht

/-- **§ 274 Abs 2 Satz 1 mit § 249b Abs 1:** Bestimmt der, der vollzieht, den Versteigerungsort? Das Vollstreckungsorgan: `besteht`; für den Verwalter und die Person nach § 24 Abs 1 über `Fahrnis249.regel249b`.
    * @key p274/abs2/satz1 -/
def bestimmung274 (v : Vollzieher249b) : Ausgang :=
  regel249b v .besteht

/-- Wie eine Partei auf die Bestimmung des Versteigerungsorts Einfluss nehmen will. -/
inductive Weg274 where
  /-- Mit einem eigenen Antrag auf einen bestimmten Ort. -/
  | antrag
  /-- Mit der Vollzugsbeschwerde nach § 68. -/
  | vollzugsbeschwerde
  deriving DecidableEq, Repr

/-- **§ 274 Abs 2 Satz 1 (je Sicht):** Kann die Partei auf diesem Weg auf den Versteigerungsort Einfluss nehmen? Mit einem eigenen Antrag: Der **Wortlaut** sagt, das Vollstreckungsorgan bestimmt; über einen Antrag sagt er nichts (‚nicht geregelt‘). Nach der **Rechtsprechung** (LG Krems an der Donau RKR0000154, zweite Instanz) nur durch Vollzugsbeschwerde: `ausgeschlossen`. Die Vollzugsbeschwerde rechnet in beiden Sichten über `Rekurs65.vollzugsbeschwerde68` gegen eine Amtshandlung des Vollstreckungsorgans (ob sich die Partei beschwert erachtet: Tatsache).
    * @key p274/abs2/satz1 -/
def einflussNach274 (s : Sicht5b) (beschwertErachtet : Bool) : Weg274 → Ausgang
  | .antrag => match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .ausgeschlossen
  | .vollzugsbeschwerde => Rekurs65.vollzugsbeschwerde68 s .amtshandlungOrgan beschwertErachtet .nein

/-- **§ 274 Abs 2 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p274/abs2/satz1 -/
def einfluss274 (beschwertErachtet : Bool) (w : Weg274) : Ausgang :=
  beide5b (einflussNach274 .wortlaut beschwertErachtet w) (einflussNach274 .rechtsprechung beschwertErachtet w)

/-- Ein Gesichtspunkt bei der Bestimmung des Versteigerungsorts (§ 274 Abs 2 Satz 2). -/
inductive Gesichtspunkt274 where
  /-- Wo voraussichtlich der höchste Erlös zu erzielen sein wird. -/
  | erloes
  /-- Welche Kosten auflaufen werden. -/
  | kosten
  /-- Ein anderer Gesichtspunkt. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 274 Abs 2 Satz 2:** Ist der Gesichtspunkt bei der Bestimmung des Orts zu berücksichtigen? Erlös und Kosten: `besteht`; über andere sagt Satz 2 nichts. Wie sie gewichtet werden, ist Ermessen (nicht modelliert).
    * @key p274/abs2/satz2 -/
def gesichtspunkt274 : Gesichtspunkt274 → Ausgang
  | .anderer => .nichtGeregelt
  | _ => .besteht

/-! ## Ausschluss von Auktionshalle, Versteigerungshaus und Justiz-Auktion.at (§ 274 Abs 3, 3a und 4) -/

/-- Die Merkmale einer Sache nach § 274 Abs 3 und 3a: je Ziffer eine Wertung, dazu die Tatsachen der Desinfektion (Z 2) und der Reinigung (Z 3). Pflichtfelder, keine Voreinstellungen. -/
structure Sache274 where
  /-- Z 1: feuer- oder explosionsgefährlich, gesundheitsschädigende Strahlen, Gift. -/
  gefaehrlich : Wertung
  /-- Z 2: aus einer Wohnung, in der ansteckende Krankheiten herrschen oder geherrscht haben. -/
  ansteckend : Wertung
  /-- Z 2: die vorgeschriebene Desinfektion hat stattgefunden. -/
  desinfiziert : Bool
  /-- Z 3: verunreinigt oder mit Ungeziefer behaftet. -/
  verunreinigt : Wertung
  /-- Z 3: die Reinigung ist durchgeführt. -/
  gereinigt : Bool
  /-- Z 4: die Räume reichen zur (auch nur teilweisen) Unterbringung nicht aus. -/
  raumReichtNicht : Wertung
  /-- Z 5: unterliegt dem raschen Verderben. -/
  verderblich : Wertung
  /-- Z 6: Tier oder Pflanze. -/
  tierOderPflanze : Wertung
  /-- Z 7: Schrott, Hadern oder sonstiges Altmaterial. -/
  altmaterial : Wertung
  /-- Z 8: pornographisches Material. -/
  pornographisch : Wertung
  /-- Abs 3a: Waffe im Sinne des § 1 WaffG. -/
  waffe : Wertung
  deriving DecidableEq, Repr

/-- **§ 274 Abs 3 Z 1 bis 8:** Fällt die Sache an diesem Ort unter eine Ziffer des Abs 3? Z 2 nur, solange nicht desinfiziert, Z 3 nur vor der Reinigung (Tatsachen). Z 4 nennt nur die ‚Räume des Versteigerungshauses‘ und zählt deshalb nur dort.
    * @key p274/abs3 -/
def abs3_274 (s : Sache274) (o : Ort274) : Wertung :=
  let raum := if o = .versteigerungshaus then s.raumReichtNicht else .nein
  s.gefaehrlich.oder ((s.ansteckend.und (Wertung.ofBool !s.desinfiziert)).oder
    ((s.verunreinigt.und (Wertung.ofBool !s.gereinigt)).oder (raum.oder
      (s.verderblich.oder (s.tierOderPflanze.oder (s.altmaterial.oder s.pornographisch))))))

/-- **§ 274 Abs 3 und 3a:** Ist die Sache von der Aufnahme zum Verkauf an diesem Ort (oder von der Versteigerung über Justiz-Auktion.at) ausgeschlossen? Auktionshalle und Versteigerungshaus: nach Abs 3 (`abs3_274`, `ausgeschlossen`, offen `offen`); Justiz-Auktion.at: nach Abs 3 ‚sowie‘ Abs 3a (Waffen). Für eine andere Plattform und die übrigen Orte sagen Abs 3 und 3a nichts.
    * @key p274/abs3
    * @key p274/abs3a -/
def ausschluss274 (s : Sache274) : Ort274 → Ausgang
  | .auktionshalle => ausschlussWenn (abs3_274 s .auktionshalle)
  | .versteigerungshaus => ausschlussWenn (abs3_274 s .versteigerungshaus)
  | .internet .justizAuktion => ausschlussWenn ((abs3_274 s (.internet .justizAuktion)).oder s.waffe)
  | _ => .nichtGeregelt

/-- Ein Ergebnis unter dem Vorbehalt des Ausschlusses nach § 274 Abs 3 und 3a: ausgeschlossen, dann `ausgeschlossen`; ist der Ausschluss offen, `offen`; sonst das Ergebnis.
    * Keine eigene Stelle; Baustein für § 274 Abs 2 Z 1 und 2. -/
def vorbehalt274 (s : Sache274) (o : Ort274) (x : Ausgang) : Ausgang :=
  match ausschluss274 s o with
  | .ausgeschlossen => .ausgeschlossen
  | .offen => .offen
  | _ => x

/-- **§ 274 Abs 2 Z 1:** Gehört der Gegenstand zu den Gegenständen der Z 1? Technische Geräte, Zeitschriften, Bücher und Musikinstrumente: `ja`; Bild- und Tonträger, wenn sie wertvoll sind (Wertung; anders als in § 259 Abs 1a gehört ‚wertvoll‘ hier zum Gegenstand); andere: `nein`.
    * @key p274/abs2/z1 -/
def z1Wertung274 : Gegenstand259 → Wertung
  | .bildTontraeger w => w
  | .anderer => .nein
  | _ => .ja

/-- **§ 274 Abs 2 Z 1 mit Abs 3 und 3a:** Ist der Gegenstand auf Justiz-Auktion.at zu versteigern? Gegenstände der Z 1 (`z1Wertung274`): ‚sind insbesondere … zu versteigern‘ (`besteht`); für andere sagt Z 1 nichts. Vorbehalten bleibt der Ausschluss nach Abs 3 und 3a (`vorbehalt274`).
    * @key p274/abs2/z1 -/
def z1_274 (g : Gegenstand259) (s : Sache274) : Ausgang :=
  vorbehalt274 s (.internet .justizAuktion) (folgeWenn (z1Wertung274 g))

/-- **§ 274 Abs 2 Z 2 mit Abs 3:** Kommt die Versteigerung an diesem Ort in Betracht? Bei Gegenständen von großem Wert, Kostbarkeiten und dergleichen (Wertung): im Versteigerungshaus oder im Internet (jede Plattform) `besteht`; für andere Orte und andere Gegenstände sagt Z 2 nichts (‚insbesondere‘). Vorbehalten bleibt der Ausschluss nach Abs 3 und 3a.
    * @key p274/abs2/z2 -/
def z2_274 (wertvoll : Wertung) (s : Sache274) (o : Ort274) : Ausgang :=
  vorbehalt274 s o (match o with
    | .versteigerungshaus => folgeWenn wertvoll
    | .internet _ => folgeWenn wertvoll
    | _ => .nichtGeregelt)

/-- **§ 274 Abs 2 Schlussteil Satz 1:** Ist (darf) ein Versteigerer zu bestellen? Über Justiz-Auktion.at ‚ist kein Versteigerer zu bestellen‘ (`ausgeschlossen`); auf einer anderen Plattform ‚kann‘ einer bestellt werden (`besteht`). Für die übrigen Orte sagt Satz 1 nichts.
    * @key p274/abs2/s1/satz1 -/
def versteigerer274 : Ort274 → Ausgang
  | .internet .justizAuktion => .ausgeschlossen
  | .internet .andere => .besteht
  | _ => .nichtGeregelt

/-- **§ 274 Abs 2 Schlussteil Satz 2 (Voraussetzung):** Ist zu erwarten, dass auf der anderen Plattform offenkundig unter Berücksichtigung der Kosten ein höherer Erlös erzielt werden kann? Liegt der erwartete Erlös weniger Kosten (Cent) dort nicht über dem auf Justiz-Auktion.at: `nein`; sonst die Wertung ‚offenkundig‘. -/
def hoehererErloes274 (erloesAndere kostenAndere erloesJustiz kostenJustiz : Nat) (offenkundig : Wertung) : Wertung :=
  if (erloesJustiz : Int) - kostenJustiz < (erloesAndere : Int) - kostenAndere then offenkundig else .nein

/-- **§ 274 Abs 2 Schlussteil Satz 2:** Darf die andere Plattform herangezogen werden? ‚nur dann …, wenn‘ der höhere Erlös offenkundig zu erwarten ist (`hoehererErloes274`, notwendige Bedingung): fehlt er, `ausgeschlossen`; liegt er vor, ‚nicht geregelt‘.
    * @key p274/abs2/s1/satz2 -/
def anderePlattform274 (erloesAndere kostenAndere erloesJustiz kostenJustiz : Nat) (offenkundig : Wertung) : Ausgang :=
  notwendigeBedingung (hoehererErloes274 erloesAndere kostenAndere erloesJustiz kostenJustiz offenkundig)

/-- **§ 274 Abs 2 Schlussteil Satz 3 (Voraussetzung):** Ist offenkundig, dass die Kosten der Überstellung, der Verkaufsverwahrung und der Versteigerung (Cent) den Erlös (Cent) übersteigen? Übersteigen sie ihn nicht: `nein`; sonst die Wertung ‚offenkundig‘. -/
def kostenUebersteigen274 (ueberstellung verwahrung versteigerung erloes : Nat) (offenkundig : Wertung) : Wertung :=
  if erloes < ueberstellung + verwahrung + versteigerung then offenkundig else .nein

/-- **§ 274 Abs 2 Schlussteil Satz 3:** Ist die Überstellung zur Versteigerung verboten? Bei offenkundig überwiegenden Kosten (`kostenUebersteigen274`) ‚dürfen die Gegenstände nicht … überstellt werden‘ (`ausgeschlossen`); sonst sagt Satz 3 nichts.
    * @key p274/abs2/s1/satz3 -/
def ueberstellung274 (ueberstellung verwahrung versteigerung erloes : Nat) (offenkundig : Wertung) : Ausgang :=
  ausschlussWenn (kostenUebersteigen274 ueberstellung verwahrung versteigerung erloes offenkundig)

/-- **§ 274 Abs 4:** Darf die Stelle die Übernahme zum Verkauf ablehnen? Die Auktionshalle und das Versteigerungshaus, das sich bereit erklärt hat (Tatsache), ‚nur …, wenn die Gegenstände nach Abs. 3 ausgeschlossen sind‘ (notwendige Bedingung über `abs3_274`: nicht ausgeschlossen `ausgeschlossen`, ausgeschlossen ‚nicht geregelt‘, offen `offen`). Abs 3a (Waffen) gilt nur für Justiz-Auktion.at und gibt keinen Grund zur Ablehnung. Für ein Versteigerungshaus ohne Erklärung und andere Orte sagt Abs 4 nichts.
    * @key p274/abs4 -/
def ablehnung274 (s : Sache274) (bereitErklaert : Bool) : Ort274 → Ausgang
  | .auktionshalle => notwendigeBedingung (abs3_274 s .auktionshalle)
  | .versteigerungshaus => if bereitErklaert then notwendigeBedingung (abs3_274 s .versteigerungshaus) else .nichtGeregelt
  | _ => .nichtGeregelt

/-- **§ 274 Abs 5 mit § 249b Abs 1:** Darf der, der vollzieht, den Versteigerer heranziehen? ‚nur solche …, die einer Versteigerung im Internet die Bestimmungen dieses Gesetzes zugrunde legen‘ (Tatsache, notwendige Bedingung): ohne sie `ausgeschlossen`, mit ihr ‚nicht geregelt‘; über `Fahrnis249.regel249b`.
    * @key p274/abs5 -/
def heranziehen274 (v : Vollzieher249b) (zugrundeGelegt : Bool) : Ausgang :=
  regel249b v (notwendigeBedingung (Wertung.ofBool zugrundeGelegt))

/-- **OGH RS0003696 und RS0003703 zu § 274 (je Sicht):** Ist die Versteigerung ungültig? Nach dem **Wortlaut** sagen §§ 274 ff nichts über die Gültigkeit (‚nicht geregelt‘). Nach der **Rechtsprechung** ist eine Versteigerung ohne Kundmachung (Tatsache) in der Auktionshalle ‚zwar gesetzwidrig, aber nicht ungültig‘ (`ausgeschlossen`); an anderen Orten ‚nur dann ungültig‘, wenn die Erzielung höherer Erlöse sabotiert wird (Wertung, RS0003696). Bei jeder Versteigerung, auch mit Kundmachung, ist die Aufhebung ‚nur‘ bei einem für den Käufer erkennbaren Mangel möglich (Wertung, RS0003703). Alles notwendige Bedingungen.
    * @key p274/abs1 -/
def ungueltigNach274 (s : Sicht5b) (o : Ort274) (kundgemacht : Bool) (sabotiert erkennbar : Wertung) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung =>
    if kundgemacht then notwendigeBedingung erkennbar
    else if o = .auktionshalle then .ausgeschlossen
    else notwendigeBedingung (sabotiert.und erkennbar)

/-- **OGH RS0003696 und RS0003703 zu § 274 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p274/abs1 -/
def ungueltig274 (o : Ort274) (kundgemacht : Bool) (sabotiert erkennbar : Wertung) : Ausgang :=
  beide5b (ungueltigNach274 .wortlaut o kundgemacht sabotiert erkennbar)
    (ungueltigNach274 .rechtsprechung o kundgemacht sabotiert erkennbar)

/-! ## Kostenvorschuss und Transportkosten (§§ 274a, 274b) -/

/-- Wofür der Kostenvorschuss verlangt wird (§ 274a Abs 1). -/
inductive Posten274a where
  /-- Die Überstellung (im Satz 2: der Transport). -/
  | ueberstellung
  /-- Die Verkaufsverwahrung. -/
  | verkaufsverwahrung
  /-- Die Einschaltung eines Versteigerers. -/
  | versteigerer
  deriving DecidableEq, Repr

/-- **§ 274a Abs 1 Satz 2 (Voraussetzung):** Liegen die Sachen nahe? Im selben Gerichtssprengel (Nummern) wie der Ort der Versteigerung oder der Verwahrung für das Internet, oder in einem anderen Sprengel, aber am selben Ort wie das Gericht (Tatsache). -/
def nahe274a (sprengelSachen sprengelZiel : Nat) (gleicherOrtWieGericht : Bool) : Bool :=
  sprengelSachen == sprengelZiel || gleicherOrtWieGericht

/-- **§ 274a Abs 1 mit § 249b Abs 1:** Hat der, der vollzieht, den betreibenden Gläubiger zum Kostenvorschuss für den Posten aufzufordern? Satz 1: für Überstellung, Verkaufsverwahrung und Versteigerer `besteht`. Satz 2: liegen die Sachen nahe (`nahe274a`), kann der Vorschuss für den Transport ‚nur dann verlangt werden, wenn mit der Einbringung der Kosten nicht gerechnet werden kann‘ (Wertung, notwendige Bedingung: sonst `ausgeschlossen`, erfüllt bleibt die Pflicht des Satzes 1, offen `offen`). Über `Fahrnis249.regel249b`.
    * @key p274a/abs1/satz1
    * @key p274a/abs1/satz2 -/
def vorschuss274a (v : Vollzieher249b) (p : Posten274a) (sprengelSachen sprengelZiel : Nat) (gleicherOrtWieGericht : Bool)
    (nichtEinbringlich : Wertung) : Ausgang :=
  regel249b v (match p with
    | .ueberstellung =>
      if nahe274a sprengelSachen sprengelZiel gleicherOrtWieGericht then
        match nichtEinbringlich with
        | .ja => .besteht
        | .nein => .ausgeschlossen
        | .offen => .offen
      else .besteht
    | _ => .besteht)

/-- Eine Frage des § 274a Abs 2. -/
inductive Frage274a where
  /-- Satz 1: Kann der Gläubiger Transportmittel und Arbeitskräfte bereitstellen? -/
  | bereitstellen
  /-- Satz 2: Hat er es dem Vollstreckungsorgan rechtzeitig bekanntzugeben? -/
  | bekanntgeben
  deriving DecidableEq, Repr

/-- **§ 274a Abs 2:** Bereitstellen ‚kann‘ der Gläubiger (`besteht`); stellt er bereit (Tatsache), ‚hat er‘ es rechtzeitig bekanntzugeben (`besteht`, Ordnungsvorschrift ohne Folge); stellt er nicht bereit, sagt Satz 2 nichts.
    * @key p274a/abs2/satz1
    * @key p274a/abs2/satz2 -/
def bereitstellung274a (bereitgestellt : Bool) : Frage274a → Ausgang
  | .bereitstellen => .besteht
  | .bekanntgeben => if bereitgestellt then .besteht else .nichtGeregelt

/-- **§ 274b Abs 1:** Hat die Partei die Kosten der Überstellung zum Ort der Versteigerung (einstweilen) zu tragen? Der betreibende Gläubiger: ‚einstweilen‘ (`besteht`); über die endgültige Tragung und andere Personen sagt Abs 1 nichts.
    * @key p274b/abs1 -/
def traeger274b : Partei253 → Ausgang
  | .glaeubiger => .besteht
  | _ => .nichtGeregelt

/-- Ob ein Vorschuss, der die Kosten nicht deckt, den Rest auf den Verkaufserlös verweist (§ 274b Abs 2; Wortlautfrage, keine Voreinstellung). -/
inductive Lesart274b where
  /-- Der Rest kommt aus dem Verkaufserlös (‚mangels‘ auch für den ungedeckten Teil). -/
  | restAusErloes
  /-- ‚mangels eines solchen‘ meint nur das Fehlen eines Vorschusses; zum Rest sagt Abs 2 nichts. -/
  | nurOhneVorschuss
  deriving DecidableEq, Repr

/-- Wie die Kosten der Überstellung berichtigt werden (Cent): aus dem Vorschuss, aus dem Verkaufserlös, und der Rest, über den Abs 2 nichts sagt. -/
structure Berichtigung274b where
  /-- Aus dem erlegten Kostenvorschuss. -/
  ausVorschuss : Nat
  /-- Aus dem Verkaufserlös. -/
  ausErloes : Nat
  /-- Rest ohne Regel in Abs 2. -/
  ungeregelt : Nat
  deriving DecidableEq, Repr

/-- **§ 274b Abs 2 (je Lesart):** Woraus sind die Kosten (Cent) zu berichtigen? Aus dem erlegten Vorschuss (Cent, `none`: keiner erlegt), höchstens den Kosten; ohne Vorschuss alles aus dem Verkaufserlös. Deckt der Vorschuss nicht alles: der Rest in `Lesart274b.restAusErloes` aus dem Erlös, in `Lesart274b.nurOhneVorschuss` ungeregelt. Ein Vorschuss von null Cent ist kein Vorschuss: `none`.
    * @key p274b/abs2 -/
def berichtigung274b (l : Lesart274b) (kosten : Nat) (vorschuss : Option Nat) : Option Berichtigung274b :=
  match vorschuss with
  | none => some ⟨0, kosten, 0⟩
  | some 0 => none
  | some v =>
    let a := min v kosten
    match l with
    | .restAusErloes => some ⟨a, kosten - a, 0⟩
    | .nurOhneVorschuss => some ⟨a, 0, kosten - a⟩

/-! ## Besichtigung und Überstellung (§§ 274c, 274d) -/

/-- **§ 274c Abs 1:** Ist den Verkaufsinteressenten die Besichtigung zu ermöglichen? Grundsätzlich `besteht`. Bei der Versteigerung im Internet ‚kann‘ sie entfallen: Hat das Vollstreckungsorgan sie entfallen lassen (Tatsache), ist sie keine Pflicht (`ausgeschlossen` heißt hier: keine Pflicht, kein Verbot); sonst `besteht`.
    * @key p274c/abs1/satz1
    * @key p274c/abs1/satz2 -/
def besichtigung274c (o : Ort274) (entfallenGelassen : Bool) : Ausgang :=
  match o with
  | .internet _ => if entfallenGelassen then .ausgeschlossen else .besteht
  | _ => .besteht

/-- **§ 274c Abs 2 Satz 1:** Ist die Überstellung so zeitgerecht, dass die Pfandstücke zur Besichtigung ausgestellt werden können? Überstellt nach dem ersten Tag der Besichtigung: `nein`; sonst die Wertung, ob sie ausgestellt werden können. Ob überhaupt eine Besichtigung stattfindet, sagt `besichtigung274c`; diese Funktion fragt nur nach dem Zeitpunkt.
    * @key p274c/abs2/satz1 -/
def zeitgerecht274c (ueberstellung besichtigung : KalenderTag) (ausstellbar : Wertung) : Wertung :=
  if besichtigung.val.toTag < ueberstellung.val.toTag then .nein else ausstellbar

/-- Eine Frage des § 274c Abs 2 Satz 2. -/
inductive Bekanntgabe274c where
  /-- Ist der Termin der Überstellung bekannt zu geben? -/
  | termin
  /-- Ist er zugleich mit dem Versteigerungstermin bekannt zu geben? -/
  | zugleich
  deriving DecidableEq, Repr

/-- **§ 274c Abs 2 Satz 2:** Den Parteien (betreibender Gläubiger, Verpflichteter) ist der Termin der Überstellung bekannt zu geben (`besteht`); ‚möglichst bei Bekanntgabe des Versteigerungstermins‘: zugleich, soweit das möglich ist (Wertung). Anderen Personen gegenüber sagt Satz 2 nichts.
    * @key p274c/abs2/satz2 -/
def bekanntgabe274c (p : Partei253) (zugleichMoeglich : Wertung) : Bekanntgabe274c → Ausgang
  | .termin => if p = .sonstiger then .nichtGeregelt else .besteht
  | .zugleich => if p = .sonstiger then .nichtGeregelt else folgeWenn zugleichMoeglich

/-- Wer zur Überstellung herangezogen wird (§ 274d Abs 1 Satz 2). -/
inductive Transport274d where
  /-- Ein Frachtführer. -/
  | frachtfuehrer
  /-- Ein Versteigerer. -/
  | versteigerer
  deriving DecidableEq, Repr

/-- Eine Handlung des Überstellungsverfahrens (§ 274d Abs 1 und 3). -/
inductive Handlung274d where
  /-- Die Pfandsachen zur Versteigerung überstellen. -/
  | ueberstellen
  /-- Sie dem Versteigerer übergeben. -/
  | anVersteigerer
  /-- Sie der Auktionshalle oder dem Versteigerungshaus übergeben (Abs 1 Satz 1, Abs 3 Satz 1). -/
  | anHalleOderHaus
  /-- Sie einem Frachtführer übergeben. -/
  | anFrachtfuehrer
  deriving DecidableEq, Repr

/-- **§ 274d Abs 1 und Abs 3 Satz 1 mit § 249b Abs 1:** Obliegt die Handlung dem, der vollzieht? Bei einer Versteigerung, zu der überstellt wird (nicht am Ort der Gegenstände): Ohne Heranziehung eines Frachtführers oder Versteigerers ist zu überstellen (`besteht`), dem Versteigerer zu übergeben nur auf einer Plattform, auf der einer zu bestellen ist (`versteigerer274`), der Auktionshalle oder dem Versteigerungshaus nur bei der Versteigerung dort; sonst und über die Übergabe an einen Frachtführer sagt § 274d nichts. Wird ein Frachtführer oder ein Versteigerer herangezogen (Tatsache), ‚obliegt … nur die Übergabe an diese‘ (`besteht`); die übrigen Handlungen sind keine Pflicht (`ausgeschlossen` heißt hier: keine Pflicht). Am Ort der Gegenstände und an anderen Orten sagt § 274d nichts. Über `Fahrnis249.regel249b`.
    * @key p274d/abs1/satz1
    * @key p274d/abs1/satz2
    * @key p274d/abs3/satz1 -/
def uebergabe274d (v : Vollzieher249b) (o : Ort274) (herangezogen : Option Transport274d) (h : Handlung274d) : Ausgang :=
  match o with
  | .ortDerGegenstaende => .nichtGeregelt
  | .anderer => .nichtGeregelt
  | _ =>
    regel249b v (match herangezogen, h with
      | none, .ueberstellen => .besteht
      | none, .anVersteigerer => if versteigerer274 o = .besteht then .besteht else .nichtGeregelt
      | none, .anHalleOderHaus => if o = .auktionshalle || o = .versteigerungshaus then .besteht else .nichtGeregelt
      | none, .anFrachtfuehrer => .nichtGeregelt
      | some .frachtfuehrer, .anFrachtfuehrer => .besteht
      | some .versteigerer, .anVersteigerer => .besteht
      | some _, _ => .ausgeschlossen)

/-- **§ 274d Abs 2 mit § 249b Abs 1:** Hat der, der vollzieht, die Auktionshalle um den Verkauf zu ersuchen? Sollen die Sachen in einer Auktionshalle verkauft werden, die nicht im Sprengel des Exekutionsgerichts liegt (Nummern): `besteht`; sonst sagt Abs 2 nichts. Über `Fahrnis249.regel249b`.
    * @key p274d/abs2 -/
def ersuchen274d (v : Vollzieher249b) (o : Ort274) (sprengelHalle exekutionsgericht : Nat) : Ausgang :=
  if o = .auktionshalle && sprengelHalle != exekutionsgericht then regel249b v .besteht else .nichtGeregelt

/-- Was dem Ersuchen nach § 274d Abs 2 angeschlossen wird. -/
inductive Beilage274d where
  /-- Der Exekutionsakt. -/
  | exekutionsakt
  /-- Das Pfändungsprotokoll. -/
  | pfaendungsprotokoll
  /-- Eine Abschrift des Pfändungsprotokolls. -/
  | abschrift
  deriving DecidableEq, Repr

/-- **§ 274d Abs 2:** Welche Beilagen fehlen dem Ersuchen? Der Exekutionsakt, wenn er fehlt; das Pfändungsprotokoll, wenn weder es ‚noch eine Abschrift davon‘ angeschlossen ist.
    * @key p274d/abs2 -/
def fehlend274d (beigelegt : List Beilage274d) : List Beilage274d :=
  (if beigelegt.contains .exekutionsakt then [] else [.exekutionsakt]) ++
  (if beigelegt.contains .pfaendungsprotokoll || beigelegt.contains .abschrift then [] else [.pfaendungsprotokoll])

/-- Eine Angabe im Verzeichnis nach § 274d Abs 3. -/
inductive Angabe274d where
  /-- Die Gegenstände mit den Postnummern des Pfändungsprotokolls. -/
  | gegenstaendeMitPostnummern
  /-- Die Parteien des Exekutionsverfahrens. -/
  | parteien
  /-- Eine andere Angabe. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 274d Abs 3 Satz 1:** Ist die Angabe im Verzeichnis anzuführen, das der Übergabe an die Auktionshalle oder das Versteigerungshaus anzuschließen ist? Gegenstände mit Postnummern und Parteien: `besteht`; andere Angaben und andere Orte: nichts.
    * @key p274d/abs3/satz1 -/
def verzeichnis274d (o : Ort274) (a : Angabe274d) : Ausgang :=
  if (o = .auktionshalle || o = .versteigerungshaus) && a != .andere then .besteht else .nichtGeregelt

/-! ## Übernahme (§ 274e) -/

/-- Was bei der Übernahme zu prüfen ist (§ 274e Abs 1). -/
inductive Pruefung274e where
  /-- Ob alle zur Übernahme bestimmten Sachen übergeben wurden. -/
  | vollstaendig
  /-- Ob sie Fehler, Mängel oder Beschädigungen aufweisen, die in die Augen fallen. -/
  | augenfaelligeMaengel
  /-- Etwas anderes (etwa verborgene Mängel). -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 274e Abs 1:** Hat die übernehmende Stelle das zu prüfen? Auktionshalle und Versteigerungshaus: Vollständigkeit und augenfällige Mängel `besteht`; anderes und andere Stellen: nichts.
    * @key p274e/abs1 -/
def pruefung274e (o : Ort274) (p : Pruefung274e) : Ausgang :=
  if (o = .auktionshalle || o = .versteigerungshaus) && p != .anderes then .besteht else .nichtGeregelt

/-- **§ 274e Abs 2:** Hat die Stelle dem Exekutionsgericht unverzüglich mitzuteilen und die nötigen Schritte zur Erhebung des Schadens und des Schädigers einzuleiten? Auktionshalle und Versteigerungshaus, wenn Gegenstände fehlen oder sich Fehler, Mängel oder Beschädigungen zeigen (Tatsachen): beides `besteht`; sonst sagt Abs 2 nichts. Auch § 274f Satz 2 verweist hierher.
    * @key p274e/abs2 -/
def schritt274e (o : Ort274) (fehlen maengel : Bool) : Ausgang :=
  if (o = .auktionshalle || o = .versteigerungshaus) && (fehlen || maengel) then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- Eine Sache ohne Merkmal des Abs 3 und ohne Waffe. -/
def musterSache274 : Sache274 :=
  ⟨.nein, .nein, false, .nein, false, .nein, .nein, .nein, .nein, .nein, .nein⟩

/-- Eine Sache, die nur Waffe ist. -/
def musterWaffe274 : Sache274 := { musterSache274 with waffe := .ja }

/-- **§ 274 Abs 1 und 2 Satz 1 und 2 (Beispiele):** Die vier Orte des Abs 1 sind möglich, über andere sagt Abs 1 nichts. Der Gerichtsvollzieher bestimmt den Ort; ein Gerichtsbediensteter ohne Wertungen: `offen`. Erlös und Kosten sind zu berücksichtigen. -/
theorem ort274_beispiele :
    ort274 (.internet .justizAuktion) = .besteht ∧ ort274 (.internet .andere) = .besteht ∧
    ort274 .versteigerungshaus = .besteht ∧ ort274 .auktionshalle = .besteht ∧
    ort274 .ortDerGegenstaende = .besteht ∧ ort274 .anderer = .nichtGeregelt ∧
    bestimmung274 (.organ .gerichtsvollzieher .nein .nein) = .besteht ∧
    bestimmung274 (.organ .andererGerichtsbediensteter .offen .ja) = .offen ∧
    bestimmung274 (.verwalter .nein) = .besteht ∧ bestimmung274 (.verwalter .ja) = .nichtGeregelt ∧
    gesichtspunkt274 .erloes = .besteht ∧ gesichtspunkt274 .kosten = .besteht ∧
    gesichtspunkt274 .anderer = .nichtGeregelt := by decide

/-- **§ 274 Abs 2 Satz 1 (Sichten), Spannung (LG Krems an der Donau RKR0000154):** Antrag einer Partei auf einen Ort: nach dem Wortlaut nichts, nach der Rechtsprechung ausgeschlossen (zusammen `offen`). Vollzugsbeschwerde gegen die Bestimmung: in beiden Sichten möglich, wenn sich die Partei beschwert erachtet; sonst nichts. -/
theorem einfluss274_beispiele :
    einflussNach274 .wortlaut true .antrag = .nichtGeregelt ∧
    einflussNach274 .rechtsprechung true .antrag = .ausgeschlossen ∧
    einfluss274 true .antrag = .offen ∧
    einfluss274 true .vollzugsbeschwerde = .besteht ∧
    einfluss274 false .vollzugsbeschwerde = .nichtGeregelt := by decide

/-- **§ 274 Abs 2 Satz 1 mit § 68 (für alle Sichten):** Die Vollzugsbeschwerde gegen die Bestimmung des Orts rechnet genau wie die Beschwerde gegen eine Amtshandlung des Vollstreckungsorgans (`Rekurs65.vollzugsbeschwerde68`), und der eigene Antrag ist nach der Rechtsprechung ausgeschlossen. -/
theorem einfluss274_wie_68 (s : Sicht5b) (b : Bool) (w : Wertung) :
    einflussNach274 s b .vollzugsbeschwerde = Rekurs65.vollzugsbeschwerde68 s .amtshandlungOrgan b w := by
  cases s <;> cases b <;> cases w <;> decide

/-- **§ 274 Abs 3 und 3a (Beispiele):** Eine gefährliche Sache ist von Halle, Haus und Justiz-Auktion.at ausgeschlossen, nicht von einer anderen Plattform. Aus einer Wohnung mit ansteckender Krankheit: vor der Desinfektion ausgeschlossen, danach nicht; verunreinigt: vor der Reinigung ausgeschlossen. Ein offenes Merkmal: `offen`. -/
theorem ausschluss274_beispiele :
    ausschluss274 { musterSache274 with gefaehrlich := .ja } .auktionshalle = .ausgeschlossen ∧
    ausschluss274 { musterSache274 with gefaehrlich := .ja } (.internet .justizAuktion) = .ausgeschlossen ∧
    ausschluss274 { musterSache274 with gefaehrlich := .ja } (.internet .andere) = .nichtGeregelt ∧
    ausschluss274 { musterSache274 with gefaehrlich := .ja } .ortDerGegenstaende = .nichtGeregelt ∧
    ausschluss274 { musterSache274 with ansteckend := .ja } .versteigerungshaus = .ausgeschlossen ∧
    ausschluss274 { musterSache274 with ansteckend := .ja, desinfiziert := true } .versteigerungshaus = .nichtGeregelt ∧
    ausschluss274 { musterSache274 with verunreinigt := .ja } .auktionshalle = .ausgeschlossen ∧
    ausschluss274 { musterSache274 with verunreinigt := .ja, gereinigt := true } .auktionshalle = .nichtGeregelt ∧
    ausschluss274 { musterSache274 with raumReichtNicht := .ja } .versteigerungshaus = .ausgeschlossen ∧
    ausschluss274 { musterSache274 with raumReichtNicht := .ja } .auktionshalle = .nichtGeregelt ∧
    ausschluss274 { musterSache274 with raumReichtNicht := .ja } (.internet .justizAuktion) = .nichtGeregelt ∧
    ausschluss274 { musterSache274 with verderblich := .ja } .auktionshalle = .ausgeschlossen ∧
    ausschluss274 { musterSache274 with tierOderPflanze := .ja } .auktionshalle = .ausgeschlossen ∧
    ausschluss274 { musterSache274 with altmaterial := .ja } .auktionshalle = .ausgeschlossen ∧
    ausschluss274 { musterSache274 with pornographisch := .ja } (.internet .justizAuktion) = .ausgeschlossen ∧
    ausschluss274 { musterSache274 with tierOderPflanze := .offen } .auktionshalle = .offen ∧
    ausschluss274 musterSache274 .auktionshalle = .nichtGeregelt := by decide

/-- **§ 274 Abs 3a (für alle Sachen, die nur Waffe sein können):** Ist eine Sache unter keiner Ziffer des Abs 3, schließt die Waffeneigenschaft nur Justiz-Auktion.at aus, nie Auktionshalle oder Versteigerungshaus. -/
theorem waffe274_nur_plattform (s : Sache274)
    (h : abs3_274 s (.internet .justizAuktion) = .nein ∧ abs3_274 s .auktionshalle = .nein ∧ abs3_274 s .versteigerungshaus = .nein)
    (hw : s.waffe = .ja) :
    ausschluss274 s (.internet .justizAuktion) = .ausgeschlossen ∧
    ausschluss274 s .auktionshalle = .nichtGeregelt ∧ ausschluss274 s .versteigerungshaus = .nichtGeregelt := by
  simp [ausschluss274, h.1, h.2.1, h.2.2, hw, Wertung.oder, ausschlussWenn]

/-- **§ 274 Abs 3 mit § 259 Abs 3 Satz 4 (für alle Sachen und Eingaben):** Ist die Sache nach Abs 3 von der Auktionshalle ausgeschlossen, ist auch die Verwahrung in der Auktionshalle nach `Verwahrung258.art259` ausgeschlossen, wenn dessen Eingabe zum Ausschluss `abs3_274` für die Auktionshalle ist. -/
theorem ausschluss274_wie_259 (s : Sache274) (e : Wertung) (leiter : Bool) (h : ausschluss274 s .auktionshalle = .ausgeschlossen) :
    Verwahrung258.art259 e (abs3_274 s .auktionshalle) leiter .auktionshalle = .ausgeschlossen := by
  simp only [ausschluss274] at h
  cases hw : abs3_274 s .auktionshalle <;> simp_all [ausschlussWenn, Verwahrung258.art259]

/-- **§ 274 Abs 4 (Beispiele):** Ohne Merkmal des Abs 3 darf weder die Halle noch das bereite Haus ablehnen; mit Merkmal ‚nicht geregelt‘; offen `offen`. Die Waffe ist kein Grund zur Ablehnung, zu kleine Räume nur im Versteigerungshaus. Ein Haus ohne Erklärung und andere Orte: nichts. -/
theorem ablehnung274_beispiele :
    ablehnung274 musterSache274 true .auktionshalle = .ausgeschlossen ∧
    ablehnung274 musterSache274 true .versteigerungshaus = .ausgeschlossen ∧
    ablehnung274 musterSache274 false .versteigerungshaus = .nichtGeregelt ∧
    ablehnung274 { musterSache274 with verderblich := .ja } true .auktionshalle = .nichtGeregelt ∧
    ablehnung274 { musterSache274 with verderblich := .offen } false .auktionshalle = .offen ∧
    ablehnung274 musterWaffe274 true .auktionshalle = .ausgeschlossen ∧
    ablehnung274 { musterSache274 with raumReichtNicht := .ja } true .versteigerungshaus = .nichtGeregelt ∧
    ablehnung274 { musterSache274 with raumReichtNicht := .ja } true .auktionshalle = .ausgeschlossen ∧
    ablehnung274 musterSache274 true (.internet .justizAuktion) = .nichtGeregelt := by decide

/-- **§ 274 Abs 2 Z 1 und 2 (Beispiele):** Ein Buch und ein wertvoller Tonträger sind auf Justiz-Auktion.at zu versteigern, ein nicht wertvoller Tonträger und ein anderer Gegenstand nicht nach Z 1; ein gefährliches Gerät ist ausgeschlossen, eine Waffe auch; ein offenes Merkmal `offen`. Kostbarkeiten kommen im Haus und im Internet in Betracht, nicht nach Z 2 in der Halle; ist das Merkmal offen, `offen`. -/
theorem z12_274_beispiele :
    z1_274 .buch musterSache274 = .besteht ∧
    z1_274 (.bildTontraeger .ja) musterSache274 = .besteht ∧
    z1_274 (.bildTontraeger .nein) musterSache274 = .nichtGeregelt ∧
    z1_274 (.bildTontraeger .offen) musterSache274 = .offen ∧
    z1_274 .anderer musterSache274 = .nichtGeregelt ∧
    z1_274 .technischesGeraet { musterSache274 with gefaehrlich := .ja } = .ausgeschlossen ∧
    z1_274 .technischesGeraet musterWaffe274 = .ausgeschlossen ∧
    z1_274 .musikinstrument { musterSache274 with altmaterial := .offen } = .offen ∧
    z2_274 .ja musterSache274 .versteigerungshaus = .besteht ∧
    z2_274 .ja musterSache274 (.internet .andere) = .besteht ∧
    z2_274 .ja musterSache274 .auktionshalle = .nichtGeregelt ∧
    z2_274 .nein musterSache274 .versteigerungshaus = .nichtGeregelt ∧
    z2_274 .offen musterSache274 .versteigerungshaus = .offen ∧
    z2_274 .ja { musterSache274 with verderblich := .ja } .versteigerungshaus = .ausgeschlossen ∧
    z2_274 .ja musterWaffe274 (.internet .andere) = .besteht := by decide

/-- **§ 274 Abs 2 Z 1 mit § 259 Abs 1a (für alle Gegenstände, Sachen und Wertungen):** Was Z 1 für Justiz-Auktion.at vorsieht, eignet sich in der Lesart der Beispiele (`Verwahrung258.Lesart259.beispieleGenuegen`) auch zum gerichtlichen Erlag. -/
theorem z1_274_erlag259 (g : Gegenstand259) (s : Sache274) (k : Wertung) (h : z1_274 g s = .besteht) :
    Verwahrung258.erlag259 .beispieleGenuegen k g = .besteht := by
  have hx : folgeWenn (z1Wertung274 g) = .besteht := by
    unfold z1_274 vorbehalt274 at h
    split at h <;> simp_all
  cases g with
  | bildTontraeger w => cases w <;> cases k <;> simp_all [z1Wertung274, folgeWenn] <;> decide
  | anderer => simp [z1Wertung274, folgeWenn] at hx
  | _ => rfl

/-- **§ 274 Abs 2 Schlussteil Satz 1 und Abs 5 (Beispiele):** Kein Versteigerer bei Justiz-Auktion.at, einer kann auf einer anderen Plattform bestellt werden; an anderen Orten nichts. Nur Versteigerer, die das Gesetz zugrunde legen. -/
theorem versteigerer274_beispiele :
    versteigerer274 (.internet .justizAuktion) = .ausgeschlossen ∧
    versteigerer274 (.internet .andere) = .besteht ∧ versteigerer274 .versteigerungshaus = .nichtGeregelt ∧
    heranziehen274 (.organ .gerichtsvollzieher .nein .nein) false = .ausgeschlossen ∧
    heranziehen274 (.organ .gerichtsvollzieher .nein .nein) true = .nichtGeregelt ∧
    heranziehen274 (.verwalter .nein) false = .ausgeschlossen := by decide

/-- **§ 274 Abs 2 Schlussteil Satz 2 (Grenze):** Justiz-Auktion.at: 1 000 Euro Erlös, 100 Euro Kosten. Andere Plattform mit 1 100 Euro Erlös und 200 Euro Kosten (gleicher Nettoerlös): ausgeschlossen, auch wenn offenkundig. Ein Cent mehr: offenkundig ‚nicht geregelt‘, nicht offenkundig ausgeschlossen, offen `offen`. -/
theorem anderePlattform274_grenze :
    anderePlattform274 110000 20000 100000 10000 .ja = .ausgeschlossen ∧
    anderePlattform274 110001 20000 100000 10000 .ja = .nichtGeregelt ∧
    anderePlattform274 110001 20000 100000 10000 .nein = .ausgeschlossen ∧
    anderePlattform274 110001 20000 100000 10000 .offen = .offen ∧
    anderePlattform274 5000 20000 100000 10000 .ja = .ausgeschlossen := by decide

/-- **§ 274 Abs 2 Schlussteil Satz 3 (Grenze):** Kosten von 30, 20 und 50 Euro bei einem Erlös von 100 Euro: nicht verboten; bei 99,99 Euro und offenkundig: verboten, nicht offenkundig nichts, offen `offen`. -/
theorem ueberstellung274_grenze :
    ueberstellung274 3000 2000 5000 10000 .ja = .nichtGeregelt ∧
    ueberstellung274 3000 2000 5000 9999 .ja = .ausgeschlossen ∧
    ueberstellung274 3000 2000 5000 9999 .nein = .nichtGeregelt ∧
    ueberstellung274 3000 2000 5000 9999 .offen = .offen := by decide

/-- **§ 274 Abs 2 mit § 250 Abs 2 (für alle Beträge):** Verbietet § 274 die Überstellung, weil die Kosten offenkundig den Erlös übersteigen, so hat das Vollstreckungsorgan bei einem Gegenstand geringen Werts nach § 250 Abs 2 auch von der Pfändung abzusehen (mit denselben Kosten und dem Erlös als Ertrag). -/
theorem ueberstellung274_250 (a b c e : Nat) (h : ueberstellung274 a b c e .ja = .ausgeschlossen) :
    Unpfaendbar250.nichtZuPfaenden250 .ja e (a + b + c) = .besteht := by
  unfold ueberstellung274 kostenUebersteigen274 at h
  by_cases hk : e < a + b + c
  · simp [Unpfaendbar250.nichtZuPfaenden250, AbgEO.Einstellung.ertragNichtUeberKosten, Wertung.und, Wertung.ofBool, folgeWenn,
      Nat.le_of_lt hk]
  · simp [hk, ausschlussWenn] at h

/-- **§ 274 Abs 2 mit § 250 Abs 2 (für alle Beträge, Grenzfall):** Sind die Kosten gleich dem Erlös, verbietet § 274 die Überstellung nicht (‚übersteigen‘), § 250 Abs 2 verlangt bei geringem Wert schon das Absehen von der Pfändung (‚einen die Kosten übersteigenden Ertrag nicht ergeben‘). -/
theorem ueberstellung274_gleich_250 (a b c : Nat) (w : Wertung) :
    ueberstellung274 a b c (a + b + c) w = .nichtGeregelt ∧
    Unpfaendbar250.nichtZuPfaenden250 .ja (a + b + c) (a + b + c) = .besteht := by
  simp [ueberstellung274, kostenUebersteigen274, ausschlussWenn, Unpfaendbar250.nichtZuPfaenden250,
    AbgEO.Einstellung.ertragNichtUeberKosten, Wertung.und, Wertung.ofBool, folgeWenn]

/-- **OGH RS0003696, RS0003703 (Sichten), Spannung:** Ohne Kundmachung in der Auktionshalle: nach der Rechtsprechung nicht ungültig, nach dem Wortlaut nichts (zusammen `offen`). Am Ort der Gegenstände ohne Sabotage: nicht ungültig; mit Sabotage und erkennbarem Mangel: nichts weiter. Mit Kundmachung: ohne erkennbaren Mangel nach der Rechtsprechung nicht ungültig, mit ihm nichts weiter. -/
theorem ungueltig274_beispiele :
    ungueltigNach274 .rechtsprechung .auktionshalle false .ja .ja = .ausgeschlossen ∧
    ungueltig274 .auktionshalle false .ja .ja = .offen ∧
    ungueltigNach274 .rechtsprechung .ortDerGegenstaende false .nein .ja = .ausgeschlossen ∧
    ungueltigNach274 .rechtsprechung .ortDerGegenstaende false .ja .nein = .ausgeschlossen ∧
    ungueltig274 .ortDerGegenstaende false .ja .ja = .nichtGeregelt ∧
    ungueltigNach274 .rechtsprechung .ortDerGegenstaende false .offen .ja = .offen ∧
    ungueltigNach274 .rechtsprechung .auktionshalle true .nein .nein = .ausgeschlossen ∧
    ungueltigNach274 .rechtsprechung .ortDerGegenstaende true .nein .nein = .ausgeschlossen ∧
    ungueltigNach274 .rechtsprechung .ortDerGegenstaende true .nein .offen = .offen ∧
    ungueltig274 .auktionshalle true .nein .ja = .nichtGeregelt := by decide

/-- **§ 274a Abs 1 (Beispiele):** Vorschuss für die Verwahrung immer; für den Transport bei Sachen im selben Sprengel nur bei fraglicher Einbringung, in einem anderen Sprengel immer, im anderen Sprengel am Ort des Gerichts wieder nur bei fraglicher Einbringung; offen `offen`. Der Verwalter, für den das Gesetz anderes bestimmt: nichts. -/
theorem vorschuss274a_beispiele :
    vorschuss274a (.organ .gerichtsvollzieher .nein .nein) .verkaufsverwahrung 1 1 false .nein = .besteht ∧
    vorschuss274a (.organ .gerichtsvollzieher .nein .nein) .ueberstellung 1 1 false .nein = .ausgeschlossen ∧
    vorschuss274a (.organ .gerichtsvollzieher .nein .nein) .ueberstellung 1 1 false .ja = .besteht ∧
    vorschuss274a (.organ .gerichtsvollzieher .nein .nein) .ueberstellung 1 1 false .offen = .offen ∧
    vorschuss274a (.organ .gerichtsvollzieher .nein .nein) .ueberstellung 1 2 false .nein = .besteht ∧
    vorschuss274a (.organ .gerichtsvollzieher .nein .nein) .ueberstellung 1 2 true .nein = .ausgeschlossen ∧
    vorschuss274a (.organ .gerichtsvollzieher .nein .nein) .versteigerer 1 1 false .nein = .besteht ∧
    vorschuss274a (.verwalter .ja) .ueberstellung 1 2 false .nein = .nichtGeregelt := by decide

/-- **§ 274a Abs 2 und § 274b Abs 1 (Beispiele):** Bereitstellen kann der Gläubiger; bekanntzugeben nur, wenn er bereitstellt. Die Transportkosten trägt einstweilen der Gläubiger. -/
theorem bereitstellung274a_beispiele :
    bereitstellung274a false .bereitstellen = .besteht ∧ bereitstellung274a true .bekanntgeben = .besteht ∧
    bereitstellung274a false .bekanntgeben = .nichtGeregelt ∧
    traeger274b .glaeubiger = .besteht ∧ traeger274b .verpflichteter = .nichtGeregelt := by decide

/-- **§ 274b Abs 2 (Lesarten):** 100 Euro Kosten. Ohne Vorschuss alles aus dem Erlös; Vorschuss 150 Euro: 100 aus dem Vorschuss; Vorschuss 60 Euro: 40 aus dem Erlös oder ungeregelt; Vorschuss von null: unmöglich. -/
theorem berichtigung274b_lesarten :
    berichtigung274b .restAusErloes 10000 none = some ⟨0, 10000, 0⟩ ∧
    berichtigung274b .nurOhneVorschuss 10000 none = some ⟨0, 10000, 0⟩ ∧
    berichtigung274b .restAusErloes 10000 (some 15000) = some ⟨10000, 0, 0⟩ ∧
    berichtigung274b .restAusErloes 10000 (some 6000) = some ⟨6000, 4000, 0⟩ ∧
    berichtigung274b .nurOhneVorschuss 10000 (some 6000) = some ⟨6000, 0, 4000⟩ ∧
    berichtigung274b .restAusErloes 10000 (some 0) = none := by decide

/-- **§ 274b Abs 2 (für alle Lesarten und Beträge):** Vorschuss, Erlös und ungeregelter Rest ergeben genau die Kosten; aus dem Vorschuss kommt nie mehr als erlegt. -/
theorem berichtigung274b_summe (l : Lesart274b) (kosten : Nat) (vorschuss : Option Nat) (b : Berichtigung274b)
    (h : berichtigung274b l kosten vorschuss = some b) :
    b.ausVorschuss + b.ausErloes + b.ungeregelt = kosten ∧ (∀ v, vorschuss = some v → b.ausVorschuss ≤ v) := by
  unfold berichtigung274b at h
  rcases vorschuss with _ | _ | v
  · simp at h; subst h; simp
  · simp at h
  · cases l <;> simp at h <;> subst h <;> refine ⟨by simp; omega, ?_⟩ <;> intro w hw <;> simp at hw <;> subst hw <;>
      exact Nat.min_le_left _ _

/-- **§ 274c (Beispiele):** Besichtigung grundsätzlich zu ermöglichen; im Internet keine Pflicht, wenn entfallen gelassen. Überstellt am 9. 12. für eine Besichtigung ab 9. 12.: die Wertung entscheidet; am 10. 12.: zu spät. Den Parteien ist der Termin bekanntzugeben, zugleich soweit möglich; Dritten gegenüber nichts. -/
theorem besichtigung274c_beispiele :
    besichtigung274c .auktionshalle true = .besteht ∧
    besichtigung274c (.internet .justizAuktion) true = .ausgeschlossen ∧
    besichtigung274c (.internet .justizAuktion) false = .besteht ∧
    zeitgerecht274c (kt 2026 12 9) (kt 2026 12 9) .ja = .ja ∧
    zeitgerecht274c (kt 2026 12 9) (kt 2026 12 9) .offen = .offen ∧
    zeitgerecht274c (kt 2026 12 10) (kt 2026 12 9) .ja = .nein ∧
    bekanntgabe274c .verpflichteter .nein .termin = .besteht ∧
    bekanntgabe274c .glaeubiger .ja .zugleich = .besteht ∧
    bekanntgabe274c .glaeubiger .nein .zugleich = .nichtGeregelt ∧
    bekanntgabe274c .sonstiger .ja .termin = .nichtGeregelt := by decide

/-- **§ 274d Abs 1 und 3 (Beispiele):** Ohne Frachtführer: überstellen und an Halle oder Haus übergeben, an einen Versteigerer nur auf einer anderen Plattform, nie an Halle oder Haus bei der Internet-Versteigerung. Mit Frachtführer: nur die Übergabe an ihn; mit Versteigerer: nur an ihn. Am Ort der Gegenstände: nichts. -/
theorem uebergabe274d_beispiele :
    uebergabe274d (.organ .gerichtsvollzieher .nein .nein) .auktionshalle none .ueberstellen = .besteht ∧
    uebergabe274d (.organ .gerichtsvollzieher .nein .nein) .auktionshalle none .anHalleOderHaus = .besteht ∧
    uebergabe274d (.organ .gerichtsvollzieher .nein .nein) .auktionshalle none .anFrachtfuehrer = .nichtGeregelt ∧
    uebergabe274d (.organ .gerichtsvollzieher .nein .nein) .auktionshalle none .anVersteigerer = .nichtGeregelt ∧
    uebergabe274d (.organ .gerichtsvollzieher .nein .nein) (.internet .justizAuktion) none .anVersteigerer = .nichtGeregelt ∧
    uebergabe274d (.organ .gerichtsvollzieher .nein .nein) (.internet .andere) none .anVersteigerer = .besteht ∧
    uebergabe274d (.organ .gerichtsvollzieher .nein .nein) (.internet .andere) none .anHalleOderHaus = .nichtGeregelt ∧
    uebergabe274d (.organ .gerichtsvollzieher .nein .nein) (.internet .justizAuktion) none .ueberstellen = .besteht ∧
    uebergabe274d (.organ .gerichtsvollzieher .nein .nein) .versteigerungshaus none .anHalleOderHaus = .besteht ∧
    uebergabe274d (.organ .gerichtsvollzieher .nein .nein) .versteigerungshaus (some .frachtfuehrer) .anFrachtfuehrer = .besteht ∧
    uebergabe274d (.organ .gerichtsvollzieher .nein .nein) .versteigerungshaus (some .frachtfuehrer) .ueberstellen = .ausgeschlossen ∧
    uebergabe274d (.organ .gerichtsvollzieher .nein .nein) (.internet .andere) (some .versteigerer) .anVersteigerer = .besteht ∧
    uebergabe274d (.organ .gerichtsvollzieher .nein .nein) (.internet .andere) (some .versteigerer) .anFrachtfuehrer = .ausgeschlossen ∧
    uebergabe274d (.organ .gerichtsvollzieher .nein .nein) .ortDerGegenstaende none .ueberstellen = .nichtGeregelt ∧
    uebergabe274d (.organ .gerichtsvollzieher .nein .nein) .anderer none .ueberstellen = .nichtGeregelt := by decide

/-- **§ 274d Abs 1 Satz 2 (für alle Vollzieher und Orte, zu denen überstellt wird):** Wird ein Frachtführer herangezogen, rechnet die Übergabe an ihn wie die Pflicht des Vollstreckungsorgans, und die Überstellung ist keine Pflicht (‚nur die Übergabe‘). -/
theorem uebergabe274d_nur (v : Vollzieher249b) (o : Ort274) (ho : o ≠ .ortDerGegenstaende ∧ o ≠ .anderer) :
    uebergabe274d v o (some .frachtfuehrer) .anFrachtfuehrer = regel249b v .besteht ∧
    uebergabe274d v o (some .frachtfuehrer) .ueberstellen = regel249b v .ausgeschlossen := by
  cases o <;> simp_all [uebergabe274d]

/-- **§ 274d Abs 2 und 3 (Beispiele):** Auktionshalle in einem anderen Sprengel: ersuchen; im eigenen Sprengel oder Versteigerungshaus: nichts. Fehlt der Akt, fehlt er; eine Abschrift ersetzt das Protokoll. Das Verzeichnis nennt Gegenstände mit Postnummern und Parteien. -/
theorem ersuchen274d_beispiele :
    ersuchen274d (.organ .gerichtsvollzieher .nein .nein) .auktionshalle 2 1 = .besteht ∧
    ersuchen274d (.organ .gerichtsvollzieher .nein .nein) .auktionshalle 1 1 = .nichtGeregelt ∧
    ersuchen274d (.organ .gerichtsvollzieher .nein .nein) .versteigerungshaus 2 1 = .nichtGeregelt ∧
    fehlend274d [.exekutionsakt, .abschrift] = [] ∧
    fehlend274d [.pfaendungsprotokoll] = [.exekutionsakt] ∧
    fehlend274d [.abschrift] = [.exekutionsakt] ∧
    fehlend274d [] = [.exekutionsakt, .pfaendungsprotokoll] ∧
    verzeichnis274d .auktionshalle .parteien = .besteht ∧
    verzeichnis274d .versteigerungshaus .gegenstaendeMitPostnummern = .besteht ∧
    verzeichnis274d .auktionshalle .andere = .nichtGeregelt ∧
    verzeichnis274d (.internet .justizAuktion) .parteien = .nichtGeregelt := by decide

/-- **§ 274e (Beispiele):** Halle und Haus prüfen Vollständigkeit und augenfällige Mängel; bei Fehlen oder Mangel melden sie und erheben; ohne beides nichts; an anderen Orten nichts. -/
theorem pruefung274e_beispiele :
    pruefung274e .auktionshalle .vollstaendig = .besteht ∧
    pruefung274e .versteigerungshaus .augenfaelligeMaengel = .besteht ∧
    pruefung274e .auktionshalle .anderes = .nichtGeregelt ∧
    pruefung274e .ortDerGegenstaende .vollstaendig = .nichtGeregelt ∧
    schritt274e .auktionshalle true false = .besteht ∧ schritt274e .versteigerungshaus false true = .besteht ∧
    schritt274e .auktionshalle false false = .nichtGeregelt ∧
    schritt274e (.internet .justizAuktion) true true = .nichtGeregelt := by decide

end AustrianLawLean.EO.Versteigerungsort274
