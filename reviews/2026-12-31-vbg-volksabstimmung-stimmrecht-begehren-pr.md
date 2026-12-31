# Review: Vbg LVolksabstG §§ 2, 14, 19 bis 23, 42, 43, 50, 54, 95 (31. 12. 2026)

Inoffiziell, keine Rechtsauskunft. Erst Gesetzestext, Fragen und Signaturen mit eigenen Antworten, dann der Code; die erste Zweitprüfung erst
danach gelesen. Kein RIS-Abruf, kein Lean-Lauf: Die Ergebnisse sind aus dem Code gelesen. Pfade ab `AustrianLawLean/VbgVolksabstG/`.

Klasse 1 (verdrehte Ungleichung, Rundung): keine. Klasse 2 (sachlicher Widerspruch): keine. Zahlen, Grenzen, „und“/„oder“ und die
Geltungsgrenzen an den Grenztagen stimmen mit dem Text und den ausgewiesenen Lesarten überein. Die sieben Antworten decken sich mit den eigenen.

## Klasse 3 (überzogen, fehlende Fälle)

1. `Strafen.lean`, `strafbar`, Abschnitt „Nicht modelliert“: Alter, Zurechnungsfähigkeit und Rechtfertigung (§§ 3 bis 6 VStG) sind weder
   Eingaben noch als fehlend genannt. `strafbar .verbotszone` gibt auch für ein Kind `ja`. § 95 Abs 1: „Eine Übertretung begeht, wer …“.
   Vorschlag: eine Zeile unter „Nicht modelliert“.
2. `Volksbegehren.lean`, `antragStattzugeben` und Befund „Angaben zum Antrag“: § 20: „Andernfalls ist der Antrag abzuweisen.“ Ob vor der
   Abweisung wegen eines Formmangels ein Verbesserungsauftrag (§ 13 Abs 3 AVG) nötig ist, erwähnt das Modul nicht (AVG hier nicht nachgelesen).
   Vorschlag: als offene Lesart nennen.

## Klasse 4 (Unschärfen)

1. `Volksbegehren.lean`, `@nicht-modelliert 20000076/p21/abs2`: „und Verständigung“ steht nicht im Gesetz. § 21 Abs 2: „Die Landeswahlbehörde
   hat die Entscheidung ohne unnötigen Aufschub im Amtsblatt für das Land Vorarlberg kundzumachen.“
2. Befunde und Modultabellen nennen Sätze, die im Wesentlichen nur die Definition entfalten (`unionsbuerger_nicht_land`,
   `ausland_nicht_gemeinde`, `antragStattzugeben_nein_ohne_paragraph_19`, `zehnAntraegeBegehren_unter_zehn`,
   `vbgvolksabstg_versuch_strafbar`, `gerichtsdelikt_keine_uebertretung`). `antragStattzugeben_nein_ohne_paragraph_19` belegt zudem nicht den
   Befundsatz zur fehlenden Angabe: Er setzt `paragraph19 = .nein` voraus.
3. `Strafen.lean`, `vorsatz_grenze`: „Fahrlässigkeit genügt bei lit e bis h, nicht bei lit a bis d“ ist nur für e, f, a und d belegt.
   `strafrahmen_und_verfall`: „Verfall nur lit g und h“ prüft von den übrigen nur lit e.
4. `Fragen/VolksabstimmungVorarlbergStimmrecht.lean`:
   * `frage_stimmkarte_post`: „Sie schicken Ihre Stimmkarte für eine Volksabstimmung in Vorarlberg am 7. Februar 2027 per Post“ liest sich als
     Tag der Aufgabe (ein Sonntag). Gemeint ist der Abstimmungstag.
   * `frage_doppelt_eingetragen`: „kann eine Geldstrafe … verhängen“; § 95 Abs 2: „sind … mit einer Geldstrafe bis zu 700 Euro zu bestrafen“.
   * `frage_unionsbuerger`: Der Zusatz „wenn Sie nicht auch die österreichische Staatsbürgerschaft haben“ wiederholt die Annahme der Frage.

## Übersichtszeilen

* **Altersgrenzen:** nicht genau richtig. Die Spalte „Thema“ heißt in der Tabelle „Wählen und Staat“. Es fehlt, für wen die Zeile gilt
  (§ 2 Abs 1: Landesbürger oder ehemalige Landesbürger, nicht ausgeschlossen; § 2 Abs 3 bei Gemeindeabstimmungen: auch ausländische
  Unionsbürger, mit Hauptwohnsitz im Gebiet). `stimmrecht_alter_grenze` belegt nur `stimmrechtLand`, also die Zeile nur für Abstimmungen des
  Landes. „am 16. Geburtstag; für den Tag davor offen“ stimmt mit dem Satz.
* **Fristen:** inhaltlich richtig (§ 50 Abs 4 und 6, § 53; für die Gemeinde über § 80 Abs 1), `stimmkarte_einlangen_grenze` belegt die letzte
  Minute. Es fehlt der Ort: § 50 Abs 4: „beim Gemeindeamt einlangt“. In „Freie Tage“ verwendet die Seite „rückt nicht“.

## Gegenprobe Prüfblatt

§§ 3, 44 und 94a selbst gelesen: keine Wirkung auf die neuen Funktionen.

## Erledigung

| Fund | Was geschah |
|---|---|
| Klasse 3, 1: VStG §§ 3 bis 6 | Unter „Nicht modelliert“ in `Strafen.lean` genannt. |
| Klasse 3, 2: Verbesserungsauftrag | Als nicht geprüft in den Lesarten von `Volksbegehren.lean` genannt. |
| Klasse 4, 1: „Verständigung“ bei § 21 Abs 2 | Gestrichen. |
| Klasse 4, 2: entfaltende Sätze | Als ausgewiesen gekennzeichnet; Modultabellen und Befunde nennen andere Sätze oder den Paragraphen. |
| Klasse 4, 3: zwei Doc-Kommentare in `Strafen.lean` | Auf die geprüften literae eingeschränkt. |
| Klasse 4, 4: drei Fragen | Umformuliert. |
| Übersichtszeilen | Mit den genannten Korrekturen (Thema, Personenkreis, „beim Gemeindeamt“, „rückt nicht“) übernommen. |

Die Änderungen wurden gebaut, aber nicht noch einmal unabhängig geprüft.
