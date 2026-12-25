import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Holzbau149

/-!
# Gewerbeordnung: was Handwerker zusätzlich dürfen (§ 150) und welche Tätigkeiten frei sind (§ 162 GewO 1994)

Ein Bäcker darf auch Torten machen, ein Hafner auch Fliesen legen. § 150 zählt für viele Handwerke auf, was sie neben ihrem eigenen Fach tun dürfen. Was dort nicht steht, ist damit weder erlaubt
noch verboten: Die Antwort heißt ‚aus dieser Stelle nicht‘. Die Rechte reichen nicht weiter: Darf ein Handwerk das Fach eines zweiten und dieses das eines dritten, darf das erste das dritte nicht schon
deshalb. § 162 nennt 19 Tätigkeiten, für die keine Meisterprüfung nötig ist, und die Handwerke, die sie jedenfalls auch ausüben dürfen.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 150 (`NOR40194291`) seit 17. Oktober 2017, § 162 (`NOR40194332`) seit 17. Oktober
2017. Vorfassungen für den Verweis in Abs 13: § 150 (`NOR40042477`, `NOR40096342`, `NOR40140957`). Vor dem Beginn gibt das Modul keine Antwort.

Zitate:
* **§ 150 GewO** (`NOR40194291`):
  * § 150 Abs 1 Satz 1: „Bäcker (§ 94 Z 3) sind auch berechtigt, Konditorbackwaren sowie Mehlspeisen (zB Torten) herzustellen.“
  * § 150 Abs 1 Satz 2: „Sie sind weiters berechtigt, in den dem Verkauf gewidmeten Räumen ihre Erzeugnisse - auch garniert als Imbisse - einschließlich der im ersten Satz genannten Produkte zu verabreichen und nichtalkoholische Getränke und Bier in handelsüblichen verschlossenen Gefäßen auszuschenken.“
  * § 150 Abs 1 Satz 3: „Bei Ausübung der Verabreichungs- und Ausschankrechte muss der Charakter des Betriebes als Erzeugungsbetrieb gewahrt bleiben.“
  * § 150 Abs 2 Satz 1: „Einer Gewerbeberechtigung für das Gewerbe der Bodenleger (§ 94 Z 7) bedarf es unbeschadet der Rechte anderer Gewerbetreibender für das Verlegen von Belägen an Böden, Wand und Decke sowie für die Herstellung des hiefür nötigen Untergrundes; hievon ausgenommen ist das Verlegen von Kunststein-, Naturstein-, Steingut- und keramischen Belägen sowie von Tapeten und Wandbespannungen.“
  * § 150 Abs 2 Satz 2: „Bodenleger sind unbeschadet der Rechte der Tischler auch berechtigt, Parkettböden zu verlegen.“
  * § 150 Abs 2a Satz 1: „Einer Gewerbeberechtigung für das Gewerbe der Baumeister (§ 94 Z 5) bedarf es für“
  * § 150 Abs 2a Z 1: „das Aufräumen von Baustellen, bestehend im Zusammentragen und eigenverantwortlichen Trennen von Bauschutt und -abfällen entsprechend der Wiederverwertbarkeit einschließlich des Bereitstellens zum Abtransport sowie im Reinigen von Baumaschinen und Bauwerkzeugen durch Beseitigen von Rückständen mittels einfacher mechanischer Methoden, wie Abkratzen, Abspachteln und dergleichen und nachfolgendem Abspritzen mit Wasser, unter Verwendung ausschließlich eigener Arbeitsgeräte,“
  * § 150 Abs 2a Z 2: „die statisch nicht belangreiche Demontage und Entfernung von dauerhaft mit dem Mauerwerk verbundenen Gegenständen wie etwa Fliesen, Türstöcken, Fensterstöcken, Fußböden sowie von Gipskartonwänden sowie von fest verschraubten Gegenständen, wie etwa Sanitäranlagen, zur Vorbereitung des Abrisses des Gebäudes,“
  * § 150 Abs 2a Z 3: „das Verschließen von Bauwerksfugen.“
  * § 150 Abs 2a Schlussteil: „In Fällen, in denen sich diese Tätigkeiten auf die Ausführung von Bauarbeiten gemäß § 149 Abs. 1 beziehen, sind auch Holzbau-Meister (§ 94 Z 82) zur Ausübung dieser Tätigkeiten berechtigt.“
  * § 150 Abs 2b: „Einer Gewerbeberechtigung für das Gewerbe der Stuckateure und Trockenausbauer (§ 94 Z 67) bedarf es für das Verspachteln von bereits montierten Gipskartonplatten.“
  * § 150 Abs 2c: „Einer Gewerbeberechtigung für das Gewerbe der Wärme-, Kälte-, Schall- und Branddämmer (§ 94 Z 79) bedarf es unbeschadet der den Dachdeckern gemäß Abs. 3 zustehenden Rechte für das Bauwerksabdichten (Abdichter gegen Feuchtigkeit, Druckwasser und Zugluft, Schwarzdecker).“
  * § 150 Abs 3: „Dachdecker (§ 94 Z 11) sind auch zur Ausführung der Tätigkeiten der Schwarzdecker und der Abdichter gegen Feuchtigkeit und Druckwasser berechtigt.“
  * § 150 Abs 4 Satz 1: „Den Fleischern (§ 94 Z 19) stehen auch folgende Rechte zu:“
  * § 150 Abs 4 Z 1: „das Zubereiten von Fleisch, Fleischwaren und Geflügel in einfacher Art, von Brotaufstrichen, belegten Brötchen und von Salaten,“
  * § 150 Abs 4 Z 2: „die Verabreichung der in Z 1 genannten Speisen mit den üblichen kalten Beigaben in einfacher Art in den dem Verkauf gewidmeten Räumen,“
  * § 150 Abs 4 Z 3: „der Verkauf von warmen oder angerichteten kalten Speisen im Umfang der Z 1 und 2,“
  * § 150 Abs 4 Z 4: „der Ausschank von nichtalkoholischen Getränken und Bier in handelsüblichen verschlossenen Gefäßen in den dem Verkauf gewidmeten Räumen.“
  * § 150 Abs 5 Satz 1: „Berufsfotografen (§ 94 Z 20) sind auch zur Herstellung von Videofilmen berechtigt.“
  * § 150 Abs 5 Satz 2: „Unbeschadet der Rechte von Berufsfotografen ist das Gewerbe Pressefotografie und Fotodesign kein reglementiertes Gewerbe gemäß § 94 Z 20.“
  * § 150 Abs 5 Satz 3: „Pressefotografen und Fotodesigner dürfen für Unternehmer, Träger der Selbstverwaltung und Gebietskörperschaften tätig werden, sofern ihre Fotografien ausschließlich zur Nutzung im Rahmen der selbständigen wirtschaftlichen Tätigkeit des Unternehmers oder des Aufgabenbereichs des Trägers der Selbstverwaltung bzw. der Gebietskörperschaft bestimmt sind.“
  * § 150 Abs 6 Satz 1: „Gold- und Silberschmiede (§ 94 Z 29) sind auch zum Stechen von Ohrläppchen unter Verwendung von sterilen Einweg-Ohrlochknöpfen nach vorheriger Hautdesinfektion sowie zur Anbringung eines künstlichen Zahn- oder Hautschmuckes (Kristall) mittels Klebstoff sowie zur Ausübung der Tätigkeiten des Gewerbes des Metalldesigners berechtigt.“
  * § 150 Abs 6 Satz 2: „Gold-, Silber- und Metallschläger (§ 94 Z 29) sind auch zur Ausübung der Tätigkeiten des Gewerbes der Metalldesigner (§ 94 Z 51) berechtigt.“
  * § 150 Abs 7: „Hafner (§ 94 Z 30) sind auch berechtigt, die Tätigkeiten der Keramiker sowie der Platten- und Fliesenleger (§ 94 Z 38) auszuüben.“
  * § 150 Abs 8 Satz 1: „Gewerbetreibende, die das verbundene Handwerk Heizungstechnik; Lüftungstechnik (§ 94 Z 31) ausüben, sind unbeschadet der Rechte anderer Gewerbetreibender auch berechtigt, die notwendigen Wasser- und Gasanschlüsse auszuführen und im Zusammenhang mit im Rahmen ihres Gewerbes ausgeübten Instandhaltungs- und Instandsetzungsarbeiten Reinigungsarbeiten an rauchgasseitigen Flächen von Feuerstätten durchzuführen.“
  * § 150 Abs 8 Satz 2: „Weiters sind sie auch zur Ausübung der Tätigkeiten des Gewerbes der Kälte- und Klimatechnik (§ 94 Z 37) berechtigt.“
  * § 150 Abs 9 Satz 1: „Kälte- und Klimatechniker (§ 94 Z 37) sind auch zur Ausübung der Tätigkeiten der Mechatroniker für Elektromaschinenbau und Automatisierung (§ 94 Z 49), der Mechatroniker für Elektronik, Büro- und EDV-Systemtechnik (§ 94 Z 49) und der Heizungstechnik; Lüftungstechnik (§ 94 Z 31) berechtigt.“
  * § 150 Abs 9 Satz 2: „Sie sind unbeschadet der Rechte der Gewerbetreibenden, die zur Ausübung des Gewerbes der Elektrotechnik (§ 94 Z 16) berechtigt sind, zum Anschluss der selbst hergestellten Maschinen und Anlagen sowie der selbst errichteten Anlagen an bestehende und ausreichend dimensionierte Stromversorgungsleitungen berechtigt.“
  * § 150 Abs 10: „Kommunikationselektroniker (§ 94 Z 39) sind auch berechtigt, die Tätigkeiten der Mechatroniker für Elektromaschinenbau und Automatisierung und der Mechatroniker für Elektronik, Büro- und EDV-Systemtechnik auszuüben.“
  * § 150 Abs 11: „Konditoren (Zuckerbäcker) einschließlich der Lebzelter und der Kanditen-, Gefrorenes- und Schokoladewarenerzeuger (§ 94 Z 40) sind zur Herstellung von Gebäck und Weißbrot berechtigt; weiters sind sie berechtigt, in den dem Verkauf gewidmeten Räumen kleine kalte und warme Speisen zu verabreichen sowie Getränke auszuschenken; bei Ausübung dieser Rechte muss der Charakter des Betriebes als Konditorerzeugungsbetrieb gewahrt bleiben.“
  * § 150 Abs 12 Satz 1: „Einer Gewerbeberechtigung für das Gewerbe Kraftfahrzeugtechnik (§ 94 Z 43) bedarf es unbeschadet der Rechte anderer Gewerbetreibender (Metalltechnik für Schmiede und Fahrzeugbau, Karosseriebau- und Karosserielackiertechniker, Metalltechnik für Land- und Baumaschinen) für die Erzeugung und Instandsetzung von Kraftfahrzeugen (Motoren und Fahrgestellen) und von deren elektrischen und elektronischen Anlagen.“
  * § 150 Abs 12 Satz 2: „Kraftfahrzeugtechniker sind auch zur Verrichtung der Tätigkeiten der Metalltechnik für Metall- und Maschinenbau, Metalltechnik für Schmiede und Fahrzeugbau, Karosseriebau- und Karosserielackiertechniker, der Metalltechnik für Land- und Baumaschinen sowie der Tapezierer und Sattler an Kraftfahrzeugen berechtigt.“
  * § 150 Abs 13: „Metalltechniker für Land- und Baumaschinen (§ 94 Z 59) sind auch berechtigt, die Tätigkeiten der Kraftfahrzeugtechniker (§ 94 Z 43) und der Mechatroniker für Maschinen- und Fertigungstechnik (§ 94 Z 39) auszuüben.“
  * § 150 Abs 14: „Maler und Anstreicher (§ 94 Z 47) sind auch zum Verkleiden von Wänden und Decken mit Tapeten und zum Anbringen von Anstrichen und Beschichtungen zum Zweck der Wärmeisolierung berechtigt.“
  * § 150 Abs 15 Satz 1: „Mechatroniker für Maschinen- und Fertigungstechnik (§ 94 Z 49) sind auch zum Instandsetzen von Motorrädern, zur Ausübung der Gewerbe der Metalltechnik für Metall- und Maschinenbau (§ 94 Z 59), der Metalltechnik für Land- und Baumaschinen (§ 94 Z 59), der Mechatroniker für Elektronik, Büro- und EDV-Systemtechnik (§ 94 Z 49) und der Mechatroniker für Elektromaschinenbau und Automatisierung (§ 94 Z 49) sowie der Tätigkeiten der Kälte- und Klimatechniker (§ 94 Z 37) berechtigt.“
  * § 150 Abs 15 Satz 2: „Mechatroniker für Elektromaschinenbau und Automatisierung (§ 94 Z 49) sind auch zur Ausübung der Tätigkeiten der Kälte- und Klimatechniker (§ 94 Z 37) sowie der Tätigkeiten der Kommunikationselektroniker (§ 94 Z 39) berechtigt.“
  * § 150 Abs 15 Satz 3: „Mechatroniker für Elektronik, Büro- und EDV-Systemtechnik sind auch zur Ausübung der Tätigkeiten der Kälte- und Klimatechniker (§ 94 Z 37) sowie zur Ausübung der Tätigkeiten der Kommunikationselektroniker (§ 94 Z 39) berechtigt.“
  * § 150 Abs 15 Satz 4: „Die Gewerbetreibenden, die zur Ausübung eines der in § 94 Z 49 angeführten Gewerbe berechtigt sind, sind unbeschadet der Rechte der Gewerbetreibenden, die zur Ausübung des Gewerbes der Elektrotechnik (§ 94 Z 16) berechtigt sind, zum Anschluss der selbst hergestellten Maschinen und Anlagen sowie der selbst errichteten Anlagen an bestehende und ausreichend dimensionierte Stromversorgungsleitungen berechtigt.“
  * § 150 Abs 16: „Metalldesigner (§ 94 Z 51) sind auch zur Ausübung der Tätigkeiten des Gewerbes der Gold- und Silberschmiede (§ 94 Z 29) und der Gold-, Silber- und Metallschläger (§ 94 Z 29) berechtigt.“
  * § 150 Abs 17 Satz 1: „Orthopädieschuhmacher (§ 94 Z 53) sind auch berechtigt, die Tätigkeiten der Schuhmacher auszuüben.“
  * § 150 Abs 17 Satz 2: „Schuhmacher (§ 94 Z 53) sind auch zur Ausübung der Tätigkeiten des Gewerbes der Orthopädieschuhmacher (§ 94 Z 53) berechtigt, wenn sie eine Zusatzprüfung ablegen, bei der die für die Ausübung dieser Tätigkeit erforderlichen Kenntnisse und Fähigkeiten nachzuweisen sind.“
  * § 150 Abs 18: „Platten- und Fliesenleger (§ 94 Z 38) sind unbeschadet der Rechte der Steinmetzmeister einschließlich Kunststeinerzeuger und Terrazzomacher auch zur Verlegung von Bodenplatten aus Naturstein und Kunststein und zum Verkleben von Wandplatten aus Naturstein und Kunststein berechtigt.“
  * § 150 Abs 19 Satz 1: „Metalltechniker für Metall- und Maschinenbau (§ 94 Z 59) sind unbeschadet der Rechte der Baumeister berechtigt, im Rahmen einer von einem Baumeister geleiteten Bauführung die Metallbauarbeiten auszuführen.“
  * § 150 Abs 19 Satz 2: „Arbeiten, die nur einfache statische Berechnungen erfordern, darf der Metalltechniker für Metall- und Maschinenbau auch planen und ohne Bauleitung eines Baumeisters ausführen.“
  * § 150 Abs 19 Satz 3: „Metalltechniker für Metall- und Maschinenbau sind auch zum Instandsetzen von Motorrädern sowie zur Ausübung der Gewerbe der Mechatroniker für Maschinen- und Fertigungstechnik (§ 94 Z 49) und des Metalldesign (§ 94 Z 51) berechtigt.“
  * § 150 Abs 20 Satz 1: „Tapezierer und Dekorateure (§ 94 Z 68) sind auch zum Zimmermalen und zum Verlegen von Belägen am Boden mit Ausnahme von Kunststein-, Naturstein-, Steingut- und keramischen Belägen berechtigt.“
  * § 150 Abs 20 Satz 2: „Tapezierer und Dekorateure sind auch berechtigt, Parkettböden zu verlegen.“
  * § 150 Abs 21: „Die Übernahme von Arbeiten für das Gewerbe der Textilreiniger (§ 94 Z 70) ist unbeschadet der Rechte der Textilreiniger kein reglementiertes Gewerbe gemäß § 94 Z 70.“
  * § 150 Abs 22 Satz 1: „Tischler (§ 94 Z 71) sind unbeschadet der Rechte der Bodenleger auch berechtigt, Beläge am Boden mit Ausnahme von Kunststein-, Naturstein- und keramischen Belägen zu verlegen.“
  * § 150 Abs 22 Satz 2: „Sie sind weiters zur Herstellung von Holzstiegen im Innenbereich von Bauten berechtigt.“
  * § 150 Abs 23: „Wärme-, Kälte-, Schall- und Branddämmer (§ 94 Z 79) sind auch zur Ausführung der Tätigkeiten der Schwarzdecker und der Abdichter gegen Feuchtigkeit und Druckwasser berechtigt.“
* **§ 162 GewO** (`NOR40194332`):
  * § 162 Abs 1 Satz 1: „Kein reglementiertes Gewerbe und kein Teilgewerbe sind:“
  * § 162 Abs 1 Z 1: „Änderungsschneiderei;“
  * § 162 Abs 1 Z 2: „Anfertigung von Schlüsseln mittels Kopierfräsmaschinen;“
  * § 162 Abs 1 Z 3: „Autoverglasung;“
  * § 162 Abs 1 Z 4: „Einbau von Radios, Telefonen und Alarmanlagen in Kraftfahrzeuge;“
  * § 162 Abs 1 Z 5: „Entkalken von Heißwasserbereitern;“
  * § 162 Abs 1 Z 6: „Erzeugung von Lebzelten und kandierten und getunkten Früchten;“
  * § 162 Abs 1 Z 7: „Erzeugung von Speiseeis;“
  * § 162 Abs 1 Z 8: „Fahrradtechnik;“
  * § 162 Abs 1 Z 9: „Friedhofsgärtnerei;“
  * § 162 Abs 1 Z 10: „Gürtel- und Riemenerzeugung sowie Reparatur von Lederwaren und Taschen;“
  * § 162 Abs 1 Z 11: „Huf- und Klauenbeschlag;“
  * § 162 Abs 1 Z 12: „Instandsetzen von Schuhen;“
  * § 162 Abs 1 Z 13: „Modellieren von Fingernägeln (Nagelstudio);“
  * § 162 Abs 1 Z 14: „Nähmaschinentechnik;“
  * § 162 Abs 1 Z 15: „Reinigung von Polstermöbeln und nicht fest verlegten Teppichen;“
  * § 162 Abs 1 Z 16: „Schleifen von Schneidewaren;“
  * § 162 Abs 1 Z 17: „Wartung und Überprüfung von Handfeuerlöschern;“
  * § 162 Abs 1 Z 18: „Wäschebügeln;“
  * § 162 Abs 1 Z 19: „Zusammenbau von Möbelsätzen.“
  * § 162 Abs 2 Satz 1: „Zur Ausübung von in Abs. 1 genannten freien Gewerben ist jeweils jedenfalls auch berechtigt, wer über die folgenden Gewerbeberechtigungen mit oder ohne Einschränkungen verfügt:“
  * § 162 Abs 2 Z 1: „Damenkleidermacher; Herrenkleidermacher; Wäschewarenerzeugung (verbundenes Handwerk) zur Ausübung der Änderungsschneiderei;“
  * § 162 Abs 2 Z 2: „Metalltechnik für Metall- und Maschinenbau; Metalltechnik für Schmiede und Fahrzeugbau; Metalltechnik für Land- und Baumaschinen (verbundenes Handwerk) zur Anfertigung von Schlüsseln mittels Kopierfräsmaschinen, zum Huf- und Klauenbeschlag, zum Schleifen von Schneidewaren und zur Wartung und Überprüfung von Handfeuerlöschern;“
  * § 162 Abs 2 Z 3: „Karosseriebau- und Karosserielackiertechniker; Kraftfahrzeugtechnik (verbundenes Handwerk) zur Autoverglasung und zum Einbau von Radios, Telefonen und Alarmanlagen in Kraftfahrzeuge;“
  * § 162 Abs 2 Z 4: „Gas- und Sanitärtechnik zum Entkalken von Heißwasserbereitern;“
  * § 162 Abs 2 Z 5: „Konditoren (Zuckerbäcker) einschließlich der Lebzelter und der Kanditen-, Gefrorenes- und Schokoladewarenerzeugung (Handwerk) zur Erzeugung von Lebzelten und kandierten und getunkten Früchten und zur Erzeugung von Speiseeis;“
  * § 162 Abs 2 Z 6: „Mechatroniker für Maschinen- und Fertigungstechnik; Mechatroniker für Elektronik, Büro- und EDV-Systemtechnik; Mechatroniker für Elektromaschinenbau und Automatisierung; Mechatroniker für Medizingerätetechnik (verbundenes Handwerk) zur Fahrradtechnik und zur Nähmaschinentechnik;“
  * § 162 Abs 2 Z 7: „Gärtner; Florist (verbundenes Handwerk) zur Friedhofsgärtnerei;“
  * § 162 Abs 2 Z 8: „Sattler einschließlich Fahrzeugsattler und Riemer; Ledergalanteriewarenerzeugung und Taschner (verbundenes Handwerk) zur Gürtel- und Riemenerzeugung sowie Reparatur von Lederwaren und Taschen;“
  * § 162 Abs 2 Z 9: „Schuhmacher (Handwerk) zum Instandsetzen von Schuhen;“
  * § 162 Abs 2 Z 10: „Kosmetik (Schönheitspflege) zum Modellieren von Fingernägeln (Nagelstudio);“
  * § 162 Abs 2 Z 11: „Textilreiniger (Chemischreiniger, Wäscher und Wäschebügler) (Handwerk) zur Reinigung von Polstermöbeln und nicht fest verlegten Teppichen und zum Wäschebügeln;“
  * § 162 Abs 2 Z 12: „Tischler; Modellbauer; Bootsbauer; Binder; Drechsler; Bildhauer (verbundenes Handwerk) zum Zusammenbau von Möbelsätzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage im RIS am 25. Dezember 2026 nach Rechtssätzen: VwGH zu § 150 ein Treffer; OGH und Entscheidungstexte nicht durchsucht. Zu § 162 nicht abgefragt.

* VwGH 2008/11/0126, ECLI:AT:VWGH:2010:2008110126.X01: »Der Umstand, dass die Wahrung des Betriebscharakters bei der Ausübung der Verabreichungs- und Ausschankrechte in § 150 Abs. 1 GewO 1994 für das Bäckergewerbe weiterhin gefordert wird«
  – beim Fleischer (§ 150 Abs 4) gibt es diese Bedingung seit BGBl. I Nr. 111/2002 nicht mehr, das Modell verlangt sie dort nicht (`baecker_mit_charakter_fleischer_ohne`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt)**

* § 150 Abs 13 nennt ‚Mechatroniker für Maschinen- und Fertigungstechnik (§ 94 Z 39)‘; § 94 Z 39 ist die Kommunikationselektronik, die Mechatroniker stehen in Z 49 (so auch Abs 15 Satz 1). Der Verweis steht
  so schon in BGBl. I Nr. 111/2002. Gerechnet wird nach dem genannten Gewerbe, nicht nach der Zahl (Seite `site/fehler/gewo-150-abs-13-verweis-94-z-39.md`).
* Abs 20 (Tapezierer) nimmt ‚Kunststein-, Naturstein-, Steingut- und keramischen Belägen‘ aus, Abs 22 (Tischler) nur ‚Kunststein-, Naturstein- und keramischen Belägen‘. Steingut ist eine Art Keramik; für
  Steingut beim Tischler gibt `darfAuch` ‚offen‘.
* Abs 12 Satz 2 endet mit ‚sowie der Tapezierer und Sattler an Kraftfahrzeugen‘. Die Tätigkeiten von Tapezierern und Sattlern zählen nur an Kraftfahrzeugen; ob die Worte auch die davor genannten Metall- und
  Karosseriefächer beschränken, ist offen.
* Abs 2c nennt unter den Dämmern auch den Schutz gegen ‚Zugluft‘, Abs 3 den Dachdeckern nur Schwarzdecker und Abdichter gegen Feuchtigkeit und Druckwasser; für das Bauwerksabdichten insgesamt gibt
  `darfAuch` beim Dachdecker ‚offen‘.
* Abs 11 sagt ‚bei Ausübung dieser Rechte‘ muss der Charakter als Konditorerzeugungsbetrieb gewahrt bleiben. Ob das auch für das Gebäck gilt, ist offen.
* Abs 12 Satz 1 nennt andere Gewerbe nur als ‚unbeschadet‘; ihre Rechte folgen aus dieser Stelle nicht.

## Befunde

* **Ein Bäcker darf zum belegten Brot Flaschenbier verkaufen, Kaffee in der Tasse aber nicht aus diesem Recht (`baecker_offener_kaffee`).**
* **Wer an Fingernägeln modelliert oder Kleidung ändert, braucht keine Meisterprüfung (`nagelstudio_frei`).**
* **Der Bäcker darf nur seine eigenen Erzeugnisse verabreichen (`baecker_nur_eigene_erzeugnisse`); beim Konditor sind Getränke ein eigenes Recht neben den Speisen (`konditor_getraenke_ohne_speisen`).**
* **Die Rechte werden nicht weitergereicht (`kein_weiterreichen`).**
* **Ein Schuhmacher darf orthopädische Schuhe erst nach einer Zusatzprüfung (`schuhmacher_braucht_zusatzpruefung`).**

## Annahmen

* Was ein Gewerbe selbst darf, rechnet das Modul nicht; `darfAuch` beantwortet nur die zusätzlichen Rechte.
* ‚Charakter als Erzeugungsbetrieb gewahrt‘, ‚einfache statische Berechnungen‘, ‚in einfacher Art‘, ‚ausreichend dimensioniert‘ und ‚notwendige Anschlüsse‘ sind Wertungen.

## Nicht modelliert

* Die Rechte anderer Gewerbetreibender, die § 150 ‚unbeschadet‘ lässt, und § 32 (Nebenrechte, `AustrianLawLean.GewO.Nebenrechte32`).
* § 150 Abs 2a steht in `AustrianLawLean.GewO.Holzbau149`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 150, 162 GewO, VwGH 2008/11/0126 | `baecker_offener_kaffee`, `nagelstudio_frei`, `baecker_nur_eigene_erzeugnisse`, `konditor_getraenke_ohne_speisen`, `tischler_parkett_dachdecker_teilweise`, `kein_weiterreichen`, `schuhmacher_braucht_zusatzpruefung`, `tischler_steingut_offen`

namespace AustrianLawLean.GewO.Handwerksrechte150

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Holzbau149 (Befugnis fassung150)
open AustrianLawLean.GewO (Aussage)

/-- Beginn der gelesenen Fassung des § 162. -/
def fassung162 : Datum := ⟨2017, 10, 17⟩

/-- Die Handwerke und Gewerbe der §§ 150 und 162. -/
inductive Handwerk where
  | baecker | keramiker | bodenleger | stuckateurTrockenausbauer | daemmer | dachdecker | fleischer | berufsfotograf | goldSilberschmied | metallschlaeger
  | hafner | heizungLueftung | kaelteKlima | kommunikationselektroniker | konditor | kraftfahrzeugtechniker | landBaumaschinen | maler | mechMaschinen
  | mechElektroAutomatisierung | mechElektronik | mechMedizingeraete | metalldesigner | orthopaedieschuhmacher | schuhmacher | plattenFliesenleger
  | metallMaschinenbau | schmiedeFahrzeugbau | karosserie | tapezierer | textilreiniger | tischler | damenkleidermacher | herrenkleidermacher
  | waeschewarenerzeuger | gasSanitaer | gaertner | florist | sattler | ledergalanterie | kosmetik | modellbauer | bootsbauer | binder | drechsler
  | bildhauer
  deriving DecidableEq, Repr

/-- Ein Bodenbelag oder Wandbelag. -/
inductive Belag where
  | kunststein | naturstein | steingut | keramisch | tapete | wandbespannung | andererBelag
  deriving DecidableEq, Repr

/-- Die zusätzlichen Tätigkeiten mit den Umständen, an denen die Stelle sie hängt. -/
inductive Zusatz where
  /-- Alle Tätigkeiten eines anderen Gewerbes. -/
  | taetigkeitenVon (gewerbe : Handwerk)
  | konditorbackwarenMehlspeisen
  /-- Abs 1 Satz 2: nur die eigenen Erzeugnisse (auch garniert als Imbisse), einschließlich der Konditorwaren. -/
  | baeckerImbisseVerabreichen (eigeneErzeugnisse : Bool) (inVerkaufsraeumen charakterErzeugungsbetrieb : Wertung)
  | verschlosseneGetraenkeUndBier (inVerkaufsraeumen verschlossenesGefaess charakterErzeugungsbetrieb : Wertung)
  /-- Fleischer Z 1: Zubereiten in einfacher Art. -/
  | fleischerZubereiten (inEinfacherArt : Wertung)
  /-- Fleischer Z 2: Verabreichen mit den üblichen kalten Beigaben. -/
  | fleischerVerabreichen (inEinfacherArt inVerkaufsraeumen : Wertung)
  /-- Fleischer Z 3: Verkauf warmer oder angerichteter kalter Speisen. -/
  | fleischerVerkaufen (imUmfangZ1und2 : Wertung)
  /-- Fleischer Z 4: Ausschank. -/
  | fleischerAusschank (verschlossenesGefaess inVerkaufsraeumen : Wertung)
  | belag (b : Belag)
  /-- Abs 2 Satz 1: der für das Verlegen eines solchen Belags nötige Untergrund. -/
  | untergrundFuerBelag (b : Belag) (noetig : Wertung)
  | parkett
  | belagAmBoden (b : Belag)
  | videofilme
  | ohrlochstechen (sterileEinwegknoepfeUndDesinfektion : Wertung)
  | zahnHautschmuckKleben
  | wasserGasanschluesse (notwendig : Wertung)
  | rauchgasflaechenReinigen (imZusammenhangMitInstandhaltung : Wertung)
  | stromanschlussEigeneAnlagen (selbstHergestelltOderErrichtet : Bool) (ausreichendDimensioniert : Wertung)
  | gebaeckUndWeissbrot (charakterKonditorei : Wertung)
  /-- Abs 11: kleine kalte und warme Speisen. -/
  | konditorSpeisen (inVerkaufsraeumen kleineSpeisen charakterKonditorei : Wertung)
  /-- Abs 11: Getränke, ein eigenes Recht neben den Speisen. -/
  | konditorGetraenke (inVerkaufsraeumen charakterKonditorei : Wertung)
  | kraftfahrzeugeErzeugenInstandsetzen
  | motorraederInstandsetzen
  | wandDeckeMitTapeten
  | waermeisolierendeBeschichtungen
  | verspachtelnGipskarton
  | bauwerksabdichten
  | schwarzdeckerAbdichtenFeuchtigkeitDruckwasser
  | zimmermalen
  | holzstiegenInnen (imInnenbereich : Bool)
  | plattenNaturUndKunststein
  | metallbauInBauführung (bauführungDurchBaumeister : Wertung)
  | planenUndAusfuehrenOhneBaumeister (nurEinfacheStatik : Wertung)

/-- **§ 150 Abs 12 Satz 2:** Die Fächer, die der Kraftfahrzeugtechniker mitmachen darf. Bei Tapezierern und Sattlern nur an Kraftfahrzeugen; bei den Metall- und Karosseriefächern ist abseits davon
    offen, ob die Worte auch sie beschränken.
    * @key 10007517/p150/abs12/satz2 -/
def kfzMit (g : Handwerk) (anKraftfahrzeugen : Bool) : Befugnis :=
  match g with
  | .metallMaschinenbau | .schmiedeFahrzeugbau | .karosserie | .landBaumaschinen => if anKraftfahrzeugen then .ja else .offen
  | .tapezierer | .sattler => if anKraftfahrzeugen then .ja else .ausDieserStelleNicht
  | _ => .ausDieserStelleNicht

/-- Eine Liste erlaubter Gewerbe als Befugnis. -/
def unterDen (gewerbe : List Handwerk) (g : Handwerk) : Befugnis := if gewerbe.contains g then .ja else .ausDieserStelleNicht

/-- Die Gewerbe, die ein Gewerbe nach § 150 ganz mitausüben darf (ohne die Bedingungen der Kraftfahrzeugtechniker und Schuhmacher). -/
def ganzeFaecher : Handwerk → List Handwerk
  | .goldSilberschmied => [.metalldesigner]
  | .metallschlaeger => [.metalldesigner]
  | .hafner => [.keramiker, .plattenFliesenleger]
  | .heizungLueftung => [.kaelteKlima]
  | .kaelteKlima => [.mechElektroAutomatisierung, .mechElektronik, .heizungLueftung]
  | .kommunikationselektroniker => [.mechElektroAutomatisierung, .mechElektronik]
  | .landBaumaschinen => [.kraftfahrzeugtechniker, .mechMaschinen]
  | .mechMaschinen => [.metallMaschinenbau, .landBaumaschinen, .mechElektronik, .mechElektroAutomatisierung, .kaelteKlima]
  | .mechElektroAutomatisierung => [.kaelteKlima, .kommunikationselektroniker]
  | .mechElektronik => [.kaelteKlima, .kommunikationselektroniker]
  | .metalldesigner => [.goldSilberschmied, .metallschlaeger]
  | .orthopaedieschuhmacher => [.schuhmacher]
  | .metallMaschinenbau => [.mechMaschinen, .metalldesigner]
  | _ => []

/-- Die Z 49 des § 94: die Mechatroniker. -/
def mechatroniker : List Handwerk := [.mechMaschinen, .mechElektroAutomatisierung, .mechElektronik, .mechMedizingeraete]

/-- Die Zusatzrechte außerhalb ganzer Fächer. -/
def einzelrecht (g : Handwerk) (z : Zusatz) : Befugnis :=
  match z, g with
  | .konditorbackwarenMehlspeisen, .baecker => .ja
  | .baeckerImbisseVerabreichen e r c, .baecker => .aus (Wertung.und (.ofBool e) (Wertung.und r c))
  | .verschlosseneGetraenkeUndBier r v c, .baecker => .aus (Wertung.und r (Wertung.und v c))
  | .fleischerZubereiten e, .fleischer => .aus e
  | .fleischerVerabreichen e r, .fleischer => .aus (Wertung.und e r)
  | .fleischerVerkaufen u, .fleischer => .aus u
  | .fleischerAusschank v r, .fleischer => .aus (Wertung.und v r)
  | .belag b, .bodenleger =>
      (match b with | .kunststein | .naturstein | .steingut | .keramisch | .tapete | .wandbespannung => .ausDieserStelleNicht | .andererBelag => .ja)
  | .untergrundFuerBelag b n, .bodenleger =>
      (match b with | .kunststein | .naturstein | .steingut | .keramisch | .tapete | .wandbespannung => .ausDieserStelleNicht | .andererBelag => .aus n)
  | .parkett, .bodenleger => .ja
  | .parkett, .tischler => .ja
  | .parkett, .tapezierer => .ja
  | .belagAmBoden b, .tapezierer =>
      (match b with | .kunststein | .naturstein | .steingut | .keramisch => .ausDieserStelleNicht | .andererBelag => .ja | .tapete | .wandbespannung => .ausDieserStelleNicht)
  | .belagAmBoden b, .tischler =>
      (match b with | .kunststein | .naturstein | .keramisch => .ausDieserStelleNicht | .steingut => .offen | .andererBelag => .ja | .tapete | .wandbespannung => .ausDieserStelleNicht)
  | .videofilme, .berufsfotograf => .ja
  | .ohrlochstechen s, .goldSilberschmied => .aus s
  | .zahnHautschmuckKleben, .goldSilberschmied => .ja
  | .wasserGasanschluesse n, .heizungLueftung => .aus n
  | .rauchgasflaechenReinigen i, .heizungLueftung => .aus i
  | .stromanschlussEigeneAnlagen s a, g => if g == .kaelteKlima || mechatroniker.contains g then .aus (Wertung.und (.ofBool s) a) else .ausDieserStelleNicht
  | .gebaeckUndWeissbrot c, .konditor => (match c with | .ja => .ja | _ => .offen)
  | .konditorSpeisen r k c, .konditor => .aus (Wertung.und r (Wertung.und k c))
  | .konditorGetraenke r c, .konditor => .aus (Wertung.und r c)
  | .kraftfahrzeugeErzeugenInstandsetzen, .kraftfahrzeugtechniker => .ja
  | .motorraederInstandsetzen, .mechMaschinen => .ja
  | .motorraederInstandsetzen, .metallMaschinenbau => .ja
  | .wandDeckeMitTapeten, .maler => .ja
  | .waermeisolierendeBeschichtungen, .maler => .ja
  | .verspachtelnGipskarton, .stuckateurTrockenausbauer => .ja
  | .bauwerksabdichten, .daemmer => .ja
  | .bauwerksabdichten, .dachdecker => .offen
  | .schwarzdeckerAbdichtenFeuchtigkeitDruckwasser, .dachdecker => .ja
  | .schwarzdeckerAbdichtenFeuchtigkeitDruckwasser, .daemmer => .ja
  | .zimmermalen, .tapezierer => .ja
  | .holzstiegenInnen i, .tischler => .aus (.ofBool i)
  | .plattenNaturUndKunststein, .plattenFliesenleger => .ja
  | .metallbauInBauführung b, .metallMaschinenbau => .aus b
  | .planenUndAusfuehrenOhneBaumeister s, .metallMaschinenbau => .aus s
  | _, _ => .ausDieserStelleNicht

/-- **§ 150 Abs 1 bis 23 (ohne Abs 2a):** Darf das Gewerbe die Tätigkeit nach dieser Stelle zusätzlich ausüben? `zusatzpruefung` ist nur beim Schuhmacher, `anKraftfahrzeugen` nur beim
    Kraftfahrzeugtechniker von Bedeutung.
    * @key 10007517/p150/abs1/satz1
    * @key 10007517/p150/abs1/satz2
    * @key 10007517/p150/abs1/satz3
    * @key 10007517/p150/abs2/satz1
    * @key 10007517/p150/abs2/satz2
    * @key 10007517/p150/abs2b
    * @key 10007517/p150/abs2c
    * @key 10007517/p150/abs3
    * @key 10007517/p150/abs4/satz1
    * @key 10007517/p150/abs4/z1
    * @key 10007517/p150/abs4/z2
    * @key 10007517/p150/abs4/z3
    * @key 10007517/p150/abs4/z4
    * @key 10007517/p150/abs5/satz1
    * @key 10007517/p150/abs6/satz1
    * @key 10007517/p150/abs6/satz2
    * @key 10007517/p150/abs7
    * @key 10007517/p150/abs8/satz1
    * @key 10007517/p150/abs8/satz2
    * @key 10007517/p150/abs9/satz1
    * @key 10007517/p150/abs9/satz2
    * @key 10007517/p150/abs10
    * @key 10007517/p150/abs11
    * @key 10007517/p150/abs12/satz1
    * @key 10007517/p150/abs13
    * @key 10007517/p150/abs14
    * @key 10007517/p150/abs15/satz1
    * @key 10007517/p150/abs15/satz2
    * @key 10007517/p150/abs15/satz3
    * @key 10007517/p150/abs15/satz4
    * @key 10007517/p150/abs16
    * @key 10007517/p150/abs17/satz1
    * @key 10007517/p150/abs17/satz2
    * @key 10007517/p150/abs18
    * @key 10007517/p150/abs19/satz1
    * @key 10007517/p150/abs19/satz2
    * @key 10007517/p150/abs19/satz3
    * @key 10007517/p150/abs20/satz1
    * @key 10007517/p150/abs20/satz2
    * @key 10007517/p150/abs22/satz1
    * @key 10007517/p150/abs22/satz2
    * @key 10007517/p150/abs23 -/
def darfAuch (tag : Datum) (g : Handwerk) (z : Zusatz) (zusatzpruefung anKraftfahrzeugen : Bool) : Option Befugnis :=
  seit fassung150 tag (match z with
    | .taetigkeitenVon ziel =>
        (match g with
         | .kraftfahrzeugtechniker => kfzMit ziel anKraftfahrzeugen
         | .schuhmacher => if ziel == .orthopaedieschuhmacher && zusatzpruefung then .ja else .ausDieserStelleNicht
         | _ => unterDen (ganzeFaecher g) ziel)
    | z => einzelrecht g z)

/-! ## § 150 Abs 5 Satz 2 und 3, Abs 21 und § 162: was kein reglementiertes Gewerbe ist -/

/-- Die 19 Tätigkeiten des § 162 Abs 1. -/
inductive Frei where
  | aenderungsschneiderei | schluesselKopierfraesen | autoverglasung | radiosTelefoneAlarmanlagenInKfz | entkalkenHeisswasserbereiter
  | lebzeltenFruechte | speiseeis | fahrradtechnik | friedhofsgaertnerei | guertelRiemenLederwarenReparatur | hufKlauenbeschlag | schuheInstandsetzen
  | fingernaegelModellieren | naehmaschinentechnik | reinigungPolstermoebelTeppiche | schleifenSchneidewaren | handfeuerloescherWartung | waeschebuegeln
  | moebelsaetzeZusammenbauen
  deriving DecidableEq, Repr

/-- Wonach gefragt wird. -/
inductive Freiheit where
  | liste162 (t : Frei)
  /-- § 150 Abs 5 Satz 2: Pressefotografie und Fotodesign. -/
  | pressefotografieUndDesign
  /-- § 150 Abs 21: Übernahme von Arbeiten für das Gewerbe der Textilreiniger. -/
  | uebernahmeFuerTextilreiniger
  | andere

/-- **§ 162 Abs 1, § 150 Abs 5 Satz 2 und Abs 21:** Sagt eine dieser Stellen, dass es kein reglementiertes Gewerbe ist? Für anderes sagen sie nichts (`.nichtGeregelt`).
    * @key 10007517/p162/abs1/satz1
    * @key 10007517/p162/abs1/z1
    * @key 10007517/p162/abs1/z2
    * @key 10007517/p162/abs1/z3
    * @key 10007517/p162/abs1/z4
    * @key 10007517/p162/abs1/z5
    * @key 10007517/p162/abs1/z6
    * @key 10007517/p162/abs1/z7
    * @key 10007517/p162/abs1/z8
    * @key 10007517/p162/abs1/z9
    * @key 10007517/p162/abs1/z10
    * @key 10007517/p162/abs1/z11
    * @key 10007517/p162/abs1/z12
    * @key 10007517/p162/abs1/z13
    * @key 10007517/p162/abs1/z14
    * @key 10007517/p162/abs1/z15
    * @key 10007517/p162/abs1/z16
    * @key 10007517/p162/abs1/z17
    * @key 10007517/p162/abs1/z18
    * @key 10007517/p162/abs1/z19
    * @key 10007517/p150/abs5/satz2
    * @key 10007517/p150/abs21 -/
def keinReglementiertesGewerbe (tag : Datum) (f : Freiheit) : Option (Aussage Bool) :=
  seit (match f with | .liste162 _ => fassung162 | _ => fassung150) tag (match f with
    | .liste162 _ | .pressefotografieUndDesign | .uebernahmeFuerTextilreiniger => .gilt true
    | .andere => .nichtGeregelt)

/-- Die Gewerbe des § 162 Abs 2 je Tätigkeit. -/
def jedenfallsBerechtigte : Frei → List Handwerk
  | .aenderungsschneiderei => [.damenkleidermacher, .herrenkleidermacher, .waeschewarenerzeuger]
  | .schluesselKopierfraesen | .hufKlauenbeschlag | .schleifenSchneidewaren | .handfeuerloescherWartung =>
      [.metallMaschinenbau, .schmiedeFahrzeugbau, .landBaumaschinen]
  | .autoverglasung | .radiosTelefoneAlarmanlagenInKfz => [.karosserie, .kraftfahrzeugtechniker]
  | .entkalkenHeisswasserbereiter => [.gasSanitaer]
  | .lebzeltenFruechte | .speiseeis => [.konditor]
  | .fahrradtechnik | .naehmaschinentechnik => mechatroniker
  | .friedhofsgaertnerei => [.gaertner, .florist]
  | .guertelRiemenLederwarenReparatur => [.sattler, .ledergalanterie]
  | .schuheInstandsetzen => [.schuhmacher]
  | .fingernaegelModellieren => [.kosmetik]
  | .reinigungPolstermoebelTeppiche | .waeschebuegeln => [.textilreiniger]
  | .moebelsaetzeZusammenbauen => [.tischler, .modellbauer, .bootsbauer, .binder, .drechsler, .bildhauer]

/-- **§ 162 Abs 2:** Darf, wer diese Gewerbeberechtigung hat (mit oder ohne Einschränkung), die Tätigkeit jedenfalls auch ausüben? Alle anderen können ein freies Gewerbe anmelden; aus diesem Absatz
    folgt für sie nichts.
    * @key 10007517/p162/abs2/satz1
    * @key 10007517/p162/abs2/z1
    * @key 10007517/p162/abs2/z2
    * @key 10007517/p162/abs2/z3
    * @key 10007517/p162/abs2/z4
    * @key 10007517/p162/abs2/z5
    * @key 10007517/p162/abs2/z6
    * @key 10007517/p162/abs2/z7
    * @key 10007517/p162/abs2/z8
    * @key 10007517/p162/abs2/z9
    * @key 10007517/p162/abs2/z10
    * @key 10007517/p162/abs2/z11
    * @key 10007517/p162/abs2/z12 -/
def jedenfallsAuch (tag : Datum) (g : Handwerk) (t : Frei) : Option Befugnis :=
  seit fassung162 tag (unterDen (jedenfallsBerechtigte t) g)

/-- Wer fragt: Pressefotografen dürfen für diese Auftraggeber arbeiten. -/
inductive Auftraggeber where
  | unternehmer | selbstverwaltungstraeger | gebietskoerperschaft | privatperson
  deriving DecidableEq, Repr

/-- **§ 150 Abs 5 Satz 3:** Pressefotografen und Fotodesigner dürfen für Unternehmer, Selbstverwaltungsträger und Gebietskörperschaften arbeiten, wenn die Fotos ausschließlich zur Nutzung in deren
    selbstständiger wirtschaftlicher Tätigkeit oder Aufgabenbereich bestimmt sind.
    * @key 10007517/p150/abs5/satz3 -/
def pressefotografFuer (tag : Datum) (a : Auftraggeber) (ausschliesslichZurEigenenNutzung : Bool) : Option Befugnis :=
  seit fassung150 tag (match a with
    | .privatperson => .ausDieserStelleNicht
    | _ => .aus (.ofBool ausschliesslichZurEigenenNutzung))

/-! ## Sätze -/

/-- Der Bäcker darf Imbisse im Verkaufsraum verabreichen und verschlossene Getränke ausschenken; offener Kaffee folgt daraus nicht. -/
theorem baecker_offener_kaffee :
    darfAuch ⟨2026, 12, 25⟩ .baecker (.baeckerImbisseVerabreichen true .ja .ja) false false = some .ja ∧
    darfAuch ⟨2026, 12, 25⟩ .baecker (.verschlosseneGetraenkeUndBier .ja .ja .ja) false false = some .ja ∧
    darfAuch ⟨2026, 12, 25⟩ .baecker (.verschlosseneGetraenkeUndBier .ja .nein .ja) false false = some .ausDieserStelleNicht := by
  decide

/-- Beim Bäcker hängt der Ausschank am Charakter als Erzeugungsbetrieb, beim Fleischer nicht. -/
theorem baecker_mit_charakter_fleischer_ohne :
    darfAuch ⟨2026, 12, 25⟩ .baecker (.verschlosseneGetraenkeUndBier .ja .ja .nein) false false = some .ausDieserStelleNicht ∧
    darfAuch ⟨2026, 12, 25⟩ .fleischer (.fleischerAusschank .ja .ja) false false = some .ja := by
  decide

/-- Nagelstudio und Änderungsschneiderei sind kein reglementiertes Gewerbe; wer Kosmetik bzw. Damenkleidermacher ist, darf sie jedenfalls auch. -/
theorem nagelstudio_frei :
    keinReglementiertesGewerbe ⟨2026, 12, 25⟩ (.liste162 .fingernaegelModellieren) = some (.gilt true) ∧
    keinReglementiertesGewerbe ⟨2026, 12, 25⟩ (.liste162 .aenderungsschneiderei) = some (.gilt true) ∧
    jedenfallsAuch ⟨2026, 12, 25⟩ .kosmetik .fingernaegelModellieren = some .ja ∧
    jedenfallsAuch ⟨2026, 12, 25⟩ .damenkleidermacher .aenderungsschneiderei = some .ja ∧
    jedenfallsAuch ⟨2026, 12, 25⟩ .baecker .fingernaegelModellieren = some .ausDieserStelleNicht := by
  decide

/-- Mechatroniker für Maschinen dürfen die Arbeiten der Kälte- und Klimatechniker, diese die der Heizungstechniker; die Heizungstechnik bekommt der Mechatroniker dadurch nicht. -/
theorem kein_weiterreichen :
    darfAuch ⟨2026, 12, 25⟩ .mechMaschinen (.taetigkeitenVon .kaelteKlima) false false = some .ja ∧
    darfAuch ⟨2026, 12, 25⟩ .kaelteKlima (.taetigkeitenVon .heizungLueftung) false false = some .ja ∧
    darfAuch ⟨2026, 12, 25⟩ .mechMaschinen (.taetigkeitenVon .heizungLueftung) false false = some .ausDieserStelleNicht := by
  decide

/-- Der Orthopädieschuhmacher darf immer Schuhmacherarbeit, der Schuhmacher orthopädische nur mit Zusatzprüfung. -/
theorem schuhmacher_braucht_zusatzpruefung :
    darfAuch ⟨2026, 12, 25⟩ .orthopaedieschuhmacher (.taetigkeitenVon .schuhmacher) false false = some .ja ∧
    darfAuch ⟨2026, 12, 25⟩ .schuhmacher (.taetigkeitenVon .orthopaedieschuhmacher) false false = some .ausDieserStelleNicht ∧
    darfAuch ⟨2026, 12, 25⟩ .schuhmacher (.taetigkeitenVon .orthopaedieschuhmacher) true false = some .ja := by
  decide

/-- Steingut beim Tischler ist offen, beim Tapezierer ausgenommen. -/
theorem tischler_steingut_offen :
    darfAuch ⟨2026, 12, 25⟩ .tischler (.belagAmBoden .steingut) false false = some .offen ∧
    darfAuch ⟨2026, 12, 25⟩ .tapezierer (.belagAmBoden .steingut) false false = some .ausDieserStelleNicht := by
  decide

/-- Nur der Kraftfahrzeugtechniker ist an das Kraftfahrzeug gebunden: Tapezierarbeit am Sofa gibt ihm die Stelle nicht. -/
theorem kfz_tapezieren_nur_am_fahrzeug :
    darfAuch ⟨2026, 12, 25⟩ .kraftfahrzeugtechniker (.taetigkeitenVon .tapezierer) false true = some .ja ∧
    darfAuch ⟨2026, 12, 25⟩ .kraftfahrzeugtechniker (.taetigkeitenVon .tapezierer) false false = some .ausDieserStelleNicht ∧
    darfAuch ⟨2026, 12, 25⟩ .kraftfahrzeugtechniker (.taetigkeitenVon .karosserie) false false = some .offen := by
  decide

/-- Der Bäcker darf nur seine Erzeugnisse verabreichen; fremde Ware folgt aus dieser Stelle nicht. -/
theorem baecker_nur_eigene_erzeugnisse :
    darfAuch ⟨2026, 12, 25⟩ .baecker (.baeckerImbisseVerabreichen true .ja .ja) false false = some .ja ∧
    darfAuch ⟨2026, 12, 25⟩ .baecker (.baeckerImbisseVerabreichen false .ja .ja) false false = some .ausDieserStelleNicht := by
  decide

/-- Speisen und Getränke sind zwei Rechte: Getränke darf der Konditor auch dort ausschenken, wo er keine Speisen gibt. -/
theorem konditor_getraenke_ohne_speisen :
    darfAuch ⟨2026, 12, 25⟩ .konditor (.konditorGetraenke .ja .ja) false false = some .ja ∧
    darfAuch ⟨2026, 12, 25⟩ .konditor (.konditorSpeisen .ja .nein .ja) false false = some .ausDieserStelleNicht := by
  decide

/-- Der Tischler darf Parkett verlegen, ein Belag am Boden, und der Dachdecker das Bauwerksabdichten nur zum Teil (ohne Zugluft). -/
theorem tischler_parkett_dachdecker_teilweise :
    darfAuch ⟨2026, 12, 25⟩ .tischler .parkett false false = some .ja ∧
    darfAuch ⟨2026, 12, 25⟩ .dachdecker .bauwerksabdichten false false = some .offen ∧
    darfAuch ⟨2026, 12, 25⟩ .dachdecker .schwarzdeckerAbdichtenFeuchtigkeitDruckwasser false false = some .ja := by
  decide

/-! ## Grenzfälle -/

theorem grenze_handwerksrechte_ess :
    let t : Datum := ⟨2017, 10, 17⟩
    let f := darfAuch t
    f .baecker .konditorbackwarenMehlspeisen false false = some .ja ∧ f .fleischer .konditorbackwarenMehlspeisen false false = some .ausDieserStelleNicht ∧
    f .baecker (.baeckerImbisseVerabreichen true .nein .ja) false false = some .ausDieserStelleNicht ∧
    f .baecker (.baeckerImbisseVerabreichen true .ja .offen) false false = some .offen ∧
    f .baecker (.baeckerImbisseVerabreichen false .ja .ja) false false = some .ausDieserStelleNicht ∧
    f .baecker (.verschlosseneGetraenkeUndBier .nein .ja .ja) false false = some .ausDieserStelleNicht ∧
    f .fleischer (.fleischerZubereiten .nein) false false = some .ausDieserStelleNicht ∧ f .fleischer (.fleischerZubereiten .ja) false false = some .ja ∧
    f .fleischer (.fleischerVerabreichen .ja .nein) false false = some .ausDieserStelleNicht ∧
    f .fleischer (.fleischerVerabreichen .nein .ja) false false = some .ausDieserStelleNicht ∧ f .fleischer (.fleischerVerabreichen .ja .ja) false false = some .ja ∧
    f .fleischer (.fleischerVerkaufen .ja) false false = some .ja ∧ f .fleischer (.fleischerVerkaufen .nein) false false = some .ausDieserStelleNicht ∧
    f .fleischer (.fleischerAusschank .nein .ja) false false = some .ausDieserStelleNicht ∧ f .fleischer (.fleischerAusschank .ja .nein) false false = some .ausDieserStelleNicht ∧
    f .konditor (.gebaeckUndWeissbrot .ja) false false = some .ja ∧ f .konditor (.gebaeckUndWeissbrot .nein) false false = some .offen ∧
    f .konditor (.konditorSpeisen .ja .ja .ja) false false = some .ja ∧
    f .konditor (.konditorSpeisen .ja .nein .ja) false false = some .ausDieserStelleNicht ∧
    f .konditor (.konditorSpeisen .nein .ja .ja) false false = some .ausDieserStelleNicht ∧
    f .konditor (.konditorSpeisen .ja .ja .nein) false false = some .ausDieserStelleNicht ∧
    f .konditor (.konditorGetraenke .ja .ja) false false = some .ja ∧
    f .konditor (.konditorGetraenke .nein .ja) false false = some .ausDieserStelleNicht ∧
    f .konditor (.konditorGetraenke .ja .nein) false false = some .ausDieserStelleNicht ∧
    f .konditor (.konditorGetraenke .ja .offen) false false = some .offen ∧
    f .baecker (.konditorGetraenke .ja .ja) false false = some .ausDieserStelleNicht := by decide

theorem grenze_handwerksrechte_bau :
    let t : Datum := ⟨2017, 10, 17⟩
    let f := darfAuch t
    f .bodenleger (.belag .andererBelag) false false = some .ja ∧ f .bodenleger (.belag .kunststein) false false = some .ausDieserStelleNicht ∧
    f .bodenleger (.belag .naturstein) false false = some .ausDieserStelleNicht ∧ f .bodenleger (.belag .steingut) false false = some .ausDieserStelleNicht ∧
    f .bodenleger (.belag .keramisch) false false = some .ausDieserStelleNicht ∧ f .bodenleger (.belag .tapete) false false = some .ausDieserStelleNicht ∧
    f .bodenleger (.belag .wandbespannung) false false = some .ausDieserStelleNicht ∧
    f .bodenleger .parkett false false = some .ja ∧ f .tapezierer .parkett false false = some .ja ∧ f .tischler .parkett false false = some .ja ∧
    f .bodenleger (.untergrundFuerBelag .andererBelag .ja) false false = some .ja ∧
    f .bodenleger (.untergrundFuerBelag .andererBelag .nein) false false = some .ausDieserStelleNicht ∧
    f .bodenleger (.untergrundFuerBelag .andererBelag .offen) false false = some .offen ∧
    f .bodenleger (.untergrundFuerBelag .keramisch .ja) false false = some .ausDieserStelleNicht ∧
    f .bodenleger (.untergrundFuerBelag .tapete .ja) false false = some .ausDieserStelleNicht ∧
    f .tischler (.untergrundFuerBelag .andererBelag .ja) false false = some .ausDieserStelleNicht ∧
    f .tapezierer (.belagAmBoden .kunststein) false false = some .ausDieserStelleNicht ∧ f .tapezierer (.belagAmBoden .naturstein) false false = some .ausDieserStelleNicht ∧
    f .tapezierer (.belagAmBoden .keramisch) false false = some .ausDieserStelleNicht ∧ f .tapezierer (.belagAmBoden .andererBelag) false false = some .ja ∧
    f .tischler (.belagAmBoden .kunststein) false false = some .ausDieserStelleNicht ∧ f .tischler (.belagAmBoden .naturstein) false false = some .ausDieserStelleNicht ∧
    f .tischler (.belagAmBoden .keramisch) false false = some .ausDieserStelleNicht ∧ f .tischler (.belagAmBoden .andererBelag) false false = some .ja ∧
    f .tischler (.holzstiegenInnen true) false false = some .ja ∧ f .tischler (.holzstiegenInnen false) false false = some .ausDieserStelleNicht ∧
    f .tapezierer .zimmermalen false false = some .ja ∧ f .maler .wandDeckeMitTapeten false false = some .ja ∧
    f .maler .waermeisolierendeBeschichtungen false false = some .ja ∧ f .stuckateurTrockenausbauer .verspachtelnGipskarton false false = some .ja ∧
    f .daemmer .bauwerksabdichten false false = some .ja ∧ f .dachdecker .schwarzdeckerAbdichtenFeuchtigkeitDruckwasser false false = some .ja ∧
    f .daemmer .schwarzdeckerAbdichtenFeuchtigkeitDruckwasser false false = some .ja ∧ f .dachdecker .bauwerksabdichten false false = some .offen ∧
    f .fleischer .bauwerksabdichten false false = some .ausDieserStelleNicht ∧
    f .plattenFliesenleger .plattenNaturUndKunststein false false = some .ja ∧ f .metallMaschinenbau (.metallbauInBauführung .ja) false false = some .ja ∧
    f .metallMaschinenbau (.metallbauInBauführung .nein) false false = some .ausDieserStelleNicht ∧
    f .metallMaschinenbau (.planenUndAusfuehrenOhneBaumeister .ja) false false = some .ja ∧
    f .metallMaschinenbau (.planenUndAusfuehrenOhneBaumeister .nein) false false = some .ausDieserStelleNicht ∧
    f .metallMaschinenbau (.planenUndAusfuehrenOhneBaumeister .offen) false false = some .offen := by decide

set_option maxRecDepth 4000 in
theorem grenze_handwerksrechte_technik :
    let t : Datum := ⟨2017, 10, 17⟩
    let f := darfAuch t
    f .berufsfotograf .videofilme false false = some .ja ∧ f .goldSilberschmied (.ohrlochstechen .ja) false false = some .ja ∧
    f .goldSilberschmied (.ohrlochstechen .nein) false false = some .ausDieserStelleNicht ∧ f .metallschlaeger (.ohrlochstechen .ja) false false = some .ausDieserStelleNicht ∧
    f .goldSilberschmied .zahnHautschmuckKleben false false = some .ja ∧
    f .heizungLueftung (.wasserGasanschluesse .ja) false false = some .ja ∧ f .heizungLueftung (.wasserGasanschluesse .nein) false false = some .ausDieserStelleNicht ∧
    f .heizungLueftung (.rauchgasflaechenReinigen .ja) false false = some .ja ∧
    f .heizungLueftung (.rauchgasflaechenReinigen .nein) false false = some .ausDieserStelleNicht ∧
    f .kaelteKlima (.stromanschlussEigeneAnlagen true .ja) false false = some .ja ∧
    f .mechMedizingeraete (.stromanschlussEigeneAnlagen true .ja) false false = some .ja ∧
    f .kaelteKlima (.stromanschlussEigeneAnlagen false .ja) false false = some .ausDieserStelleNicht ∧
    f .kaelteKlima (.stromanschlussEigeneAnlagen true .nein) false false = some .ausDieserStelleNicht ∧
    f .maler (.stromanschlussEigeneAnlagen true .ja) false false = some .ausDieserStelleNicht ∧
    f .kraftfahrzeugtechniker .kraftfahrzeugeErzeugenInstandsetzen false false = some .ja ∧
    f .mechMaschinen .motorraederInstandsetzen false false = some .ja ∧ f .metallMaschinenbau .motorraederInstandsetzen false false = some .ja ∧
    f .kraftfahrzeugtechniker .motorraederInstandsetzen false false = some .ausDieserStelleNicht := by decide

set_option maxRecDepth 4000 in
theorem grenze_handwerksrechte_faecher :
    let t : Datum := ⟨2017, 10, 17⟩
    let f := fun g z => darfAuch t g (.taetigkeitenVon z) false true
    f .goldSilberschmied .metalldesigner = some .ja ∧ f .metallschlaeger .metalldesigner = some .ja ∧ f .hafner .plattenFliesenleger = some .ja ∧
    f .hafner .keramiker = some .ja ∧ f .plattenFliesenleger .keramiker = some .ausDieserStelleNicht ∧
    f .heizungLueftung .kaelteKlima = some .ja ∧ f .kaelteKlima .mechElektroAutomatisierung = some .ja ∧ f .kaelteKlima .mechElektronik = some .ja ∧
    f .kommunikationselektroniker .mechElektroAutomatisierung = some .ja ∧ f .kommunikationselektroniker .mechElektronik = some .ja ∧
    f .landBaumaschinen .kraftfahrzeugtechniker = some .ja ∧ f .landBaumaschinen .mechMaschinen = some .ja ∧
    f .mechMaschinen .metallMaschinenbau = some .ja ∧ f .mechMaschinen .landBaumaschinen = some .ja ∧ f .mechMaschinen .mechElektronik = some .ja ∧
    f .mechMaschinen .mechElektroAutomatisierung = some .ja ∧ f .mechElektroAutomatisierung .kaelteKlima = some .ja ∧
    f .mechElektroAutomatisierung .kommunikationselektroniker = some .ja ∧ f .mechElektronik .kaelteKlima = some .ja ∧
    f .mechElektronik .kommunikationselektroniker = some .ja ∧ f .metalldesigner .goldSilberschmied = some .ja ∧ f .metalldesigner .metallschlaeger = some .ja ∧
    f .metallMaschinenbau .mechMaschinen = some .ja ∧ f .metallMaschinenbau .metalldesigner = some .ja ∧
    f .kraftfahrzeugtechniker .metallMaschinenbau = some .ja ∧ f .kraftfahrzeugtechniker .schmiedeFahrzeugbau = some .ja ∧
    f .kraftfahrzeugtechniker .karosserie = some .ja ∧ f .kraftfahrzeugtechniker .landBaumaschinen = some .ja ∧ f .kraftfahrzeugtechniker .sattler = some .ja ∧
    f .kraftfahrzeugtechniker .baecker = some .ausDieserStelleNicht ∧ f .baecker .konditor = some .ausDieserStelleNicht ∧
    darfAuch ⟨2017, 10, 16⟩ .hafner (.taetigkeitenVon .plattenFliesenleger) false true = none := by decide

theorem grenze_frei :
    let t : Datum := ⟨2017, 10, 17⟩
    keinReglementiertesGewerbe t .pressefotografieUndDesign = some (.gilt true) ∧
    keinReglementiertesGewerbe t .uebernahmeFuerTextilreiniger = some (.gilt true) ∧ keinReglementiertesGewerbe t .andere = some .nichtGeregelt ∧
    keinReglementiertesGewerbe ⟨2017, 10, 16⟩ .andere = none ∧
    pressefotografFuer t .unternehmer true = some .ja ∧ pressefotografFuer t .selbstverwaltungstraeger true = some .ja ∧
    pressefotografFuer t .gebietskoerperschaft true = some .ja ∧ pressefotografFuer t .unternehmer false = some .ausDieserStelleNicht ∧
    pressefotografFuer t .privatperson true = some .ausDieserStelleNicht ∧ pressefotografFuer ⟨2017, 10, 16⟩ .unternehmer true = none ∧
    jedenfallsAuch ⟨2017, 10, 16⟩ .konditor .speiseeis = none ∧ jedenfallsAuch t .konditor .speiseeis = some .ja ∧
    jedenfallsAuch t .gasSanitaer .entkalkenHeisswasserbereiter = some .ja ∧ jedenfallsAuch t .florist .friedhofsgaertnerei = some .ja ∧
    jedenfallsAuch t .schuhmacher .schuheInstandsetzen = some .ja ∧ jedenfallsAuch t .textilreiniger .waeschebuegeln = some .ja ∧
    jedenfallsAuch t .bildhauer .moebelsaetzeZusammenbauen = some .ja ∧ jedenfallsAuch t .ledergalanterie .guertelRiemenLederwarenReparatur = some .ja ∧
    jedenfallsAuch t .kraftfahrzeugtechniker .autoverglasung = some .ja ∧ jedenfallsAuch t .mechMedizingeraete .fahrradtechnik = some .ja ∧
    jedenfallsAuch t .landBaumaschinen .hufKlauenbeschlag = some .ja := by decide

/-- Wer nach § 162 Abs 2 welche Tätigkeit jedenfalls ausüben darf. -/
theorem grenze_handwerksrechte_jedenfalls :
    jedenfallsBerechtigte .aenderungsschneiderei = [.damenkleidermacher, .herrenkleidermacher, .waeschewarenerzeuger] ∧
    jedenfallsBerechtigte .hufKlauenbeschlag = [.metallMaschinenbau, .schmiedeFahrzeugbau, .landBaumaschinen] ∧
    jedenfallsBerechtigte .autoverglasung = [.karosserie, .kraftfahrzeugtechniker] ∧
    jedenfallsBerechtigte .friedhofsgaertnerei = [.gaertner, .florist] ∧
    jedenfallsBerechtigte .guertelRiemenLederwarenReparatur = [.sattler, .ledergalanterie] ∧
    jedenfallsBerechtigte .moebelsaetzeZusammenbauen = [.tischler, .modellbauer, .bootsbauer, .binder, .drechsler, .bildhauer] ∧
    jedenfallsBerechtigte .fahrradtechnik = [.mechMaschinen, .mechElektroAutomatisierung, .mechElektronik, .mechMedizingeraete] := by decide

end AustrianLawLean.GewO.Handwerksrechte150
