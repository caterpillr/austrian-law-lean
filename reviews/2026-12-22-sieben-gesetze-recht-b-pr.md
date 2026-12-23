# Semantische Prüfung: NSchG, TGVG, TRDG, Wr. VG (Recht, Teil B)

22. 12. 2026. Geprüft: die neuen Module unter `AustrianLawLean/{NSchG,TGVG,TRDG,WrVG}/` und die zugehörigen Teile von `Fragen/`
und `Faelle/`, gegen den Gesetzestext (RIS), vorrangig die Regeln, die ein Ergebnis entscheiden. Kein Build. Zeilenangaben beziehen
sich auf den Stand des Arbeitsverzeichnisses. Frühere Reviews dieser Zweige wurden nicht gelesen.

## Gelesenes Übergangsrecht

* **NSchG:** Art. XIII Abs 1 bis 13. Art. XIV lag nicht vor; die Angaben der Module zu Art. XIV Abs 7 sind nicht geprüft.
* **TGVG:** § 40 Abs 1 bis 4. Übergangsbestimmungen der Novellen nicht gelesen.
* **TRDG:** § 18 Abs 1 bis 3.
* **Wr. VG:** § 47 Abs 1 bis 10 (RIS, `LWI40017622`); Übergangsbestimmungen einzelner Novellen nicht gelesen.

## Klasse 1 (Ungleichungen, Rundung)

Kein Fund.

## Klasse 2 (inhaltliche Widersprüche)

### 2.1 TGVG: EU/EWR-Bürger zählen als „ausländische“ Beteiligung

`AustrianLawLean/TGVG/Erwerber.lean`, Kopf, Annahme (4) (Zeile 85 ff.), `istAuslaender` (Zeile 155), `Erwerber.juristischePerson` und
die weiteren Verbandsformen.

* **Modell:** Ein Verband mit Sitz im Inland und mindestens hälftiger ausländischer Beteiligung ist Ausländer, „auch wenn die
  Ausländer EU-Bürger sind“.
* **Gesetz:** § 3 Abs 1: Staatsangehörige eines anderen EU-Mitgliedstaates oder EWR-Vertragsstaates und Personen mit „Artikel 50
  EUV“ sind „für den Geltungsbereich dieses Gesetzes den österreichischen Staatsbürgern gleichgestellt“. Das gilt auch dort, wo § 2
  Abs 7 lit b bis e Anteile, Gesellschafter oder Mitglieder zählt. Der Rechtssatz zu G 216/2018, auf den das Modul verweist, stellt
  nur die Beteiligung von Drittstaatsangehörigen gegenüber.
* **Gegenbeispiel:** Österreichische GmbH, 100 % bei zwei Deutschen, `gleichstellungSonst = .nein`: Nach dem Modell unterliegt sie
  dem Ausländergrundverkehr, nach § 3 Abs 1 nicht.
* **Vorschlag:** Die Zählgrößen als Beteiligung von Personen beschreiben, die weder Österreicher noch nach § 3 gleichgestellt sind.
  Annahme (4) streichen, Feld-Docstrings und `gmbh_haelfte_beidseitig` anpassen.

### 2.2 TRDG: 4 Euro als heutiger Betrag

`AustrianLawLean/TRDG/Kosten.lean`, Befund (Zeile 32 f., `beitrag_ohne_naechtigung`, Zeile 101 ff.), Beispiele (Zeile 159 ff.);
`Fragen/Rettungsdienst.lean` `gemeinde_start_juli`.

* **Modell:** „Jeder Hauptwohnsitz kostet 4 Euro im Jahr“; „Der Vollbetrag wären 8 000 Euro“.
* **Gesetz:** § 11 Abs 4 sichert den Beitrag mit dem VPI 2005 wert (Bezugsgröße: Monat des Inkrafttretens 2009, Anpassung jeweils zum
  Ende eines Kalenderjahres). 4 Euro ist der Ausgangsbetrag. Die Einschränkung steht nur unter „Nicht modelliert“.
* **Vorschlag:** Den Satz je EWG als Parameter führen oder überall „4 Euro (Ausgangsbetrag vor Wertsicherung)“ schreiben.

### 2.3 Wr. VG: Heurigenmusik „vor Feiertagen“

`AustrianLawLean/Fragen/Veranstaltungen.lean`, Zeile 74 (Docstring zu `frage_gartenfest_22_uhr`).

* **Text:** „am Freitag, Samstag und vor Feiertagen 23:30 Uhr“.
* **Gesetz:** § 24 Abs 3 Z 2: „um 23 Uhr, an Freitagen und Samstagen um 23 Uhr 30“. Feiertage kommen nicht vor. An einem Mittwoch vor
  einem Feiertag endet sie um 23 Uhr.
* **Vorschlag:** „und vor Feiertagen“ streichen.

## Klasse 3 (überzogen oder unvollständig)

### 3.1 TGVG: Anzeige nach dem 56. Tag immer „nein“

`AustrianLawLean/TGVG/Fristen.lean` `anzeigeRechtzeitig` (Zeile 214); `Fragen/Grundverkehr.lean` `frage_anzeige_acht_wochen`;
`Faelle/Grundstueckserwerb.lean` `anzeige_frist`.

* **Modell:** `tag` ist der Tag des Einlangens; „Am 28. April wäre es zu spät“.
* **Recht:** Das Modell rechnet mit § 33 Abs 2 AVG. Ist er anwendbar, dann auch § 33 Abs 3 AVG: Der Postlauf wird nicht eingerechnet.
  Eine am 27. April zur Post gegebene, am 28. April eingelangte Anzeige ist dann rechtzeitig. Die Frage sagt nur, das Modell prüfe die
  Postaufgabe nicht, gibt aber dennoch `nein` aus.
* **Vorschlag:** Als Parameter den Tag der Aufgabe bzw. der Einbringung nehmen, oder bei bloß bekanntem Einlangen nach Fristende
  `offen` liefern.

### 3.2 NSchG: Pausen sind nicht darstellbar

`AustrianLawLean/NSchG/Begriffe.lean` `nachtMinuten` (Zeile 143), `nachtarbeit` (Zeile 155); Frage und Fall zur Nachtschwerarbeit.

* **Modell:** Eingabe sind Beginn und Dauer eines zusammenhängenden Blocks, alle Minuten zählen.
* **Gesetz:** Art. VII Abs 1: mindestens sechs Stunden „arbeitet“.
* **Gegenbeispiel:** 22 bis 4 Uhr mit 30 Minuten unbezahlter Ruhepause: Modell `ja`, richtig `nein` (330 Minuten). Der Hinweis „nur
  die gemeldeten Arbeitsminuten“ hilft nicht, weil die Eingabe eine Unterbrechung nicht ausdrücken kann.
* **Vorschlag:** Pausenminuten in der Nacht als Eingabe (oder gleich die Nacht-Arbeitsminuten), sonst die Annahme „ohne Pause“ bei
  Frage und Fall nennen.

### 3.3 TRDG: Abs 2 fehlt in der Antwort

`AustrianLawLean/TRDG/Kosten.lean`, Befunde; `Fragen/Rettungsdienst.lean` `gemeinde_start_juli`.

* **Modell:** „Der Vollbetrag wären 8 000 Euro“; „kostet 4 Euro im Jahr“.
* **Gesetz:** § 11 Abs 2: Die Gemeinden haben „weiters“ jährlich einen Beitrag in Höhe des Gesamtbeitrags nach Abs 1 zu entrichten,
  verteilt nach Finanzkraft. § 18 Abs 2 erfasst den Beitrag „nach § 11 Abs. 1 und 2“. Die Frage „Zahlt sie den vollen Beitrag?“
  beziffert nur Abs 1.
* **Vorschlag:** In Frage und Befund „Beitrag nach Abs 1; dazu kommt der Anteil nach Abs 2“.

### 3.4 TRDG: einmaliges Übergangsrecht als laufende Regel

Dieselben Stellen, `Gemeinde.beitragAufnahmeTag` (Zeile 89 ff.).

* **Gesetz:** § 18 Abs 2 knüpft an den Zeitpunkt, den der nach § 3 Abs 3 kundgemachte Vertrag für die Aufnahme der Besorgung durch die
  betraute Rettungseinrichtung nennt (Umstellung ab 2009). Er ist keine Regel für einen beliebigen späteren „Beginn“ einer Gemeinde.
* **Modell:** Die Frage lässt eine Gemeinde „am 1. Juli 2026 mit dem neuen Rettungsdienst“ beginnen.
* **Vorschlag:** Als Übergangsregel kennzeichnen (im Kopf und in der Frage) und das Beispiel nicht nach 2026 legen.

## Klasse 4 (kleinere Ungenauigkeiten)

* **4.1** `NSchG/Begriffe.lean` `nachtschwerarbeit_ohne_nachtarbeit_nein` (Zeile 347): „Ohne Nachtarbeit keine Nachtschwerarbeit“ gilt
  nur für Abs 2. Art. VII Abs 4 (Feuerwehr) gilt „abweichend von Abs. 1“. Vorschlag: „nach Abs 2“ ergänzen.
* **4.2** `WrVG/Spielapparate.lean` `grenzenEingehalten`, `.freispiele` (Zeile 114 ff.): Zwischen 1 und 2 Euro `offen`. § 15 Abs 2 Satz 2
  nennt 1 Euro als Höchsteinsatz im selben Satz wie die Freispiele, und VwGH Ra 2021/02/0172 liest es so (zur früheren Gliederung).
  Das Modul legt die Gegenlesart offen dar; vertretbar wäre `nein` als Antwort nach dem Wortlaut mit der anderen Lesart getrennt.
* **4.3** `WrVG/Betrieb.lean`: § 43 ist in der Fassung ab 1. Juli 2026 modelliert; dass für frühere Taten die frühere Fassung gelten
  kann (§ 1 Abs 2 VStG, Günstigkeitsvergleich), steht nicht da.
* **4.4** `TRDG/Kosten.lean` Zeile 48: „wird in der Übergabe benannt“ ist ein Arbeitsrest.

## Ohne Fund geprüft (Auswahl)

* **NSchG:** Schwellen 6/12/18/36 (Art. XI Abs 6) samt Satz 3, 110 vH, Beitragssatz 3,8 vH (VO BGBl. II Nr. 373/2019), Jahre in
  Art. XIII Abs 12, Alter und Monatszahlen in Art. X, Art. XII Abs 3. Die Anhebung der Altersgrenzen nach dem BVG Altersgrenzen
  erfasst das Sonderruhegeld nicht.
* **TGVG:** Fristen und Schwellen der §§ 11, 14, 16, 23 und § 40 Abs 4.
* **TRDG:** Strafrahmen nach § 17, § 2 Abs 2.
* **Wr. VG:** §§ 6, 7, 9 (strikte Grenzen 3 Monate und 180 Tagessätze, Verbrechen), § 14 Abs 3, § 15 Abs 2 bis 5, § 16 Abs 3 und 5,
  § 17 Abs 3, § 21 Abs 1, § 24, § 36 Abs 3 und 4.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 2.1 | Behoben: Lesart nach § 3 Abs 1 (EU- und EWR-Bürger zählen nicht als ausländische Beteiligung), Gegenlesart genannt, Docstring von `TGVG.Erwerber.Erwerber`. |
| 2.2 | Befund nennt die 4 Euro als Ausgangsbetrag von 2009 ohne Wertsicherung. |
| 2.3 | „und vor Feiertagen“ gestrichen. |
| 3.1 | Annahme zum Aufgabetag (§ 33 Abs 3 AVG) bei Funktion und Frage. |
| 3.2 | Frage und Fall nennen die Annahme „ohne Pausen“. |
| 3.3, 3.4 | Frage spricht vom Beitrag nach § 11 Abs 1 und von der Übergangsregel des § 18, ohne Jahreszahl. |
| 4.1 bis 4.3 | Nicht geändert: Die Lesarten sind offengelegt, das frühere Recht ist nicht modelliert. |
| 4.4 | Behoben. |
