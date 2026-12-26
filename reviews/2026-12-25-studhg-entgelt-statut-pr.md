# Zweites Review: StudHG Entgelt, Kaution, Heimstatut, Schlichtung (25. 12. 2026)

Geprüft: `AustrianLawLean/StudHG/Entgelt.lean`, `Statut.lean`, `Schlichtung.lean`, `AustrianLawLean/Fragen/StudentenheimEntgelt.lean`
und die Kopfänderungen. Vorgehen: zuerst Gesetzestext, Fragen und Signaturen gelesen und eigene Antworten notiert, dann die Modelle,
zuletzt das frühere Review. Quellen: RIS-Texte der §§ 5, 8 bis 15, 18, 20, § 21 (`NOR40212092`), frühere Fassungen, § 16b MRG.
Die Rechtsprechungsabfrage `judikatur "StudHG" --gericht Justiz` wiederholt: 1 Treffer (RS0133964, § 12), bestätigt.
`tools/stellen.py --streng` greift nicht (keine Stellen-Tags in den drei Modulen). Kein voller Build.

## Ergebnis

Keine verdrehte Ungleichung und keine falsche Rechtsfolge. Stichtag 31. 8./1. 9. 2019 (§ 21 Abs 4 ohne Übergangsregel für die
Novelle 2019), Kautionsbeträge, 30./31. 5. 2027 und 1. 9. 2028 stimmen mit der eigenen Rechnung. Ein Fund der Klasse 2, vier der
Klasse 3, sechs der Klasse 4.

## Klasse 2

### 2.1 `Schlichtung.gehemmtesEnde`: Der Docstring verspricht `none` bei unmöglichen Daten, der Code prüft keine
Nachgerechnet: Einleitung `⟨2027, 2, 31⟩` (Frist bis 30. 4. 2027, Bestätigung 31. 3.) ergibt `some (28. 5., 31. 5. 2027)`, Fristende
`⟨2027, 2, 31⟩` und Beginn `⟨2024, 13, 45⟩` ergeben ebenfalls ein Ergebnis. `gehemmtesEndeAm` erbt das.
Vorschlag: `beginn.gueltig && ende.gueltig && einleitung.gueltig && bestaetigung.gueltig` (`Grundlagen.Datum.gueltig`) in die
Bedingung aufnehmen und einen Satz mit dem 31. Februar ergänzen.

## Klasse 3

### 3.1 § 20 fehlt bei den Funktionen zu §§ 9 bis 11
§ 20 stellt für kirchliche Betreiber auch §§ 9, 10 und 11 unter die Maßgabe, nicht in Art 15 StGG und das Konkordat einzugreifen.
`verwendungNachParagraph9`, `vorzuziehen`, `ruhenDerHauptpflichten` und `platzPflicht` antworten fest, ohne das zu nennen
(`Schlichtung.giltUneingeschraenkt` steht unverbunden daneben).
Vorschlag: in „Lesarten“ von `Entgelt.lean` und `Statut.lean` als Annahme nennen: kein Eingriff nach § 20
(`Schlichtung.giltUneingeschraenkt`).

### 3.2 `Entgelt.erhoehungVereinbar`: `true` folgt nur aus den Grenzen des § 13 Abs 3 Satz 2
„darf nur … vereinbart werden“ ist eine notwendige Bedingung. Der Docstring („Wirkt eine Erhöhung …“) und die Antwort
`frage_erhoehung_gebuehr` („um 4 € schon“) sagen mehr: In gemeinnützigen Heimen gilt daneben § 13 Abs 2 (Anhörung, Kostendeckung),
und für die Klausel eines Verbrauchervertrags kommt das KSchG (etwa § 6 Abs 1 Z 5) in Betracht; beides prüft die Funktion nicht.
Vorschlag: Docstring „Steht § 13 Abs 3 Satz 2 nicht entgegen?“; Antwort „um 4 € steht § 13 Abs 3 nicht entgegen; andere
Voraussetzungen (Abs 2, Verbraucherrecht) prüft das Modell nicht“.

### 3.3 `Statut.Verwendung.schliessungInstandhaltung`: „notwendig“ fehlt
§ 9 Abs 3 nimmt nur Betriebsschließungen aus, „die zur Instandhaltung oder Renovierung eines Studentenheimes notwendig sind“.
Konstruktor und Docstring verlangen die Notwendigkeit nicht; `verwendungZulaessig` sagt für jede solche Schließung `true`.
Vorschlag: Docstring „Zur Instandhaltung oder Renovierung notwendige Betriebsschließung; eine nicht notwendige ist `andere`“.

### 3.4 `frage_hemmung`: Annahme über den Schlichter fehlt
Die Einleitung am Tag des Ersuchens an den Schlichter gilt nach § 18 Abs 5 nur bei dauerhaft bestelltem Schlichter. Bei
anlassbezogener Bestellung zählt die schriftliche Bekanntgabe des Wunsches an den Betreiber; das Ende wäre dann ein anderes.
Vorschlag: in die Frage „den dauerhaft bestellten Schlichter“.

## Klasse 4

* 4.1 `frage_vorrang` („Habe ich in jedem Studentenheim Vorrang?“): „Offen“ ist zu schwach. Auch nach der Gegenlesart braucht der
  Vorrang Widmungszweck und entfernungsbedingtes Wohnbedürfnis, also besteht er nicht in jedem Heim ohne Weiteres. Vorschlag:
  „Nein, nicht ohne weitere Voraussetzungen … Ob er in Ihrem Heim besteht, ist offen“, oder die Frage auf ein nicht sozial
  gefördertes Heim stellen.
* 4.2 `frage_kautionszinsen`: Die Antwort „Ja“ lässt den Vorbehalt des § 16b Abs 2 MRG weg. Ergänzen: „soweit sie nicht zur Tilgung
  berechtigter Forderungen herangezogen werden“.
* 4.3 `StudHG/Heimbetrieb.lean` (Kopfzitat und `aenderungWirksam`): „§ 15 Abs 3 Satz 3“ für den mit „Sie werden“ beginnenden Satz;
  es ist Satz 4 (so auch `Statut.lean`). Kopfzitat auf „Satz 4 und 5“, Docstring auf „Satz 4“.
* 4.4 Satznamen sind nicht projektweit eindeutig (Regel in AGENTS.md): `angaben_beispiele`, `rueckzahlung_beispiel`,
  `klausel_beispiele`, `ueberschuss_beispiele`, `form_beispiele`, `verwendung_beispiele`, `rueckzahlung_beispiele`,
  `vorrang_beispiele`, `aenderung_beispiele`, `einleitung_beispiele`, `beendet_beispiele`, `hemmung_grenze`, `frage_hemmung`.
  Vorschlag: mit dem Gegenstand benennen (etwa `frage_hemmung_schlichtung`, `entgelt_klausel_beispiele`).
* 4.5 Modultabellen und „Befunde“ führen Sätze, die nur eine Definition entfalten oder reine Arithmetik sind
  (`erhoehung_anderer_grund`, `zinsen_ohne_heimvertretung`, `rueckzahlung_erhaltung`, `anrufung_mit_heimvertretung`,
  `hemmung_nach_fristende`, `vorrang_ohne_sozialzweck`), ohne „Ausgewiesen“. Vorschlag: im Docstring kennzeichnen.
* 4.6 `StudHG/Entgelt.lean`, „Geltungsbeginn“: „die heutige § 14“ → „den heutigen § 14 gab es so nicht“.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | `gehemmtesEnde` prüft alle vier Daten mit `gueltig`; Satz `hemmung_unmoegliches_datum` |
| 3.1 | Annahme zu § 20 in den Lesarten von Statut und Entgelt |
| 3.2, 3.3 | Kommentare und Antwort zu `erhoehungVereinbar` und zur Instandhaltung berichtigt |
| 3.4, 4.1, 4.2 | Fragetexte ergänzt |
| 4.3 | „Satz 4 und 5“ in `Heimbetrieb.lean` |
| 4.4 | doppelte Namen mit dem Zusatz `_studhg` versehen |
| 4.5, 4.6 | Entfaltungssätze ausgewiesen; Grammatik berichtigt |
