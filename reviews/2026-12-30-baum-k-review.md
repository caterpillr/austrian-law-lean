# Review Thema K: Entscheidungsbäume Selbstständig

Stand: Branch `baum-k`, Commit `1c46d363b`, gegen `origin/main`. Geprüft am 30. Dezember 2026.

Gelesen: die 15 Bilder (`site/dot/{gewerbe,betrieb,klein}-*.dot`), die vier Seiten, die drei `Diagramm*`-Module, `GewO/Geltungsbereich2.lean`, `GewO/Freistellungsverordnung.lean` und Teile der Mutter-Module (`Erloeschen80`, `Neuregelungen376`, Signaturen der übrigen). Normtexte im Volltext, selbst geholt: GewO §§ 1, 2, 5, 8, 13, 14, 16, 18, 19, 26, 31, 39, 74 bis 76b, 78, 80, 80a, 81, 94, 95, 339, 340, 345, 353, 359b, dazu § 159 und Teile der §§ 99, 117, 119, 376, 382; 2. Genehmigungsfreistellungsverordnung §§ 1, 2; UStG §§ 2, 6, 11, 12, 19, 21 (maßgebende Stellen), Art 1, Art 28, Teile der Art 3 und 21; AngG § 7; GelverkG § 2 und GütbefG § 2 (Abs 1).

Die Fassungen zum 30.12.2026 und zum 1.1.2027 sind bei GewO, Verordnung und UStG gleich, außer § 21 UStG (wie im Bericht des Autors).

Nichts geändert, nichts gebaut, kein Lean-Lauf, keine Sichtprüfung der Webseiten.

**Ergebnis: 13 × K1, 12 × K2, 10 × K3.**

K1 = falsche Aussage oder falscher Schluss. K2 = zu weit, ungedeckt oder irreführend. K3 = klein. Gelesene Rechtsprechung: nur Rechtssätze.

## K1

### 1. Gewerbe: Taxi, Mietwagen, Güterbeförderung enden bei „Anfangen“

`gewerbe-beginn.dot`, Frage `liste`, Kasten `anfangen`; `site/gewerbe-diagramm.md`, „Nicht im Baum“.

Das Bild fragt: „Reglementiertes Gewerbe (Liste unten) oder Teilgewerbe?“ Bei „nein“: „Anfangen, sobald Anmeldung und alle Nachweise bei der Behörde eingelangt sind.“

Es gilt: GelverkG § 2 Abs 1 (`NOR40147505`): „Die gewerbsmäßige Beförderung von Personen mit Kraftfahrzeugen im Umfang des § 1 Abs. 1 darf nur auf Grund einer Konzession ausgeübt werden.“ GütbefG § 2 Abs 1 (`NOR40242602`): „Die gewerbsmäßige Beförderung von Gütern mit Kraftfahrzeugen darf nur auf Grund einer Konzession ausgeübt werden, sofern dieses Bundesgesetz nichts anderes bestimmt (§ 4).“ Beides steht nicht in § 94.

Schaden: Wer Taxi fahren oder mit dem Transporter Güter befördern will, meldet ein freies Gewerbe an oder fährt ohne Konzession.

Vorschlag: eigene Weiche vor `liste`: „Personen oder Güter mit dem Auto befördern, Geld, Wertpapiere, Glücksspiel?“ → „Offen: Eigene Gesetze verlangen oft eine Konzession. Wirtschaftskammer fragen, vorher nicht anfangen.“ Finanzdienste und Glücksspiel habe ich nicht nachgeprüft. Modell: nichts ändern.

### 2. Gewerbe: Der erste Auftrag führt zu „Keine Gewerbeberechtigung“

`gewerbe-ueberhaupt.dot`, Frage `oft`, Kasten `keins`.

Das Bild fragt: „Öfter, länger, oder vielen angeboten?“ Bei „nein“: „Keine Gewerbeberechtigung.“

Es gilt: § 1 Abs 4 Satz 1 GewO (`NOR40204188`): „Auch eine einmalige Handlung gilt als regelmäßige Tätigkeit, wenn nach den Umständen des Falles auf die Absicht der Wiederholung geschlossen werden kann oder wenn sie längere Zeit erfordert.“

Schaden: Wer vor dem ersten Auftrag steht und weitere plant, antwortet wahrheitsgemäß „nein“ und arbeitet ohne Berechtigung.

Vorschlag: „Öfter, länger, vielen angeboten, oder wollen Sie es wieder tun?“ Modell: Satz 1 ist dort nur Eingabe (`@nicht-modelliert`), eine Änderung ist nicht nötig. Der Weg „weiß nicht“ ist im Bild nicht gezeichnet; nur die Überschrift sagt „Unsicher? Vor dem Anfangen fragen.“

### 3. Gewerbe: Alltagswörter in den Ausnahme-Fragen sind weiter als das Gesetz

`gewerbe-ausnahmen.dot`, Fragen `beruf`, `kunst`, Kasten `ausgenommen`.

Das Bild fragt „Heilberuf, Pflege, …, Buchhaltung?“ und „Eigene Kunst oder Texte, Unterricht, Erziehung?“. Bei „ja“: „Nicht nach der Gewerbeordnung“.

Es gilt:
* Betreuung ist ein Gewerbe. § 159 Abs 1 GewO (`NOR40172629`): „Gewerbetreibende, die das Gewerbe der Personenbetreuung ausüben, sind berechtigt, betreuungsbedürftige Personen zu unterstützen.“ Die 24-Stunden-Betreuerin liest „Pflege“.
* Fußpflege, Massage, Kosmetik und Lebens- und Sozialberatung stehen in § 94 (Z 23, 48, 42, 46) und klingen nach „Heilberuf“ oder „Pflege“.
* Ausgenommen ist nur „die literarische Tätigkeit, die Ausübung der schönen Künste“ (§ 2 Abs 1 Z 7), Kunst nur als „eigenschöpferische Tätigkeit“ (Abs 11). Werbetexte, Gebrauchsgrafik und Auftragsfotos sind nicht schon deshalb ausgenommen, weil man sie selbst macht.
* Z 10 erfasst die „zur Berufsausübung zählenden“ Tätigkeiten der bestellten Buchhalter und Bilanzbuchhalter, nicht jedes Erledigen von Buchhaltung.

Schaden: Start ohne Gewerbeberechtigung. „Soweit die Ausnahme wirklich passt“ hilft nicht, weil die Person ihr Wort in der Frage wiederfindet.

Vorschlag: „Arzt, Psychotherapie, Krankenpflege mit Ausbildung, Anwalt, Notar, Ziviltechniker, bestellte Steuerberatung oder Buchhalter?“ und „Kunst oder Literatur, Privatunterricht, Erziehung?“, dazu im Kasten: „Betreuung, Massage, Fußpflege, Beratung sind Gewerbe.“ Modell: nichts ändern.

### 4. Gewerbe: „Weiter mit Bild 2“ steht in Bild 2

`gewerbe-ueberhaupt.dot` und `gewerbe-ausnahmen.dot`, Kasten `gewerbe`; `DiagrammGewerbe.lean`, `Blatt.gewerbe`.

Beide Bilder benutzen denselben Kasten „Gewerbeberechtigung nötig. Weiter mit Bild 2.“ In Bild 2 gehört „Bild 3“ hin; so läuft man im Kreis und sieht die persönlichen Voraussetzungen nie. In Bild 1 ist „nötig“ falsch, weil die Ausnahmen des § 2 erst kommen (§ 1 Abs 1: „soweit nicht die §§ 2 bis 4 anderes bestimmen“).

Vorschlag: zwei Blätter. Bild 1: „Gewerblich. Jetzt Ausnahmen prüfen: Bild 2.“ Bild 2: „Gewerbeberechtigung nötig. Weiter mit Bild 3.“

### 5. Gewerbe: Die Liste des § 94 ist verkürzt, wer gemeint ist, findet sich nicht

`site/gewerbe-diagramm.md`, „Welche Gewerbe sind reglementiert?“; Frage `liste`.

Die Seite sagt „§ 94 GewO nennt sie“ und kürzt verbundene Handwerke auf den ersten Namen. Es fehlen unter anderem: Modellbauer, Bootsbauer, Binder, Drechsler, Bildhauer (alle Z 71 „Tischler“); Lackierer, Vergolder, Schilderherstellung (Z 47); Wäschewarenerzeugung, Säckler (Z 12); Miederwaren (Z 4); Etui- und Kartonagewaren (Z 8); Terrazzomacher (Z 66); Glasbläser (Z 28). Piercen und Tätowieren fallen unter Kosmetik (§ 18 Abs 1), das sieht man nicht.

Schaden: Wer Schilder herstellt oder drechselt, antwortet „nein“, meldet ein freies Gewerbe an und arbeitet ohne Befähigung.

Vorschlag: § 94 Wort für Wort mit allen Teilnamen abdrucken, bei Kosmetik „auch Tätowieren und Piercen“. Auch den Satz „die Nummern, die fehlen, wurden aufgehoben“ streichen oder Nummern zeigen.

### 6. Gewerbe: „Schon erlaubt erwerbstätig“ reicht nicht

`gewerbe-anmelden.dot`, Frage `ausland`, Kasten `voraus-ja`.

Das Bild fragt: „Österreich, EU, EWR, CH, oder schon erlaubt erwerbstätig?“

Es gilt: § 14 Abs 1 GewO (`NOR40204189`) verlangt, dass man sich „zur Ausübung einer Erwerbstätigkeit“ aufhalten darf. Der VwGH liest das als Aufenthaltstitel, der die Tätigkeit als Gewerbetreibender deckt: VwGH 2011/03/0174 (26.3.2012), erster Satz übernommen in Ra 2021/04/0145: „Für die Ausübung eines Gewerbes durch eine ausländische natürliche Person ist grundsätzlich ein - diesen Aufenthaltszweck deckender - Aufenthaltstitel erforderlich“, und in 2011/03/0174 weiter: „Auch ein Staatenloser darf ein Gewerbe nur dann ausüben, wenn er sich legal in Österreich aufhält und der ihm erteilte Aufenthaltstitel die Erwerbstätigkeit als Gewerbetreibender deckt.“ Ebenso Ra 2022/04/0079. Nur Rechtssätze gelesen.

Schaden: Wer nur angestellt arbeiten darf, liest „Persönlich passt es“ und über Bild 4 „Anfangen“.

Vorschlag: „Österreich, EU, EWR, CH, oder darf Ihr Aufenthaltstitel selbstständige Arbeit?“ Modell: `erwerbsaufenthalt` in seinem Kommentar entsprechend beschreiben.

### 7. Gewerbe, Seite: Ausschlussgründe falsch

`site/gewerbe-diagramm.md`, „Welche Strafen und Ereignisse schließen aus?“; `gewerbe-anmelden.dot`, Frage `insolvenz`.

* Seite: „Eine Finanzstrafe etwa für Schmuggel oder Abgabenhinterziehung“. § 13 Abs 2 nennt nur „der Hinterziehung von Eingangs- oder Ausgangsabgaben“ (neben Schmuggel, Abgabenhehlerei, Monopoldelikten). Eine Strafe wegen Hinterziehung von Einkommen- oder Umsatzsteuer schließt nach diesem Absatz nicht aus.
* Seite: „Die Entziehung eines Gewerbes“ und Bild: „oder Gewerbe entzogen?“. § 13 Abs 6 erfasst nur die Entziehung nach § 87 Abs 1 Z 3 oder 4, und nur „wenn durch die Ausübung dieses Gewerbes der Zweck … vereitelt werden könnte“; Abs 8 die Entziehung nach § 87 Abs 1 Z 3a für fünf Jahre.
* Seite: „Bei Vermittlungsgewerben schon die Eröffnung.“ § 13 Abs 4 gilt nur für Versicherungs- und Kreditvermittlung, und nicht bei erfülltem Sanierungs- oder Zahlungsplan oder unwiderrufener Restschuldbefreiung.

Schaden: Menschen mit Steuerstrafe, mit einer Entziehung wegen Nichtausübung oder Immobilienmakler nach Insolvenzeröffnung lassen es grundlos.

Vorschlag: die drei Punkte am Wortlaut eingrenzen; Frage: „Gewerbe wegen Verstößen oder Unzuverlässigkeit entzogen?“

### 8. Betriebsanlage: Änderung einer nie genehmigten Anlage heißt „keine Genehmigung“

`betrieb-aendern.dot`, Anfang `pv`; Kästen `ausnahme`, `aendern-frei`, `pv-frei`, `anzeigen`.

Bild 3 fragt nicht, ob es eine Genehmigung gibt. § 81 Abs 1 (`NOR40277601`) und § 80a setzen „die Änderung einer genehmigten Betriebsanlage“ voraus. Eine freigestellte oder nie genehmigte Anlage, die durch die Änderung über 600 m² wächst oder ein Außengerät bekommt, braucht eine Genehmigung für das Ganze (§ 74 Abs 2).

Schaden: Ein befreites Büro oder Geschäft baut eine Klimaanlage ein, steigt bei Bild 3 ein, liest „Keine Änderungsgenehmigung“ und betreibt ohne Genehmigung.

Vorschlag: erste Frage „Ist die Anlage schon genehmigt?“ Bei „nein“ und „weiß nicht“: „Dann zählt das Ganze wie neu: Bild 1.“ Modell: `aenderungGenehmigungspflichtig` hat die Eingabe schon.

### 9. Betriebsanlage: PV und Speicher ohne die Voraussetzungen des § 80a

`betrieb-aendern.dot`, Frage `pv`, Kasten `pv-frei`.

„Nur PV, Ladestationen oder Batteriespeicher dazu?“ → „Keine Genehmigung.“

Es gilt: § 80a Abs 1 (`NOR40281319`) befreit die „zur Betriebsanlage gehörigen und deren Betrieb dienenden Photovoltaikanlage“ und Batteriespeicher nur „im Sinne des Anhangs 1 Z 16 lit. c oder Z 17 lit. c“ EABG, ebenfalls zugehörig und dem Betrieb dienend. Das Modell `aenderungFrei80a` verlangt diese Merkmale; das Bild fragt keines ab.

Schaden: Eine PV-Anlage auf dem Betriebsdach, die nur verkauft, oder ein anderer Speicher gilt nach dem Bild als frei.

Vorschlag: „Nur PV oder Speicher für den eigenen Betrieb, oder Ladestationen der Anlage?“ und im Kasten: „Speicher nur bestimmter Art: beim Elektriker klären.“ Was Anhang 1 EABG genau umfasst, habe ich nicht gelesen.

### 10. Kleinunternehmer: Über der Grenze „Umsatzsteuer verrechnen, Vorsteuer möglich“ auch für befreite Berufe

`klein-grenze.dot`, Kasten `steuer`; `befreit-ende`, `ab-jetzt`.

Es gilt: Andere Befreiungen bleiben. § 6 Abs 1 Z 19 (Heilbehandlungen), Z 13 (Versicherungsvertreter), Z 16 (Vermietung von Geschäftsräumen) sind unabhängig von der Grenze steuerfrei. § 12 Abs 3: „Vom Vorsteuerabzug sind ausgeschlossen: … soweit der Unternehmer diese Gegenstände zur Ausführung steuerfreier Umsätze verwendet“. Die Frage „Voriges Jahr mehr als 55 000 Euro Umsatz?“ sagt nicht, dass die Umsätze nach Z 19 und Z 13 nicht zählen.

Schaden: Eine Physiotherapiepraxis mit 80 000 Euro verrechnet Umsatzsteuer, schuldet sie dann aus der Rechnung an Unternehmen (§ 11 Abs 12) und rechnet mit Vorsteuer, die es nicht gibt.

Vorschlag: erste Weiche „Nur Umsätze, die ohnehin steuerfrei sind (Arzt, Therapie, Versicherungsvertreter, …)?“ → „Offen: Die Grenze ist dafür nicht entscheidend. Steuerberatung fragen.“ Modell: `Kleinunternehmer.lage` kennt nur Beträge; die Weiche kann im Bild bleiben.

### 11. Kleinunternehmer: Wer vermietet, „verkauft“ nichts und hört „Keine Umsatzsteuer“

`klein-grenze.dot`, Frage `unternehmer`, Kasten `kein`.

„Verkaufen Sie selbstständig und immer wieder etwas gegen Geld?“ → „nein“ → „Keine Umsatzsteuer als Unternehmer.“

Es gilt: § 2 Abs 1: „Gewerblich oder beruflich ist jede nachhaltige Tätigkeit zur Erzielung von Einnahmen“. Die Vermietung für Wohnzwecke ist nach § 6 Abs 1 Z 16 nicht befreit.

Schaden: Wer Wohnungen über 55 000 Euro im Jahr vermietet, antwortet „nein“ und bleibt Umsatzsteuer schuldig.

Vorschlag: „Haben Sie laufend Einnahmen: Verkauf, Leistungen oder Vermietung?“

### 12. Kleinunternehmer: Waren aus der EU fragt nicht, ob man befreit ist

`klein-waren.dot`, Kasten `waren-kein`.

Es gilt: Die Erwerbsschwelle hat nur, wer „nur steuerfreie Umsätze ausführt, die zum Ausschluß vom Vorsteuerabzug führen“ (Art 1 Abs 4 Z 1 lit a, `NOR40254357`). Der Satz `waren_wie_modell` setzt das fest auf `true`; das Bild fragt nicht danach.

Schaden: Wer verzichtet hat oder über der Grenze liegt und für 5 000 Euro in Deutschland einkauft, liest „Keine Erwerbsteuer“ und bleibt sie schuldig.

Vorschlag: erste Frage „Sind Sie derzeit als Kleinunternehmer befreit?“ Bei „nein“: „Erwerbsteuer zahlen, ohne Schwelle.“

### 13. Kleinunternehmer: „Dafür schulden Sie keine Steuer selbst“ ist zu absolut

`klein-bezug.dot`, Fragen `ausland`, `bau`, Kasten `bezug-kein`.

Es gilt:
* § 19 Abs 1: auch „bei Werklieferungen“ eines ausländischen Unternehmers. Das Bild fragt nur nach „Dienstleistung“.
* § 19 Abs 1a: „Bauleistungen sind alle Leistungen, die der Herstellung, Instandsetzung, Instandhaltung, Reinigung, Änderung oder Beseitigung von Bauwerken dienen.“ Ein Reinigungsbetrieb sagt auf „bauen Sie selbst“ nein.
* § 19 Abs 1b, 1c, 1d, 1e: unter anderem Mobilfunkgeräte ab 5 000 Euro, Gas und Strom aus dem Ausland, sicherungsübereignete Sachen, Verordnungen gegen Steuerbetrug (etwa Schrott; die Verordnung habe ich nicht gelesen).

Schaden: Die Steuer bleibt offen.

Vorschlag: `ausland`: „Leistung oder Einbau durch eine Firma ohne Sitz hier?“; `bau`: „… und bauen, reparieren oder reinigen Sie selbst Gebäude?“; Kasten: „Meist keine eigene Steuer. Bei Schrott, Handys ab 5 000 Euro, Strom, Gas nachfragen.“ Besser mit „weiß nicht“ zu `offen`.

## K2

### 14. Gastgarten: Bild 6 schickt zu Bild 1, Bild 1 schickt zurück

`betrieb-gastgarten.dot`, `garten-nein`; `betrieb-neu.dot`, `garten`. Wer 80 Plätze plant, liest „Ob eine Genehmigung nötig ist: Bild 1“, antwortet dort auf „Geht es nur um einen Gastgarten?“ mit „ja“ und landet bei „Weiter mit Bild 6“. Vorschlag: `garten-nein`: „Keine Gartenbefreiung. Meist ist eine Genehmigung nötig: bei der Behörde fragen, vorher nicht öffnen.“

### 15. Gastgarten: Verordnung der Gemeinde kann die Zeit kürzen

Frage `uhr`, „Nur 8 bis 23 Uhr …, sonst 9 bis 22 Uhr (Gemeinde kann ändern)?“. § 76a Abs 9: Die Gemeinde kann „abweichende Regelungen“ festlegen, auch kürzere. Wer die gesetzliche Zeit einhält, sagt „ja“ und liegt vielleicht über der Gemeindezeit. Vorschlag: „Halten Sie die Zeit ein, die bei Ihnen gilt (Verordnung der Gemeinde, sonst …)?“

### 16. Freistellung: „Laden bis 600 m²“ meint die Betriebsfläche

`betrieb-neu.dot`, Frage `liste`; Seite „Geschäfte bis 600 m²“, „Lager … bis 600 m²“. Verordnung § 1 Abs 1 Z 1: „Einzelhandelsbetriebe mit einer Betriebsfläche von bis zu 600 m²“. Wer an die Verkaufsfläche denkt, zählt Lager und Nebenräume nicht mit und betreibt ohne Genehmigung. Vorschlag: „Geschäft (nur Einzelhandel) bis 600 m² gesamte Betriebsfläche“.

### 17. Übernahme: „Gilt weiter“ ohne Blick auf frühere Änderungen

`betrieb-uebernehmen.dot`, `aendern`, `weiter-gilt`. Gefragt wird nur, ob **Sie** etwas ändern. Hat der Vorgänger umgebaut oder die Zeiten ausgeweitet, deckt die Genehmigung das nicht (§ 81 Abs 1, § 366 Abs 1 Z 3). Der Autor nennt das im Modulkopf, der Kasten nicht. Vorschlag: „Ist alles noch wie im Bescheid, und bleibt es so?“

### 18. Geschäftsführer: Bedingungen fehlen

`befaeh-offen`; Seite „Befähigung fehlt“. § 39 Abs 2: Er „muß ein mindestens zur Hälfte der wöchentlichen Normalarbeitszeit im Betrieb beschäftigter … voll versicherungspflichtiger Arbeitnehmer sein“ und sich betätigen. Bei den Gewerben des § 95 ist die Bestellung genehmigungspflichtig (§ 95 Abs 2). Wer „bestellen Sie einen Geschäftsführer“ liest, meint, ein befähigter Bekannter genüge. Vorschlag: „Geschäftsführer anstellen (mindestens halbe Arbeitszeit, versichert)“.

### 19. „Persönlich passt es“ ohne § 13 Abs 5 und ohne § 159 StGB

`gewerbe-anmelden.dot`, `strafe`, `insolvenz`; Seite. Ausgeschlossen ist auch, wer maßgebenden Einfluss auf eine Gesellschaft hatte, deren Insolvenz mangels Vermögens nicht eröffnet wurde (Abs 5). Weder Frage noch Liste nennen das; eine frühere Geschäftsführerin antwortet „nein“. In der Liste fehlt außerdem die „grob fahrlässige Beeinträchtigung von Gläubigerinteressen (§§ 156 bis 159 StGB)“, die unabhängig von der Strafhöhe ausschließt. Vorschlag: „Insolvenz mangels Vermögens, bei Ihnen oder einer Firma, die Sie geleitet haben?“

### 20. „Anfangen“, ohne den Vorbehalt der Voraussetzungen

Kasten `anfangen`; Seite. § 5 Abs 1 verlangt die Anmeldung „bei Erfüllung der allgemeinen und … besonderen Voraussetzungen“. Fehlt eine, stellt die Behörde das fest und untersagt (§ 340 Abs 3), „unbeschadet eines Verfahrens nach § 366 Abs. 1 Z 1“. Das steht nirgends. Vorschlag: „Anfangen, wenn alle Voraussetzungen wirklich erfüllt sind und Anmeldung samt Nachweisen eingelangt ist.“

### 21. Teilgewerbe: Die genannte Verordnung ist außer Kraft

Frage `liste`, Seite: „Welche das sind, steht in einer Verordnung.“ § 376 Z 62: „Die 1. Teilgewerbe-Verordnung, BGBl. II Nr. 11/1998, tritt mit folgenden Maßgaben außer Kraft“ (mit der Novelle BGBl. I Nr. 94/2017, § 382 Abs 90). Eine andere Teilgewerbe-Verordnung habe ich nicht gefunden (nicht erschöpfend gesucht). Wer die Verordnung sucht, findet nichts und bleibt bei „weiß nicht“. Vorschlag: „oder Teilgewerbe“ streichen, sofern keine Verordnung belegt werden kann; `DiagrammGewerbe` Zweifel „Teilgewerbe“ anpassen.

### 22. Verzicht wirkt zurück

`klein-verzicht.dot`, `verzicht`. „Gilt ab 1. Jänner des Jahres … Vorher rechnen.“ Es fehlt die Folge: Auch alle schon ohne Steuer verrechneten Umsätze dieses Jahres werden steuerpflichtig (§ 6 Abs 3: Verzicht „bis zur Rechtskraft des Bescheides“, „vom Beginn eines Kalenderjahres“). Vorschlag: „Gilt rückwirkend für das ganze Jahr, auch für schon geschriebene Rechnungen.“

### 23. EU-Geschäfte und Einfuhr fehlen auf der Seite

Kein Kasten und kein Punkt nennt: Dienstleistungen an Firmen in der EU (Umsatzsteuer-Identifikationsnummer nach Art 28 Abs 1 und Zusammenfassende Meldung nach Art 21 Abs 3, „steuerpflichtige sonstige Leistungen“ im übrigen Gemeinschaftsgebiet); Versand an Private in der EU (über 10 000 Euro, Art 3 Abs 5, kann die Steuer im Zielland entstehen); Einfuhr aus Drittstaaten (Einfuhrumsatzsteuer). „Nicht im Baum: Unternehmen in anderen Mitgliedstaaten“ meint etwas anderes. Vorschlag: ein Punkt „Kunden oder Lieferanten im Ausland: vorher fragen. Die Befreiung gilt nur in Österreich.“

### 24. Leistungen mit Ort im Ausland: Steuer grundlos

`klein-bezug.dot`, `ausland`. Die Frage trifft auch Hotel, Restaurant oder Taxi im Ausland. Für deren Ort gilt nicht die Grundregel, österreichische Steuer entsteht dann nicht (§ 3a; nicht im Volltext geprüft). § 19 Abs 1 nimmt außerdem § 3a Abs 11a und die Grundstücksvermietung aus. Der Autor nennt das als Zweifel, auf der Seite steht nichts. Vorschlag: „(Werbung, Software, Cloud; nicht Hotel oder Fahrt vor Ort)“.

### 25. Waren von einem befreiten Verkäufer: keine Erwerbsteuer

`klein-waren.dot`, `waren-selbst`. Kein Erwerb liegt vor, wenn der Lieferer in seinem Staat als Kleinunternehmer befreit ist (Art 1 Abs 2 Z 3 lit b). Der Kasten sagt trotzdem „Erwerbsteuer zahlen“. Vorschlag: „außer der Verkäufer ist selbst Kleinunternehmer“.

## K3

26. `betrieb-neu`: Der Kasten `klaeren` (und `noetig`, `warten`) verlinkt auf § 366 (Strafen) statt auf § 74 oder § 78.
27. `vor-rk`: „Endet mit dem Urteil“. Bestätigt das Gericht, ist der Bescheid rechtskräftig und man darf weiter. Besser: „Ab dem Urteil gilt, was das Gericht sagt; längstens 3 Jahre.“
28. `lade-frei`, `pv-frei`: „nur Elektrotechniker oder Baumeister“; § 76b Abs 2 und § 80a Abs 2 verlangen „uneingeschränkt“ befugte.
29. `betrieb-uebernehmen`, Seite: § 80 Abs 1 erfasst auch, dass der Betrieb „nicht binnen sieben Jahren nach erteilter Genehmigung“ aufgenommen wird. „Lag die Frist vor dem 30. Oktober 2026“ ist unklar; besser „War die alte Fünfjahresfrist vor dem 30. Oktober 2026 schon um“.
30. `betrieb-neu`, `eignung`: „auch durch Gäste (§ 74 Abs 3)“ ergänzen und den Feststellungsantrag nach § 358 als nächsten Schritt nennen. VwGH Ra 2023/04/0275 (8.2.2024, nur Rechtssatz): Die Pflicht besteht schon, wenn Auswirkungen „nicht auszuschließen sind“.
31. `betrieb-verfahren`: „800 m²“ sind alle Räume und Betriebsflächen zusammen (§ 359b Abs 1 Z 2), bei Änderungen samt der Änderung (Z 5).
32. Gewerbe, Seite: Haftpflichtversicherung als Beilage zur Anmeldung nennt sie nicht (Immobilientreuhänder § 117 Abs 7, 8; Baumeister § 99 Abs 7, 8). „Versicherung nötig“ steht nur bei den Vermittlern.
33. `gewerbe-ausnahmen`, `haus`: „Nebenbeschäftigung im eigenen Haushalt“ trifft jede Nebentätigkeit von daheim. Besser: „wie Hausarbeit, nebenbei, nur von den Leuten im Haushalt“. `ertrag`: „Gewinn“ ist enger als „Ertrag oder sonstigen wirtschaftlichen Vorteil“.
34. `site/kleinunternehmer-diagramm.md`: Von der Erklärung befreit ist nach § 21 Abs 6 nur ein „Kleinunternehmer“, nicht jeder mit höchstens 55 000 Euro. „Wenn sie die Freigrenzen übersteigen“ (EStG) ist nicht belegt und gehört zum zurückgehaltenen Teil.
35. „Was bewiesen ist“: Gewerbe sagt, die Wege „stimmen … überein“; für Bild 4 sind nur einzelne Fälle verglichen, und `ueberhaupt_wie_modell` gibt im Wesentlichen die Eingabe zurück. Betriebsanlage: Bild 1 ist nur mit „Büro“, Außengerät und Nachbarlärm verglichen, Bild 6 ohne Verordnung der Gemeinde.

## Fragen und Zweifel

**Gewerbeberechtigung**
* Falscher Verweis: bestätigt (Fund 4).
* Pflege, Heilberuf, Buchhaltung, Texte: bestätigt (3). „Unterricht, Erziehung“ steht so im Gesetz; Coaching kann Lebens- und Sozialberatung oder Unternehmensberatung sein. Ein Satz dazu wäre gut.
* Einmalige Handlung: bestätigt (2). Vereine sind ausdrücklich nicht modelliert.
* Konzessionen außerhalb der GewO: bestätigt (1).
* Beginn, Untersagung, Versicherung: 20, 32.
* Geschäftsführer, individuelle Befähigung: 18; § 19 ist richtig wiedergegeben.
* § 95-Liste: richtig (Z 5, 10, 16, 18, 25, 32, 36, 56, 62, 65, 75, 80, 82). § 94: 5. Teilgewerbe: 21.
* § 13: 7, 19. Beträge 726 Euro, fünf Jahre, drei Monate, 180 Tagessätze sind richtig. § 14: 6. § 8: richtig.
* § 7 AngG: Der Satz der Seite passt; er gilt für Angestellte im Sinn des AngG.
* Zimmervermietung: „Offen“ ist richtig. Ein Hinweis auf häusliche Nebenbeschäftigung und Landesrecht wäre möglich; Landesrecht habe ich nicht gelesen.

**Betriebsanlage**
* Stillstand fünf oder sieben Jahre: Die fünf Jahre im Bild führen zu „Offen“, das ist vertretbar. BGBl. I Nr. 100/2026 hat in § 382 Abs 123 nur das Inkrafttreten (29).
* Änderung ohne Genehmigung: bestätigt (8). PV und Speicher: bestätigt (9).
* § 81 Abs 2 Z 7 und 9: Reihenfolge richtig; die Folge der Untersagung führt über „erst nach dem Bescheid“ richtig.
* § 78: „Anlagen oder Teile“, wer die Beschwerde erhebt, ist im Wortlaut egal; Ausschluss durch die Behörde ist abgefragt. Zum vereinfachten Verfahren: § 359b Abs 4 „gilt als Genehmigungsbescheid“ trägt die Anwendung; Rechtssätze dazu fand ich nicht (27).
* „Nachbarn sind beteiligt“: für ein Bild vertretbar.
* Verordnung: Arten, Zeiten und Ausschlüsse auf der Seite richtig bis auf 16. Ob Sonntagsbetrieb die Freistellung kostet: Ich lese den Wortlaut wie der Autor.
* Gastgarten: 14, 15. Die Untersagung und die Unterlagen reichen als Hinweis „mit Unterlagen anzeigen“.
* Homeoffice, Marktstand, Baustelle: Homeoffice führt über „Büro“ zur Verordnung. Für Vorübergehendes führt „länger nutzen“ richtig zu „keine Betriebsanlage“.

**Kleinunternehmer**
* Andere Befreiungen: bestätigt (10).
* Grenze: § 6 Abs 1 Z 27 stimmt mit der Seite; „Hilfsgeschäfte“ ist weiter als „Anlagevermögen“.
* 10 %: am Gesetz richtig („bis zum Ende des Kalenderjahres“; darüber „ab diesem Zeitpunkt“).
* Rechnung an Private: § 11 Abs 12 nennt nur Leistungen „an einen Unternehmer“; Abs 14 trifft die leistende Unternehmerin nicht. „Offen“ ist vorsichtig; EuGH C-378/21 und C-794/23 habe ich nicht gelesen. „Auf die Befreiung hinweisen“: Die vereinfachte Rechnung nach § 11 Abs 6 verlangt den Hinweis dem Wortlaut nach nicht; als Rat unschädlich.
* Bild 3: 13, 24. Bild 4: Schwelle 11 000 Euro, Vorjahr und laufendes Jahr, Sonderwaren richtig; 12, 25, 23.
* Bild 5: Form, Frist, Bindung und Widerruf richtig; 22.
* § 21 Abs 6: 34. Die Änderung zum 1.1.2027 trifft den Seitensatz nicht (nur § 21 ändert sich, an anderer Stelle).

**Beweise:** Die Randwerte 55 000/55 000,01 und 60 500/60 500,01 sind abgedeckt, das genügt für Bild 1. „Weiß nicht“ ist nur an einzelnen Beispielen geprüft. 600 m², 800 m² stehen in den Mutter-Modulen oder in `grenzen_je_art`, nicht in den Bildsätzen. 11 000 Euro ist am Rand verglichen.

## Geprüft und richtig
* Bild 2 Gewerbe: Land- und Forstwirtschaft, Zimmer, „haus“ führt vorsichtig zu „Offen“.
* Bild 3: Eigenberechtigung samt Erbfall; Finanzstrafe im Bild über die Liste.
* Bild 4: Befähigung, § 95, Eintragung bei Vermittlern, Rauchfangkehrer-Ausnahme beim Geschäftsführer.
* Betriebsanlage Bild 4 (vereinfacht/ordentlich, „oder“ zwischen Z 1, 2, 3), Bild 5 (ohne Bescheid nie „darf“; „weiß nicht“ geht zum Warten), § 76a Abs 1 bis 3 im Bild 6.
* RIS-Links: bis auf 26 führen die Kästen auf den passenden Paragraphen (nach Dokumentnummer geprüft, nicht angeklickt). Der Kasten „Zimmer“ verlinkt § 111 (Gastgewerbe), das passt zum Inhalt.

## Ungeprüft
UStR (Rz 995) und andere Erlässe; EuGH; EABG Anhang 1; die Verordnungen nach § 19 Abs 1d UStG; BiBuG; Landesrecht; Rechtsprechung zu § 74 Abs 2 nur über Rechtssätze; die übrigen Mutter-Module nur an den Signaturen; Lean, Bau, Mutation und `alle.sh` nicht wiederholt.
