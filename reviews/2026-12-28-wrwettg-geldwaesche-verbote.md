# Review: Wiener Wettengesetz, Geldwäsche, Sorgfaltspflichten, verbotene Ereignisse, Aufsicht und Daten

Geprüft: `AustrianLawLean/WrWettG/{Sorgfalt,Geldwaesche,Verbote,Aufsicht}.lean`, `AustrianLawLean/Fragen/WettenSorgfalt.lean`, die Abschnitte
„Nicht modelliert“ in `WrWettG/Betrieb.lean` und `WrWettG/Spielerschutz.lean`. Verfahren: zuerst Gesetzestext (§§ 21 bis 21g, 23 bis 26 WettenG Wr;
§§ 8, 16, 21 FM-GwG) und eigene Antworten zu den Fragen und Grenztagen, dann Vergleich mit dem Code.

Ohne Befund: die Grenzbeträge des § 21d Abs 1 lit b, die Grenztage (12 Monate, 10 Jahre, 3 Jahre als ausgewiesene Lesarten), § 25 Abs 1 Z 2 und 3
und Abs 2, die Tabelle zu § 26 Abs 1 bis 4, § 26 Abs 5, § 23 Abs 3, 5, 6 und 8, die beiden wörtlichen VwGH-Rechtssätze. `tools/zitate.py` meldet für
die vier Module OK. Der Bau der Fragendatei mit `--wfail` ist grün. Die Geltungsbeginne sind vorsichtig (`none`); vor dem 1. September 2020 weicht
in den gerechneten Funktionen nichts ab, außer dem unter 2 genannten Satz in § 21c Abs 2, den das Modell ohnehin nicht rechnet.

## Klasse 1: falsches Ergebnis

1. **`Sorgfalt.pflicht`, `Sorgfalt.Vorgang`: Anlässe des § 21d Abs 7 fehlen.** § 21d Abs 7 Satz 2: Sorgfaltspflichten sind „zudem auch dann zu
   erfüllen, wenn sich bei einer Wettkundin oder einem Wettkunden maßgebliche Umstände ändern oder die Wettunternehmerin oder der Wettunternehmer
   rechtlich verpflichtet ist, die Wettkundin oder den Wettkunden im Laufe des betreffenden Kalenderjahres zu kontaktieren […] oder wenn diese oder
   dieser gemäß der Richtlinie 2011/16/EU des Rates dazu verpflichtet ist“. Für eine Bestandskundin mit geänderten Umständen und kleinem Einsatz gibt
   `pflicht` `some .nein`. Die Befunde sagen „einer von fünf Fällen“, „Nicht modelliert“ nennt nur den ‚Zeitpunkt‘.
   Vorschlag: Felder `umstaendeGeaendert`, `kontaktpflicht` (als `Wertung`) aufnehmen, Befund und Kernzitate anpassen, ein Beispiel.
2. **`Sorgfalt.verstaerkt`: § 21f Abs 6 Satz 1 fehlt.** „Auf natürliche oder juristische Personen, die Transaktionen durchführen, an denen
   Drittländer mit hohem Risiko beteiligt sind, sind verstärkte Sorgfaltspflichten anwendbar.“ `verstaerkt … false false .nein = some .nein` auch
   für eine solche Transaktion, die weder unter Abs 2 fällt noch von einer dort niedergelassenen Person stammt. „Nicht modelliert“ nennt von Abs 6
   nur die Beschränkung (Satz 2). Vorschlag: Eingabe `drittlandBeteiligt`, die zu `.ja` führt.
3. **`Geldwaesche.unterlagen`, `Fragen.WettenSorgfalt.frage_daten_loeschen`: Löschpflicht ohne ihre Voraussetzung.** § 21 Abs 2 Satz 1 FM-GwG
   verlangt die Löschung nur für „alle personenbezogenen Daten, die sie ausschließlich für die Zwecke dieses Bundesgesetzes verarbeitet haben“. Das
   Modell gibt für jede Unterlage `.loeschen`, die Antwort sagt „danach sind sie zu löschen“. Ausweisdaten, die auch für den Spielerschutz (§ 19
   WettenG Wr) oder das Wettbuch verarbeitet werden, erfasst der Satz nicht. Das Kernzitat im Dateikopf beginnt erst nach dieser Einschränkung.
   Vorschlag: Eingabe `ausschliesslichGeldwaesche : Bool`; sonst ein eigener Ausgang „keine Löschpflicht aus Satz 1“. Zitat und Antwort ergänzen
   (dort auch die Annahme, dass die Geschäftsbeziehung 2021 geendet hat).

## Klasse 2: irreführende Aussage

4. **`Fragen.WettenSorgfalt.frage_selbstsperre_daten`, Doc-Kommentar zu `Aufsicht.Sperrangabe`:** Die Antwort „Nein“ gilt nur für die Weitergabe durch
   den Magistrat. Nach § 19 Abs 5 kann die Selbstsperre auch beim Wettunternehmer erklärt werden, mit den Daten lit a, c, d, **f** und g; dieser hat
   dann Telefonnummer und Adresse. Vorschlag: „Vom Magistrat nicht; wer die Sperre beim Anbieter selbst einreicht, gibt ihm die Kontaktdaten dabei
   selbst.“
5. **`Aufsicht`, „Nicht modelliert“:** „§ 26 Abs 9 Z 1 bis 3 (…), außer dem Vieraugenprinzip“ behauptet, das Vieraugenprinzip sei modelliert. Es gibt
   dazu keine Deklaration. Halbsatz streichen.
6. **`Sorgfalt`, „Nicht modelliert“:** „§ 21g Abs 1: die Art der Überprüfung der Vertretungsbefugnis; nur dass sie nötig ist.“ Keine Deklaration bildet
   § 21g Abs 1 ab (Identität der vertretenden Person feststellen, Befugnis prüfen, Änderungen melden). Modellieren oder als nicht modelliert führen.
7. **`Sorgfalt`, „Rechtsprechung“:** Abgefragt ist nur „WettenG Wr §21“; daraus folgt „Keine Rechtsprechung zu diesen Bestimmungen“ für §§ 21d bis 21g
   nicht. Entweder je Paragraph abfragen oder „nicht eigens abgefragt“ schreiben.
8. **`Geldwaesche.meldungOffenlegen`, `meldung_nie_offenlegen`:** „Nie“ für „die Kundin oder sonst wen“ ist zu weit. § 21b Abs 7 wendet § 20 Abs 1
   bis 3 FM-GwG sinngemäß an; der Doc-Kommentar nennt nur die Ausnahmen des Abs 3 zwischen Instituten, Abs 2 (nicht gelesen) betrifft Behörden, und
   § 21b Abs 5 verlangt Antworten an die Behörde. Funktion, Satz und Befund auf „Wettkundin oder dritte Person, vorbehaltlich § 20 Abs 2 und 3
   FM-GwG“ beschränken.
9. **`Sorgfalt.treuhand`:** `nachweisErbracht = .offen` liefert `none`, ebenso „kein Verdacht“ und „vor dem Geltungsbeginn“. Die Wertung braucht einen
   eigenen Offen-Ausgang (AGENTS.md 3.2); die Aufforderung selbst besteht bei Verdacht auch dann.
10. **`Sorgfalt.pepMassnahmen`, Befund, `frage_ehemaliger_minister`:** § 21f Abs 10 verlangt nach dem Ausscheiden ‚angemessene und risikoorientierte
    Maßnahmen‘, nicht die Fortgeltung der Regeln bzw. des Pakets des Abs 7. „Die Regeln gelten weiter“ entsprechend umformulieren.

## Klasse 3: Lücken

11. **Module nicht eingebunden:** `AustrianLawLean.lean` importiert die vier Module und die Fragendatei nicht, `site/module.md` hat keine Zeilen dazu
    (`python3 tools/module_erzeugen.py --pruefen` schlägt fehl). Erzeugen, dann das ganze Gate; PLAN.md und `site/befunde.md` prüfen.
12. **§ 21f Abs 7 bis 9** (vier Pflichten bei politisch exponierten Personen, auch bei nachträglicher Feststellung und für Angehörige) sind weder
    modelliert noch unter „Nicht modelliert“ genannt.
13. **§ 21b Abs 2 Satz 3 und 4** (§ 17 FM-GwG: Anordnung der Geldwäschemeldestelle, die Abwicklung zu unterlassen): `Geldwaesche.ausfuehrung` kann
    `.durchfuehren` geben, obwohl eine Anordnung vorliegt. In „Nicht modelliert“ und im Doc-Kommentar nennen (oder Eingabe).
14. **§ 23 Abs 2 Satz 2 und 3** (vorläufige Beschlagnahme durch Organe der öffentlichen Aufsicht, eigene Voraussetzung, Bescheinigung, Anzeige) fehlt
    ohne Hinweis. Ebenso die Einschränkung des Abs 3 auf Betriebsstätten, die der Durchführung von Sportwetten dienen.
15. **§ 21 Abs 3:** „der Behörde auf Anfrage […] zur Verfügung zu stellen“ fehlt in `Geldwaesche.Pflichtpunkt`, obwohl das Kernzitat es enthält.
16. **§ 21c Abs 2 letzter Satz** (am 25. Juni 2015 anhängige Verfahren, weitere fünf Jahre) steht nicht unter „Nicht modelliert“.
17. **§ 26:** Abs 8 (Richtigkeit, Speicherdauer) nicht genannt; `Aufsicht.Datenart` lässt Abs 1 Z 8 und 9 (Bewilligungsdaten, Standorte) weg, obwohl
    sie zwischen den Absätzen abweichen.
18. **§ 26a** (WiEReG § 9 und § 11 Abs 1 bis 7 auf Bewilligungsinhaber anwendbar) kommt in keinem „Nicht modelliert“ vor.

## Klasse 4: Prosa

19. Befunde ohne Satz und ohne Kennzeichnung: „auch versuchte Vorgänge sind erfasst“ (`Geldwaesche`), „lässt die Überwachung stehen“ (`Sorgfalt`).
20. `frage_boxen` („eine Entscheidung dazu ist nicht gefunden“) und `Verbote`: gelesen sind nur 10 von 32 VwGH-Treffern. So sagen.
21. `Geldwaesche.beschwerdeMoeglich`: ohne Meldung `.nein`; § 21b Abs 3 Satz 2 nennt nur einen hinreichenden Fall. Im Doc-Kommentar sagen, dass
    nur dieses Beschwerderecht gemeint ist.
22. `frage_dulden`: „Ja“ gilt nur, sofern die Tat nicht gerichtlich strafbar ist (§ 24 Abs 1 Eingang).

## Hinweise außerhalb des Pakets (mögliche Textfehler, nicht weiter geprüft)

§ 21h Abs 2 spricht vom „Verdacht nach Abs. 2“ (Selbstverweis; in der früheren Fassung des § 21 meinte das den Geldwäscheverdacht). § 2 Z 19
verweist für ‚Drittländer mit hohem Risiko‘ auf § 16 FM-GwG, der die Verdachtsmeldungen regelt. Fassungsgeschichte vor einer Seite unter
`site/fehler/` prüfen.

## Prüfblatt

Die als wirkungslos geführten §§ 22, 29, 31 nachgelesen: zutreffend. § 21h enthält Behördenpflichten (nicht modelliert ist vertretbar, siehe
Hinweis oben); § 26a siehe Fund 18; § 2 hat keine eigene Zeile. Die VwGH-Abfrage „WettenG Wr §23“ wiederholt: 46 Treffer, 10 gezeigt, wie
angegeben. „Ergebnisse gleich“ für die Fassungen 2019/2020 stimmt für die gerechneten Funktionen (zu § 21c siehe Fund 16).

## Erledigung

| Punkt | Erledigung |
|---|---|
| 1 (§ 21d Abs 7) | behoben: `Sorgfalt.Vorgang` mit `umstaendeGeaendert` und `kontaktpflicht`, `Sorgfalt.pflicht` wertet sie, Beispiele, Befund angepasst |
| 2 (§ 21f Abs 6) | behoben: `Sorgfalt.verstaerkt` mit `drittlandBeteiligt` |
| 3 (§ 21 Abs 2 FM-GwG) | behoben: `Geldwaesche.unterlagen` mit `nurGeldwaeschezweck` und Ausgang `keinLoeschauftrag`, Zitat und Frage ergänzt |
| 4 | behoben: Frage nennt die Weitergabe durch den Magistrat und die Sperre beim Anbieter |
| 5, 6 | behoben: „Nicht modelliert“ in `Aufsicht` und `Sorgfalt` richtiggestellt |
| 7 | behoben: §§ 21d, 21f, 21g eigens abgefragt (je 0 Treffer), Text angepasst |
| 8 | behoben: `Geldwaesche.meldungOffenlegen` auf Kundschaft und Dritte eingeschränkt, Vorbehalt § 20 FM-GwG |
| 9 | behoben: `Sorgfalt.TreuhandErgebnis` mit eigenem Ausgang `offen` |
| 10 | behoben: Wortlaut zu `Sorgfalt.pepMassnahmen`, Befund und Frage |
| 11 | behoben im Integrationscommit (Modulliste erzeugt) |
| 12, 16, 17 (Abs 8), 18 | unter „Nicht modelliert“ ausgewiesen; § 26 Abs 1 Z 8 und 9 in `Aufsicht.Datenart` ergänzt |
| 13 | behoben: Ausgang heißt `keineSperreNachSatz1`, §§ 17 und 19 FM-GwG ausgewiesen |
| 14 | behoben: `Aufsicht.vorlaeufigeBeschlagnahme`; `schliessungMoeglich` nur für Betriebsstätten mit Sportwetten |
| 15 | behoben: `Pflichtpunkt.bereitstellung` |
| 19 bis 22 | behoben (Wortlaut als solcher gekennzeichnet, Fragen und Docstrings angepasst) |

Die vom Review vermuteten Textfehler (§ 21h Abs 2 verweist auf „Abs. 2“; § 2 Z 19 verweist auf § 16 FM-GwG) sind nicht geprüft und nicht
als Fehler geführt.
