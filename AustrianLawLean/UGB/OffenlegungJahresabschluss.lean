import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.RechnungslegungBausteine
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.UGB.RechnungslegungFristen
import AustrianLawLean.UGB.AbschlusspruefungPflichtBestellung
import AustrianLawLean.UGB.JahresabschlussPandemie

/-!
# Offenlegung des Jahresabschlusses beim Firmenbuch (§§ 277, 278 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 277 (`NOR40275593`), § 278 (`NOR40214165`).

Vierter Abschnitt, Zweiter Titel. Modelliert sind die Neunmonatsfrist des § 277 Abs 1 (für Bilanzstichtage der Pandemiezeit mit der längeren Frist aus `UGB.JahresabschlussPandemie`) mit den Fristregeln je Unterlage, die Pflicht und ihr Ende, die Einheit der Angaben, die Erklärung der gesetzlichen Vertreter, die Form der Einreichung und die Erleichterungen
der kleinen Gesellschaft mit beschränkter Haftung nach § 278. Wiederverwendet sind `RechnungslegungFristen.rechtzeitigBis`, `Rechnungslegung.Klasse` und `AbschlusspruefungPflichtBestellung.abschlussPruefungspflicht`; keine eigene Rückrechnung.
Die Zwangsstrafen nach § 283 und die lauterkeitsrechtlichen Folgen (UWG) sind nicht Gegenstand dieses Moduls.

Zitate:
* **§ 277 UGB:**
  * § 277 Abs 1 Satz 1: „Die gesetzlichen Vertreter von Kapitalgesellschaften, die den entsprechenden gesetzlichen Aufstellungspflichten unterliegen, haben spätestens neun Monate nach dem Abschlussstichtag beim Firmenbuchgericht des Sitzes der Kapitalgesellschaft einzureichen:“
  * § 277 Abs 1 Z 1: „den Jahresabschluss und den Lagebericht;“
  * § 277 Abs 1 Z 2: „den Bestätigungsvermerk, der sich auf die in Z 1 genannten Unterlagen bezieht, und gegebenenfalls den Zusicherungsvermerk;“
  * § 277 Abs 1 Z 3: „den Corporate Governance-Bericht;“
  * § 277 Abs 1 Z 4: „den Bericht über Zahlungen an staatliche Stellen;“
  * § 277 Abs 1 Z 5: „den Bericht des Aufsichtsrats;“
  * § 277 Abs 1 Z 6: „den Beschluss über die Verwendung des Ergebnisses und“
  * § 277 Abs 1 Z 7: „die sich aus anderen gesetzlichen Bestimmungen ergebenden Berichte, die zeitgleich vorzulegen sind.“
  * § 277 Abs 1 Schlussteil Satz 1: „Werden zur Wahrung dieser Frist nur die in Z 1, 3 und 4 genannten Unterlagen eingereicht, so sind der Bericht des Aufsichtsrats nach seinem Vorliegen, der Beschluss nach der Beschlussfassung und die Vermerke nach ihrer Erteilung unverzüglich einzureichen.“
  * § 277 Abs 1 Schlussteil Satz 2: „Wird der Jahresabschluss bei nachträglicher Prüfung oder Feststellung geändert, so ist auch diese Änderung einzureichen.“
  * § 277 Abs 3: „In der Offenlegung und der Veröffentlichung können alle Posten in vollen 1 000 Euro angegeben werden, nach Maßgabe der Wesentlichkeit (§ 189a Z 10) auch in größeren Einheiten.“
  * § 277 Abs 4 Satz 1: „Die gesetzlichen Vertreter von Kapitalgesellschaften haben spätestens mit den Einreichungen gemäß Abs. 1 zu erklären,“
  * § 277 Abs 4 Z 1: „in welche der Größenklassen des § 221 Abs. 1, 1a, 2 und 3 erster Satz die Gesellschaft unter Bedachtnahme auf § 221 Abs. 4 im Berichtsjahr einzuordnen ist und ob die Gesellschaft im Berichtsjahr unter § 189a Z 1 lit. a, b, c oder d fällt;“
  * § 277 Abs 4 Z 2: „falls die Einordnung auf … groß … lautet, ob die Gesellschaft im Berichtsjahr die Kriterien des § 243b Abs. 1 erfüllt hat;“
  * § 277 Abs 4 Z 3: „falls die Gesellschaft unter § 189a Z 1 lit. a einzuordnen ist, ob sie im Berichtsjahr die Kriterien des § 243c Abs. 1 erfüllt hat;“
  * § 277 Abs 4 Z 4: „falls die Einordnung auf … groß … lautet oder die Gesellschaft unter § 189a Z 1 lit. a, b, c oder d einzuordnen ist, ob die Gesellschaft zusätzlich die Kriterien des § 243d Abs. 1 erster Satz erfüllt hat und, falls ja, ob sie nach § 243d Abs. 1 zweiter Satz befreit ist.“
  * § 277 Abs 4 Schlussteil Satz 1: „Diese Erklärung kann auch von einem gesetzlichen Vertreter des Unternehmens im Namen der übrigen Vertreter, sowie von einem Revisionsverband oder von einem berufsmäßigen Parteienvertreter im Namen der vertretungsbefugten Organe abgegeben werden.“
  * § 277 Abs 4 Schlussteil Satz 2: „Bei kleinen Gesellschaften mit beschränkter Haftung reicht eine Bestätigung des Einbringers.“
  * § 277 Abs 5: „Sonstige Veröffentlichungs- und Informationspflichten bleiben unberührt.“
  * § 277 Abs 6 Satz 1: „Die Unterlagen nach Abs. 1 sind elektronisch einzureichen, in die Urkundensammlung des Firmenbuchs aufzunehmen und gemäß §§ 33 f FBG öffentlich zugänglich zu machen, wobei Jahresabschlüsse einer großen Aktiengesellschaft gebührenfrei abfragbar sind.“
  * § 277 Abs 6 Satz 2: „Wenn eine Unterlage nicht im Original eingereicht wird, hat der Einreicher zu bestätigen, dass die Einreichung mit dem Original übereinstimmt.“
  * § 277 Abs 6 Satz 3: „Prüfpflichtige Unternehmen haben das Datum der Aufstellung der Unterlage und der Unterschrift des Bestätigungs- oder Zusicherungsvermerks anzugeben.“
  * § 277 Abs 6 Satz 4: „Lageberichte sind gegebenenfalls im elektronischen Berichtsformat nach § 243b Abs. 10 einzureichen.“
  * § 277 Abs 6 Satz 5: „Überschreiten die Umsatzerlöse in den zwölf Monaten vor dem Abschlussstichtag des einzureichenden Jahresabschlusses nicht 70 000 Euro, kann der Jahresabschluss auch in Papierform eingereicht werden.“
  * § 277 Abs 6 Satz 6: „Die Umsatzerlöse sind gleichzeitig mit der Einreichung bekannt zu geben.“
  * § 277 Abs 6 Satz 7: „In Papierform eingereichte Jahresabschlüsse müssen für die Aufnahme in die Datenbank des Firmenbuchs geeignet sein.“
  * § 277 Abs 6 Satz 8: „Der Bundesminister für Justiz kann durch Verordnung nähere Bestimmungen über die äußere Form der Jahresabschlüsse festlegen.“
* **§ 278 UGB:**
  * § 278 Abs 1 Satz 1: „Auf kleine Gesellschaften mit beschränkter Haftung (§ 221 Abs. 1) ist § 277 mit der Maßgabe anzuwenden, dass die gesetzlichen Vertreter nur die Bilanz und den Anhang, bei Kleinstkapitalgesellschaften nur die Bilanz ohne die Angaben nach § 242 Abs. 1 erster Satz, einzureichen haben.“
  * § 278 Abs 1 Satz 2: „Die offenzulegende Bilanz braucht nur die in § 224 Abs. 2 und 3 mit Buchstaben und römischen Zahlen versehenen Posten zu enthalten, wobei beim Posten nach § 224 Abs. 2 B II alle zusammengefassten Forderungen mit einer Restlaufzeit von mehr als einem Jahr und beim Posten nach § 224 Abs. 3 C alle zusammengefassten Verbindlichkeiten mit einer Restlaufzeit von mehr als einem Jahr gesondert anzugeben sind; die Angaben nach § 229 Abs. 1 erster bis dritter Satz sind zu machen.“
  * § 278 Abs 1 Satz 3: „Ist die Gesellschaft gemäß § 268 Abs. 1 prüfungspflichtig, so ist auch der Bestätigungsvermerk einzureichen.“
  * § 278 Abs 2: „Der Bundesminister für Justiz hat durch Verordnung ein Formblatt festzulegen, dessen Verwendung zur Erfüllung der Verpflichtung gemäß Abs. 1 ausreichend ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 277 (18 Treffer, 10 gelesen), § 278 (1 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 277, OGH **RS0127070** (`ECLI:AT:OGH0002:2011:RS0127070`, 6Ob132/11x; 6Ob134/11s; 6Ob8/12p; 6Ob32/12t; 6Ob66/12t; 6Ob214/15m; 6Ob88/26y; 6Ob134/26p; 2026-10-20): »Eine Betriebsprüfung kann schon begrifflich nicht als unvorhergesehenes oder unabwendbares Ereignis iSd § 283 Abs 2 UGB angesehen werden.« Einordnung: Betrifft die Zwangsstrafe nach § 283 Abs 2 UGB (eine Betriebsprüfung ist kein unvorhergesehenes oder unabwendbares Ereignis); die Zwangsstrafen sind nicht Gegenstand dieses Moduls. Nicht modelliert.
* § 277, OGH **RS0113285** (`ECLI:AT:OGH0002:2000:RS0113285`, 6Ob14/00b; 6Ob94/00t; 6Ob120/00s; 6Ob214/00i; 6Ob304/00z; 6Ob2/02s; 6Ob70/02s; 6Ob258/04s; 6Ob124/05m; 6Ob207/05t; 6Ob46/06t; 6Ob119/07d; 6Ob20/08x (6Ob21/08v); 6Ob64/08t; 6Ob41/08k; 6Ob269/08i; 6Ob129/11f; 6Ob142/11t (6Ob143/11i; 6Ob144/11m; 6Ob145/11h; 6Ob146/11f; 6Ob147/11b; 6Ob148/11z; 6Ob149/11x; 6Ob150/11v; 6Ob151/11s; 6Ob152/11p; 6Ob153/11k; 6Ob154/11g); 6Ob152/12i; 6Ob26/13m; 6Ob136/21z (6Ob137/21x); 6Ob21/24t; 6Ob173/24w; 6Ob230/24b; 6Ob131/26x; 2026-10-20): »Die detaillierten Regelungen der 1. und 4. gesellschaftsrechtlichen Richtlinien ließen dem nationalen Gesetzgeber einen nur sehr geringen Umsetzungsspielraum; er hat dafür zu sorgen, dass die Einhaltung der Offenlegungsverpflichtungen durch wirksame, verhältnismäßige und abschreckende Sanktionen abgesichert wird. Die Gestaltung dieser Sanktionen überlassen die Richtlinien dem nationalen Gesetzgeber, sodass nur unverhältnismäßige und damit unsachliche Strafen auch nach innerstaatlichem Recht unzulässig wären. Die in Umsetzung der Richtlinie vom österreichischen Gesetzgeber getroffene Regelung ist auch dann nicht unverhältnismäßig, wenn die Zwangsstrafe zufolge fortgesetzter Nichteinhaltung der gesetzlichen Verpflichtungen mehrmals gegen alle Geschäftsführer verhängt wird.« Einordnung: Betrifft den Umsetzungsspielraum der Gesellschaftsrechtlichen Richtlinien bei den Zwangsstrafen wegen verspäteter Offenlegung; die Zwangsstrafen sind nicht Gegenstand dieses Moduls. Nicht modelliert.
* § 277, OGH **RS0127065** (`ECLI:AT:OGH0002:2011:RS0127065`, 6Ob129/11f; 6Ob159/11t; 6Ob161/11m; 6Ob184/11v; 6Ob199/11z; 6Ob200/11x; 6Ob135/11p; 6Ob248/11f (6Ob249/11b); 6Ob66/12t; 6Ob55/14b; 6Ob66/17z; 6Ob175/17d; 6Ob9/26f; 2026-03-18): »Es ist Sache der Geschäftsführer, durch zweckentsprechende Organisationsmaßnahmen in ihrem Geschäftsbereich für eine rechtzeitige Erfüllung ihrer handelsrechtlichen Offenlegungspflichten zu sorgen.« Einordnung: Betrifft die Verantwortung der Geschäftsführer für zweckentsprechende Organisation der rechtzeitigen Offenlegung (Voraussetzung der Zwangsstrafe); nicht modelliert, da die Verschuldensfrage keine Ja/Nein-Aussage über die Frist ergibt.
* § 277, OGH **RW0001020** (`ECLI:AT:OLG0009:2022:RW0001020`, 3R39/22k (3R40/22g); 2022-03-17): »Die Pflicht zur Erstellung und Einreichung des Jahresabschlusses beim Firmenbuchgericht endet erst mit der Löschung der Gesellschaft im Firmenbuch und nicht schon dann, wenn die Gesellschaft keine Tätigkeit mehr ausübt oder wenn sie kein Vermögen mehr besitzt, kann doch das Vorliegen einer Löschungsvoraussetzung nicht mit der tatsächlichen Löschung gleichgesetzt werden.« Einordnung: Die Pflicht zur Erstellung und Einreichung des Jahresabschlusses endet erst mit der Löschung der Gesellschaft im Firmenbuch, nicht schon mit der Einstellung der Tätigkeit oder dem Fehlen von Vermögen. Modelliert in `einreichungspflicht`: nur die Löschung beendet die Pflicht (Satz `offenlegung_pflicht_beispiele`).
* § 277, OGH **RW0001006** (`ECLI:AT:OLG0009:2021:RW0001006`, 30R100/21b (30R101/21z); 2021-09-13): »Der Geschäftsführer der GmbH muss für die rechtzeitige Erfüllung seiner Offenlegungspflichten sorgen und daher einem Mitarbeiter oder Steuerberater, dem er damit beauftragt hat, in wirksamer Weise kontrollieren. Bei einer Online - Einreichung des Jahresabschlusses muss er sich zumindest das Übermittlungsprotokoll ansehen.« Einordnung: Betrifft die Kontrolle eines mit der Einreichung beauftragten Mitarbeiters oder Steuerberaters durch den Geschäftsführer (Online-Einreichung: Übermittlungsprotokoll); eine Pflicht zur Kontrolle ist ein Sorgfaltsmaßstab, keine Ja/Nein-Aussage über die Frist. Nicht modelliert.
* § 277, OGH **RS0127129** (`ECLI:AT:OGH0002:2011:RS0127129`, 6Ob162/11h; 6Ob164/11b; 6Ob168/11s; 6Ob163/11f; 6Ob225/11y; 6Ob32/12t; 6Ob72/12z; 6Ob26/13m; 6Ob214/15m; 6Ob259/20m; 6Ob30/21m; 6Ob126/21d; 2021-08-06): »Zur Wahrung der Frist des § 277 UGB reicht die Einreichung eines vorläufigen Jahresabschlusses aus.« Einordnung: Zur Wahrung der Frist des § 277 reicht die Einreichung eines vorläufigen Jahresabschlusses aus. Modelliert in `fristwahrung`; die Rechtzeitigkeit hängt nicht davon ab, ob der Abschluss vorläufig ist (Satz `offenlegung_vorlaeufig`).
* § 277, OGH **RS0127629** (`ECLI:AT:OGH0002:2012:RS0127629`, 6Ob8/12p; 6Ob63/12a; 6Ob54/14f; 6Ob125/17a; 6Ob230/20x; 2020-12-17): »Eine vorübergehende Einstellung der Geschäftstätigkeit entbindet die offenlegungspflichtige Gesellschaft nicht von der Aufstellung und Vorlage von Jahresabschlüssen, weil anderenfalls das Publikum nicht über geschäftsrelevante Umstände aufgeklärt wird, was aber gerade das Ziel der Offenlegungsvorschriften ist.« Einordnung: Eine vorübergehende Einstellung der Geschäftstätigkeit entbindet nicht von Aufstellung und Vorlage. Modelliert in `einreichungspflicht` (die Einstellung der Tätigkeit ist ohne Einfluss).
* § 277, OGH **RS0039298** (`ECLI:AT:OGH0002:2001:RS0039298`, 6Ob25/01x; 6Ob152/02z; 6Ob154/05y; 6Ob246/07f; 6Ob32/09p; 6Ob134/11s; 6Ob130/11b; 6Ob189/11d; 6Ob133/11v; 6Ob176/11t (6Ob177/11i, 6Ob178/11m); 6Ob249/12d; 6Ob26/13m; 6Ob94/14p; 6Ob197/16p; 6Ob20/17k; 2017-02-27): »Während des Konkurses ist nicht der bisherige Geschäftsführer einer GmbH, sondern der Masseverwalter buchführungspflichtig und bilanzierungspflichtig, und zwar auch für einen Zeitraum vor der Konkurseröffnung und unabhängig davon, ob der Betrieb fortgeführt wird. Daher sind gegen den Geschäftsführer keine Zwangsstrafen nach § 283 HGB zu verhängen.« Einordnung: Im Konkurs ist der Masseverwalter bilanzierungspflichtig, nicht der bisherige Geschäftsführer, unabhängig von Zeitraum und Fortführung; gegen den Geschäftsführer sind keine Zwangsstrafen nach § 283 zu verhängen. Modelliert in `verantwortlicher` (die Zwangsstrafe ist nicht Gegenstand).
* § 277, OGH **RS0125952** (`ECLI:AT:OGH0002:2010:RS0125952`, 6Ob262/09m; 6Ob17/12m; 6Ob32/12t; 6Ob185/14w; 2014-11-19): »Nach Art 6 Buchstabe a) der PublizitätsRL 68151/EWG idF RL 2003/58/EG und RL 2006/99/EG treffen die Mitgliedstaaten die erforderlichen Maßnahmen, damit sich die Pflicht zur Offenlegung hinsichtlich der Gesellschaften mindestens auf die nach Maßgabe der (unter anderem) BilanzRL 78/660/EWG idF (zuletzt) RL 2009/49/EG für jedes Geschäftsjahr offen zu legenden Unterlagen der Rechnungslegung erstreckt. Art 4 Abs 4 Satz 1 der BilanzRL legt fest, dass in der Bilanz sowie in der Gewinn- und Verlustrechnung zu jedem Posten die entsprechende Zahl der vorhergehenden Geschäftsjahre anzugeben ist. Diese gemeinschaftsrechtlichen Vorgaben hat der österreichische Gesetzgeber in § 223 Abs 2 UGB umgesetzt. § 283 Abs 1 UGB dient - ebenso wie § 24 FBG - (auch) der Umsetzung des Art 6 der PublizitätsRL. Das Unterlassen der Angabe der Vorjahreszahlen im Jahresabschluss stellt im Hinblick auf die erwähnten gemeinschaftsrechtlichen Vorgaben auch einen Verstoß gegen die §§ 277 bis 280a UGB dar. Das Gericht hat daher gemäß § 283 Abs 1 UGB (unter anderem) die Geschäftsführer einer Gesellschaft mittels Zwangsstrafen zur Beachtung der jeweiligen (Form-)Vorschriften anzuhalten« Einordnung: Betrifft die Unionsrechtskonformität der Offenlegungspflicht hinsichtlich der Vorjahreszahlen; keine Ja/Nein-Aussage über die Frist. Nicht modelliert.
* § 277, OGH **RS0124964** (`ECLI:AT:OGH0002:2009:RS0124964`, 4Ob229/08t; 3Ob150/14a; 2014-10-22): »Auch Verstöße gegen die Offenlegungspflicht der §§ 277 und 278 UGB unterliegen der lauterkeitsrechtlichen Beurteilung. Bei Vorliegen der weiteren Tatbestandsvoraussetzungen des § 1 Abs 1 Z 1 UWG können daher im Fall der Verletzung der Offenlegungspflicht lauterkeitsrechtliche Ansprüche gegen die Gesellschaft selbst entstehen.« Einordnung: Verstöße gegen die Offenlegungspflicht unterliegen der lauterkeitsrechtlichen Beurteilung (UWG); die Ansprüche nach dem UWG sind nicht Gegenstand dieses Moduls. Nicht modelliert.
* § 278, OGH **RS0124964** (`ECLI:AT:OGH0002:2009:RS0124964`, 4Ob229/08t; 3Ob150/14a; 2014-10-22): »Auch Verstöße gegen die Offenlegungspflicht der §§ 277 und 278 UGB unterliegen der lauterkeitsrechtlichen Beurteilung. Bei Vorliegen der weiteren Tatbestandsvoraussetzungen des § 1 Abs 1 Z 1 UWG können daher im Fall der Verletzung der Offenlegungspflicht lauterkeitsrechtliche Ansprüche gegen die Gesellschaft selbst entstehen.« Einordnung: Verstöße gegen die Offenlegungspflicht unterliegen der lauterkeitsrechtlichen Beurteilung (UWG); die Ansprüche nach dem UWG sind nicht Gegenstand dieses Moduls. Nicht modelliert.

## Spannungen

**Wortlautfragen und Rechtsprechung** (die Rechtssätze zu § 277 betreffen überwiegend die Zwangsstrafen nach § 283; sie sind oben eingeordnet):
* § 277 Abs 1 Satz 1: „spätestens neun Monate nach dem Abschlussstichtag“ ist vorwärts mit der Klemmregel des § 902 ABGB (`Datum.plusMonate`) gerechnet; endet die Frist an einem freien Tag, kann am nächsten Werktag noch rechtzeitig eingereicht werden (Art 5 EuFrÜb, OGH RS0017550; `rechtzeitigBis`; offen nur am Karfreitag).
* § 277 Abs 1 Z 2 bis 6 und Schlussteil Satz 1: Die Unterlagen nach Z 2, 5 und 6 sind nach Satz 1 binnen neun Monaten einzureichen; nur wenn zur Wahrung der Frist allein die Unterlagen nach Z 1, 3 und 4 eingereicht werden, sind sie unverzüglich nach Vorliegen nachzureichen. Ob die Z 3 und 4 für jede Gesellschaft gelten, sagt § 277 nicht (sie sind „gegebenenfalls“ zu erstellen).
* § 277 Abs 1 Z 7: „die zeitgleich vorzulegen sind“: Der Zeitpunkt richtet sich nach der anderen Bestimmung. Der Einleitungssatz („spätestens neun Monate nach dem Abschlussstichtag“) steht vor allen Z 1 bis 7; das Modell führt daher `Frist.binnenNeunMonatenUndZeitgleich`. Die engere Lesart, Z 7 nenne nur das „Wann“ und nehme die Neunmonatsfrist aus, ist möglich; sie würde `Frist.zeitgleich` ergeben (der Konstruktor bleibt für diese Lesart im Typ).
* § 277 Abs 1 Schlussteil Satz 2: Für die Änderung bei nachträglicher Prüfung oder Feststellung nennt der Satz keine Frist (`Frist.keineFristAngabe`).
* § 277 Abs 4 Z 2 bis 4: falls die Einordnung auf groß lautet, falls die Gesellschaft unter § 189a Z 1 lit. a … einzuordnen ist: Das Modell bildet das über die Größenklasse und zwei Bool-Merkmale des öffentlichen Interesses.
* § 277 Abs 6 Satz 6: „Die Umsatzerlöse sind gleichzeitig mit der Einreichung bekannt zu geben.“ Der Satz hat keine ausdrückliche Bedingung, steht aber nach der Papiererleichterung (Satz 5). Bei Papierform ist die Pflicht `ja`; bei elektronischer Einreichung bleibt sie `offen` (Wortlaut unbedingt gegen engere Lesart nur bei Papier). Satz 5 nennt „den Jahresabschluss“: Papierform ist nur für die Unterlage Z 1 (Jahresabschluss und Lagebericht) zulässig, für alle anderen Unterlagen nicht; der gesondert nicht genannte Lagebericht wird mit dem Jahresabschluss gelesen.
* § 277 Abs 6 Satz 5: „nicht 70 000 Euro“ überschreiten heißt bis einschließlich 70 000 Euro; die Umsatzerlöse der zwölf Monate sind Eingabe.
* § 278 Abs 1 Satz 1: „kleine Gesellschaften mit beschränkter Haftung (§ 221 Abs. 1)“ schließt die Kleinstkapitalgesellschaften ein; ob die Kleinstgesellschaft Bilanz ohne Angaben nach § 242 Abs 1 erster Satz einreicht, ist als Pflicht der Bilanz allein gelesen.
* § 278 Abs 1 Satz 2: „mit Buchstaben und römischen Zahlen versehenen Posten“: Das Modell unterscheidet die Gliederungsebene; die einzelnen Posten des § 224 sind Gegenstand eines anderen Pakets.

## Befunde

* **Frist (`einreichungRechtzeitig`, `offenlegung_einreichung_grenzen`, `offenlegung_pandemie`, `frist`, `offenlegung_frist_beispiele`, `fristwahrung`, `offenlegung_vorlaeufig`):** Neun Monate, beidseitig am Fristende und an den freien Tagen; für Bilanzstichtage der Pandemiezeit länger (Sonderregeln in `UGB.JahresabschlussPandemie`); ein vorläufiger Abschluss wahrt die Frist.
* **Pflicht (`einreichungspflicht`, `offenlegung_pflicht_beispiele`, `verantwortlicher`, `offenlegung_konkurs`):** Nur die Löschung beendet die Pflicht; im Konkurs ist der Masseverwalter verantwortlich.
* **Einheit, Erklärung, Form (`einheitZulaessig`, `offenlegung_einheit_monoton`, `offenlegung_einheit_grenzen`, `erklaerungsinhalt`, `offenlegung_erklaerung_beispiele`, `erklaerungRechtzeitig`, `erklaererGenuegt`, `offenlegung_erklaerer_beispiele`, `formZulaessig`, `umsatzBekanntzugeben`, `uebereinstimmungBestaetigen`, `datumsangabenPflicht`, `offenlegung_form_beispiele`):** Grenzen bei 1 000 Euro Einheit und bei 70 000 Euro Umsatz; die Erklärung nach Z 2 bis 4 hängt von Größenklasse und öffentlichem Interesse ab.
* **Kleine Gesellschaft (`kleineEinzureichen`, `offenlegung_kleine_beispiele`, `postenMussEnthaltenSein`, `gesondertAnzugeben`, `offenlegung_posten_beispiele`):** Für mittelgroße und große Gesellschaften sagt § 278 nichts (`kleineEinzureichen` ist `none`: es gilt § 277 ohne die Maßgabe). Kleinstgesellschaften reichen nur die Bilanz ein; der Bestätigungsvermerk nur bei Prüfungspflicht (gesetzlicher Aufsichtsrat).

**Annahmen:**
* Tatsachen (Daten, Größenklasse, Umsatz, Aufsichtsrat, Löschung) sind Eingaben; „Wesentlichkeit“ und „unverzüglich“ sind `Wertung`. Beträge in Euro (Umsatz) und Anteile in Promille.
* Der Abschlussstichtag und das Einreichungsdatum sind Kalendertage (`Datum`); das Fristende wird mit Art 5 EuFrÜb nach `rechtzeitigBis` gerechnet.
* Eine kleine Gesellschaft mit beschränkter Haftung ist als Kleinst- oder kleine Gesellschaft (`Klasse.kleinst`, `Klasse.klein`) einer GmbH gelesen.

## Mutationstest

`tools/mutiere.py` (nach der Überarbeitung: 89 Mutanten, 87 gültig, 2 ungültig, alle 87 gültigen getötet; im ersten Lauf überlebten 6, mit `offenlegung_mutationstest` keiner). Satz ohne brechenden Mutanten: `offenlegung_vorlaeufig` (Gleichheit, weil `fristwahrung` den Parameter für die Vorläufigkeit absichtlich nicht benutzt; ein Mutant, der ihn benutzt, bricht den Satz, aber kein Mutator erzeugt ihn). Hand-Mutant (ausgeführt, getötet): `fristwahrung` mit `if _vorlaeufigerJahresabschluss then .nein else …` bricht `offenlegung_vorlaeufig`.

## Nicht modelliert

* @nicht-modelliert p277/abs5: Klarstellung („Sonstige Veröffentlichungs- und Informationspflichten bleiben unberührt“) ohne eigenen Tatbestand; sie begründet weder Recht noch Pflicht.
* @nicht-modelliert p277/abs6/satz4: Einreichung im elektronischen Berichtsformat nach § 243b Abs 10 („gegebenenfalls“); der Inhalt liegt in § 243b (anderes Paket), hier gäbe es nur den Verweis ohne Kriterium für das „gegebenenfalls“.
* @nicht-modelliert p277/abs6/satz7: Technische Anforderung („müssen für die Aufnahme in die Datenbank des Firmenbuchs geeignet sein“) ohne Zahl, Frist oder prüfbares Merkmal.
* @nicht-modelliert p277/abs6/satz8: Verordnungsermächtigung des Bundesministers für Justiz; eine Befugnis zur Rechtsetzung, kein Tatbestand für Rechte und Pflichten der Gesellschaften.
* @nicht-modelliert p277/abs6/satz9: Anmerkung zu aufgehobenen Absätzen (Abs 7 und 8 aufgehoben); der Text enthält keine geltende Regel.
* @nicht-modelliert p278/abs2: Verordnungsermächtigung (Formblatt, dessen Verwendung zur Erfüllung der Pflicht ausreicht): eine Befugnis des Bundesministers zur Rechtsetzung; ein Formblatt liegt als Verordnung außerhalb des Gesetzestextes.
* Die Zwangsstrafen nach § 283, die lauterkeitsrechtlichen Folgen (UWG) und die Verantwortung der Geschäftsführer für die Organisation der Offenlegung (RS0127065, RW0001006).
* Die Angaben nach § 229 Abs 1 erster bis dritter Satz (Verweis) und der Inhalt der Bilanz im Einzelnen (§ 224).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 277, 278 UGB (Offenlegung: Neunmonatsfrist, Unterlagen, Erklärung, Form, kleine Gesellschaft mit beschränkter Haftung; RS0127129, RW0001020, RS0127629, RS0039298) | `offenlegung_einreichung_grenzen`, `offenlegung_frist_beispiele`, `offenlegung_pflicht_beispiele`, `offenlegung_einheit_grenzen`, `offenlegung_erklaerung_beispiele`, `offenlegung_form_beispiele`, `offenlegung_kleine_beispiele`

namespace AustrianLawLean.UGB.OffenlegungJahresabschluss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.UGB.RechnungslegungBausteine (Befugnis befugnis befugnis_monoton)
open AustrianLawLean.UGB.Rechnungslegung (Klasse)
open AustrianLawLean.UGB.RechnungslegungFristen (rechtzeitigBis)
open AustrianLawLean.UGB.AbschlusspruefungPflichtBestellung (abschlussPruefungspflicht)

/-! ## § 277 Abs 1: Die Einreichungsfrist -/

/-- § 277 Abs 1 Satz 1: Die Einreichung hat spätestens neun Monate nach dem Abschlussstichtag zu erfolgen: Die Frist endet neun Monate nach dem Stichtag (Klemmregel des § 902 ABGB, `Datum.plusMonate`). Ist das rechnerische
    Fristende ein freier Tag, ist die Einreichung am nächsten Werktag noch rechtzeitig (`rechtzeitigBis`, Art 5 EuFrÜb; `offen` nur am Karfreitag). Für Bilanzstichtage der Pandemie und die Hemmung im Frühjahr 2020 gilt die längere
    Frist (`JahresabschlussPandemie.offenlegungRechtzeitig`). Ein Tag am oder vor dem Stichtag kann keine Einreichung sein: `offen`. Die Pflicht trifft Kapitalgesellschaften, die den Aufstellungspflichten unterliegen.
    @key 10001702/p277/abs1/satz1 -/
def einreichungRechtzeitig (stichtag einreichung : Datum) : Wertung := JahresabschlussPandemie.offenlegungRechtzeitig stichtag einreichung

/-- Die Pflicht zur Einreichung (§ 277 Abs 1 Satz 1): Kapitalgesellschaften, die den entsprechenden Aufstellungspflichten unterliegen; sie endet erst mit der Löschung im Firmenbuch (RW0001020), nicht schon mit der
    Einstellung der Tätigkeit oder dem Fehlen von Vermögen (RS0127629).
    -/
def einreichungspflicht (kapitalgesellschaft aufstellungspflicht geloescht : Bool) (_taetigkeitEingestellt _vermoegenslos : Bool) : Bool :=
  kapitalgesellschaft && aufstellungspflicht && !geloescht

theorem offenlegung_pflicht_beispiele :
    einreichungspflicht true true false false false = true ∧ einreichungspflicht true true false true false = true ∧
    einreichungspflicht true true false true true = true ∧ einreichungspflicht true true true true true = false ∧
    einreichungspflicht false true false false false = false ∧ einreichungspflicht true false false false false = false := by decide

/-- Eine einzureichende Unterlage (Abs 1 Z 1 bis 7 und Schlussteil Satz 2). -/
inductive Unterlage where
  /-- Z 1: der Jahresabschluss und der Lagebericht. -/
  | jahresabschlussUndLagebericht
  /-- Z 2: der Bestätigungsvermerk und gegebenenfalls der Zusicherungsvermerk. -/
  | vermerke
  /-- Z 3: der Corporate Governance-Bericht. -/
  | corporateGovernanceBericht
  /-- Z 4: der Bericht über Zahlungen an staatliche Stellen. -/
  | zahlungsbericht
  /-- Z 5: der Bericht des Aufsichtsrats. -/
  | aufsichtsratsbericht
  /-- Z 6: der Beschluss über die Verwendung des Ergebnisses. -/
  | ergebnisverwendungsbeschluss
  /-- Z 7: die sich aus anderen gesetzlichen Bestimmungen ergebenden Berichte. -/
  | berichteAusAnderenBestimmungen
  /-- Schlussteil Satz 2: die Änderung des Jahresabschlusses bei nachträglicher Prüfung oder Feststellung. -/
  | aenderung
  deriving DecidableEq, Repr

/-- Die Frist der Einreichung einer Unterlage. -/
inductive Frist where
  /-- spätestens neun Monate nach dem Abschlussstichtag. -/
  | binnenNeunMonaten
  /-- unverzüglich nach Vorliegen (Bericht), Beschlussfassung (Beschluss) oder Erteilung (Vermerke). -/
  | unverzueglichNachVorliegen
  /-- zeitgleich mit der Vorlage nach der anderen Bestimmung. -/
  | zeitgleich
  /-- binnen neun Monaten (Einleitungssatz) und zugleich zeitgleich mit der Vorlage nach der anderen Bestimmung (Z 7). -/
  | binnenNeunMonatenUndZeitgleich
  /-- Der Satz nennt keine Frist. -/
  | keineFristAngabe
  deriving DecidableEq, Repr

/-- § 277 Abs 1 Z 1 bis 7 und Schlussteil: Z 1, 3 und 4 binnen neun Monaten; Z 2, 5 und 6 ebenfalls binnen neun Monaten, wenn aber zur Wahrung der Frist nur die Unterlagen nach Z 1, 3 und 4 eingereicht werden, nach Vorliegen
    unverzüglich nachzureichen; Z 7 binnen neun Monaten (Einleitungssatz) und zeitgleich mit der Vorlage nach der anderen Bestimmung (die engere Lesart, Z 7 nenne nur das „Wann“, steht in den Spannungen); die Änderung ist „auch“ einzureichen, eine Frist nennt der Satz nicht.
    @key 10001702/p277/abs1/z1, 10001702/p277/abs1/z2, 10001702/p277/abs1/z3, 10001702/p277/abs1/z4, 10001702/p277/abs1/z5, 10001702/p277/abs1/z6, 10001702/p277/abs1/z7,
    @key 10001702/p277/abs1/s1/satz1, 10001702/p277/abs1/s1/satz2 -/
def frist (nurZ134ZurFristwahrungEingereicht : Bool) : Unterlage → Frist
  | .jahresabschlussUndLagebericht => .binnenNeunMonaten
  | .corporateGovernanceBericht => .binnenNeunMonaten
  | .zahlungsbericht => .binnenNeunMonaten
  | .vermerke => if nurZ134ZurFristwahrungEingereicht then .unverzueglichNachVorliegen else .binnenNeunMonaten
  | .aufsichtsratsbericht => if nurZ134ZurFristwahrungEingereicht then .unverzueglichNachVorliegen else .binnenNeunMonaten
  | .ergebnisverwendungsbeschluss => if nurZ134ZurFristwahrungEingereicht then .unverzueglichNachVorliegen else .binnenNeunMonaten
  | .berichteAusAnderenBestimmungen => .binnenNeunMonatenUndZeitgleich
  | .aenderung => .keineFristAngabe

theorem offenlegung_frist_beispiele :
    frist false .jahresabschlussUndLagebericht = .binnenNeunMonaten ∧ frist true .jahresabschlussUndLagebericht = .binnenNeunMonaten ∧
    frist true .corporateGovernanceBericht = .binnenNeunMonaten ∧ frist true .zahlungsbericht = .binnenNeunMonaten ∧
    frist true .vermerke = .unverzueglichNachVorliegen ∧ frist false .vermerke = .binnenNeunMonaten ∧
    frist true .aufsichtsratsbericht = .unverzueglichNachVorliegen ∧ frist true .ergebnisverwendungsbeschluss = .unverzueglichNachVorliegen ∧
    frist false .ergebnisverwendungsbeschluss = .binnenNeunMonaten ∧ frist true .berichteAusAnderenBestimmungen = .binnenNeunMonatenUndZeitgleich ∧
    frist false .aenderung = .keineFristAngabe := by decide

/-- Beidseitig am Fristende: Stichtag 31. 12. 2026, neun Monate: das rechnerische Ende ist der 30. 9. 2027 (Donnerstag, ein Werktag); der 1. 10. 2027 ist verspätet. Stichtag 30. 6. 2027: Ende am 30. 3. 2028 (Donnerstag).
    Stichtag 31. 5. 2027: Ende am 29. 2. 2028 (Klemmregel, Schaltjahr). Stichtag 31. 12. 2027: Ende am 30. 9. 2028 (Samstag); am Samstag und am Montag, 2. 10. 2028, `ja`, am Dienstag `nein`. -/
theorem offenlegung_einreichung_grenzen :
    einreichungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 9, 30⟩ = .ja ∧ einreichungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 10, 1⟩ = .nein ∧
    einreichungRechtzeitig ⟨2027, 6, 30⟩ ⟨2028, 3, 30⟩ = .ja ∧ einreichungRechtzeitig ⟨2027, 6, 30⟩ ⟨2028, 3, 31⟩ = .nein ∧
    einreichungRechtzeitig ⟨2027, 12, 31⟩ ⟨2028, 9, 30⟩ = .ja ∧ einreichungRechtzeitig ⟨2027, 12, 31⟩ ⟨2028, 10, 2⟩ = .ja ∧
    einreichungRechtzeitig ⟨2027, 12, 31⟩ ⟨2028, 10, 3⟩ = .nein ∧ einreichungRechtzeitig ⟨2027, 5, 31⟩ ⟨2028, 2, 29⟩ = .ja := by decide +kernel

/-- Bilanzstichtag 31. 12. 2019: zwölf statt neun Monate (bis 31. 12. 2020); Stichtag 30. 9. 2019: neun Monate und die 40 Tage Hemmung (bis 9. 8. 2020, ein Sonntag, also noch am Montag); ab dem Stichtag 31. 10. 2022 wieder neun Monate. -/
theorem offenlegung_pandemie :
    einreichungRechtzeitig ⟨2019, 12, 31⟩ ⟨2020, 12, 31⟩ = .ja ∧ einreichungRechtzeitig ⟨2019, 12, 31⟩ ⟨2021, 1, 1⟩ = .nein ∧
    einreichungRechtzeitig ⟨2019, 9, 30⟩ ⟨2020, 8, 10⟩ = .ja ∧ einreichungRechtzeitig ⟨2019, 9, 30⟩ ⟨2020, 8, 11⟩ = .nein ∧
    einreichungRechtzeitig ⟨2022, 10, 31⟩ ⟨2023, 7, 31⟩ = .ja ∧ einreichungRechtzeitig ⟨2022, 10, 31⟩ ⟨2023, 8, 1⟩ = .nein ∧
    einreichungRechtzeitig ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = .offen := by decide +kernel

/-- RS0127129: Zur Wahrung der Frist des § 277 reicht die Einreichung eines vorläufigen Jahresabschlusses aus. Die Rechtzeitigkeit hängt nicht davon ab, ob der Abschluss vorläufig ist. -/
def fristwahrung (stichtag einreichung : Datum) (_vorlaeufigerJahresabschluss : Bool) : Wertung := einreichungRechtzeitig stichtag einreichung

theorem offenlegung_vorlaeufig (s e : Datum) : fristwahrung s e true = fristwahrung s e false := rfl

/-- RS0039298: Während des Konkurses ist nicht der bisherige Geschäftsführer, sondern der Masseverwalter bilanzierungspflichtig, auch für einen Zeitraum vor der Konkurseröffnung und unabhängig von der Fortführung des Betriebs. -/
inductive Verantwortlicher where
  | gesetzlicheVertreter
  | masseverwalter
  deriving DecidableEq, Repr

/-- RS0039298: Wer für Aufstellung und Vorlage verantwortlich ist, wenn die Gesellschaft im Konkurs ist (unabhängig vom Zeitraum und von der Fortführung des Betriebs). Ohne Konkurs sagt der Rechtssatz nichts (`none`). -/
def verantwortlicher (imKonkurs : Bool) (_betriebFortgefuehrt _zeitraumVorEroeffnung : Bool) : Option Verantwortlicher :=
  if imKonkurs then some .masseverwalter else none

theorem offenlegung_konkurs :
    verantwortlicher true true true = some .masseverwalter ∧ verantwortlicher true false false = some .masseverwalter ∧ verantwortlicher false true true = none := by decide

/-! ## § 277 Abs 3: Einheit der Angaben -/

/-- § 277 Abs 3: In der Offenlegung und der Veröffentlichung können alle Posten in vollen 1 000 Euro angegeben werden, nach Maßgabe der Wesentlichkeit (§ 189a Z 10) auch in größeren Einheiten. Die Einheit bis 1 000 Euro ist
    zulässig; eine größere Einheit nur, wenn dies nach der Wesentlichkeit zulässig ist (Wertung).
    @key 10001702/p277/abs3 -/
def einheitZulaessig (einheitEuro : Nat) (nachWesentlichkeitZulaessig : Wertung) : Wertung :=
  if einheitEuro ≤ 1000 then .ja else nachWesentlichkeitZulaessig

theorem offenlegung_einheit_monoton (e : Nat) : Monoton (einheitZulaessig e) := by
  intro w w' h
  unfold einheitZulaessig
  split
  · exact Wertung.verfeinert_refl _
  · exact h

theorem offenlegung_einheit_grenzen :
    einheitZulaessig 1000 .nein = .ja ∧ einheitZulaessig 1001 .nein = .nein ∧ einheitZulaessig 1000000 .ja = .ja ∧ einheitZulaessig 1000000 .offen = .offen ∧
    einheitZulaessig 1 .nein = .ja := by decide

/-! ## § 277 Abs 4: Die Erklärung der gesetzlichen Vertreter -/

/-- Ein Inhalt der Erklärung (Abs 4 Satz 1 Z 1 bis 4). -/
inductive Erklaerung where
  /-- Z 1: die Größenklasse und ob die Gesellschaft unter § 189a Z 1 lit a, b, c oder d fällt. -/
  | groessenklasseUndOeffentlichesInteresse
  /-- Z 2: bei Einordnung „groß“: ob die Kriterien des § 243b Abs 1 erfüllt sind. -/
  | kriterien243b
  /-- Z 3: bei § 189a Z 1 lit a: ob die Kriterien des § 243c Abs 1 erfüllt sind. -/
  | kriterien243c
  /-- Z 4: bei „groß“ oder öffentlichem Interesse: die Kriterien des § 243d Abs 1 erster Satz und die Befreiung nach Satz 2. -/
  | kriterien243d
  deriving DecidableEq, Repr

/-- § 277 Abs 4 Satz 1 Z 1 bis 4: Z 1 immer; Z 2 nur bei der Einordnung groß; Z 3 nur bei § 189a Z 1 lit a; Z 4 bei groß oder bei § 189a Z 1 lit a bis d.
    @key 10001702/p277/abs4/z1, 10001702/p277/abs4/z2, 10001702/p277/abs4/z3, 10001702/p277/abs4/z4 -/
def erklaerungsinhalt (klasse : Klasse) (litA litBisD : Bool) : Erklaerung → Bool
  | .groessenklasseUndOeffentlichesInteresse => true
  | .kriterien243b => klasse == Klasse.gross
  | .kriterien243c => litA
  | .kriterien243d => klasse == Klasse.gross || litA || litBisD

theorem offenlegung_erklaerung_beispiele :
    erklaerungsinhalt .klein false false .groessenklasseUndOeffentlichesInteresse = true ∧ erklaerungsinhalt .klein false false .kriterien243b = false ∧
    erklaerungsinhalt .gross false false .kriterien243b = true ∧ erklaerungsinhalt .mittel true false .kriterien243c = true ∧
    erklaerungsinhalt .mittel false true .kriterien243c = false ∧ erklaerungsinhalt .klein false false .kriterien243d = false ∧
    erklaerungsinhalt .gross false false .kriterien243d = true ∧ erklaerungsinhalt .klein true false .kriterien243d = true ∧
    erklaerungsinhalt .klein false true .kriterien243d = true := by decide

/-- § 277 Abs 4 Satz 1: Die Erklärung ist spätestens mit den Einreichungen nach Abs 1 abzugeben: am Tag der Einreichung oder früher.
    @key 10001702/p277/abs4/satz1 -/
def erklaerungRechtzeitig (erklaerungstag einreichungstag : Datum) : Bool := Datum.le erklaerungstag einreichungstag

/-- Wer die Erklärung abgibt. -/
inductive Erklaerer where
  | gesetzlicherVertreterFuerAlle
  | gesetzlicherVertreterImNamenDerUebrigen
  | revisionsverband
  | berufsmaessigerParteienvertreter
  /-- der Einbringer, bei kleinen Gesellschaften mit beschränkter Haftung (Bestätigung). -/
  | einbringer
  deriving DecidableEq, Repr

/-- § 277 Abs 4 Schlussteil Satz 1 und 2: Die Erklärung kann auch von einem gesetzlichen Vertreter im Namen der übrigen, von einem Revisionsverband oder von einem berufsmäßigen Parteienvertreter im Namen der vertretungsbefugten
    Organe abgegeben werden; bei kleinen Gesellschaften mit beschränkter Haftung reicht eine Bestätigung des Einbringers (nur dort; für andere Gesellschaften sagt der Satz nichts: `none`).
    @key 10001702/p277/abs4/s1/satz1, 10001702/p277/abs4/s1/satz2 -/
def erklaererGenuegt (kleineGmbH : Bool) : Erklaerer → Option Bool
  | .gesetzlicherVertreterFuerAlle => some true
  | .gesetzlicherVertreterImNamenDerUebrigen => some true
  | .revisionsverband => some true
  | .berufsmaessigerParteienvertreter => some true
  | .einbringer => if kleineGmbH then some true else none

theorem offenlegung_erklaerer_beispiele :
    erklaererGenuegt false .revisionsverband = some true ∧ erklaererGenuegt false .berufsmaessigerParteienvertreter = some true ∧
    erklaererGenuegt false .einbringer = none ∧ erklaererGenuegt true .einbringer = some true ∧
    erklaerungRechtzeitig ⟨2027, 9, 30⟩ ⟨2027, 9, 30⟩ = true ∧ erklaerungRechtzeitig ⟨2027, 10, 1⟩ ⟨2027, 9, 30⟩ = false := by decide

/-! ## § 277 Abs 6: Form der Einreichung -/

/-- Die Form der Einreichung. -/
inductive Form where
  | elektronisch
  | papier
  deriving DecidableEq, Repr

/-- § 277 Abs 6 Satz 1 und 5: Die Unterlagen sind elektronisch einzureichen (Satz 1); überschreiten die Umsatzerlöse in den zwölf Monaten vor dem Abschlussstichtag nicht 70 000 Euro, kann der Jahresabschluss auch in Papierform
    eingereicht werden (Satz 5): bis einschließlich 70 000 Euro ist die Papierform für den Jahresabschluss zulässig, für alle anderen Unterlagen und darüber nur die elektronische Form. Der Jahresabschluss ist hier mit der
    Unterlage Z 1 (Jahresabschluss und Lagebericht) gelesen; der Satz nennt den Lagebericht nicht gesondert.
    @key 10001702/p277/abs6/satz1, 10001702/p277/abs6/satz5 -/
def formZulaessig (umsatzerloeseEuro : Nat) (unterlage : Unterlage) : Form → Bool
  | .elektronisch => true
  | .papier => unterlage == Unterlage.jahresabschlussUndLagebericht && umsatzerloeseEuro ≤ 70000

/-- § 277 Abs 6 Satz 6: Die Umsatzerlöse sind gleichzeitig mit der Einreichung bekannt zu geben. Der Wortlaut nennt keine Bedingung; der Satz steht aber im Zusammenhang mit der Papiererleichterung (Satz 5).
    Bei Papierform ist die Pflicht danach unstreitig (`ja`); bei elektronischer Einreichung hängt sie von der Lesart ab (Wortlaut: unbedingt, `ja`; engere Lesart: nur bei Papier, `nein`) und bleibt daher `offen`.
    @key 10001702/p277/abs6/satz6 -/
def umsatzBekanntzugeben (form : Form) : Wertung := match form with
  | .papier => .ja
  | .elektronisch => .offen

/-- § 277 Abs 6 Satz 2: Wenn eine Unterlage nicht im Original eingereicht wird, hat der Einreicher zu bestätigen, dass die Einreichung mit dem Original übereinstimmt.
    @key 10001702/p277/abs6/satz2 -/
def uebereinstimmungBestaetigen (imOriginal : Bool) : Bool := !imOriginal

/-- § 277 Abs 6 Satz 3: Prüfpflichtige Unternehmen haben das Datum der Aufstellung der Unterlage und der Unterschrift des Bestätigungs- oder Zusicherungsvermerks anzugeben.
    @key 10001702/p277/abs6/satz3 -/
def datumsangabenPflicht (pruefpflichtig : Bool) : Bool := pruefpflichtig

theorem offenlegung_form_beispiele :
    formZulaessig 70000 .jahresabschlussUndLagebericht .papier = true ∧ formZulaessig 70001 .jahresabschlussUndLagebericht .papier = false ∧
    formZulaessig 70001 .jahresabschlussUndLagebericht .elektronisch = true ∧ formZulaessig 0 .jahresabschlussUndLagebericht .papier = true ∧
    formZulaessig 0 .aufsichtsratsbericht .papier = false ∧ formZulaessig 0 .vermerke .elektronisch = true ∧
    umsatzBekanntzugeben .papier = .ja ∧ umsatzBekanntzugeben .elektronisch = .offen ∧
    uebereinstimmungBestaetigen false = true ∧ uebereinstimmungBestaetigen true = false ∧ datumsangabenPflicht true = true ∧ datumsangabenPflicht false = false := by decide

/-! ## § 278: Offenlegung durch kleine Gesellschaften mit beschränkter Haftung -/

/-- Eine Unterlage der kleinen Gesellschaft mit beschränkter Haftung (§ 278 Abs 1). -/
inductive KleineUnterlage where
  /-- die Bilanz. -/
  | bilanz
  /-- der Anhang. -/
  | anhang
  /-- die Angaben nach § 242 Abs 1 erster Satz. -/
  | angabenNach242Abs1Satz1
  /-- der Bestätigungsvermerk. -/
  | bestaetigungsvermerk
  deriving DecidableEq, Repr

/-- § 278 Abs 1 Satz 1 und 3: Kleine Gesellschaften mit beschränkter Haftung haben nur die Bilanz und den Anhang einzureichen, Kleinstkapitalgesellschaften nur die Bilanz ohne die Angaben nach § 242 Abs 1 erster Satz;
    ist die Gesellschaft nach § 268 Abs 1 prüfungspflichtig, ist auch der Bestätigungsvermerk einzureichen. Prüfungspflichtig ist die kleine GmbH nur bei gesetzlichem Aufsichtsrat (`abschlussPruefungspflicht`). Für mittelgroße und große Gesellschaften gilt § 278 nicht, das Ergebnis ist `none` (nicht geregelt: es gilt § 277 ohne die Maßgabe).
    @key 10001702/p278/abs1/satz1, 10001702/p278/abs1/satz3 -/
def kleineEinzureichen (klasse : Klasse) (gesetzlicherAufsichtsrat : Bool) (u : KleineUnterlage) : Option Bool :=
  if klasse == Klasse.klein || klasse == Klasse.kleinst then
    some (match u with
      | .bilanz => true
      | .anhang => klasse == Klasse.klein
      | .angabenNach242Abs1Satz1 => klasse == Klasse.klein
      | .bestaetigungsvermerk => abschlussPruefungspflicht true true false gesetzlicherAufsichtsrat klasse)
  else none

theorem offenlegung_kleine_beispiele :
    kleineEinzureichen .klein false .bilanz = some true ∧ kleineEinzureichen .klein false .anhang = some true ∧ kleineEinzureichen .kleinst false .anhang = some false ∧
    kleineEinzureichen .kleinst false .angabenNach242Abs1Satz1 = some false ∧ kleineEinzureichen .klein false .bestaetigungsvermerk = some false ∧
    kleineEinzureichen .klein true .bestaetigungsvermerk = some true ∧ kleineEinzureichen .kleinst true .bestaetigungsvermerk = some true ∧
    kleineEinzureichen .kleinst false .bilanz = some true ∧
    kleineEinzureichen .mittel false .bilanz = none ∧ kleineEinzureichen .gross true .bestaetigungsvermerk = none := by decide

/-- Die Gliederungsebene eines Bilanzpostens (§ 224 Abs 2 und 3). -/
inductive Ebene where
  /-- mit Buchstaben versehen (A, B, C). -/
  | buchstabe
  /-- mit römischen Zahlen versehen (I, II, III). -/
  | roemischeZahl
  /-- mit arabischen Zahlen versehen (1, 2, 3) oder eine weitere Unterteilung. -/
  | arabischeZahl
  deriving DecidableEq, Repr

/-- § 278 Abs 1 Satz 2: Die offenzulegende Bilanz braucht nur die in § 224 Abs 2 und 3 mit Buchstaben und römischen Zahlen versehenen Posten zu enthalten; Posten mit arabischen Zahlen sind entbehrlich
    (ob sie zulässig sind, sagt der Satz nicht; `false` heißt nur: nicht erforderlich). Bei den Posten nach § 224 Abs 2 B II und Abs 3 C sind alle zusammengefassten Beträge mit einer Restlaufzeit von mehr als einem Jahr
    gesondert anzugeben (`gesondertAnzugeben`).
    @key 10001702/p278/abs1/satz2 -/
def postenMussEnthaltenSein : Ebene → Bool
  | .buchstabe => true
  | .roemischeZahl => true
  | .arabischeZahl => false

/-- Ob ein zusammengefasster Betrag mit der angegebenen Restlaufzeit in Monaten gesondert anzugeben ist: bei mehr als einem Jahr (mehr als zwölf Monaten); genau ein Jahr genügt nicht. -/
def gesondertAnzugeben (restlaufzeitMonate : Nat) : Bool := 12 < restlaufzeitMonate

theorem offenlegung_posten_beispiele :
    postenMussEnthaltenSein .buchstabe = true ∧ postenMussEnthaltenSein .roemischeZahl = true ∧ postenMussEnthaltenSein .arabischeZahl = false ∧
    gesondertAnzugeben 12 = false ∧ gesondertAnzugeben 13 = true ∧ gesondertAnzugeben 0 = false := by decide


/-- Hand-Mutanten-Ergänzung: Fristen je Unterlage bei nicht eingeschränkter Einreichung, Erklärer und Fristwahrung mit Vorläufigkeit. -/
theorem offenlegung_mutationstest :
    frist false .aufsichtsratsbericht = .binnenNeunMonaten ∧ frist false .corporateGovernanceBericht = .binnenNeunMonaten ∧
    erklaererGenuegt false .gesetzlicherVertreterFuerAlle = some true ∧ erklaererGenuegt false .gesetzlicherVertreterImNamenDerUebrigen = some true ∧
    fristwahrung ⟨2026, 12, 31⟩ ⟨2027, 9, 30⟩ true = .ja ∧ fristwahrung ⟨2026, 12, 31⟩ ⟨2027, 10, 1⟩ true = .nein ∧
    fristwahrung ⟨2026, 12, 31⟩ ⟨2027, 9, 30⟩ false = .ja := by decide +kernel

end AustrianLawLean.UGB.OffenlegungJahresabschluss
