# Review: NÖ Bestattungsgesetz 2007, Teil A (Totenbeschau, Überführung, Anlagen)

27. 12. 2026. Unabhängige Gegenprüfung nach `semantische-pruefung`, ohne RIS-Abfrage und ohne `lake`, gegen die gespeicherten
Gesetzestexte (heute, 2015-03-01, 2019-06-01) und die gespeicherten Entscheidungen. Dateien unter `AustrianLawLean/NOeBestG/`.

Klasse 1: falsches Ergebnis. Klasse 2: fehlende Bedingung oder falsche Aussage. Klasse 3: klein.

| Nr | Kl. | Datei, Deklaration | Befund | Vorschlag |
|---|---|---|---|---|
| 1 | 1 | `Anlagen.lean`, `betreiberZulaessig`, `betreiber_faelle` | § 20a Abs 2: Krematorien dürfen „Betreiber von Friedhöfen und Naturbestattungsanlagen“ errichten, das sind nach § 20 Abs 2 Gemeinden, Verbände und Kirchen. Das Modell gibt `.krematorium .gemeindeOderVerband = some false` (so auch als Satz bewiesen) und für die Kirche ebenso. Umgekehrt ist `.friedhof .friedhofsbetreiber = some false`. Die Betreiberarten sind keine getrennten Personenkreise. | Eigenschaften als Eingaben (Gemeinde/Kirche, betreibt Friedhof oder Naturbestattungsanlage, befugter Bestatter). Ohne Friedhofsbetrieb ist eine Gemeinde beim Krematorium zu verneinen. |
| 2 | 1 | `Ueberfuehrung.lean`, `implantatEntfernungZulaessig` | § 16 Abs 4: „kann aus Sicherheitsgründen … veranlassen“ ist eine Befugnis; „nur“ steht allein beim Arzt. Das Modell verneint jede Entfernung ohne Veranlassung des Betreibers oder ohne Sicherheitsgrund (Umkehrschluss). | Ohne Arzt `some false`; mit Arzt, Betreiber und Sicherheitsgrund `some true`; sonst `none`. |
| 3 | 2 | `Totenbeschau.lean`, `darfBeschauen` | § 4 Abs 3 fehlt (auch unter „Nicht modelliert“). Eine Ärztin für Allgemeinmedizin, die weder Gemeindeärztin noch beauftragt noch in der Anstalt bestellt ist und keine Fortbildung hat, bekommt `some true`. Abs 4 Satz 2 („überdies“) öffnet den Kreis nur bei Fortbildung. | Eingabe für Abs 3 (`berufen`): `berechtigt && ((berufen && allgemeinOderFach) \|\| fortbildung)`, oder die Funktion ausdrücklich „erfüllt die Qualifikation“ nennen. |
| 4 | 2 | `Totenbeschau.lean`, `obduktionZulaessig`, `obduktionsortZulaessig` | § 9 Abs 5 lässt Krankenanstaltenrecht und Strafrechtspflege unberührt. Eine gerichtlich angeordnete oder klinische Obduktion ergibt trotzdem `some .nein`, ein gerichtsmedizinisches Institut als Ort `some false`. Der Vorbehalt steht nur unter „Nicht modelliert“. | Docstrings auf „nach diesem Gesetz“ einschränken oder eine Eingabe „andere Vorschrift“ mit Ausgang „nicht geregelt“. |
| 5 | 2 | `Totenbeschau.lean`, `niederschriftAn` | § 10 Abs 3 nennt bei der Privatobduktion den Antragsteller. Stützt sich die Obduktion nur auf die Verfügung der verstorbenen Person (§ 9 Abs 1 Z 2), gibt es keinen; das Modell liefert `.verlangende`. `kostentraeger` behandelt genau diesen Fall als `nichtGeregelt`. | Zweite Eingabe `verlangt`, sonst `nichtGeregelt`. |
| 6 | 3 | `Anlagen.lean`, Kopf „Rechtsprechung“ | „Ob eine Anlage vorliegt, ist darum Eingabe (`Wertung`)“: Keine Funktion des Moduls hat diese Eingabe. | Satz streichen oder auf das Modul mit der Eingabe verweisen. |
| 7 | 3 | `Anlagen.lean`, Kopf | LVwG-AV-819/001-2018 hat nicht „enger“, sondern weiter entschieden (Anlage schon bei mehr als einer Urne, also leichter erfüllt). | „weiter“ bzw. „strenger“. |
| 8 | 3 | `Anlagen.lean`, „Geltungsbeginn“; „Nicht modelliert“ | `ohneBewilligung` gibt es hier nicht (es ist ein Ausgang in `Grab.lean`, zur Enterdigung). § 21 Abs 1 (Bewilligungspflicht, Änderungen) ist nicht als nicht modelliert genannt. | Satz berichtigen, § 21 Abs 1 ergänzen. |
| 9 | 3 | `Totenbeschau.lean`, „Geltungsbeginn“ | „§ 3 Abs 1 verbot … jede Veränderung bis zur Totenbeschau“: Text ist „in unveränderter Lage … belassen“, und Abs 2 alt erlaubte bei Dringlichkeit den früheren Abtransport. | Ausnahme nennen. |
| 10 | 3 | `Totenbeschau.lean`, `Abtransport.zulaessig` | „darf … gebracht werden“ ohne Hinweis auf die nötige Anordnung nach § 3 Abs 3 (nur getrennt in `anordnungVollstaendig`). | Im Docstring nennen. |
| 11 | 3 | `Ueberfuehrung.lean`, „Nicht modelliert“ | Die Anzeige vor der Beisetzung in der privaten Begräbnisstätte (§ 15 Abs 3 Satz 1) ist weder modelliert noch genannt. | Ergänzen. |

## Geprüft ohne Befund

* Wortlautzitate „…“ der drei Köpfe stehen im Gesetzestext.
* Fassungsdaten (7. 7. 2015, 1. 2. 2018, 11. 2. 2020) passen zum Vergleich der Fassungen.
* `aufbahrung`, `beschauPflichten`, `bescheinigungZulaessig`, `verguetungsanspruch`, `pauschaleEuro`, § 18, `massnahme22`,
  `entzug22a`, `auflassungZuErteilen`, `kammerPflicht`, `verzeichnisVollstaendig`.
* Rechtsprechung: LVwG-AV-1194/001-2020 (befristetes Recht; Worte des Gerichts), LVwG-AV-169/001-2022 (Formgebrechen),
  VwGH Ro 2023/11/0017 Rz 29, 39, 48, 49 decken die Aussagen.

## Prüfblatt

* § 0 und § 41 ohne Wirkung: bestätigt. § 1: bestätigt; Abs 2 nimmt auch Entnahmen zu Diagnose, Forschung, Lehre und
  Heilbehandlung aus, nicht nur zur Transplantation.
* Rechtsprechungsprobe (AV-1194/001-2020, Ro 2023/11/0017): bestätigt.
* Nebenbei, nicht modellrelevant: § 42 Abs 4 nennt „LGBl. Nr. 104/2024“, der Kopf führt „LGBl. Nr. 104/2025“. Möglicher
  Fehler im geltenden Text (AGENTS.md 8a), am RIS zu prüfen.

## Erledigung

| Nr | Stand | Änderung |
|---|---|---|
| 1 | behoben | `Betreiber` ist eine Struktur mit vier Eigenschaften; Krematorium für Friedhofs- und Anlagenbetreiber und befugte Bestatter. |
| 2 | behoben | Ohne Arzt nein, Betreiber mit Sicherheitsgrund ja, sonst `none`. |
| 3 | behoben | Eingabe `bestellt` (§ 4 Abs 3); ohne Bestellung nur mit Fortbildung. |
| 4 | behoben | Eingabe `andereVorschrift` (§ 9 Abs 5), dann `none`. |
| 5 | behoben | Zweite Eingabe `verlangt`; ohne Anordnung und Verlangen `nichtGeregelt`. |
| 6 | behoben | Satz zur `Wertung` ersetzt. |
| 7 | behoben | ‚weiter‘ statt ‚enger‘. |
| 8 | behoben | Satz berichtigt; § 21 Abs 1 unter „Nicht modelliert“. |
| 9 | behoben | Ausnahmen für dringliche Fälle genannt. |
| 10 | behoben | Docstring nennt die nötige Anordnung. |
| 11 | behoben | § 15 Abs 3 Satz 1 unter „Nicht modelliert“. |
