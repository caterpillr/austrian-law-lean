Methode: Schritt 1 blind, Schritt 2 Vergleich

# Zweite Prüfung: Körpermaterial, Blut und Gewebe (BSG 1999, GSG), 24. 12. 2026

Drei unabhängige Durchgänge durch je einen frischen Agenten: eine Nachrechnung der Fragen und Grenzfälle allein aus den
beiden Gesetzestexten (ohne Modell und ohne Antworten), eine Prüfung der Rechtsseite und eine Prüfung allein der
Lean-Aussagen. Geprüfte Dateien: `AustrianLawLean/BSG/`, `AustrianLawLean/GSG/`, `AustrianLawLean/Fragen/Koerpermaterial.lean`.

## Nachrechnung

Übereinstimmend: Vollblutzahlung ohne Notfall, Summe von genau 7 260 Euro, Stichtag 10. März 1999, Gewinnverbot,
Entziehung bei drei Strafen, Zahlung an Angehörige Verstorbener (offen), Strafrahmen bei Gefahr und Wiederholung.

Abweichungen und was daraus folgt:
* Plasma mit 15 Euro Aufwandersatz: blind „Ja, soweit es Aufwandersatz ist“, Modell `offenAufwand`. Beibehalten: ob der Betrag
  Aufwandersatz oder Gewinn ist, ist genau die offene Frage.
* 500 Euro im Notfall: blind „offen“. Das Modell setzt mit `gewinnZugesagt = false` voraus, dass kein Gewinn vorliegt; die
  Annahme steht jetzt am Feld.
* Stammzellen: blind mit dem Vorbehalt Blutbestandteile (§ 1 Abs 3 Z 2 GSG). In die Frage aufgenommen.
* Zwei Strafen 2000 und 2002, Entziehung 2010: blind „Ja“ (Abstand zwischen den Strafen), Modell `offen`, weil auch die
  Rückschau vertretbar ist.
* Strafen nach dem GSG von 2000 bis 2002 sind unmöglich (Gesetz von 2008): Beispieldaten geändert.

## Befunde

| Nr | Klasse | Befund | Erledigung |
| --- | --- | --- | --- |
| 1 | 1 | `GSG.Strafen.entziehungZ4` zählte auch Strafen, die nach dem Entziehungsdatum verhängt wurden. | Filter auf Strafen bis zum Entziehungsdatum; `z4_eine_strafe` prüft es. |
| 2 | 2 | `frage_entzug_drei` sagte „Ja“, ohne die Lage des Fünfjahresfensters zu nennen. | Frage und Antwort nennen die fünf Jahre vor der Entscheidung und den offenen Fall; Z 4 genannt. |
| 3 | 2 | Zu §§ 1, 4, 28, 35 GSG wurde eine VfGH-Suche behauptet, die nicht stattgefunden hat. | Beide Köpfe: nur Justiz und VwGH abgefragt. |
| 4 | 2 | „Ausdrücklich nicht tragend“ für OGH 6 Ob 230/23a Rn 32 steht so nicht in der Entscheidung. | Als eigene Einschätzung gefasst, mit Rn 41; Beispiel zum Verfahren entfernt. |
| 5 | 2 | „§ 4 Abs 7 Satz 2“ gibt es nicht. | ‚zweiter Teil‘. |
| 6 | 2 | GSG-Beispiele mit Strafen vor 2008; „genügen für Z 4“ ohne Vorbehalt der Tilgung. | Daten ab 2009; Annahme an `entziehungZ4` und im Befund. |
| 7 | 1 | `BSG.Spende.ergebnis` ließ die Ausnahmen des § 2 Abs 1 und 3 weg (diagnostische Entnahme, klinische Prüfung). | Pflichtfeld `ausgenommen`, Ausgang `nichtAnwendbar`; § 2 im Kopf und in `stand/`. |
| 8 | 3 | Subsidiarität, § 35 Abs 3a, § 3 Abs 9 und Abs 1a GSG fehlten unter „Nicht modelliert“. | Ergänzt; der Befund zu § 35 Abs 3 ist entfallen. |
| 9 | 3 | Unangemessene Entschädigung: `offen` als Lesart nicht genannt. | Im Kopf und in `angemessen_nein_offen`. |
| 10 | 3 | Sätze, die nur eine Definition entfalten, standen als Befunde und Schlüsselsätze. | Als ‚Ausgewiesen‘ markiert; Modultabelle nennt `unbezahlt_verletzt_gdw`, `nichtig_gdw_gewinn`, `weitere_strafe_hebt_z4_nicht_auf`. |
| 11 | 3 | Ausgänge ohne Satz (`zahlung` mit `nein`, `sonst`; `zahlungZurZeit`; Entziehung `nein` und `offen`); obere Grenze des Abstands ungeprüft. | `zahlung_zeitgrenze`, `angemessen_nein_offen`, `entzug_ausgaenge`, `abstand_grenze`. |
| 12 | 3 | Eskalation nur an Einzelwerten. | Sätze für jede Zahl von Vorstrafen. |
| 13 | 4 | Name `entzug_vor_2006_offen`, Docstrings zu `abErster` und `zahlung`, Kopfsatz zum 29. April 2017. | Berichtigt. |
