# Review der Nacharbeit: PubFG, PresseFG, PolWerbG und Fragen (2026-12-29)

**Kurzurteil:** Kein falsches Ergebnis der Klasse 1. Die früheren Funde sind im Code behoben (Reste unten). Neu bzw. offen: eine
fehlende Voraussetzung bei der Besonderen Förderung und einige Prosastellen.

Geprüft nur gegen die lokalen Gesetzestexte (Stand 29. 12. 2026), den Änderungsstand und den RIS-Zwischenspeicher; kein Build,
keine RIS- oder Webabfrage. Grenztage wurden von Hand nachgerechnet.

## Klasse 2: fehlende Voraussetzung
- **K2** `PresseFG/Foerderung.lean`, `besondereFoerderung`: § 8 Abs 1 und 2 fördern nur Tageszeitungen. Die Funktion bekommt
  keine Zeitungsart, nur das `Ergebnis` aus `voraussetzungen`. Eine Wochenzeitung (`art := Art.woche`, 52 Nummern, Auflage
  5 000, 12 Journalisten) ist nach `voraussetzungen` `erfuellt`; `besondereFoerderung .erfuellt 5000 40 12 false false false ja`
  gibt dann `erfuellt`. Abhilfe: `Presseorgan` oder `Art` als Eingabe, `woche` ergibt `ausgeschlossen`, mit Beispiel.

## Klasse 3: Aussage weiter als das Modell
- **K3** `Fragen/MedienFoerderung.lean`, `frage_rueckforderung_2024`: Die Antwort sagt „ab 2025 nein“. Unterbrechung und
  Hemmung (§ 4 Abs 3 letzter Satz, § 209 BAO) sind nicht eingegeben und können die Frist verlängern; das „nein“ gilt nur ohne
  sie. Der Satz belegt zudem nur den 2. Jänner 2025. Besser: „ohne Unterbrechung oder Hemmung ab 2025 nein“.
- **K3** `Fragen`, `frage_werbung_plattform`: „Ein gewöhnlicher Herausgeber, der der Archivierungspflicht nicht nachkommt“.
  § 6 Abs 3 Z 7 erfasst die Pflicht nach Art 13 Abs 4 für über einen Online-Dienst veröffentlichte Anzeigen, § 6 Abs 6 Z 2 die
  nach Art 13 Abs 2. Die Antwort soll diese Einschränkung nennen.

## Klasse 4: Prosa und kleine Unschärfen
- **K4** `PubFG`, Docstring von `rueckforderung_grenze`: „am 1. Jänner 2025 nicht geklärt (… hier schon `nein` …)“ widerspricht
  sich; der Satz beweist `some nein`, und nach dem Werktag 31. 12. 2024 ist die Frist abgelaufen.
- **K4** `PubFG`, `rueckerstattungRechtzeitig`: rechnet die Verschiebung mit den freien Tagen des § 33 Abs 2 AVG, obwohl die
  Rückerstattung keine Verfahrensfrist ist. Erhalt am 24. 8. 2026, Rückzahlung am 28. 12. 2026: `offen`, weil der 24. Dezember
  (Donnerstag) als frei gilt; der Docstring spricht nur vom Wochenende. Das Ergebnis ist vorsichtig, nicht falsch bejahend;
  die Lesart nennen.
- **K4** `PubFG`, Abschnitt Rechtsprechung: „Derselbe Beschluss“; die Beschwerde wurde abgewiesen, das ist ein Erkenntnis.
- **K4** `PolWerbG/Strafen.lean`, `berichtFristgerecht`: Der Bericht an die KommAustria ist am verschobenen Werktag `offen`,
  die Ansuchen an die KommAustria in `PubFG` und `PresseFG` sind dort `ja`. Die Module sollten gleich rechnen oder den
  Unterschied begründen.
- **K4** `PresseFG`, „Nicht modelliert“ zu ganzen vH: Die Rundungsrichtung fehlt (in `PubFG`: aufrunden). Ein als 50
  eingegebener Anzeigenanteil von 50,4 vH ginge bei § 8 Abs 2 durch.
- **K4** `PresseFG`, `voraussetzungen`: Anders als bei `PubFG` nennt der Docstring nicht, dass § 2 Abs 8b (Entfall nach
  Verurteilung) trotz `erfuellt` greifen kann.

## Stand der früheren Funde
| Fund | Ergebnis |
|---|---|
| 1 Fristenden | behoben; `ja`/`offen`/`nein` an 15. 2. 2026, 31. 3. 2024, 31. 12. 2028 und 4. 7. 2026 nachgerechnet |
| 2 unmöglicher Rang | behoben (`Vertrieb`, acht Zeitungen) |
| 3 Rechtsprechung | behoben (Rest: Wort „Beschluss“) |
| 4 § 7 Abs 3 alt | behoben (`voraussetzungenFuer`; Wortlaut mit `NOR40162277` verglichen; Stichtag „Tag der Gewährung“ als Lesart) |
| 5 § 5a ab 2023 | behoben |
| 6, 7 | behoben (Rest bei `PresseFG` zu Fund 6, oben) |
| 8 Besondere Förderung | behoben; Ausschlüsse vor offener Bedeutung; neu: Zeitungsart fehlt |
| 9 zweite Rate | behoben |
| 10, 11 Fragen | behoben (Rest bei 11 oben) |
| 12, 13 | behoben |
| 14 | behoben bis auf den Hinweis zu § 2 Abs 8b |
| 15 | Sitze behoben; unmögliche Kalendertage werden weiter gerechnet |
| 16, 17, 19 | behoben („Bankrate“ nicht geprüft) |
| 18 | Fragen beginnen mit Ja, Nein oder Offen; Übersichtszeilen und PR-Text sind veraltet (unten) |

Außerhalb des Codes: Die vorbereiteten Übersichtszeilen nennen noch `vorsatz_nie_niedriger`, `plattform_fuenffach` und
„Monat 3 ja, Monat 4 nein“; der PR-Text sagt „drei je Gesetz“ (es sind 3, 4 und 2) und beschreibt Fristen und die
Unterbrechung 2020 noch nach altem Stand.

## Erledigung

| Befund | erledigt |
| --- | --- |
| K2: Zeitungsart in `besondereFoerderung` | Eingabe `art`, Wochenzeitung `ausgeschlossen`, mit Beispiel |
| K3: `frage_rueckforderung_2024` | „ab 2025 nein“ auf den 2. Jänner 2025 ohne Unterbrechung und Hemmung beschränkt |
| K3: `frage_werbung_plattform` | Art 13 Abs 4 der Verordnung (über Online-Dienste veröffentlichte Anzeigen) genannt |
| K4: Docstring `rueckforderung_grenze`, „Beschluss“ | berichtigt |
| K4: `rueckerstattungRechtzeitig` | Lesart (freie Tage des AVG) genannt |
| K4: `berichtFristgerecht` | Unterschied zum Ansuchen im Docstring begründet |
| K4: Rundung ganzer vH, § 2 Abs 8b PresseFG | im Kopf bzw. Docstring genannt |
| K4: unmögliche Kalendertage | nicht geändert: `Datum` wird in der ganzen Bibliothek nicht geprüft |

