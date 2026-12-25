# Zweites Review: Wiener Baumschutzgesetz, Ersatzpflanzung, Ausgleichsabgabe und Verfahren

Gegenstand: `AustrianLawLean/WrBaumSchG/{Ersatz,Abgabe,Verfahren,Schutz,Bewilligung,Strafen}.lean`,
`AustrianLawLean/Fragen/Baumschutz.lean`, die neue Zeile in `CORRECTIONS.md`, dazu die Stellen, die nach dem ersten
Review (`reviews/2026-12-25-wrbaumschg-ersatz-abgabe.md`) geändert wurden. Stand 25. 12. 2026. Gelesen: geltende und
frühere Fassungen der Paragraphen, Rechtssätze von VwGH und VfGH. Kein Build, keine RIS-Abfrage: Die Gegenbeispiele sind
von Hand nachgerechnet, nicht ausgeführt. Keine Rechtsauskunft.

## Klasse 1: falsches Rechtsergebnis

### 1. Vor dem 15. 1. 2024 erfüllte Pflicht wird für Tage vor dem 15. 1. 2024 `offen`
`AustrianLawLean/WrBaumSchG/Ersatz.lean:281-288` (`standAm`), Korrektur zu Fund 9 des ersten Reviews.

§ 7 Abs 3 in der damals geltenden Fassung: „Die Pflicht zur Ersatzpflanzung gilt erst dann als erfüllt, wenn diese durch
fünf Jahre hindurch keine Anzeichen von Schädigungen aufweist.“ Die zehn Jahre wirken nur bis 15. 1. 2024 zurück
(§ 19 Abs 4).

`schonErfuellt` verlangt `neufassung ≤ heute`. Für einen früheren Stichtag fällt das Ergebnis deshalb auf `offen`:
`standAm ⟨2015,4,1⟩ ⟨2023,6,1⟩ none = some .offen`, richtig ist `erfuellt`. Ebenso mit einem Anzeichen nach Ablauf der
fünf Jahre (`some ⟨2022,1,1⟩`).

Vorschlag: Für `Datum.lt heute neufassung` allein `standMit 5` zurückgeben; erst ab dem 15. 1. 2024 beide Zahlen
vergleichen. Dazu ein Beispiel mit beiden Daten vor 2024.

### 2. Erstattung: Jahresende am Wochenende gilt still als versäumt
`AustrianLawLean/WrBaumSchG/Abgabe.lean:184-193` (`erstattung`), über `Bewilligung.lean:442`
(`erstattungRechtzeitig`, vergleicht nur Jahreszahlen).

§ 9 Abs 5: „Der Anspruch auf Erstattung geht unter, wenn er nicht spätestens bis zum Ablauf des Kalenderjahres geltend
gemacht wird, das auf den Verzicht folgt.“

Verzicht 2027, Fristende 31. 12. 2028, ein Sonntag; der 1. 1. ist Feiertag. Für ein Abgabenverfahren verschiebt § 108
Abs 3 BAO das Ende auf den nächsten Werktag (im Repository etwa in `EStG/Jahresausgleich.lean` genannt; hier nicht neu im
RIS gelesen), also auf Dienstag, den 2. 1. 2029. Das Modell gibt für diesen Tag `untergegangen`.

Vorschlag: Das Fristende mit den Bausteinen aus `Grundlagen.Fristende` bzw. `BAO.Fristen` rechnen, oder zwischen dem
31. 12. und dem nächsten Werktag `offen` liefern, wie bei `kundmachungWirkung`. Beispiel mit 2028/2029.

## Klasse 2: Widerspruch oder zu weit

### 3. Pflichtenübergang nur bei Eigentumsübergang
`AustrianLawLean/WrBaumSchG/Verfahren.lean:176-183` (`pflichtGehtUeber`, Parameter `eigentumsuebergang`).

VwGH 2000/10/0009, X05, stellt auf den Übergang des Grundstücks ‚in die Verfügungsmacht eines Anderen‘ ab, nicht auf das
Eigentum. `pflichtGehtUeber true false = false` sagt für einen neuen Bestandnehmer „nein“. Der Docstring spricht selbst
vom neuen Verfügungsberechtigten.

Vorschlag: Parameter in `verfuegungsuebergang` umbenennen und Docstring („mit dem Grundstück“) angleichen.

## Klasse 3: fehlende Prüfung

### 4. Kundmachung für eine Anpassung zum 1. 1. 2025, die es nicht geben kann
`AustrianLawLean/WrBaumSchG/Abgabe.lean:217, 221-227` (`kundmachungWirkung`).

§ 9 Abs 3a: „erstmalig seit 1. Jänner 2025 und in weiterer Folge seit der letzten Änderung der Abgabe zum Stichtag
30. Juni eines Jahres“. Abs 3b: „Die Anpassung tritt mit Beginn des der Indexanpassung nachfolgenden 1. Jänner in Kraft.“
Der erste Stichtag ist der 30. 6. 2025, die erste mögliche Anpassung der 1. 1. 2026.

`kundmachungWirkung 2025 ⟨2025,3,1⟩ = .wirktAbErstemJaenner`. Vorschlag: Grenze `jahr < 2026`, Docstrings angleichen
(„Abs 3a bis 3c gab es noch nicht“ stimmt dann auch nicht mehr als Begründung), Grenzbeispiel 2025/2026.

## Klasse 4: Text

5. `Bewilligung.lean:136-137`: ‚Nicht modelliert‘ nennt noch die Rückwirkung nach Abs 3c und die Fristverschiebung bei
   Samstag, Sonntag und Feiertag. Abs 3c steht jetzt in `Abgabe.kundmachungWirkung`. Vorschlag: auf das Modul verweisen
   und bei der Verschiebung sagen, für welche Funktionen dieses Moduls sie fehlt.
6. Sätze, die nur eine Definition entfalten, stehen als Befund oder in der Modultabelle: `ohne_feststellung_keine_abgabe`
   (`Abgabe.lean:75, 138`), `blosser_nachbar_nie_partei` (`Verfahren.lean:75, 165`), `dritter_wissen_offen` und
   `vorrang_grundflaeche` (`Ersatz.lean:89, 163, 332`), auch `ausmass_begrenzt` (`Verfahren.lean:123`, Eigenschaft von
   `min`). § 14 Abs 1, § 9 Abs 1: Die Regel steckt jeweils in der Definition. Vorschlag: im Docstring als ausgewiesen
   kennzeichnen, in der Modultabelle andere Sätze nennen.
7. `Verfahren.lean:71`: ‚Die alte Obstbaumausnahme ist weiter gefasst‘ behauptet mehr als der Satz, der für Vogelkirsche
   und `andere` nur `offen` liefert. Vorschlag: ‚anders gefasst; ob weiter, ist offen‘.
8. `Verfahren.lean:73-74`: ‚Bei Eingriffen und Entfernungen … läuft sie erst mit der Behebung oder Ersatzpflanzung‘. Bei
   Entfernungen gilt das im Modell nur, wenn eine Ersatzpflanzung erforderlich ist, sonst `offen`. Zusatz ergänzen.
9. `Ersatz.lean:370`: `nichtGeregelt` heißt ‚Vor dem 15. 1. 2024 im Gesetz nicht geregelt‘. Gemeint ist nur § 14 Abs 3.
   Für invasive Arten war damals eine Bewilligung nötig (`pflanzenschutzVerfahren = .nichtAusgenommen`); ohne sie galt
   § 14 Abs 1. Docstring entsprechend einschränken.
10. `Verfahren.lean:209`: Die Vorfassung des § 4 Abs 3 nennt das „Kulturpflanzenschutzgesetz, LGBl. für Wien Nr. 21/1949“.
    Dass darunter bis Anfang 2024 auch Maßnahmen nach dem Wiener Pflanzenschutzgesetz aus 2021 fielen
    (`.pflanzenschutz` gibt `ohneAnzeige`), ist eine Lesart und nicht als solche gekennzeichnet.

## Ohne Beanstandung geprüft

* Fragen: alle neuen tragen **Frage:** und **Antwort:** und beginnen mit Ja, Nein oder Offen.
* Beträge und Tage (1.090, 5.000, 5.230 Euro; 14./15. 1. 2024; 31. 12. 2026), Strafrahmen alt und neu, 15./16. 4. 2024,
  Ersatzbaum 8 bis 15 und 16 bis 18 cm, 300 m, Bezirk erst seit 2024, § 15 mit Wochenende, § 9 Abs 3c mit 1. Mai.
* Die Änderungen zu den Funden 1 bis 8 und 10 des ersten Reviews halten am Wortlaut (zu Fund 9 siehe oben Nr. 1).

## Erledigung

| Nr. | Ergebnis |
|---|---|
| 1 | Behoben: Vor dem 15. 1. 2024 rechnet `standAm` mit fünf Jahren (`stichtag_vor_neufassung`). |
| 2 | Behoben: Zwischen dem 31. 12. an einem freien Tag und dem nächsten Werktag ist `erstattung` `offen` (`erstattung_wochenende`); § 108 Abs 3 BAO als nicht gelesene Lesart genannt. |
| 3 | Behoben: Parameter heißt `verfuegungsuebergang`, Docstring auf die Verfügungsmacht umgestellt. |
| 4 | Behoben: `kundmachungWirkung` ist erst ab 2026 belegt, Grenzbeispiel 2025/2026. |
| 5 | Behoben. |
| 6 | Behoben: als ausgewiesen gekennzeichnet, in der Modultabelle andere Sätze. |
| 7, 8 | Behoben im Modulkopf. |
| 9 | Behoben im Docstring. |
| 10 | Behoben: als Lesart genannt. |

Die Module und die Fragen bauen mit `--wfail`.
