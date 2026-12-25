# Semantisches Review vom 25. Dezember 2026: Wiener Wettengesetz, zweite Prüfung vor dem Pull Request

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/WrWettG/Voraussetzungen.lean`, `Erloeschen.lean`, `Betrieb.lean`, `Uebergang.lean`, `AustrianLawLean/Fragen/WettenBewilligung.lean`.

## Prüfumfang

* Zuerst Gesetzestexte, Fragen und Signaturen gelesen und eigene Antworten und Grenztage notiert, dann die Modelle. Das frühere Review erst
  nach den eigenen Funden gelesen; seine Korrekturen nachgeprüft.
* Zusätzlich gelesen: §§ 11, 18(1) bis (4), 22, 26a, 29 bis 30; § 8 und § 17 in der Fassung vom 14. Mai 2016, § 18 in derselben Fassung;
  § 9 VStG. Rechtsprechungsabfrage „WettenG Wr §8“ (VwGH) wiederholt: 0 Treffer; „§11“: 4 Treffer.
* Kein Bau, keine Lean-Gegenproben; die Gegenbeispiele sind aus den Definitionen von Hand gerechnet.
* Die Korrekturen 1.1 bis 1.4, 2.1, 2.3 bis 2.5, 3.1 und 3.2 des früheren Reviews greifen. Zu 2.2 bleibt Fund 1.1.

**Funde: Klasse 1: 1, Klasse 2: 3, Klasse 3: 3, Klasse 4: 6.**

## Klasse 1: Falsches Ergebnis

**1.1 Vor dem 7. Juli 2018 erloschene Bewilligungen leben im Modell auf**
`Erloeschen.lean`, `erloschen`, `Bewilligungsstand`.
§ 8 Abs 1 lit f und g der Stammfassung: Die Bewilligung erlosch auch bei zwei rechtskräftigen Bestrafungen und bei nicht erfolgter Anzeige
eines Wechsels. `Bewilligungsstand` hat dafür kein Feld; `erloschen` antwortet für heutige Stichtage `some false`, obwohl eine 2017 so
erloschene Bewilligung nicht wieder auflebt. Vorschlag: Feld `frueherErloschen : Option Datum` (lit f und g, 14. 5. 2016 bis 6. 7. 2018),
mindestens aber im Docstring und unter „Nicht modelliert“ als Voraussetzung nennen.

## Klasse 2: Irreführend oder überzogen

**2.1 „Kein Bescheid erhalten“ heißt nicht „aufgehoben“**
`Fragen/WettenBewilligung.lean`, `frage_beschlagnahme`; `Betrieb.lean`, `bescheidRechtzeitig`.
§ 23 Abs 4 Satz 2: „Der Bescheid gilt auch dann als erlassen, wenn er gemäß § 19 des Zustellgesetzes wegen Unzustellbarkeit an die Behörde
zurückgestellt worden ist.“ Die Antwort sagt ohne Vorbehalt „Ja“, wenn man bis 8. April keinen Bescheid hat. Satz 2 und 3 stehen weder im
Docstring noch unter „Nicht modelliert“. Vorschlag: die Frage auf „bis 8. April kein Bescheid erlassen“ stellen, den Vorbehalt in die
Antwort und in den Docstring des Parameters `bescheid` aufnehmen (Tag, an dem er als erlassen gilt).

**2.2 Juristische Person ohne eigene Zuverlässigkeit erhält ein festes `ja`**
`Voraussetzungen.lean`, `juristischePerson`.
§ 11 Abs 3 schließt eine „Bewilligungswerberin“ bei Konkurs über ihr Vermögen als nicht zuverlässig aus; § 8 Abs 2 lit a nennt die
„Zuverlässigkeit der Wettunternehmerin“; § 10 Abs 1 Z 8 verlangt Nachweise dazu. Auch eine Gesellschaft ist Bewilligungswerberin. Das
Modell hat dafür keine Eingabe und liefert für eine insolvente GmbH mit passender Geschäftsführung `some .ja`. Die Lesart im Befund stützt
sich nur auf § 4 Abs 2. Vorschlag: Parameter `gesellschaftZuverlaessig : Wertung` (`Wertung.und`), Befund anpassen.

**2.3 Verantwortlicher Beauftragter „wirksam“ ohne § 9 Abs 4 VStG**
`Betrieb.lean`, `beauftragteWirksam`.
§ 24 Abs 5 ist eine zusätzliche Bedingung. § 9 Abs 4 VStG verlangt weiter Hauptwohnsitz im Inland (Ausnahme EWR), Verfolgbarkeit,
nachweisliche Zustimmung und zugewiesene Anordnungsbefugnis für einen klar abgegrenzten Bereich. `some .ja` liest sich als wirksame
Bestellung. Vorschlag: Docstring und Name auf „§ 24 Abs 5 steht nicht entgegen“ (wie `vermittlungsbedingung`) und § 9 VStG unter „Nicht
modelliert“, oder Parameter `vstgErfuellt : Wertung`.

## Klasse 3: Unvollständig

**3.1 Äußere Bezeichnung ohne Sichtbarkeit und Dauerhaftigkeit**
`Betrieb.lean`, `bezeichnungGenuegt`.
§ 17 Abs 1 „deutlich und dauerhaft“, Abs 2 „in gut sichtbarer Schrift“, Abs 3 „jederzeit deutlich und gut lesbar“. Keines ist Eingabe oder
genannt; ein kaum lesbares, abnehmbares Schild mit Name und Gegenstand ergibt `some true`. Vorschlag: Parameter `gutSichtbarDauerhaft :
Wertung`, Ergebnis dreiwertig.

**3.2 Antrag bei Wettterminals „vollständig“ ohne Nachweis der Verfügungsberechtigung**
`Voraussetzungen.lean`, `antragVollstaendig`.
§ 10 Abs 2 Satz 1 verlangt die zur Beurteilung des § 5 Abs 2 erforderlichen Unterlagen, also auch zur Verfügungsberechtigung (lit a); das
Gutachten ist nur „insbesondere“ genannt. Ebenso bleibt § 11 Abs 4 (Nachweise nicht älter als zwei Monate, Z 8) unerwähnt.
Vorschlag: Eingabe `terminalUnterlagen`, § 11 Abs 4 modellieren oder unter „Nicht modelliert“ nennen.

**3.3 „Welche Fassung: Eingabe“ gibt es nicht**
`Uebergang.lean`, „Nicht modelliert“, `Altberechtigung`, Zitat zu § 27 Abs 1.
`Altberechtigung` hat kein Feld zur Fassung. § 27 Abs 1 nennt nur Berechtigungen nach den Fassungen LGBl. Nr. 5/1997, 24/2001 und 26/2015;
das Zitat im Kopf kürzt gerade diese Aufzählung weg. Vorschlag: Zitat vollständig, Satz auf „Annahme: die Berechtigung wurde nach einer der
drei genannten Fassungen erteilt“ ändern.

## Klasse 4: Kleinere Punkte

* `Erloeschen.lean`, `entscheidungBis`: 31. 12. 2025 ergibt den 28. 2. 2026, einen Samstag. An der Frist hängt eine Handlung der Behörde;
  `bescheidRechtzeitig` lässt dort die Verschiebung offen, hier steht ein fester Tag. Vorschlag: `Fristende.Ende` oder das im Docstring sagen.
* `Erloeschen.lean`, `spruch`: `none` steht zugleich für „vor 2019“, „offen“ und „kein Bescheid genannt“. Vorschlag: eigene Ausgänge.
* `frage_beschlagnahme`: Weder Frage noch Antwort nennen Wien oder das Wiener Wettengesetz.
* `Uebergang.lean`, Befund zu `ohne_vorlage_erloschen`: „Ohne fristgerechte Vorlage“ ist weiter als der Satz, der nur das nie vorgelegte
  Wettreglement behandelt (nicht verspätet, nicht Bonitätsnachweis).
* `Voraussetzungen.lean`, `unterlagenErfuellt`: § 6 Abs 6 verlangt „unter das Tabakmonopolgesetz“ fallend, `Spielerschutz.ausnahmeGilt` prüft
  nur § 19 Abs 8; die Ausnahme gilt je Betriebsstätte, `eignungFestgestellt` fasst alle zusammen. Als Annahme nennen.
* `Betrieb.lean`, `aufbewahrungOhneBeginn` (für § 19 Abs 3) und `terminalBetrieb`: Die Trafik-Ausnahme von § 19 Abs 3 fehlt im Docstring;
  `ja` bei `terminalBetrieb` heißt nur „§ 14 Abs 5 steht nicht entgegen“.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1.1 Erlöschen nach der Stammfassung | behoben: Feld `frueherErloschenAm`, Beispiel |
| 2.1 Zustellfiktion | behoben: Frage und Docstring nennen § 23 Abs 4 |
| 2.2 Zuverlässigkeit der Gesellschaft | behoben: Eingabe `gesellschaftZuverlaessig` |
| 2.3 § 9 Abs 4 VStG | behoben: Funktion heißt `beauftragteAbs5` und sagt nur, dass § 24 Abs 5 nicht entgegensteht |
| 3.1 Lesbarkeit der Bezeichnung | behoben: Wertung `deutlichLesbar` |
| 3.2 Unterlagen zum Antrag | behoben: Eingabe `terminalUnterlagen`, § 11 Abs 4 als nicht modelliert genannt |
| 3.3 Fassungen von 1919 | behoben: als Annahme genannt |
| 4a Ende der Zweimonatsfrist | behoben: Kopf sagt, dass das Rücken offen ist |
| 4b `spruch` ohne Ergebnis | nicht geändert: der Docstring nennt die drei Gründe für `none` |
| 4c Wien in der Frage | behoben |
| 4d Befundtitel | behoben |
| 4e, 4f Docstrings | behoben |
