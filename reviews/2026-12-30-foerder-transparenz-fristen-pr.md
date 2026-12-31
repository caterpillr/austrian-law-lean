# Review: Fördertransparenz, Fristen (NÖ FTG 2025, Wiener FTG), Prüfung vor dem PR, 30. Dezember 2026

Geprüft: `Foerdertransparenz/Fristen.lean`, `NOeFTG/Fristen.lean`, `WrFTG/Fristen.lean`, `Fragen/FoerdertransparenzFristen.lean`
(alle unter `AustrianLawLean/`) gegen die gespeicherten RIS-Texte (Gesamtfassung am 30. 12. 2026), zuerst ohne Blick auf die Antworten.
Kein Netz. Die Gegenbeispiele sind mit `lake env lean` nachgerechnet. Die Zitate in „…“ stehen wörtlich im jeweiligen Gesetzestext
(Ausnahme siehe 4). Code wurde nicht geändert.

## 1.1 Jahresfristen enden einen Tag zu früh (Klasse 1)

`Foerdertransparenz/Fristen.lean`, Abschnitt `## Annahmen` („Zeitraum in Jahren“), `loeschpflichtFaellig`, `hoechstfristUeberschritten`,
`aufbewahrungPflicht`, `hoechstdauerEingehalten`; damit `NOeFTG.Fristen.loeschungNachAbwicklung`, `hoechstfristDaten`,
`protokollAufbewahrung`, `loeschungVeroeffentlichung`, `WrFTG.Fristen.hoechstfristDaten`, `veroeffentlichungHoechstdauer`; Fragen
`frage_noe_loeschung_sieben_jahre` und `frage_wien_veroeffentlichung_hoechstdauer`.

Der Kopf sagt, ein Zeitraum von n Jahren ende mit dem Tag **vor** dem Jahrestag, „§ 32 Abs 2 AVG sinngemäß“. § 32 Abs 2 AVG sagt das
Gegenteil (zitiert in `AVG/Fristen.lean`): Die Frist endet „mit dem Ablauf desjenigen Tages …, der durch seine Benennung oder Zahl dem
Tag entspricht, an dem die Frist begonnen hat“. Der Jahrestag gehört also noch zur Frist, so wie es auch andere Module rechnen. Die
Berufung auf die Vorschrift ist falsch, und am Jahrestag stehen sichere Antworten in der Gegenrichtung:

* `protokollAufbewahrung ⟨2026,6,1⟩ ⟨2029,6,1⟩ .nein = .nein`: keine Aufbewahrungspflicht, obwohl die drei Jahre noch laufen.
* `veroeffentlichungHoechstdauer ⟨2026,6,1⟩ ⟨2036,6,1⟩ = .nein`: die Frage antwortet „Nein“, die zehn Jahre laufen erst mit Ablauf
  dieses Tages ab.
* `loeschungVeroeffentlichung ⟨2026,6,1⟩ ⟨2029,6,1⟩ = .ja` („nach Ablauf von drei Jahren“): der Ablauf ist erst am 2. 6. 2029 erreicht.
* `hoechstfristDaten … = .ja` („überschritten“) am Jahrestag, an dem noch rechtzeitig gelöscht werden kann.
* Die Frage zu § 17 Abs 2 nennt den 1. 6. 2033 als fällig. Auch das ist am Wortlaut („sieben Jahre nach der Beendigung“) nicht sicher.

Das frühere Review (1.4) hat zwei dieser Fälle gemeldet. Die Ablehnung stützt sich allein auf die Annahme im Kopf, und diese beruft sich
zu Unrecht auf § 32 Abs 2 AVG. Behebung: Jahrestag zur Frist zählen (Löschung und Überschreitung erst ab dem Folgetag, Aufbewahrung und
Höchstdauer einschließlich Jahrestag) oder den Jahrestag `offen` lassen; Kopf, Beispiele und beide Fragen anpassen.

## 1.2 Jahresfristen am freien Tag bleiben still unverschoben (Klasse 1)

Dieselben Funktionen. Der gemeinsame Kopf („Verschiebung offen“) und der Kopf der Fragen („Verschiebung an freien Tagen offen“) sagen
die offene Verschiebung allgemein zu. Gerechnet wird sie nur bei den 14 Tagen und beim 1. März. Der 5. 6. 2033 ist ein Sonntag, trotzdem
gibt `loeschungNachAbwicklung ⟨2026,6,5⟩ …` nach dem rechnerischen Tag ohne Vorbehalt `ja`. Nach AGENTS.md wird eine Höchstfrist, an der
eine Handlung hängt, weder still verschoben noch still unverschoben gelassen. Vorschlag: auch hier `Ende.aus` verwenden, oder die
Nichtverschiebung als Lesart mit Gegenlesart ausweisen und die Zusage in beiden Köpfen einschränken.

## 1.3 NÖ: Rechtzeitigkeit ohne Kategorie und Ausnahme, „verspätet“ ohne Pflicht (Klasse 1)

`NOeFTG/Fristen.lean`, `mitteilungRechtzeitigNOe`.

`mitteilungRechtzeitigNOe ⟨2026,4,1⟩ ⟨2026,5,1⟩ .ja = .nein`, obwohl für Rechtsträger nach § 4 Abs 5 Z 3 die Pflicht erst am
28. 8. 2026 beginnt (`leistungsmitteilungPflicht .rechnungshofRechtstraeger ⟨2026,4,1⟩ .nein = .nein`). Ebenso gibt es „verspätet“ für
eine Entschädigung. Behebung: Kategorie und `ausgenommen` als Parameter wie in `leistungsmitteilungPflicht`, oder im Docstring als
Voraussetzung nennen, dass die Pflicht besteht. `mitteilungRechtzeitigWien` setzt Kontrolle und fehlende Ausnahme ebenso still voraus.

## 2.1 Wien: 19. November 2025 wird weiter § 19 Abs 1 zugeschrieben (Klasse 2)

`WrFTG/Fristen.lean`, Docstring von `inKrafttreten` („der Tag nach der Kundmachung (§ 19 Abs 1)“);
`frage_wien_meldung_vor_inkrafttreten` („§ 15 Abs 1 und § 19 Abs 1 Wiener FTG“).

§ 19 Abs 1 regelt das Inkrafttreten „dieses Gesetzes“, also des Stammgesetzes LGBl. Nr. 35/2021, nicht das der Novelle LGBl.
Nr. 53/2025. Der 19. 11. 2025 ist als Inkrafttretensdatum der Dokumentfassung im RIS belegt, nicht durch § 19 Abs 1. Der Befund des
früheren Reviews (1.1, 2.1) ist an diesen zwei Stellen nicht nachgezogen.

## 2.2 Fragen zur Meldung sagen mehr als der Satz (Klasse 2)

`frage_noe_meldefrist_ende`: Die Antwort „Ja, spätestens an diesem Tag“ behauptet eine Pflicht. Der Satz rechnet nur
`mitteilungEnde`. Die Frage nennt nur „keine Entschädigung“; die zweite Ausnahme des § 12 Abs 1 (Daten, die nach § 23 Abs 1 Z 3
TDBG 2012 übermittelt werden) fehlt, auch in `frage_noe_meldung_vor_inkrafttreten` („Das gilt, wenn die Förderung keine Entschädigung
ist“). Vorschlag: beide Ausnahmen nennen.

## 2.3 Gemeinsamer Kopf nennt Eingaben, die es dort nicht gibt (Klasse 2)

`Foerdertransparenz/Fristen.lean`, `## Nicht modelliert`: Die Ausnahmen seien „je eine Eingabe, die der Aufrufer festlegt
(`ausgenommen`, `kontrolle`)“. Keine Funktion dieses Moduls hat diese Parameter; `mitteilungRechtzeitig` und die darauf gebauten
Funktionen der Gesetzesmodule auch nicht.

## 3.1 Nicht ausgewiesene Voraussetzungen (Klasse 3)

* `WrFTG.Fristen.richtlinienPflicht`: `ja` ohne die Ausnahme des § 4 Abs 4 (Förderungen, die durch Gesetz oder Verordnung bereits
  hinreichend determiniert sind). Der Kopf führt § 4 Abs 1 bis 4 nur pauschal als nicht modelliert; Eingabe oder Annahme ergänzen.
* `leistungsmitteilungPflicht` (NÖ) und `mitteilungPflicht` (Wien) setzen eine Förderung nach § 4 bzw. § 7 voraus. Die Ausschlüsse des
  § 4 Abs 6 NÖ und des § 7 Abs 6 Wien (etwa Sachleistungen, Sozialversicherungsleistungen) sind nicht als Annahme genannt.
* `loeschungVeroeffentlichung`: § 18 Abs 5 nennt keinen Fristbeginn. „Drei Jahre nach der Veröffentlichung“ ist eine Annahme, anders als
  bei Abs 2 und 3 ist sie nicht als solche bezeichnet.
* `mitteilungRechtzeitig`: Eine Meldung vor dem Ereignis ergibt `ja` bzw. `offen`, ohne Hinweis.

## 3.2 § 20 Abs 2 NÖ: `nein` vor dem Pflichtbeginn (Klasse 3)

`zeitlichePflicht` gibt für eine Zahlung vor dem 28. 2. 2026 `nein`. „sind ab 28. Februar 2026 … zu erfüllen“ sagt, ab wann erfüllt
werden muss, nicht ausdrücklich, dass frühere Leistungen nie zu melden sind. Als Lesart ausweisen oder `offen`.

## 3.3 § 18 Abs 2 NÖ: Bezug „nach Abs. 3“ nicht genannt (Klasse 3)

Der Wortlaut verpflichtet, „personenbezogene Daten nach Abs. 3“ zu löschen, also die automationsunterstützt verarbeiteten; die
Kategorien für den Förderbericht stehen in Abs 1. Ob der Verweis ein Fehler im Gesetzestext ist, ist offen. Kopf oder Docstring von
`hoechstfristDaten` sollte sagen, welche Daten gemeint sind.

## 4 Wortlaut und Form (Klasse 4)

* `WrFTG/Fristen.lean`, `## Annahmen`: „nach … Jahren“ steht in Normzitatzeichen, ist aber kein Zitat; ‚…‘ verwenden.
* `NOeFTG/Fristen.lean`, `## Annahmen`: „endenden“.
* Die drei Module enthalten nur Beispiele, keinen benannten Satz über die Definitionen; die Sätze in `Fragen/` rechnen Einzelwerte aus.
  Das wird nirgends als Befund ausgegeben.

## Frühere Befunde

Nachgesehen im Code: 1.1 (`offen` vor dem 19. 11. 2025), 1.2, 1.3, 1.5, 2.2 bis 2.5, 3.1 (Eingaben) und 3.2 sind umgesetzt. 1.6 ist für
das Inkrafttreten und `vollstaendigkeitNOe` umgesetzt, nicht für die Kategorie (oben 1.3). 2.1 ist im Kopf umgesetzt, nicht im Docstring
und in der Frage (oben 2.1). 1.4 ist nicht geändert (oben 1.1). Die Abschnitte `## Rechtsprechung` sind inzwischen vorhanden; die dort
genannte Wortsuche ist hier nicht nachgeprüft.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| 1.1, 1.2 | Neu `jahresEnde`: vom Jahrestag bis zum nächsten Werktag `offen`, in allen vier Jahresfunktionen; Kopf, Beispiele und Fragen angepasst. Die Berufung, die Frist ende vor dem Jahrestag, ist gestrichen. |
| 1.3 | `mitteilungRechtzeitigNOe` und `mitteilungRechtzeitigWien` nehmen Kategorie bzw. Kontrolle und Ausnahme; ohne Pflicht `none`. |
| 2.1 | Docstring von `inKrafttreten` und Frage ohne § 19 Abs 1. |
| 2.2 | Beide Ausnahmen in den Fragen; die Frage zur Meldefrist beweist nun auch die Pflicht. |
| 2.3 | Gemeinsamer Kopf berichtigt. |
| 3.1 bis 3.3 | Als Annahmen bzw. Lesart in den Köpfen genannt. |
| 4 | Berichtigt. |
