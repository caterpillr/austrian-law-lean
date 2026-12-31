# Review: Feldschutz und Bodenschutz (Tirol, Burgenland), 29. 12. 2026

T = `AustrianLawLean/TirFeldSchG/Feldschutz.lean`, B = `AustrianLawLean/BgldBodSchG/Bodenschutz.lean`, F = `AustrianLawLean/Fragen/FeldschutzBoden.lean`. FG 1975 §§ 4, 18 nicht im Zwischenspeicher, insoweit nicht beurteilt.
## Befunde
1. **Klasse 1**, T:95–124 `Grundflaeche`, `mindestabstandVerletzt`. § 6 Abs 1: „entlang der Grenze zu fremden landwirtschaftlichen Grundflächen“. Dafür gibt es keine Eingabe; die Voraussetzung gilt still als erfüllt (nur Docstring). An der Grenze zu eigenem Grund oder fremder Straße meldet das Modell eine Verletzung.
2. **Klasse 1**, T:118–120 `verpflichtetNach6`. § 6 Abs 2 nimmt nur aus, „wenn die Aufforstung in Erfüllung …“ erfolgt (Abs 3: Säen oder Pflanzen). Das Modell unterscheidet Aufforstung und Naturverjüngung nicht und befreit mit `pflichtDurchGesetzOderBescheid` auch die Naturverjüngung.
3. **Klasse 1**, T:161–179 `ueberschirmungZehntel`. § 7 Abs 4 lit c: „erreicht wurde“. Die Eingabe ist der gegenwärtige Grad; einmal 5/10, nach Durchforstung 4/10 ergibt „nicht ausgeschlossen“. Gemeint ist der je erreichte Grad.
4. **Klasse 1**, T:234–246 `strafbarLitC`. § 10 Abs 1 lit c verlangt „nicht nachkommt, solange …“. Die Funktion ist die Identität und prüft die Verletzung des § 6 nicht: „strafbar = true“ auch ohne Verstoß. `c_strafbar_nur_solange` folgt nur aus der Identität, steht aber als Schlüsselsatz in der Modultabelle (T:84; AGENTS.md: Identität ist kein Modell). Abhilfe: Grundfläche und Bewuchsstand verknüpfen.
5. **Klasse 2**, T:14–16. „Für Vorgänge davor gibt das Modell kein Ergebnis (`none`)“: Das tut nur `hoechstCentAb`; `mindestabstandVerletzt` (§ 6 ab 2014) und `strafbarLitC` haben keine Stichtagseingabe.
6. **Klasse 2**, T:57–58. „Ist der Auftrag nach § 7 Abs 4 ausgeschlossen, bleibt er es“: `auftrag_ausschluss_bleibt` zeigt nur lit a am Muster, nicht lit b und c (lit c siehe 3).
7. **Klasse 2**, T:75–76. „die Frist zur Entfernung ist nicht geregelt“: § 9 sagt „innerhalb einer angemessen festzusetzenden Frist“.
8. **Klasse 2**, B:53–55 und B:192–195. Der Befund nennt unter `bgldbodschg_strafe_grenzen` auch 36 und 2.200 Euro; der Satz prüft nur `rahmenAbs1`. `rahmenAbs2` ist durch keinen Satz gesichert.
9. **Klasse 2**, B:71. „§ 10 bis § 13 (… Ausnahme-Befugnisse …)“: Solche gibt es nicht; § 11 regelt Befehls- und Zwangsgewalt und Unterstützung durch den Sicherheitsdienst.
10. **Klasse 2**, F:17–20. „Ja“ ohne die Bedingung, dass der Nachbargrund fremde landwirtschaftliche Grundfläche ist (in der Frage steht nur „Grenze des Nachbarn“; die Wiese ist die eigene).
11. **Klasse 2**, F:26–28 und F:43–45. Auf „Wie lange“ und „Wie hoch“ antworten „Nein“ bzw. „Ja“; die Antwort passt nicht zur Frage (etwa „Kann die Behörde nach 61 Monaten noch …?“, „Kann die Strafe mehr als 7.300 Euro sein? Nein“).
12. **Klasse 3**, B:86 `befristungZulaessig` rechnet in ganzen Jahren; 3 Jahre 6 Monate sind nicht eingebbar (Monate oder Tage verwenden).
13. **Klasse 3**, T:45–46 spricht von Fällen, „die ein Gericht … entschieden hat“, obwohl nichts abgefragt ist. T:67–68 ist unverständlich („nur die Litera des § 10 Abs 1 lit a“).
14. **Klasse 3**, T:55–56: „bei Naturverjüngung entscheidet der Überschirmungsgrad“; auch lit b schließt aus.
15. **Klasse 3**, B:115–147: „wassergesättigten und mit Schnee bedeckten Böden“ als Oder gelesen (vertretbar), aber nicht als Lesart genannt.

Die Offen-Markierung zu § 7 Abs 1 lit b (B:59–62) und zu den früheren Fassungen von § 6 und § 10 ist in Ordnung.
## Gegenbeispiele
* Aufforstung 2 m neben eigenem Acker oder fremder Straße: § 6 verlangt nichts; Modell: verletzt.
* Bescheid verlangt Wiederbewaldung durch Naturverjüngung, 5 m zum fremden Acker: Abs 2 nennt nur die Aufforstung; Modell: ausgenommen.
* Naturverjüngung hatte 6/10, heute 4/10: kein Auftrag mehr (lit c); Modell: zulässig, also auch strafbar.
* Zehn-Meter-Streifen eingehalten, `strafbarLitC (!auftragAusgeschlossen …)`: nicht strafbar; Modell: true.
## Fragen
* `frage_zehn_meter`: Ja, sofern fremde landwirtschaftliche Fläche angrenzt, bisher kein Wald und keine Ausnahme; Satz stimmt für das Muster (Befund 1, 10).
* `frage_feldschutzboden_fuenf_jahre`: Nach 61 Monaten kein Auftrag mehr (auch früher möglich nach lit b, c); Satz stimmt, Antwortform siehe 11.
* `frage_wiese_klaerschlamm`: Nein; Satz stimmt.
* `frage_strafe_abs1`: 145 bis 7.300 Euro; Satz stimmt, Antwortform siehe 11.
## Grenzfälle
* § 6 Abs 1 (fremder Acker): 999 cm verletzt; 1000 cm und 1001 cm nicht.
* § 7 Abs 4 lit a: vor Ablauf von fünf Jahren zulässig, ab vollen fünf Jahren (60 Monaten) ausgeschlossen; lit c: 4/10 zulässig, genau 5/10 ausgeschlossen.
* § 5 Abs 3: genau drei Jahre zulässig, drei Jahre und ein Tag nicht.
* Tirol § 10: höchstens 2.200 / 3.500 / 7.000 Euro, jeweils einschließlich; kein Mindestbetrag in § 10.
* Bgld § 15: Abs 1 145–7.300 Euro (beide einschließlich), ersatzweise 4 Tage bis 6 Wochen; Abs 2 36–2.200 Euro.
## Ohne Befund
Vergleichsrichtungen (`<` 1000, `≥` 60, `≥` 5, `≤` 3), Ersatzaufforstung, Höchstbeträge je Tat, § 7 Abs 1 lit a, d–f, Abs 2 nur Klärschlamm, Abs 3 beide Stoffe, § 13 Tirol und § 16 Bgld im Wortlaut richtig wiedergegeben (Kundmachungs- und Fassungsdaten aus den Texten nicht prüfbar).

## Erledigung

Jeder Fund wurde gegen Code und Wortlaut geprüft (die Zitate sind im Zwischenspeicher, FG 1975 nicht).

| Fund | Was geschah |
| --- | --- |
| 1 (grenze zu fremder Landwirtschaft) | behoben: Eingabe `grenzeZuFremderLandwirtschaft` (Pflicht), `verpflichtetNach6`, Satz `nicht_fremde_grenze_frei` |
| 2 (Naturverjüngung befreit) | behoben: Eingabe `aufforstung`, Ausnahme nur bei Aufforstung; Satz `naturverjuengung_nicht_ausgenommen` |
| 3 (Überschirmung „erreicht wurde“) | Doc geändert: `ueberschirmungZehntel` ist der höchste bisher erreichte Grad (einmal erreicht, bleibt erreicht); Eingabe ist so zu verstehen |
| 4 (`strafbarLitC` Identität) | behoben: `strafbarLitC` verlangt Verstoß und „noch möglich“; Satz `c_strafbar_nur_solange` ist ein Äquivalenzsatz; Beispiel Streifen eingehalten |
| 5 (`none` nur bei `hoechstCentAb`) | Kopf korrigiert: Nur Höchstbeträge geben `none`; § 6 und lit c sind für frühere Vorgänge nicht beurteilt |
| 6 (Ausschluss bleibt nur lit a) | Doc korrigiert: der Satz gilt für lit a |
| 7 (Frist zur Entfernung) | Kopf korrigiert: § 9 verlangt eine von der Behörde angemessen festzusetzende Frist |
| 8 (Abs 2 Bgld ohne Satz) | behoben: `strafe_grenzen_abs2` (3 600 / 3 599, 220 000 / 220 001) |
| 9 („Ausnahme-Befugnisse“) | Kopf korrigiert: § 10 Verordnung, § 11 Befehls- und Zwangsgewalt, § 12 Kontrolle, § 13 Versuche |
| 10 (Ja ohne Bedingung) | Frage und Antwort nennen die Grenze zu fremdem landwirtschaftlichem Grund und die Ausnahme |
| 11 (Fragen „Wie lange“, „Wie hoch“) | Fragen als Ja/Nein-Fragen gefasst |
| 12 (Befristung nur ganze Jahre) | im Kopf unter „Nicht modelliert“ genannt |
| 13 (Gericht entschieden, unklarer Satz) | Kopf umformuliert: nichts abgefragt; ob Gerichte anders lesen, ist offen |
| 14 (lit b nur bei Naturverjüngung) | nicht geändert: Der Wortlaut von lit b („als Wald gelten“) ist nicht auf Naturverjüngung beschränkt; nur lit c ist es. Der Befund war an dieser Stelle falsch |
| 15 (Oder bei lit c Bgld) | Lesart im Feld vermerkt (Oder; „und“ ist offen) |

Die Klasse-1-Funde 1 bis 4 sind behoben und die Module bauen wieder. Die Zitate sind unverändert geprüft.
