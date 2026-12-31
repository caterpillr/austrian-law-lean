import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Meldegesetz 1991: Wohnung, Hauptwohnsitz, Ausnahmen, An- und Abmeldung, Beherbergung (§§ 1 bis 5, 7, 11, 22 MeldeG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. MeldeG § 1 (`NOR40247577`), § 3
(`NOR40257117`), § 4 (`NOR40257118`), § 11 (`NOR40257120`), § 22 (`NOR40257125`); § 2 (`NOR40231598`)
und § 5 (`NOR40247580`) in der geltenden Fassung am 10. Dezember 2026;
§ 7 (`NOR40205592`) in der geltenden Fassung am 31. Dezember 2026.

Zitate:
* **§ 1 Abs 3 Satz 1 MeldeG** (`NOR40247577`): „Beherbergungsbetriebe sind Unterkunftsstätten, die unter der Leitung
  oder Aufsicht des Unterkunftgebers oder eines von diesem Beauftragten stehen und zur
  entgeltlichen oder unentgeltlichen Unterbringung von Gästen zu vorübergehendem Aufenthalt bestimmt
  sind.“
* **§ 1 Abs 4 MeldeG** (`NOR40247577`): „Wohnungen sind Unterkünfte, soweit es sich nicht um Beherbergungsbetriebe
  handelt. Fahrzeuge und Zelte gelten dann als Wohnung, wenn sie im Gebiet derselben Gemeinde länger
  als drei Tage als Unterkunft dienen.“
* **§ 1 Abs 7 MeldeG** (`NOR40247577`): „Der Hauptwohnsitz eines Menschen ist an jener Unterkunft begründet, an der
  er sich in der erweislichen oder aus den Umständen hervorgehenden Absicht niedergelassen hat,
  diese zum Mittelpunkt seiner Lebensbeziehungen zu machen; trifft diese sachliche Voraussetzung bei
  einer Gesamtbetrachtung der beruflichen, wirtschaftlichen und gesellschaftlichen
  Lebensbeziehungen eines Menschen auf mehrere Wohnsitze zu, so hat er jenen als Hauptwohnsitz zu
  bezeichnen, zu dem er das überwiegende Naheverhältnis hat.“
* **§ 1 Abs 8 MeldeG** (`NOR40247577`): „Für den Mittelpunkt der Lebensbeziehungen eines Menschen sind
  insbesondere folgende Kriterien maßgeblich: Aufenthaltsdauer, Lage des Arbeitsplatzes oder der
  Ausbildungsstätte, Ausgangspunkt des Weges zum Arbeitsplatz oder zur Ausbildungsstätte, Wohnsitz
  der übrigen, insbesondere der minderjährigen Familienangehörigen und der Ort, an dem sie ihrer
  Erwerbstätigkeit nachgehen, ausgebildet werden oder die Schule oder den Kindergarten besuchen,
  Funktionen in öffentlichen und privaten Körperschaften.“
* **§ 2 Abs 1 MeldeG** (`NOR40231598`): „Wer in einer Wohnung oder in einem Beherbergungsbetrieb Unterkunft nimmt oder
  eine solche Unterkunft aufgibt, ist zu melden.“
* **§ 2 Abs 2 MeldeG** (`NOR40231598`): „Nicht zu melden sind 1. Menschen, denen in einer Wohnung nicht länger als drei
  Tage Unterkunft gewährt wird; 2. ausländische Staatsoberhäupter, Regierungsmitglieder und diesen
  vergleichbare Persönlichkeiten sowie deren Begleitpersonen; 3. Fremde, die im Besitz eines gemäß § 5
  des Amtssitzgesetzes – ASG, BGBl. I Nr. 54/2021, vom Bundesminister für europäische und internationale
  Angelegenheiten ausgestellten gültigen Lichtbildausweises sind, soweit sie in Wohnungen Unterkunft
  nehmen; 4. Menschen, die auf Grund einer Entscheidung oder Verfügung eines ordentlichen Gerichtes oder
  einer Verwaltungsbehörde angehalten werden.“
* **§ 2 Abs 3 MeldeG** (`NOR40231598`): „Sofern sie nach den Bestimmungen dieses Bundesgesetzes schon anderswo gemeldet
  sind, sind Menschen nicht zu melden, 1. denen in einer Wohnung nicht länger als zwei Monate
  unentgeltlich Unterkunft gewährt wird; 2. die als Pfleglinge in einer Krankenanstalt aufgenommen sind;
  3. die als Minderjährige in Kinder-, Schüler-, Studenten-, Jugend- oder Sportheimen untergebracht sind;
  4. die als Angehörige des Bundesheeres, der Bundespolizei, der Justizwache oder die im Rahmen eines
  Katastrophenhilfsdienstes in einer Gemeinschaftsunterkunft untergebracht sind.“
* **§ 3 Abs 1 MeldeG** (`NOR40257117`): „Wer in einer Wohnung Unterkunft nimmt, ist innerhalb von drei Tagen danach
  bei der Meldebehörde anzumelden.“
* **§ 3 Abs 3 Satz 2 MeldeG** (`NOR40257117`): „Erfolgt die Anmeldung mit Hauptwohnsitz und ist der zu Meldende
  bereits im Bundesgebiet mit Hauptwohnsitz angemeldet, so ist die Abmeldung oder Ummeldung (§ 11
  Abs. 4) für diese Unterkunft gleichzeitig bei der nunmehr für den Hauptwohnsitz zuständigen
  Meldebehörde vorzunehmen.“
* **§ 4 Abs 1 MeldeG** (`NOR40257118`): „Wer seine Unterkunft in einer Wohnung aufgibt, ist innerhalb von drei
  Tagen davor oder danach bei der Meldebehörde abzumelden.“
* **§ 5 Abs 1 Satz 1 MeldeG** (`NOR40247580`): „Wer als Gast in einem Beherbergungsbetrieb Unterkunft nimmt, hat sich
  unverzüglich, jedenfalls aber innerhalb von 24 Stunden nach dem Eintreffen im Beherbergungsbetrieb
  anzumelden.“
* **§ 5 Abs 2 MeldeG** (`NOR40247580`): „Ungeachtet des Abs. 1 unterliegt der Meldepflicht gemäß §§ 3 f, wer in einem
  Beherbergungsbetrieb länger als zwei Monate Unterkunft nimmt, spätestens am dritten Tag nach Ablauf
  der zwei Monate.“
* **§ 5 Abs 3 MeldeG** (`NOR40247580`): „Menschen, die in einem familiären Verbund leben, unterliegen nicht der
  Meldepflicht gemäß Abs. 1, wenn sich zumindest ein Gast gemäß Abs. 1 anmeldet und zu seinen
  Mitreisenden Vor- und Familiennamen und Geburtsdatum angibt. Ebenso sind Menschen einer mindestens
  acht Gäste umfassenden Reisegruppe mit Ausnahme des Reiseleiters von der Meldepflicht gemäß Abs. 1
  ausgenommen, wenn der Reiseleiter dem Unterkunftgeber oder dessen Beauftragten eine Sammelliste, […]
  bei der Unterkunftnahme vorlegt und mit seiner Unterschrift die Richtigkeit der Angaben bestätigt.
  Letzteres gilt nur, wenn die Reisegruppe nicht länger als zwei Wochen gemeinsam im selben
  Beherbergungsbetrieb Unterkunft nimmt.“
* **§ 11 Abs 4 MeldeG** (`NOR40257120`): „Eine Ummeldung hat innerhalb eines Monates zu erfolgen, wenn sich ohne
  Zusammenhang mit einem Reklamationsverfahren (§ 17) die Wohnsitzqualität eines bestehenden
  Wohnsitzes ändert, indem der Hauptwohnsitz zu einem weiteren Wohnsitz oder ein weiterer Wohnsitz
  zu einem Hauptwohnsitz geändert wird.“
* **§ 22 Abs 1 MeldeG** (`NOR40257125`, Auszug): „Wer 1. die ihn treffende Meldepflicht nach den §§ 3, 4, 5 oder 6
  nicht erfüllt oder […] begeht eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 726 Euro,
  im Wiederholungsfall mit Geldstrafe bis zu 2 180 Euro, zu bestrafen.“

* **§ 7 Abs 1 bis 3 MeldeG** (`NOR40205592`): „(1) Die Meldepflicht trifft den Unterkunftnehmer. (2) Die Meldepflicht für einen Minderjährigen trifft, wem dessen Pflege und Erziehung zusteht. Nimmt ein Minderjähriger nicht bei oder mit einem solchen Menschen Unterkunft, trifft die Meldepflicht den Unterkunftgeber. (3) Die Meldepflicht für einen volljährigen entscheidungsunfähigen Menschen trifft seinen gesetzlichen Vertreter (§ 1034 ABGB), wenn sie in dessen Wirkungsbereich fällt. Nimmt der vertretene Mensch nicht bei oder mit dem gesetzlichen Vertreter Unterkunft, trifft die Meldepflicht den Unterkunftgeber.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "MeldeG §1" --gericht Vwgh`.
* **VwGH Ra 2023/10/0399** (ECLI:AT:VWGH:2025:RA2023100399.L01, MeldeG § 1 Abs 7, Stammrechtssatz GRS wie 2009/03/0039), im Wortlaut: »Die Aufrechterhaltung eines Hauptwohnsitzes bei (vorübergehender) Ortsabwesenheit hängt davon ab, ob der Lebensmittelpunkt am (behaupteten) Hauptwohnsitz auch während dieser Zeit erhalten bleibt«. Ob das der Fall ist, lässt sich nach demselben Rechtssatz »nur aus einer kombinierten Betrachtung von objektiven und subjektiven Kriterien« beurteilen. Das
  Modell nimmt den Mittelpunkt der Lebensbeziehungen deshalb als Parameter.
* **VwGH Ro 2024/02/0001** (ECLI:AT:VWGH:2024:RO2024020001.J02, MeldeG § 1 Abs 7 und 8): Für den Mittelpunkt der Lebensinteressen nach § 45 Abs 4 StVO bleibt »für die Differenzierung zwischen den
  Lebensinteressen nach § 45 Abs. 4 StVO 1960 und den Lebensbeziehungen nach § 1 Abs. 7 und 8 MeldeG
  1991 kein Raum« (Anwendung des Begriffs in einem anderen Gesetz, nicht modelliert).

Abgefragt für § 2 und § 5: `ris.py judikatur "MeldeG §2" --gericht Vwgh` (29 Treffer), `"MeldeG §2 Abs2"` (7) und
`"MeldeG §2 Abs3"` (5) mit Text; `"MeldeG §5" --gericht Vwgh` (ein Treffer zum MeldeG 1972, nicht einschlägig; zu § 5 in
der geltenden Fassung keine Rechtsprechung gefunden).
* **Rechtsprechungssatz: VwGH 98/02/0449, 29. 9. 2000** (ECLI:AT:VWGH:2000:1998020449.X01; Normen MeldeG § 2 Abs 3 Z 1, § 3 Abs 1, § 22 Abs 1 Z 1): Wer das Haus jeweils vor Erreichen der zwei Monate verlässt, gibt die Unterkunft damit für sich allein nicht auf (wie lange die Abwesenheit dauern darf, sagt der Rechtssatz nicht). »Der Umstand, dass er JEWEILS VOR ERREICHEN DER ZWEIMONATSFRIST das Haus verlassen habe, kann für sich allein im Sinn der angeführten Judikatur nicht als Aufgabe der Unterkunft gewertet werden. Eine Aufgabe der Unterkunft läge etwa dann vor, wenn aus den äußeren Umständen - etwa Entfernung der persönlichen Gegenstände des täglichen Gebrauches aus der Wohnung - hervorgekommen wäre, dass der Beschuldigte seine Beziehung zu der Unterkunft gänzlich gelöst hätte.« Derselbe Rechtssatz: »Es ist für die
  Beurteilung der Frage, ob eine Unterkunftnahme vorliegt, nicht erforderlich, dass die Unterkunft nehmende Person in den als
  Wohnung dienenden Räumen ihr Wohnbedürfnis ständig bzw. ununterbrochen befriedigt«. Im Modell: `mitUnterbrechung` mit der
  Wertung „aufgegeben“; `pendeln_vor_zwei_monaten` und `unterbrechung_hilft_nicht` (Anwendung: Das Erkenntnis entscheidet
  einen Einzelfall; die Rechnung als ein einziger Aufenthalt vom ersten Beginn bis zum letzten Ende ist die Lesart des Modells).
* **VwGH 2002/05/0929, 23. 9. 2002** (ECLI:AT:VWGH:2002:2002050929.X02; Normen MeldeG § 1 Abs 7, § 17 Abs 2 Z 2 und Abs 4, § 2 Abs 3 Z 2): »§ 2 Abs. 3 Z. 2 MeldeG 1991 steht nicht dem im Beschwerdefall gemäß § 17 Abs. 4 leg. cit. erfolgten
  Auftrag zur Ummeldung entgegen, weil erstere Bestimmung, wie sich aus dem Normzusammenhang ergibt, auf Aufenthalte in
  Krankenanstalten zugeschnitten ist, die bloß vorübergehend (und typischerweise nicht langfristig) sind.« Das betrifft das
  Reklamationsverfahren (nicht modelliert); `Personengruppe.pflegling` gibt den Satz im Docstring wieder; das Modell prüft die Dauer des Aufenthalts bei Z 2 nicht.
* **VwGH 2001/10/0209, 20. 12. 2004** (ECLI:AT:VWGH:2004:2001100209.X02; Normen u. a. MeldeG § 1 Abs 7, § 2 Abs 3 Z 3): »Der
  Umstand, dass Minderjährige in den in § 2 Abs. 3 Z 3 Meldegesetz 1991 genannten Fällen, so auch bei der Unterbringung in
  Jugendheimen, nicht zu melden sind, sofern sie schon anderswo gemeldet sind, bedeutet nicht, dass die Bestimmung des
  Hauptwohnsitzes nach dem Meldegesetz 1991 nach anderen Kriterien als den vorstehend dargelegten vorzunehmen wäre.« Im
  Modell hängt `hauptwohnsitz` nicht von der Meldung ab (keine Eingabe dazu).
* Quelle, kein eigener Rechtsprechungssatz: VwGH Ro 2016/01/0011, 17. 10. 2017 (ECLI:AT:VWGH:2017:RO2016010011.J08) nennt für Inhaftierte »eine Ausnahme von der allgemeinen Meldepflicht (§ 2 Abs. 2 Z 4 MeldeG)«, wie der Wortlaut.

## Befunde

* **Drei Tage, nicht mehr (`anmeldung_hoechstens_drei_tage_nach_einzug`):** Wer erst am vierten Tag
  nach dem Einzug anmeldet, ist verspätet und begeht eine Verwaltungsübertretung nach § 22 Abs 1 Z 1
  (bis 726 Euro, bei Wiederholung bis 2 180 Euro). Verschulden und Strafbemessung sind nicht
  modelliert.
* **Umzug mit Hauptwohnsitz (`ummeldung_abmeldung_mit_anmeldung`):** Wer mit Hauptwohnsitz umzieht,
  meldet die alte Wohnung nicht eigenständig innerhalb der Abmeldefrist ab, sondern gleichzeitig mit
  der Anmeldung (§ 3 Abs 3). Damit ist auch die Abmeldung spätestens drei Tage nach dem Einzug fällig.
* **Zelt und Fahrzeug erst ab dem vierten Tag (`wohnwagen_vier_tage`):** Ein Wohnwagen in derselben
  Gemeinde (nicht auf einem beaufsichtigten Camping- oder Wohnwagenplatz, der nach § 1 Abs 3 Satz 2 als
  Beherbergungsbetrieb gilt; im Modell `Unterkunft.beherbergungsbetrieb`) ist erst nach mehr als drei Tagen eine Wohnung (und damit meldepflichtig); ein Hotelzimmer
  nie (Beherbergungsbetrieb: keine Wohnung, aber eine Anmeldung als Gast nach § 5 MeldeG binnen
  24 Stunden, modelliert in `gastAnmeldung`; das Gästeverzeichnis nach § 10 ist nicht modelliert).
* **Hauptwohnsitz bei Gleichstand (`gleichstand_keine_eindeutige_antwort`):** Gibt es mehrere
  Wohnsitze mit Mittelpunkt der Lebensbeziehungen und gleichem Naheverhältnis, liefert das Gesetz
  keine eindeutige Antwort; das Modell gibt dann `gleichstand` zurück, nicht irgendeinen Wohnsitz.

* **Hauptwohnsitz für jede Liste (`keiner_iff`, `eindeutig_ueberwiegt`, `ohne_mittelpunkt_egal`):** Das Modell findet genau
  dann keinen Hauptwohnsitz, wenn an keinem Wohnsitz der Mittelpunkt der Lebensbeziehungen liegt. Nennt es einen Wohnsitz,
  dann liegt dort ein Mittelpunkt, und jeder andere Wohnsitz mit Mittelpunkt hat ein echt geringeres Naheverhältnis (das
  „überwiegende Naheverhältnis“ des § 1 Abs 7). Angefügte Wohnsitze ohne Mittelpunkt ändern das Ergebnis nie, wie hoch ihr
  Naheverhältnis auch ist, und das an jeder Stelle der Liste (`ohne_mittelpunkt_ueberall_egal`); die Reihenfolge der Aufzählung
  ändert das Ergebnis nie (`hauptwohnsitz_perm`).
* **Wer länger bleibt, wird nie frei (`laenger_bleibt_pflicht`):** Ist eine Unterkunftnahme zu melden, dann auch jede gleiche,
  die später endet. Die Ausnahmen nach der Dauer (§ 2 Abs 2 Z 1: drei Tage; Abs 3 Z 1: zwei Monate unentgeltlich) und § 1 Abs 4
  wirken nur für kurze Aufenthalte. Grenzen beidseitig: `drei_tage_grenze`, `zwei_monate_grenze` (am Monatsende klemmt die
  Frist: ab 31. Dezember reicht sie bis 28. Februar, Lesart).
* **Zwei Monate gelten nur mit anderer Meldung (`abs3_nur_mit_anderer_meldung`, `ohne_andere_meldung_drei_tage`):** Wer nicht
  schon anderswo gemeldet ist, kann sich auf keine Ausnahme des § 2 Abs 3 berufen; gehört er auch keiner der Gruppen des
  § 2 Abs 2 Z 2 bis 4 an (Staatsgast, Amtssitzausweis, Angehaltene), gilt für ihn in einer Wohnung allein die Grenze von drei
  Tagen.
* **Hin und her hilft nicht (`unterbrechung_hilft_nicht`, `pendeln_vor_zwei_monaten`):** Wer jeweils vor Ablauf von zwei Monaten
  wegfährt, gibt die Unterkunft damit nach VwGH 98/02/0449 „für sich allein“ nicht auf. Ohne Aufgabe ist das Ergebnis für
  alle Aufenthalte mit gültigen Tagen ab 1600 nie milder als bei getrennter Zählung: Ist ein Abschnitt für sich zu melden, ist es
  auch der ganze Aufenthalt (Abschnitte mit verschiedenen Angaben verbindet das Modell nicht); im Beispiel ist jeder
  Abschnitt kürzer als zwei Monate, der ganze Aufenthalt aber zu melden. Ob die Unterkunft aufgegeben wurde, ist eine Wertung
  (`aufgegeben`); bleibt sie offen, sagt das Modell `offen`.
* **Hotel: unverzüglich, 24 Stunden sind die äußerste Grenze (`nach_24_stunden_verspaetet`, `rechtzeitig_nur_unverzueglich`,
  `gast_24_stunden_grenze`):** Nach mehr als 24 Stunden ist die Anmeldung immer verspätet; innerhalb davon nur rechtzeitig, wenn sie
  unverzüglich war (Wertung). **Lesart** von „unverzüglich, jedenfalls aber innerhalb von 24 Stunden“ (keine Rechtsprechung zu § 5
  gefunden); ob eine verspätete Anmeldung strafbar ist (Verschulden, § 22), ist nicht modelliert.
* **Die Nachfrist des § 5 Abs 2 reicht über die Frist des § 3 Abs 1 hinaus (`wohnung_ohne_nachfrist`,
  `langzeitgast_grenze`):** Für jedes gültige Datum ab 1600 gilt (Rechnung; Lesart: § 3 Abs 1 läuft in der Wohnung ab der
  Unterkunftnahme, das gilt sicher nur für den, der dort von Anfang an meldepflichtig ist): Wer sich an dem Tag meldet, den § 5 Abs 2 dem Hotelgast lässt
  (der dritte Tag nach Ablauf der zwei Monate), wäre in einer Wohnung nach § 3 Abs 1 verspätet. Ob § 5 Abs 2 sinngemäß gilt,
  wenn sich ein unentgeltlicher Aufenthalt in einer Wohnung erst nachträglich über zwei Monate verlängert, sagt das Gesetz nicht.
* **Reisegruppe (`reisegruppe_grenzen`, `reiseleiter_meldet_sich`):** Ab acht Gästen, mit Sammelliste und höchstens zwei Wochen
  (14 Tage, Lesart) sind die Mitglieder von der Anmeldung nach § 5 Abs 1 ausgenommen; für den Reiseleiter gilt diese Ausnahme
  nie.
* **Brücke (`fahrzeug_wie_istWohnung`):** `meldepflicht` und `istWohnung` zählen die drei Tage des § 1 Abs 4 gleich.
* **Offen-Ausgänge (`meldepflicht_monoton_exakt`, `gastAnmeldung_monoton_exakt`, `mitUnterbrechung_monoton`):** Wer eine
  offene Wertung entscheidet, ändert nie ein entschiedenes Ergebnis; bei „unentgeltlich“ und „unverzüglich“ ist ein offenes
  Ergebnis genau dann offen, wenn die beiden Entscheidungen verschieden ausgehen (Schnittstelle `Grundlagen.WertungSchnittstelle`).

**Annahmen:** (1) Zeitpunkte sind ganze Tage seit einem beliebigen Bezugstag; „innerhalb von drei
Tagen danach“ heißt „höchstens 3 Tage nach dem Tag der Unterkunftnahme“, die Fristberechnung nach dem
AVG (Beginn am Folgetag) ist nicht modelliert. (2) „Mittelpunkt der Lebensbeziehungen“ und
„überwiegendes Naheverhältnis“ (Gesamtbetrachtung nach Abs 8) sind Parameter; das Naheverhältnis ist
eine natürliche Zahl, bei der eine größere Zahl ein überwiegendes Naheverhältnis bedeutet.
(3) Dauern (§ 2, § 5 Abs 2) zählen vom Tag der Unterkunftnahme bis zum Tag der Aufgabe in Kalendertagen; „nicht länger als
drei Tage“ heißt höchstens drei Tage danach, „nicht länger als zwei Monate“ höchstens bis zum Tag, der zwei Monate später durch
seine Zahl entspricht (fehlt er: letzter Tag des Monats). Das MeldeG regelt die Zählung nicht selbst (Lesart). (4) Für ein
Fahrzeug oder Zelt nimmt `Aufnahme` an, dass es die ganze Zeit in derselben Gemeinde als Unterkunft dient. (5) „unentgeltlich“
(§ 2 Abs 3 Z 1), „unverzüglich“ (§ 5 Abs 1) und die Aufgabe der Unterkunft sind Wertungen (`Grundlagen.Wertung.Wertung`) ohne
Voreinstellung. (6) Die Personengruppen des § 2 Abs 2 Z 2 bis 4 und Abs 3 Z 2 bis 4 schließen einander im Modell aus
(eine Gruppe je Person). (7) Die Tage einer `Aufnahme` sind gültige Daten ab dem 1. Jänner 2000 (die Tageszählung
`Grundlagen.Datum.toTag` beginnt dort), und die Unterkunftnahme liegt nicht nach ihrer Aufgabe. `meldepflicht` prüft das
nicht: Für Daten vor 2000 oder ein Ende vor dem Beginn ist das Ergebnis ohne Bedeutung (etwa `kurzaufenthalt`).

## Nicht modelliert

* Meldung vor der Unterkunftnahme (das Gesetz sagt „danach“; das Modell gibt `vorUnterkunftnahme`
  zurück, keine Bewertung), das Gästeverzeichnis (§ 10), Meldung
  Obdachloser (§ 6), Unterkunftgeberbestätigung, Meldezettel und Urkunden (§ 3 Abs 2, 3 Satz 1),
  E-ID-Meldung, die Meldung Minderjähriger über die E-ID (§ 3 Abs 1b), § 7 Abs 4 bis 6.
* Was eine Unterkunftnahme ist: `meldepflicht` setzt sie voraus. VwGH 94/08/0188, 5. 9. 1995
  (ECLI:AT:VWGH:1995:1994080188.X01, Normen u. a. MeldeG 1991 § 2 Abs 2 Z 1, ergangen zu § 27 AlVG): „In der bloßen regelmäßigen
  Nächtigung kann keine der Befriedigung des Wohnbedürfnisses dienende Unterkunftnahme iSd Meldevorschriften erblickt werden“.
* § 2 Abs 4 (Anmeldung an der Adresse einer Betreuungseinrichtung zum Schutz vor Gefährdung) und die Frage, ab wann die
  Meldepflicht besteht, wenn ein Aufenthalt erst nachträglich länger als drei Tage oder zwei Monate dauert. `anmeldung` und
  die Funktionen zu § 3 nehmen die Meldepflicht als gegeben; `meldepflicht` sagt, ob sie besteht.
* Zu § 5: der Inhalt der Anmeldung (Angaben, Reisedokument, Unterschrift), die Abmeldung durch Eintrag im Gästeverzeichnis
  (§ 5 Abs 1 Satz 3, § 10), die Pflichten des Unterkunftgebers, was ein „familiärer Verbund“ ist (Parameter), und ob der
  Reiseleiter zu den acht Gästen zählt (Parameter).
* Die Strafausschließungsgründe des § 22: Abs 3 (Tat fällt in die Zuständigkeit der Gerichte), Abs 4
  (Mitteilung des Unterkunftgebers bei nahen Angehörigen) und Abs 5 (Richtigstellung binnen eines
  Monats nach Auskunft im Zusammenhang mit einer Wohnsitzerklärung). `hoechststrafeCent` sagt nur,
  was bei einer Strafbarkeit der Höchstrahmen ist.
* Weitere Strafbestimmungen (§ 22 Abs 2 und 2a), Reklamationsverfahren (§ 17), Datenänderungen
  (§ 11 Abs 1 bis 3), Verschulden, Verjährung und Anonymverfügung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 5, 7, 11, 22 MeldeG, VwGH Ra 2023/10/0399, VwGH 98/02/0449 | `anmeldung_hoechstens_drei_tage_nach_einzug`, `ummeldung_abmeldung_mit_anmeldung`, `keiner_iff`, `eindeutig_ueberwiegt`, `laenger_bleibt_pflicht`, `pendeln_vor_zwei_monaten`, `wohnung_ohne_nachfrist`

namespace AustrianLawLean.MeldeG.Meldepflicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

/-! ## § 1: Wohnung und Hauptwohnsitz -/

/-- Art der Unterkunft (§ 1 Abs 3 und 4 MeldeG). -/
inductive Unterkunft where
  /-- Eine Unterkunft, die kein Beherbergungsbetrieb, Fahrzeug oder Zelt ist (Wohnung, Zimmer). -/
  | raum
  /-- Beherbergungsbetrieb (§ 1 Abs 3): Hotel, Pension, Schutzhütte, beaufsichtigter Campingplatz. -/
  | beherbergungsbetrieb
  /-- Fahrzeug oder Zelt (§ 1 Abs 4 Satz 2), etwa ein Wohnwagen. -/
  | fahrzeugOderZelt
  deriving DecidableEq, Repr

/-- § 1 Abs 4: Wohnungen sind Unterkünfte, soweit es sich nicht um Beherbergungsbetriebe handelt;
    Fahrzeuge und Zelte gelten als Wohnung, wenn sie im Gebiet derselben Gemeinde länger als drei
    Tage als Unterkunft dienen (`tageInGemeinde` Tage). -/
def istWohnung (u : Unterkunft) (tageInGemeinde : Nat) : Bool :=
  match u with
  | .raum => true
  | .beherbergungsbetrieb => false
  | .fahrzeugOderZelt => 3 < tageInGemeinde

/-- Ein Wohnsitz (§ 1 Abs 6) einer Person, mit den Parametern zu § 1 Abs 7. -/
structure Wohnsitz where
  /-- Kennung des Wohnsitzes. -/
  id : Nat
  /-- Parameter: Die sachliche Voraussetzung des Abs 7 (Absicht, die Unterkunft zum Mittelpunkt der
      Lebensbeziehungen zu machen) trifft zu. -/
  mittelpunkt : Bool
  /-- Parameter: Naheverhältnis bei der Gesamtbetrachtung nach Abs 7 und 8 (Aufenthaltsdauer,
      Arbeitsplatz, Familie usw.); größer heißt überwiegend. -/
  naheverhaeltnis : Nat
  deriving DecidableEq, Repr

/-- Ergebnis der Bestimmung des Hauptwohnsitzes. -/
inductive Hauptwohnsitz where
  /-- Kein Wohnsitz erfüllt die Voraussetzung des Abs 7 (kein Hauptwohnsitz im Inland feststellbar). -/
  | keiner
  /-- Der Wohnsitz mit der angegebenen Kennung ist der Hauptwohnsitz. -/
  | eindeutig (id : Nat)
  /-- Mehrere Wohnsitze haben das gleiche, höchste Naheverhältnis; Abs 7 entscheidet das nicht. -/
  | gleichstand
  deriving DecidableEq, Repr

/-- § 1 Abs 7: Unter den Wohnsitzen, an denen der Mittelpunkt der Lebensbeziehungen liegt, ist der
    mit dem überwiegenden Naheverhältnis der Hauptwohnsitz. -/
def hauptwohnsitz (ws : List Wohnsitz) : Hauptwohnsitz :=
  let kandidaten := ws.filter (·.mittelpunkt)
  let hoechstes := kandidaten.foldl (fun m w => max m w.naheverhaeltnis) 0
  match kandidaten.filter (·.naheverhaeltnis == hoechstes) with
  | [] => .keiner
  | [w] => .eindeutig w.id
  | _ => .gleichstand

/-- Befund: Ohne einen Wohnsitz mit Mittelpunkt der Lebensbeziehungen gibt es keinen Hauptwohnsitz. -/
theorem kein_mittelpunkt_kein_hauptwohnsitz :
    hauptwohnsitz [{ id := 1, mittelpunkt := false, naheverhaeltnis := 9 },
                   { id := 2, mittelpunkt := false, naheverhaeltnis := 5 }] = .keiner := by
  decide

/-- Befund: Bei Gleichstand ist der Hauptwohnsitz nicht eindeutig bestimmt. -/
theorem gleichstand_keine_eindeutige_antwort :
    hauptwohnsitz [{ id := 1, mittelpunkt := true, naheverhaeltnis := 7 },
                   { id := 2, mittelpunkt := true, naheverhaeltnis := 7 }] = .gleichstand := by
  decide

/-- Beispiele (jeder Ausgang): Wohnung in Wien (Arbeitsplatz, Partnerin) gegen Ferienhaus im
    Burgenland; ein Wohnsitz ohne Mittelpunkt wird nie Hauptwohnsitz, auch mit höherem Wert. -/
example :
    hauptwohnsitz [{ id := 1, mittelpunkt := true, naheverhaeltnis := 8 },
                   { id := 2, mittelpunkt := true, naheverhaeltnis := 3 }] = .eindeutig 1 ∧
    hauptwohnsitz [{ id := 1, mittelpunkt := false, naheverhaeltnis := 8 },
                   { id := 2, mittelpunkt := true, naheverhaeltnis := 3 }] = .eindeutig 2 ∧
    hauptwohnsitz [] = .keiner := by
  decide

/-- Befund: Ein Wohnwagen ist in derselben Gemeinde erst nach mehr als drei Tagen eine Wohnung, ein
    Beherbergungsbetrieb nie, ein Zimmer sofort. -/
theorem wohnwagen_vier_tage :
    istWohnung .fahrzeugOderZelt 3 = false ∧ istWohnung .fahrzeugOderZelt 4 = true ∧
    istWohnung .beherbergungsbetrieb 100 = false ∧ istWohnung .raum 0 = true := by
  decide

/-! ## §§ 3, 4: Anmeldung und Abmeldung -/

/-- Lage einer Anmeldung zur Frist des § 3 Abs 1 MeldeG. -/
inductive Anmeldung where
  /-- Die Anmeldung erfolgt höchstens drei Tage nach der Unterkunftnahme. -/
  | rechtzeitig
  /-- Die Anmeldung erfolgt mehr als drei Tage nach der Unterkunftnahme. -/
  | verspaetet
  /-- Die Anmeldung erfolgt vor der Unterkunftnahme. Das Gesetz sagt „danach“; das Modell trifft
      dazu keine Aussage. -/
  | vorUnterkunftnahme
  deriving DecidableEq, Repr

/-- § 3 Abs 1 MeldeG: Wer in einer Wohnung Unterkunft nimmt (Tag `nahme`), ist innerhalb von drei
    Tagen danach anzumelden (Tag `meldung`). -/
def anmeldung (nahme meldung : Nat) : Anmeldung :=
  if meldung < nahme then .vorUnterkunftnahme
  else if meldung ≤ nahme + 3 then .rechtzeitig
  else .verspaetet

/-- § 4 Abs 1 MeldeG: Wer die Unterkunft in einer Wohnung aufgibt (Tag `aufgabe`), ist innerhalb
    von drei Tagen davor oder danach abzumelden (Tag `meldung`). -/
def abmeldungRechtzeitig (aufgabe meldung : Nat) : Bool :=
  aufgabe ≤ meldung + 3 && meldung ≤ aufgabe + 3

/-- Befund: Eine rechtzeitige Anmeldung liegt nie mehr als drei Tage nach der Unterkunftnahme. -/
theorem anmeldung_hoechstens_drei_tage_nach_einzug (n m : Nat)
    (h : anmeldung n m = .rechtzeitig) : m ≤ n + 3 := by
  unfold anmeldung at h
  by_cases h1 : m < n
  · simp [h1] at h
  · by_cases h2 : m ≤ n + 3
    · exact h2
    · simp [h1, h2] at h

/-- Beispiele (jeder Ausgang): Einzug an Tag 10: Anmeldung an Tag 13 rechtzeitig, an Tag 14
    verspätet, an Tag 9 vor der Unterkunftnahme; Auszug an Tag 10: Abmeldung zwischen Tag 7 und Tag 13
    rechtzeitig, Tag 6 und Tag 14 nicht. -/
example :
    anmeldung 10 13 = .rechtzeitig ∧ anmeldung 10 14 = .verspaetet ∧
    anmeldung 10 9 = .vorUnterkunftnahme ∧
    abmeldungRechtzeitig 10 7 = true ∧ abmeldungRechtzeitig 10 13 = true ∧
    abmeldungRechtzeitig 10 6 = false ∧ abmeldungRechtzeitig 10 14 = false := by
  decide

/-- Ein Umzug in eine neue Wohnung (Tage seit einem Bezugstag). -/
structure Umzug where
  /-- Tag der Unterkunftnahme in der neuen Wohnung. -/
  einzug : Nat
  /-- Tag der Aufgabe der alten Wohnung. -/
  auszug : Nat
  /-- Tag der Anmeldung der neuen Wohnung. -/
  anmeldungTag : Nat
  /-- Tag der Abmeldung der alten Wohnung (bei Ummeldung gleichzeitig mit der Anmeldung). -/
  abmeldungTag : Nat
  deriving DecidableEq, Repr

/-- Hat der Umzug die Meldepflichten erfüllt? Die neue Wohnung ist innerhalb von drei Tagen nach
    dem Einzug anzumelden (§ 3 Abs 1). Die alte Wohnung ist innerhalb von drei Tagen davor oder
    danach abzumelden (§ 4 Abs 1); erfolgt die Anmeldung mit Hauptwohnsitz und war die Person
    bereits mit Hauptwohnsitz im Bundesgebiet angemeldet (`ummeldung`), ist die Abmeldung oder
    Ummeldung gleichzeitig mit der Anmeldung vorzunehmen (§ 3 Abs 3 Satz 2). -/
def umzugErfuellt (ummeldung : Bool) (u : Umzug) : Bool :=
  anmeldung u.einzug u.anmeldungTag == .rechtzeitig
    && (if ummeldung then u.abmeldungTag == u.anmeldungTag
        else abmeldungRechtzeitig u.auszug u.abmeldungTag)

/-- Befund: Bei einem Umzug mit Hauptwohnsitz (Ummeldung) liegt auch die Abmeldung der alten Wohnung
    höchstens drei Tage nach dem Einzug in die neue, und sie liegt am selben Tag wie die Anmeldung. -/
theorem ummeldung_abmeldung_mit_anmeldung (u : Umzug) (h : umzugErfuellt true u = true) :
    u.abmeldungTag = u.anmeldungTag ∧ u.abmeldungTag ≤ u.einzug + 3 := by
  simp only [umzugErfuellt, ↓reduceIte, Bool.and_eq_true, beq_iff_eq] at h
  obtain ⟨h1, h2⟩ := h
  exact ⟨h2, h2 ▸ anmeldung_hoechstens_drei_tage_nach_einzug _ _ h1⟩

/-- Beispiele (jeder Ausgang): Einzug an Tag 10, Auszug an Tag 9. Ummeldung am Tag 12 für beide
    Wohnungen erfüllt die Pflichten; Abmeldung der alten Wohnung erst an Tag 20 nicht. Ohne
    Ummeldung gilt § 4 Abs 1 für die Abmeldung: sie liegt höchstens drei Tage vor oder nach dem
    Auszug (Tag 11 ja, Tag 20 nein), und die Anmeldung an Tag 14 ist verspätet. Bei Ummeldung kommt es
    auf den Auszugstag nicht an (§ 3 Abs 3 Satz 2 verlangt nur Gleichzeitigkeit mit der Anmeldung):
    Auszug an Tag 1, Einzug an Tag 100, gemeinsame Meldung an Tag 102 genügt. -/
example :
    umzugErfuellt true { einzug := 10, auszug := 9, anmeldungTag := 12, abmeldungTag := 12 } = true ∧
    umzugErfuellt true { einzug := 10, auszug := 9, anmeldungTag := 12, abmeldungTag := 20 } = false ∧
    umzugErfuellt true { einzug := 100, auszug := 1, anmeldungTag := 102, abmeldungTag := 102 }
      = true ∧
    umzugErfuellt false { einzug := 10, auszug := 9, anmeldungTag := 12, abmeldungTag := 11 } = true ∧
    umzugErfuellt false { einzug := 10, auszug := 9, anmeldungTag := 12, abmeldungTag := 20 }
      = false ∧
    umzugErfuellt false { einzug := 10, auszug := 9, anmeldungTag := 14, abmeldungTag := 11 }
      = false := by
  decide

/-- Beispiel (Review PR #880, Mutant: Abmeldefrist wird vom Auszugstag gezählt, nicht vom Einzugstag): Ohne Ummeldung
    zählt § 4 Abs 1 ab dem Auszug. Auszug an Tag 50, Einzug an Tag 100: Eine Abmeldung an Tag 52 ist rechtzeitig (zwei
    Tage nach dem Auszug), an Tag 100 nicht (50 Tage danach), obwohl sie dann am Einzugstag liegt. -/
example :
    umzugErfuellt false { einzug := 100, auszug := 50, anmeldungTag := 102, abmeldungTag := 52 } = true ∧
    umzugErfuellt false { einzug := 100, auszug := 50, anmeldungTag := 102, abmeldungTag := 100 } = false := by
  decide

/-! ## § 11 Abs 4 und § 22: Ummeldung bei geänderter Wohnsitzqualität, Strafe -/

/-- § 11 Abs 4 MeldeG: Ändert sich die Wohnsitzqualität (Hauptwohnsitz wird weiterer Wohnsitz oder
    umgekehrt), hat die Ummeldung „innerhalb eines Monates zu erfolgen“: bis zum Tag, der dem Tag der Änderung einen Monat später entspricht. Ob ein
    Ende an einem freien Tag rückt, sagt das Gesetz nicht (`offen` bis zum spätesten Ende der Verschiebung). -/
def ummeldungQualitaetRechtzeitig (k : Fristkalender) (aenderung ummeldung : Datum) : Wertung :=
  inFristVerschiebungOffen k (aenderung.plusMonate 1) ummeldung

/-- § 22 Abs 1 MeldeG: Höchstbetrag der Geldstrafe in Cent bei Nichterfüllung der Meldepflicht nach
    §§ 3, 4, 5 oder 6: 726 Euro, im Wiederholungsfall 2 180 Euro. -/
def hoechststrafeCent (wiederholung : Bool) : Nat :=
  if wiederholung then 218000 else 72600

/-- Befund: Die Höchststrafe im Wiederholungsfall ist nie niedriger als beim ersten Mal. -/
theorem wiederholung_nie_milder : hoechststrafeCent false ≤ hoechststrafeCent true := by
  decide

/-- Beispiele (beide Ausgänge): Die Ummeldung wegen geänderter Wohnsitzqualität am 10. März 2027 ist am 10. April (Samstag)
    noch, am 13. April nicht mehr rechtzeitig, am 12. April `offen`; die Strafobergrenze ist 726 bzw. 2 180 Euro. -/
example :
    ummeldungQualitaetRechtzeitig argKalender ⟨2027, 3, 10⟩ ⟨2027, 4, 10⟩ = .ja ∧
    ummeldungQualitaetRechtzeitig argKalender ⟨2027, 3, 10⟩ ⟨2027, 4, 12⟩ = .offen ∧
    ummeldungQualitaetRechtzeitig argKalender ⟨2027, 3, 10⟩ ⟨2027, 4, 13⟩ = .nein ∧
    hoechststrafeCent false = 72600 ∧ hoechststrafeCent true = 218000 := by
  decide

/-! ## § 7: Wer die Meldung machen muss -/

/-- Die Person, die Unterkunft nimmt, wie § 7 sie unterscheidet. -/
inductive Meldeperson where
  /-- Volljährig und entscheidungsfähig. -/
  | volljaehrig
  /-- Minderjährig; `beiSorge`: Die Person nimmt bei oder mit jemandem Unterkunft, dem Pflege und Erziehung zustehen. -/
  | minderjaehrig (beiSorge : Bool)
  /-- Volljährig und entscheidungsunfähig; `imWirkungsbereich`: Die Meldung fällt in den Wirkungsbereich der gesetzlichen
      Vertretung; `beiVertreter`: Unterkunft bei oder mit dem gesetzlichen Vertreter. -/
  | entscheidungsunfaehig (imWirkungsbereich beiVertreter : Bool)
  deriving DecidableEq, Repr

/-- Wen die Meldepflicht trifft. -/
inductive Meldender where
  | selbst
  | pflegeUndErziehung
  | gesetzlicherVertreter
  | unterkunftgeber
  /-- Der Text sagt es für diese Lage nicht: entscheidungsunfähig, die Meldung aber nicht im Wirkungsbereich der Vertretung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 7 Abs 1 bis 3 MeldeG.
    @key p7/abs1/satz1
    @key p7/abs2/satz1
    @key p7/abs2/satz2
    @key p7/abs3/satz1
    @key p7/abs3/satz2 -/
def meldender : Meldeperson → Meldender
  | .volljaehrig => .selbst
  | .minderjaehrig true => .pflegeUndErziehung
  | .minderjaehrig false => .unterkunftgeber
  | .entscheidungsunfaehig true true => .gesetzlicherVertreter
  | .entscheidungsunfaehig true false => .unterkunftgeber
  | .entscheidungsunfaehig false _ => .offen

/-- Jeder Ausgang des § 7: selbst, Pflege und Erziehung, Vertreter, Unterkunftgeber (beim Kind und beim Vertretenen), offen. -/
theorem meldender_beispiele :
    meldender .volljaehrig = .selbst ∧ meldender (.minderjaehrig true) = .pflegeUndErziehung ∧
    meldender (.minderjaehrig false) = .unterkunftgeber ∧
    meldender (.entscheidungsunfaehig true true) = .gesetzlicherVertreter ∧
    meldender (.entscheidungsunfaehig true false) = .unterkunftgeber ∧
    meldender (.entscheidungsunfaehig false true) = .offen ∧ meldender (.entscheidungsunfaehig false false) = .offen := by
  decide

/-! ## § 1 Abs 7: Hauptwohnsitz für jede Liste von Wohnsitzen -/

/-- Die Wohnsitze, an denen die sachliche Voraussetzung des § 1 Abs 7 (Mittelpunkt der Lebensbeziehungen) zutrifft
    (Hilfsbegriff zu `hauptwohnsitz`). -/
def kandidaten (ws : List Wohnsitz) : List Wohnsitz := ws.filter (·.mittelpunkt)

/-- Das höchste Naheverhältnis unter den Kandidaten (Hilfsbegriff zu `hauptwohnsitz`, 0 ohne Kandidaten). -/
def hoechstesNaheverhaeltnis (ws : List Wohnsitz) : Nat :=
  (kandidaten ws).foldl (fun m w => max m w.naheverhaeltnis) 0

/-- Die Kandidaten mit dem höchsten Naheverhältnis (Hilfsbegriff zu `hauptwohnsitz`). -/
def spitze (ws : List Wohnsitz) : List Wohnsitz :=
  (kandidaten ws).filter (·.naheverhaeltnis == hoechstesNaheverhaeltnis ws)

/-- Auswertung der Spitze: keiner, genau einer oder Gleichstand (Hilfsbegriff zu `hauptwohnsitz`). -/
def ausSpitze : List Wohnsitz → Hauptwohnsitz
  | [] => .keiner
  | [w] => .eindeutig w.id
  | _ => .gleichstand

/-- `hauptwohnsitz` ist die Auswertung der Spitze (ausgewiesen: entfaltet die Definition). -/
theorem hauptwohnsitz_eq (ws : List Wohnsitz) : hauptwohnsitz ws = ausSpitze (spitze ws) := by
  unfold hauptwohnsitz spitze hoechstesNaheverhaeltnis kandidaten ausSpitze
  rfl

/-- Hilfssatz: Das Maximum ist nicht kleiner als der Startwert. -/
theorem foldl_max_ge (l : List Wohnsitz) (m : Nat) :
    m ≤ l.foldl (fun m w => max m w.naheverhaeltnis) m := by
  induction l generalizing m with
  | nil => exact Nat.le_refl m
  | cons w l ih => exact Nat.le_trans (Nat.le_max_left m _) (ih _)

/-- Hilfssatz: Das Maximum ist nicht kleiner als das Naheverhältnis jedes Elements. -/
theorem foldl_max_ge_mem (l : List Wohnsitz) (m : Nat) :
    ∀ w ∈ l, w.naheverhaeltnis ≤ l.foldl (fun m w => max m w.naheverhaeltnis) m := by
  induction l generalizing m with
  | nil => intro w hw; cases hw
  | cons v l ih =>
    intro w hw
    rcases List.mem_cons.mp hw with h | h
    · subst h; exact Nat.le_trans (Nat.le_max_right m _) (foldl_max_ge l _)
    · exact ih _ w h

/-- Hilfssatz: Das Maximum ist der Startwert oder das Naheverhältnis eines Elements. -/
theorem foldl_max_erreicht (l : List Wohnsitz) (m : Nat) :
    l.foldl (fun m w => max m w.naheverhaeltnis) m = m ∨
      ∃ w ∈ l, l.foldl (fun m w => max m w.naheverhaeltnis) m = w.naheverhaeltnis := by
  induction l generalizing m with
  | nil => exact Or.inl rfl
  | cons v l ih =>
    rcases ih (max m v.naheverhaeltnis) with h | ⟨w, hw, h⟩
    · simp only [List.foldl_cons]
      rw [h]
      by_cases hmv : m ≤ v.naheverhaeltnis
      · exact Or.inr ⟨v, List.mem_cons_self .., Nat.max_eq_right hmv⟩
      · exact Or.inl (Nat.max_eq_left (by omega))
    · exact Or.inr ⟨w, List.mem_cons_of_mem _ hw, h⟩

/-- Gibt es einen Kandidaten, ist die Spitze nicht leer: Das höchste Naheverhältnis wird von einem Kandidaten erreicht. -/
theorem spitze_nicht_leer (ws : List Wohnsitz) (w : Wohnsitz) (hw : w ∈ kandidaten ws) :
    spitze ws ≠ [] := by
  intro h
  unfold spitze at h
  rcases foldl_max_erreicht (kandidaten ws) 0 with h0 | ⟨v, hv, hvm⟩
  · have hle := foldl_max_ge_mem (kandidaten ws) 0 w hw
    have hw0 : w.naheverhaeltnis = hoechstesNaheverhaeltnis ws := by
      unfold hoechstesNaheverhaeltnis; omega
    have := List.filter_eq_nil_iff.mp h w hw
    simp [hw0] at this
  · have := List.filter_eq_nil_iff.mp h v hv
    simp [hoechstesNaheverhaeltnis, hvm] at this

/-- Befund (für jede Liste von Wohnsitzen): Das Modell findet genau dann keinen Hauptwohnsitz, wenn an keinem Wohnsitz die
    sachliche Voraussetzung des § 1 Abs 7 (Mittelpunkt der Lebensbeziehungen) zutrifft. Ein hohes Naheverhältnis allein
    macht keinen Hauptwohnsitz, und sobald ein Mittelpunkt besteht, kommt nie `keiner` heraus. `mittelpunkt` ist ein
    vorbestehender Parameter vom Typ `Bool`: `false` ist eine entschiedene Verneinung, kein „noch nicht entschieden“; das Modell
    hat hier keinen Offen-Ausgang. -/
theorem keiner_iff (ws : List Wohnsitz) :
    hauptwohnsitz ws = .keiner ↔ ∀ w ∈ ws, w.mittelpunkt = false := by
  rw [hauptwohnsitz_eq]
  constructor
  · intro h w hw
    cases hm : w.mittelpunkt with
    | false => rfl
    | true =>
      exfalso
      have hk : w ∈ kandidaten ws := List.mem_filter.mpr ⟨hw, hm⟩
      have hne := spitze_nicht_leer ws w hk
      revert h hne
      cases spitze ws with
      | nil => intro _ hne; exact hne rfl
      | cons a t => cases t <;> simp [ausSpitze]
  · intro h
    have hk : kandidaten ws = [] := List.filter_eq_nil_iff.mpr (fun w hw => by simp [h w hw])
    simp [spitze, hk, ausSpitze]

/-- Befund (für jede Liste von Wohnsitzen, § 1 Abs 7 Halbsatz 2): Nennt das Modell einen Wohnsitz eindeutig als
    Hauptwohnsitz, dann liegt dort der Mittelpunkt der Lebensbeziehungen, und jeder andere Wohnsitz mit Mittelpunkt hat ein
    echt geringeres Naheverhältnis; der Hauptwohnsitz ist also der Wohnsitz, zu dem die Person das „überwiegende Naheverhältnis“ hat. -/
theorem eindeutig_ueberwiegt (ws : List Wohnsitz) (i : Nat) (h : hauptwohnsitz ws = .eindeutig i) :
    ∃ w ∈ ws, w.id = i ∧ w.mittelpunkt = true ∧
      ∀ v ∈ ws, v.mittelpunkt = true → v ≠ w → v.naheverhaeltnis < w.naheverhaeltnis := by
  rw [hauptwohnsitz_eq] at h
  have hs : ∃ w, spitze ws = [w] ∧ w.id = i := by
    revert h
    cases spitze ws with
    | nil => simp [ausSpitze]
    | cons a t =>
      cases t with
      | nil => intro h; simp [ausSpitze] at h; exact ⟨a, rfl, h⟩
      | cons b t => simp [ausSpitze]
  obtain ⟨w, hsw, hid⟩ := hs
  have hwS : w ∈ spitze ws := by rw [hsw]; exact List.mem_singleton_self w
  unfold spitze at hwS
  obtain ⟨hwK, hwmax⟩ := List.mem_filter.mp hwS
  obtain ⟨hwws, hwm⟩ := List.mem_filter.mp hwK
  refine ⟨w, hwws, hid, hwm, ?_⟩
  intro v hv hvm hvw
  have hvK : v ∈ kandidaten ws := List.mem_filter.mpr ⟨hv, hvm⟩
  have hle := foldl_max_ge_mem (kandidaten ws) 0 v hvK
  have hwe : w.naheverhaeltnis = hoechstesNaheverhaeltnis ws := by simpa using hwmax
  have hne : v.naheverhaeltnis ≠ hoechstesNaheverhaeltnis ws := by
    intro heq
    have hvS : v ∈ spitze ws := List.mem_filter.mpr ⟨hvK, by simp [heq]⟩
    rw [hsw] at hvS
    exact hvw (List.mem_singleton.mp hvS)
  unfold hoechstesNaheverhaeltnis at hwe hne
  omega

/-- Befund (für jede Liste): Wohnsitze ohne Mittelpunkt der Lebensbeziehungen, die an die Liste angefügt werden, ändern das
    Ergebnis nicht, wie hoch ihr Naheverhältnis auch ist (etwa eine Ferienwohnung, in der man viel Zeit verbringt). Bewiesen
    für das Anfügen am Ende; für jede Stelle und jede Reihenfolge siehe `hauptwohnsitz_perm` und
    `ohne_mittelpunkt_ueberall_egal`. -/
theorem ohne_mittelpunkt_egal (ws extra : List Wohnsitz) (h : ∀ w ∈ extra, w.mittelpunkt = false) :
    hauptwohnsitz (ws ++ extra) = hauptwohnsitz ws := by
  have hk : kandidaten (ws ++ extra) = kandidaten ws := by
    have he : extra.filter (·.mittelpunkt) = [] := List.filter_eq_nil_iff.mpr (fun w hw => by simp [h w hw])
    simp [kandidaten, List.filter_append, he]
  rw [hauptwohnsitz_eq, hauptwohnsitz_eq]
  simp only [spitze, hoechstesNaheverhaeltnis, hk]

/-- Hilfssatz: Das höchste Naheverhältnis hängt nicht von der Reihenfolge ab (Maximum ist vertauschbar). -/
theorem hoechstes_perm {ws ws' : List Wohnsitz} (h : ws.Perm ws') :
    hoechstesNaheverhaeltnis ws = hoechstesNaheverhaeltnis ws' := by
  unfold hoechstesNaheverhaeltnis kandidaten
  exact (h.filter _).foldl_eq' (fun x _ y _ z => by simp only [Nat.max_assoc, Nat.max_comm x.naheverhaeltnis y.naheverhaeltnis]) 0

/-- Hilfssatz: Eine Umordnung der Wohnsitze ordnet auch die Spitze nur um. -/
theorem spitze_perm {ws ws' : List Wohnsitz} (h : ws.Perm ws') : (spitze ws).Perm (spitze ws') := by
  unfold spitze
  rw [hoechstes_perm h]
  exact (h.filter _).filter _

/-- Befund (für jede Umordnung, § 1 Abs 7): Die Reihenfolge, in der die Wohnsitze aufgezählt werden, ändert das Ergebnis
    nie: Sind zwei Listen Umordnungen voneinander, liefert das Modell denselben Hauptwohnsitz (oder beide `keiner`
    beziehungsweise `gleichstand`). Im Wortlaut des § 1 Abs 7 kommt keine Reihenfolge der Wohnsitze vor; das Modell führt keine ein. -/
theorem hauptwohnsitz_perm {ws ws' : List Wohnsitz} (h : ws.Perm ws') :
    hauptwohnsitz ws = hauptwohnsitz ws' := by
  rw [hauptwohnsitz_eq, hauptwohnsitz_eq]
  have hp := spitze_perm h
  generalize spitze ws = a at *
  generalize spitze ws' = b at *
  match a, b, hp with
  | [], b, hp => rw [List.perm_nil.mp hp.symm]
  | [w], b, hp => rw [List.perm_singleton.mp hp.symm]
  | a1 :: a2 :: a3, b, hp =>
    cases b with
    | nil => exact absurd (List.perm_nil.mp hp) (by simp)
    | cons b1 bt =>
      cases bt with
      | nil => exact absurd (List.perm_singleton.mp hp) (by simp)
      | cons b2 b3 => rfl

/-- Befund (für jede Stelle): Wohnsitze ohne Mittelpunkt der Lebensbeziehungen ändern das Ergebnis nie, wo immer sie in die
    Liste eingefügt werden (vorn, in der Mitte oder hinten) und wie hoch ihr Naheverhältnis auch ist. Verallgemeinert
    `ohne_mittelpunkt_egal` (nur Anfügen am Ende). -/
theorem ohne_mittelpunkt_ueberall_egal (vor extra nach : List Wohnsitz)
    (h : ∀ w ∈ extra, w.mittelpunkt = false) :
    hauptwohnsitz (vor ++ extra ++ nach) = hauptwohnsitz (vor ++ nach) := by
  have hp : (vor ++ extra ++ nach).Perm ((vor ++ nach) ++ extra) := by
    rw [List.append_assoc, List.append_assoc]
    exact List.Perm.append_left vor List.perm_append_comm
  rw [hauptwohnsitz_perm hp]
  exact ohne_mittelpunkt_egal _ _ h

/-- Beispiel für beide Sätze: Ein Wohnsitz ohne Mittelpunkt (Kennung 9, Naheverhältnis 99) vorn eingefügt oder
    in der Mitte ändert nichts; umgekehrte Reihenfolge liefert denselben Hauptwohnsitz (Kennung 2), und bei gleichem
    Naheverhältnis (Kennungen 1 und 2, je 8) bleibt es in beiden Reihenfolgen beim Gleichstand. -/
example :
    hauptwohnsitz [{ id := 9, mittelpunkt := false, naheverhaeltnis := 99 },
      { id := 1, mittelpunkt := true, naheverhaeltnis := 5 },
      { id := 2, mittelpunkt := true, naheverhaeltnis := 8 }] = .eindeutig 2 ∧
    hauptwohnsitz [{ id := 1, mittelpunkt := true, naheverhaeltnis := 5 },
      { id := 9, mittelpunkt := false, naheverhaeltnis := 99 },
      { id := 2, mittelpunkt := true, naheverhaeltnis := 8 }] = .eindeutig 2 ∧
    hauptwohnsitz [{ id := 2, mittelpunkt := true, naheverhaeltnis := 8 },
      { id := 1, mittelpunkt := true, naheverhaeltnis := 5 }] = .eindeutig 2 ∧
    hauptwohnsitz [{ id := 1, mittelpunkt := true, naheverhaeltnis := 8 },
      { id := 2, mittelpunkt := true, naheverhaeltnis := 8 }] = .gleichstand ∧
    hauptwohnsitz [{ id := 2, mittelpunkt := true, naheverhaeltnis := 8 },
      { id := 1, mittelpunkt := true, naheverhaeltnis := 8 }] = .gleichstand := by
  decide

/-- Anwendung von `hauptwohnsitz_perm` auf konkrete Listen: Vertauschen zweier Wohnsitze. -/
example :
    hauptwohnsitz [{ id := 2, mittelpunkt := true, naheverhaeltnis := 8 },
      { id := 1, mittelpunkt := true, naheverhaeltnis := 5 }] =
    hauptwohnsitz [{ id := 1, mittelpunkt := true, naheverhaeltnis := 5 },
      { id := 2, mittelpunkt := true, naheverhaeltnis := 8 }] :=
  hauptwohnsitz_perm (List.Perm.swap _ _ [])

/-- Anwendung von `ohne_mittelpunkt_ueberall_egal` auf konkrete Listen: Einfügen eines Wohnsitzes ohne Mittelpunkt in der
    Mitte. -/
example :
    hauptwohnsitz ([{ id := 1, mittelpunkt := true, naheverhaeltnis := 5 }] ++
      [{ id := 9, mittelpunkt := false, naheverhaeltnis := 99 }] ++
      [{ id := 2, mittelpunkt := true, naheverhaeltnis := 8 }]) =
    hauptwohnsitz ([{ id := 1, mittelpunkt := true, naheverhaeltnis := 5 }] ++
      [{ id := 2, mittelpunkt := true, naheverhaeltnis := 8 }]) :=
  ohne_mittelpunkt_ueberall_egal _ _ _ (by decide)

/-! ## § 2: Meldepflicht und Ausnahmen -/

/-- Personengruppen, an die § 2 Abs 2 Z 2 bis 4 und Abs 3 Z 2 bis 4 MeldeG eine Ausnahme knüpfen. -/
inductive Personengruppe where
  /-- Keine der besonderen Gruppen. -/
  | allgemein
  /-- Abs 2 Z 2: ausländische Staatsoberhäupter, Regierungsmitglieder und diesen vergleichbare Persönlichkeiten sowie deren
      Begleitpersonen. -/
  | staatsgast
  /-- Abs 2 Z 3: Fremde mit einem gültigen Lichtbildausweis nach § 5 ASG; die Ausnahme gilt nur, „soweit sie in Wohnungen
      Unterkunft nehmen“. -/
  | amtssitzausweis
  /-- Abs 2 Z 4: Menschen, die auf Grund einer Entscheidung oder Verfügung eines ordentlichen Gerichtes oder einer
      Verwaltungsbehörde angehalten werden. -/
  | angehalten
  /-- Abs 3 Z 2: als Pflegling in einer Krankenanstalt aufgenommen. Nach VwGH 2002/05/0929 ist die Bestimmung auf bloß
      vorübergehende Aufenthalte zugeschnitten (siehe Rechtsprechung im Kopf). -/
  | pflegling
  /-- Abs 3 Z 3: als Minderjähriger in einem Kinder-, Schüler-, Studenten-, Jugend- oder Sportheim untergebracht. -/
  | minderjaehrigImHeim
  /-- Abs 3 Z 4: als Angehöriger des Bundesheeres, der Bundespolizei, der Justizwache oder im Rahmen eines
      Katastrophenhilfsdienstes in einer Gemeinschaftsunterkunft untergebracht. -/
  | gemeinschaftsunterkunft
  deriving DecidableEq, Repr

/-- Der Grund, aus dem § 2 Abs 2 oder 3 MeldeG eine Meldung ausschließt. -/
inductive Ausnahme where
  /-- Abs 2 Z 1: in einer Wohnung nicht länger als drei Tage Unterkunft. -/
  | kurzaufenthalt
  /-- Abs 2 Z 2. -/
  | staatsgast
  /-- Abs 2 Z 3. -/
  | amtssitzausweis
  /-- Abs 2 Z 4. -/
  | angehalten
  /-- Abs 3 Z 1: schon anderswo gemeldet, in einer Wohnung nicht länger als zwei Monate unentgeltlich Unterkunft. -/
  | unentgeltlichZweiMonate
  /-- Abs 3 Z 2. Nach dem Wortlaut ohne Höchstdauer; nach VwGH 2002/05/0929 ist die Bestimmung auf bloß vorübergehende
      Aufenthalte zugeschnitten (im Reklamationsverfahren). Das Modell prüft die Dauer nicht: Für einen langen Aufenthalt ist
      dieser Ausgang nicht gesichert (siehe Kopf). -/
  | pflegling
  /-- Abs 3 Z 3. -/
  | heim
  /-- Abs 3 Z 4. -/
  | gemeinschaftsunterkunft
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 2 MeldeG (mit § 1 Abs 4). -/
inductive Meldepflicht where
  /-- Die Unterkunftnahme ist zu melden (§ 2 Abs 1; in einer Wohnung nach § 3, im Beherbergungsbetrieb nach § 5). -/
  | pflicht
  /-- Nicht zu melden, aus dem genannten Grund des § 2 Abs 2 oder 3. -/
  | ausgenommen (grund : Ausnahme)
  /-- Fahrzeug oder Zelt, das nicht länger als drei Tage in derselben Gemeinde als Unterkunft dient: nach § 1 Abs 4 keine
      Wohnung, § 2 Abs 1 ist nicht erfüllt. -/
  | keineWohnung
  /-- Das Ergebnis hängt an einer offenen Wertung: ob die Unterkunft unentgeltlich gewährt wird (Abs 3 Z 1), oder in
      `mitUnterbrechung`, ob die Unterkunft aufgegeben wurde. In `mitUnterbrechung` auch dann, wenn zwei Abschnitte verschiedene
      Angaben haben und keiner für sich zu melden ist: das ist eine Grenze des Modells, keine offene Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- Eine Unterkunftnahme, wie § 2 MeldeG sie prüft. Für ein Fahrzeug oder Zelt nimmt das Modell an, dass es während der
    ganzen Zeit im Gebiet derselben Gemeinde als Unterkunft dient. -/
structure Aufnahme where
  /-- Art der Unterkunft (§ 1 Abs 3 und 4). -/
  art : Unterkunft
  /-- Personengruppe für § 2 Abs 2 Z 2 bis 4 und Abs 3 Z 2 bis 4. -/
  gruppe : Personengruppe
  /-- Tag der Unterkunftnahme. -/
  beginn : Grundlagen.Datum
  /-- Tag, an dem die Unterkunft aufgegeben wird (oder bis zu dem sie gewährt wird). -/
  ende : Grundlagen.Datum
  /-- Wertung für Abs 3 Z 1: Die Unterkunft wird „unentgeltlich“ gewährt (etwa ob ein Kostenbeitrag ein Entgelt ist). -/
  unentgeltlich : Grundlagen.Wertung.Wertung
  /-- Abs 3 Einleitung: Die Person ist „nach den Bestimmungen dieses Bundesgesetzes schon anderswo gemeldet“. -/
  anderswoGemeldet : Bool
  deriving DecidableEq, Repr

/-- Dauer der Unterkunft in Tagen: vom Tag der Unterkunftnahme bis zum Tag der Aufgabe. -/
def dauerTage (a : Aufnahme) : Nat := a.ende.toTag - a.beginn.toTag

/-- „nicht länger als drei Tage“ (§ 1 Abs 4, § 2 Abs 2 Z 1): Die Unterkunft endet spätestens drei Tage nach dem Tag der
    Unterkunftnahme (Lesart der Zählung, wie `istWohnung` und `anmeldung`). -/
def hoechstensDreiTage (a : Aufnahme) : Bool := a.ende.toTag ≤ a.beginn.toTag + 3

/-- „nicht länger als zwei Monate“ (§ 2 Abs 3 Z 1): Die Unterkunft endet spätestens an dem Tag, der zwei Monate später
    durch seine Zahl dem Tag der Unterkunftnahme entspricht; fehlt er, am letzten Tag des Monats (`Grundlagen.Datum.plusMonate`;
    Lesart der Zählung, das MeldeG sagt nicht, wie die zwei Monate gerechnet werden). -/
def hoechstensZweiMonate (a : Aufnahme) : Bool :=
  a.ende.toTag ≤ (Grundlagen.Datum.plusMonate a.beginn 2).toTag

/-- Kein Monat hat mehr als 31 Tage (Hilfssatz). -/
theorem tageImMonat_le31 (j m : Nat) : Grundlagen.Datum.tageImMonat j m ≤ 31 := by
  unfold Grundlagen.Datum.tageImMonat; split <;> (try split) <;> omega

/-- `plusMonate` zählt die Monate fort: Jahr mal 12 plus Monat wächst um `n` (Hilfssatz). -/
theorem plusMonate_index (d : Grundlagen.Datum) (n : Nat) (hm : 1 ≤ d.monat) :
    (Grundlagen.Datum.plusMonate d n).jahr * 12 + (Grundlagen.Datum.plusMonate d n).monat = d.jahr * 12 + d.monat + n := by
  simp only [Grundlagen.Datum.plusMonate]
  omega

/-- Hilfssatz (für gültige Daten ab 1600): Ein späterer Ausgangstag ergibt zwei Monate später keinen früheren Tag;
    `plusMonate` ist monoton, auch mit der Klemmregel am Monatsende. -/
theorem toTag_plusMonate_mono (a b : Grundlagen.Datum) (n : Nat) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (ha2 : 1600 ≤ a.jahr) (hb2 : 1600 ≤ b.jahr) (h : a.toTag ≤ b.toTag) :
    (Grundlagen.Datum.plusMonate a n).toTag ≤ (Grundlagen.Datum.plusMonate b n).toTag := by
  have hs : a.schluessel ≤ b.schluessel := by
    apply Nat.le_of_not_lt
    intro hlt
    have := Grundlagen.Datum.toTag_lt b a hb ha hb2 ((Grundlagen.Datum.lt_iff_schluessel b a hb ha).mpr hlt)
    omega
  have hpa := (Grundlagen.Datum.plusMonate_klemmt a n ha).1
  have hpb := (Grundlagen.Datum.plusMonate_klemmt b n hb).1
  have ga := ha
  have gb := hb
  simp only [Grundlagen.Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at ga gb
  obtain ⟨⟨⟨a1, a2⟩, a3⟩, a4⟩ := ga
  obtain ⟨⟨⟨b1, b2⟩, b3⟩, b4⟩ := gb
  have ia := plusMonate_index a n a1
  have ib := plusMonate_index b n b1
  have ta := tageImMonat_le31 a.jahr a.monat
  have tb := tageImMonat_le31 b.jahr b.monat
  by_cases hjm : a.jahr = b.jahr ∧ a.monat = b.monat
  · obtain ⟨hj, hm⟩ := hjm
    have htag : a.tag ≤ b.tag := by simp only [Grundlagen.Datum.schluessel] at hs; omega
    simp only [Grundlagen.Datum.toTag, Grundlagen.Datum.plusMonate, hj, hm]
    omega
  · have hidx : a.jahr * 12 + a.monat < b.jahr * 12 + b.monat := by
      simp only [Grundlagen.Datum.schluessel] at hs
      omega
    have hpa' := hpa
    have hpb' := hpb
    simp only [Grundlagen.Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hpa' hpb'
    obtain ⟨⟨⟨c1, c2⟩, c3⟩, c4⟩ := hpa'
    obtain ⟨⟨⟨d1, d2⟩, d3⟩, d4⟩ := hpb'
    have tc := tageImMonat_le31 (Grundlagen.Datum.plusMonate a n).jahr (Grundlagen.Datum.plusMonate a n).monat
    have hlt : Grundlagen.Datum.lt (Grundlagen.Datum.plusMonate a n) (Grundlagen.Datum.plusMonate b n) = true := by
      rw [Grundlagen.Datum.lt_iff_schluessel _ _ hpa hpb]
      simp only [Grundlagen.Datum.schluessel]
      generalize Grundlagen.Datum.plusMonate a n = p at *
      generalize Grundlagen.Datum.plusMonate b n = q at *
      omega
    have hj2 : 1600 ≤ (Grundlagen.Datum.plusMonate a n).jahr := by
      simp only [Grundlagen.Datum.plusMonate]; omega
    exact Nat.le_of_lt (Grundlagen.Datum.toTag_lt _ _ hpa hpb hj2 hlt)

/-- § 2 MeldeG mit § 1 Abs 4: Ist die Unterkunftnahme zu melden?
    * Fahrzeug oder Zelt höchstens drei Tage: keine Wohnung (§ 1 Abs 4 Satz 2).
    * Abs 2 (unabhängig von einer anderen Meldung): Z 1 Wohnung höchstens drei Tage, Z 2 Staatsgast, Z 3 Amtssitzausweis
      nur in Wohnungen, Z 4 Angehaltene.
    * Abs 3 (nur „sofern sie … schon anderswo gemeldet sind“): Z 2 Pflegling, Z 3 Minderjährige im Heim,
      Z 4 Gemeinschaftsunterkunft, Z 1 Wohnung höchstens zwei Monate unentgeltlich (Wertung, offen bleibt offen).
    * Sonst ist zu melden (§ 2 Abs 1). Wohnung heißt hier jede Unterkunft, die kein Beherbergungsbetrieb ist (§ 1 Abs 4
      Satz 1). -/
def meldepflicht (a : Aufnahme) : Meldepflicht :=
  let wohnung := a.art != .beherbergungsbetrieb
  if a.art == .fahrzeugOderZelt && hoechstensDreiTage a then .keineWohnung
  else if wohnung && hoechstensDreiTage a then .ausgenommen .kurzaufenthalt
  else if a.gruppe == .staatsgast then .ausgenommen .staatsgast
  else if wohnung && a.gruppe == .amtssitzausweis then .ausgenommen .amtssitzausweis
  else if a.gruppe == .angehalten then .ausgenommen .angehalten
  else if !a.anderswoGemeldet then .pflicht
  else if a.gruppe == .pflegling then .ausgenommen .pflegling
  else if a.gruppe == .minderjaehrigImHeim then .ausgenommen .heim
  else if a.gruppe == .gemeinschaftsunterkunft then .ausgenommen .gemeinschaftsunterkunft
  else if wohnung && hoechstensZweiMonate a then
    match a.unentgeltlich with
    | .ja => .ausgenommen .unentgeltlichZweiMonate
    | .nein => .pflicht
    | .offen => .offen
  else .pflicht

/-- Hilfssatz: Haben zwei Unterkunftnahmen dieselben Angaben außer den Tagen, und erfüllt die zweite die Dauergrenzen nur, wenn
    die erste sie erfüllt (sie dauert also mindestens so lang), dann ist die zweite zu melden, wenn die erste zu melden ist. -/
theorem pflicht_mono (a b : Aufnahme) (hart : b.art = a.art) (hg : b.gruppe = a.gruppe)
    (hu : b.unentgeltlich = a.unentgeltlich) (hm : b.anderswoGemeldet = a.anderswoGemeldet)
    (h3 : hoechstensDreiTage b = true → hoechstensDreiTage a = true)
    (h2 : hoechstensZweiMonate b = true → hoechstensZweiMonate a = true)
    (h : meldepflicht a = .pflicht) : meldepflicht b = .pflicht := by
  revert h
  unfold meldepflicht
  rw [hart, hg, hu, hm]
  generalize hoechstensDreiTage b = D' at *
  generalize hoechstensZweiMonate b = Z' at *
  generalize hoechstensDreiTage a = D at *
  generalize hoechstensZweiMonate a = Z at *
  cases D' <;> cases Z' <;> cases D <;> cases Z <;> simp at h3 h2 ⊢ <;>
    cases a.art <;> cases a.gruppe <;> cases a.anderswoGemeldet <;> cases a.unentgeltlich <;> simp

/-- Befund (für jede Unterkunftnahme): Wer länger bleibt, wird nie von der Meldepflicht frei. Ist eine Unterkunftnahme zu
    melden, dann auch jede, die sonst gleich ist und später endet; die Ausnahmen des § 2 nach der Dauer (Abs 2 Z 1, Abs 3 Z 1)
    und § 1 Abs 4 wirken nur für kurze Aufenthalte. -/
theorem laenger_bleibt_pflicht (a : Aufnahme) (e : Grundlagen.Datum) (he : a.ende.toTag ≤ e.toTag)
    (h : meldepflicht a = .pflicht) : meldepflicht { a with ende := e } = .pflicht :=
  pflicht_mono a { a with ende := e } rfl rfl rfl rfl
    (by simp only [hoechstensDreiTage, decide_eq_true_eq]; omega)
    (by simp only [hoechstensZweiMonate, decide_eq_true_eq]; omega) h

/-- Befund (für jede Unterkunftnahme mit gültigen Tagen ab 1600): Wer früher kommt, wird ebenso wenig frei. Ist eine
    Unterkunftnahme zu melden, dann auch jede, die sonst gleich ist und früher beginnt. -/
theorem frueher_bleibt_pflicht (a : Aufnahme) (b : Grundlagen.Datum) (hb : b.gueltig = true) (hab : a.beginn.gueltig = true)
    (hb2 : 1600 ≤ b.jahr) (ha2 : 1600 ≤ a.beginn.jahr) (hle : b.toTag ≤ a.beginn.toTag)
    (h : meldepflicht a = .pflicht) : meldepflicht { a with beginn := b } = .pflicht := by
  have hmono := toTag_plusMonate_mono b a.beginn 2 hb hab hb2 ha2 hle
  exact pflicht_mono a { a with beginn := b } rfl rfl rfl rfl
    (by simp only [hoechstensDreiTage, decide_eq_true_eq]; omega)
    (by simp only [hoechstensZweiMonate, decide_eq_true_eq]; omega) h

/-- Befund (für jede Unterkunftnahme): Wer nicht schon anderswo gemeldet ist, kann sich auf keine Ausnahme des § 2 Abs 3
    berufen; auch die Wertung „unentgeltlich“ spielt dann keine Rolle (`offen` kommt nicht heraus). -/
theorem abs3_nur_mit_anderer_meldung (a : Aufnahme) (h : a.anderswoGemeldet = false) :
    meldepflicht a ≠ .ausgenommen .unentgeltlichZweiMonate ∧ meldepflicht a ≠ .ausgenommen .pflegling ∧
    meldepflicht a ≠ .ausgenommen .heim ∧ meldepflicht a ≠ .ausgenommen .gemeinschaftsunterkunft ∧
    meldepflicht a ≠ .offen := by
  unfold meldepflicht
  cases a with
  | mk art gruppe beginn ende unentgeltlich anderswo =>
    simp only at h
    subst h
    cases art <;> cases gruppe <;> simp <;> split <;> simp

/-- Befund (für jede Unterkunftnahme in einer Wohnung): Ohne andere Meldung und ohne besondere Personengruppe (`allgemein`) entscheidet
    allein die Grenze von drei Tagen (§ 2 Abs 2 Z 1): zu melden ist genau dann, wenn die Unterkunft länger dauert. -/
theorem ohne_andere_meldung_drei_tage (a : Aufnahme) (hr : a.art = .raum) (hg : a.gruppe = .allgemein)
    (hm : a.anderswoGemeldet = false) :
    meldepflicht a = .pflicht ↔ a.beginn.toTag + 3 < a.ende.toTag := by
  unfold meldepflicht hoechstensDreiTage
  cases a with
  | mk art gruppe beginn ende unentgeltlich anderswo =>
    simp only at hr hg hm
    subst hr hg hm
    by_cases h : ende.toTag ≤ beginn.toTag + 3 <;> simp [h] <;> omega

/-- Brücke zu `istWohnung` (für jedes Fahrzeug oder Zelt): `meldepflicht` sagt genau dann „keine Wohnung“, wenn `istWohnung`
    nach der Dauer in Tagen `false` liefert. Beide Stellen zählen die drei Tage des § 1 Abs 4 gleich. -/
theorem fahrzeug_wie_istWohnung (a : Aufnahme) (hf : a.art = .fahrzeugOderZelt) (hz : a.beginn.toTag ≤ a.ende.toTag) :
    meldepflicht a = .keineWohnung ↔ istWohnung .fahrzeugOderZelt (dauerTage a) = false := by
  unfold meldepflicht istWohnung dauerTage
  have hD : hoechstensDreiTage a = decide (a.ende.toTag ≤ a.beginn.toTag + 3) := rfl
  rw [hD]
  generalize hoechstensZweiMonate a = Z
  cases a with
  | mk art gruppe beginn ende unentgeltlich anderswo =>
    simp only at hf hz ⊢
    subst hf
    by_cases h : ende.toTag ≤ beginn.toTag + 3
    · simp [h]; omega
    · cases Z <;> cases gruppe <;> cases anderswo <;> cases unentgeltlich <;> simp [h] <;> omega

/-- Ein Freund, der schon in einer anderen Gemeinde gemeldet ist, wohnt in einer Wohnung; `u` ist die Wertung, ob die Unterkunft
    unentgeltlich gewährt wird (Beispielwerte). -/
def gastfreund (beginn ende : Grundlagen.Datum) (u : Grundlagen.Wertung.Wertung) : Aufnahme :=
  { art := .raum, gruppe := .allgemein, beginn, ende, unentgeltlich := u, anderswoGemeldet := true }

/-- Grenze § 2 Abs 2 Z 1 (beidseitig): Besuch ohne andere Meldung vom 5. bis 8. März 2027 (drei Tage) ist nicht zu melden,
    bis 9. März (vier Tage) schon. Ebenso für ein Zelt: bis 8. März keine Wohnung; bis 9. März ist es eine Wohnung und zu
    melden, hier für jemanden, der schon anderswo gemeldet ist, aber gegen Entgelt wohnt (Wertung `.nein`; mit `.ja` griffe
    § 2 Abs 3 Z 1). -/
theorem drei_tage_grenze :
    meldepflicht { gastfreund ⟨2027, 3, 5⟩ ⟨2027, 3, 8⟩ .nein with anderswoGemeldet := false }
      = .ausgenommen .kurzaufenthalt ∧
    meldepflicht { gastfreund ⟨2027, 3, 5⟩ ⟨2027, 3, 9⟩ .nein with anderswoGemeldet := false } = .pflicht ∧
    meldepflicht { gastfreund ⟨2027, 3, 5⟩ ⟨2027, 3, 8⟩ .nein with art := .fahrzeugOderZelt } = .keineWohnung ∧
    meldepflicht { gastfreund ⟨2027, 3, 5⟩ ⟨2027, 3, 9⟩ .nein with art := .fahrzeugOderZelt } = .pflicht := by
  decide

/-- Grenze § 2 Abs 3 Z 1 (beidseitig, jeder Ausgang der Wertung): Unentgeltlich vom 1. März bis 1. Mai 2027 ist nicht zu
    melden, bis 2. Mai schon. Mit Kostenbeitrag, der als Entgelt gewertet wird (`.nein`), ist auch bis 1. Mai zu melden; ist
    die Wertung offen, sagt das Modell `offen`. Am Monatsende klemmt die Frist (Lesart): ab 31. Dezember 2026 reicht sie bis
    28. Februar 2027, am 1. März ist zu melden. -/
theorem zwei_monate_grenze :
    meldepflicht (gastfreund ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ .ja) = .ausgenommen .unentgeltlichZweiMonate ∧
    meldepflicht (gastfreund ⟨2027, 3, 1⟩ ⟨2027, 5, 2⟩ .ja) = .pflicht ∧
    meldepflicht (gastfreund ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ .nein) = .pflicht ∧
    meldepflicht (gastfreund ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ .offen) = .offen ∧
    meldepflicht (gastfreund ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ .ja) = .ausgenommen .unentgeltlichZweiMonate ∧
    meldepflicht (gastfreund ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ .ja) = .pflicht := by
  decide

/-- Beispiele (jeder Ausnahmegrund und beide Seiten der Bedingung „schon anderswo gemeldet“): Staatsgast im Hotel, Fremder mit
    Amtssitzausweis in einer Wohnung (im Hotel nicht ausgenommen), Angehaltener, und für Abs 3 Z 2 bis 4 je mit und ohne andere
    Meldung; ein Hotelgast ist zu melden (§ 5). -/
example :
    let b : Grundlagen.Datum := ⟨2027, 3, 1⟩
    let e : Grundlagen.Datum := ⟨2027, 9, 1⟩
    let mit (g : Personengruppe) (u : Unterkunft) (m : Bool) : Aufnahme :=
      { art := u, gruppe := g, beginn := b, ende := e, unentgeltlich := .nein, anderswoGemeldet := m }
    meldepflicht (mit .staatsgast .beherbergungsbetrieb false) = .ausgenommen .staatsgast ∧
    meldepflicht (mit .amtssitzausweis .raum false) = .ausgenommen .amtssitzausweis ∧
    meldepflicht (mit .amtssitzausweis .beherbergungsbetrieb false) = .pflicht ∧
    meldepflicht (mit .angehalten .raum false) = .ausgenommen .angehalten ∧
    meldepflicht (mit .pflegling .raum true) = .ausgenommen .pflegling ∧
    meldepflicht (mit .pflegling .raum false) = .pflicht ∧
    meldepflicht (mit .minderjaehrigImHeim .raum true) = .ausgenommen .heim ∧
    meldepflicht (mit .minderjaehrigImHeim .raum false) = .pflicht ∧
    meldepflicht (mit .gemeinschaftsunterkunft .raum true) = .ausgenommen .gemeinschaftsunterkunft ∧
    meldepflicht (mit .gemeinschaftsunterkunft .raum false) = .pflicht ∧
    meldepflicht (mit .allgemein .beherbergungsbetrieb true) = .pflicht := by
  decide

/-! ## Unterbrechung des Aufenthalts (VwGH 98/02/0449) -/

/-- Zwei Ergebnisse für getrennt gezählte Aufenthalte zusammenführen: zu melden, wenn einer zu melden ist; sonst offen, wenn
    einer offen ist; sonst das Ergebnis des zweiten. -/
def zusammen (x y : Meldepflicht) : Meldepflicht :=
  if x == .pflicht || y == .pflicht then .pflicht
  else if x == .offen || y == .offen then .offen
  else y

/-- Zwei Abschnitte haben dieselben Angaben außer den Tagen (Art der Unterkunft, Personengruppe, Wertung „unentgeltlich“,
    andere Meldung). -/
def gleicheAngaben (vor nach : Aufnahme) : Bool :=
  vor.art == nach.art && vor.gruppe == nach.gruppe && vor.unentgeltlich == nach.unentgeltlich &&
    vor.anderswoGemeldet == nach.anderswoGemeldet

/-- Ein Aufenthalt, der unterbrochen wird: erst `vor`, dann `nach` (gleiche Unterkunft und Person, `nach` beginnt nach dem
    Ende von `vor`). `aufgegeben` ist die Wertung, ob die Person die Unterkunft in der Unterbrechung aufgegeben hat. Nach
    VwGH 98/02/0449 kann das Verlassen vor Erreichen der Zweimonatsfrist „für sich allein“ nicht als Aufgabe der Unterkunft
    gewertet werden; eine Aufgabe läge etwa vor, wenn sich zeigt, dass „der Beschuldigte seine Beziehung zu der Unterkunft
    gänzlich gelöst hätte“ (etwa durch Entfernung der persönlichen Gegenstände des täglichen Gebrauches).
    * `.nein`: eine einzige Unterkunftnahme vom Beginn von `vor` bis zum Ende von `nach` (Anwendung des Erkenntnisses, Lesart),
      wenn beide Abschnitte dieselben Angaben haben (`gleicheAngaben`). Haben sie verschiedene Angaben (etwa erst unentgeltlich,
      dann gegen Entgelt), verbindet das Modell sie nicht: zu melden, wenn ein Abschnitt für sich zu melden ist, sonst `offen`.
    * `.ja`: zwei Unterkunftnahmen, jede für sich geprüft (`zusammen`).
    * `.offen`: das gemeinsame Ergebnis, wenn beide Lesarten übereinstimmen, sonst `offen`. -/
def mitUnterbrechung (vor nach : Aufnahme) (aufgegeben : Grundlagen.Wertung.Wertung) : Meldepflicht :=
  let getrennt := zusammen (meldepflicht vor) (meldepflicht nach)
  let gesamt :=
    if gleicheAngaben vor nach then meldepflicht { vor with ende := nach.ende }
    else if getrennt == .pflicht then .pflicht else .offen
  match aufgegeben with
  | .nein => gesamt
  | .ja => getrennt
  | .offen => if gesamt == getrennt then gesamt else .offen

/-- Befund (für alle Aufenthalte mit gültigen Tagen ab 1600, Anwendung von VwGH 98/02/0449): Wird die Unterkunft in der
    Unterbrechung nicht aufgegeben, ist das Ergebnis nie milder als bei getrennter Zählung. Ist einer der Abschnitte für sich zu
    melden, ist auch der ganze Aufenthalt zu melden. Annahme: `nach` beginnt nicht vor `vor` und endet nicht vor ihm. -/
theorem unterbrechung_hilft_nicht (vor nach : Aufnahme)
    (hv : vor.beginn.gueltig = true) (hn : nach.beginn.gueltig = true)
    (hv2 : 1600 ≤ vor.beginn.jahr) (hn2 : 1600 ≤ nach.beginn.jahr)
    (hb : vor.beginn.toTag ≤ nach.beginn.toTag) (he : vor.ende.toTag ≤ nach.ende.toTag)
    (h : mitUnterbrechung vor nach .ja = .pflicht) : mitUnterbrechung vor nach .nein = .pflicht := by
  have hz : meldepflicht vor = .pflicht ∨ meldepflicht nach = .pflicht := by
    revert h
    simp only [mitUnterbrechung, zusammen]
    generalize meldepflicht vor = x
    generalize meldepflicht nach = y
    cases x <;> cases y <;> simp
  simp only [mitUnterbrechung]
  by_cases hg : gleicheAngaben vor nach = true
  · simp only [hg, ↓reduceIte]
    simp only [gleicheAngaben, Bool.and_eq_true, beq_iff_eq] at hg
    obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hg
    rcases hz with hz | hz
    · exact laenger_bleibt_pflicht vor nach.ende he hz
    · have hmono := toTag_plusMonate_mono vor.beginn nach.beginn 2 hv hn hv2 hn2 hb
      exact pflicht_mono nach { vor with ende := nach.ende } h1 h2 h3 h4
        (by simp only [hoechstensDreiTage, decide_eq_true_eq]; omega)
        (by simp only [hoechstensZweiMonate, decide_eq_true_eq]; omega) hz
  · have hzus : zusammen (meldepflicht vor) (meldepflicht nach) = .pflicht := by
      rcases hz with hz | hz <;> simp [zusammen, hz]
    simp [hg, hzus]

/-- Befund (Anwendung von VwGH 98/02/0449, jeder Ausgang der Wertung): Ein Freund, schon in einer anderen Gemeinde gemeldet,
    wohnt unentgeltlich vom 1. März bis 15. April 2027 bei jemandem, fährt drei Tage weg und wohnt dann vom 18. April bis
    31. Mai dort. Jeder Abschnitt ist kürzer als zwei Monate. Hat er die Unterkunft nicht aufgegeben (`.nein`, wie im
    Erkenntnis: nur weggefahren), zählt der ganze Aufenthalt, und er ist zu melden. Hat er sie aufgegeben (`.ja`), ist keiner
    der Abschnitte zu melden. Ist das offen, bleibt das Ergebnis offen. -/
theorem pendeln_vor_zwei_monaten :
    let vor := gastfreund ⟨2027, 3, 1⟩ ⟨2027, 4, 15⟩ .ja
    let nach := gastfreund ⟨2027, 4, 18⟩ ⟨2027, 5, 31⟩ .ja
    meldepflicht vor = .ausgenommen .unentgeltlichZweiMonate ∧
    meldepflicht nach = .ausgenommen .unentgeltlichZweiMonate ∧
    mitUnterbrechung vor nach .nein = .pflicht ∧
    mitUnterbrechung vor nach .ja = .ausgenommen .unentgeltlichZweiMonate ∧
    mitUnterbrechung vor nach .offen = .offen := by
  decide

/-- Beispiel (Abschnitte mit verschiedenen Angaben, aus dem Review): erst unentgeltlich vom 1. März bis 15. April 2027, dann
    gegen Entgelt (Wertung `.nein`) vom 18. April bis 1. Mai. Der zweite Abschnitt ist für sich zu melden, also auch ohne
    Aufgabe der Unterkunft. Ist die Unentgeltlichkeit im zweiten Abschnitt offen, bleibt das Ergebnis offen. -/
example :
    mitUnterbrechung (gastfreund ⟨2027, 3, 1⟩ ⟨2027, 4, 15⟩ .ja) (gastfreund ⟨2027, 4, 18⟩ ⟨2027, 5, 1⟩ .nein) .nein
      = .pflicht ∧
    mitUnterbrechung (gastfreund ⟨2027, 3, 1⟩ ⟨2027, 4, 15⟩ .ja) (gastfreund ⟨2027, 4, 18⟩ ⟨2027, 5, 1⟩ .offen) .nein
      = .offen := by
  decide

/-- Beispiele (Review PR #880, `zusammen` und die Ausgänge von `mitUnterbrechung`): `pflicht` schlägt `offen`, `offen` schlägt
    jede Ausnahme, und bei zwei Ausnahmen gilt der zweite Abschnitt. Ein Freund, schon anderswo gemeldet, wohnt vom 1. bis
    3. März 2027 (drei Tage, nicht zu melden) und, nach einer Unterbrechung, unentgeltlich vom 10. März bis 1. April:
    Hat er die Unterkunft aufgegeben, zählen die Abschnitte getrennt (der zweite gilt: zwei Monate unentgeltlich); ist das
    offen, stimmen beide Lesarten überein, denn auch der ganze Aufenthalt wäre unter zwei Monaten und unentgeltlich. Ist im
    ersten Abschnitt (1. bis 20. März) die Unentgeltlichkeit offen, bleibt das Ergebnis auch bei „aufgegeben“ offen. -/
example :
    zusammen .pflicht .offen = .pflicht ∧ zusammen .offen .pflicht = .pflicht ∧
    zusammen .offen (.ausgenommen .kurzaufenthalt) = .offen ∧
    zusammen (.ausgenommen .kurzaufenthalt) .offen = .offen ∧
    zusammen (.ausgenommen .kurzaufenthalt) (.ausgenommen .unentgeltlichZweiMonate)
      = .ausgenommen .unentgeltlichZweiMonate ∧
    mitUnterbrechung (gastfreund ⟨2027, 3, 1⟩ ⟨2027, 3, 3⟩ .ja) (gastfreund ⟨2027, 3, 10⟩ ⟨2027, 4, 1⟩ .ja) .ja
      = .ausgenommen .unentgeltlichZweiMonate ∧
    mitUnterbrechung (gastfreund ⟨2027, 3, 1⟩ ⟨2027, 3, 3⟩ .ja) (gastfreund ⟨2027, 3, 10⟩ ⟨2027, 4, 1⟩ .ja) .offen
      = .ausgenommen .unentgeltlichZweiMonate ∧
    mitUnterbrechung (gastfreund ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ .offen) (gastfreund ⟨2027, 3, 25⟩ ⟨2027, 4, 1⟩ .ja) .ja
      = .offen := by
  decide

/-- Beispiele (Review PR #880, Abschnitte mit verschiedenen Angaben): Unterscheiden sich die Abschnitte in der Art der Unterkunft,
    in der Personengruppe oder darin, ob die Person schon anderswo gemeldet ist, verbindet das Modell sie nicht: Ist keiner für
    sich zu melden, bleibt das Ergebnis ohne Aufgabe der Unterkunft `offen` (Grenze des Modells, siehe `Meldepflicht.offen`). -/
example :
    let vor := gastfreund ⟨2027, 3, 1⟩ ⟨2027, 4, 15⟩ .ja
    let nachKurz := gastfreund ⟨2027, 4, 18⟩ ⟨2027, 4, 20⟩ .ja
    mitUnterbrechung vor { gastfreund ⟨2027, 4, 18⟩ ⟨2027, 5, 31⟩ .ja with art := .fahrzeugOderZelt } .nein = .offen ∧
    mitUnterbrechung vor { gastfreund ⟨2027, 4, 18⟩ ⟨2027, 5, 31⟩ .ja with gruppe := .staatsgast } .nein = .offen ∧
    mitUnterbrechung vor { nachKurz with anderswoGemeldet := false } .nein = .offen ∧
    mitUnterbrechung vor nachKurz .nein = .ausgenommen .unentgeltlichZweiMonate := by
  decide

/-- Beispiele (Review PR #880, Randfälle): Eine Anmeldung am Tag der Unterkunftnahme ist rechtzeitig; bei Ummeldung ist eine
    Abmeldung vor der Anmeldung nicht „gleichzeitig“; die Dauer in Tagen zählt vom Tag der Unterkunftnahme (3. bis 8. März:
    drei Tage); ein Wohnsitz mit Mittelpunkt und Naheverhältnis 0 ist Hauptwohnsitz (zwei gleiche: Gleichstand, ein weiterer
    ohne Mittelpunkt ändert das nicht); im Beherbergungsbetrieb gilt weder die Drei-Tage-Ausnahme (Abs 2 Z 1) noch die
    Ausnahme für Unentgeltliche (Abs 3 Z 1), beide nur in Wohnungen. -/
example :
    anmeldung 10 10 = .rechtzeitig ∧
    umzugErfuellt true { einzug := 10, auszug := 9, anmeldungTag := 12, abmeldungTag := 11 } = false ∧
    dauerTage (gastfreund ⟨2027, 3, 5⟩ ⟨2027, 3, 8⟩ .nein) = 3 ∧
    hauptwohnsitz [{ id := 1, mittelpunkt := true, naheverhaeltnis := 0 }] = .eindeutig 1 ∧
    hauptwohnsitz [{ id := 1, mittelpunkt := true, naheverhaeltnis := 0 },
                   { id := 2, mittelpunkt := true, naheverhaeltnis := 0 }] = .gleichstand ∧
    hauptwohnsitz [{ id := 1, mittelpunkt := true, naheverhaeltnis := 0 },
                   { id := 2, mittelpunkt := false, naheverhaeltnis := 5 }] = .eindeutig 1 ∧
    meldepflicht { gastfreund ⟨2027, 3, 5⟩ ⟨2027, 3, 6⟩ .nein with art := .beherbergungsbetrieb, anderswoGemeldet := false }
      = .pflicht ∧
    meldepflicht { gastfreund ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ .ja with art := .beherbergungsbetrieb } = .pflicht := by
  decide

/-! ## § 5: Unterkunft in Beherbergungsbetrieben -/

/-- Ergebnis der Prüfung der Anmeldung eines Gastes nach § 5 Abs 1 MeldeG. -/
inductive GastAnmeldung where
  /-- Unverzüglich und innerhalb von 24 Stunden. -/
  | rechtzeitig
  /-- Nach mehr als 24 Stunden, oder innerhalb von 24 Stunden, aber nicht unverzüglich. -/
  | verspaetet
  /-- Innerhalb von 24 Stunden; ob unverzüglich, ist eine offene Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 5 Abs 1 Satz 1 MeldeG: Der Gast hat sich „unverzüglich, jedenfalls aber innerhalb von 24 Stunden nach dem Eintreffen“
    anzumelden. `minuten`: Zeit vom Eintreffen bis zur Anmeldung; `unverzueglich`: Wertung (ohne Voreinstellung). -/
def gastAnmeldung (minuten : Nat) (unverzueglich : Grundlagen.Wertung.Wertung) : GastAnmeldung :=
  if 24 * 60 < minuten then .verspaetet
  else
    match unverzueglich with
    | .ja => .rechtzeitig
    | .nein => .verspaetet
    | .offen => .offen

/-- Befund (für jede Wertung; ausgewiesen: entfaltet den ersten Zweig von `gastAnmeldung`): Nach mehr als 24 Stunden ist die
    Anmeldung verspätet, auch wenn der Grund der Verzögerung
    entschuldbar wäre; die Wertung „unverzüglich“ kann die Höchstfrist nur verkürzen, nie verlängern. -/
theorem nach_24_stunden_verspaetet (m : Nat) (u : Grundlagen.Wertung.Wertung) (h : 24 * 60 < m) :
    gastAnmeldung m u = .verspaetet := by
  simp [gastAnmeldung, h]

/-- Befund (für alle Eingaben): Rechtzeitig ist eine Anmeldung nur innerhalb von 24 Stunden und nur, wenn sie unverzüglich war. -/
theorem rechtzeitig_nur_unverzueglich (m : Nat) (u : Grundlagen.Wertung.Wertung) (h : gastAnmeldung m u = .rechtzeitig) :
    m ≤ 24 * 60 ∧ u = .ja := by
  unfold gastAnmeldung at h
  by_cases hm : 24 * 60 < m
  · simp [hm] at h
  · simp only [hm, ↓reduceIte] at h
    cases u <;> simp at h
    exact ⟨by omega, rfl⟩

/-- Grenze § 5 Abs 1 (beidseitig, jeder Ausgang): nach genau 24 Stunden (1 440 Minuten) noch rechtzeitig, wenn unverzüglich,
    nach 24 Stunden und einer Minute verspätet; nicht unverzüglich verspätet, Wertung offen offen. -/
theorem gast_24_stunden_grenze :
    gastAnmeldung 1440 .ja = .rechtzeitig ∧ gastAnmeldung 1441 .ja = .verspaetet ∧
    gastAnmeldung 60 .nein = .verspaetet ∧ gastAnmeldung 60 .offen = .offen := by
  decide

/-- § 5 Abs 2 MeldeG: Wer in einem Beherbergungsbetrieb „länger als zwei Monate Unterkunft nimmt“, unterliegt der Meldepflicht
    nach §§ 3 f. Länger als zwei Monate: Die Unterkunft endet nach dem Tag, der zwei Monate nach dem Eintreffen durch seine Zahl
    entspricht (Zählung wie `hoechstensZweiMonate`, Lesart). -/
def langzeitgast (eintreffen ende : Grundlagen.Datum) : Bool :=
  (Grundlagen.Datum.plusMonate eintreffen 2).toTag < ende.toTag

/-- § 5 Abs 2 MeldeG: Die Meldung nach §§ 3 f ist „spätestens am dritten Tag nach Ablauf der zwei Monate“ fällig. Tageszahl
    des letzten Tages; die zwei Monate laufen bis zum Ende des Tages, der durch seine Zahl dem Tag des Eintreffens entspricht
    (Lesart, wie § 902 Abs 2 ABGB und § 32 Abs 2 AVG; das MeldeG sagt es nicht). -/
def langzeitgastFrist (eintreffen : Grundlagen.Datum) : Nat :=
  (Grundlagen.Datum.plusMonate eintreffen 2).toTag + 3

/-- Zwei Monate später liegt kalendarisch nach dem Ausgangstag (Hilfssatz für gültige Daten). -/
theorem lt_plusMonate (d : Grundlagen.Datum) (n : Nat) (hn : 1 ≤ n) (hd : d.gueltig = true) :
    Grundlagen.Datum.lt d (Grundlagen.Datum.plusMonate d n) = true := by
  have hk := (Grundlagen.Datum.plusMonate_klemmt d n hd).1
  rw [Grundlagen.Datum.lt_iff_schluessel d _ hd hk]
  have h31 : Grundlagen.Datum.tageImMonat d.jahr d.monat ≤ 31 := by
    unfold Grundlagen.Datum.tageImMonat
    split <;> (try split) <;> omega
  simp only [Grundlagen.Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd hk
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
  obtain ⟨⟨⟨k1, k2⟩, k3⟩, k4⟩ := hk
  simp only [Grundlagen.Datum.schluessel, Grundlagen.Datum.plusMonate] at k1 k2 k3 ⊢
  omega

/-- Befund (für jedes gültige Datum ab 1600, eine Rechnung): Die Nachfrist des § 5 Abs 2 für den Langzeitgast im Hotel reicht
    über die Frist des § 3 Abs 1 hinaus. Bewiesen ist die Rechnung: der Tag, den § 5 Abs 2 lässt, liegt
    nach dem letzten Tag der Frist des § 3 Abs 1. Dass für den Gast in einer Wohnung, der länger als zwei Monate bleibt, die
    Frist des § 3 Abs 1 ab der Unterkunftnahme gilt, ist die Lesart des Modells. Für den Gast in einer Wohnung, für den die Ausnahme des § 2 Abs 3 Z 1 nicht greift, gilt
    § 3 Abs 1: drei Tage nach der Unterkunftnahme. Wer sich erst an dem Tag anmeldet, den § 5 Abs 2 dem Hotelgast lässt, ist
    in der Wohnung verspätet (`anmeldung`). Ob § 5 Abs 2 sinngemäß gilt, wenn sich ein Aufenthalt in einer Wohnung erst
    nachträglich über zwei Monate verlängert, sagt das Gesetz nicht; das Modell entscheidet es nicht. -/
theorem wohnung_ohne_nachfrist (d : Grundlagen.Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
    anmeldung d.toTag (langzeitgastFrist d) = .verspaetet := by
  have hk := (Grundlagen.Datum.plusMonate_klemmt d 2 hd).1
  have hlt := Grundlagen.Datum.toTag_lt d _ hd hk h1600 (lt_plusMonate d 2 (by decide) hd)
  unfold anmeldung langzeitgastFrist
  have h1 : ¬ (Grundlagen.Datum.plusMonate d 2).toTag + 3 < d.toTag := by omega
  have h2 : ¬ (Grundlagen.Datum.plusMonate d 2).toTag + 3 ≤ d.toTag + 3 := by omega
  simp [h1, h2]

/-- Grenze § 5 Abs 2 (beidseitig): Eintreffen am 1. März 2027; bis 1. Mai sind es nicht mehr als zwei Monate, bis 2. Mai
    schon. Die Meldung nach §§ 3 f ist spätestens am 4. Mai 2027 fällig (am 5. Mai verspätet); in einer Wohnung wäre der letzte
    Tag der 4. März. -/
theorem langzeitgast_grenze :
    langzeitgast ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ = false ∧ langzeitgast ⟨2027, 3, 1⟩ ⟨2027, 5, 2⟩ = true ∧
    langzeitgastFrist ⟨2027, 3, 1⟩ = Grundlagen.Datum.toTag ⟨2027, 5, 4⟩ ∧
    Grundlagen.Datum.toTag ⟨2027, 5, 5⟩ = langzeitgastFrist ⟨2027, 3, 1⟩ + 1 ∧
    anmeldung (Grundlagen.Datum.toTag ⟨2027, 3, 1⟩) (Grundlagen.Datum.toTag ⟨2027, 3, 4⟩) = .rechtzeitig ∧
    anmeldung (Grundlagen.Datum.toTag ⟨2027, 3, 1⟩) (Grundlagen.Datum.toTag ⟨2027, 3, 5⟩) = .verspaetet := by
  decide

/-- § 5 Abs 3 Satz 1 MeldeG: Menschen, „die in einem familiären Verbund leben“, unterliegen der Meldepflicht nach Abs 1 nicht,
    wenn sich zumindest ein Gast anmeldet und zu seinen Mitreisenden Vor- und Familiennamen und Geburtsdatum angibt.
    `familiaererVerbund` ist eine Wertung (unbestimmter Begriff), `mitreisendeAngegeben` eine Tatsache. Ergebnis als Wertung:
    `ja` heißt ausgenommen, `nein` nicht ausgenommen, `offen` nicht entschieden. -/
def familieAusgenommen (familiaererVerbund : Grundlagen.Wertung.Wertung) (mitreisendeAngegeben : Bool) :
    Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und familiaererVerbund (Grundlagen.Wertung.Wertung.ofBool mitreisendeAngegeben)

/-- Eine Reisegruppe im Sinn von § 5 Abs 3 Satz 2 und 3 MeldeG. -/
structure Reisegruppe where
  /-- Zahl der Gäste der Gruppe. Ob der Reiseleiter mitzählt, sagt das Gesetz nicht; der Aufrufer zählt (Lesart). -/
  gaeste : Nat
  /-- Der Reiseleiter legt bei der Unterkunftnahme eine Sammelliste mit den verlangten Angaben vor und bestätigt sie mit seiner
      Unterschrift. -/
  sammelliste : Bool
  /-- Tage, die die Gruppe gemeinsam im selben Beherbergungsbetrieb Unterkunft nimmt. -/
  tage : Nat
  deriving DecidableEq, Repr

/-- § 5 Abs 3 Satz 2 und 3 MeldeG: Mitglieder einer „mindestens acht Gäste umfassenden Reisegruppe mit Ausnahme des
    Reiseleiters“ sind von der Meldepflicht nach Abs 1 ausgenommen, wenn die Sammelliste vorliegt; das gilt nur, wenn die Gruppe
    „nicht länger als zwei Wochen“ (14 Tage, Lesart) gemeinsam im selben Betrieb wohnt. -/
def reisegruppeAusgenommen (g : Reisegruppe) (istReiseleiter : Bool) : Bool :=
  !istReiseleiter && 8 ≤ g.gaeste && g.sammelliste && g.tage ≤ 14

/-- Befund (für jede Reisegruppe; ausgewiesen: entfaltet `reisegruppeAusgenommen`): Die Ausnahme für Reisegruppen gilt für den
    Reiseleiter nie. Andere Ausnahmen (etwa § 5
    Abs 3 Satz 1 für den familiären Verbund oder § 2 Abs 2 Z 2) bleiben für ihn möglich. -/
theorem reiseleiter_meldet_sich (g : Reisegruppe) : reisegruppeAusgenommen g true = false := by
  simp [reisegruppeAusgenommen]

/-- Grenzen § 5 Abs 3 (beidseitig): acht Gäste ja, sieben nein; 14 Tage ja, 15 nein; ohne Sammelliste nein. Familie: mit
    Angaben zu den Mitreisenden ausgenommen, ohne nicht; ist der familiäre Verbund offen, bleibt es offen. -/
theorem reisegruppe_grenzen :
    reisegruppeAusgenommen ⟨8, true, 14⟩ false = true ∧ reisegruppeAusgenommen ⟨7, true, 14⟩ false = false ∧
    reisegruppeAusgenommen ⟨8, true, 15⟩ false = false ∧ reisegruppeAusgenommen ⟨8, false, 14⟩ false = false ∧
    familieAusgenommen .ja true = .ja ∧ familieAusgenommen .ja false = .nein ∧
    familieAusgenommen .offen true = .offen ∧ familieAusgenommen .nein true = .nein := by
  decide

/-! ## Schnittstelle für die Offen-Ausgänge (`Grundlagen.WertungSchnittstelle`) -/

section Schnittstelle
open Grundlagen.WertungSchnittstelle
open Grundlagen.Wertung (Wertung)

/-- Hilfssatz: Die Wertung „unentgeltlich“ wirkt nur im letzten Zweig von `meldepflicht`. Entweder hängt das Ergebnis nicht an
    ihr und ist ohne sie entschieden, oder es ist bei offener Wertung `offen` und folgt sonst der Wertung (`ja`: ausgenommen
    nach § 2 Abs 3 Z 1, `nein`: zu melden). -/
theorem meldepflicht_wertung (a : Aufnahme) (u : Wertung) :
    (meldepflicht { a with unentgeltlich := u } = meldepflicht { a with unentgeltlich := .offen } ∧
        meldepflicht { a with unentgeltlich := .offen } ≠ .offen) ∨
      (meldepflicht { a with unentgeltlich := .offen } = .offen ∧
        meldepflicht { a with unentgeltlich := u } =
          (match u with | .ja => .ausgenommen .unentgeltlichZweiMonate | .nein => .pflicht | .offen => .offen)) := by
  simp only [meldepflicht, hoechstensDreiTage, hoechstensZweiMonate]
  by_cases hc0 : (a.art == Unterkunft.fahrzeugOderZelt && decide (a.ende.toTag ≤ a.beginn.toTag + 3)) = true <;> (try simp only [Bool.not_eq_true] at hc0) <;> simp only [hc0, Bool.false_eq_true, ite_true, ite_false, true_and, ne_eq, reduceCtorEq, not_false_eq_true, true_or] <;>
  by_cases hc1 : (a.art != Unterkunft.beherbergungsbetrieb && decide (a.ende.toTag ≤ a.beginn.toTag + 3)) = true <;> (try simp only [Bool.not_eq_true] at hc1) <;> simp only [hc1, Bool.false_eq_true, ite_true, ite_false, true_and, reduceCtorEq, not_false_eq_true, true_or] <;>
  by_cases hc2 : (a.gruppe == Personengruppe.staatsgast) = true <;> (try simp only [Bool.not_eq_true] at hc2) <;> simp only [hc2, Bool.false_eq_true, ite_true, ite_false, true_and, reduceCtorEq, not_false_eq_true, true_or] <;>
  by_cases hc3 : (a.art != Unterkunft.beherbergungsbetrieb && a.gruppe == Personengruppe.amtssitzausweis) = true <;> (try simp only [Bool.not_eq_true] at hc3) <;> simp only [hc3, Bool.false_eq_true, ite_true, ite_false, true_and, reduceCtorEq, not_false_eq_true, true_or] <;>
  by_cases hc4 : (a.gruppe == Personengruppe.angehalten) = true <;> (try simp only [Bool.not_eq_true] at hc4) <;> simp only [hc4, Bool.false_eq_true, ite_true, ite_false, true_and, reduceCtorEq, not_false_eq_true, true_or] <;>
  by_cases hc5 : (!a.anderswoGemeldet) = true <;> (try simp only [Bool.not_eq_true] at hc5) <;> simp only [hc5, Bool.false_eq_true, ite_true, ite_false, true_and, reduceCtorEq, not_false_eq_true, true_or] <;>
  by_cases hc6 : (a.gruppe == Personengruppe.pflegling) = true <;> (try simp only [Bool.not_eq_true] at hc6) <;> simp only [hc6, Bool.false_eq_true, ite_true, ite_false, true_and, reduceCtorEq, not_false_eq_true, true_or] <;>
  by_cases hc7 : (a.gruppe == Personengruppe.minderjaehrigImHeim) = true <;> (try simp only [Bool.not_eq_true] at hc7) <;> simp only [hc7, Bool.false_eq_true, ite_true, ite_false, true_and, reduceCtorEq, not_false_eq_true, true_or] <;>
  by_cases hc8 : (a.gruppe == Personengruppe.gemeinschaftsunterkunft) = true <;> (try simp only [Bool.not_eq_true] at hc8) <;> simp only [hc8, Bool.false_eq_true, ite_true, ite_false, true_and, reduceCtorEq, not_false_eq_true, true_or] <;>
  by_cases hc9 : (a.art != Unterkunft.beherbergungsbetrieb && decide (a.ende.toTag ≤ (a.beginn.plusMonate 2).toTag)) = true <;> (try simp only [Bool.not_eq_true] at hc9) <;> simp only [hc9, Bool.false_eq_true, ite_true, ite_false, true_and, reduceCtorEq, not_false_eq_true, true_or] <;>
  cases u <;> simp

/-- Hilfssatz: Ist die Wertung „unentgeltlich“ entschieden, ist `meldepflicht` nie `offen`. -/
theorem meldepflicht_nie_offen (a : Aufnahme) (u : Wertung) (hu : u ≠ .offen) :
    meldepflicht { a with unentgeltlich := u } ≠ .offen := by
  rcases meldepflicht_wertung a u with ⟨h1, h2⟩ | ⟨_, h1⟩
  · rw [h1]; exact h2
  · rw [h1]; cases u <;> simp_all

/-- `Meldepflicht` ist ein flacher Ergebnistyp mit dem Offen-Ausgang `offen`. -/
instance : Verfeinerbar Meldepflicht := Verfeinerbar.flach Meldepflicht.offen

/-- **Satz (Monotonie und Exaktheit, Schnittstelle):** Für jede Unterkunftnahme ist `meldepflicht` als Funktion der Wertung
    „unentgeltlich“ (§ 2 Abs 3 Z 1) monoton: Wer sie entscheidet, macht aus `offen` ein entschiedenes Ergebnis und ändert nie ein
    entschiedenes. Der Offen-Ausgang ist exakt: Ist das Ergebnis offen, gehen `ja` (ausgenommen) und `nein` (zu melden)
    verschieden aus. -/
theorem meldepflicht_monoton_exakt (a : Aufnahme) :
    Monoton (fun u => meldepflicht { a with unentgeltlich := u }) ∧
      Exakt (fun u => meldepflicht { a with unentgeltlich := u }) := by
  refine ⟨?_, ?_⟩
  · intro v v' h
    show meldepflicht { a with unentgeltlich := v } = .offen ∨
      meldepflicht { a with unentgeltlich := v } = meldepflicht { a with unentgeltlich := v' }
    rcases h with h | h
    · subst h
      rcases meldepflicht_wertung a v' with ⟨h', _⟩ | ⟨ho, _⟩
      · exact Or.inr h'.symm
      · exact Or.inl ho
    · subst h; exact Or.inr rfl
  · intro v ho
    have ho' : meldepflicht { a with unentgeltlich := v } = .offen := Decidable.of_not_not ho
    have hv : v = .offen := by
      cases v
      · exact absurd ho' (meldepflicht_nie_offen a .ja (by decide))
      · exact absurd ho' (meldepflicht_nie_offen a .nein (by decide))
      · rfl
    subst hv
    have hj := meldepflicht_nie_offen a .ja (by decide)
    have hn := meldepflicht_nie_offen a .nein (by decide)
    have hj' := meldepflicht_wertung a .ja
    have hn' := meldepflicht_wertung a .nein
    refine ⟨.ja, .nein, Or.inl rfl, Or.inl rfl, hj, hn, ?_⟩
    show ¬ (_ = Meldepflicht.offen ∨ _ = _)
    rcases hj' with ⟨h1, _⟩ | ⟨_, h1⟩ <;> rcases hn' with ⟨h2, _⟩ | ⟨_, h2⟩ <;> simp_all

/-- `GastAnmeldung` ist ein flacher Ergebnistyp mit dem Offen-Ausgang `offen`. -/
instance : Verfeinerbar GastAnmeldung := Verfeinerbar.flach GastAnmeldung.offen

/-- **Satz (Monotonie und Exaktheit, Schnittstelle):** Für jede Zeit bis zur Anmeldung ist `gastAnmeldung` als Funktion der
    Wertung „unverzüglich“ (§ 5 Abs 1) monoton, und ihr Offen-Ausgang ist exakt (`ja`: rechtzeitig, `nein`: verspätet). -/
theorem gastAnmeldung_monoton_exakt (m : Nat) :
    Monoton (gastAnmeldung m) ∧ Exakt (gastAnmeldung m) := by
  refine ⟨?_, ?_⟩
  · intro v v' h
    show gastAnmeldung m v = .offen ∨ gastAnmeldung m v = gastAnmeldung m v'
    rcases h with h | h
    · subst h; by_cases hm : 24 * 60 < m <;> simp [gastAnmeldung, hm]
    · subst h; exact Or.inr rfl
  · intro v ho
    have ho' : gastAnmeldung m v = .offen := Decidable.of_not_not ho
    have hm : ¬ 24 * 60 < m := by
      intro hm; simp [gastAnmeldung, hm] at ho'
    have hv : v = .offen := by
      cases v <;> simp only [gastAnmeldung, hm, ite_false, reduceCtorEq] at ho' ⊢
    subst hv
    refine ⟨.ja, .nein, Or.inl rfl, Or.inl rfl, ?_, ?_, ?_⟩ <;>
      simp [gastAnmeldung, hm, Verfeinerbar.Verfeinert, Verfeinerbar.Entschieden]

/-- **Satz (Monotonie, Schnittstelle):** Für alle zwei Abschnitte ist `mitUnterbrechung` als Funktion der Wertung „aufgegeben“
    monoton. Exakt ist der Offen-Ausgang hier nicht immer: `offen` kann auch von der Wertung „unentgeltlich“ in einem Abschnitt
    oder von verschiedenen Angaben der Abschnitte kommen (siehe `Meldepflicht.offen`); dann entscheidet „aufgegeben“ allein nicht. -/
theorem mitUnterbrechung_monoton (vor nach : Aufnahme) : Monoton (mitUnterbrechung vor nach) := by
  intro v v' h
  show mitUnterbrechung vor nach v = .offen ∨ mitUnterbrechung vor nach v = mitUnterbrechung vor nach v'
  rcases h with h | h
  · subst h
    simp only [mitUnterbrechung]
    generalize zusammen (meldepflicht vor) (meldepflicht nach) = g
    generalize (if gleicheAngaben vor nach = true then meldepflicht { vor with ende := nach.ende }
      else if (g == Meldepflicht.pflicht) = true then Meldepflicht.pflicht else Meldepflicht.offen) = s
    by_cases hs : s = g <;> cases v' <;> simp_all
  · subst h; exact Or.inr rfl

end Schnittstelle

end AustrianLawLean.MeldeG.Meldepflicht
