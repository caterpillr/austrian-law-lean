# Review: Abfallgebühren, Nacharbeit (Tiroler Gemeindeverband, NÖ Erträgnisse, Kärntner Höchstbetrag)

Zweiter Leser, 23. Dezember 2026. Gelesen: `GemeindeAbg/Abfall.lean`, `GemeindeAbg/AbfallAllaussagen.lean`, `Fragen/Abfallgebuehren.lean`
und die RIS-Texte `LTI40051380`, `LNO40062560`, `LKT40015052`, `LBG40020635`, `LSB40020664`, `LWI40013912` (Zwischenspeicher).
Pfade ohne Präfix liegen unter `AustrianLawLean/`.
Gesamtbild: Definitionen, Grenzen (einschließlich oder ausschließlich), Zahlenbeispiele und die neuen Sätze stimmen mit dem Wortlaut und den
ausgewiesenen Lesarten überein. Kein falsches Rechtsergebnis. Zu ändern ist vor allem eine Frage, deren Antwort weiter reicht als ihr Satz.

Anzahl: K1: 0 · K2: 0 · K3: 1 · K4: 4

## K3: nicht mitbewiesen

### K3-1 Kärnten: Das „Nein“ der Frage steht nicht im Satz
`Fragen/Abfallgebuehren.lean`, `frage_kaernten_leerstand`

Gefragt ist, ob für die ersten drei Monate „jedenfalls die volle Gebühr“ zu zahlen ist; Antwort: „Nein, nicht jedenfalls“, weil die
Abfuhrordnung früher entlasten darf. Der Satz beweist nur `ktnMitLeerstand ⟨6000, 12000⟩ 12 = 9000`, den Höchstbetrag, in dem die ersten
drei Monate voll enthalten sind. Zur Befugnis, früher zu entlasten, sagt kein Satz etwas; das Modell hat dafür keine Eingabe.
Die Antwort selbst folgt aus „spätestens“. Vorschlag: die Frage auf das stellen, was der Satz zeigt („Wie viel darf höchstens verlangt
werden?“, Antwort mit „Offen“ bzw. „Nein, mehr als 90 Euro nicht“ und dem Satz für 90 und 180 Euro), oder die frühere Entlastung als
Eingabe modellieren (festgesetzter Betrag höchstens `ktnMitLeerstand`, darunter zulässig).

## K4: Prosa und kleine Unschärfen

### K4-1 Kärnten: „höchstens zwölf unbewohnte Monate“ gegen Sätze mit mehr
`GemeindeAbg/AbfallAllaussagen.lean`, Abschnitt „Nicht modelliert“; `GemeindeAbg/Abfall.lean`, `ktn_unbewohnt`

Die Rechnung soll für ein Jahr mit höchstens zwölf unbewohnten Monaten und Leerstand ab Jahresbeginn gelten. `ktn_unbewohnt` wertet aber
15 Monate aus (6000), und `ktn_leerstand_zwischen`, `ktn_leerstand_antiton` gelten für jedes `m`. Entweder 15 durch 12 ersetzen
(Ergebnis 9000) und die Einschränkung stehen lassen, oder sagen, was `m > 12` bedeuten soll.

### K4-2 Tirol, Teilbesorgung: Abweichung vom Wortlaut steht nur im Docstring
`GemeindeAbg/Abfall.lean`, Befund „Tirol, Gemeindeverband“; `AbfallAllaussagen.lean`, Befund zu `tirol_verband_enger`

`tirolPruefen` sagt richtig: Nach dem Wortlaut deckelte Abs 4 auch bei Teilbesorgung die ganze Gebühr mit dem Anteil (also „nein“ zwischen
den Grenzen); „offen“ ist eine Lesart aus dem Zweck. Die beiden Befunde sagen nur „bleibt offen“. Ein Halbsatz genügt
(„obwohl der Wortlaut hier nein ergäbe“), auch als Wortlautfrage im Kopf.

### K4-3 Tirol: Annahme „Anteil höchstens so hoch wie das Erfordernis“ wird nicht abgefangen
`GemeindeAbg/Abfall.lean`, `tirolPruefen`

`tirolPruefen 100 250 (.alleAufgaben 300) = .ja`, obwohl 250 über dem Doppelten von 100 liegt. Die Annahme steht im Docstring, aber
im Absatz zur Teilbesorgung; für `alleAufgaben` liest der Code `erfordernis` gar nicht. Entweder dort nennen oder solche Eingaben offen lassen.

### K4-4 Webseite nennt für Tirol weiter nur das Doppelte
`site/befunde.md` (Befund zum doppelten Jahreserfordernis), `site/steuern.json` (Eintrag „Abfallgebühren (Tirol)“, Feld `satz`)

Beide Stellen nennen das Doppelte ohne die Einschränkung des § 2 Abs 4 (Gemeindeverband). Nicht Teil des Diffs, aber durch ihn jetzt
unvollständig: je einen Halbsatz ergänzen.

## Geprüft ohne Fund

* `noeGebuehrPruefen`, `noe_gebuehr_gdw`, `noe_abzug_zu_streng`: Summe aus Gebühr und Erträgnissen, Grenze einschließlich; Förderungen ausgewiesen.
* `sbg_bereitstellung_groesster` (höchstens 70 %, 86419 Cent), `wien_zwei_mal_120_ist_240`, `wien_nicht_monoton_im_volumen`, `tirol_teil_offen_gdw`.
* Fragen Tirol, NÖ, Burgenland, Salzburg, Wien: beginnen mit Ja oder Nein, Annahmen genannt, Zahlen stimmen.
* Die neuen Zitate „…“ stehen wörtlich in den Texten. `tools/zitate.py` meldet in `Abfall.lean` zwei Stellen (Kärnten „doppeltes
  Jahreserfordernis“ als verneinte Wendung; Vorarlberg „- massen“ mit Leerzeichen im RIS-Text), beide nicht durch diesen Beitrag geändert.
* Übergangs- und Inkrafttretensregeln: Die sechs Texte zeigen keine; die Daten am Ende sind Fassungs- und Änderungsdaten.
* `lake build AustrianLawLean.Fragen.Abfallgebuehren --wfail` läuft durch.
* Nicht geprüft: die Angaben zu den Rechtssatz-Abfragen im Kopf von `AbfallAllaussagen` (keine RIS-Abfrage in diesem Review).

## Erledigung

| Fund | Erledigung |
|---|---|
| K3-1 | Frage auf den Höchstbetrag umgestellt, den der Satz zeigt. |
| K4-1 | „Nicht modelliert“ sagt, dass Werte über zwölf rein rechnerisch sind; bestehender Satz unverändert. |
| K4-2 | In beiden Befunden ergänzt: „offen“ weicht vom Wortlaut ab. |
| K4-3 | Docstring `tirolPruefen`: Die Annahme wird nicht geprüft. |
| K4-4 | `site/befunde.md` und `site/steuern.json` um § 2 Abs 4 ergänzt. |
