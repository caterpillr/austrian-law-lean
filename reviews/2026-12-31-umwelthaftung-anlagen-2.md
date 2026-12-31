# Review: Seveso-Betriebe Kärnten und Umgebungslärm Niederösterreich (31. 12. 2026)

Umfang: `KrntSeveso/Pflichten.lean`, `NOeUmgebungslaerm/Verordnung.lean`, `Fragen/UmwelthaftungAnlagen.lean`. Gelesen: beide Gesetzestexte ganz (Fassung 1. 1. 2027); zur Nachprüfung K-SBG §§ 4 und 7 (Fassung 2015), § 6 NÖ (2020), einzelne weitere RIS-Stände. Nicht ausgeführt: `lake`, Gate, RIS-Abfragen. Rechtsprechungssuche und Geltungsbeginn nicht nachgeprüft. Inoffiziell, keine Rechtsauskunft.

## Schritt 1 (vor dem Lesen der Rümpfe und Antworten notiert)

| Frage / Grenzfall | Eigenes Ergebnis |
|---|---|
| F1 Mitteilung bis 1. 3. 2028 | ja (§ 4 Abs 2 Z 2); aber § 1 Abs 4 nimmt GewO-, AWG-, MinroG-Betriebe aus |
| F2 obere Klasse, 1./2. 3. 2028 | bis 1. 3. 2028; danach nur zulässig, wenn das Programm anderes festlegt (§ 12 Abs 4) |
| F3 untere Klasse, zwei Jahre | ja, außer Programm legt anderes (auch Kürzeres) fest oder § 12 Abs 5 (sechs Monate) greift |
| F4 61 dB / F5 ruhige Fassade / F6 05:59 | überschritten / ruhig / Nacht |
| (a) Mitteilung 1. 3. / 2. 3. 2028 | rechtzeitig / verspätet (Mittwoch / Donnerstag, keine Verschiebung möglich) |
| (b) 12 Monate / 12 Monate + 1 Tag | eingehalten / überschritten, außer das Programm legt anderes fest |
| (c) Lden 59,9 / 60,0 / 54,9 | Klasse 55–60 / 60–65 / keine |
| (d) 5 dB und 20 dB genau; (e) 05:59, 06:00, 21:59, 22:00 | ruhig; Nacht, Tag, Abend, Nacht |

Die Zahlenergebnisse der Module decken sich damit, ausgenommen Fund 1. Die `example`-Grenzfälle entsprechen dem Code (nach Lesen, nicht gebaut); die geprüften Zitate in „…“ stehen so im Text.

## Schritt 2: Funde

**1. Klasse 1. `Pflichten.hoechstabstand`, `fristGewahrt`; Frage `frage_kaernten_mitteilung`.** §§ 4 Abs 2 Z 2, 7 Abs 1, 8 Abs 1, 10 Abs 4.
Modul: jede Überschreitung ist `offen`, auch um Jahre (`ueberpruefungAlleFuenfJahre` 2025 bis 2035, Mitteilung 2031 statt 2028). Antwort F1: einen Tag später offen.
Gesetz: fünf, drei Jahre bzw. ein Jahr. Offen kann nur sein, ob ein Ende an Samstag, Sonntag, Feiertag verschoben wird. Der 1. 3. 2028 ist ein Mittwoch; der 2. 3. ist sicher verspätet (§ 16 Abs 1 Z 2).
Vorschlag: `offen` nur zwischen rechnerischem und verschobenem Ende (Bausteine aus `Grundlagen/Fristende`), danach `nein`; Antwort F1, Kopf, `…_nie_nein` anpassen. Bei §12 bleibt die Programmausnahme `offen`.

**2. Klasse 3. Ganzes Modul und Fragen F1–F3.** § 1 Abs 4 Satz 2: „Vom Geltungsbereich dieses Gesetzes sind jedenfalls Betriebe ausgenommen, die der Gewerbeordnung 1994, dem Abfallwirtschaftsgesetz 2002 oder dem Mineralrohstoffgesetz unterliegen.“
Modul und Antworten erwähnen das nirgends; „Nicht modelliert“ sagt nur, § 1 enthalte keine Frist. Wer einen gewerblichen Betrieb der oberen Klasse hat, hält die Antworten für seine.
Vorschlag: Eingabe oder ausgewiesene Annahme im Kopf; in jeder Kärntner Frage „Betrieb, der unter das K-SBG fällt (kein Gewerbe-, AWG- oder MinroG-Betrieb)“.

**3. Klasse 3. `inspektionsabstand`, Frage `frage_kaernten_inspektion_untere`.** § 12 Abs 4 Satz 2, Abs 5 Satz 2.
Antwort „Ja“ ohne Bedingung; `.untere` liefert für zwei Jahre `ja`. Das Programm kann „anderes“, also auch Kürzeres, festlegen; nach bedeutendem Verstoß gelten sechs Monate. Die Lesart im Kopf behandelt nur die Überschreitung. Der Nachsatz „offen, denn dort gilt ein Jahr“ nennt den Grund für `offen` (Programm) nicht.
Vorschlag: Bedingung in Antwort und Kopf, besser Eingabe „anderes festgelegt“.

**4. Klasse 3. `frist`, `informationAlleFuenfJahre`, `notfallplanAlleDreiJahre`.** §§ 6 Abs 1, 8 Abs 1, 10 Abs 3: nur obere Klasse. Die Funktionen haben keine Klasse; `frist .sicherheitsbericht .sonstig` und `frist .notfallplan .sonstig` geben auch dem Betrieb der unteren Klasse ein Datum. Vorschlag: `Klasse` als Eingabe (`none` bei unterer) oder Annahme im Docstring.

**5. Klasse 2. Fundstellen der Sätze (Docstrings und `@key`).** § 12 Abs 4: ein/drei Jahre stehen in Satz 2, nicht Satz 1. § 12 Abs 6: vier Monate für die Schlussfolgerungen in Satz 2, nicht Satz 1 (Satz 1: Niederschrift). § 10 Abs 4: „längstens alle fünf Jahre“ ist Satz 3, nicht Satz 2. Die zweite Vier-Monats-Frist (§ 12 Abs 6 Satz 4, Bekanntgabe im Internet) fehlt und steht nicht unter „Nicht modelliert“.

**6. Klasse 2. Kopf K-SBG, „Nicht modelliert“.** „§ 19 Abs 2 bis 5 … keine Frist“: § 19 Abs 5 setzt eine (Bericht bis 1. 6. 2019, dann alle vier Jahre). Satz berichtigen.

**7. Klasse 3. `ueberschreitetVerkehr`.** § 8 Abs 2 gilt nur für Lärm durch Verkehr auf **Hauptverkehrsstraßen**. Der Docstring nennt das nur bei `standardSchwelle`, die Funktion liefert mit `.nein` auch für jede andere Straße `ja`/`nein`. Annahme in den Docstring oder Eingabe.

**8. Klasse 3. Frage `frage_noe_schwelle`.** § 5 Abs 3 Satz 3: die Karte gibt für Punkte „ausschließlich als unterer und oberer Wert der Pegelklasse“ an. „Die Lärmkarte zeigt … 61 dB“ kann es so nicht geben; bei der Angabe 60–65 dB steht eine Überschreitung nicht fest (60,0 überschreitet nicht). Frage auf „eine Berechnung ergibt 61 dB“ ändern oder den Hinweis ergänzen.

**9. Klasse 2. Kopf NÖ, „Befunde“, dritter Punkt.** Behauptet „unter dem eigenen Schwellenwert und 20 dB unter der exponiertesten Fassade“, belegt mit `ruhig_unter_exponierter`; der Satz beweist nur `f < e`. Satz auf `f + 50 ≤ s ∧ f + 200 ≤ e` verschärfen.

**10. Klasse 3. `frist .bestehend .mitteilung`.** § 17 Satz 1 gilt nur für § 4 Abs 1 Z 1, 3, 4; für Ergänzungen zu Z 2 und 5 verweist Satz 4 auf § 4 Abs 2 Z 2. Der Kopf sagt das halb, der Docstring („Mitteilung bis 31. Dezember 2015“) nicht.

**11. Klasse 4.** Kopf K-SBG, erster Befund: Satz verunglückt („Die Mitteilung und der Sicherheitsbericht … je nach Pflicht verschieden lang“). § 8 Abs 1: im Docstring fehlt „erforderlichenfalls“ vor dem Aktualisieren. § 7 Abs 1: die Überprüfung nach schwerem Unfall fehlt unter „Nicht modelliert“.

Nebenbefund am Gesetz (kein Modulfehler): § 6 Abs 3 NÖ verweist auf „§ 4 Abs. 2 Z 2“; § 4 Abs 2 hat keine Ziffern (vermutlich gemeint: Abs 1 Z 2). Prüfen für die Seite „Fehler“.

## Gegenprüfung (drei mit „no effect“ markierte Stellen des Prüfblatts)

* K-SBG § 1: **nicht einverstanden.** Abs 4 entscheidet, ob überhaupt eine Frist gilt (Fund 2).
* K-SBG § 13: einverstanden für die Zahlen. Abs 4 Satz 2 knüpft die Untersagung an nicht fristgerechte Übermittlung; das stützt Fund 1, ändert aber keine Frist.
* NÖ § 5: **teilweise.** Keine Rechtsfolge, aber Abs 3 betrifft die Prämisse von F4 (Fund 8).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Spielraum nach dem Fristende | `fristGewahrt` und `hoechstabstand`: bis 14 Tage `offen`, danach `nein` (`spielraumTage`); Sätze `fristGewahrt_nach_spielraum_nein`, `hoechstabstand_nach_spielraum_nein`. Der Mittwoch-Fall (kein Feiertag) ist nicht geprüft: Feiertagskalender nicht modelliert, Lesart im Kopf |
| 2 § 1 Abs 4 | Kopf „Anwendungsbereich“; Fragen nennen den Ausschluss |
| 3 Inspektionsantwort | Antwort nennt Programm und § 12 Abs 5; Fall „obere Klasse, zwei Jahre“ jetzt `nein` |
| 4 Klasse nicht geprüft | Kopf: Klasse ist Eingabe, Anwendung prüft; Docstrings der Pflicht nennen die Klasse |
| 5 Fundstellen | § 12 Abs 4 Satz 2, § 12 Abs 6 Satz 2 und Satz 4 (neu `bekanntgabeVierMonate`), § 10 Abs 4 Satz 3; `@key` angepasst |
| 6 § 19 Abs 2 bis 5 | Kopf korrigiert: Abs 5 (Bericht) eigens genannt, ohne Rechtsfolge |
| 7 Hauptverkehrsstraßen | `ueberschreitetVerkehr` nennt die Bedingung im Docstring |
| 8 Lärmkarte | Frage auf Berechnung umgestellt, § 5 Abs 3 genannt |
| 9 Befund „eigener Schwellenwert“ | Befund auf `ruhigeFassade` (5 dB und 20 dB) gefasst; `ruhig_unter_exponierter` nur für das Exponierte |
| 10 § 17 Satz 1 | Docstring nennt nur die Angaben Z 1, 3, 4; Satz 4 (Z 2, 5) nicht gerechnet |
| 11 Stil | Befundsatz und § 8 Abs 1 (erforderlichenfalls) korrigiert; § 7 Abs 1 Satz 2 bis 4 unter „Nicht modelliert“ |
| Gegenprüfung § 1 | Prüfblatt: Zeile auf „changes a result“ geändert |
| Gegenprüfung § 13 | ohne Änderung; die Frist-Folge (Untersagung) nicht modelliert |
| Gegenprüfung NÖ § 5 | Prämisse (Klasse statt Wert) in Frage 8 berücksichtigt |
| Nebenbefund § 6 Abs 3 NÖ | im Modul als Fehler des Gesetzestextes vermerkt, nicht gerechnet |
