# B-KUVG Paket 4: Unfallversicherung (§§ 87 bis 117b)

Stand 1. Jänner 2027, Gesetzesnummer 10008215. Keine Rechtsauskunft.

## Umfang

§§ 87 bis 117b, 41 Bestimmungen. Abschnittsgrenzen am Gesetz: gemeinsame Bestimmungen §§ 87 bis 95, Leistungen ab § 95a, Sonderbestimmungen für
§ 1 Abs 1 Z 25 bis 37 in §§ 117 bis 117b; § 118 beginnt den nächsten Teil.

| Modul unter `AustrianLawLean/BKUVG/` | Paragrafen |
|---|---|
| `UvAllgemein` (neu) | §§ 87 bis 89, 91, 92, 117, 117a, 117b |
| `Dienstunfall` (erweitert) | § 90: Abs 1a, 1b, alle Ziffern des Abs 2, Abs 3 |
| `UvBemessung` (neu) | §§ 93, 93a, 94 |
| `Versehrtenrente` (erweitert) | §§ 95, 101, 103 bis 105 |
| `UvHeilbehandlung` (neu) | §§ 95a bis 100 |
| `UvRenten` (neu) | §§ 102, 106 bis 110 |
| `Hinterbliebenenrente` (erweitert) | §§ 111, 112, 115, 116 |
| `UvHinterbliebene` (neu) | §§ 113, 114, 114a |

Neu dazu: `Fragen/Dienstunfall.lean` (6 Fragen), `Alltagsfristen/BKUVG4.lean`, `Altersgrenzen/BKUVG4.lean` samt Beiträgen, Befunde und eine
Fehlerseite.

`tools/stellen.py --streng`: 110/110 Absätze, 223/223 Sätze zugeordnet; 0 Fehler, 0 Warnungen. Nicht modelliert mit Begründung im Kopf der Module:
vor allem Aufgabenbeschreibungen, Organisations- und Zuständigkeitsrecht, Ersatzansprüche zwischen Trägern, Kapitalwert der Abfindung (Verordnung).

**Keine Integritätsabgeltung:** §§ 87 bis 117b sehen keine vor.

## Änderungen an früheren Paketen und veröffentlichten Ergebnissen

* `Dienstunfall.beurteilung`: Abs 1a, 1b und alle Ziffern des Abs 2 ergänzt (neue Eingaben mit Voreinstellung `false`). `arztweg_ohne_bekanntgabe` hat
  eine neue Signatur, `wohnung_handlungstendenz` und `eigenwirtschaftlich_ohne_geringfuegigkeit_offen` zusätzliche Voraussetzungen. Zeile in `CORRECTIONS.md`.
* `Versehrtenrente`, `Hinterbliebenenrente`: nur neue Deklarationen, `@key` und Nicht-modelliert-Einträge; bestehende Ergebnisse unverändert.

## Wortvergleich mit ASVG, GSVG, BSVG

Das GSVG hat keine Unfallversicherung; ein Vergleich entfällt. Das BSVG hat eine eigene (ab § 148c), sie wurde nicht verglichen. Gegen das ASVG
(Ähnlichkeit der Wortfolgen 0 bis 1): weitgehend gleich §§ 97 (0,97), 106 (0,95), 94, 107 (0,94), 104 (0,93), 89 (0,93); stark verschieden §§ 91 (0,14),
93 (0,12), 95a (0,22), 112 (0,27), 113 (0,11), 116 (0,24). Gerechnete Abweichungen: § 99 ohne ‚ohne triftigen Grund‘ und ohne Angehörigenrente; § 106 nur
Anstaltspflege aus der Unfallversicherung; § 111 ohne Mindestbetrag, Teilersatz in Höhe der ganzen Bemessungsgrundlage; § 90 ohne die Fälle der
Landwirtschaft und mit eigener Zählung der Ziffern.

## Tragende Stellen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `UvAllgemein.regime` | § 117 | „die Bestimmungen des Dritten Teiles des Allgemeinen Sozialversicherungsgesetzes“ |
| `UvAllgemein.berufskrankheitAbs2` | § 92 Abs 2 | „unter den laufenden Nummern 25, 29, 30 und 34 bis 36“ |
| `Dienstunfall.beurteilung` | § 90 | Abs 1, 1a, 2 Z 1 bis 9, 3 |
| `UvHinterbliebene.anfallBeiVerspaetung` | § 113 Abs 2 | „mit dem der Antragstellung folgenden Monatsersten“ |
| `UvHinterbliebene.ausgeschlossen` | § 114 Abs 1 | „daß aus der Ehe ein Kind hervorgegangen ist“ |

## Werte und Änderungen

Die Kundmachung BGBl. II Nr. 386/2026 (§§ 7, 8) nennt für das B-KUVG keine Werte zu diesen Paragrafen. Die Beträge der §§ 93 Abs 3 (188,95 €) und 105
(76,31 €) sind Wortlaut; ob und wie der Betrag des § 93 Abs 3 angepasst heute lautet, ist nicht bestimmt. Für 2026 und 2027 ergibt sich in diesen
Paragrafen kein Fassungswechsel (alle Fassungen gelten seit spätestens 2025; nach Paket 1 ändern BGBl. I Nr. 145 bis 148/2026 das B-KUVG nicht). Keine
neue Zeile auf der Beträge-Seite.

## Befunde am Gesetz

§ 92 Abs 2 verweist auf laufende Nummern der Anlage 1 ASVG, die seit 1. März 2024 nicht mehr bestehen
(`site/fehler/bkuvg-92-abs-2-laufende-nummern.md`). Das Modell antwortet dafür offen.

## Rechtsprechung

OGH-Rechtssätze mit der Norm ‚B-KUVG §‘ zu §§ 91 bis 94, 96, 99, 105, 108, 110, 112, 113 abgefragt (§§ 96, 99, 105, 110, 112, 113: keine Treffer); zu
§ 90 gilt die frühere Suche des Moduls. Nur die Rechtssatztexte gelesen. Verarbeitet unter anderem RS0103498, RS0103499, RS0084390 (§§ 91, 92),
RS0086032, RS0116475 (§ 93), RS0084151 (§ 94), RS0084362, RS0115821 (§ 108).

## Übersichten und andere Seiten

Fristen: § 107 Abs 2 (2 Jahre) und § 113 Abs 2 (3 Monate). Altersgrenzen: Kinderzuschuss und Waisenrente mit 18 und 27. Keine Zeile auf
Meldepflichten (die Meldung eines Dienstunfalls steht nicht in diesen Paragrafen). Keine neuen Entscheidungsbäume; in den Sozialversicherungs-Bäumen ist
kein Widerspruch aufgefallen (sie nehmen Beamte aus).

## Hinweise aus `tools/vorpruefung.py`, nicht geändert

* Doppelte Satznamen in `Hinterbliebenenrente` und `Versehrtenrente`: schon vor diesem Paket vorhanden.
* `teilersatzBestattung` gibt die Bemessungsgrundlage zurück: Das ist die Rechtsfolge des § 111 Abs 2.
* `UvHeilbehandlung.beitragCent`: sagt nur, dass bei der Unfallheilbehandlung kein Beitrag anfällt; keine Zeile auf der Beträge-Seite.

## Mutationsprüfung

`tools/mutiere.py` über die acht Module unter `BKUVG/`, erster Lauf: 689 Mutanten, 604 gültig, 559 getötet, 45 überlebt. Davon 11 in den
Beispielangaben von `UvAllgemein` (jetzt `musterAngaben`, als Beispielwert nicht mutiert). Danach Beispiele ergänzt für
Bemessungsbasis, festen Betrag und Rundung (§ 93), Grenze 70 v. H., ungedeckelten Kinderzuschuss, Summe und Schwelle 20 v. H. (§§ 101 bis 105) und
die Geschwister (§ 111). Verbleibend:

* Gleichwertig (Minimum oder Summe, Reihenfolge der Argumente ohne Wirkung): `renteGeschieden`, `gemeinsameMonate`, `kinderzuschussGesamt`,
  `ueberschuss`, `waisenAnspruch`.
* Schon vor diesem Paket vorhanden und unverändert: `altersgrenze`, `hoechstausmass` (gebunden in anderen Modulen bzw. Allaussagen).
* `bkuvg_93_nebengebuehren` und `verbotswidrig_aendert_nichts` sind Unabhängigkeitsaussagen.

Zweiter Lauf nach den Ergänzungen über `UvAllgemein`, `UvBemessung`, `Versehrtenrente`, `Hinterbliebenenrente`: Überlebende nur noch die oben genannten.

## Nicht geprüft

* VwGH; OGH zu den übrigen Paragrafen; Entscheidungstexte.
* BVAEB-Satzung (§§ 95a ff., 117b) und die Verordnung über das Abfindungskapital (§ 95): im RIS nicht gefunden bzw. nicht gelesen.
* Erläuterungen zu BGBl. I Nr. 18/2024.
* Kein Gate, kein Vollbau, keine Linkprüfung.

## Paketplan

Paket 5: §§ 118 bis 159g. Paket 6: §§ 160 bis 298.

## Endkontrolle

Alle neuen Funktionen gegen den Normtext der §§ 87 bis 117b gelesen, dazu die mitbenutzten Funktionen des ASVG zu §§ 183, 204, 209 und 215. Berichtigt:

* Kinderweg (§ 90 Abs 2 Z 9): Geschützt ist nur ein Weg „zur oder von der Dienststätte“ mit diesem Zweck. Eingabe, Frage und Befund sagten das nicht.
* `Dienstunfall.beurteilung`: Bei Telearbeit im weiteren Sinn führt eine nicht geringfügige private Unterbrechung jetzt wie sonst zu `offen`.
* `UvBemessung.wesentlich`: Beschreibung an die Funktion angeglichen (mehr als drei Monate in allen drei Fällen, OGH RS0084203).
* Die laufenden Nummern der früheren Anlage 1 ASVG am Text der Fassung `NOR40146969` bestätigt; die Fassung steht jetzt in `stand/`.
* `Dienstunfall.Unfall`: alle Merkmale sind jetzt Pflichtfelder (vorher stille Voreinstellung `false`); Beispiele gehen ausdrücklich von `musterUnfall` aus.

Mutation von `beurteilung`: 24 gültige Mutanten, alle getötet. Nicht nachgelesen: die Rechtssätze und die Materialien.

## Gate

Volles Gate am 1. Jänner 2027 auf `63743a0b6`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
