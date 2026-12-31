# Review PR #1581 (fünf Pakete)

Stand 30. Dezember 2026. Nur gelesen, nichts gebaut, keine Mutation, kein Gate. Inoffiziell, keine Rechtsauskunft.

**Funde: K1: 2 · K2: 5 · K3: 6 · K4: 4**

**Vor dem Merge beheben:** K1-1, K1-2, K2-1, K2-2, K2-3, K3-2 (`stellen.py` meldet Fehler). K3-1 vor dem Merge entscheiden (Stellenmarken fehlen).

## K1 (falsches Rechtsergebnis)

### K1-1 Frage Hausrat 60.000 S: „Nein“, obwohl ab 70 Jahren Entschädigung zusteht
`AustrianLawLean/Fragen/OpferFondsKVSG.lean` (`frage_hausrat_60000_nein`).
§ 5 Abs 4 KVSG: „Handelt es sich um Personen, die bei Inkrafttreten dieses Bundesgesetzes das 70. Lebensjahr vollendet haben oder deren Jahreseinkommen im Jahre 1955 den Betrag von 15.000 S nicht überstiegen hat, so ist eine Entschädigung auch dann zu gewähren, wenn der in Abs. 1 genannte Bruchteil der Höchstpunkteanzahl nicht erreicht wird.“
Die Frage nennt kein Alter. Die Antwort sagt „Nein … Die Ausnahme des Abs 4 gilt bei diesem Einkommen nicht“. Die Altersausnahme hängt aber nicht vom Einkommen ab (nur die Obergrenze 72.000 S gilt). Der Satz setzt stillschweigend `alter := .nein`. Eine 70-jährige Person mit 60.000 S und 20 Punkten bekommt Entschädigung.
**Vorschlag:** In die Frage „Sie waren bei Inkrafttreten noch nicht 70“ aufnehmen und in der Antwort schreiben: „Mit 70 Jahren wäre es anders.“

### K1-2 NÖ: Meldepflicht `ja` auch für einen anderen Rechtsträger ohne Rechnungshofkontrolle
`AustrianLawLean/NOeFTG/Fristen.lean` (`leistungsmitteilungPflicht`, `mitteilungRechtzeitigNOe`).
§ 10 NÖ FTG 2025: „Werden Förderungen im Sinne des § 4 von einem vom Land Niederösterreich verschiedenen Rechtsträger abgewickelt bzw. gewährt, sind diese nur dann als Leistungsangebot zu erfassen und Mitteilungen darauf zu melden, wenn der Rechtsträger, der diese Leistung abwickelt bzw. gewährt, hinsichtlich seiner gesamten Gebarung der Kontrolle durch den Rechnungshof unterliegt.“
Die Funktionen haben dafür keine Eingabe. Für `privatwirtschaft` und `hoheitlich` kommt `ja`, auch wenn ein privater Verein ohne Rechnungshofkontrolle abwickelt. Der Kopf führt § 10 unter „Zuständigkeiten und Begriffe, keine Frist“: Der Grund trägt nicht, § 10 ist eine Ausnahme mit eigener Rechtsfolge. Wien ist richtig gelöst (§ 11, Eingabe `kontrolle`).
**Vorschlag:** Eingabe „wickelt ein anderer Rechtsträger ohne Rechnungshofkontrolle ab“ (`Wertung`) ergänzen, die zu `nein` führt, mit Satz und Beispiel. Die NÖ-Fragen setzen „das Land selbst“ bereits voraus.

## K2 (unehrlicher Typ, Umkehrschluss, Widerspruch)

### K2-1 Befund Fördertransparenz: 14 Tage als Meldefrist, „unverzüglich“ fehlt
`site/beitraege/befunde/APneu.md`: „Die Meldung einer Förderung hat in Niederösterreich und Wien innerhalb von 14 Tagen zu erfolgen“.
§ 12 Abs 1 NÖ / § 15 Abs 1 Wien: „Die Mitteilung hat unverzüglich oder, wenn dies unzumutbar ist, spätestens innerhalb von 14 Tagen …“. Die Regel ist unverzüglich, die 14 Tage gelten nur bei Unzumutbarkeit. Zudem gilt die Pflicht in Wien nur für Stellen mit Rechnungshofkontrolle.
**Vorschlag:** „unverzüglich, spätestens (wenn das unzumutbar ist) binnen 14 Tagen“.

### K2-2 Frage Salzburger Strafe: 3.000 € ohne Hinweis auf Verjährung
`AustrianLawLean/Fragen/SbgGSG.lean` (`frage_slbg_strafe`): Benützung „am 1. Mai 2020“, Antwort „eine Geldstrafe bis zu 3.000 Euro“. Nach § 31 VStG ist eine abgeschlossene Tat von 2020 heute längst verjährt. Das Modul rechnet das selbst (`verjaehrung`).
**Vorschlag:** ein aktuelles Datum wählen oder als ersten Satz schreiben: „Heute kann für eine 2020 beendete Benützung nicht mehr gestraft werden.“

### K2-3 Frage Hausrat 51.000 S: „Ja“ aus nur notwendigen Bedingungen
`AustrianLawLean/Fragen/OpferFondsKVSG.lean` (`frage_hausrat_kind_51000_angemeldet`, `KVSG.Hausrat.anspruchAngemeldet`). Geprüft sind nur § 5 und § 13 Abs 1. Nicht geprüft sind § 1 (Schadensursache und Zeitraum), § 3 (Ausschluss bei wissentlich unrichtigen Angaben) und § 4 (Verzicht; Anrechnung früherer Leistungen). Die Frage nennt nur „durch Kriegseinwirkung“, nicht Verzicht oder frühere Zahlungen.
**Vorschlag:** In die Frage „ohne früheren Verzicht oder Zahlung“ aufnehmen oder „Von § 5 und der Anmeldung her ja“ antworten.

### K2-4 Wien: `richtlinienPflicht` sagt `ja` allein aus dem Datum
`AustrianLawLean/WrFTG/Fristen.lean`. § 19 Abs 2 („§ 4 ist ausschließlich auf nach Inkrafttreten … beschlossene Förderprogramme anzuwenden“) ist nur notwendig. Die Ausnahme des § 4 Abs 4 ist laut Kopf nicht geprüft.
**Vorschlag:** in `…HindertNicht` umbenennen und den Docstring anpassen, oder die Ausnahme als Eingabe führen.

### K2-5 Tirol: `nichtGeregelt` für Zeiten, in denen die Bestimmung galt
`TirBSFG/Fortbildung.lean`, `Befugnisse.lean`, `Strafen.lean` (`Pflicht`, `Umfang`, `Schranke`, `Tatbestand`). Der Kopf sagt selbst, die früheren §§ 13 und 25 ordneten dieselbe Vierjahrespflicht an; auch eine Strafbestimmung gab es schon vorher (Fassung nicht gelesen). PAKET verlangt hier `offen`. Die `none`-Ausgänge (`disziplinarZulaessig`, `geldstrafeZulaessig`, `befugnisNachAbs5Noetig`) sind unschädlich.
**Vorschlag:** `offen` ausgeben oder den Konstruktor `nichtModelliert` nennen.

## K3 (fehlende Prüfung)

### K3-1 Keine Stellenmarken in elf neuen Rechenmodulen
Ohne `@key`/`@nicht-modelliert`: `EntschFG/Fristen`, `KVSG/Hausrat`, `SbgGSG/{Anlagen,Bringungsrecht,Gemeinschaft}`, `TirBSFG/{Befugnisse,Fortbildung,Strafen}`, `NOeFTG/Fristen`, `WrFTG/Fristen`, `Foerdertransparenz/Fristen`. PAKET § 2 verlangt sie je Satz; `stellen.py` prüft diese Module deshalb gar nicht. `TirBSFG/Befugnis` hatte schon vorher keine.
Beim Nachtragen: `10000261` ist auch die Salzburger Gemeindeordnung 1976, `20001491` auch die steirische Einkommensgrenzenverordnung 2019. Für das Tiroler und das NÖ Gesetz daher Schlüssel mit Dokumentnummer.

### K3-2 `stellen.py`: sechs Fehler in den steirischen Modulen
Nach dem Laden der Texte meldet `tools/stellen.py --streng`: § 3 Abs 1 lit a und lit b, § 4 Abs 2 Satz 1 und 2, § 8 Abs 1 Satz 4 ohne Zuordnung; dazu § 21a Abs 3 „Satz 2“ (RIS-Anmerkung „in der Fassung LGBl. Nr. 13/1999“). Ohne Texte im Zwischenspeicher fällt das nicht auf. Der siebte Fehler im Gesamtlauf (EStG § 37) stammt nicht aus diesem PR.

### K3-3 Tirol: Entzug wegen Fortbildung zweimal gerechnet
`Befugnis.entzugGeboten` (`2 < versaeumteFortbildungen`) und `Fortbildung.entzugWegenFortbildung` (`2 < versaeumt`). **Vorschlag:** die ältere Funktion aus der neuen bilden.

### K3-4 Salzburg: Funktionen, die nur ihre Eingabe zurückgeben
`genehmigungHindertNicht`, `unbegrenztEinzuraeumen`, `stehtVerhandlungNichtEntgegen` (Verneinung), `einspruchWeiterzuleiten` (Verneinung). Sie sind als ‚ausgewiesen‘ markiert, PAKET § 3 verbietet sie trotzdem. **Vorschlag:** streichen oder als `@nicht-modelliert` führen. `stehtVerhandlungNichtEntgegen` wirkt zudem nicht in `einraeumungPflicht`.

### K3-5 Salzburg § 12 Abs 1 Satz 1 nicht modelliert
„Haben sich die Verhältnisse … geändert, so ist auf Antrag das Bringungsrecht, soweit öffentliche Interessen … nicht verletzt werden, … abzuändern.“ Das ist eine Pflicht mit Bedingung und so modellierbar wie `aufhebungPflicht` (Satz 2). Ein Grund steht nicht dabei.

### K3-6 Übersichtsseiten: fehlende Alltagszeilen (höchstens fünf)
1. Fristen: Entschädigung für ein Salzburger Bringungsrecht, 3 Jahre; bei Recht zur Anlagenerrichtung ab Inbetriebnahmebewilligung oder unbeanstandeter Überprüfung (§ 2 Abs 10 S.GSG). Das ist eine Frist für Grundeigentümer und fehlt.
2. Fristen: Antrag auf Festsetzung eines Beitrags zur Bringungsgemeinschaft, 3 Jahre (§ 14 Abs 4).
3. Meldepflichten: Fertigstellung einer Bringungsanlage vor Betrieb schriftlich anzeigen (§ 7 Abs 2 S.GSG).
4. Meldepflichten: Tiroler Berg- und Schiführeranwärter melden die Tätigkeit im Voraus (§ 14 Abs 2 TBSFG).
5. Altersgrenzen: Sportkletterlehreranwärter in Tirol ab 18 (§ 25d Abs 1).

## K4 (Text)

- **K4-1** `befunde/APneu.md`, Salzburg: Überschrift „Wer ein Bringungsrecht hat“ passt nicht. „muss ein Bringungsrecht nicht schon bei erschwerter Bringung einräumen:“ wird durch das Folgende (Lagerplatz, Projekt, Gemeinschaft) nicht belegt. Vorschlag: „Güterwege in Salzburg: Lagerplatz, Projekt, Gemeinschaft“ und den Vorsatz streichen.
- **K4-2** ebenda, Fördertransparenz: „Das Modell zeigt …“ ist eine Aussage über das Projekt.
- **K4-3** `Fragen/StmkGemVerbOG.lean`: „([§ 13 Abs 2 und 3, § 7 Abs 2])“ erscheint mit wörtlichen eckigen Klammern (fünfmal). „Wir lesen die beiden Grenzen …“ streichen oder unpersönlich sagen. Bei der Vorstandsfrage stützt sich der Wegfall wegen übertragener Aufgaben auf § 17 Abs 1, nicht auf § 15 Abs 1.
- **K4-4** `Fragen/FoerdertransparenzFristen.lean`: „zahlt mir … eine Förderung aus Privatwirtschaftsverwaltung aus“; „die die Stadt meldepflichtig hält“ ist unverständlich.

## Wortvergleich (gegen RIS, Fassung 30. 12. 2026)

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `ausflugsverkehr`, `abs1`, `abs3`, `berufsnachweis` | TBSFG § 2a | stimmt |
| `bergwandern` | § 15 Abs 1 | stimmt (Lesarten ausgewiesen) |
| `sportklettern`, `befugnisNachAbs5Noetig` | § 25a Abs 1, 5 (Schlussteil am HTML geprüft) | stimmt |
| `bergfuehrerAnwaerter`, `sportkletterAnwaerter` | §§ 14, 25d | stimmt |
| `bergfuehrerAb65`, `sportkletterlehrerAb65`, `altersbefreit` | §§ 13 Abs 4, 25j Abs 4 | stimmt |
| `pflicht`, `entzugWegenFortbildung` | §§ 13, 25, 25j Abs 2; § 9 Abs 2 lit b, §§ 17, 22, 25c | stimmt; K2-5, K3-3 |
| `tatbestandA`, `geldstrafeZulaessig`, `disziplinarZulaessig` | §§ 37, 35 | stimmt |
| `voraussetzungenAbs2`, `werksplatzHindertNicht`, `projektHindertNicht`, `einraeumungPflicht`, `genehmigungZuErteilen` | S.GSG § 2 | stimmt |
| `dreiJahresfrist`, `entschaedigungsfrist` | §§ 2 Abs 10, 14 Abs 4 | stimmt |
| `zweiWochenFrist`, `faelligkeit` | § 16 Abs 2 | stimmt |
| `strafrahmen` (neue Fassung) | § 22 Abs 1 | stimmt |
| `erhalter`, `befoerderungUnentgeltlich`, `einloesungsanspruch`, `duldung*`, `betriebHindertNicht` | §§ 3, 4, 6, 7 | stimmt |
| `entfernungspflicht`, `sicherungsPflicht`, `aufhebungPflicht`, `beseitigungVerboten`, `erhaltungstraeger`, `sicherungspflichtEigentuemer`, `rueckuebertragungPflicht` | §§ 9, 11, 12 | stimmt; K3-5 |
| `bildetGemeinschaft`, `aufloesungPflicht`, `einbeziehungPflicht`, `beitrag*`, `mitgliedschaftErloschen`, `widerrufHindertNicht` | §§ 13 bis 16, 20 | stimmt |
| `antragsfrist8`, `schiedsinstanzFrist`, `verjaehrungsEnde`, `laenderGebrauch`, `laenderAntrag` | EntschFG §§ 8, 29, 13a, 38 | stimmt |
| `nenner`, `einzelpruefung`, `einkommenNachAbs3`, `rechtzeitigAngemeldet` | KVSG §§ 5, 13 | stimmt; Fragen: K1-1, K2-3 |
| `leistungsmitteilungPflicht`, `zeitlichePflicht` | NÖ §§ 12, 20 | **§ 10 fehlt** (K1-2) |
| `mitteilungPflicht`, `mitteilungRechtzeitig`, Löschfristen | Wien §§ 5, 11, 15, 17, 19; NÖ §§ 17, 18 | stimmt; K2-4 |
| `verordnungErteilbar`, `ausscheidenNichtVerweigerbar`, `vertreterZahl`, `vorstandZahlZulaessig`, `vorstandVorgesehen`, `aufwandsersatzFristRechnerisch` | Stmk §§ 3, 4, 13, 15, 17, 18, 21a | stimmt |
| `umlageObergrenze`, `kostenBescheidDarf`, `beitragImRahmen`, `anteilAmVermoegen` | §§ 8, 9, 14 | stimmt |

## Geprüft und in Ordnung

- Geänderte Datei `Fragen/TirBSFG.lean`: Die alten Antworten sind unverändert, es kommen nur neue dazu; diese stimmen.
- `TirBSFG/Befugnis.lean`: nur Kopftext geändert.
- Neue Zeilen Altersgrenzen (Tirol, 65) und Fristen (§ 16 S.GSG) stimmen mit dem Text.
- VwGH Ra 2016/10/0061, L02 bis L04: Zitate und Daten stimmen.
- Stichprobe aus dem Salzburger Review (K1-1, K1-2, K2-1, K2-2, K2-3, K2-4, K2-5, K2-6, `sicherungspflichtEigentuemer`): im Code umgesetzt.
- `zitate.py --offline`: OK (58 Dokumente ohne Text, nicht geprüft). `kernlogik.py`: 0 harte Verstöße. `hinweise.py`: 0 Fehler, 2 Namenshinweise (harmlos).
- `vorpruefung.py`: neun Übersichtshinweise, inhaltlich in K3-6.

## Nicht geprüft

- Lean-Build, Mutation, Gate, Seitenbau.
- Vorfassungen (S.GSG §§ 16 und 22 alt) und schon kundgemachte Fassungen ab 2027.
- TBSFG §§ 2 und 4 (nicht neu), EntschFG § 45.
- Entscheidungstexte zu VwGH Ra 2024/07/0161 und Ra 2020/07/0060 (Randzahlen und wörtliche Zitate) sowie LVwG Tirol; zu den LVwG-Geschäftszahlen nur Trefferliste (beide vorhanden).
- Prüfsummen der Beiträge und Links.
