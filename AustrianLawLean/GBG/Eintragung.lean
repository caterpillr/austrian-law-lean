import AustrianLawLean.ABGB.Kauf
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.GBG.Grundbuchsfristen

/-!
# Grundbuch: Eintragungsgrundsatz, Arten der Eintragung und Urkunden (GBG §§ 4, 8, 9, 26, 27, 31, 32, 33)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (Gesetzesnummer `10001941`): § 4 (`NOR12025520`), § 8 (`NOR12025524`), § 9 (`NOR12025525`), § 26 (`NOR12025542`), § 27 (`NOR40138273`),
§ 31 (`NOR40204928`), § 32 (`NOR12025548`), § 33 (`NOR40173191`).

Zitate:
* **§ 4 GBG:** „Die Erwerbung, Übertragung, Beschränkung und Aufhebung der bücherlichen Rechte (§ 9)
  wird nur durch ihre Eintragungen in das Hauptbuch erwirkt.“
* **§ 8 GBG:** „Die grundbücherlichen Eintragungen sind: 1. Einverleibungen (unbedingte
  Rechtserwerbungen oder Löschungen – Intabulationen oder Extabulationen), die ohne weitere
  Rechtfertigung oder 2. Vormerkungen (bedingte Rechtserwerbungen oder Löschungen – Pränotationen),
  die nur unter der Bedingung ihrer nachfolgenden Rechtfertigung die Erwerbung, Übertragung,
  Beschränkung oder Erlöschung bücherlicher Rechte bewirken, oder 3. bloße Anmerkungen.“
* **§ 9 GBG:** „Im Grundbuch können nur dingliche Rechte und Lasten, ferner das Wiederkaufs- und das
  Vorkaufsrecht (§§ 1070 und 1073 ABGB.) sowie das Bestandrecht (§ 1095 ABGB.) eingetragen werden.“
* **§ 26 GBG:** „(1) Einverleibungen und Vormerkungen können nur auf Grund von Urkunden bewilligt
  werden, die in der zu ihrer Gültigkeit vorgeschriebenen Form ausgefertigt sind. (2) Diese Urkunden
  müssen, wenn es sich um die Erwerbung oder Umänderung eines dinglichen Rechtes handelt, einen
  gültigen Rechtsgrund enthalten.“
* **§ 27 GBG:** „(1) Die Urkunden, auf Grund deren eine bücherliche Eintragung geschehen soll, müssen
  frei von solchen sichtbaren Mängeln sein, durch die ihre Glaubwürdigkeit geschwächt wird, und, wenn
  sie aus mehreren Bogen bestehen, so geheftet sein, daß kein Bogen unterschoben werden kann. Sie
  müssen ferner einwandfrei lesbar und zur Aufnahme in die Urkundendatenbank (§ 2 Abs. 4 GUG)
  geeignet sein. (2) Sie müssen auch eine solche Bezeichnung der an dem Rechtsgeschäft beteiligten
  Personen enthalten, dass diese nicht mit anderen verwechselt werden können; bei natürlichen
  Personen muss das Geburtsdatum angegeben werden, bei Rechtsträgern, die im Firmenbuch eingetragen
  sind, die Firmenbuchnummer, und bei inländischen Vereinen die Vereinsregisterzahl (ZVR-Zahl). (3)
  Diese Urkunden müssen überdies die Angabe des Ortes, Tages, Monates und Jahres der Ausfertigung der
  Urkunde enthalten.“
* **§ 31 Abs 1 und 2 GBG:** „(1) Die Einverleibung (§ 8 Z 1) kann nur auf Grund öffentlicher
  Urkunden oder solcher Privaturkunden geschehen, auf denen die Unterschriften der Parteien
  gerichtlich oder notariell beglaubigt sind und der Beglaubigungsvermerk bei natürlichen Personen
  auch das Geburtsdatum enthält. (2) Die gerichtliche oder notarielle Beglaubigung der Unterschrift
  auf einer Privaturkunde ist nicht erforderlich, wenn diese Urkunde mit der genehmigenden Erklärung
  einer Behörde des Bundes oder eines Landes versehen ist, die berufen erscheint, die Interessen
  desjenigen wahrzunehmen, dessen Recht beschränkt, belastet, aufgehoben oder auf eine andere Person
  übertragen werden soll.“
* **§ 32 Abs 1 GBG:** „Privaturkunden, auf Grund deren eine Einverleibung stattfinden soll, müssen
  außer den Erfordernissen der §§ 26, 27 enthalten: a) die genaue Angabe der Liegenschaft oder des
  Rechtes, in betreff deren die Einverleibung erfolgen soll; b) die ausdrückliche Erklärung
  desjenigen, dessen Recht beschränkt, belastet, aufgehoben oder auf eine andere Person übertragen
  werden soll, daß er in die Einverleibung einwillige.“
* **§ 33 Abs 1 lit a GBG:** „Öffentliche Urkunden, auf Grund deren Einverleibungen stattfinden
  können, sind: a) die über Rechtsgeschäfte von einer öffentlichen Behörde oder von einem Notar
  innerhalb der Grenzen ihrer Amtsbefugnisse aufgenommenen Urkunden, wenn sie mit den im § 32
  vorgeschriebenen Erfordernissen versehen sind;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz, Abfrage „GBG § n“, höchstens zehn Treffer je Paragraph; mehr Treffer wurden nicht gelesen). Die Rechtssätze sind zum Teil zu früheren Fassungen ergangen.

* **RS0010950** (`ECLI:AT:OGH0002:1977:RS0010950`): Zu § 26 und § 32: Eine einzige `Urkunde` trägt Rechtsgrund und Aufsandungserklärung. »Eine Grundbuchsurkunde ist in ihrer Gesamtheit zu beurteilen. Auch die Aufsandungserklärung ist ein Teil des Konsensualvertrages. Es genügt daher bei einer Höchstbetragshypothek, wenn die in der Haftungserklärung angeführten Forderungen in der Aufsandungserklärung durch Angabe der möglichen Rechtsgründe präzisiert werden.«
* **RS0060642** (`ECLI:AT:OGH0002:1989:RS0060642`): Zu § 32 Abs 1 lit b, als Satz: `ohne_aufsandung_nicht_einverleibbar` (Anwendung auf die Einverleibung des Eigentums, Analogie). »Bleiben Zweifel daran offen, ob eine ausdrückliche Aufsandungserklärung desjenigen, dessen Recht beschränkt, belastet oder aufgehoben werden soll, vorhanden ist, kann in der Abweisung des Antrages auf lastenfreie Abschreibung von Liegenschaftsteilstücken kein Rechtsirrtum erblickt werden.«
* **RS0000264** (`ECLI:AT:OGH0002:1981:RS0000264`): nicht modelliert: Zug-um-Zug-Verpflichtung bei Veräußerung (§ 26).
* **RS0002546** (`ECLI:AT:OGH0002:1970:RS0002546`): nicht modelliert: Gütergemeinschaft bloß angemerkt (§ 4).
* **RS0003037** (`ECLI:AT:OGH0002:1983:RS0003037`): nicht modelliert: Übernahme einer Last durch den Ersteher.
* **RS0004550** (`ECLI:AT:OGH0002:1971:RS0004550`): nicht modelliert: welche Urteile § 33 Abs 1 lit d erfüllen (`gerichtlichVollziehbar` ist eine Wertung).
* **RS0004558** (`ECLI:AT:OGH0002:1958:RS0004558`): nicht modelliert: Rechtsgrund in Urteilen (§ 33).
* **RS0004572** (`ECLI:AT:OGH0002:1958:RS0004572`): nicht modelliert: Einverleibung auf Grund rechtskräftiger Urteile.
* **RS0008391** (`ECLI:AT:OGH0002:1952:RS0008391`): nicht modelliert: Amtsbestätigung nach § 178 AußStrG (§ 33).
* **RS0008396** (`ECLI:AT:OGH0002:1923:RS0008396`): nicht modelliert: Rechtskraft der Bestätigung (§ 33).
* **RS0010723** (`ECLI:AT:OGH0002:1980:RS0010723`): nicht modelliert: Veräußerungs- und Belastungsverbot (§ 364c ABGB).
* **RS0010817** (`ECLI:AT:OGH0002:1979:RS0010817`): nicht modelliert: Oberösterreichische Bauordnung.
* **RS0011107** (`ECLI:AT:OGH0002:1992:RS0011107`): nicht modelliert: Begriff des Rechtsgrundes (§ 26 Abs 2; `rechtsgrundGueltig` ist Eingabe).
* **RS0011230** (`ECLI:AT:OGH0002:1960:RS0011230`): nicht modelliert: Klagebegehren auf Einwilligung.
* **RS0011256** (`ECLI:AT:OGH0002:1966:RS0011256`): Zu § 4, nur zitiert (siehe `ABGB.Kauf` und § 29): »Das Eigentum an einer veräußerten Liegenschaft geht grundsätzlich schon im Zeitpunkt des Einlangens des (vom Grundbuchsgericht erst später bewilligten und vollzogenen) Grundbuchsgesuches auf den Erwerber über (so schon 3 Ob 462/59 = JBl 1960 S 295; mit ablehnender Besprechung von Wahle).«
* **RS0011389** (`ECLI:AT:OGH0002:1938:RS0011389`): nicht modelliert: Form der Übertragung einer Hypothekarforderung.
* **RS0011645** (`ECLI:AT:OGH0002:1993:RS0011645`): nicht modelliert: Urteil nach § 367 EO (§ 33).
* **RS0016154** (`ECLI:AT:OGH0002:1994:RS0016154`): nicht modelliert: deklarative Eintragung nach § 1422 ABGB (§ 8).
* **RS0020157** (`ECLI:AT:OGH0002:1950:RS0020157`): nicht modelliert: Nachweis beim Vorkaufsrecht.
* **RS0022851** (`ECLI:AT:OGH0002:1993:RS0022851`): nicht einschlägig: Rechtsmittelrecht.
* **RS0024878** (`ECLI:AT:OGH0002:1957:RS0024878`): nicht modelliert: Fristablauf beim Vorkaufsrecht.
* **RS0035178** (`ECLI:AT:OGH0002:1977:RS0035178`): nicht modelliert: Nachweis der Vertretungsbefugnis.
* **RS0045887** (`ECLI:AT:OGH0002:1973:RS0045887`): nicht modelliert: Berichtigung nach § 136.
* **RS0060248** (`ECLI:AT:OGH0002:1995:RS0060248`): nicht modelliert: Vormerkung des Wohnungseigentumsbewerbers.
* **RS0060269** (`ECLI:AT:OGH0002:1961:RS0060269`): nicht modelliert: Anwartschaften sind nicht verdinglichbar.
* **RS0060277** (`ECLI:AT:OGH0002:1975:RS0060277`): nicht modelliert: Anwartschaften (§ 8).
* **RS0060300** (`ECLI:AT:OGH0002:1972:RS0060300`): nicht modelliert: Nichtigkeit grundbuchswidriger Eintragungen.
* **RS0060311** (`ECLI:AT:OGH0002:1957:RS0060311`): Grundverkehrsgenehmigung bei der Vormerkung: gerechnet in `GBG.Vormerkung.vormerkbar35`.
* **RS0060364** (`ECLI:AT:OGH0002:1960:RS0060364`): nicht modelliert: Nachweis einer Bedingung.
* **RS0060413** (`ECLI:AT:OGH0002:1981:RS0060413`): nicht modelliert: Rechtsgrund bei Urkunden nach § 33 Abs 1 lit d.
* **RS0060427** (`ECLI:AT:OGH0002:1993:RS0060427`): zweifelhafte Genehmigungsbedürftigkeit: gerechnet in `GBG.Vormerkung.vormerkbar35`.
* **RS0060430** (`ECLI:AT:OGH0002:1985:RS0060430`): nicht modelliert: Rechtsgrund des Pfandrechts (§ 26 Abs 2).
* **RS0060458** (`ECLI:AT:OGH0002:1974:RS0060458`): Zu § 27 Abs 1, nur zitiert: »Das im § 27 Abs 1 GBG aufgestellte Erfordernis des Fehlens sichtbarer Mängel auf Urkunden, auf Grund deren die beantragte bücherliche Eintragung geschehen soll, bezweckt, daß nicht durch Einfügungen Unklarheiten über die im Vertrage festgehaltenen Rechte und Verbindlichkeiten der Vertragsparteien geschaffen werden und auch nicht der Verdacht erweckt wird, daß nachträglich der Vertragsinhalt einseitig abgeändert wurde.«
* **RS0060474** (`ECLI:AT:OGH0002:1971:RS0060474`): Zu §§ 27 und 35 (`GBG.Vormerkung.vormerkbar35`): »Auf Grund einer mit einem Mangel nach § 27 GBG behafteten Urkunde ist auch die Vormerkung der darin begründeten dinglichen Rechte unzulässig.«
* **RS0060479** (`ECLI:AT:OGH0002:1974:RS0060479`): nicht modelliert: Einfügungen in Urkunden (§ 27).
* **RS0060482** (`ECLI:AT:OGH0002:1990:RS0060482`): Zu § 27 Abs 2, nur zitiert: »Es ist gleichgültig, ob das Geburtsdatum der am Rechtsgeschäft beteiligten natürlichen Personen bei erstmaliger Nennung der Beteiligten (im allgemeinen im Einleitungssatz), im Verlaufe des weiteren Textes der Urkunde, vor allem in der Aufsandungserklärung oder erst beim letzten Teil der Urkunde über das Rechtsgeschäft, nämlich den die Urkunde abschließenden Unterschriften, genannt wird. Auf die Frage, ob das Geburtsdatum dadurch zum Bestandteil der Unterschrift wird, kommt es gar nicht an. Durch Anführung des Geburtsdatums der am Rechtsgeschäft beteiligten natürlichen Personen an irgendeiner der genannten Urkundenstellen wird dem Wortlaut und dem Sinn des § 27 Abs 2 GBG 1955 Genüge getan.«
* **RS0060680** (`ECLI:AT:OGH0002:1981:RS0060680`): nicht modelliert: Inhalt des Ausspruchs nach § 33 Abs 1 lit d.
* **RS0062340** (`ECLI:AT:OGH0002:1995:RS0062340`): nicht modelliert: Berichtigung nach § 136.
* **RS0097536** (`ECLI:AT:OGH0002:1996:RS0097536`): nicht modelliert: Eintragungsart des Verbots nach § 364c ABGB.
* **RS0105966** (`ECLI:AT:OGH0002:1996:RS0105966`): nicht modelliert: Nachweis eines Bedingungseintritts.
* **RS0108861** (`ECLI:AT:OGH0002:1997:RS0108861`): nicht modelliert: Zweck des § 32 Abs 1 lit a.
* **RS0110534** (`ECLI:AT:OGH0002:1998:RS0110534`): Zu § 27 Abs 1, Lesart (nur zitiert; `ohneSichtbareMaengel` ist Eingabe): »§ 27 Abs 1 GBG ist dann nicht im strengsten Sinn ihres Wortlautes zu verstehen, wenn dies im Einzelfall unter Berücksichtigung der Art der Eintragung und ihres Zweckes nicht geboten ist.«
* **RS0110762** (`ECLI:AT:OGH0002:1998:RS0110762`): nicht modelliert: Vertrag zugunsten Dritter.
* **RS0113380** (`ECLI:AT:OGH0002:2000:RS0113380`): nicht modelliert: Rechtsgrund bei Wohnungsrecht und Fruchtgenuss.
* **RS0115743** (`ECLI:AT:OGH0002:2001:RS0115743`): Lesart zu § 32 Abs 1 lit b: ausdrückliche Erklärung. »§ 32 Abs 1 lit b GBG verlangt für die Einverleibung von Rechten auf Grund von Privaturkunden eine ausdrückliche Erklärung des Vormanns, dass er in die Einverleibung einwilligt. Das erfordert grundsätzlich auch die namentliche Angabe der Person des Rechtserwerbers, doch genügt es, wenn sich diese völlig eindeutig aus dem Kontext der Erklärung ergibt (vgl 5 Ob 78/90) (hier: Gütergemeinschaftsvertrages der Ehegatten).«
* **RS0116318** (`ECLI:AT:OGH0002:2002:RS0116318`): nicht modelliert: Kaufpreis als wesentlicher Vertragsbestandteil.
* **RS0118477** (`ECLI:AT:OGH0002:2003:RS0118477`): nicht modelliert: Anmerkung im Wohnungseigentum ohne Aufsandung.
* **RS0118537** (`ECLI:AT:OGH0002:2003:RS0118537`): nicht modelliert: Umwandlung einer Dienstbarkeit.
* **RS0122463** (`ECLI:AT:OGH0002:2007:RS0122463`): nicht modelliert: Eintragung des Bestandrechts.
* **RS0124536** (`ECLI:AT:OGH0002:2008:RS0124536`): nicht modelliert: Nachtragsurkunde mit Aufsandungserklärung.
* **RS0125697** (`ECLI:AT:OGH0002:2009:RS0125697`): nicht modelliert: Amtsbestätigung nach § 182 AußStrG.
* **RS0131542** (`ECLI:AT:OGH0002:2017:RS0131542`): nicht modelliert: Antragslegitimation außerbücherlicher Eigentümer.
* **RS0132143** (`ECLI:AT:OGH0002:2018:RS0132143`): nicht modelliert: Zweigniederlassung.
* **RS0133643** (`ECLI:AT:OGH0002:2021:RS0133643`): Zu § 27 Abs 2, nur zitiert: »Als am Rechtsgeschäft beteiligte Personen im Sinn des § 27 Abs 2 GBG sind nur diejenigen natürlichen Personen anzusehen, die tatsächlich Partei im grundbuchsrechtlichen Sinn sind. Organschaftliche Vertreter oder Prokuristen eines Rechtsträgers, die im Firmenbuch eingetragen sind und für diesen einen – Eintragungsgrundlage bildenden – Vertrag unterschreiben, sind weder Parteien im grundbuchsrechtlichen Sinn noch am Rechtsgeschäft beteiligte Personen im Sinn des § 27 Abs 2 GBG. Der Angabe ihres Geburtsdatums (im Sinn des § 27 Abs 2 zweiter Satz GBG) und dessen Beglaubigung im Sinn des § 31 GBG bedarf es nicht.«
* **RS0133819** (`ECLI:AT:OGH0002:2021:RS0133819`): nicht einschlägig: Hypothekenbankengesetz.

**VwGH und VfGH** (Rechtssätze, „GBG § n“, abgefragt am 22. Dezember 2026):

* VwGH (`ECLI:AT:VWGH:1995:1995050135.X02`): Zu § 20 lit b, nur zitiert: Die Ersichtlichmachung von Stellplätzen nach der Oö BauO ist eine Anmerkung.
* Nicht modelliert (Gebühren-, Agrar-, Bau-, Wasser-, Straßen-, Verfahrensrecht oder ohne Aussage zu den gerechneten Fragen): VfGH `ECLI:AT:VFGH:2021:G32.2021`, VfGH `ECLI:AT:VFGH:1960:B283.1960`, VwGH `ECLI:AT:VWGH:1995:1993070156.X03`, VwGH `ECLI:AT:VWGH:1995:1995050135.X03`, VwGH `ECLI:AT:VWGH:1995:1995050135.X04`, VwGH `ECLI:AT:VWGH:1995:1995050135.X06`, VwGH `ECLI:AT:VWGH:2010:2007170141.X01`, VwGH `ECLI:AT:VWGH:1994:1994070034.X01`, VwGH `ECLI:AT:VWGH:2026:RA2026040018.L08`, VwGH `ECLI:AT:VWGH:2010:2006170142.X01`, VwGH `ECLI:AT:VWGH:2006:2005070125.X05`, VwGH `ECLI:AT:VWGH:2023:RA2022070026.L08`, VwGH `ECLI:AT:VWGH:2017:RA2015070085.L06`, VwGH `ECLI:AT:VWGH:2015:2012070137.X07`, VwGH `ECLI:AT:VWGH:2014:2012050166.X03`, VwGH `ECLI:AT:VWGH:2013:2013070079.X01`, VwGH `ECLI:AT:VWGH:2012:2008070173.X02`, VwGH `ECLI:AT:VWGH:2011:2009070105.X01`, VwGH `ECLI:AT:VWGH:2011:2009070105.X02`, VwGH `ECLI:AT:VWGH:2008:2007050010.X02`, VwGH `ECLI:AT:VWGH:2015:2013160177.X01`, VwGH `ECLI:AT:VWGH:2006:2004050257.X04`, VwGH `ECLI:AT:VWGH:2000:1999050268.X03`, VwGH `ECLI:AT:VWGH:1997:1997070159.X02`, VwGH `ECLI:AT:VWGH:1995:1995050135.X01`, VwGH `ECLI:AT:VWGH:2002:2000050178.X01`, VwGH `ECLI:AT:VWGH:1978:1978000967.X01`.

## Spannungen

Keine dokumentierte Abweichung zwischen Wortlaut und Rechtsprechung in den gerechneten Fragen.

## Befunde

* **Ohne Aufsandungserklärung keine Einverleibung (`ohne_aufsandung_nicht_einverleibbar`):** Egal wie
  vollständig die übrige Urkunde ist, fehlt die ausdrückliche Einwilligung des Verkäufers in die
  Einverleibung, kann das Eigentum nicht eingetragen werden (§ 32 Abs 1 lit b, auch für öffentliche
  Urkunden nach § 33 Abs 1 lit a).
* **Beglaubigung nur für Privaturkunden (`oeffentliche_urkunde_ohne_beglaubigung`):** Eine
  öffentliche Urkunde (Notariatsakt) braucht keine Beglaubigung der Unterschriften; eine Privaturkunde
  (der übliche Kaufvertrag) schon, samt Geburtsdatum im Beglaubigungsvermerk
  (`privaturkunde_braucht_beglaubigung`).
* **Eintragung statt Vertrag (`ohne_eintragung_kein_erwerb`):** Ohne jede Eintragung ändert sich das
  bücherliche Recht nicht, mit Einverleibung unbedingt, mit Vormerkung nur bedingt (§§ 4, 8).
* **Jeder einzelne Mangel genügt (`jeder_mangel_verhindert`):** Die Mängelliste enthält genau die
  Erfordernisse der §§ 26, 27, 31, 32; fehlt eines, ist die Urkunde nicht einverleibungsfähig.
* **Alte Urkunden (`uebergang_2009_und_2012`):** Vor 2009 datierte Urkunden brauchen keine Firmenbuch- oder ZVR-Nummer,
  vor dem 1. Mai 2012 datierte nicht die Lesbarkeit für die Urkundendatenbank.

## Annahmen

* Die „Form“ nach § 26 Abs 1, der „gültige Rechtsgrund“ nach § 26 Abs 2 und das Fehlen „sichtbarer Mängel“ (§ 27
  Abs 1) sind Eingaben (Bool). Dass Anmerkungen keine Rechtsänderung bewirken, ist eine Lesart: § 8 Z 1 und 2
  beschreiben die Wirkung für Einverleibung und Vormerkung, Z 3 nennt ‚bloße Anmerkungen‘.
* Zwei Zeugen nach § 34 (`Beglaubigung.zeugen34`) setzen voraus, dass die Voraussetzungen dort erfüllt sind
  (`GBG.Urkundennachweis.zeugenErsetzenBeglaubigung`; die `Pruefungen.Wohnungskaufvertrag` rechnet sie mit dem
  Kaufpreis).

## Übergangsrecht

§ 137 Abs 4 und 5 GBG (am RIS gelesen): Vor dem 1. Jänner 2009 datierte Urkunden müssen bloß den zu diesem Zeitpunkt
geltenden Bestimmungen entsprechen (§ 27 Abs 2 und 3 idF BGBl. I Nr. 100/2008: etwa ohne Firmenbuchnummer), vor dem
1. Mai 2012 datierte bloß den früheren (§ 27 Abs 1 Satz 2, Lesbarkeit; BGBl. I Nr. 30/2012). Die Lesbarkeit nach
Datum rechnet `maengel` (Tag der maßgeblichen Unterfertigung; `uebergang_2009_und_2012`); § 31 Abs 1 (Geburtsdatum im
Beglaubigungsvermerk) rechnet nach heutigem Recht.

## Mutationstest

Nach den Review-Befunden mit `tools/mutiere.py -j 1`, nur die geänderten Definitionen (`maengel`, `einverleibbar`): 37 Mutanten, 36 gültig, alle getötet, 1 ungültig. `einverleibbar` hat keinen gültigen
Werkzeug-Mutanten; der Handmutant (`length ≤ 1` statt `isEmpty`) wird getötet.

## Nicht modelliert

Die Prüfung durch das Grundbuchsgericht im Verfahren (§§ 94 ff), Vormerkung im Einzelnen (siehe `GBG.Vormerkung`),
Rechtfertigung (`GBG.Rechtfertigung`), Berichtigung, Löschung, Urkundensammlung, ausländische Urkunden und Vollmachten
(§ 31 Abs 3 bis 6, `GBG.Urkundennachweis`), Aufsandungserklärung in besonderer Urkunde (§ 32 Abs 2,
ebenda), sonstige öffentliche Urkunden (§ 33 Abs 1 lit b bis d, ebenda), die Rangordnung (`GBG.Rangordnung`), Gebühren
(`GGG`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 8, 9, 26, 27, 31, 32, 33 GBG, OGH RS0010950, RS0060642 | `ohne_aufsandung_nicht_einverleibbar`, `privaturkunde_braucht_beglaubigung`, `jeder_mangel_verhindert`

namespace AustrianLawLean.GBG.Eintragung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.GBG.Grundbuchsfristen (neuesRecht)

/-- Arten der Eintragung (§ 8). -/
inductive Eintragungsart where
  /-- Einverleibung (Intabulation): unbedingte Rechtserwerbung (§ 8 Z 1). -/
  | einverleibung
  /-- Vormerkung (Pränotation): bedingte Rechtserwerbung (§ 8 Z 2). -/
  | vormerkung
  /-- Bloße Anmerkung (§ 8 Z 3). -/
  | anmerkung
  deriving DecidableEq, Repr

/-- Wirkung einer Eintragung auf das bücherliche Recht. -/
inductive Wirkung where
  /-- Das Recht wird unbedingt erworben (Einverleibung). -/
  | unbedingterErwerb
  /-- Das Recht wird nur unter der Bedingung der Rechtfertigung erworben (Vormerkung). -/
  | bedingterErwerb
  /-- Keine Änderung des bücherlichen Rechts (keine Eintragung oder bloße Anmerkung; Lesart zu § 8
      Z 3, siehe Dateikopf). -/
  | keineRechtsaenderung
  deriving DecidableEq, Repr

/-- § 4 mit § 8: Wirkung einer (möglichen) Eintragung; `none` heißt: nicht eingetragen.
    @key 10001941/p4/t1
    @key 10001941/p8 -/
def wirkung : Option Eintragungsart → Wirkung
  | some .einverleibung => .unbedingterErwerb
  | some .vormerkung => .bedingterErwerb
  | some .anmerkung => .keineRechtsaenderung
  | none => .keineRechtsaenderung

/-- Befund (§ 4): Ohne Eintragung ändert sich das bücherliche Recht nicht. -/
theorem ohne_eintragung_kein_erwerb : wirkung none = .keineRechtsaenderung := rfl

/-- Gegenstände, die im Grundbuch stehen können (§ 9). -/
inductive Recht where
  | dingRecht
  | dingLast
  | wiederkaufsrecht
  | vorkaufsrecht
  | bestandrecht
  /-- Etwa eine bloße Geldforderung ohne Pfandrecht. -/
  | persoenlicheForderung
  deriving DecidableEq, Repr

/-- § 9: Eintragbar sind dingliche Rechte und Lasten, Wiederkaufs-, Vorkaufs- und Bestandrecht.
    @key 10001941/p9/t1 -/
def eintragbar : Recht → Bool
  | .persoenlicheForderung => false
  | _ => true

/-- Art der Urkunde (§ 31 Abs 1, § 33 Abs 1 lit a). -/
inductive Urkundenart where
  /-- Öffentliche Urkunde, etwa Notariatsakt (§ 33 Abs 1 lit a). -/
  | oeffentlich
  /-- Privaturkunde, etwa der übliche schriftliche Kaufvertrag. -/
  | privat
  deriving DecidableEq, Repr

/-- Beglaubigung der Unterschriften der Parteien (§ 31 Abs 1). -/
inductive Beglaubigung where
  | keine
  | gerichtlich
  | notariell
  /-- § 34: Mitfertigung durch zwei glaubwürdige Zeugen in geringfügigen Grundbuchssachen, deren Voraussetzungen
      erfüllt sind (`GBG.Urkundennachweis.zeugenErsetzenBeglaubigung`). -/
  | zeugen34
  deriving DecidableEq, Repr

/-- Eine Urkunde, auf Grund derer die Einverleibung des Eigentums begehrt wird. -/
structure Urkunde where
  /-- Öffentliche Urkunde oder Privaturkunde. -/
  art : Urkundenart
  /-- § 26 Abs 1: in der zur Gültigkeit vorgeschriebenen Form ausgefertigt. -/
  formGueltig : Bool
  /-- § 26 Abs 2: enthält einen gültigen Rechtsgrund (hier: gültiger Kaufvertrag). -/
  rechtsgrundGueltig : Bool
  /-- § 27 Abs 1: frei von sichtbaren Mängeln, geheftet. -/
  ohneSichtbareMaengel : Bool
  /-- § 27 Abs 1 Satz 2: einwandfrei lesbar und für die Urkundendatenbank geeignet. -/
  lesbar : Bool
  /-- § 27 Abs 2: Personen unverwechselbar bezeichnet; bei natürlichen Personen mit Geburtsdatum. -/
  personenBezeichnet : Bool
  /-- § 27 Abs 2 (Urkunden ab 1. 1. 2009): Firmenbuchnummer bzw. ZVR-Zahl angegeben, soweit ein solcher Rechtsträger
      beteiligt ist (sonst wahr). -/
  registernummernAngegeben : Bool
  /-- § 27 Abs 3: Ort, Tag, Monat und Jahr der Ausfertigung. -/
  ortUndDatum : Bool
  /-- § 31 Abs 1: Beglaubigung der Unterschriften der Parteien. -/
  beglaubigung : Beglaubigung
  /-- § 31 Abs 1: Der Beglaubigungsvermerk enthält bei natürlichen Personen das Geburtsdatum. -/
  vermerkMitGeburtsdatum : Bool
  /-- § 31 Abs 2: Die Privaturkunde trägt die genehmigende Erklärung einer Behörde. -/
  behoerdlicheGenehmigung : Bool
  /-- § 32 Abs 1 lit a: genaue Angabe der Liegenschaft. -/
  liegenschaftBezeichnet : Bool
  /-- § 32 Abs 1 lit b: ausdrückliche Erklärung des Verkäufers, in die Einverleibung
      einzuwilligen (Aufsandungserklärung). -/
  aufsandungserklaerung : Bool
  deriving DecidableEq, Repr

/-- Die Mängel, an denen eine Einverleibung scheitert. -/
inductive Mangel where
  | form
  | rechtsgrund
  | sichtbareMaengel
  | nichtLesbar
  | personenNichtBezeichnet
  | ortUndDatumFehlt
  | unterschriftenNichtBeglaubigt
  | beglaubigungsvermerkOhneGeburtsdatum
  | liegenschaftNichtBezeichnet
  | aufsandungserklaerungFehlt
  deriving DecidableEq, Repr

/-- Eine Beglaubigung der Unterschriften ist erforderlich: bei Privaturkunden ohne behördliche
    Genehmigung (§ 31 Abs 1 und 2). -/
def beglaubigungNoetig (u : Urkunde) : Bool :=
  u.art == .privat && !u.behoerdlicheGenehmigung

/-- Die Mängel einer Urkunde nach §§ 26, 27, 31 Abs 1 und 2, 32 Abs 1 und 33 Abs 1 lit a, nach dem Tag der maßgeblichen
    Unterfertigung (§ 137 Abs 4 und 5: vor dem 1. 1. 2009 datierte Urkunden brauchen keine Firmenbuch- und ZVR-Nummer, vor
    dem 1. 5. 2012 datierte nicht die Lesbarkeit für die Urkundendatenbank). Welche Unterschrift bei zweiseitigen Rechtsgeschäften
    maßgeblich ist, hängt vom Tag des Gesuches ab (OGH RS0126075): `GBG.Schlussbestimmungen.massgeblicheUnterfertigung137`.
    @key 10001941/p26
    @key 10001941/p27
    @key 10001941/p31/abs1
    @key 10001941/p31/abs2
    @key 10001941/p32/abs1
    @key 10001941/p33/abs1/lita
    @key 10001941/p33/abs1/satz1 -/
def maengel (u : Urkunde) (massgeblicheUnterfertigung : Datum) : List Mangel :=
  (if u.formGueltig then [] else [.form]) ++
  (if u.rechtsgrundGueltig then [] else [.rechtsgrund]) ++
  (if u.ohneSichtbareMaengel then [] else [.sichtbareMaengel]) ++
  (if u.lesbar || !neuesRecht .mai2012 massgeblicheUnterfertigung then [] else [.nichtLesbar]) ++
  (if u.personenBezeichnet && (u.registernummernAngegeben || !neuesRecht .jaenner2009 massgeblicheUnterfertigung) then []
    else [.personenNichtBezeichnet]) ++
  (if u.ortUndDatum then [] else [.ortUndDatumFehlt]) ++
  (if beglaubigungNoetig u && u.beglaubigung == .keine
    then [.unterschriftenNichtBeglaubigt] else []) ++
  (if beglaubigungNoetig u && u.beglaubigung != .keine && u.beglaubigung != .zeugen34 && !u.vermerkMitGeburtsdatum
    then [.beglaubigungsvermerkOhneGeburtsdatum] else []) ++
  (if u.liegenschaftBezeichnet then [] else [.liegenschaftNichtBezeichnet]) ++
  (if u.aufsandungserklaerung then [] else [.aufsandungserklaerungFehlt])

/-- Die Urkunde genügt für die Einverleibung des Eigentums (keine Mängel). -/
def einverleibbar (u : Urkunde) (massgeblicheUnterfertigung : Datum) : Bool := (maengel u massgeblicheUnterfertigung).isEmpty

/-- Befund (§ 32 Abs 1 lit b): Ohne Aufsandungserklärung ist die Urkunde nicht einverleibungsfähig,
    gleichgültig, was sonst darin steht. -/
theorem ohne_aufsandung_nicht_einverleibbar (u : Urkunde) (d : Datum) (h : u.aufsandungserklaerung = false) :
    einverleibbar u d = false ∧ Mangel.aufsandungserklaerungFehlt ∈ maengel u d := by
  simp [einverleibbar, maengel, h]

/-- Befund (§ 31 Abs 1): Eine Privaturkunde ohne Beglaubigung (und ohne behördliche Genehmigung)
    ist nicht einverleibungsfähig. -/
theorem privaturkunde_braucht_beglaubigung (u : Urkunde) (d : Datum) (hp : u.art = .privat)
    (hb : u.beglaubigung = .keine) (hg : u.behoerdlicheGenehmigung = false) :
    einverleibbar u d = false := by
  simp [einverleibbar, maengel, beglaubigungNoetig, hp, hb, hg]

/-- Befund (§ 31 Abs 1, § 33 Abs 1 lit a): Bei einer öffentlichen Urkunde ist nie die Beglaubigung
    der Unterschriften der Grund für die Abweisung. -/
theorem oeffentliche_urkunde_ohne_beglaubigung (u : Urkunde) (d : Datum) (ho : u.art = .oeffentlich) :
    Mangel.unterschriftenNichtBeglaubigt ∉ maengel u d ∧
    Mangel.beglaubigungsvermerkOhneGeburtsdatum ∉ maengel u d := by
  simp [maengel, beglaubigungNoetig, ho]

/-- Eine vollständige Urkunde: Privaturkunde, notariell beglaubigt (mit Geburtsdatum), mit
    Aufsandungserklärung. -/
def musterUrkunde : Urkunde where
  art := .privat
  formGueltig := true
  rechtsgrundGueltig := true
  ohneSichtbareMaengel := true
  lesbar := true
  personenBezeichnet := true
  registernummernAngegeben := true
  ortUndDatum := true
  beglaubigung := .notariell
  vermerkMitGeburtsdatum := true
  behoerdlicheGenehmigung := false
  liegenschaftBezeichnet := true
  aufsandungserklaerung := true

/-- Ein Datum nach allen Übergangsregeln, für die Beispiele. -/
def musterDatum : Datum := ⟨2026, 12, 1⟩

/-- Nicht-Leerheit: Die Musterurkunde ist einverleibungsfähig, und ein Notariatsakt ohne
    Beglaubigung ebenfalls. -/
theorem muster_einverleibbar :
    einverleibbar musterUrkunde musterDatum = true ∧
    einverleibbar { musterUrkunde with art := .oeffentlich, beglaubigung := .keine,
                                       vermerkMitGeburtsdatum := false } musterDatum = true ∧
    einverleibbar { musterUrkunde with art := .privat, beglaubigung := .keine,
                                       behoerdlicheGenehmigung := true } musterDatum = true := by
  decide

/-- Befund: Jedes einzelne Erfordernis ist notwendig; fehlt eines der zehn, scheitert die
    Einverleibung, und die Mängelliste nennt genau diesen Mangel. -/
theorem jeder_mangel_verhindert :
    maengel { musterUrkunde with formGueltig := false } musterDatum = [.form] ∧
    maengel { musterUrkunde with rechtsgrundGueltig := false } musterDatum = [.rechtsgrund] ∧
    maengel { musterUrkunde with ohneSichtbareMaengel := false } musterDatum = [.sichtbareMaengel] ∧
    maengel { musterUrkunde with lesbar := false } musterDatum = [.nichtLesbar] ∧
    maengel { musterUrkunde with personenBezeichnet := false } musterDatum = [.personenNichtBezeichnet] ∧
    maengel { musterUrkunde with ortUndDatum := false } musterDatum = [.ortUndDatumFehlt] ∧
    maengel { musterUrkunde with beglaubigung := .keine } musterDatum = [.unterschriftenNichtBeglaubigt] ∧
    maengel { musterUrkunde with vermerkMitGeburtsdatum := false } musterDatum
      = [.beglaubigungsvermerkOhneGeburtsdatum] ∧
    maengel { musterUrkunde with liegenschaftBezeichnet := false } musterDatum
      = [.liegenschaftNichtBezeichnet] ∧
    maengel { musterUrkunde with aufsandungserklaerung := false } musterDatum
      = [.aufsandungserklaerungFehlt] := by
  decide

/-- § 31 Abs 1 und § 34: Das Geburtsdatum muss auch im gerichtlichen Vermerk stehen; bei Zeugen nach § 34 gibt es keinen
    Beglaubigungsvermerk. -/
theorem vermerk_nur_bei_beglaubigung :
    maengel { musterUrkunde with beglaubigung := .gerichtlich, vermerkMitGeburtsdatum := false } musterDatum
      = [.beglaubigungsvermerkOhneGeburtsdatum] ∧
    maengel { musterUrkunde with beglaubigung := .zeugen34, vermerkMitGeburtsdatum := false } musterDatum = [] := by
  decide

/-- § 27 Abs 1 Satz 2 und Abs 2 mit § 137 Abs 4 und 5: die Grenztage. Die Lesbarkeit zählt ab Urkunden vom 1. 5. 2012,
    die Firmenbuch- und ZVR-Nummer ab Urkunden vom 1. 1. 2009; das Geburtsdatum war schon vorher verlangt. -/
theorem uebergang_2009_und_2012 :
    maengel { musterUrkunde with lesbar := false } ⟨2012, 4, 30⟩ = [] ∧
      maengel { musterUrkunde with lesbar := false } ⟨2012, 5, 1⟩ = [.nichtLesbar] ∧
      maengel { musterUrkunde with registernummernAngegeben := false } ⟨2008, 12, 31⟩ = [] ∧
      maengel { musterUrkunde with registernummernAngegeben := false } ⟨2009, 1, 1⟩ = [.personenNichtBezeichnet] ∧
      maengel { musterUrkunde with personenBezeichnet := false } ⟨2008, 12, 31⟩ = [.personenNichtBezeichnet] := by
  decide

/-- Beispiele zu §§ 4, 8, 9: alle Ausgänge von `wirkung` und `eintragbar`. -/
example : wirkung (some .einverleibung) = .unbedingterErwerb ∧
    wirkung (some .vormerkung) = .bedingterErwerb ∧
    wirkung (some .anmerkung) = .keineRechtsaenderung ∧
    eintragbar .vorkaufsrecht = true ∧ eintragbar .persoenlicheForderung = false := by
  decide

end AustrianLawLean.GBG.Eintragung
