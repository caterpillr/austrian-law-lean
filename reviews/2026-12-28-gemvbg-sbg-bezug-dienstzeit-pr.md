# Zweites semantisches Review vom 28. Dezember 2026: Gem-VBG Salzburg, Bezug, Dienstzeit, Vorrückung, Nebengebühren, Mandat

Inoffiziell, keine Rechtsauskunft. Reviewer: ein KI-Modell, unabhängig vom Autor, nach `.agents/skills/semantische-pruefung/SKILL.md`. Umfang:
`SbgGVBG/{Vorrueckung,Bezug,Ruhezeit,Nebengebuehren,Mandat}.lean`, `Fragen/GemeindedienstSbgBezug.lean` und die neue Zeile in `site/befunde.md`.
Normtext aus den gespeicherten RIS-Seiten, kein Build; die Ergebnisse sind aus den Definitionen abgeleitet. Die Funde des ersten Reviews werden nicht
wiederholt. Pfade ohne Vorsatz liegen unter `AustrianLawLean/`.

**Funde: Klasse 1: 1, Klasse 2: 3, Klasse 3: 3, Klasse 4: 7.**

## Klasse 1: falsches Ergebnis

**1.1 Dienststellenbereitschaft und Journaldienst sind Dienstzeit.** `SbgGVBG/Ruhezeit.lean`, Z. 40 und Z. 160 bis 165 (`zaehltAlsDienstzeit`).
Das Modul liest nur § 36. § 28 Abs 1 Z 1, im selben Abschnitt, sagt: „Im Sinn dieses Abschnittes gilt als: Dienstzeit: die Zeit a) der im Dienstplan
vorgeschriebenen Dienststunden […], b) einer Dienststellenbereitschaft, c) eines Journaldienstes, d) einer Mehrdienstleistung“.
Gegenbeispiel: `zaehltAlsDienstzeit ⟨2027, 1, 1⟩ .dienststelle = none`; nach § 28 ist die Antwort ja. Die Lesart „sagt § 36 nicht“ führt in die Irre.
Vorschlag: `.dienststelle => some true` (umfasst nach § 36 Abs 1 auch den Journaldienst), Wohnungsbereitschaft bleibt `none`. Die §§ 28 bis 30 gelten
in dieser Fassung frühestens seit 1. Jänner 2012 (§ 130 Abs 4 Z 2), also für diesen Zweig davor `none`. § 28 im Kopf zitieren, Lesart, Docstring,
Beispiel und Stand-Eintrag nachziehen.

## Klasse 2: Widerspruch oder still entschieden

**2.1 Ohne Klage „nicht eingetreten“, auch wenn die Frist noch läuft.** `SbgGVBG/Bezug.lean`, Z. 166 bis 170 (`unterbrechungGilt`).
§ 87 Abs 5: „Bringt die oder der Vertragsbedienstete innerhalb von drei Monaten […] keine Klage ein, gilt die Unterbrechung als nicht eingetreten.“
Gegenbeispiel: Anspruch geltend gemacht am 1. September 2026, noch keine Entscheidung. `unterbrechungGilt ⟨2026, 9, 1⟩ none none = some .nein`. Heute,
am 28. Dezember 2026, laufen aber noch nicht einmal die zwölf Monate; geklagt werden kann bis 1. Dezember 2027. Die Funktion setzt still voraus, dass
die Frist abgelaufen ist. Vorschlag: Stichtag als Eingabe (ohne Klage `.ja` oder `.offen`, solange die drei Monate laufen) oder `klage = none` als
„nicht fristgerecht und auch nicht mehr möglich“ ausdrücklich in Docstring und Eingabe fordern.

**2.2 „Anspruch? Offen“ gegen „kein Anspruch“.** `Fragen/GemeindedienstSbgBezug.lean`, Z. 55 bis 59 (`frage_jubilaeum`);
`SbgGVBG/Nebengebuehren.lean`, Z. 220 und der Befund „Auf die Jubiläumszuwendung besteht kein Anspruch“.
§ 104 Abs 1: „kann … eine Jubiläumszuwendung gewährt werden.“ Die Frage „Haben Sie einen Anspruch?“ wird mit „Offen“ beantwortet, der Befund desselben
Pakets sagt Nein. Offen ist die Gewährung, nicht der Anspruch. Vorschlag: Frage „Bekommen Sie die Zuwendung sicher?“, Antwort „Nein, sicher ist das
nicht. Die Gemeinde kann sie gewähren.“; im Docstring von `gewaehrung` „Wird sie gewährt?“ statt „Gibt es einen Anspruch?“.

**2.3 Kommentar widerspricht dem Ergebnis.** `SbgGVBG/Mandat.lean`, Z. 93 bis 95 (Beispiel zu `ausserDienstAb`).
Der Kommentar sagt: „die zwei Monate enden am letzten Tag des zweiten Monats, die Wirkung beginnt am nächsten Ersten.“ Bei Angelobung am 1. Jänner 2027
wäre das der 28. Februar und dann der 1. März; das Beispiel rechnet den 1. April (Ende am 1. März). § 58 Abs 3: „dem auf den Ablauf von zwei Monaten
folgenden Monatsersten, beginnend vom Tag der Angelobung“. Vorschlag: Kommentar auf die gerechnete Zählung (Ende am 1. März, wie § 902 ABGB, als
Lesart genannt) berichtigen.

## Klasse 3: fehlende Voraussetzungen, überzogen

**3.1 Zeiten vor dem Ende der Schulpflicht.** `SbgGVBG/Vorrueckung.lean`, Z. 25 (Zitat im Kopf) und Z. 206 (`dienstverwandtHundertstel`).
§ 76 Abs 3 verlangt eine „während dieser Zeit nach der Vollendung der allgemeinen Schulpflicht zeitlich überwiegend ausgeübte Tätigkeit“ und einen
erwarteten höheren Arbeitserfolg oder Nutzen. Die erste Bedingung steht weder im Kopf noch im Docstring noch als Eingabe.
Gegenbeispiel: `dienstverwandtHundertstel ⟨2027, 1, 1⟩ .schule 48 = some 2640`, auch wenn die vier Jahre in die Schulpflicht fallen; richtig wären 0.
Vorschlag: im Docstring als Annahme an die Eingabe (nur Monate nach der Schulpflicht, als dienstverwandt festgestellt) und das Zitat vervollständigen.

**3.2 „zählt“ aus zwei bloß notwendigen Bedingungen.** `SbgGVBG/Vorrueckung.lean`, Z. 268 (`vordienstzeitZaehlt`).
§ 76 Abs 5 nennt nur Ausschlüsse (verspätete Mitteilung, verspäteter Nachweis). `some .ja` heißt „zählt“, obwohl die Zeit nach Abs 2, 3 oder 3a
erst anrechenbar sein muss. Gegenbeispiel: Eine Urlaubsreise, rechtzeitig mitgeteilt und belegt, ergibt `some .ja`.
Vorschlag: in `vordienstzeitFristenGewahrt` umbenennen oder die Anrechenbarkeit als `Wertung` mit `und` verknüpfen.

**3.3 Sonn- und Feiertage in der Überstundenvergütung.** `SbgGVBG/Nebengebuehren.lean`, Z. 146 (`verguetung`) und `zuschlag`.
§ 94 Abs 1: Für Sonn- und Feiertage gebührt „an Stelle der Überstundenvergütung nach § 92 eine Sonn- und Feiertagsvergütung“. Beide Funktionen nehmen
den Tag der Leistung, schließen ihn aber weder aus noch nennen sie die Annahme (der Docstring nennt nur §§ 95, 96).
Gegenbeispiel: Sonntag, 3. Jänner 2027: `verguetung ⟨2027, 1, 3⟩ .ueberstunde false false .geld 173200 40 = some 1500`, nach § 94 (100 %) sind es
2 000 Cent; `zuschlag ⟨2027, 1, 3⟩ .mehrstunde false = some 25` statt 75 (Abs 2a). Vorschlag: „nur an Werktagen“ in beide Docstrings, oder `none` am
Sonn- und Feiertag.

## Klasse 4: Prosa und kleinere Unschärfen

* **4.1 Fragen ohne Land.** `Fragen/GemeindedienstSbgBezug.lean`: Außer der ersten Frage nennt keine „Salzburg“ (Z. 27, 32, 37, 42, 49, 53, 57, 62);
  in der Suche stehen Fragen einzeln. Vorschlag: „bei einer Salzburger Gemeinde“ in jede Frage.
* **4.2 Fehlende Annahmen in Antworten** (dieselbe Datei): Vorrückung ohne Hemmung nach § 75 Abs 4; Studium nur, wenn es als dienstverwandt zählt und
  rechtzeitig mitgeteilt wurde; Mehrstunde um 23 Uhr an einem Werktag (am Sonntag § 94); bei der Rufbereitschaft ergänzen, dass ein tatsächlicher
  Einsatz nicht gemeint ist.
* **4.3 `site/befunde.md`, Zeile zum Nachtzuschlag.** Es fehlen „Teilzeit“, „nicht die Stadt Salzburg“ und beim Sonntag „bis zur achten Stunde“ (ab der
  neunten 150 % statt 50 %). Vorschlag: „Wer bei einer Salzburger Gemeinde (nicht Stadt Salzburg) Teilzeit arbeitet, bekommt seit dem 16. Juli 2026
  für eine Mehrstunde zwischen 22 und 6 Uhr 75 % statt 25 % Zuschlag, am Sonntag bis zur achten Stunde ebenfalls 75 % statt 25 %.“
* **4.4 Verweis ins Leere.** `SbgGVBG/Ruhezeit.lean`, „Nicht modelliert“: „§ 31 und § 32 (`SbgGVBG.Teilzeit`)“. Dieses Modul behandelt §§ 24, 27a,
  37a und 53; §§ 31 und 32 sind in keinem Salzburger Modul. Klammer streichen.
* **4.5 Wochenruhe nur nach der Länge.** `SbgGVBG/Ruhezeit.lean`, `wochenruheGenuegt`: § 33 Abs 2 Satz 2 („schließt grundsätzlich den Sonntag ein“,
  sonst einen anderen Wochentag) ist weder geprüft noch als nicht modelliert genannt.
* **4.6 Verwendungsabgeltung und Überstunden.** `SbgGVBG/Nebengebuehren.lean`, `abgegolten70`: Nach § 71 Abs 2 gilt § 70 Abs 4 auch für die
  Verwendungsabgeltung. „die Verwendungsabgeltung“ unter „Nicht modelliert“ sagt nicht, dass `verguetung` dann zu viel rechnen kann. Ein Halbsatz
  im Docstring genügt.
* **4.7 Monatsentgelt bei der Jubiläumszuwendung.** `SbgGVBG/Nebengebuehren.lean`, `betragCent`: Nach § 61 Abs 1 werden die Zulagen (außer
  Verwendungsabgeltung und Kinderzulage) bei Ansprüchen nach dem Monatsentgelt zugezählt, soweit nichts anderes bestimmt ist. Die Eingabe sollte das
  nennen.

## Prüfung der Erledigung des ersten Reviews und der späteren Änderungen

* Die Einträge der Tabelle „Erledigung“ finden sich so im Code. Offen bleibt nur, was oben unter 4.6 steht (Nachbarfall zu 1.1 von damals).
* Dokumentnummern und Inkrafttreten der §§ 33 bis 36 und 84 bis 87 in `Ruhezeit` und `Bezug` stimmen mit den gespeicherten RIS-Seiten überein; die
  Stichtage (2012 für § 35, 2002 für §§ 36 und 84 bis 87) sind richtig gesetzt. Für den neuen Zweig aus 1.1 braucht es zusätzlich § 28.
* Die übrigen Antworten der Fragen stimmen mit dem eigenen Ergebnis aus dem Text überein (mit den Annahmen aus 4.2).

## Erledigung

| Fund | Was geschah |
|---|---|
| 1.1 Dienststellenbereitschaft, Journaldienst | `zaehltAlsDienstzeit` gibt seit 2012 `some true`, davor `none`; § 28 im Kopf. Die Wohnungsbereitschaft bleibt `none`. |
| 2.1 Frist läuft noch | `unterbrechungGilt` hat die Eingabe `stichtag`; ohne Klage `offen`, solange geklagt werden kann. |
| 2.2 Jubiläum | Frage und Docstring fragen nach der Gewährung. |
| 2.3 Kommentar Mandat | Berichtigt. |
| 3.1 Schulpflicht | Als Annahme an die Eingabe im Docstring. |
| 3.2 Name | `vordienstzeitFristenGewahrt`. |
| 3.3 Sonn- und Feiertage | `zuschlag` und `verguetung` nennen die Annahme Werktag. |
| 4.1, 4.2 Fragen | Salzburg und Annahmen ergänzt. |
| 4.3 Befund | Ergänzt. |
| 4.4, 4.5 Ruhezeit | Verweis gestrichen, § 33 Abs 2 Satz 2 unter ‚Nicht modelliert‘. |
| 4.6, 4.7 Docstrings | Ergänzt. |

§ 28 ist aus der Gesamtfassung zitiert; ein eigener Eintrag in `stand/` fehlt, weil die Dokumentnummer noch nicht erhoben ist.
