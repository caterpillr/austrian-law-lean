# Review: Landesrechnungshöfe Kärnten (K-LRHG) und Oberösterreich (Oö. LRHG 2013)

Prüfgegenstand: `AustrianLawLean/KrntLRH/Pruefung.lean`, `AustrianLawLean/OoeLRH/Pruefung.lean`, `AustrianLawLean/Fragen/LandesRechnungshoefe.lean`.
Gegenprüfung durch einen frischen, unabhängigen Subagenten in zwei Schritten: zuerst nur Gesetzestext (Volltext in Kraft am 31. Dezember 2026) und Signaturen, eigene Erwartungen für die Grenzfälle; danach das Modell. Der Subagent hat nichts geändert.

## Befunde und Erledigung

| # | Klasse | Fundstelle | Befund | Erledigung |
| --- | --- | --- | --- | --- |
| 1 | 1 | `OoeLRH.initiativpruefungenNichtEntgegen` | Querschnitt-Zählung zu sicher: „nur als eine einzige Prüfung“ lässt zwei Lesarten zu. | Mit Querschnitt nur noch `ja` (wenn schon `anzahl` ≤ 3), sonst `offen`; Befund und Beispiel angepasst. |
| 2 | 1 | `KrntLRH.rechnungsabschlussRechtzeitig`, `OoeLRH.taetigkeitsberichtRechtzeitig` | feste Tage (1. April, 15. April) gaben hartes `nein` nach einem freien Tag. | Jetzt `Fristende.rechtzeitigMitOderOhneVerschiebung`: ja bis zum rechnerischen Tag, `offen` zwischen den Enden. |
| 3 | 1 | `OoeLRH.wiederbestellungBeschlussRechtzeitig` | Rückwärtsfrist ohne Verschiebung (Samstag 1. Februar 2031). | Rückwärtsfrist mit `Fristende.vorangehenderTagAvg` und `Fristende.Ende.aus`: Beschluss bis Freitag 31. Jänner `ja`, Samstag `offen`, danach `nein`. Beispiel angepasst. |
| 4 | 1 | `OoeLRH.klubAuftragNichtEntgegen`, `frage_ooe_klub` | Sechs-Monats-Sperre am Monatstag als erfüllt gewertet. | Am Tag selbst `offen`, ab dem Folgetag `ja`; Frage und Beispiel angepasst. |
| 5 | 1 | `KrntLRH.grossvorhaben` (jetzt `ausserordentlicheBedeutung`), `frage_krnt_grossvorhaben` | Name und Frage bezeichneten mehr als das Merkmal lit b des § 10 Abs 2. | Umbenannt; Docstring, Befund und Frage nennen nur das Merkmal „außergewöhnliche finanzielle Bedeutung“. |
| 6 | 1 | `OoeLRH.folgepruefungBericht` | Längerer Zeitraum machte alles `offen`, auch innerhalb der zwölf Monate. | Innerhalb des rechnerischen Endes `ja`, danach `offen`. |
| 7 | 2 | `KrntLRH.amtNachAlterBeendet`, `OoeLRH.direktorAmtNachAlterBeendet` | Docstring „geburt.jahr + 65“ war für Geburt am 1. Jänner falsch. | Docstring berichtigt; Jahr der Vollendung am Vortag des Geburtstags als Lesart ausgewiesen; Beispiele für 1. und 2. Jänner. |
| 8 | 2 | `KrntLRH` Kopf, `ausloeserGemeinde` | Kopf sagte „vor dem Stichtag offen“ für eine Funktion ohne Tag. | Kopf berichtigt: keine Datumsgrenze für die Einwohnergrenze im Modell, Begründung benannt. |
| 9 | 2 | `KrntLRH` Befunde | „ist zu rechnen“ ist kein Wortlaut. | Auf den Wortlaut „zumindest in dieser Höhe zu rechnen“ geändert. |
| 10 | 2 | `OoeLRH` Kopf | Vorsichtsregel Frühjahr 2020 nicht im Kopf erwähnt. | Offen: Reichweite im Kopf noch nicht ausgeführt (siehe offene Punkte). |
| 11 | 2 | `OoeLRH` Nicht modelliert | § 13 als Übergangsbestimmung bezeichnet. | Korrigiert: Geschäftsordnung, keine Frist. |
| 12 | 2 | `KrntLRH.stellungnahmeRechtzeitig` | Ausnahme des § 15 Abs 2 (Überprüfungen nach §§ 10, 11, Berichte nach § 18) nicht ausgewiesen. | Im Docstring als nicht geprüft benannt; der Aufrufer schließt die Ausnahme aus. |
| 13 | 2 | `berichtRegierungRechtzeitig` | Voraussetzung des § 19 (Beanstandungen, die die Landesregierung zu vertreten hat) nicht genannt. | Offen: nicht im Modell (siehe offene Punkte). |
| 14 | 2 | `Fragen`, `frage_ooe_stellungnahme` | „erhält den Prüfbericht“ statt vorläufigem Ergebnis. | Korrigiert auf „den vorläufigen Prüfbericht“. |
| 15 | 3 | Beispiele | Ausgänge ohne Beispiel: `berechnungsbericht`, `berichtRegierungRechtzeitig`, `ausserordentlicheBedeutung` (Grenze 10 000 bei Gemeinden), `antragZahlNichtEntgegen`, `taetigkeitsberichtRechtzeitig`. | Offen (siehe unten). Die vorhandenen Beispiele zeigen Ausgänge der Fristfunktionen und der Schwellen. |
| 16 | 3 | `KrntLRH.kostenMeldepflicht` | Abzug des Indexanteils bei gemischter Überschreitung ist eine Lesart. | Offen: im Kopf benannt (siehe unten). |
| 17 | 3 | Köpfe beider Module | Satz über Lesarten doppelt. | Offen, Stil. |

Erwartungen gegen Modell nach der Korrektur: die Grenzfälle der Schwellen (2 Promille, 20 v. H., 56 Tage, Samstag 2. Mai 2026, Antragszahl unter zwei, Amtsperioden) stimmen mit dem Wortlaut überein, die Gegenprüfung hat dort keinen Fund gemacht.

## Erledigung der Zitate

Die Zitate in „…“ wurden mit `tools/zitate.py` gegen den Normtext geprüft (OK). Die Gegenprüfung fand im Oö.-Kopf nur Abweichungen in Gedankenstrichen und Großschreibung.

## Offene Punkte (nicht in diesem Paket)

* Keine Abfrage je Paragraph in den Rechtssätzen: Die Begriffe und die Gesetzestitel sind in Vfgh, Vwgh und Lvwg ohne Treffer (30. Dezember 2026); eine Abfrage je Paragraph ist für die Vorlage im Paket nachzutragen.
* Kärnten § 13 Abs 3 (zwei Anträge je Jahr) und § 17 Abs 2 (fünf Tage, Landtagsamt) sind nicht gerechnet; ebenso Kärnten § 10 Abs 6 Satz 2 ist gerechnet, § 15 Abs 3 Satz 3 nicht (Beginn fehlt im Text).
* Oberösterreich § 11 Abs 5 Z 3 (zwölf Monate, Neuausschreibung) und § 7a (Rechte der betroffenen Personen) sind nicht gerechnet.
* Die Gegenprüfung nennt die Vorsichtsregel Frühjahr 2020 im Oö.-Kopf als nicht ausgeführt; das Modell wendet sie an, der Kopf benennt es nur für Kärnten.
* Fehlendes Prüfblatt (Tabellen je Paragraph, Rechtsprechung je Paragraph, Randtage): nicht erstellt, siehe PR.md.
