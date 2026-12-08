# Steuern und Abgaben

Wer in Österreich wohnt, arbeitet oder ein Unternehmen führt, zahlt an viele Stellen: Einkommensteuer, Umsatzsteuer,
Sozialversicherung, Grundsteuer, Gebühren für Rechtsgeschäfte (die Miete einer Wohnung ist davon befreit), die Hundeabgabe der Gemeinde und vieles mehr. Diese Seite
zählt auf, welche davon es gibt, **auf welchem Gesetz sie beruhen** (mit Paragraph und Link in den Gesetzestext im
[RIS](https://www.ris.bka.gv.at)) und **ob das Projekt sie im Modell nachrechnet**. Sie ist für alle gedacht, auch ohne
Jusstudium: Wer wissen will, woher eine Abgabe kommt, findet das Gesetz; wer wissen will, wie sie sich im Modell verhält,
findet das Modul.

Wie sich Steuern, Gebühren, Beiträge und Umlagen nach Erhebung und Ertragshoheit einteilen (Bund, Länder, Gemeinden; F-VG 1948 und FAG 2024) und welche Gruppe dieser Seite zu welcher Einteilung passt, hält das Modul `Grundlagen/Abgabenarten.lean` fest.

<div class="warnung">
<b>Inoffiziell, keine Rechtsauskunft.</b> Die Liste ist eine Übersicht, kein Steuerratgeber. Beträge und Sätze stehen nur
dort, wo sie im Gesetzestext gelesen wurden, mit dem Stand vom 7. Dezember 2026; sie ändern sich laufend. Verbindlich ist
nur der im Bundesgesetzblatt oder Landesgesetzblatt kundgemachte Text. Im Zweifel fragen Sie die Finanzverwaltung, eine
Steuerberaterin oder einen Steuerberater.
</div>

<!-- STEUERN_KENNZAHL -->

## Wie viele Steuern gibt es?

Immer wieder heißt es, Österreich habe „über 100 Steuern“. **Eine Quelle für diese Zahl haben wir nicht gefunden**: Bei der
Recherche für diese Seite (BMF, Statistik Austria, Budgetdienst des Parlaments, Websuche) nennt keine geprüfte Veröffentlichung
eine solche Gesamtzahl, und sie hängt davon ab, was man mitzählt: Steuern im engeren Sinn, Gebühren, Beiträge,
Umlagen, jede Landes- oder Gemeindeabgabe einzeln oder je Art nur einmal. Die Zahl auf dieser Seite ist darum **nur die Zahl
der Zeilen dieser Liste**, nicht eine amtliche Zählung. Dabei zählt jede Zeile eine Abgabe in einem Land: Dieselbe Abgabenart
(etwa die Hundeabgabe) steht für jedes Land, in dem das konsolidierte Landesrecht im RIS sie regelt, in einer eigenen Zeile. Die
Liste ist auch nicht vollständig: Aufgenommen ist, was für diese Seite im RIS als geltendes Landesrecht (und für Linz als
Gemeinderecht) gelesen wurde; Abgaben, die eine Gemeinde allein durch Verordnung und ohne Landesgesetz regelt, sind nur beispielhaft
erfasst (Linz), und was in einem Land nicht gefunden wurde, fehlt. Namentlich fehlen, obwohl das FAG 2024 sie in § 16 Abs 1 nennt und
das Landesrecht im RIS dazu Gesetze oder Verordnungen enthält: die **Jagd- und Fischereiabgaben** (Z 7; aufgenommen ist nur die
Fischerkartenabgabe Niederösterreichs), die **Wohnbauförderungsbeitrags-Tarife** (Z 3; aufgenommen ist nur das Burgenland) und die
**Mautabgaben** für Höhenstraßen (Z 8; Tirol). Zu den Abgaben von freiwilligen Feilbietungen (Z 13) und den Eingabengebühren im Vergabe-Nachprüfungsverfahren (Z 18) wurde kein
Landesgesetz gelesen. Kammerumlagen und Beiträge gibt es in jeder Kammer in eigener Form.

## Wie die Liste aufgebaut ist

Die Liste folgt dem Aufbau, den das Gesetz selbst vorgibt. Das **Finanzausgleichsgesetz 2024** (FAG 2024) teilt die
Abgaben nach dem Berechtigten ein:

* **Ausschließliche Bundesabgaben** (§ 9 FAG 2024): Der Bund erhebt sie und behält den Ertrag, etwa Gebühren, Zölle, die
  Digitalsteuer und der Dienstgeberbeitrag.
* **Gemeinschaftliche Bundesabgaben** (§ 10 FAG 2024): Der Bund erhebt sie, der Ertrag wird zwischen Bund, Ländern und
  Gemeinden geteilt, etwa Einkommensteuer, Umsatzsteuer, Körperschaftsteuer und die meisten Verbrauchsteuern.
* **Ausschließliche Landes(Gemeinde)abgaben** (§ 16 FAG 2024), zum Beispiel Grundsteuer, Kommunalsteuer,
  Wohnbauförderungsbeitrag, Fremdenverkehrsabgaben, Hundeabgaben und Abgaben für das Parken in Kurzparkzonen. Manche
  davon sind Bundesgesetze (Grundsteuer, Kommunalsteuer), die meisten Landesgesetze.
* **Zuschlagsabgaben** (§ 15 FAG 2024): die Bundesautomaten- und VLT-Abgabe und die Zuschläge der Länder dazu.

Daneben stehen Beiträge der Sozialversicherung, Kammerumlagen und Pflichtbeiträge, die das FAG nicht regelt. Die Zeilen der
Liste sind in diese **Gruppen** geordnet; die Landesabgaben und die Gemeindeabgaben stehen darin **je Land** in eigener Tabelle:

1. Steuern vom Einkommen und Ertrag
2. Steuern vom Umsatz, Verkehr und Vermögen
3. Verbrauchsteuern und Umweltabgaben
4. Zölle
5. Gebühren, Verwaltungsabgaben und Beiträge des Bundes
6. Sozialversicherungsbeiträge und Lohnnebenkosten
7. Kammerumlagen und Pflichtbeiträge
8. Landesabgaben
9. Gemeindeabgaben
10. Abgeschaffte Abgaben

**Nicht aufgenommen** sind die Nebenansprüche (Säumniszuschläge, Zinsen, Verspätungszuschläge und Ähnliches, § 3 Abs 2 BAO; Ausnahme: der Verwaltungskostenbeitrag nach § 118 BAO, den das FAG 2024 ausdrücklich nennt),
Strafen, Prämien und Beihilfen sowie Entgelte, die keine Abgaben sind (etwa die Rezeptgebühr). Bei einzelnen
Zahlungen (Maut, Studienbeitrag, ORF-Beitrag) geht es darum, ob sie eine „Abgabe“ im Sinn des Finanzverfassungsrechts sind: Der Verfassungsgerichtshof
hat die fahrleistungsabhängige Maut als privatrechtliches Entgelt und den ORF-Beitrag als Nicht-Abgabe beurteilt, beim Studienbeitrag und bei der Vignette ist
das offen. Sie stehen drin, weil man sie zahlen muss, und die Zeile sagt das.

## Ungewöhnliche Abgaben

Neben der Einkommensteuer und der Umsatzsteuer gibt es weniger bekannte Abgaben. Alle folgenden Angaben stehen in den
Zeilen der Liste weiter unten, jede mit Gesetz, Paragraph und Link; Beträge nur, wo sie im Gesetz oder in der Verordnung gelesen
wurden (Stand 7. Dezember 2026).

* **Gebrauch des Luftraums (Wien, Linz).** Wer Gegenstände in den öffentlichen Raum ragen lässt, braucht dafür in Wien eine
  Gebrauchserlaubnis und zahlt eine **Gebrauchsabgabe** (Wr. Gebrauchsabgabegesetz 1966, § 1 Abs 1 und § 9). „Luftsteuer“ ist ein Presse- und
  Sprachgebrauch, kein Begriff des Gesetzes; nach wien.ORF.at (21. 6. 2022) meinte er die Abgabe für Sonnenschutz (Markisen, Vordächer).
  Die Novelle LGBl. Nr. 47/2022 trat mit 1. Jänner 2023 in Kraft; seither führt der Tarif die Jahresabgaben B 1 bis 5 als „entfällt“, und für bestehende Erlaubnisse
  nach Tarifposten, die in die Anlage I verschoben wurden, entfällt die Abgabepflicht ab 1. Jänner 2023 (§ 18 Abs 16 Z 3); welche Posten das waren, steht in
  der nur als PDF geführten Anlage I und wurde nicht gelesen. Die Presse berichtete 2023, Wien habe die „Luftsteuer“ abgeschafft (Tips, 23. 5. 2023).
  Die Gebrauchsabgabe selbst gibt es weiter, etwa für Vorgärten vor Gastbetrieben (Tarif D Post 2). In Linz bezeichnet die Presse die Tarife der „Tarifordnung für die Sondernutzung des öffentlichen Gutes“ so (LINZA!, 27. 6. 2022).
  Diese Tarifordnung spricht von **Entgelten**, nicht von einer Abgabe; bewegliche Sonnendächer und Markisen sind darin von den Entgelten
  befreit; für andere in das öffentliche Gut ragende Gegenstände (etwa Geschäftsschilder) berichtete die Presse weiter anfallende Entgelte (Tips, 23. 5. 2023; die Tarife wurden nicht gelesen). Die **Gebrauchsabgabenordnung der Stadt Linz** ist etwas anderes: Sie trifft nur gemeindeeigene Unternehmungen (3 v.H.
  der Roheinnahmen). Auch die Gebrauchsabgabengesetze Oberösterreichs, Salzburgs, der Steiermark und Tirols
  sind auf gemeindeeigene Unternehmungen oder Versorgungs- und Verkehrsbetriebe beschränkt; Kärnten, Niederösterreich und Wien haben
  allgemeine Gebrauchsabgaben.
* **Seilbahnen, Sportanlagen und Schneeanlagen (Tirol).** Die Naturschutzabgabe knüpft in Tirol nicht nur an den Abbau an: Für die
  Errichtung oder den Ausbau von Seilbahnen sind 2026 2,34 Euro je Meter Trasse zu zahlen, für Sportanlagen 1,17 Euro je Quadratmeter
  (höchstens 46.815,56 Euro), für Anlagen zur Erzeugung von Schnee 35,11 Euro je tausend Kubikmeter jährlicher Wasserentnahmemenge.
  In den anderen Ländern gibt es Naturschutz- und Landschaftsabgaben auf den Abbau von Schotter, Sand und Kies.
* **Motorboote (Kärnten).** Die Motorbootabgabe nennt das Gesetz (Fassung bis 31. Dezember 2026) mit monatlich 1,90 Euro je kW Antriebsleistung, für rein elektrisch betriebene
  Boote mit 1,25 Euro; die aktuelle Höhe setzt eine Verordnung fest (LGBl. Nr. 93/2024, im RIS nicht lesbar), und ab 1. Jänner 2027 nennt das Gesetz 3,74 Euro je kW und 2,46 Euro.
* **Windkraft und Photovoltaik (Burgenland).** Das Land erhebt eine Abgabe als Ausgleich für die Belastung des Landschaftsbildes:
  nach der Verordnung 3 000 Euro je Megawatt und Jahr bei Windkraftanlagen, 1 400 Euro bei Photovoltaikanlagen (§ 2 Abs 1), jährlich marktpreisabhängig erhöht
  (§ 22e Abs 6 Bgld. RPG 2019; 2025 um 36,61 %).
* **Restmüllbehälter (Niederösterreich).** Die Seuchenvorsorgeabgabe knüpft an das zugeteilte Restmüllbehältervolumen eines Grundstücks an.
* **Ausgleichsabgaben beim Bauen und Fällen.** Wer die vorgeschriebenen Stellplätze (Wien, Tirol) oder Kinderspielplätze (Tirol,
  Vorarlberg) nicht schafft, zahlt eine Ausgleichsabgabe; in Wien auch, wer bei bewilligter Baumentfernung die Ersatzpflanzung
  nicht voll erfüllen kann.
* **Landesabgaben auf den ORF-Beitrag.** Burgenland, Kärnten, die Steiermark und Tirol erheben je eine Landesabgabe, die an die ORF-Beiträge für Wohnsitze und
  Betriebsstätten im Land anknüpft, mit unterschiedlichen Namen und Sätzen: 30 % der Bemessungsgrundlage im Burgenland (Kulturförderungsbeitrag) und in Kärnten
  (Förderbeitrag für den Musikschulaufwand), 20 % in Tirol (Kulturförderungsabgabe), 4,70 Euro monatlich je zu entrichtendem ORF-Beitrag in der Steiermark
  (Kultur- und Sportförderungsabgabe).
* **Umlagen unter Gebietskörperschaften.** Im Burgenland, in Kärnten, Oberösterreich, Salzburg, der Steiermark, Tirol und Vorarlberg zahlen die Gemeinden eine Landesumlage an das Land
  (Sätze zwischen 6,93 % und 7,66 % der Ertragsanteile; in Kärnten 7,0 %, für 2026 um 30 vH vermindert; in Oberösterreich zuzüglich 3 Mio. Euro jährlich),
  in Oberösterreich zusätzlich eine Bezirksumlage an die Bezirksgemeindeverbände.
* **Steuersatz null.** Die Weinsteuer und die Schaumweinsteuer sind im Bundesrecht mit 0 Euro je Hektoliter bestimmt.
* **Spielautomaten und Wettterminals.** Die Länder und Gemeinden erheben dafür Abgaben nach Gerät und Monat, in Wien etwa 1.400 Euro
  je Glücksspielapparat ohne Bewilligung nach dem Glücksspielgesetz und 525 Euro je Wettterminal und Kalendermonat (§ 3 Abs 1 Wr. Wettterminalabgabegesetz).

## „Im Modell“: was das heißt

In der Spalte **Im Modell** steht, ob das Projekt die Abgabe in Lean aufgeschrieben hat. Ein Link führt zur Seite des Gesetzes
unter [Inhalt](inhalt.html) mit allen Modulen und ihren wichtigsten Sätzen. Daneben steht der Name einer Definition oder eines
Satzes, an dem man das Modul erkennt (er steht in der genannten Datei). **Modelliert** heißt nur: Die Regeln der Abgabe
(oder ein Teil davon) sind in einem Modul erfasst und Sätze darüber bewiesen. Es heißt nicht, dass jede Bestimmung des Gesetzes
erfasst ist; was im Einzelnen fehlt, steht im Dateikopf des Moduls. **Nicht modelliert** heißt: Das Projekt hat dazu bisher
nichts; die Zeile zeigt trotzdem das Gesetz und den Link zum Text.

## Woher die Liste stammt

Die Liste ist **nicht aus dem Gedächtnis** geschrieben. Jede Zeile hat ein Gesetz mit Paragraph und Link zum Text im RIS,
das für diese Seite gelesen wurde, und eine Fundstelle dafür, dass die Abgabe in einer amtlichen Übersicht vorkommt: im
FAG 2024, im Verzeichnis der Abgabenarten und im Abgabenerfolg des Bundesministeriums für Finanzen (BMF) oder im Gesetz selbst.
Aus Ratgeberseiten und Presse stammt keine Zeile; sie dienten nur als Wegweiser zum Gesetz. Abgeschaffte Abgaben stehen nur
in der letzten Gruppe, und nur, wenn das RIS das Gesetz als aufgehoben ausweist oder (Erbschafts- und Schenkungssteuer) der
Verfassungsgerichtshof den Steuertatbestand aufgehoben hat; manche davon nennt das FAG 2024 noch.
Wo eine Zeile etwas **nicht** weiß (kein Satz, keine Erhebungsstelle), ist das Feld leer, statt zu raten.

Quellen im Einzelnen, Stand 7. Dezember 2026:

* Finanzausgleichsgesetz 2024, §§ 9, 10, 15, 16 und 17, RIS (CC BY 4.0).
* Bundesministerium für Finanzen: [Verzeichnis der Abgabenarten](https://www.bmf.gv.at/themen/steuern/steuern-von-a-bis-z/verzeichnis-der-abgabenarten.html)
  (Datei vom Juli 2024) und [Steuern von A bis Z](https://www.bmf.gv.at/themen/steuern/steuern-von-a-bis-z.html).
* Bundesministerium für Finanzen: [Abgabenerfolg Dezember 2024 (UG 16)](https://service.bmf.gv.at/budget/akthh/2024/202412_HTML_UG16_F.htm).
* Statistik Austria: [Steuereinnahmen](https://www.statistik.at/statistiken/volkswirtschaft-und-oeffentliche-finanzen/oeffentliche-finanzen/oeffentliche-finanzen/steuereinnahmen),
  als Wegweiser.
* Die Gesetze selbst im RIS (Paragraph und Link in jeder Zeile); das Paketsteuergesetz ist im Bundesgesetzblatt
  [BGBl. I Nr. 62/2026](https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2026_I_62/BGBLA_2026_I_62.html), Art 44, kundgemacht
  und steht auch im konsolidierten RIS.

Die Liste ist offen für Ergänzungen: Fehlt eine Abgabe oder stimmt ein Eintrag nicht, bitte als
[Issue](https://github.com/haraldschilly/austrian-law-lean/issues) melden.

## Die Liste

<!-- STEUERN_UEBERSICHT -->

Die Landes- und Gemeindeabgaben je Land (die Zeile „Bundesweit“ sind Bundesgesetze wie Grundsteuer, Kommunalsteuer und Feuerschutzsteuer,
die dem Land oder der Gemeinde zufließen):

<!-- STEUERN_LAENDER -->

<!-- STEUERN -->
