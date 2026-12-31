# Review WHLKG 2015: Inverkehrbringen und Prüfberechtigte (31. 12. 2026)

Gegenstand: `AustrianLawLean/WHLKG/Inverkehrbringen.lean`, `AustrianLawLean/WHLKG/Pruefberechtigte.lean`,
`AustrianLawLean/Fragen/HeizungPruefungWien.lean` und das Prüfblatt des Pakets. Maßstab ist die Gesamtfassung am
29. Dezember 2026, für §§ 27, 28 und 31 auch die gespeicherten früheren Fassungen. Die Fragen und Grenzfälle wurden vor dem
Lesen des Codes allein aus dem Gesetzestext beantwortet. Kein Build, keine Abfrage beim RIS.

Klassen: 1 falsches Ergebnis, 2 falsche oder überzogene Aussage, 3 fehlende Ausnahme oder Ungenauigkeit, 4 Prosa.

## Was übereinstimmt

* **§ 4:** Alle Zellen der vier Tabellen in `tabelle` stimmen, einschließlich der Spaltenzuordnung (Holz Raum/Zentral,
  biogen und fossil unter/ab 50 kW, die vier Spalten der automatischen Beschickung, Öl, die vier Gasspalten). Die
  Fußnote 50 % hängt nur an CO der Z 2, die Fußnote 100 % nur an NOx der atmosphärischen Gasbrenner.
* **§ 5:** Alle Werte, Formeln und Schwellen in `anforderung` stimmen. Die Umformung in `erfuellt` ist richtig, auch die
  Richtung. 10 kW (79,0 %), 200 kW (rund 89,02 %) gegen 200,1 kW (89,0 %) und 12 kW (83 %) gegen 12,1 kW (rund 83,03 %)
  wurden nachgerechnet.
* **§ 6 Abs 4:** Vorzeichen und Einheit in `noxOelHundertstel` stimmen.
* **§ 11d Abs 4:** Zehnter Jahrestag ja, Tag danach nein. Aufforderung am 1. Juli 2026: Ende am Montag, 13. Juli.
* **§ 27 Abs 2a, § 28 Abs 4, 7, 9, 10:** Ergebnisse und Verknüpfungen stimmen. 5. und 6. Juni 2017 ebenso.
* **Fragen:** Alle acht Antworten beginnen mit Ja oder Nein und sind im Kern richtig (Einschränkungen unten).
* **Frühere Fassungen:** Die Angaben im Kopf von `Pruefberechtigte.lean` zu §§ 27, 28 und § 31 Abs 1 Z 5 decken sich mit
  den gespeicherten Fassungen.

## Klasse 1: falsches Ergebnis

### F1. `nachweisWirkung`: über 400 kW wird ein Prüfbericht verlangt
`Inverkehrbringen.lean`, `nachweisWirkung`, `nachweis_grenzen`. § 7 gilt für Kleinfeuerungen, und das sind nach § 2 Abs 1
Z 33 nur Einrichtungen bis 400 kW. `nachweisWirkung musterTag true false 4001` gibt `.pruefbericht`, der Satz schreibt das
fest. `emission` gibt für dieselbe Leistung `.keineKleinfeuerung`, `wirkungsgrad` gibt `.offen`. Vorschlag: eigener Ausgang
oder `.offen` über 4000, Satz anpassen.

### F2. § 6 Abs 3 Z 3: Ausnahme für Zentralheizgeräte unter 10 kW mit Pufferspeicher fehlt
Der Text: „Für Zentralheizgeräte unter 10 kW Nennwärmeleistung in Kombination mit einem Pufferspeicher ist der Nachweis der
Einhaltung der Emissionsgrenzwerte und der Wirkungsgrade bei Nennlast zu erbringen.“ (Z 3 betrifft automatisch beschickte
Geräte.) `nachzuweisen`, `teillastpunkt` und damit `emission` kennen den Pufferspeicher nicht. Gegenbeispiel: Pellets-
Zentralheizgerät, 9 kW, mit Pufferspeicher. `nachzuweisen … .co .teil 90` ist `true`, `teillastpunkt` gibt
`.hoechstens 2700`, und `emission … .teil 90 … 4000` gibt `.ueberschritten`, obwohl nur bei Nennlast nachzuweisen ist.
Der Tag `@nicht-modelliert 20000505/p6/abs3/z3` begründet die Auslassung mit „Messzeiten bei automatischer Beschickung
(nur der Teillastnachweis in `nachzuweisen`)“. Der Grund trägt diesen Satz nicht. Auch „Nicht modelliert“ und das
Prüfblatt nennen ihn nicht.

### F3. 50 % Teillastzuschlag auch dort, wo nicht bei 30 % gemessen wird
`grenzeHundertstel`. Die Fußnote gilt „Bei Teillastbetrieb mit 30 % der Nennwärmeleistung“. Holzpellets unter 8 kW werden
bei 2,5 kW gemessen (§ 6 Abs 3 Z 1), das sind immer mehr als 31 % (bei 6 kW rund 42 %). Trotzdem gibt
`emission musterTag .nein (.pellets .zentralheizgeraet) .co .teil 60 musterZusatz 3000` das Urteil `.eingehalten`. Der Kopf
sagt dazu, die Überschreitung sei dort „nicht eigens geprüft“; der Code wendet sie aber an und entscheidet die offene Frage
zugunsten des Geräts, ohne Satz, der den Unterschied zeigt. Vorschlag: für Pellets unter 8 kW zwischen Tabellenwert und
dem Anderthalbfachen `.offen`. Entsprechend im Kopf sagen, dass `.teil` bei den übrigen automatischen Geräten den Punkt
30 % meint („höchstens 30 %“ lässt auch tiefere Messpunkte zu, für die die Fußnote nach dem Wortlaut nicht gilt).

## Klasse 2: falsche oder überzogene Aussage

### F4. `nachweis_und_punkt` sagt mehr als der Satz
Der Docstring spricht von „festen Brennstoffen“, bewiesen ist nur `.holzHand .raumheizgeraet` mit CO. Entweder allgemein
beweisen (alle festen `Klasse`) oder die Klasse nennen.

### F5. Frage Durchlauferhitzer: Teillast fehlt
`frage_durchlauf`. § 5 verlangt die Werte „sowohl mit Nennlast als auch unter Teillast“. Die Antwort „Ja“ setzt voraus,
dass die 83 % an beiden Betriebspunkten erreicht werden; die Frage nennt das nicht, der Satz prüft nur `.nenn`. Außerdem
ist damit nur der Wirkungsgrad beantwortet, nicht die Emissionen. Annahme in Frage oder Antwort ergänzen und `.teil`
mitbeweisen.

## Klasse 3: fehlende Ausnahme oder Ungenauigkeit

* **F6. Brennwertgeräte für flüssige Brennstoffe.** Die Fußnote zu § 5 Z 5 zählt sie zur Zeile
  „Niedertemperatur Zentralheizgeräte“. Weder `Geraet.brennwert` noch `Geraet.niedertemperatur` sagt das, und `Geraet`
  unterscheidet den Brennstoff nicht. Ein Ölbrennwertgerät mit 100 kW und 92 % bei Nennlast ergibt mit `.brennwert`
  `.nein` (mehr als 93 % verlangt), richtig wäre `.niedertemperatur` (mehr als 90,5 %). Mindestens im Docstring nennen.
  Die Wassertemperaturen der Tabelle (70, über 50, 40, 30 Grad) kommen weder als Annahme noch unter „Nicht modelliert“ vor.
* **F7. § 28 Abs 6: „nur“ ist eine Lesart.** Der Text sagt nicht „nur beim Hersteller ausgebildet“, sondern „Prüforgane,
  die eine entsprechende Ausbildung oder Schulung bei einem Hersteller … absolviert haben“. `herstellerSchulungSteht`
  nimmt an, dass eine weitere, unabhängige Schulung die Beschränkung aufhebt. Die Lesart steht nicht unter „Annahmen und
  Lesarten“.
* **F8. Berechtigung aus einem anderen Bundesland.** § 28 Abs 2 erkennt Prüfberechtigungen anderer Länder an, Abs 1
  verlangt zugleich eine Zuteilung durch den Magistrat. `einfachePruefung` sagt ohne Nummer `.nein`; Abs 2 steht unter
  „Nicht modelliert“. Annahme „keine Berechtigung eines anderen Landes“ in Docstring und `frage_pruefnummer` nennen, oder
  angeben, ob `pruefnummer` auch eine solche Nummer umfasst.
* **F9. „Darf“ ohne § 28 Abs 3.** `einfachePruefung`, `umfassendePruefung` und `inspektion` geben `.ja` auch bei
  Abhängigkeit von der Betreiberin oder dem Betreiber; `unabhaengigkeitSteht` steht daneben. Ebenso fehlt die Annahme,
  dass die Nummer nicht nach Abs 9 entzogen ist. Docstrings ergänzen. Dasselbe gilt für § 31 Abs 1 Z 3 und 4: „im Rahmen
  ihrer Befugnisse“ und „im Rahmen des fachlichen Umfanges“ sind weder Eingabe noch Annahme.
* **F10. Ziviltechnik und Inspektion.** Befund und `frage_ziviltechniker_inspektion` gelten für eine Person, deren
  Fachkunde allein auf Z 3 beruht. Wer zusätzlich die Befähigung nach Z 1, 2 oder 5 hat, darf inspizieren. „Allein auf
  Grund der Ziviltechnikerbefugnis“ ergänzen.
* **F11. Frage kleiner Pelletskessel.** „Unter 8 kW wird bei Holzpellets bei 2,5 kW gemessen“ gilt nicht für ein
  Zentralheizgerät mit Pufferspeicher (F2). Das „Nein“ bleibt, die Begründung braucht die Annahme.
* **F12. § 11 Abs 1 erster Halbsatz.** Das Typenschild braucht die Angaben nur, „soweit sich diese Angaben nicht bereits
  auf dem Etikett nach § 11a Abs. 1 Z 2 befinden“. `hinweisPuffer … .typenschild` hat dafür weder Eingabe noch Annahme.
* **F13. § 27 Abs 5: Antragsfrist.** `altBestellungTraegt` trägt `@key p27/abs5`, die Pflicht, binnen einem Jahr um die
  Prüfnummer anzusuchen, hat aber keine Funktion. Für sie läge die Verschiebung vom Pfingstmontag auf den 6. Juni 2017
  nahe. Der Docstring begründet nur, warum die Tätigkeit nicht verschoben wird. Als nicht modelliert ausweisen.
* **F14. § 1 Abs 2, Kachelöfen.** Am 5. Juni 2016 gesetzte Kachelöfen bleiben auch beim Versetzen außerhalb des Gesetzes.
  Das ist eine Ausnahme und keine Einordnung des Geräts; unter „Nicht modelliert“ ausdrücklich nennen.

## Klasse 4: Prosa

* **F15.** „höchstens mit 130 mg/MJ“: Die Lesart ist genannt, aber kein Satz zeigt den Unterschied zur Gegenlesart
  (Deckel nur der Anhebung, also 165 statt 130 beim fossilen Heizöl).
* **F16.** „Geltungsbeginn“ und der Docstring von `beginnFassung2017` nennen §§ 7, 11, 11d; `bereithaltenEtikett`
  verwendet den Tag auch für § 11f. Die Zeile `-- Modultabelle:` nennt § 11f Abs 2 nicht.
* **F17.** `Pruefberechtigte.lean`, „Annahmen und Lesarten“: Der Satz „Die Jahresabstände und Aufbewahrungszeiten zählen
  der Tag des Jahrestags noch mit“ ist grammatisch falsch.
* **F18.** Die Verschiebung nach § 33 Abs 2 AVG bei `vorlageRechtzeitig` steht nicht unter „Annahmen und Lesarten“.
* **F19.** Kopf der Fragen: „§§ 4 bis 6, 10, …“, zu § 10 gibt es keine Frage.
* **F20.** § 11f Abs 6 (Aufbewahrung des Datenblatts durch die Betreiberin oder den Betreiber) ist als „Pflichten zur
  Energiekennzeichnung nach Unionsrecht“ ausgelassen. Es ist eine Pflicht des Landesgesetzes mit eigener Rechtsfolge; der
  Grund passt nicht.

## Prüfblatt

Nachgelesen wurden drei als wirkungslos geführte Stellen: § 32 (Verordnungsermächtigung), § 33 (Datenverarbeitung) und
§ 36 (Unionsrecht). Keine ändert ein modelliertes Ergebnis; die Einstufung stimmt. Zu berichtigen ist die Zeile zu § 6:
Abs 3 Z 3 ist nicht nur eine Prüfbedingung, sein Satz zum Pufferspeicher ändert Ergebnisse (F2).

Von den Rechtsprechungsabfragen wurde eine an der gespeicherten Trefferseite geprüft (LVwG, Bundesland Wien, Rechtssätze
und Entscheidungstexte, „WHLKG Prüfnummer“): keine Treffer, wie angegeben. Die übrigen Abfragen wurden nicht geprüft.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| F1 | `nachweisWirkung` gibt über 400 kW `keineKleinfeuerung`. |
| F2 | Neue Eingabe `zentralMitPuffer`; `nachzuweisen`, `teillastpunkt`, `emission` berücksichtigen § 6 Abs 3 Z 3 (`teillast_puffer_10kw`). |
| F3 | Pellets unter 8 kW zwischen Wert und 1,5-fachem: `offen` (`pellets_klein_zuschlag_offen`). |
| F4 | Docstring von `nachweis_und_punkt` auf Holz-Raumheizgerät und CO eingeschränkt. |
| F5 | `frage_durchlauf` nennt und beweist auch die Teillast. |
| F6 | Docstrings von `niedertemperatur` und `brennwert`; Wassertemperaturen im Kopf genannt. |
| F7 bis F10 | Lesarten und Annahmen im Kopf von `Pruefberechtigte.lean`; Fragen zu Prüfnummer und Ziviltechnik präzisiert. |
| F11 | Frage zum Pelletskessel nennt „ohne Pufferspeicher“. |
| F12 | Neue Eingabe `aufEtikett` in `Puffer`. |
| F13 | Neue Funktion `antragPruefnummerRechtzeitig` (Ende 6. Juni 2017, `antrag_pfingstmontag`). |
| F14 | § 1 Abs 2 unter „Nicht modelliert“. |
| F15 | Beispiel zur Gegenlesart des Deckels. |
| F16 bis F20 | Kopf, Modultabelle, Grammatik, Verschiebung, Fragenkopf und Grund zu § 11f Abs 6 berichtigt. |
